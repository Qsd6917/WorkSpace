# uninstall.ps1

$ModuleName = "TerminalWelcome"

# Remove Module Directory
$UserModulePath = [System.Environment]::GetFolderPath('MyDocuments')
$ModuleInstallPath = Join-Path $UserModulePath "PowerShell\Modules\$ModuleName"

if (Test-Path $ModuleInstallPath) {
    Remove-Item -Path $ModuleInstallPath -Recurse -Force
    Write-Host "Removed module directory: $ModuleInstallPath" -ForegroundColor Green
} else {
    Write-Warning "Module directory not found: $ModuleInstallPath"
}

# Remove from Profile
$ProfilePath = $PROFILE
if (Test-Path $ProfilePath) {
    $content = Get-Content -Path $ProfilePath -Raw
    $newContent = $content -replace "Import-Module $ModuleName; Show-TerminalWelcome", ""
    $newContent = $newContent -replace "Import-Module $ModuleName", ""
    # Clean up empty lines? Maybe too risky.
    
    Set-Content -Path $ProfilePath -Value $newContent -Force
    Write-Host "Removed from profile: $ProfilePath" -ForegroundColor Green
} else {
    Write-Warning "Profile not found: $ProfilePath"
}

Write-Host "Uninstallation Complete!" -ForegroundColor Cyan
