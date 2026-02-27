@echo off
REM WhatsApp Bot Runner
REM This script activates the conda environment and runs the bot

cd /d "%~dp0"

REM Log file
set LOGFILE=%~dp0bot_log_%date:~-4,4%%date:~-7,2%%date:~-10,2%.txt

echo [%date% %time%] Starting WhatsApp Bot >> "%LOGFILE%"

REM Activate conda environment and run the bot
call C:\Users\stadmin\anaconda3\Scripts\activate.bat selauto
python send_whatsapp.py >> "%LOGFILE%" 2>&1

echo [%date% %time%] Bot execution completed >> "%LOGFILE%"
