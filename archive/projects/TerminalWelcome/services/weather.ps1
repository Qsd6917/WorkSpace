
function Get-Weather {
    param (
        [string]$City
    )

    if ([string]::IsNullOrWhiteSpace($City)) {
        return $null
    }

    try {
        # Fetch weather with a 5-second timeout
        # format=3 returns a one-line weather report: "City: Condition Temp"
        $encodedCity = [uri]::EscapeDataString($City)
        $uri = "https://wttr.in/$encodedCity?format=3&m&lang=zh"
        $response = Invoke-RestMethod -Uri $uri -TimeoutSec 5 -ErrorAction Stop
        
        if ([string]::IsNullOrWhiteSpace($response)) {
            return $null
        }
        return $response.Trim()
    }
    catch {
        return $null
    }
}
