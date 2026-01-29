@echo off
REM This file starts the backend in a minimized window that stays running in the background

echo Starting Waste Management Backend...
echo.

REM Start Python backend in a minimized window
start /min "Waste Backend" cmd /k "python backend\wastemanagement_backend app.py"

echo.
echo Backend started on http://localhost:5000
echo.
echo Close this window or press any key to continue...
pause
