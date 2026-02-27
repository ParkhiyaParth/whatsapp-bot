# 🚀 QUICK START - Weekday WhatsApp Bot

## ⚡ Fastest Way to Schedule Weekday Messages

### Step 1: Open PowerShell as Administrator
- Right-click Start menu
- Select "Windows Terminal (Admin)" or "PowerShell (Admin)"

### Step 2: Navigate to bot directory
```powershell
cd C:\whatsapp-bot
```

### Step 3: Run the setup script
```powershell
.\setup_task_scheduler.ps1
```

**Done!** Your bot will now run automatically **in the background (hidden)**:
- **Monday-Friday at 10:30 AM**
- **Monday-Friday at 4:30 PM**
- **No execution on weekends** 🎉
- **No CMD windows will pop up** ✨

---

## 🔧 Configuration

### Change the times
Edit `setup_task_scheduler.ps1`, find these lines:
```powershell
$Time1 = "10:30AM"  # Morning time
$Time2 = "04:30PM"  # Afternoon time
```
Change to your desired times, then run the script again.

### Change which days
Edit `setup_task_scheduler.ps1`, find:
```powershell
-DaysOfWeek Monday,Tuesday,Wednesday,Thursday,Friday
```
Modify or add/remove days: Monday, Tuesday, Wednesday, Thursday, Friday, Saturday, Sunday

### Change the message or group
Edit `send_whatsapp.py`:
```python
GROUP_NAME = "AIML"  # Change to your group name
MESSAGE = "cha"      # Change to your message
```

---

## ✅ Test It Now

Run manually to test:
```powershell
.\run_bot.bat
```
s

Open Task Scheduler:
```powershell
taskschd.msc
```

Look for: 
- **WhatsApp-Bot-Morning** (10:30 AM, Mon-Fri)
- **WhatsApp-Bot-Afternoon** (4:30 PM, Mon-Fri)

---

## 🛑 Stop/Remove the Schedules

### Quick removal (all tasks):
```powershell
.\remove_tasks.ps1
```

### Manual removal:
```powershell
# Remove individual tasks
Unregister-ScheduledTask -TaskName "WhatsApp-Bot-Morning" -Confirm:$false
Unregister-ScheduledTask -TaskName "WhatsApp-Bot-Afternoon" -Confirm:$false
```

### Temporarily disable:
```powershell
Disable-ScheduledTask -TaskName "WhatsApp-Bot-Morning"
Disable-ScheduledTask -TaskName "WhatsApp-Bot-Afternoon"
```

### Re-enable:
```powershell
Enable-ScheduledMonday-Friday at 10:30 AM and 4:30 PM
- **Weekends**: No execution (Saturday & Sunday off)
- **Group**: AIML
- **Message**: cha
```powershell
Disable-ScheduledTask -TaskName "WhatsApp-Bot-Daily"
```

To remove completely:
```powershell
Unregister-ScheduledTask -TaskName "WhatsApp-Bot-Daily" -Confirm:$false
```

---

## 📝 Current Settings

- **Schedule**: Daily at 10:30 AM
- **Group**: AIML
- **Message**: cha
- **Log files**: bot_log_YYYYMMDD.txt

---

## ❓ Need Help?

See detailed guide: [SCHEDULING_GUIDE.md](SCHEDULING_GUIDE.md)
