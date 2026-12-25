@echo off
start "Backend" cmd /k "cd /d "%~dp0backend" && venv\Scripts\python -m uvicorn main:app --reload"
start "Frontend" cmd /k "cd /d "%~dp0frontend" && npm start"
