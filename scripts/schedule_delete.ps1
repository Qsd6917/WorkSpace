# Create a scheduled task to delete the folder after a delay
$taskName = "DeleteAlgorithmicSanctuary"
$scriptPath = "D:\WorkSpace\delete_task.ps1"

# Create the deletion script
@'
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
'@ | Set-Content -Path $scriptPath

# Create scheduled task with proper trigger
$action = New-ScheduledTaskAction -Execute "powershell.exe" -Argument "-WindowStyle Hidden -File `"$scriptPath`""
$trigger = New-ScheduledTaskTrigger -Once -At (Get-Date).AddSeconds(3)
$task = New-ScheduledTask -Action $action -Trigger $trigger -Description "Delete algorithmic-sanctuary folder"

# Register and run the task
Register-ScheduledTask -TaskName $taskName -InputObject $task -Force
Start-ScheduledTask -TaskName $taskName

Write-Host "Scheduled task created to delete algorithmic-sanctuary folder in 3 seconds"
