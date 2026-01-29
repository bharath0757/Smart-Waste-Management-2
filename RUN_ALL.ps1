# Start both Backend and Frontend
Write-Host "Starting Waste Management Application..." -ForegroundColor Cyan
Write-Host ""

Write-Host "Starting Backend on http://localhost:5000..." -ForegroundColor Green
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PWD'; python 'backend\wastemanagement_backend app.py'"

Start-Sleep -Seconds 2

Write-Host "Starting Frontend on http://localhost:5174..." -ForegroundColor Green
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PWD'; npm run dev"

Write-Host ""
Write-Host "Both services are starting..." -ForegroundColor Yellow
Write-Host "- Backend: http://localhost:5000" -ForegroundColor Cyan
Write-Host "- Frontend: http://localhost:5174" -ForegroundColor Cyan
