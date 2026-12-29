@echo off
setlocal
cd /d "%~dp0backend"
if not exist .env copy .env.example .env >nul
if not exist venv (
  echo Creation de l'environnement Python...
  py -3 -m venv venv
  if errorlevel 1 python -m venv venv
)
call venv\Scripts\activate
python -m pip install --upgrade pip
pip install -r requirements.txt
if errorlevel 1 (
  echo Echec de l'installation. Verifiez Python et Internet.
  pause
  exit /b 1
)
echo.
echo Miqla est pret : http://127.0.0.1:8000
start "" http://127.0.0.1:8000
uvicorn main:app --host 0.0.0.0 --port 8000
pause
