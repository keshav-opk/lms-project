@echo off
echo ========================================
echo   Training Website - Backend Server
echo ========================================
echo.

REM Check if node_modules exists
if not exist "node_modules\" (
    echo [INFO] Installing dependencies...
    call npm install
    echo.
)

REM Check if .env file has been configured
findstr /C:"your_password" .env >nul 2>&1
if %ERRORLEVEL% EQU 0 (
    echo.
    echo [WARNING] Please update your database password in .env file!
    echo [WARNING] Open .env and replace 'your_password' with your actual MySQL password
    echo.
    pause
)

echo [INFO] Starting server...
echo.
node server.js
