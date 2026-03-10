
function Get-Quote {
    param (
        [string]$Path = "$PSScriptRoot/../data/quotes.json"
    )

    # Resolve absolute path if relative path is provided, but PSScriptRoot is absolute.
    # However, if $Path is passed explicitly, use it.
    
    if (-not (Test-Path $Path)) {
        return $null
    }

    try {
        $json = Get-Content -Path $Path -Raw -ErrorAction Stop | ConvertFrom-Json
        if ($null -ne $json -and $json.Count -gt 0) {
            return $json | Get-Random
        }
        return $null
    }
    catch {
        return $null
    }
}
