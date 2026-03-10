
# utils/typewriter.ps1

function Write-Typewriter {
    param (
        [string]$Text,
        [int]$Delay = 30,
        [string]$ColorKey = "Primary"
    )

    $color = "White"
    if (Get-Command "Get-ThemeColor" -ErrorAction SilentlyContinue) {
        $color = Get-ThemeColor -Key $ColorKey
    }

    $chars = $Text.ToCharArray()
    
    foreach ($char in $chars) {
        Write-Host $char -NoNewline -ForegroundColor $color
        Start-Sleep -Milliseconds $Delay
    }
    Write-Host "" # Newline at the end
}
