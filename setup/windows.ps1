# Install the tools Microsoft.Powershell_profile.ps1 expects on Windows. Safe to re-run.
# Run from PowerShell 7 (pwsh):  .\setup\windows.ps1
$ErrorActionPreference = 'Stop'

function Update-SessionPath {
    $env:Path = [Environment]::GetEnvironmentVariable('Path', 'Machine') + ';' +
                [Environment]::GetEnvironmentVariable('Path', 'User')
}

$wingetPackages = @(
    'Git.Git'
    'JanDeDobbeleer.OhMyPosh'
    'junegunn.fzf'
    'sharkdp.fd'
    'BurntSushi.ripgrep.MSVC'
    'Atuinsh.Atuin'
    'Neovim.Neovim'
    'GoLang.Go'
    'Rustlang.Rustup'
)

foreach ($id in $wingetPackages) {
    winget list --id $id --exact --accept-source-agreements *> $null
    if ($LASTEXITCODE -eq 0) {
        Write-Host "$id already installed" -ForegroundColor DarkGray
        continue
    }
    Write-Host "Installing $id" -ForegroundColor Cyan
    winget install --id $id --exact --source winget --accept-package-agreements --accept-source-agreements
}
Update-SessionPath

$modules = @('posh-git', 'Terminal-Icons', 'Z', 'PSFzf')
foreach ($m in $modules) {
    if (-not (Get-Module -ListAvailable -Name $m)) {
        Write-Host "Installing module $m" -ForegroundColor Cyan
        Install-Module -Name $m -Scope CurrentUser -Force
    }
}
# PSFzf + predictive IntelliSense need a recent PSReadLine
if (-not (Get-Module -ListAvailable -Name PSReadLine | Where-Object Version -ge '2.2.0')) {
    Install-Module -Name PSReadLine -AllowPrerelease -Scope CurrentUser -Force -SkipPublisherCheck
}

if (-not (Get-Command cheat -ErrorAction SilentlyContinue)) {
    Write-Host 'Installing cheat' -ForegroundColor Cyan
    go install github.com/cheat/cheat/cmd/cheat@latest
}

oh-my-posh font install JetBrainsMono

$repo = Split-Path -Parent $PSScriptRoot
Write-Host "`nDone. Next steps:" -ForegroundColor Green
Write-Host "  1. Link configs (needs Developer Mode or an admin shell):"
Write-Host "       $repo\create_symlinks_windows.ps1 $repo"
Write-Host "     (replaces existing PowerShell profile, nvim config, atuin config, ...)"
Write-Host "  2. Atuin sync: atuin login -u <user>; atuin import auto; atuin sync"
Write-Host "  Do NOT run 'atuin setup' - it appends to the profile, which is a symlink into this repo."
