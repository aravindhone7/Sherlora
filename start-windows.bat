@echo off
title SHERLORA Local Preview Server
echo.
echo ============================================
echo   SHERLORA Handmade Store - Local Preview
echo ============================================
echo.
cd /d "%~dp0"

where python >nul 2>nul
if %errorlevel%==0 (
  echo Starting local server using Python...
  echo Opening http://localhost:8000 in your browser.
  echo Press Ctrl+C in this window to stop the server.
  echo.
  start "" http://localhost:8000
  python -m http.server 8000
  goto :end
)

where py >nul 2>nul
if %errorlevel%==0 (
  echo Starting local server using Python Launcher...
  echo Opening http://localhost:8000 in your browser.
  echo Press Ctrl+C in this window to stop the server.
  echo.
  start "" http://localhost:8000
  py -m http.server 8000
  goto :end
)

where npx >nul 2>nul
if %errorlevel%==0 (
  echo Starting local server using Node.js...
  echo Opening http://localhost:8000 in your browser.
  echo Press Ctrl+C in this window to stop the server.
  echo.
  start "" http://localhost:8000
  npx -y serve -l 8000 .
  goto :end
)

echo Neither Python nor Node.js was found on this PC.
echo.
echo Easiest options:
echo   1. Upload this folder to Netlify Drop (https://app.netlify.com/drop) for instant live preview on Windows and Android.
echo   2. Or install VS Code and use the "Live Server" extension on index.html.
echo.
pause

:end
