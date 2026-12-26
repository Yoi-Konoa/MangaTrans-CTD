@echo off
cd /d "%~dp0"
if not exist .venv\Scripts\python.exe py -m venv .venv
if errorlevel 1 goto fail
.venv\Scripts\python.exe -m pip install --default-timeout=120 --retries 5 -r requirements.txt
if errorlevel 1 goto fail
.venv\Scripts\python.exe manga_trans_gui_back.py
if errorlevel 1 goto fail
exit /b 0
:fail
echo Failed. Install Python 3.12+ x64 and Microsoft VC++ Redistributable x64.
pause
