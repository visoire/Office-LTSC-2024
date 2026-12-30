@echo off
REM ============================================================
REM  Updates-Off.cmd - Auto-Updates AUS ("Crack-Modus")
REM  Office bleibt fuer immer im aktuellen Stand: kein Check,
REM  kein Ueberschreiben des Ohook-Hooks, nichts aendert sich.
REM  Kosten: keine Sicherheitsupdates mehr (Support-Ende 10.2029).
REM ============================================================
setlocal
net session >nul 2>&1
if %errorlevel%==0 goto :doit
powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
exit /b
:doit
reg add "HKLM\SOFTWARE\Microsoft\Office\ClickToRun\Configuration" /v UpdatesEnabled /t REG_DWORD /d 0 /f >nul
schtasks /Change /TN "Microsoft\Office\Office Automatic Updates 2.0" /Disable >nul 2>&1
schtasks /Change /TN "Microsoft\Office\Office Feature Updates" /Disable >nul 2>&1
schtasks /Change /TN "Microsoft\Office\Office Feature Updates Logon" /Disable >nul 2>&1
powershell -NoProfile -Command "Restart-Service ClickToRunSvc -ErrorAction SilentlyContinue"
echo Auto-Updates AUS. Office prueft nicht mehr nach Updates
echo und der Ohook-Hook wird nicht mehr ueberschrieben.
pause
endlocal
