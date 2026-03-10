
# utils/render.ps1

function Write-Color {
    param (
        [string]$Text,
        [string]$ColorKey = "Primary",
        [switch]$NoNewline
    )
    
    $color = "White"
    if (Get-Command "Get-ThemeColor" -ErrorAction SilentlyContinue) {
        $color = Get-ThemeColor -Key $ColorKey
    }
    
    if ($NoNewline) {
        Write-Host $Text -ForegroundColor $color -NoNewline
    } else {
        Write-Host $Text -ForegroundColor $color
    }
}

function Show-ProgressBar {
    param (
        [int]$Total = 100,
        [string]$Activity = "Processing",
        [int]$Delay = 20
    )

    $color = "Green"
    if (Get-Command "Get-ThemeColor" -ErrorAction SilentlyContinue) {
        $color = Get-ThemeColor -Key "Secondary"
    }

    Write-Host "Starting $Activity..." -ForegroundColor $color

    for ($i = 0; $i -le $Total; $i++) {
        $percent = [math]::Round(($i / $Total) * 100)
        $barLength = 40
        $filled = [math]::Round(($i / $Total) * $barLength)
        $empty = $barLength - $filled
        
        $bar = ("█" * $filled) + ("-" * $empty)
        
        # Try to use carriage return to overwrite line
        Write-Host -NoNewline "`r[$bar] $percent% " -ForegroundColor $color
        
        Start-Sleep -Milliseconds $Delay
    }
    Write-Host "" # Newline
    Write-Host "$Activity Complete!" -ForegroundColor $color
}

function Show-Border {
    param (
        [string]$Text,
        [string]$Title = ""
    )
    
    $color = "Cyan"
    if (Get-Command "Get-ThemeColor" -ErrorAction SilentlyContinue) {
        $color = Get-ThemeColor -Key "Accent"
    }
    
    $lines = $Text -split "`n"
    
    $maxLength = 0
    foreach ($line in $lines) {
        if ($line.Length -gt $maxLength) { $maxLength = $line.Length }
    }
    
    if ($Title.Length -gt 0) {
        $maxLength = [math]::Max($maxLength, $Title.Length + 2)
    }
    
    $width = $maxLength + 4
    $topBorder = "╔" + ("═" * ($width - 2)) + "╗"
    $bottomBorder = "╚" + ("═" * ($width - 2)) + "╝"
    
    Write-Host $topBorder -ForegroundColor $color
    
    if ($Title.Length -gt 0) {
         $titlePaddingTotal = $width - 2 - $Title.Length
         $titlePaddingLeft = [math]::Floor($titlePaddingTotal / 2)
         $titlePaddingRight = $titlePaddingTotal - $titlePaddingLeft
         
         $titleLine = "║" + (" " * $titlePaddingLeft) + $Title + (" " * $titlePaddingRight) + "║"
         Write-Host $titleLine -ForegroundColor $color
         
         $separator = "╠" + ("═" * ($width - 2)) + "╣"
         Write-Host $separator -ForegroundColor $color
    }

    foreach ($line in $lines) {
        $padding = $width - 4 - $line.Length
        Write-Host "║ $line$(' ' * $padding) ║" -ForegroundColor $color
    }
    
    Write-Host $bottomBorder -ForegroundColor $color
}
