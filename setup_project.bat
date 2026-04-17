@echo off
setlocal enabledelayedexpansion

echo ======================================================
echo   STUDENT DROPOUT PROJECT - AUTOMATED SETUP
echo ======================================================
echo.

:: 1. Check for Python
python --version >nul 2>&1
if !errorlevel! neq 0 (
    echo [ERROR] Python is not installed or not in PATH.
    echo Please install Python from https://python.org and check "Add Python to PATH".
    pause
    exit /b
)
echo [OK] Python detected.

:: 2. Check for Node.js
node --version >nul 2>&1
if !errorlevel! neq 0 (
    echo [ERROR] Node.js is not installed or not in PATH.
    echo Please install Node.js from https://nodejs.org.
    pause
    exit /b
)
echo [OK] Node.js detected.

:: 3. Setup Backend
echo.
echo [1/2] Setting up Backend...
cd dropout-back-main
if exist requirements.txt (
    pip install -r requirements.txt
) else (
    echo [ERROR] requirements.txt not found in dropout-back-main.
)
cd ..

:: 4. Setup Frontend
echo.
echo [2/2] Setting up Frontend...
cd dropout-front-main
if exist package.json (
    npm install
) else (
    echo [ERROR] package.json not found in dropout-front-main.
)
cd ..

echo.
echo ======================================================
echo   SETUP COMPLETE!
echo   You can now run the project using run_project.bat
echo ======================================================
pause
