@echo off
title VZP Macro Launcher
cd /d "%~dp0"
color 0B

where py >nul 2>nul && (set PY=py -3) || (set PY=python)
%PY% --version >nul 2>nul || (
  echo Python is not installed. Get it from https://www.python.org/downloads/
  echo and tick "Add Python to PATH" during setup.
  pause & exit /b 1
)
if not exist .venv (
  echo Setting up VZP Macro for the first time...
  %PY% -m venv .venv || (pause & exit /b 1)
)
call .venv\Scripts\activate.bat

if /i "%~1"=="build" goto build
if /i "%~1"=="onefile" goto onefile

:menu
cls
echo  =========================================
echo              V Z P   M A C R O
echo  =========================================
echo   [1] Run VZP Macro
echo   [2] Build EXE (folder - fast startup)
echo   [3] Build EXE (single file)
echo   [4] Run tests
echo   [5] Exit
echo  =========================================
set /p c=  Choose 1-5: 
if "%c%"=="1" goto run
if "%c%"=="2" goto build
if "%c%"=="3" goto onefile
if "%c%"=="4" goto test
if "%c%"=="5" exit /b 0
goto menu

:run
pip install -q -r requirements.txt || goto err
start "" .venv\Scripts\pythonw.exe main.py
exit /b 0

:test
pip install -q -r requirements-dev.txt || goto err
python -m pytest -q
pause & goto menu

:build
set MODE=
goto dobuild
:onefile
set MODE=--onefile
:dobuild
echo Installing build tools...
pip install -q -r requirements-dev.txt || goto err
python make_icon.py || goto err
pyinstaller --noconfirm --clean --name "VZP Macro" --windowed %MODE% ^
  --icon assets\vzp_macro.ico ^
  --hidden-import pynput.keyboard._win32 --hidden-import pynput.mouse._win32 ^
  main.py || goto err
echo.
echo  BUILD COMPLETE
if defined MODE (explorer dist) else (explorer "dist\VZP Macro")
pause
exit /b 0

:err
echo.
echo  Something failed - see the messages above.
pause
exit /b 1
