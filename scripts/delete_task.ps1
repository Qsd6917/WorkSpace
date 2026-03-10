Start-Sleep -Seconds 5
$retries = 0
$maxRetries = 3
while ($retries -lt $maxRetries) {
    try {
        Remove-Item -Path "D:\WorkSpace\algorithmic-sanctuary" -Recurse -Force
        Write-Host "Deleted algorithmic-sanctuary successfully"
        exit 0
    } catch {
        $retries++
        Write-Host "Retry $retries failed: $_"
        Start-Sleep -Seconds 2
    }
}
