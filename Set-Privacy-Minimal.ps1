<#
.SYNOPSIS
    Datenschutz auf Minimal stellen: moeglichst wenig Daten an Microsoft.

.DESCRIPTION
    Setzt die Privacy-Policies aus der Microsoft-Doku
    (learn.microsoft.com > "Use policy settings to manage privacy controls")
    fuer den aktuellen Benutzer:

      HKCU:\Software\Policies\Microsoft\Office\16.0\Common\Privacy
        (laut office16.admx gilt 1=Enabled, 2=Disabled - hier alle auf 2 = AUS)
        disconnectedstate            = 2   (keine verbundenen Erfahrungen)
        usercontentdisabled          = 2   (kein Inhalts-Upload/Analyse)
        downloadcontentdisabled      = 2   (kein Online-Content-Download)
        controllerconnectedservicesenabled = 2 (optionale Dienste aus)
      HKCU:\Software\Policies\Microsoft\Office\Common\ClientTelemetry
        sendtelemetry                = 3   (Neither: keine Diagnosedaten)
      HKCU:\Software\Microsoft\Office\16.0\Common\Privacy
        OptinPromptShown             = 1   (Privacy-Dialog ueberspringen)

    Hinweis: "Required service data" (Lizenz-/Update-Basics) geht immer raus,
    auch bei Neither. Und: Updates prueft Office weiterhin, solange
    UpdatesEnabled=1 ist (seehe Updates-Off.cmd).

.PARAMETER AllUsers
    Alle lokalen Benutzerprofile setzen (erfordert Admin; laedt pro Profil
    NTUSER.DAT, wie es MAS macht).

.EXAMPLE
    .\Set-Privacy-Minimal.ps1
    .\Set-Privacy-Minimal.ps1 -AllUsers
#>
[CmdletBinding()]
param([switch]$AllUsers)

$ErrorActionPreference = 'Stop'

# Elevation (Policies-Keys unter HKCU\Software\Policies\...\Office sind
# vom Admin-installierten Office angelegt und brauchen Admin-Rechte)
$identity = [Security.Principal.WindowsIdentity]::GetCurrent()
$isAdmin = (New-Object Security.Principal.WindowsPrincipal($identity)).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
    Write-Host 'Administratorrechte noetig - oeffne UAC...'
    $argList = @('-NoProfile','-ExecutionPolicy','Bypass','-File',('"'+$PSCommandPath+'"'))
    if ($AllUsers) { $argList += '-AllUsers' }
    $p = Start-Process powershell -Verb RunAs -ArgumentList ($argList -join ' ') -Wait -PassThru
    exit $p.ExitCode
}

function Set-PrivacyForHive {
    param([string]$HiveRoot)   # z. B. 'HKCU:' oder 'HKU:\S-1-5-21-...'
    $p1 = Join-Path $HiveRoot 'Software\Policies\Microsoft\Office\16.0\Common\Privacy'
    $p2 = Join-Path $HiveRoot 'Software\Policies\Microsoft\Office\Common\ClientTelemetry'
    $p3 = Join-Path $HiveRoot 'Software\Microsoft\Office\16.0\Common\Privacy'
    if (-not (Test-Path $p1)) { New-Item -Path $p1 -Force | Out-Null }
    if (-not (Test-Path $p2)) { New-Item -Path $p2 -Force | Out-Null }
    if (-not (Test-Path $p3)) { New-Item -Path $p3 -Force | Out-Null }
    Set-ItemProperty -Path $p1 -Name 'disconnectedstate' -Value 2 -Type DWord
    Set-ItemProperty -Path $p1 -Name 'usercontentdisabled' -Value 2 -Type DWord
    Set-ItemProperty -Path $p1 -Name 'downloadcontentdisabled' -Value 2 -Type DWord
    Set-ItemProperty -Path $p1 -Name 'controllerconnectedservicesenabled' -Value 2 -Type DWord
    Set-ItemProperty -Path $p2 -Name 'sendtelemetry' -Value 3 -Type DWord
    Set-ItemProperty -Path $p3 -Name 'OptinPromptShown' -Value 1 -Type DWord
}

Set-PrivacyForHive -HiveRoot 'HKCU:'
Write-Host 'Privacy minimal gesetzt (aktueller Benutzer).' -ForegroundColor Green

if ($AllUsers) {
    $profileList = 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\ProfileList'
    $count = 0
    Get-ChildItem $ProfileList | ForEach-Object {
        $sid = $_.PSChildName
        if ($sid -notmatch '^S-1-5-21-') { return }   # System-SIDs ueberspringen
        $img = (Get-ItemProperty $_.PSPath).ProfileImagePath
        if (-not $img) { return }
        $loadedPath = "Registry::HKEY_USERS\$sid"
        if (Test-Path $loadedPath) {
            # Hive ist bereits geladen (angemeldeter Benutzer): direkt schreiben
            Set-PrivacyForHive -HiveRoot $loadedPath
            $count++
            return
        }
        $ntdat = Join-Path $img 'NTUSER.DAT'
        if (-not (Test-Path $ntdat)) { return }
        $regMount = "HKU\MAS_$sid"          # reg.exe Syntax: ohne Doppelpunkt
        reg load $regMount $ntdat *> $null
        if ($LASTEXITCODE -eq 0) {
            try {
                Set-PrivacyForHive -HiveRoot "Registry::HKEY_USERS\MAS_$sid"
                $count++
            }
            finally {
                [GC]::Collect(); [GC]::WaitForPendingFinalizers()   # .NET-Handles freigeben
                reg unload $regMount *> $null
            }
        }
    }
    Write-Host "Privacy minimal gesetzt fuer $count weitere(s) Profil(e)." -ForegroundColor Green
}

Write-Host ''
Write-Host 'Ruegaendig machen (Policies entfernen):' -ForegroundColor DarkGray
Write-Host '  Remove-ItemProperty "HKCU:\Software\Policies\Microsoft\Office\16.0\Common\Privacy" -Name disconnectedstate,usercontentdisabled,downloadcontentdisabled,controllerconnectedservicesenabled'
Write-Host '  Remove-ItemProperty "HKCU:\Software\Policies\Microsoft\Office\Common\ClientTelemetry" -Name sendtelemetry'
