
# modules/greeting.ps1
param (
    [string]$Name = $env:USERNAME
)

# Import typewriter utility if not already imported
if (-not (Get-Command "Write-Typewriter" -ErrorAction SilentlyContinue)) {
    . "$PSScriptRoot/../utils/typewriter.ps1"
}

function Show-Greeting {
    param(
        [string]$Name = $env:USERNAME
    )
    
    $hour = (Get-Date).Hour
    $greeting = "你好"
    if ($hour -ge 5 -and $hour -lt 12) { $greeting = "早上好" }
    elseif ($hour -ge 12 -and $hour -lt 18) { $greeting = "下午好" }
    elseif ($hour -ge 18 -and $hour -lt 22) { $greeting = "晚上好" }
    else { $greeting = "晚安" }

    $emojis = @("👋", "🚀", "💻", "✨", "🔥", "🌟")
    $emoji = $emojis | Get-Random

    $message = "$emoji $greeting, $Name!"
    
    Write-Typewriter -Text $message -Delay 50
}
