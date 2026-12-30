@echo off
REM ============================================================
REM  Updates-On.cmd - Auto-Updates EIN (Standard nach Installation)
REM  Sicherheits-/Qualitaetsupdates (Build 17932.x) bis Support-
REM  Ende 09.10.2029. Achtung: nach grossen Updates den Ohook
REM  ggf. erneut ausfuehren (Activate-Ohook.cmd).
REM ============================================================
setlocal
set "SELF=%~f0"
net session >nul 2>&1
if not errorlevel 1 goto :doit
REM Nicht elevated: dieses Skript selbst als Administrator neu starten
powershell -NoProfile -Command "Start-Process -FilePath $env:SELF -Verb RunAs"
endlocal
exit /b
:doit
REM C2R speichert UpdatesEnabled nativ als REG_SZ ("True"/"False")
reg add "HKLM\SOFTWARE\Microsoft\Office\ClickToRun\Configuration" /v UpdatesEnabled /t REG_SZ /d True /f >nul
schtasks /Change /TN "Microsoft\Office\Office Automatic Updates 2.0" /Enable >nul 2>&1
schtasks /Change /TN "Microsoft\Office\Office Feature Updates" /Enable >nul 2>&1
schtasks /Change /TN "Microsoft\Office\Office Feature Updates Logon" /Enable >nul 2>&1
powershell -NoProfile -Command "Restart-Service ClickToRunSvc -ErrorAction SilentlyContinue"
echo Auto-Updates EIN.
pause
endlocal
