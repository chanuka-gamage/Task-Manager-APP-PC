@echo off
REM TaskFlow launcher (Windows). Double-click to start.
cd /d "%~dp0"

where python >nul 2>nul
if errorlevel 1 (
  echo Python 3.10+ is required. Install it from https://www.python.org/downloads/ ^(tick "Add python.exe to PATH"^).
  pause & exit /b 1
)

if not exist backend\.venv (
  echo First run: creating a virtual environment and installing dependencies...
  python -m venv backend\.venv || (pause & exit /b 1)
  backend\.venv\Scripts\python -m pip install --quiet --upgrade pip
  backend\.venv\Scripts\pip install --quiet -r backend\requirements.txt || (pause & exit /b 1)
)

if not exist frontend\dist\index.html (
  echo The web app has not been built ^(frontend\dist is missing^).
  echo Run:  cd frontend ^&^& npm install ^&^& npm run build    ^(needs Node.js 20+^)
  pause & exit /b 1
)

backend\.venv\Scripts\python backend\run.py --open %*
pause
