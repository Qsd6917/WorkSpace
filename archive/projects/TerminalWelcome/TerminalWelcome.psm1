# TerminalWelcome.psm1

# Define module root
$ModuleRoot = $PSScriptRoot

# Import Utils
. "$ModuleRoot/utils/config.ps1"
. "$ModuleRoot/utils/render.ps1"
. "$ModuleRoot/utils/typewriter.ps1"

# Import Services
. "$ModuleRoot/services/theme.ps1"
. "$ModuleRoot/services/lunar.ps1"
. "$ModuleRoot/services/weather.ps1"
. "$ModuleRoot/services/quotes.ps1"

# Import Modules
# We will dynamically import or just source all known modules
$ModuleFiles = Get-ChildItem -Path "$ModuleRoot/modules" -Filter "*.ps1"
foreach ($file in $ModuleFiles) {
    . $file.FullName
}

# Define Config Path
$UserConfigDir = "$HOME/.TerminalWelcome"
$UserConfigPath = "$UserConfigDir/config.json"
$DefaultConfigPath = "$ModuleRoot/config/default.json"

function Initialize-TerminalWelcomeConfig {
    if (-not (Test-Path $UserConfigDir)) {
        New-Item -Path $UserConfigDir -ItemType Directory -Force | Out-Null
    }

    if (-not (Test-Path $UserConfigPath)) {
        if (Test-Path $DefaultConfigPath) {
            Copy-Item -Path $DefaultConfigPath -Destination $UserConfigPath
        } else {
            # Fallback default if file is missing
            $defaultConfig = @{
                username = $env:USERNAME
                theme = "default"
                setup_completed = $false
                modules = @("greeting", "today", "system", "shortcuts")
                weather = @{ city = "Shanghai"; api_key = "" }
                shortcuts = @()
            }
            $defaultConfig | ConvertTo-Json -Depth 5 | Set-Content -Path $UserConfigPath
        }
    }
}

function Start-SetupWizard {
    param([string]$ConfigPath)

    Write-Host "Welcome to TerminalWelcome Setup!" -ForegroundColor Cyan
    
    $config = Get-TerminalWelcomeConfig -ConfigPath $ConfigPath
    if (-not $config) { return }

    $name = Read-Host "Enter your name [$($config.username)]"
    if (-not [string]::IsNullOrWhiteSpace($name)) {
        $config.username = $name
    }

    $city = Read-Host "Enter your city for weather [$($config.weather.city)]"
    if (-not [string]::IsNullOrWhiteSpace($city)) {
        $config.weather.city = $city
    }
    
    # Theme Selection
    Write-Host "Select a theme:" -ForegroundColor Yellow
    $themes = Get-Content -Path "$ModuleRoot/data/themes.json" | ConvertFrom-Json
    $themeNames = $themes.PSObject.Properties.Name
    for ($i = 0; $i -lt $themeNames.Count; $i++) {
        Write-Host "[$($i+1)] $($themeNames[$i])"
    }
    $themeChoice = Read-Host "Enter number [1]"
    if ([string]::IsNullOrWhiteSpace($themeChoice)) { $themeChoice = 1 }
    
    if ($themeChoice -match "^\d+$" -and $themeChoice -le $themeNames.Count) {
        $config.theme = $themeNames[$themeChoice-1]
    }

    $config.setup_completed = $true
    
    Set-TerminalWelcomeConfig -Config $config -ConfigPath $ConfigPath
    Write-Host "Setup completed!" -ForegroundColor Green
    Start-Sleep -Seconds 1
    Clear-Host
}

function Show-TerminalWelcome {
    # Ensure config exists
    Initialize-TerminalWelcomeConfig
    
    # Load Config
    $config = Get-TerminalWelcomeConfig -ConfigPath $UserConfigPath
    
    # Run Setup if needed
    if (-not $config.setup_completed) {
        Start-SetupWizard -ConfigPath $UserConfigPath
        # Reload config after setup
        $config = Get-TerminalWelcomeConfig -ConfigPath $UserConfigPath
    }

    # Load Theme
    Load-Themes -Path "$ModuleRoot/data/themes.json"
    if ($config.theme) {
        Set-Theme -ThemeName $config.theme
    }

    # Display Modules
    if ($config.modules) {
        foreach ($modName in $config.modules) {
            switch ($modName) {
                "greeting" {
                    if (Get-Command "Show-Greeting" -ErrorAction SilentlyContinue) {
                        Show-Greeting -Name $config.username
                    }
                }
                "today" {
                    if (Get-Command "Show-Today" -ErrorAction SilentlyContinue) {
                        Show-Today -City $config.weather.city
                    }
                }
                "system" {
                    if (Get-Command "Show-SystemInfo" -ErrorAction SilentlyContinue) {
                        Show-SystemInfo
                    }
                }
                "shortcuts" {
                    if (Get-Command "Show-Shortcuts" -ErrorAction SilentlyContinue) {
                        Show-Shortcuts -ConfigPath $UserConfigPath | Out-Null
                    }
                }
                Default {
                    # Try to find a function named Show-$modName
                    $funcName = "Show-$modName"
                    if (Get-Command $funcName -ErrorAction SilentlyContinue) {
                        & $funcName | Out-Null
                    }
                }
            }
        }
    }
}

# Create Alias
New-Alias -Name welcome -Value Show-TerminalWelcome -Force -ErrorAction SilentlyContinue

Export-ModuleMember -Function Show-TerminalWelcome -Alias welcome
