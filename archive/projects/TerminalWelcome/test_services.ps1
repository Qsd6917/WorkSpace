
$ScriptDir = $PSScriptRoot
if (-not $ScriptDir) { $ScriptDir = Get-Location }

Write-Host "--- Testing Services ---" -ForegroundColor Cyan

# 1. Location
Write-Host "`n[Location Service]" -ForegroundColor Yellow
try {
    . (Join-Path $ScriptDir "services\location.ps1")
    $loc = Get-Location
    if ($loc) {
        Write-Host "City: $($loc.city)"
        Write-Host "Country: $($loc.country)"
        Write-Host "IP: $($loc.query)"
    } else {
        Write-Warning "Failed to fetch location."
    }
} catch {
    Write-Error "Error in Location Service: $_"
}

# 2. Weather
Write-Host "`n[Weather Service]" -ForegroundColor Yellow
try {
    . (Join-Path $ScriptDir "services\weather.ps1")
    # Use location if available, otherwise default to Beijing
    $city = if ($loc -and $loc.city) { $loc.city } else { "Beijing" }
    Write-Host "Fetching weather for: $city"
    $weather = Get-Weather -City $city
    if ($weather) {
        Write-Host "Weather: $weather"
    } else {
        Write-Warning "Failed to fetch weather."
    }
} catch {
    Write-Error "Error in Weather Service: $_"
}

# 3. Lunar
Write-Host "`n[Lunar Service]" -ForegroundColor Yellow
try {
    . (Join-Path $ScriptDir "services\lunar.ps1")
    $lunar = Get-LunarDate
    if ($lunar) {
        Write-Host "Lunar Date: $($lunar.Formatted)"
        Write-Host "Zodiac: $($lunar.Zodiac)"
        Write-Host "Raw: Year=$($lunar.Year), Month=$($lunar.Month), Day=$($lunar.Day)"
    } else {
        Write-Warning "Failed to calculate lunar date."
    }
} catch {
    Write-Error "Error in Lunar Service: $_"
}

# 4. Quotes
Write-Host "`n[Quotes Service]" -ForegroundColor Yellow
try {
    . (Join-Path $ScriptDir "services\quotes.ps1")
    $quote = Get-Quote
    if ($quote) {
        Write-Host "Quote: $($quote.text)"
        Write-Host "Author: $($quote.author)"
    } else {
        Write-Warning "Failed to fetch quote."
    }
} catch {
    Write-Error "Error in Quotes Service: $_"
}

Write-Host "`n--- Test Complete ---" -ForegroundColor Cyan
