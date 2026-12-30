@echo off
REM Wrapper: Set-Language.ps1 - Office-Sprache wechseln.
REM Beispiel: Set-Language.cmd en-us   (oder fr-fr, es-es, ja-jp, zh-cn, ...)
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0Set-Language.ps1" -Language %1
pause
