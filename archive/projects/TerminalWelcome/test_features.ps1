
# test_features.ps1
Remove-Module PSReadLine -ErrorAction SilentlyContinue

$ScriptDir = $PSScriptRoot
if (-not $ScriptDir) { $ScriptDir = Get-Location }

# Load services
. (Join-Path $ScriptDir "services\theme.ps1")

# Load utils
. (Join-Path $ScriptDir "utils\render.ps1")
. (Join-Path $ScriptDir "utils\typewriter.ps1")

# Test Theme Loading
Write-Host "Loading Themes..." -ForegroundColor Gray
Load-Themes -Path (Join-Path $ScriptDir "data\themes.json")

# Test Theme Setting
Write-Host "Setting Theme to Ocean..." -ForegroundColor Gray
Set-Theme -ThemeName "Ocean"

# Test Render
Write-Host "`nTesting Render:" -ForegroundColor Gray
Write-Color -Text "This is Primary Color text" -ColorKey "Primary"
Write-Color -Text "This is Secondary Color text" -ColorKey "Secondary"
Write-Color -Text "This is Accent Color text" -ColorKey "Accent"

# Test Border
Write-Host "`nTesting Border:" -ForegroundColor Gray
Show-Border -Text "Welcome to Terminal!" -Title "INFO"

# Test Typewriter
Write-Host "`nTesting Typewriter:" -ForegroundColor Gray
Write-Typewriter -Text "Initializing system core... please wait." -Delay 10

# Test Progress Bar
Write-Host "`nTesting Progress Bar:" -ForegroundColor Gray
Show-ProgressBar -Total 20 -Activity "Loading Modules" -Delay 20

# Switch Theme
Write-Host "`nSwitching Theme to Sunset..." -ForegroundColor Gray
Set-Theme -ThemeName "Sunset"
Show-Border -Text "Theme Changed to Sunset!" -Title "UPDATE"

Write-Host "`nTest Complete." -ForegroundColor Green
