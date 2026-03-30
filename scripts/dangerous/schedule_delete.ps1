# Create a scheduled task to delete the folder after a delay
$taskName = "DeleteAlgorithmicSanctuary"
$scriptPath = Join-Path $PSScriptRoot "delete_task.ps1"

# Create scheduled task with proper trigger
$action = New-ScheduledTaskAction -Execute "powershell.exe" -Argument "-WindowStyle Hidden -File `"$scriptPath`""
$trigger = New-ScheduledTaskTrigger -Once -At (Get-Date).AddSeconds(3)
$task = New-ScheduledTask -Action $action -Trigger $trigger -Description "Delete algorithmic-sanctuary folder"

# Register and run the task
Register-ScheduledTask -TaskName $taskName -InputObject $task -Force
Start-ScheduledTask -TaskName $taskName

Write-Host "Scheduled task created to delete algorithmic-sanctuary folder in 3 seconds"
