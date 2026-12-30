@echo off
setlocal
cd /d "%~dp0"
if not exist .venv\Scripts\python.exe py -m venv .venv
if errorlevel 1 goto fail
.venv\Scripts\python.exe -m pip install --default-timeout=120 --retries 5 -r requirements.txt pyinstaller
if errorlevel 1 goto fail
.venv\Scripts\python.exe -m PyInstaller --noconfirm --clean --onedir --noconsole --name MangaTransCTD --exclude-module onnxruntime --add-data "Workspace.qml;." --add-data "locales;locales" --hidden-import PySide6.QtQuick --hidden-import PySide6.QtQml --collect-all google.genai --collect-all keyring manga_trans_gui_back.py
if errorlevel 1 goto fail
copy /Y comic-text-detector.onnx dist\MangaTransCTD\
if errorlevel 1 goto fail
timeout /t 2 /nobreak >nul
powershell -NoProfile -Command "Compress-Archive -Path 'dist\MangaTransCTD' -DestinationPath 'MangaTransCTD-Windows-x64.zip' -Force"
if errorlevel 1 goto fail
echo Done: MangaTransCTD-Windows-x64.zip
if /i not "%NO_PAUSE%"=="1" pause
exit /b 0
:fail
echo Build failed. Check Python x64 and VC++ Redistributable x64.
if /i not "%NO_PAUSE%"=="1" pause
exit /b 1