
# modules/today.ps1

# Import services
if (-not (Get-Command "Get-LunarDate" -ErrorAction SilentlyContinue)) {
    . "$PSScriptRoot/../services/lunar.ps1"
}
if (-not (Get-Command "Get-Weather" -ErrorAction SilentlyContinue)) {
    . "$PSScriptRoot/../services/weather.ps1"
}
if (-not (Get-Command "Get-Quote" -ErrorAction SilentlyContinue)) {
    . "$PSScriptRoot/../services/quotes.ps1"
}

function Show-Today {
    param(
        [string]$City = "Shanghai"
    )

    $date = Get-Date
    $zhCN = [System.Globalization.CultureInfo]::GetCultureInfo("zh-CN")
    $dateStr = $date.ToString("yyyy年M月d日 dddd", $zhCN)
    
    $lunar = Get-LunarDate -Date $date
    $lunarStr = if ($lunar) { $lunar.Formatted } else { "" }
    
    $weather = Get-Weather -City $City
    $quote = Get-Quote

    Write-Host "📅 日期: $dateStr" -ForegroundColor Cyan
    if ($lunarStr) {
        Write-Host "🌙 农历: $lunarStr" -ForegroundColor DarkCyan
    }
    if ($weather) {
        Write-Host "🌤️ 天气: $weather" -ForegroundColor Yellow
    }
    if ($quote) {
        Write-Host ""
        Write-Host "❝ $($quote.text) ❞" -ForegroundColor Green
        Write-Host "   — $($quote.author)" -ForegroundColor DarkGreen
    }
    Write-Host ""
}
