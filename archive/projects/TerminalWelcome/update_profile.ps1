# update_profile.ps1

$ProfilePath = $PROFILE
Write-Host "Checking profile at: $ProfilePath" -ForegroundColor Cyan

if (Test-Path $ProfilePath) {
    $content = Get-Content -Path $ProfilePath -Raw
    if (-not $content) { $content = "" }
    
    $target = "Import-Module TerminalWelcome; Show-TerminalWelcome"
    $replacement = "Import-Module TerminalWelcome"
    
    if ($content.Contains($target)) {
        $newContent = $content.Replace($target, $replacement)
        Set-Content -Path $ProfilePath -Value $newContent -Force
        Write-Host "Profile updated: Auto-start removed." -ForegroundColor Green
    } elseif ($content -notmatch "Import-Module TerminalWelcome") {
        Add-Content -Path $ProfilePath -Value "`nImport-Module TerminalWelcome"
        Write-Host "Profile updated: Module import added." -ForegroundColor Green
    } else {
        Write-Host "Profile already verified." -ForegroundColor Yellow
    }
} else {
    Write-Warning "Profile not found."
}
