@echo off
TITLE AI-Powered Trading Analysis System - One Click Installer

echo =====================================================
echo  AI-Powered Trading Analysis System - Easy Installation
echo =====================================================
echo.

echo Installing AI-Powered Trading Analysis System...
echo.

echo Creating installation directory...
set "INSTALL_DIR=%USERPROFILE%\AppData\Local\AdvancedPreciseTradingBot"
if not exist "%INSTALL_DIR%" mkdir "%INSTALL_DIR%"

echo.
echo Copying application files...
xcopy "%~dp0advanced-precise-trading-bot.html" "%INSTALL_DIR%\" /Y >nul
xcopy "%~dp0launch-advanced-trading-bot.bat" "%INSTALL_DIR%\" /Y >nul

echo.
echo Creating desktop shortcut...
set "SHORTCUT_NAME=AI-Powered Trading Analysis System
set "TARGET_PATH=%INSTALL_DIR%\launch-advanced-trading-bot.bat"
set "ICON_PATH=%SystemRoot%\System32\shell32.dll,136"

powershell.exe -Command "$WshShell = New-Object -ComObject WScript.Shell; $Shortcut = $WshShell.CreateShortcut('%USERPROFILE%\Desktop\%SHORTCUT_NAME%.lnk'); $Shortcut.TargetPath = '%TARGET_PATH%'; $Shortcut.IconLocation = '%ICON_PATH%'; $Shortcut.Save()"

echo.
echo Creating start menu shortcut...
set "START_MENU_DIR=%APPDATA%\Microsoft\Windows\Start Menu\Programs"
if not exist "%START_MENU_DIR%" mkdir "%START_MENU_DIR%"
powershell.exe -Command "$WshShell = New-Object -ComObject WScript.Shell; $Shortcut = $WshShell.CreateShortcut('%START_MENU_DIR%\%SHORTCUT_NAME%.lnk'); $Shortcut.TargetPath = '%TARGET_PATH%'; $Shortcut.IconLocation = '%ICON_PATH%'; $Shortcut.Save()"

echo.
echo Installation complete!
echo.
echo The AI-Powered Trading Analysis System has been installed successfully.
echo.
echo You can now:
echo 1. Double-click the shortcut on your desktop to launch the application
echo 2. Find it in your Start Menu
echo.
echo To use the system:
echo 1. Enter your Twelve Data API key when prompted
echo 2. Select your currency pair, timeframe, and number of signals
echo 3. Click "Start Bot" to begin analysis
echo.
echo Thank you for using AI-Powered Trading Analysis System!
echo.
pause