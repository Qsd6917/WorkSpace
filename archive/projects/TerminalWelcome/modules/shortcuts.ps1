
# modules/shortcuts.ps1

function Show-Shortcuts {
    param (
        [string]$ConfigPath = "$PSScriptRoot/../config/default.json"
    )

    if (-not (Test-Path $ConfigPath)) {
        Write-Host "Config not found: $ConfigPath" -ForegroundColor Red
        return
    }

    try {
        $config = Get-Content -Path $ConfigPath -Raw | ConvertFrom-Json
        if (-not $config.shortcuts) {
            Write-Host "No shortcuts configured." -ForegroundColor Yellow
            return
        }
        
        $shortcuts = $config.shortcuts
        
        Write-Host "🔗 快捷入口:" -ForegroundColor Cyan
        for ($i = 0; $i -lt $shortcuts.Count; $i++) {
            Write-Host "[$($i+1)] $($shortcuts[$i].name) -> $($shortcuts[$i].path)" -ForegroundColor White
        }
        
        # In a real interactive session, we might prompt.
        # But for module, we just display or maybe return a function to jump.
        # This function only displays.
        
        return $shortcuts
    }
    catch {
        Write-Host "Error reading config: $_" -ForegroundColor Red
    }
}

function Invoke-Shortcut {
    param (
        $Shortcuts
    )
    
    if (-not $Shortcuts) { return }

    $selection = Read-Host "Select shortcut to jump (1-$($Shortcuts.Count))"
    if ($selection -match "^\d+$" -and $selection -le $Shortcuts.Count -and $selection -gt 0) {
        $path = $Shortcuts[$selection-1].path
        if (Test-Path $path) {
            Write-Host "Jumping to $path..." -ForegroundColor Green
            # We cannot change the parent shell's directory easily from a script unless dot-sourced.
            # But we can return the path for the caller to cd.
            return $path
        } else {
            Write-Host "Path does not exist: $path" -ForegroundColor Red
        }
    }
}
