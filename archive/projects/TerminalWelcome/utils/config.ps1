# utils/config.ps1

function Get-TerminalWelcomeConfig {
    param (
        [string]$ConfigPath = "$PSScriptRoot/../config/default.json"
    )

    if (Test-Path $ConfigPath) {
        try {
            $jsonContent = Get-Content -Path $ConfigPath -Raw -ErrorAction Stop
            $config = $jsonContent | ConvertFrom-Json
            return $config
        }
        catch {
            Write-Error "Failed to load config from $ConfigPath. Error: $_"
            return $null
        }
    }
    else {
        Write-Warning "Config file not found at $ConfigPath"
        return $null
    }
}

function Set-TerminalWelcomeConfig {
    param (
        [Parameter(Mandatory=$true)]
        [PSCustomObject]$Config,
        [string]$ConfigPath = "$PSScriptRoot/../config/default.json"
    )

    try {
        $jsonContent = $Config | ConvertTo-Json -Depth 10
        $jsonContent | Set-Content -Path $ConfigPath -Encoding UTF8 -ErrorAction Stop
        Write-Host "Config saved successfully to $ConfigPath" -ForegroundColor Green
    }
    catch {
        Write-Error "Failed to save config to $ConfigPath. Error: $_"
    }
}

# Export functions if this script is dot-sourced
Export-ModuleMember -Function Get-TerminalWelcomeConfig, Set-TerminalWelcomeConfig -ErrorAction SilentlyContinue
