@echo off
echo ========================================
echo MoneyVault Backend Server
echo ========================================
echo.

echo Checking MySQL service...
sc query mysql80 >nul 2>&1
if %errorlevel% neq 0 (
    echo Starting MySQL service...
    net start mysql80
)

echo.
echo Starting MoneyVault Backend API Server...
echo Server will run on: http://localhost:3001
echo Health check: http://localhost:3001/health
echo.
echo Press Ctrl+C to stop the server
echo.

cd backend
& "C:\Program Files\nodejs\node.exe" server.js

pause
