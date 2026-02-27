# PowerShell script to remove WhatsApp Bot scheduled tasks
# Run this as Administrator

$Tasks = @("WhatsApp-Bot-Morning", "WhatsApp-Bot-Afternoon", "WhatsApp-Bot-Daily")

Write-Host "Removing WhatsApp Bot scheduled tasks..." -ForegroundColor Yellow
Write-Host ""

foreach ($TaskName in $Tasks) {
    try {
        $task = Get-ScheduledTask -TaskName $TaskName -ErrorAction SilentlyContinue
        if ($task) {
            Unregister-ScheduledTask -TaskName $TaskName -Confirm:$false
            Write-Host "Removed: $TaskName" -ForegroundColor Green
        } else {
            Write-Host "Not found: $TaskName (already removed)" -ForegroundColor Gray
        }
    } catch {
        Write-Host "Error removing $TaskName" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "Cleanup complete!" -ForegroundColor Green
