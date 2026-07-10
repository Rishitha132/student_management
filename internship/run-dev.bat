@echo off
set "REPO_DIR=%~dp0"
echo Launching backend...
start "" cmd /k "cd /d "%REPO_DIR%backend" && npm start"
echo Launching frontend...
start "" cmd /k "cd /d "%REPO_DIR%frontend" && npm run dev"
timeout /t 3 >nul
echo Opening browser to frontend...
start "" http://localhost:5173
echo All services started in new console windows.

