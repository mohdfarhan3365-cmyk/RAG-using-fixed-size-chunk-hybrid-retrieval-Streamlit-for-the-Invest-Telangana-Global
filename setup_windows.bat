@echo off
setlocal
cd /d "%~dp0"
echo [1/3] Creating Python virtual environment...
py -m venv .venv
if errorlevel 1 goto error
echo [2/3] Activating environment and upgrading pip...
call .venv\Scripts\activate.bat
python -m pip install --upgrade pip
if errorlevel 1 goto error
echo [3/3] Installing project dependencies...
python -m pip install -r requirements.txt
if errorlevel 1 goto error
echo.
echo Setup complete.
echo Next: edit .env and add your Gemini API key.
echo Then run: .venv\Scripts\python.exe -m streamlit run app.py
pause
exit /b 0
:error
echo.
echo Setup failed. Check the error above and try again.
pause
exit /b 1
