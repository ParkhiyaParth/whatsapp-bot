# PowerShell script to create Windows Task Scheduler tasks
# Run this as Administrator
# 
# Schedule: Weekdays (Mon-Fri) at 10:30 AM and 4:30 PM

$TaskName1 = "WhatsApp-Bot-Morning"
$TaskName2 = "WhatsApp-Bot-Afternoon"
$ScriptPath = "$PSScriptRoot\run_bot_hidden.vbs"
$Time1 = "10:30AM"
$Time2 = "04:30PM"

Write-Host "Creating Windows Task Scheduler tasks for weekdays only" -ForegroundColor Green
Write-Host "Script: $ScriptPath (runs hidden in background)" -ForegroundColor Yellow
Write-Host "Schedule 1: Monday-Friday at $Time1" -ForegroundColor Yellow
Write-Host "Schedule 2: Monday-Friday at $Time2" -ForegroundColor Yellow
Write-Host ""

# Create the task action - runs VBScript hidden (same for both tasks)
$Action = New-ScheduledTaskAction -Execute "wscript.exe" -Argument "`"$ScriptPath`""

# Create task settings with wake computer and run when logged off
$Settings = New-ScheduledTaskSettingsSet `
    -AllowStartIfOnBatteries `
    -DontStopIfGoingOnBatteries `
    -StartWhenAvailable `
    -Hidden `
    -WakeToRun `
    -ExecutionTimeLimit (New-TimeSpan -Hours 1)

# Get current user for running the task
$Principal = New-ScheduledTaskPrincipal -UserId "$env:USERDOMAIN\$env:USERNAME" -LogonType S4U -RunLevel Highest

# Create the first task (Morning - 10:30 AM, Weekdays)
try {
    Write-Host "Creating morning task ($Time1)..." -ForegroundColor Cyan
    
    # Create trigger for weekdays at 10:30 AM
    $Trigger1 = New-ScheduledTaskTrigger -Weekly -DaysOfWeek Monday,Tuesday,Wednesday,Thursday,Friday -At $Time1
    
    Register-ScheduledTask -TaskName $TaskName1 -Action $Action -Trigger $Trigger1 -Settings $Settings -Principal $Principal -Description "Sends WhatsApp messages on weekdays at 10:30 AM (runs even when logged off)" -Force | Out-Null
    Write-Host "✓ Morning task created successfully!" -ForegroundColor Green
} catch {
    Write-Host "✗ Error creating morning task: $_" -ForegroundColor Red
}

# Create the second task (Afternoon - 4:30 PM, Weekdays)
try {
    Write-Host "Creating afternoon task ($Time2)..." -ForegroundColor Cyan
    
    # Create trigger for weekdays at 4:30 PM
    $Trigger2 = New-ScheduledTaskTrigger -Weekly -DaysOfWeek Monday,Tuesday,Wednesday,Thursday,Friday -At $Time2
    
    Register-ScheduledTask -TaskName $TaskName2 -Action $Action -Trigger $Trigger2 -Settings $Settings -Principal $Principal -Description "Sends WhatsApp messages on weekdays at 4:30 PM (runs even when logged off)" -Force | Out-Null
    Write-Host "✓ Afternoon task created successfully!" -ForegroundColor Green
} catch {
    Write-Host "✗ Error creating afternoon task: $_" -ForegroundColor Red
}

Write-Host "`n" + "="*60 -ForegroundColor Cyan
Write-Host "Setup Complete!" -ForegroundColor Green
Write-Host "="*60 -ForegroundColor Cyan
Write-Host "Your bot will now run automatically:" -ForegroundColor White
Write-Host "  • Monday-Friday at 10:30 AM" -ForegroundColor Yellow
Write-Host "  • Monday-Friday at 4:30 PM" -ForegroundColor Yellow
Write-Host "  • No execution on weekends" -ForegroundColor Yellow
Write-Host ""
Write-Host "Special Features Enabled:" -ForegroundColor Cyan
Write-Host "  + Runs hidden in background" -ForegroundColor Green
Write-Host "  + Wakes computer from sleep" -ForegroundColor Green
Write-Host "  + Runs even when you are logged off" -ForegroundColor Green
Write-Host "  + Runs even when screen is locked" -ForegroundColor Green
Write-Host ""
Write-Host "NOTE: Computer must be ON (not shut down) for tasks to run" -ForegroundColor Yellow
Write-Host ""
Write-Host "To view/edit tasks, open Task Scheduler:" -ForegroundColor White
Write-Host "  taskschd.msc" -ForegroundColor Cyan
Write-Host ""

# Show the created tasks
Write-Host "Task Details:" -ForegroundColor Cyan
Get-ScheduledTask -TaskName $TaskName1,$TaskName2 | Select-Object TaskName, State | Format-Table -AutoSize
