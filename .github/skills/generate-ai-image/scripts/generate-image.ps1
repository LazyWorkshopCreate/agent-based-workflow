<#
.SYNOPSIS
    Generate an AI image via OpenRouter API.

.DESCRIPTION
    By default, the Description is used directly as the image generation prompt.
    When -OptimizePrompt is specified, an LLM is called first to craft an
    optimized prompt from the description before image generation.
    Reads API credentials from .env.

.PARAMETER Description
    Text description (or full prompt) for the image to generate.

.PARAMETER OutputFile
    Path for the output image. Defaults to ai-image-<timestamp>.png.

.PARAMETER Style
    Image style: 'cover' (1792x1024 landscape) or 'illustration' (1024x1024 square).

.PARAMETER OptimizePrompt
    When set, calls an LLM to optimize the description into a refined image prompt
    before generation. Off by default — the caller is expected to provide a
    complete prompt in Description.

.PARAMETER PromptModel
    LLM model for prompt optimization (only used with -OptimizePrompt).
    Default: openai/gpt-4o-mini.

.PARAMETER ImageModel
    Image generation model. Default: google/gemini-3.1-flash-image-preview (Nano Banana 2).

.PARAMETER EnvFile
    Path to .env file with openrouter_url and openrouter_key.

.EXAMPLE
    .\generate-image.ps1 -Description "A detailed flat-design illustration of..." -Style cover
    .\generate-image.ps1 -Description "agent-based workflow" -OptimizePrompt -Style cover
    .\generate-image.ps1 -Description "subagent delegation model" -OutputFile .\cover.png
#>

