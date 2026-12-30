@echo off
REM ============================================================
REM  Activate-Ohook.cmd - Office dauerhaft aktivieren (Ohook)
REM  Doppelklick genuegt: hebt sich selbst elevated auf und
REM  startet MAS_AIO.cmd /Ohook (Unattended, ohne Menu).
REM  Erwartete Ausgabe: "Office is permanently activated."
REM ============================================================
setlocal
set "MAS=%~dp0MAS_AIO.cmd"
if not exist "%MAS%" (
  echo MAS_AIO.cmd wurde neben diesem Skript nicht gefunden.
  pause
  exit /b 1
)
net session >nul 2>&1
if not errorlevel 1 goto :elevated
REM Nicht elevated: dieses Skript selbst als Administrator neu starten
set "SELF=%~f0"
powershell -NoProfile -Command "Start-Process -FilePath $env:SELF -Verb RunAs"
endlocal
exit /b
:elevated
call "%MAS%" /Ohook
set "RC=%errorlevel%"
pause
endlocal
exit /b %RC%
