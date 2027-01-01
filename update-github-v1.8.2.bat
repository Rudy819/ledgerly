@echo off
REM Ledgerly v1.8.2 - double-click this file (in your ledgerly clone folder)
REM to run update-github-v1.8.2.ps1 with the execution policy bypassed.
cd /d "%~dp0"
powershell -ExecutionPolicy Bypass -File "%~dp0update-github-v1.8.2.ps1"
pause
