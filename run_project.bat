@echo off
setlocal enabledelayedexpansion

echo ======================================================
echo   STUDENT DROPOUT PROJECT - SMART RUNNER
echo ======================================================
echo.

:: 1. Auto-discover Local IP
echo [1/3] Detecting local network IP...
set LOCAL_IP=127.0.0.1
for /f "tokens=4" %%a in ('route print ^| findstr 0.0.0.0 ^| findstr /v "::"') do (
    set LOCAL_IP=%%a
)

:: Strip leading spaces
for /f "tokens=* " %%a in ("!LOCAL_IP!") do set LOCAL_IP=%%a

echo [OK] Your IP is: !LOCAL_IP!

:: 2. Update Frontend .env
echo [2/3] Syncing network configuration...
set ENV_FILE=dropout-front-main\.env

if exist "!ENV_FILE!" (
    :: Use powershell to replace the line reliably
    powershell -Command "(gc !ENV_FILE!) -replace 'REACT_APP_API_URL=.*', 'REACT_APP_API_URL=http://!LOCAL_IP!:8000' | Out-File -encoding utf8 !ENV_FILE!"
    echo [OK] Updated !ENV_FILE! with http://!LOCAL_IP!:8000
) else (
    echo [WARN] Frontend .env not found at !ENV_FILE!
)

:: 3. Launch Services
echo [3/3] Launching Backend and Frontend...
echo.

:: Start Backend in new window
start "BACKEND - Student Dropout Prediction" cmd /k "cd dropout-back-main && python -m uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload"

:: Start Frontend in new window
start "FRONTEND - Student Dropout Prediction" cmd /k "cd dropout-front-main && npm start"

echo ======================================================
echo   PROJECT IS RUNNING!
echo   Local Address: http://localhost:3000
echo   Network Address: http://!LOCAL_IP!:3000
echo ======================================================
echo.
echo NOTE: Keep this window open if you want to see logs (optional).
echo Or close it - the service windows will stay open.
pause
