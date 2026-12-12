@echo off
cd /d "%~dp0"
echo Installing Python dependencies...
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
echo.
echo Installation completed.
pause
