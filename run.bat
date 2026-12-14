@echo off
rem Data Sweep launcher for Windows.
rem Forwards all arguments to the application, for example: run.bat --lang ru
setlocal
cd /d "%~dp0"
set PYTHONUTF8=1
set PYTHONIOENCODING=utf-8

where uv >nul 2>nul
if not errorlevel 1 (
    uv run data-sweep %*
    goto end
)

if not exist ".venv\Scripts\activate.bat" (
    echo No .venv environment found. Run install.bat first.
    pause
    exit /b 1
)
call ".venv\Scripts\activate.bat"
data-sweep %*
if errorlevel 1 (
    echo The console script did not start, trying python main.py...
    python main.py %*
)

:end
