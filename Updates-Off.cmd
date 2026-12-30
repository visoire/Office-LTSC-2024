@echo off
REM ============================================================
REM  Updates-Off.cmd - Auto-Updates AUS ("Crack-Modus")
REM  Office bleibt fuer immer im aktuellen Stand: kein Check,
REM  kein Ueberschreiben des Ohook-Hooks, nichts aendert sich.
REM  Kosten: keine Sicherheitsupdates mehr (Support-Ende 10.2029).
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
reg add "HKLM\SOFTWARE\Microsoft\Office\ClickToRun\Configuration" /v UpdatesEnabled /t REG_SZ /d False /f >nul
schtasks /Change /TN "Microsoft\Office\Office Automatic Updates 2.0" /Disable >nul 2>&1
schtasks /Change /TN "Microsoft\Office\Office Feature Updates" /Disable >nul 2>&1
schtasks /Change /TN "Microsoft\Office\Office Feature Updates Logon" /Disable >nul 2>&1
powershell -NoProfile -Command "Restart-Service ClickToRunSvc -ErrorAction SilentlyContinue"
echo Auto-Updates AUS. Office prueft nicht mehr nach Updates
echo und der Ohook-Hook wird nicht mehr ueberschrieben.
pause
endlocal