param(
    [Parameter(Mandatory = $true)]
    [string]$Description,

    [Parameter(Mandatory = $false)]
    [string]$OutputFile = "",

    [Parameter(Mandatory = $false)]
    [ValidateSet("cover", "illustration")]
    [string]$Style = "illustration",

    [Parameter(Mandatory = $false)]
    [switch]$OptimizePrompt,

    [Parameter(Mandatory = $false)]
    [string]$PromptModel = "openai/gpt-4o-mini",

    [Parameter(Mandatory = $false)]
    [string]$ImageModel = "google/gemini-3.1-flash-image-preview",

    [Parameter(Mandatory = $false)]
    [string]$EnvFile = ".env"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

# --- Locate .env file ---
$envPath = $EnvFile
if (-not (Test-Path $envPath)) {
    # Try repo root via git
    $repoRoot = & git rev-parse --show-toplevel 2>$null
    if ($repoRoot) {
        $envPath = Join-Path $repoRoot $EnvFile
    }
}
if (-not (Test-Path $envPath)) {
    Write-Error ".env file not found. Expected at: $EnvFile"
    exit 1
}

# --- Read credentials ---
$envLines = Get-Content -Path $envPath -Encoding UTF8
$apiUrl = ""
$apiKey = ""
foreach ($line in $envLines) {
    if ($line -match '^\s*openrouter_url\s*=\s*(.+)$') {
        $apiUrl = $Matches[1].Trim().Trim('"', "'")
    }
    if ($line -match '^\s*openrouter_key\s*=\s*(.+)$') {
        $apiKey = $Matches[1].Trim().Trim('"', "'")
    }
}
if (-not $apiUrl -or -not $apiKey) {
    Write-Error ".env must contain openrouter_url and openrouter_key"
    exit 1
}

# --- Determine output path ---
if (-not $OutputFile) {
    $timestamp = Get-Date -Format "yyyyMMdd-HHmmss"
    $OutputFile = "ai-image-$timestamp.png"
}

$outDir = [System.IO.Path]::GetDirectoryName($OutputFile)
if ($outDir -and -not (Test-Path $outDir)) {
    New-Item -ItemType Directory -Path $outDir -Force | Out-Null
}

# --- Determine image size ---
$imageSize = if ($Style -eq "cover") { "1792x1024" } else { "1024x1024" }

# --- Prepare headers and chat URL ---
$headers = @{
    "Authorization" = "Bearer $apiKey"
    "Content-Type"  = "application/json"
}
$chatUrl = "$apiUrl/chat/completions"

# --- Step 1: Determine image prompt ---
if ($OptimizePrompt) {
    Write-Host "Step 1: Generating optimized image prompt via LLM..."

    $styleGuide = if ($Style -eq "cover") {
        "Create a professional, eye-catching article cover image. Landscape format (1792x1024), clean composition, suitable as a WeChat article header. Bold visual impact, minimal clutter."
    } else {
        "Create a clear, informative illustration for an article. Square format (1024x1024), supports the article content visually. Clean and professional."
    }

    $systemPrompt = @"
You are an expert at writing image generation prompts. Generate a detailed, vivid prompt for an AI image generator.

Style requirement: $styleGuide

Rules:
- Output ONLY the prompt text, no explanations or preamble
- Be specific about composition, colors, style, and mood
- For tech articles, prefer "flat design", "modern illustration", "isometric", or "minimalist tech art"
- Avoid requesting text or words in the image
- Keep the prompt under 200 words
- Use English for the prompt regardless of input language
"@

    $promptBody = @{
        model      = $PromptModel
        messages   = @(
            @{ role = "system"; content = $systemPrompt }
            @{ role = "user"; content = "Generate an image prompt for: $Description" }
        )
        max_tokens = 500
    } | ConvertTo-Json -Depth 5

    try {
        $promptResponse = Invoke-RestMethod -Uri $chatUrl -Method Post -Headers $headers -Body $promptBody
    }
    catch {
        Write-Error "Failed to generate prompt: $_"
        exit 1
    }

    $imagePrompt = $promptResponse.choices[0].message.content.Trim()
    Write-Host "Optimized prompt:"
    Write-Host "  $imagePrompt"
    Write-Host ""
}
else {
    Write-Host "Step 1: Using provided description as image prompt (no optimization)."
    $imagePrompt = $Description
}

# --- Save prompt to file ---
$promptFile = [System.IO.Path]::ChangeExtension($OutputFile, ".prompt.txt")
$promptFileDir = [System.IO.Path]::GetDirectoryName($promptFile)
if ($promptFileDir -and -not (Test-Path $promptFileDir)) {
    New-Item -ItemType Directory -Path $promptFileDir -Force | Out-Null
}
[System.IO.File]::WriteAllText(
    $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($promptFile),
    $imagePrompt,
    [System.Text.Encoding]::UTF8
)
Write-Host "Prompt saved: $promptFile"
Write-Host ""

# --- Step 2: Generate image ---
Write-Host "Step 2: Generating image with $ImageModel ($imageSize)..."

# Detect API style: models containing "dall-e" or "gpt-image" use images/generations,
# all others (including Nano Banana 2) use chat/completions with modalities.
$useLegacyApi = $ImageModel -match "dall-e|gpt-image"

if ($useLegacyApi) {
    # Legacy images/generations endpoint
    $imageBody = @{
        model           = $ImageModel
        prompt          = $imagePrompt
        n               = 1
        size            = $imageSize
        response_format = "b64_json"
    } | ConvertTo-Json -Depth 5

    $imageUrl = "$apiUrl/images/generations"

    try {
        $imageResponse = Invoke-RestMethod -Uri $imageUrl -Method Post -Headers $headers -Body $imageBody
    }
    catch {
        Write-Error "Failed to generate image: $_"
        exit 1
    }

    # Save from legacy response
    $imageData = $imageResponse.data[0]
    if ($imageData.b64_json) {
        $bytes = [Convert]::FromBase64String($imageData.b64_json)
        $resolvedPath = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($OutputFile)
        [System.IO.File]::WriteAllBytes($resolvedPath, $bytes)
    }
    elseif ($imageData.url) {
        Invoke-WebRequest -Uri $imageData.url -OutFile $OutputFile -UseBasicParsing
    }
    else {
        Write-Error "Unexpected response format: no b64_json or url in response"
        exit 1
    }
}
else {
    # Chat completions endpoint with modalities (Nano Banana 2 / Gemini)
    $imageBody = @{
        model      = $ImageModel
        messages   = @(
            @{ role = "user"; content = $imagePrompt }
        )
        modalities = @("image", "text")
    } | ConvertTo-Json -Depth 5

    try {
        $imageResponse = Invoke-RestMethod -Uri $chatUrl -Method Post -Headers $headers -Body $imageBody
    }
    catch {
        Write-Error "Failed to generate image: $_"
        exit 1
    }

    # Extract base64 from data URL in choices[0].message.images[0].image_url.url
    $images = $imageResponse.choices[0].message.images
    if (-not $images -or $images.Count -eq 0) {
        Write-Error "No images returned in response."
        exit 1
    }

    $dataUrl = $images[0].image_url.url
    if ($dataUrl -match '^data:image/([^;]+);base64,(.+)$') {
        $returnedMediaType = $Matches[1]  # e.g. "jpeg", "png", "webp"
        $b64 = $Matches[2]
        $bytes = [Convert]::FromBase64String($b64)
        $resolvedPath = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($OutputFile)

        # Determine expected format from output file extension
        $outExt = [System.IO.Path]::GetExtension($OutputFile).TrimStart('.').ToLower()
        $needsConversion = ($outExt -eq "png" -and $returnedMediaType -ne "png") -or
                           ($outExt -eq "jpg" -and $returnedMediaType -notin @("jpg", "jpeg")) -or
                           ($outExt -eq "jpeg" -and $returnedMediaType -notin @("jpg", "jpeg"))

        if ($needsConversion) {
            Write-Host "Note: API returned $returnedMediaType but output expects $outExt. Converting..."
            try {
                Add-Type -AssemblyName System.Drawing
                $ms = New-Object System.IO.MemoryStream(, $bytes)
                $img = [System.Drawing.Image]::FromStream($ms)
                $formatMap = @{
                    "png"  = [System.Drawing.Imaging.ImageFormat]::Png
                    "jpg"  = [System.Drawing.Imaging.ImageFormat]::Jpeg
                    "jpeg" = [System.Drawing.Imaging.ImageFormat]::Jpeg
                    "bmp"  = [System.Drawing.Imaging.ImageFormat]::Bmp
                    "gif"  = [System.Drawing.Imaging.ImageFormat]::Gif
                }
                $targetFormat = $formatMap[$outExt]
                if (-not $targetFormat) { $targetFormat = [System.Drawing.Imaging.ImageFormat]::Png }
                $img.Save($resolvedPath, $targetFormat)
                $img.Dispose()
                $ms.Dispose()
                Write-Host "Conversion complete: $returnedMediaType -> $outExt"
            }
            catch {
                Write-Host "Warning: Image format conversion failed ($_). Saving raw bytes."
                [System.IO.File]::WriteAllBytes($resolvedPath, $bytes)
            }
        }
        else {
            [System.IO.File]::WriteAllBytes($resolvedPath, $bytes)
        }
    }
    else {
        Write-Error "Unexpected image data format: expected base64 data URL"
        exit 1
    }
}

if (-not (Test-Path $OutputFile)) {
    Write-Error "Output file was not created: $OutputFile"
    exit 1
}

$size = (Get-Item $OutputFile).Length
if ($size -eq 0) {
    Write-Error "Output file is empty."
    exit 1
}

Write-Host "Image saved ($size bytes): $OutputFile"
