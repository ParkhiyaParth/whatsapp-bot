import os
import sys
import time
import platform
from datetime import datetime
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.common.keys import Keys
from selenium.webdriver.chrome.options import Options
from selenium.webdriver.support.ui import WebDriverWait
from selenium.webdriver.support import expected_conditions as EC
from selenium.common.exceptions import TimeoutException, NoSuchElementException

GROUP_NAME = os.environ.get("GROUP_NAME", "AIML")
MESSAGE = "chaa"
HEADLESS = os.environ.get("HEADLESS", "false").lower() == "true"

def log(message):
    timestamp = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    print(f"[{timestamp}] {message}", flush=True)

def get_chrome_data_dir():
    """Get the appropriate chrome data directory based on OS"""
    if platform.system() == "Windows":
        # Use current directory on Windows
        return os.path.join(os.path.dirname(os.path.abspath(__file__)), "chrome-data")
    else:
        # Use /app path for Docker/Linux
        return "/app/chrome-data"

def send_message():
    driver = None
    try:
        log("Starting WhatsApp bot...")
        
        chrome_options = Options()
        chrome_data_dir = get_chrome_data_dir()
        chrome_options.add_argument(f"--user-data-dir={chrome_data_dir}")
        chrome_options.add_argument("--no-sandbox")
        chrome_options.add_argument("--disable-dev-shm-usage")
        chrome_options.add_argument("--disable-gpu")
        chrome_options.add_argument("--disable-software-rasterizer")
        chrome_options.add_argument("--disable-extensions")
        chrome_options.add_argument("--disable-setuid-sandbox")
        
        # Additional flags for Docker/headless stability
        if HEADLESS or platform.system() != "Windows":
            chrome_options.add_argument("--headless=new")
            chrome_options.add_argument("--window-size=1920,1080")
            chrome_options.add_argument("--disable-blink-features=AutomationControlled")
            chrome_options.add_argument("--remote-debugging-port=9222")
            log("Running in headless mode")
        else:
            log(f"Running in headed mode with profile: {chrome_data_dir}")
        
        # Set binary location for Docker
        if platform.system() != "Windows":
            chrome_options.binary_location = "/usr/bin/chromium"
        
        driver = webdriver.Chrome(options=chrome_options)
        if not HEADLESS:
            driver.maximize_window()
        log("Chrome driver initialized")
        
        driver.get("https://web.whatsapp.com")
        log("Navigated to WhatsApp Web")
        
        wait = WebDriverWait(driver, 90)
        
        # Check if QR code is present (not logged in)
        log("Checking login status...")
        try:
            qr_code = driver.find_element(By.XPATH, '//canvas[@aria-label="Scan this QR code to link a device!"]')
            log("QR code detected! Please scan the QR code to login.")
            log("Waiting for QR code scan (up to 90 seconds)...")
            
            # Wait for QR code to disappear (login successful)
            wait.until(EC.invisibility_of_element_located((By.XPATH, '//canvas[@aria-label="Scan this QR code to link a device!"]')))
            log("QR code scan successful!")
            time.sleep(3)  # Wait for WhatsApp to fully load
        except NoSuchElementException:
            log("Already logged in, no QR code found")
        except TimeoutException:
            log("ERROR: QR code scan timeout. Please scan the code within 90 seconds.")
            raise
        
        log("Waiting for WhatsApp to load...")
        # Wait for the search box - more reliable selector
        search_box = wait.until(
            EC.presence_of_element_located((By.XPATH, '//div[@contenteditable="true"][@data-tab="3"]'))
        )
        log("WhatsApp loaded successfully")
        
        search_box.click()
        search_box.send_keys(GROUP_NAME)
        log(f"Searching for group: {GROUP_NAME}")
        
        time.sleep(2)  # Wait for search results
        
        # Wait for and click on the group
        try:
            group_title = wait.until(
                EC.presence_of_element_located((By.XPATH, f'//span[@title="{GROUP_NAME}"]'))
            )
            group_title.click()
            log(f"Opened chat: {GROUP_NAME}")
        except TimeoutException:
            log(f"ERROR: Could not find group '{GROUP_NAME}'. Please check the group name.")
            raise
        
        time.sleep(2)  # Wait for chat to open
        
        # Find and send message
        message_box = wait.until(
            EC.presence_of_element_located((By.XPATH, '//div[@contenteditable="true"][@data-tab="10"]'))
        )
        
        message_box.click()
        message_box.send_keys(MESSAGE)
        message_box.send_keys(Keys.ENTER)
        log(f"Message sent: {MESSAGE}")
        
        time.sleep(2)  # Wait for message to send
        
        if not HEADLESS:
            log("Keeping browser open for 5 seconds...")
            time.sleep(5)
        
        driver.quit()
        log("Bot completed successfully")
        
    except Exception as e:
        log(f"ERROR: {str(e)}")
        import traceback
        log(f"Traceback: {traceback.format_exc()}")
        if driver:
            try:
                driver.quit()
            except:
                pass
        sys.exit(1)

if __name__ == "__main__":
    send_message()