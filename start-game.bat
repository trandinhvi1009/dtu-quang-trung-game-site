@echo off
setlocal
cd /d "%~dp0"

node --version >nul 2>nul
if not errorlevel 1 (
  node "%~dp0serve.mjs"
  if errorlevel 1 pause
  goto :eof
)

py -3 --version >nul 2>nul
if not errorlevel 1 (
  echo May chu game dang chay tai http://localhost:8080
  echo Hay de cua so nay mo trong luc choi. Nhan Ctrl+C de dung may chu.
  py -3 -m http.server 8080
  if errorlevel 1 pause
  goto :eof
)

python --version >nul 2>nul
if not errorlevel 1 (
  echo May chu game dang chay tai http://localhost:8080
  echo Hay de cua so nay mo trong luc choi. Nhan Ctrl+C de dung may chu.
  python -m http.server 8080
  if errorlevel 1 pause
  goto :eof
)

echo Khong tim thay Node.js hoac Python 3.
echo Cai dat Node.js tu https://nodejs.org/ hoac Python tu https://www.python.org/downloads/windows/
echo Sau do chay lai tep start-game.bat.
pause
