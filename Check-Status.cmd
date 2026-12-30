@echo off
REM ============================================================
REM  Check-Status.cmd - Zeigt alles Wichtige zum Stand:
REM  Apps, Ohook-Hook-Dateien, Lizenzstatus (SPP), Updates.
REM ============================================================
setlocal
set "OFFICE=C:\Program Files\Microsoft Office"

echo === Apps (root\Office16) ===
for %%A in (WINWORD EXCEL POWERPNT) do (
  if exist "%OFFICE%\root\Office16\%%A.EXE" (echo   [OK]      %%A.EXE) else (echo   [FEHLT]   %%A.EXE)
)

echo.
echo === Ohook-Hook (root\vfs\System) ===
if exist "%OFFICE%\root\vfs\System\sppc.dll" (
  echo   [OK]      sppc.dll - Hook vorhanden
  for %%F in ("%OFFICE%\root\vfs\System\sppc.dll") do echo             Groesse: %%~zF Bytes
) else (
  echo   [FEHLT]   sppc.dll - Ohook ausfuehren: Activate-Ohook.cmd
)
if exist "%OFFICE%\root\vfs\System\sppcs.dll" (
  echo   [OK]      sppcs.dll  - SymbolicLink
) else (
  echo   [FEHLT]   sppcs.dll
)

echo.
echo === Lizenzstatus (SPP-Ebene; OOB_GRACE ist bei Ohook NORMAL) ===
if exist "%OFFICE%\Office16\OSPP.VBS" (
  cscript //Nologo "%OFFICE%\Office16\OSPP.VBS" /dstatus
) else (
  echo   OSPP.VBS nicht gefunden - Office installiert?
)

echo.
echo === Auto-Updates ===
set "UPD="
for /f "tokens=3" %%V in ('reg query "HKLM\SOFTWARE\Microsoft\Office\ClickToRun\Configuration" /v UpdatesEnabled 2^>nul ^| findstr /i "UpdatesEnabled"') do set "UPD=%%V"
if /i "%UPD%"=="True" goto :upd_on
if "%UPD%"=="0x1" goto :upd_on
if defined UPD goto :upd_off
echo   Updates: unbekannt ^(Registry-Wert fehlt^)
goto :upd_end
:upd_on
echo   Updates: EIN   ^(Security-/Qualitaetsupdates bis 10.2029^)
goto :upd_end
:upd_off
echo   Updates: AUS   ^(Fix-Stand, "Crack-Modus"^)
:upd_end

echo.
echo === Konto ===
reg query "HKCU\Software\Microsoft\Office\16.0\Common\Identity\Identities" >nul 2>&1
if errorlevel 1 (echo   Abgemeldet - fuer Ohook/Lizenz kein Konto noetig.) else (echo   Mindestens ein Konto angemeldet - Details in Word: Datei ^> Konto)
pause
endlocal
