@echo off
title Portfolio Local Server
cd /d "%~dp0"

where python >nul 2>&1
if %errorlevel% equ 0 (
  echo Starting server at http://localhost:5500
  echo Press Ctrl+C to stop.
  start http://localhost:5500
  python -m http.server 5500
  goto :eof
)

where py >nul 2>&1
if %errorlevel% equ 0 (
  echo Starting server at http://localhost:5500
  echo Press Ctrl+C to stop.
  start http://localhost:5500
  py -m http.server 5500
  goto :eof
)

echo Python not found. Opening file directly instead...
start "" "%~dp0index.html"
pause
