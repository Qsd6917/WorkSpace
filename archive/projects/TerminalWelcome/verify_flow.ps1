# verify_flow.ps1

$ScriptRoot = $PSScriptRoot
$TestHome = Join-Path $ScriptRoot "test_home"

# Setup Test Environment
if (Test-Path $TestHome) { Remove-Item -Path $TestHome -Recurse -Force }
New-Item -Path $TestHome -ItemType Directory -Force | Out-Null

$env:HOME = $TestHome
$env:USERPROFILE = $TestHome # Some tools use USERPROFILE

# Try to force update HOME
try {
    Remove-Variable HOME -Force -ErrorAction SilentlyContinue
    Set-Variable HOME -Value $TestHome -Option ReadOnly -Force
} catch {
    Write-Warning "Could not update `$HOME variable."
}

# Import Module
Write-Host "Importing Module..." -ForegroundColor Cyan
Import-Module "$ScriptRoot/TerminalWelcome.psd1" -Force

# Verify Show-TerminalWelcome
Write-Host "Running Show-TerminalWelcome (First Run)..." -ForegroundColor Cyan
# This will trigger the interactive setup wizard. Since we can't interact, 
# we need to mock Read-Host or pre-populate the config.

# Pre-populate config to skip wizard for automated test
$ConfigDir = Join-Path $TestHome ".TerminalWelcome"
New-Item -Path $ConfigDir -ItemType Directory -Force | Out-Null
$ConfigPath = Join-Path $ConfigDir "config.json"

$testConfig = @{
    username = "TestUser"
    theme = "Ocean"
    setup_completed = $true
    modules = @("greeting", "today", "system", "shortcuts")
    weather = @{ city = "Beijing"; api_key = "" }
    shortcuts = @(
        @{ name = "Test"; path = "C:/" }
    )
}
$testConfig | ConvertTo-Json | Set-Content -Path $ConfigPath

# Run Show-TerminalWelcome
Write-Host "HOME: $env:HOME"
Write-Host "Config Path: $ConfigPath"
Get-Content $ConfigPath

Show-TerminalWelcome

Write-Host "Verification Complete!" -ForegroundColor Green

# Cleanup
Remove-Item -Path $TestHome -Recurse -Force
