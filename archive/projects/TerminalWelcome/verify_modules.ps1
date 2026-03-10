
# verify_modules.ps1
$ErrorActionPreference = "Stop"

Write-Host "Verifying Modules..." -ForegroundColor Cyan

# 1. Verify Banner
Write-Host "`n[1] Testing Banner Module" -ForegroundColor Yellow
. "$PSScriptRoot/modules/banner.ps1"
Show-Banner -Name "TEST" -Style "Standard"

# 2. Verify Greeting
Write-Host "`n[2] Testing Greeting Module" -ForegroundColor Yellow
. "$PSScriptRoot/modules/greeting.ps1"
Show-Greeting -Name "Tester"

# 3. Verify Today
Write-Host "`n[3] Testing Today Module" -ForegroundColor Yellow
. "$PSScriptRoot/modules/today.ps1"
Show-Today -City "Beijing"

# 4. Verify System
Write-Host "`n[4] Testing System Module" -ForegroundColor Yellow
. "$PSScriptRoot/modules/system.ps1"
Show-SystemInfo

# 5. Verify Shortcuts
Write-Host "`n[5] Testing Shortcuts Module" -ForegroundColor Yellow
. "$PSScriptRoot/modules/shortcuts.ps1"
$shortcuts = Show-Shortcuts -ConfigPath "$PSScriptRoot/config/default.json"
if ($shortcuts.Count -ge 2) {
    Write-Host "Shortcuts loaded successfully: $($shortcuts.Count) found." -ForegroundColor Green
} else {
    Write-Host "Shortcuts check failed." -ForegroundColor Red
}

Write-Host "`nAll checks completed." -ForegroundColor Cyan
