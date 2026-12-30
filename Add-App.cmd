@echo off
REM Wrapper: Add-App.ps1 - weitere Office-Apps nachrusten (additiv).
REM Beispiele:
REM   Add-App.cmd outlook
REM   Add-App.cmd outlook onenote
REM   Add-App.cmd all
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0Add-App.ps1" -Apps "%*"
pause
