@echo off
REM Auto-start Backend - Run this once to set up Windows Task Scheduler
REM This creates a scheduled task that starts the backend automatically

setlocal enabledelayedexpansion

REM Get the folder path
set FOLDER_PATH=%cd%

REM Create a startup batch file in the startup folder
set STARTUP_FOLDER=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup
set BATCH_FILE=%STARTUP_FOLDER%\start-waste-backend.bat

echo Creating startup batch file...
(
  echo @echo off
  echo cd /d "%FOLDER_PATH%"
  echo python "backend/wastemanagement_backend app.py"
) > "%BATCH_FILE%"

echo.
echo SUCCESS! Backend will now auto-start when you log in to Windows.
echo.
echo To disable: Delete this file: %BATCH_FILE%
echo.
pause
