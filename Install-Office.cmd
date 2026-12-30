@echo off
setlocal
cd /d "%~dp0"
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0Install-OfficeLTSC2024.ps1" %*
exit /b %errorlevel%
