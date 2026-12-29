@echo off
chcp 65001 >nul
title KhmerDub Studio — Chinese to Khmer AI Video Translator
echo ============================================================
echo   KhmerDub Studio (AI Video Translator: Chinese -^> Khmer)
echo ============================================================
echo.
echo Starting Studio Server at http://127.0.0.1:8000 ...
echo Press CTRL+C to stop.
echo.

cd /d "%~dp0backend"
start "" "http://127.0.0.1:8000"
python -m uvicorn main:app --host 127.0.0.1 --port 8000
pause
