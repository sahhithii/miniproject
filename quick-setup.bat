@echo off
echo ========================================
echo MoneyVault Financial Management System
echo Quick Setup Script
echo ========================================
echo.

echo Checking prerequisites...
echo.

echo Checking Node.js...
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Node.js is not installed!
    echo.
    echo Please install Node.js first:
    echo 1. Go to https://nodejs.org/
    echo 2. Download and install the LTS version
    echo 3. Restart this script after installation
    echo.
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
    echo.
    echo To install MySQL:
    echo 1. Go to https://dev.mysql.com/downloads/mysql/
    echo 2. Download MySQL Community Server
    echo 3. Install and set a root password
    echo 4. Start MySQL service
    echo.
    echo You can continue if MySQL is installed but not in PATH
    echo.
    pause
) else (
    echo ✅ MySQL is available
)

echo.
echo Running complete setup...
node setup-complete.js

if %errorlevel% neq 0 (
    echo.
    echo ❌ Setup failed. Please check the error messages above.
    echo.
    echo Common issues:
    echo - MySQL server not running
    echo - Wrong password in backend\.env file
    echo - Missing Node.js or MySQL installation
    echo.
    pause
    exit /b 1
)

echo.
echo ========================================
echo Setup completed successfully!
echo ========================================
echo.
echo To start the application:
echo   node start-all.js
echo.
echo Or start servers separately:
echo   Backend:  cd backend ^&^& npm start
echo   Frontend: node serve-frontend.js
echo.
echo Application URLs:
echo   Frontend: http://localhost:8080
echo   Backend:  http://localhost:3001
echo.
pause
