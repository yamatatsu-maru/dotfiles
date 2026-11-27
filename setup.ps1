#Requires -Version 7.0
[CmdletBinding(SupportsShouldProcess)]
param([switch]$SkipInstall)

$ErrorActionPreference = 'Stop'

if (-not $IsWindows) {
    throw 'Run this script in Windows PowerShell 7 (pwsh).'
}

$configRoot = $env:XDG_CONFIG_HOME
if (-not $configRoot) {
    $configRoot = $env:LOCALAPPDATA
}
$appName = $env:NVIM_APPNAME
if (-not $appName) {
    $appName = 'nvim'
}
$configDir = Join-Path $configRoot $appName
$source = Join-Path $PSScriptRoot 'nvim/windows/init.lua'
$target = Join-Path $configDir 'init.lua'
$legacy = Join-Path $configDir 'init.vim'

if (Get-Item -LiteralPath $legacy -Force -ErrorAction SilentlyContinue) {
    throw "Existing Neovim configuration: $legacy"
}
$existing = Get-Item -LiteralPath $target -Force -ErrorAction SilentlyContinue
if ($existing) {
    if ($existing.PSIsContainer -or
        (Get-FileHash -LiteralPath $source).Hash -ne (Get-FileHash -LiteralPath $target).Hash) {
        throw "Existing Neovim configuration differs: $target"
    }
}

if (-not $SkipInstall -and -not (Get-Command nvim.exe -CommandType Application -ErrorAction SilentlyContinue)) {
    if ($PSCmdlet.ShouldProcess('Neovim.Neovim', 'Install with WinGet')) {
        $winget = Get-Command winget.exe -CommandType Application -ErrorAction SilentlyContinue
        if (-not $winget) {
            throw 'WinGet is unavailable. Install App Installer or use -SkipInstall.'
        }
        & $winget.Source install --id Neovim.Neovim --exact --source winget
        if ($LASTEXITCODE -ne 0) {
            throw "WinGet failed with exit code $LASTEXITCODE."
        }
        Write-Host 'Open a new terminal to pick up any PATH changes.'
    }
}

if (-not $SkipInstall -and -not (Get-Module -ListAvailable -Name posh-git)) {
    if ($PSCmdlet.ShouldProcess('posh-git', 'Install from PowerShell Gallery for the current user')) {
        Install-Module -Name posh-git -Repository PSGallery -Scope CurrentUser
    }
}

if ($existing) {
    Write-Host "Neovim configuration is already in place: $target"
} elseif ($PSCmdlet.ShouldProcess($target, 'Copy Neovim configuration')) {
    [void][IO.Directory]::CreateDirectory($configDir)
    [IO.File]::Copy($source, $target)
    Write-Host "Installed Neovim configuration: $target"
}
