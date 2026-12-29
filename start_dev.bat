@echo off
chcp 65001 >nul
title KhmerDub Studio (Dev Mode)
echo Starting Backend (8000) and Frontend Dev Server (5173)...
start "KhmerDub Backend" cmd /k "cd /d "%~dp0backend" && python -m uvicorn main:app --host 127.0.0.1 --port 8000 --reload"
start "KhmerDub Frontend" cmd /k "cd /d "%~dp0frontend" && npm.cmd run dev"
timeout /t 3 /nobreak >nul
start "" "http://127.0.0.1:5173"
