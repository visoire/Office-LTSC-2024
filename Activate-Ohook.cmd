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
if %errorlevel%==0 (
  call "%MAS%" /Ohook
  pause
  exit /b %errorlevel%
)
REM Nicht elevated: dieses Skript selbst als Administrator neu starten
powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
endlocal
