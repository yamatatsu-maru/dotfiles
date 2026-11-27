if (-not (Get-Module -Name posh-git) -and (Get-Module -ListAvailable -Name posh-git)) {
    Import-Module posh-git
}

if ((Get-Command fzf -CommandType Application -ErrorAction SilentlyContinue) -and
    (Get-Module -ListAvailable -Name PSFzf)) {
    Import-Module PSFzf
    Set-PsFzfOption -PSReadlineChordProvider 'Ctrl+t' -PSReadlineChordReverseHistory 'Ctrl+r'
}

if (Get-Command zoxide -CommandType Application -ErrorAction SilentlyContinue) {
    $zoxideInit = zoxide init powershell | Out-String
    if ($LASTEXITCODE -eq 0 -and $zoxideInit.Trim()) {
        Invoke-Expression $zoxideInit
    }
}
