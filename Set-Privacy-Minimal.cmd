@echo off
REM Wrapper: Set-Privacy-Minimal.ps1 (Datenschutz minimal)
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0Set-Privacy-Minimal.ps1" %*
pause
