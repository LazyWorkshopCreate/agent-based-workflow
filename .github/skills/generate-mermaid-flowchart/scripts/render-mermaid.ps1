<#
.SYNOPSIS
    Render a Mermaid diagram file (.mmd) to PNG or SVG.

.DESCRIPTION
    Uses the local Mermaid CLI (mmdc) to render Mermaid syntax into an image file.
    Requires @mermaid-js/mermaid-cli to be installed.

.PARAMETER InputFile
    Path to a .mmd file containing Mermaid diagram syntax.

.PARAMETER OutputFile
    Path for the rendered output image. Defaults to the input filename
    with the target format extension.

.PARAMETER Format
    Output format: png or svg. Defaults to png.

.EXAMPLE
    .\render-mermaid.ps1 -InputFile .\delivery-lifecycle.mmd
    .\render-mermaid.ps1 -InputFile .\diagram.mmd -OutputFile .\out.svg -Format svg
#>

param(
    [Parameter(Mandatory = $true)]
    [string]$InputFile,

    [Parameter(Mandatory = $false)]
    [string]$OutputFile = "",

    [Parameter(Mandatory = $false)]
    [ValidateSet("png", "svg")]
    [string]$Format = "png"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

# --- Validate input ---
if (-not (Test-Path $InputFile)) {
    Write-Error "Input file not found: $InputFile"
    exit 1
}

if (-not (Get-Command "mmdc" -ErrorAction SilentlyContinue)) {
    Write-Error "mmdc not found. Install: npm install -g @mermaid-js/mermaid-cli"
    exit 1
}

# --- Determine output path ---
if (-not $OutputFile) {
    $baseName = [System.IO.Path]::GetFileNameWithoutExtension($InputFile)
    $dir = [System.IO.Path]::GetDirectoryName($InputFile)
    if (-not $dir) { $dir = "." }
    $OutputFile = Join-Path $dir "$baseName.$Format"
}

$outputExtension = [System.IO.Path]::GetExtension($OutputFile).TrimStart('.').ToLower()
if ($outputExtension -and $outputExtension -ne $Format) {
    Write-Error "Output file extension .$outputExtension does not match requested format .$Format"
    exit 1
}

# --- Ensure output directory exists ---
$outDir = [System.IO.Path]::GetDirectoryName($OutputFile)
if ($outDir -and -not (Test-Path $outDir)) {
    New-Item -ItemType Directory -Path $outDir -Force | Out-Null
}

# --- Render with mmdc ---
Write-Host "Using Mermaid CLI (mmdc)..."
& mmdc -i $InputFile -o $OutputFile -e $Format

if ($LASTEXITCODE -ne 0) {
    Write-Error "mmdc failed with exit code $LASTEXITCODE"
    exit 1
}

if (-not (Test-Path $OutputFile)) {
    Write-Error "Output file was not created: $OutputFile"
    exit 1
}

$size = (Get-Item $OutputFile).Length
if ($size -eq 0) {
    Remove-Item $OutputFile -Force
    Write-Error "Output file is empty — the Mermaid syntax may be invalid."
    exit 1
}

if ($Format -eq "png") {
    $signature = [System.IO.File]::ReadAllBytes($OutputFile) | Select-Object -First 8
    $isPng = $signature.Count -eq 8 -and
        $signature[0] -eq 137 -and $signature[1] -eq 80 -and $signature[2] -eq 78 -and $signature[3] -eq 71 -and
        $signature[4] -eq 13 -and $signature[5] -eq 10 -and $signature[6] -eq 26 -and $signature[7] -eq 10
    if (-not $isPng) {
        Remove-Item $OutputFile -Force
        Write-Error "Rendered output did not match PNG signature."
        exit 1
    }
}

Write-Host "Rendered ($size bytes): $OutputFile"
