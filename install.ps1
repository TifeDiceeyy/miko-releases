# Installs (or updates) Miko on Windows 10/11 for the current user.
#   irm https://raw.githubusercontent.com/TifeDiceeyy/miko-releases/main/install.ps1 | iex
$ErrorActionPreference = "Stop"
$ProgressPreference = "SilentlyContinue"
if (-not [Environment]::Is64BitOperatingSystem) { throw "Miko needs 64-bit Windows 10 or 11." }
$url = "https://github.com/TifeDiceeyy/miko-releases/releases/latest/download/Miko-Setup-windows-x64.exe"
$setup = Join-Path $env:TEMP "Miko-Setup.exe"
Write-Host "Downloading Miko (about 125 MB)..."
Invoke-WebRequest -Uri $url -OutFile $setup -UseBasicParsing
Get-Process Miko -ErrorAction SilentlyContinue | Stop-Process -Force
Write-Host "Installing..."
$p = Start-Process -FilePath $setup -ArgumentList "/S" -Wait -PassThru
Remove-Item $setup -Force -ErrorAction SilentlyContinue
if ($p.ExitCode -ne 0) { throw "The Miko installer stopped with code $($p.ExitCode)." }
$exe = Join-Path $env:LOCALAPPDATA "Programs\Miko\Miko.exe"
if (-not (Test-Path $exe)) { throw "Miko didn't install where expected ($exe)." }
Write-Host "Miko is installed. Opening it now."
Start-Process $exe
Write-Host ""
Write-Host "Next: in Miko, press 'Sign in with your browser' and approve the code on the website."
Write-Host "No account yet? Create one at https://facemeifaceyou.space/signup"
