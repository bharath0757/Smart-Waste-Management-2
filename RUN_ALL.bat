@echo off
REM Start both Backend and Frontend
REM This file will start both services and keep them running

echo Starting Waste Management Application...
echo.

REM Start Backend in minimized window (runs in background)
echo Starting Backend on http://localhost:5000...
start /min "Waste Backend" cmd /k "python backend\wastemanagement_backend app.py"

REM Wait a moment for backend to start
timeout /t 3 /nobreak

REM Start Frontend
echo Starting Frontend on http://localhost:5174...
start cmd /k "npm run dev"

echo.
echo ========================================
echo Both services are starting...
echo - Backend: http://localhost:5000 (running in background)
echo - Frontend: http://localhost:5174
echo ========================================
echo.
echo You can close this window. Services will keep running.
echo.
pause
