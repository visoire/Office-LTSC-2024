@echo off
REM ============================================================
REM  Install-Complete.cmd - der komplette Einrichter (EIN UAC):
REM    [1/4] Office LTSC Professional Plus 2024 installieren
REM          (nur Word, Excel, PowerPoint; ueberspringt, wenn schon da)
REM    [2/4] Ohook-Aktivierung: dauerhaft ohne Ablauf
REM    [3/4] Datenschutz minimal (Telemetry + verbundene experiences aus)
REM    [4/4] Auto-Updates AUS ("Crack-Modus")
REM  Danach pruefen: Check-Status.cmd
REM  Updates an statt aus: Updates-On.cmd
REM ============================================================
setlocal
set "SELF=%~f0"
set "DIR=%~dp0"
net session >nul 2>&1
if not errorlevel 1 goto :admin
REM Nicht elevated: dieses Skript selbst als Administrator neu starten
powershell -NoProfile -Command "Start-Process -FilePath $env:SELF -Verb RunAs"
endlocal
exit /b

:admin
title Office LTSC 2024 - Komplett-Installation
color 07

echo.
echo ============================================================
echo  [1/4] Office LTSC Professional Plus 2024 installieren
echo ============================================================
powershell -NoProfile -ExecutionPolicy Bypass -File "%DIR%Install-OfficeLTSC2024.ps1"
if errorlevel 1 (
  echo.
  echo  Installation fehlgeschlagen - Ausgabe oben pruefen.
  pause
  exit /b 1
)

echo.
echo ============================================================
echo  [2/4] Ohook-Aktivierung (dauerhaft, ohne Ablauf)
echo ============================================================
call "%DIR%MAS_AIO.cmd" /Ohook

echo.
echo ============================================================
echo  [3/4] Datenschutz minimal
echo ============================================================
powershell -NoProfile -ExecutionPolicy Bypass -File "%DIR%Set-Privacy-Minimal.ps1"

echo.
echo ============================================================
echo  [4/4] Auto-Updates AUS (Crack-Modus)
echo ============================================================
REM C2R speichert UpdatesEnabled nativ als REG_SZ ("True"/"False")
reg add "HKLM\SOFTWARE\Microsoft\Office\ClickToRun\Configuration" /v UpdatesEnabled /t REG_SZ /d False /f >nul
schtasks /Change /TN "Microsoft\Office\Office Automatic Updates 2.0" /Disable >nul 2>&1
schtasks /Change /TN "Microsoft\Office\Office Feature Updates" /Disable >nul 2>&1
schtasks /Change /TN "Microsoft\Office\Office Feature Updates Logon" /Disable >nul 2>&1
powershell -NoProfile -Command "Restart-Service ClickToRunSvc -ErrorAction SilentlyContinue"

echo.
echo ============================================================
echo  Fertig!
echo    Pruefen:        Check-Status.cmd
echo    Updates AN:     Updates-On.cmd
echo    Neu aktivieren: Activate-Ohook.cmd
echo ============================================================
pause
endlocal
