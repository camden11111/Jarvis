@echo off
cd /d "%~dp0"
start "JARVIS server" cmd /k py -m http.server 8765 --bind 127.0.0.1
 timeout /t 2 >nul
start http://127.0.0.1:8765
