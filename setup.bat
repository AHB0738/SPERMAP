@echo off
cd /d "%~dp0"

echo ==========================================
echo          SPERMAP INSTALLATION
echo ==========================================

py -3.11 -m venv .venv

if errorlevel 1 (
    echo Python 3.11 is required.
    pause
    exit /b 1
)

call .venv\Scripts\activate.bat

python -m pip install --upgrade pip
pip install -r requirements.txt

python manage.py check
python manage.py migrate

echo.
echo Installation completed.
echo Run run.bat to start SPERMAP.
pause
