@echo off
echo ========================================
echo MoneyVault Financial Management System
echo Complete Setup and Run Script
echo ========================================
echo.

echo Checking prerequisites...
echo.

echo Checking Node.js...
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Node.js is not installed!
    echo Please install Node.js from https://nodejs.org/
    echo After installation, restart this script.
    pause
    exit /b 1
)
echo ✅ Node.js is installed

echo.
echo Checking MySQL...
mysql --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ⚠️ MySQL command not found in PATH
    echo Make sure MySQL is installed and running
    echo You can continue if MySQL is installed but not in PATH
)

echo.
echo Installing dependencies and setting up database...
node setup-complete.js

if %errorlevel% neq 0 (
    echo.
    echo ❌ Setup failed. Please check the error messages above.
    pause
    exit /b 1
)

echo.
echo ========================================
echo Setup completed successfully!
echo ========================================
echo.

echo Starting MoneyVault application...
echo.
echo Frontend will be available at: http://localhost:8080
echo Backend API will be available at: http://localhost:3001
echo.
echo Press Ctrl+C to stop the servers
echo.

node start-all.js

pause
