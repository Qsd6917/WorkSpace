# install.ps1

$ModuleName = "TerminalWelcome"
$SourcePath = $PSScriptRoot

# Determine User Module Path
$UserModulePath = [System.Environment]::GetFolderPath('MyDocuments')
$ModuleInstallPath = Join-Path $UserModulePath "PowerShell\Modules\$ModuleName"

if (-not (Test-Path $ModuleInstallPath)) {
    New-Item -Path $ModuleInstallPath -ItemType Directory -Force | Out-Null
}

# Copy Files
$FilesToCopy = @(
    "TerminalWelcome.psm1",
    "TerminalWelcome.psd1",
    "config",
    "data",
    "modules",
    "services",
    "utils"
)

foreach ($item in $FilesToCopy) {
    $src = Join-Path $SourcePath $item
    if (Test-Path $src) {
        Copy-Item -Path $src -Destination $ModuleInstallPath -Recurse -Force
    }
}

Write-Host "Module installed to $ModuleInstallPath" -ForegroundColor Green

# Update Profile
$ProfilePath = $PROFILE
if (-not (Test-Path $ProfilePath)) {
    New-Item -Path $ProfilePath -ItemType File -Force | Out-Null
}

$ProfileContent = Get-Content -Path $ProfilePath -Raw -ErrorAction SilentlyContinue
$ImportCmd = "Import-Module $ModuleName; Show-TerminalWelcome"

if ($ProfileContent -notmatch "Import-Module $ModuleName") {
    Add-Content -Path $ProfilePath -Value "`n$ImportCmd"
    Write-Host "Added to profile: $ProfilePath" -ForegroundColor Green
} else {
    Write-Host "Profile already configured." -ForegroundColor Yellow
}

Write-Host "Installation Complete! Type 'welcome' to start." -ForegroundColor Cyan
