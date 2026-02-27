# 🤖 WhatsApp Bot - Automated Message Sender

> **Automatically send WhatsApp messages on a schedule using Python and Selenium WebDriver**

[![Python](https://img.shields.io/badge/Python-3.10+-blue.svg)](https://www.python.org/downloads/)
[![Platform](https://img.shields.io/badge/Platform-Windows-lightgrey.svg)](https://www.microsoft.com/windows)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

Send scheduled WhatsApp messages to groups or contacts automatically using Windows Task Scheduler. Perfect for daily reminders, regular updates, or automated notifications.

---

## 📋 Table of Contents

- [Features](#-features)
- [Prerequisites](#-prerequisites)
- [Quick Start](#-quick-start)
- [Installation](#-installation)
- [Configuration](#-configuration)
- [Usage](#-usage)
- [Scheduling](#-scheduling)
- [Troubleshooting](#-troubleshooting)
- [Security](#-security)
- [FAQ](#-faq)
- [Contributing](#-contributing)

---

## ✨ Features

- ✅ **Automated Scheduling** - Runs twice daily on weekdays (10:30 AM & 4:30 PM)
- ✅ **Hidden Execution** - Runs silently in the background without pop-up windows
- ✅ **Session Persistence** - Login once with QR code, stays logged in
- ✅ **Wake from Sleep** - Automatically wakes your computer to send messages
- ✅ **Battery Friendly** - Works on laptops even when unplugged
- ✅ **Easy Setup** - One-click PowerShell script installation
- ✅ **Logging** - Detailed logs for debugging and monitoring

---

## 📦 Prerequisites

Before you begin, ensure you have the following installed:

| Requirement | Version | Download Link |
|-------------|---------|---------------|
| **Windows** | 10/11 | Pre-installed |
| **Python** | 3.10+ | [Download](https://www.python.org/downloads/) |
| **Google Chrome** | Latest | [Download](https://www.google.com/chrome/) |
| **WhatsApp** | Mobile app | Your phone must have WhatsApp |
| **Anaconda/Miniconda** | Optional | [Download](https://www.anaconda.com/download) |

---

## 🚀 Quick Start

Get up and running in 5 minutes:

```powershell
# 1. Clone or download this repository
git clone https://github.com/YOUR_USERNAME/whatsapp-bot.git
cd whatsapp-bot

# 2. Install Python dependencies
pip install -r requirements.txt

# 3. Test the bot (first-time setup - scan QR code)
python send_whatsapp.py

# 4. Set up automatic scheduling (Run as Administrator)
.\setup_task_scheduler.ps1
```

**That's it!** Your bot will now run automatically Monday-Friday at 10:30 AM and 4:30 PM.

---

## 🛠️ Installation

### Step 1: Clone the Repository

```powershell
git clone https://github.com/YOUR_USERNAME/whatsapp-bot.git
cd whatsapp-bot
```

### Step 2: Install Dependencies

```powershell
pip install -r requirements.txt
```

Required package:
- `selenium==4.16.0` - Browser automation library

### Step 3: Verify Chrome Installation

Chrome should be installed at default location. The bot will use your system's Chrome browser.

---

## ⚙️ Configuration

### 1. Set Your Group/Contact Name

Edit `send_whatsapp.py`:

```python
GROUP_NAME = os.environ.get("GROUP_NAME", "AIML")  # Change "AIML" to your group name
MESSAGE = "chaa"  # Change to your desired message
```

Or set environment variables:

```powershell
$env:GROUP_NAME = "Your Group Name"
```

### 2. Customize Schedule Times

Edit `setup_task_scheduler.ps1`:

```powershell
$Time1 = "10:30AM"  # Morning time
$Time2 = "04:30PM"  # Afternoon time
```

### 3. Change Days of Week

Edit `setup_task_scheduler.ps1`:

```powershell
-DaysOfWeek Monday,Tuesday,Wednesday,Thursday,Friday  # Add/remove days
```

---

## 💻 Usage

### First Time Setup (QR Code Authentication)

1. **Run the bot manually:**
   ```powershell
   python send_whatsapp.py
   ```

2. **Scan the QR code:**
   - Chrome will open WhatsApp Web
   - A QR code will appear
   - Open WhatsApp on your phone → Settings → Linked Devices → Link a Device
   - Scan the QR code displayed in Chrome

3. **Session saved:**
   - Your login session is saved in `chrome-data/` folder
   - You won't need to scan QR code again

### Manual Testing

Run the bot manually to test:

```powershell
.\run_bot.bat
```

This will:
- Activate the Python environment (if using Anaconda)
- Run the bot
- Create a log file: `bot_log_YYYYMMDD.txt`

### Check Logs

View today's log:

```powershell
Get-Content bot_log_$(Get-Date -Format "yyyyMMdd").txt
```

---

## ⏰ Scheduling

### Automatic Setup (Recommended)

**Run as Administrator:**

```powershell
.\setup_task_scheduler.ps1
```

This creates two scheduled tasks:
- **WhatsApp-Bot-Morning**: Runs Monday-Friday at 10:30 AM
- **WhatsApp-Bot-Afternoon**: Runs Monday-Friday at 4:30 PM

**Features enabled:**
- ✅ Runs hidden (no windows pop up)
- ✅ Wakes computer from sleep
- ✅ Runs even when locked/logged off
- ✅ Works on battery power

### View Scheduled Tasks

Open Task Scheduler:

```powershell
taskschd.msc
```

Look for tasks named `WhatsApp-Bot-Morning` and `WhatsApp-Bot-Afternoon`.

### Remove Scheduled Tasks

```powershell
.\remove_tasks.ps1
```

Or manually:

```powershell
Unregister-ScheduledTask -TaskName "WhatsApp-Bot-Morning" -Confirm:$false
Unregister-ScheduledTask -TaskName "WhatsApp-Bot-Afternoon" -Confirm:$false
```

### Temporarily Disable

```powershell
Disable-ScheduledTask -TaskName "WhatsApp-Bot-Morning"
Disable-ScheduledTask -TaskName "WhatsApp-Bot-Afternoon"
```

### Re-enable

```powershell
Enable-ScheduledTask -TaskName "WhatsApp-Bot-Morning"
Enable-ScheduledTask -TaskName "WhatsApp-Bot-Afternoon"
```

---

## 🐛 Troubleshooting

### Problem: QR Code Not Appearing

**Solution:**
```powershell
$env:HEADLESS = "false"
python send_whatsapp.py
```
This opens Chrome in visible mode so you can see the QR code.

### Problem: Group Not Found

**Solution:**
- Verify the group name is **exact** (case-sensitive)
- Check spelling and spaces
- Make sure you have access to the group

### Problem: Bot Didn't Run on Schedule

**Solution:**
1. Check Task Scheduler history:
   ```powershell
   Get-ScheduledTask -TaskName "WhatsApp-Bot-Morning" | Get-ScheduledTaskInfo
   ```

2. Verify computer was ON (not shut down):
   - Sleep mode: ✅ OK (computer wakes up)
   - Shut down: ❌ Won't run

3. Check the log file:
   ```powershell
   Get-Content bot_log_*.txt | Select-Object -Last 20
   ```

### Problem: Session Expired

**Solution:**
WhatsApp automatically logs out inactive sessions after ~14 days.

Re-authenticate:
```powershell
# Delete old session
Remove-Item chrome-data -Recurse -Force

# Run bot and scan QR code again
python send_whatsapp.py
```

### Problem: Chrome Driver Version Mismatch

**Solution:**
```powershell
# Update Selenium
pip install --upgrade selenium
```

### Problem: Import Error

**Solution:**
```powershell
# Reinstall dependencies
pip install -r requirements.txt --force-reinstall
```

---

## 🔒 Security

### Important Security Considerations

⚠️ **Your WhatsApp session is stored locally:**
- Session data is in `chrome-data/` folder
- **DO NOT share this folder** - it contains your login cookies
- **DO NOT commit to Git** - `.gitignore` protects it by default

🔐 **Best Practices:**

1. **Encrypt chrome-data folder:**
   ```powershell
   cipher /e /s:chrome-data
   ```

2. **Use private GitHub repository** if uploading code

3. **Never share log files** - they may contain sensitive information

4. **Set strong password** on your Windows account

5. **Enable disk encryption** (BitLocker on Windows)

### Run with docker command
```bash
# Create a named volume
docker volume create whatsapp-chrome-data

# Run container
docker run -d \
  --name whatsapp-bot \
  -e GROUP_NAME="AIML" \
  -e HEADLESS="true" \
  -v whatsapp-chrome-data:/app/chrome-data \
  whatsapp-bot
```

### Testing without persistent session
```bash
# For testing only (no QR scan possible in headless)
docker run --rm whatsapp-bot /usr/local/bin/python /app/send_whatsapp.py
```

## Configuration

### Environment Variables
- `GROUP_NAME`: Name of the WhatsApp group or contact (default: "AIML")
- `HEADLESS`: Run browser in headless mode (default: "false" on Windows, "true" in Docker)

### Cron Schedule
Edit the `crontab` file to change the schedule:
```
30 10 * * * /usr/local/bin/python /app/send_whatsapp.py >> /app/log.txt 2>&1
```
Current schedule: Daily at 10:30 AM

### Message Content
Edit `MESSAGE` variable in `send_whatsapp.py` to change the message content.

## Troubleshooting

### Windows chrome-data not working in Docker
**Issue**: Chrome profile created on Windows is incompatible with Linux Docker containers.  
**Solution**: Use Docker volumes for Docker deployments, Windows chrome-data for local runs. They must be kept separate.

### QR Code Not Appearing in Docker
**Issue**: Headless mode can't display QR codes for scanning.  
**Solutions**:
- Use the Windows version locally for development
- Set up VNC/X11 server in Docker for headed mode
- Use WhatsApp Business API for production
- Consider using [whatsapp-web.js](https://github.com/pedroslopez/whatsapp-web.js) which handles auth better

### QR Code Not Appearing (Windows)
- Make sure you're running in headed mode (HEADLESS=false)
- Check browser console for errors
- Ensure Chrome/Chromium is properly installed

### Login Session Lost
- The chrome-data directory stores your login session
- Make sure it's properly mounted in Docker
- Don't delete the chrome-data directory

### Message Not Sending
- Verify GROUP_NAME matches exactly (case-sensitive)
- Check WhatsApp Web selectors haven't changed
- View logs for detailed error messages

## Summary

### ✅ What Works
- **Windows Local**: Full functionality with QR code scanning and message sending
- **Docker Build**: Successfully builds and runs
- **Docker Headless**: Runs but needs pre-configured session (QR scan limitation)

### ⚠️ Known Limitations
- **Docker QR Scanning**: Cannot scan QR codes in headless Docker mode
- **Cross-OS Sessions**: Windows chrome-data incompatible with Linux Docker
- **Production Use**: Consider WhatsApp Business API or web.js for production deployments

### 💡 Recommendations
- **Development**: Use Windows local version (`python send_whatsapp.py`)
- **Testing**: Works perfectly on Windows with headed browser
- **Production (Docker)**: Requires VNC setup or alternative authentication method
