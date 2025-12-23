@echo off
echo ========================================
echo MoneyVault Database Setup
echo ========================================
echo.

echo Checking MySQL service...
sc query mysql80 >nul 2>&1
if %errorlevel% neq 0 (
    echo Starting MySQL service...
    net start mysql80
)

echo.
echo Setting up MoneyVault database...
echo This will create the database and all required tables.
echo.

cd backend
& "C:\Program Files\nodejs\node.exe" setup-database.js

if %errorlevel% equ 0 (
    echo.
    echo ✅ Database setup completed successfully!
    echo You can now start the application servers.
) else (
    echo.
    echo ❌ Database setup failed.
    echo Please check your MySQL configuration in backend\.env
)

echo.
pause
