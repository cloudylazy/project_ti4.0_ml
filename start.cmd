@echo off
cd /d "%~dp0"
if not exist ".venv\Scripts\python.exe" (
    echo Run uv sync --locked first. See README.md.
    pause
    exit /b 1
)
set "PATH=%CD%\.venv\Scripts;%PATH%"
".venv\Scripts\python.exe" -m jupyterlab satellite.ipynb
if errorlevel 1 pause
