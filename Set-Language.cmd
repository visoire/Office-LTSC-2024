@echo off
REM Wrapper: Set-Language.ps1 - Office-Sprache wechseln.
REM Beispiel: Set-Language.cmd en-us   (oder fr-fr, es-es, ja-jp, zh-cn, ...)
if "%~1"=="" (
  echo Aufruf: Set-Language.cmd ^<code^>   z. B. Set-Language.cmd en-us
  echo Bekannte Codes: de-de en-us en-gb fr-fr es-es it-it nl-nl pt-br pt-pt
  echo                ru-ru ja-jp ko-kr zh-cn zh-tw ar-sa cs-cz da-dk fi-fi
  echo                el-gr hu-hu nb-no pl-pl sv-se tr-tr ca-es
  pause
  exit /b 1
)
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0Set-Language.ps1" -Language "%~1"
pause
