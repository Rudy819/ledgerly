@echo off
title Build Ledgerly Installer
setlocal
cd /d "%~dp0"

echo ============================================
echo   Build the Ledgerly Windows installer (.exe)
echo   Requires Node.js: https://nodejs.org/en/download
echo ============================================
echo.

where node >nul 2>nul
if not errorlevel 1 goto check_npm
echo [ERROR] Node.js was not found. Install it from https://nodejs.org/en/download then run this again.
pause
exit /b 1

:check_npm
where npm >nul 2>nul
if not errorlevel 1 goto deps
echo [ERROR] npm was not found. Please reinstall Node.js.
pause
exit /b 1

:deps
if exist "%~dp0node_modules\.bin\electron-builder.cmd" goto build
echo First run: installing components (one time only, may take a few minutes)...
call npm install --no-audit --no-fund
if not errorlevel 1 goto build
echo [ERROR] npm install failed. Check your internet connection and try again.
pause
exit /b 1

:build
echo.
echo Building installer... (this can take a few minutes)
call npm run build:win
if not errorlevel 1 goto success
echo.
echo [ERROR] The installer build failed. Scroll up for details.
pause
exit /b 1

:success
echo.
echo SUCCESS! Your installer is in the "dist" folder:
dir /b "%~dp0dist\*.exe"
echo.
echo Share/send that .exe file - anyone can run it to install Ledgerly.
echo (No Node.js needed on the target computer.)
start "" "%~dp0dist"
pause
exit /b 0
