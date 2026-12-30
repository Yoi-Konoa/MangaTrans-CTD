@echo off
setlocal
cd /d "%~dp0"
if not exist .venv\Scripts\python.exe py -m venv .venv
if errorlevel 1 goto fail
.venv\Scripts\python.exe -m pip install --default-timeout=120 --retries 5 -r requirements.txt pyinstaller
if errorlevel 1 goto fail

set "DIST_DIR=dist"
if exist "..\02_ChayThu" set "DIST_DIR=..\02_ChayThu"

.venv\Scripts\python.exe -m PyInstaller --noconfirm --clean --onedir --noconsole --name MangaTransCTD --distpath "%DIST_DIR%" --icon "assets\logo.ico" --exclude-module onnxruntime --add-data "Workspace.qml;." --add-data "locales;locales" --add-data "assets\logo.ico;assets" --add-data "assets\logo.png;assets" --hidden-import PySide6.QtQuick --hidden-import PySide6.QtQml --collect-all google.genai --collect-all keyring manga_trans_gui_back.py
if errorlevel 1 goto fail
copy /Y comic-text-detector.onnx "%DIST_DIR%\MangaTransCTD\"
if errorlevel 1 goto fail
timeout /t 3 /nobreak >nul
powershell -NoProfile -Command "$src = Join-Path (Get-Location) '%DIST_DIR%\MangaTransCTD'; $dst = Join-Path (Get-Location) 'MangaTransCTD-Windows-x64.zip'; for ($i=1; $i -le 3; $i++) { try { Compress-Archive -Path $src -DestinationPath $dst -Force -ErrorAction Stop; exit 0 } catch { Write-Warning ('Zip retry ' + $i + ': ' + $_.Exception.Message); Start-Sleep -Seconds 3 } }; exit 1"
if errorlevel 1 goto fail
echo Done: %DIST_DIR%\MangaTransCTD\MangaTransCTD.exe and MangaTransCTD-Windows-x64.zip
if /i not "%NO_PAUSE%"=="1" pause
exit /b 0
:fail
echo Build failed. Check Python x64 and VC++ Redistributable x64.
if /i not "%NO_PAUSE%"=="1" pause
exit /b 1
