# Computer Power Settings Guide

## ✅ What's Configured:

Your WhatsApp bot tasks are now set up to:

1. **Wake computer from sleep** - Computer will wake up at scheduled times
2. **Run when screen is locked** - Works even if you lock your computer
3. **Run in background (hidden)** - No windows pop up
4. **Run on battery power** - Works on laptops even when unplugged

## ⚠️ Important Requirements:

### Computer Must Be ON (Not Shut Down)
- ✅ **Sleep/Hibernation**: Tasks WILL run (computer wakes up automatically)
- ✅ **Locked Screen**: Tasks WILL run
- ✅ **Logged Off**: Tasks WILL run
- ❌ **Shut Down/Powered Off**: Tasks WILL NOT run

### Recommended Power Settings:

To ensure tasks run reliably, configure Windows power settings:

#### Option 1: Never Sleep (Best for Desktop)
```powershell
# Open Power Settings
powercfg.cpl
```
- Set "Turn off display after": 10 minutes (or your preference)
- Set "Put computer to sleep": Never

#### Option 2: Sleep but Wake for Tasks (Best for Laptop)
1. Open **Control Panel** → **Power Options**
2. Click "Change plan settings" for your current plan
3. Click "Change advanced power settings"
4. Expand "Sleep" → "Allow wake timers" → Set to **Enable**

### Quick PowerShell Command to Enable Wake Timers:
```powershell
powercfg /SETACVALUEINDEX SCHEME_CURRENT SUB_SLEEP RTCWAKE 1
powercfg /SETDCVALUEINDEX SCHEME_CURRENT SUB_SLEEP RTCWAKE 1
powercfg /SETACTIVE SCHEME_CURRENT
```

## 📊 Current Schedule:

| Task | Time | Days | Status |
|------|------|------|--------|
| Morning | 10:30 AM | Mon-Fri | ✅ Ready |
| Afternoon | 4:30 PM | Mon-Fri | ✅ Ready |

## 🔍 Verify It's Working:

After scheduled times, check the log files:
```powershell
Get-ChildItem C:\whatsapp-bot\bot_log_*.txt | Sort-Object LastWriteTime -Descending | Select-Object -First 1 | Get-Content -Tail 10
```

## 💡 Best Practices:

1. **Desktop PC**: Keep it on 24/7, just turn off the display
2. **Laptop**: Enable sleep with wake timers, keep it plugged in
3. **Check logs regularly** to ensure messages are being sent
4. **Don't shut down** before scheduled times

## 🆘 Troubleshooting:

### Task didn't run while sleeping
- Enable wake timers in power settings (see above)
- Check if Fast Startup is enabled (can interfere with wake timers)
- Verify in Task Scheduler history: `taskschd.msc`

### To disable Fast Startup (if wake timers don't work):
```powershell
powercfg /hibernate off
```

### Check Task History:
1. Open Task Scheduler: `taskschd.msc`
2. Find your task → Click "History" tab
3. Look for Event ID 200 (task completed successfully)
