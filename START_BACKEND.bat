@echo off
REM Start Backend Flask Server
REM This script starts the waste management backend on port 5000

echo Starting Waste Management Backend...
echo.
echo Make sure Python is installed: https://www.python.org/downloads/
echo Install Flask: pip install flask flask-cors
echo.

cd /d "C:\Users\moham\Downloads\waste MGMT LL"
python "backend\wastemanagement_backend app.py"

REM Keep window open if error occurs
pause
