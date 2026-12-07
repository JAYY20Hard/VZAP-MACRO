@echo off
title Installing VZP Macro
cd /d "%~dp0"
color 0B
echo Installing VZP Macro... (one time only, needs internet)
where py >nul 2>nul && (set PY=py -3) || (set PY=python)
%PY% --version >nul 2>nul || (
  echo.
  echo Python is required. Install it from https://www.python.org/downloads/
  echo and tick "Add Python to PATH", then run this again.
  start https://www.python.org/downloads/
  pause & exit /b 1
)
if not exist .venv %PY% -m venv .venv || goto err
call .venv\Scripts\activate.bat
pip install -q -r requirements.txt || goto err
python make_icon.py >nul || goto err
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
 "$w=New-Object -ComObject WScript.Shell; $d=(Get-Location).Path;" ^
 "foreach($p in @([Environment]::GetFolderPath('Desktop'), (Join-Path ([Environment]::GetFolderPath('Programs')) '')) ){" ^
 " $s=$w.CreateShortcut((Join-Path $p 'VZP Macro.lnk'));" ^
 " $s.TargetPath=(Join-Path $d '.venv\Scripts\pythonw.exe'); $s.Arguments='\"'+(Join-Path $d 'main.py')+'\"';" ^
 " $s.WorkingDirectory=$d; $s.IconLocation=(Join-Path $d 'assets\vzp_macro.ico'); $s.Description='VZP Macro'; $s.Save() }" || goto err
echo.
echo  Installed! Open "VZP Macro" from your Desktop or Start Menu.
start "" .venv\Scripts\pythonw.exe main.py
timeout /t 4 >nul
exit /b 0
:err
echo Install failed - see messages above.
pause & exit /b 1
