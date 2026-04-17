@echo off
echo Starting Student Dropout Prediction Backend...

:: Check if in correct directory
if not exist "app\main.py" (
    echo [ERROR] Please run this script from the root of dropout-back-main directory.
    pause
    exit /b
)

:: Install / Update dependencies
echo [1/2] Checking dependencies...
pip install -r requirements.txt

:: Run the server
echo [2/2] Starting Uvicorn server on http://127.0.0.1:8000
echo.
echo NOTE: Running with --reload for development
python -m uvicorn app.main:app --host 127.0.0.1 --port 8000 --reload

pause
