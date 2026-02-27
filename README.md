# WhatsApp Bot

Automated WhatsApp message sender using Selenium WebDriver.

## Features
- Send scheduled WhatsApp messages to groups or contacts
- Persistent login via Chrome profile
- Runs in Docker with cron scheduling
- QR code login support

## Running Locally (Windows)

### Prerequisites
- Python 3.10+
- Chrome browser
- ChromeDriver

### Installation
```bash
pip install -r requirements.txt
```

### Usage

#### One-time manual run
```bash
# Set environment variables (optional)
$env:GROUP_NAME="YourGroupName"
$env:HEADLESS="false"

# Run the bot
python send_whatsapp.py
```

#### Schedule to run daily (Recommended)

**Quick Setup:**
```powershell
# Run as Administrator
.\setup_task_scheduler.ps1
```

This creates a Windows Task Scheduler task that runs the bot daily at 10:30 AM.

**Manual Testing:**
```powershell
.\run_bot.bat
```

📖 **See [SCHEDULING_GUIDE.md](SCHEDULING_GUIDE.md) for detailed scheduling instructions**

## Running in Docker

**IMPORTANT**: The chrome-data directory from Windows is **not compatible** with Linux Docker containers. Docker needs its own separate session data.

### Build the image
```bash
docker build -t whatsapp-bot .
```

### First-time setup (QR code scan)

Since headless mode can't display the QR code, you have two options:

#### Option 1: Use a temporary headed container
```powershell
# Create a Docker volume for persistent storage
docker volume create whatsapp-chrome-data

# Run an interactive session with VNC or X11 forwarding
# This is complex on Windows, so Option 2 is recommended
```

#### Option 2: Use your Windows setup, then export to Docker (Recommended)
1. First, scan QR code on Windows (already done):
   ```powershell
   python send_whatsapp.py
   ```

2. Then run Docker with a fresh volume - it will need its own QR scan:
   ```bash
   # The first run will timeout because you can't scan QR in headless
   # You'll need to use WhatsApp Web API or multi-device mode
   ```

**Recommended Approach**: Since Docker headless mode can't scan QR codes easily:
1. Use the local Windows version for development/testing
2. For production Docker, use WhatsApp Business API or set up a VNC server in the container

### Run with docker-compose
```bash
# Start the bot (uses Docker volume, not Windows chrome-data)
docker-compose up -d

# View logs
docker-compose logs -f

# Stop the bot
docker-compose down
```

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
