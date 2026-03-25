[CmdletBinding()]
param(
    [switch]$SkipCommonTools,
    [switch]$SkipSkillTools,
    [switch]$Force
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

function Update-ProcessPath {
    $machinePath = [System.Environment]::GetEnvironmentVariable("Path", "Machine")
    $userPath = [System.Environment]::GetEnvironmentVariable("Path", "User")
    $combined = @($machinePath, $userPath) | Where-Object { $_ } | Join-String -Separator ';'
    if ($combined) {
        $env:Path = $combined
    }
}

function Test-CommandAvailable {
    param(
        [Parameter(Mandatory = $true)]
        [string]$Name
    )

    return [bool](Get-Command $Name -ErrorAction SilentlyContinue)
}

function Ensure-WingetPackage {
    param(
        [Parameter(Mandatory = $true)]
        [string]$Id,

        [Parameter(Mandatory = $true)]
        [string[]]$Commands,

        [Parameter(Mandatory = $true)]
        [string]$Label
    )

    $alreadyInstalled = $false
    foreach ($command in $Commands) {
        if (Test-CommandAvailable -Name $command) {
            $alreadyInstalled = $true
            break
        }
    }

    if ($alreadyInstalled -and -not $Force) {
        Write-Host "[skip] $Label already available"
        return
    }

    Write-Host "[install] $Label ($Id)"
    $arguments = @(
        "install",
        "--id", $Id,
        "--exact",
        "--accept-package-agreements",
        "--accept-source-agreements",
        "--silent"
    )

    if ($Force) {
        $arguments += "--force"
    }

    & winget @arguments
    Update-ProcessPath
}

function Ensure-NpmGlobalPackage {
    param(
        [Parameter(Mandatory = $true)]
        [string]$PackageName,

        [Parameter(Mandatory = $true)]
        [string]$CommandName
    )

    if (-not (Test-CommandAvailable -Name "npm")) {
        throw "npm is required before installing $PackageName. Install Node.js first."
    }

    if ((Test-CommandAvailable -Name $CommandName) -and -not $Force) {
        Write-Host "[skip] npm package $PackageName already available"
        return
    }

    Write-Host "[install] npm package $PackageName"
    & npm install -g $PackageName
    Update-ProcessPath
}

if (-not (Test-CommandAvailable -Name "winget")) {
    throw "winget is required for this script. Install App Installer from Microsoft first."
}

$commonPackages = @(
    @{ Id = "Git.Git"; Commands = @("git"); Label = "Git" },
    @{ Id = "GitHub.cli"; Commands = @("gh"); Label = "GitHub CLI" },
    @{ Id = "OpenJS.NodeJS.LTS"; Commands = @("node", "npm"); Label = "Node.js LTS" },
    @{ Id = "Python.Python.3.12"; Commands = @("python"); Label = "Python 3" },
    @{ Id = "BurntSushi.ripgrep.MSVC"; Commands = @("rg"); Label = "ripgrep" },
    @{ Id = "jqlang.jq"; Commands = @("jq"); Label = "jq" }
)

$skillPackages = @(
    @{ Id = "Gyan.FFmpeg"; Commands = @("ffmpeg"); Label = "FFmpeg" }
)

if (-not $SkipCommonTools) {
    foreach ($package in $commonPackages) {
        Ensure-WingetPackage -Id $package.Id -Commands $package.Commands -Label $package.Label
    }
}

if (-not $SkipSkillTools) {
    foreach ($package in $skillPackages) {
        Ensure-WingetPackage -Id $package.Id -Commands $package.Commands -Label $package.Label
    }

    Ensure-NpmGlobalPackage -PackageName "@mermaid-js/mermaid-cli" -CommandName "mmdc"
}

$expectedCommands = @()
if (-not $SkipCommonTools) {
    $expectedCommands += @("git", "gh", "node", "npm", "python", "rg", "jq")
}
if (-not $SkipSkillTools) {
    $expectedCommands += @("ffmpeg", "mmdc")
}

$status = foreach ($command in $expectedCommands) {
    [PSCustomObject]@{
        Command = $command
        Available = Test-CommandAvailable -Name $command
    }
}

Write-Host ""
Write-Host "Tool status:"
$status | Format-Table -AutoSize

Write-Host ""
Write-Host "Next step: copy .env.example to .env and set openrouter_url/openrouter_key if you plan to use AI image generation."