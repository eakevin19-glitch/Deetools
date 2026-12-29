@echo off
chcp 65001 >nul
title DeeToolsKh — Free Public Website Deploy
echo ====================================================================
echo   DeeToolsKh — Live Public HTTPS Website Launcher (100%% FREE)
echo ====================================================================
echo.

set "ROOT=%~dp0"
set "CF=%ROOT%tools\cloudflared.exe"
set "SKEY=%ROOT%tools\serveo_key"

echo [1/2] Checking DeeToolsKh server on port 8000...
powershell -NoProfile -Command "try { Invoke-WebRequest -Uri 'http://127.0.0.1:8000/api/health' -TimeoutSec 2 -UseBasicParsing | Out-Null; exit 0 } catch { exit 1 }"
if errorlevel 1 (
    echo Starting DeeToolsKh backend server...
    start "DeeToolsKh Server" cmd /k "cd /d "%ROOT%backend" && python -m uvicorn main:app --host 127.0.0.1 --port 8000"
    timeout /t 3 /nobreak >nul
) else (
    echo DeeToolsKh server is already running on port 8000.
)

echo.
if exist "%ROOT%cloudflare_token.txt" (
    set /p CF_TOKEN=<"%ROOT%cloudflare_token.txt"
    echo [2/2] Starting PERMANENT Custom Domain via Cloudflare Tunnel...
    "%CF%" tunnel run --token %CF_TOKEN%
) else (
    if not exist "%SKEY%" (
        mkdir "%ROOT%tools" 2>nul
        ssh-keygen -t ed25519 -f "%SKEY%" -N "" -q
    )
    echo [2/2] Opening FREE Public HTTPS Website ^(deetoolskh.serveousercontent.com^)...
    echo Keep this window open while people use your website!
    echo.
    ssh -i "%SKEY%" -o IdentitiesOnly=yes -o StrictHostKeyChecking=no -o ServerAliveInterval=30 -R deetoolskh:80:127.0.0.1:8000 serveo.net
)
pause
