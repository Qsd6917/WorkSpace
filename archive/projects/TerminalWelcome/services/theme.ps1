
# services/theme.ps1

$ThemeService = @{
    CurrentTheme = $null
    Themes = $null
}

function Load-Themes {
    param (
        [string]$Path
    )

    if (-not (Test-Path $Path)) {
        Write-Error "Theme file not found: $Path"
        return
    }

    try {
        $jsonContent = Get-Content -Path $Path -Raw -ErrorAction Stop | ConvertFrom-Json
        # Convert PSCustomObject to Hashtable for easier access if needed, but PSObject is fine.
        # However, accessing dynamic properties is easier with PSObject.
        $ThemeService.Themes = $jsonContent
        
        Write-Host "Themes loaded successfully." -ForegroundColor Gray
    }
    catch {
        Write-Error "Failed to load themes: $_"
    }
}

function Set-Theme {
    param (
        [string]$ThemeName
    )

    if ($null -eq $ThemeService.Themes) {
        Write-Error "Themes are not loaded. Call Load-Themes first."
        return
    }
    
    # Check if property exists
    if ($ThemeService.Themes.PSObject.Properties.Name -notcontains $ThemeName) {
        Write-Error "Theme '$ThemeName' not found."
        return
    }

    $ThemeService.CurrentTheme = $ThemeService.Themes.$ThemeName
    # Output confirmation
    Write-Host "Theme set to '$ThemeName'." -ForegroundColor Cyan
}

function Get-ThemeColor {
    param (
        [string]$Key
    )

    if ($null -eq $ThemeService.CurrentTheme) {
        return "White" # Default fallback
    }

    # Check if the key exists in the current theme
    if ($ThemeService.CurrentTheme.PSObject.Properties.Name -contains $Key) {
        return $ThemeService.CurrentTheme.$Key
    }

    return "White"
}
