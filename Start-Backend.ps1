# Start Backend Flask Server
# This script starts the waste management backend on port 5000

Write-Host "Starting Waste Management Backend..." -ForegroundColor Cyan
Write-Host ""
Write-Host "Backend will run on: http://localhost:5000" -ForegroundColor Green
Write-Host ""

# Check if Python is installed
$pythonCheck = python --version 2>$null
if ($null -eq $pythonCheck) {
    Write-Host "ERROR: Python is not installed!" -ForegroundColor Red
    Write-Host "Download and install Python from: https://www.python.org/downloads/" -ForegroundColor Yellow
    Write-Host "Make sure to check 'Add Python to PATH' during installation" -ForegroundColor Yellow
    Read-Host "Press Enter to exit"
    exit
}

Write-Host "Python version: $pythonCheck" -ForegroundColor Green
Write-Host ""

# Check if Flask is installed
$flaskCheck = pip list | Select-String "Flask" -Quiet
if (-not $flaskCheck) {
    Write-Host "Flask not found. Installing Flask and Flask-CORS..." -ForegroundColor Yellow
    pip install flask flask-cors
    Write-Host ""
}

Write-Host "Starting backend server..." -ForegroundColor Cyan
Write-Host ""

# Start the backend
Set-Location "C:\Users\moham\Downloads\waste MGMT LL"
python "backend\wastemanagement_backend app.py"
