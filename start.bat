@echo off
title Ledgerly - Personal Finance
setlocal
cd /d "%~dp0"

echo ============================================
echo   Ledgerly - Personal Finance (Desktop)
echo ============================================
echo.

REM --- 1) Check the app files are all in this folder ---
if not exist "%~dp0package.json" goto missing_files
if not exist "%~dp0main.js" goto missing_files
if not exist "%~dp0index.html" goto missing_files
goto check_node

:missing_files
echo [ERROR] Ledgerly files are incomplete in this folder:
echo   %~dp0
echo.
echo You need ALL of these files together in ONE folder:
echo   start.bat   index.html   main.js   preload.js   package.json
echo.
echo Tip: download Ledgerly-Windows.zip, extract the whole zip,
echo then run start.bat from the extracted folder.
echo.
pause
exit /b 1

:check_node
where node >nul 2>nul
if not errorlevel 1 goto check_npm
echo [ERROR] Node.js was not found on this computer.
echo.
echo Ledgerly needs Node.js (free) for this launcher:
echo   1) Install the LTS version from https://nodejs.org/en/download
echo   2) Then run start.bat again.
echo.
echo TIP: Ledgerly-Setup.exe does NOT need Node.js at all -
echo just run the installer and Ledgerly installs like a normal app.
echo.
pause
exit /b 1

:check_npm
where npm >nul 2>nul
if not errorlevel 1 goto deps
echo [ERROR] npm was not found (it normally comes bundled with Node.js).
echo Please reinstall Node.js from https://nodejs.org/en/download
echo and then run start.bat again.
echo.
pause
exit /b 1

:deps
if exist "%~dp0node_modules\.bin\electron.cmd" goto run_app
echo First run: installing components (one time only, may take a few minutes).
echo Keep this window open - an internet connection is needed for this step only.
echo.
call npm install --no-audit --no-fund
if not errorlevel 1 goto run_app
echo.
echo [ERROR] Installation of components failed.
echo Please check:
echo   - You have an internet connection
echo   - Your antivirus/firewall is not blocking npm or Electron
echo   - Try deleting the "node_modules" folder here, then run start.bat again
echo.
pause
exit /b 1

:run_app
echo Launching Ledgerly...
call npm start
if not errorlevel 1 goto done_ok
echo.
echo [ERROR] Ledgerly failed to start.
echo Try deleting the "node_modules" folder in this folder,
echo then run start.bat again.
echo.
pause
exit /b 1

:done_ok
exit /b 0
