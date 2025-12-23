@echo off
echo ========================================
echo MoneyVault Frontend Server
echo ========================================
echo.

echo Starting MoneyVault Frontend Server...
echo Server will run on: http://localhost:8080
echo.
echo Application URLs:
echo - Main App: http://localhost:8080
echo - Login: http://localhost:8080/login.html
echo - Signup: http://localhost:8080/signup.html
echo.
echo Press Ctrl+C to stop the server
echo.

& "C:\Program Files\nodejs\node.exe" serve-frontend.js

pause
