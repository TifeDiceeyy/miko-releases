# Installs (or updates) Miko on Windows 10/11 for the current user.
#   irm https://raw.githubusercontent.com/TifeDiceeyy/miko-releases/main/install.ps1 | iex
$ErrorActionPreference = "Stop"
$ProgressPreference = "SilentlyContinue"
# Windows PowerShell 5.1 may default to old TLS versions that GitHub refuses.
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
if (-not [Environment]::Is64BitOperatingSystem) { throw "Miko needs 64-bit Windows 10 or 11." }
$url = "https://github.com/TifeDiceeyy/miko-releases/releases/latest/download/Miko-Setup-windows-x64.exe"
$setup = Join-Path $env:TEMP "Miko-Setup.exe"
Write-Host "Downloading Miko (about 124 MB)..."
Invoke-WebRequest -Uri $url -OutFile $setup -UseBasicParsing
Get-Process Miko -ErrorAction SilentlyContinue | Stop-Process -Force
Write-Host "Installing..."
try {
  $p = Start-Process -FilePath $setup -ArgumentList "/S" -Wait -PassThru
} catch {
  if ($_.Exception.Message -match "Application Control|blocked") {
    Write-Host ""
    Write-Host "Windows blocked the Miko installer (Smart App Control or a work/school app policy)." -ForegroundColor Yellow
    Write-Host "Miko's Windows installer isn't code-signed yet, so these protections don't recognise it."
    Write-Host "- Smart App Control: the PC's owner can turn it off in Windows Security > App & browser control"
    Write-Host "  > Smart App Control settings (note: Windows can't turn it back on without a reset), then run this again."
    Write-Host "- Work or school PC: ask your IT administrator to allow Miko."
    Write-Host "Help: support@facemeifaceyou.space"
    Remove-Item $setup -Force -ErrorAction SilentlyContinue
    return
  }
  throw
}
Remove-Item $setup -Force -ErrorAction SilentlyContinue
if ($p.ExitCode -ne 0) { throw "The Miko installer stopped with code $($p.ExitCode)." }
$exe = Join-Path $env:LOCALAPPDATA "Programs\Miko\Miko.exe"
if (-not (Test-Path $exe)) { throw "Miko didn't install where expected ($exe)." }
# Desktop and Start menu shortcuts (created or refreshed every time), with
# the Miko icon (Miko.exe itself may still carry a generic icon).
$icon = Join-Path (Split-Path $exe) "miko.ico"
try { Invoke-WebRequest -Uri "https://facemeifaceyou.space/miko.ico" -OutFile $icon -UseBasicParsing } catch { $icon = $null }
$shell = New-Object -ComObject WScript.Shell
$places = @(
  [Environment]::GetFolderPath("Desktop"),
  (Join-Path ([Environment]::GetFolderPath("Programs")) "")
)
foreach ($folder in $places) {
  if (-not (Test-Path $folder)) { New-Item -ItemType Directory -Path $folder -Force | Out-Null }
  $link = $shell.CreateShortcut((Join-Path $folder "Miko.lnk"))
  $link.TargetPath = $exe
  $link.WorkingDirectory = Split-Path $exe
  $link.IconLocation = if ($icon -and (Test-Path $icon)) { "$icon,0" } else { "$exe,0" }
  $link.Description = "Miko live character studio"
  $link.Save()
}
Write-Host "Shortcuts added to the Desktop and the Start menu."
$ver = (Get-Item $exe).VersionInfo.ProductVersion
Write-Host "Miko $ver is installed. Opening it now."
Start-Process $exe
Write-Host ""
Write-Host "Next: in Miko, press 'Sign in with your browser' and approve the code on the website."
Write-Host "No account yet? Create one at https://facemeifaceyou.space/signup"
