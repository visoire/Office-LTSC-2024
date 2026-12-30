#Requires -Version 5.1
<#
.SYNOPSIS
    Installs Office LTSC Professional Plus 2024 (Word, Excel, PowerPoint) with Microsoft's ODT.

.DESCRIPTION
    Installs the newest perpetual Office edition: Office LTSC Professional Plus 2024
    (64-bit, channel PerpetualVL2024) with Word, Excel and PowerPoint only.

    The script downloads/uses Microsoft's official Office Deployment Tool (ODT) and
    installs directly from Microsoft's Office CDN.

    Licensing:
      * This script does NOT crack, bypass or extend any licence.
      * Without a valid licence Office runs in grace mode for 30 days and then
        switches to reduced functionality.
      * Legal activation needs a valid key (MAK / volume key) or the KMS host of
        your organisation. Use -ProductKey or -KmsHost, or activate later manually.
      * A retail key for "Office Home 2024" does NOT work with this volume edition.

.PARAMETER Language
    UI language of Office: de-de (default) or en-us.

.PARAMETER ProductKey
    Optional: valid 25-character product key for Office LTSC 2024 (MAK, or GVLK for KMS).

.PARAMETER KmsHost
    Optional: KMS host of your organisation, e.g. kms.example.org or kms.example.org:1688.
    Only use a KMS host that you are authorised to use.

.PARAMETER Force
    Continue even if a different Click-to-Run Office installation is present.

.PARAMETER PrepareOnly
    Only fetch/extract the ODT and write the configuration file; do not install.
    Works without administrator rights (uses %TEMP%).

.EXAMPLE
    powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Install-OfficeLTSC2024.ps1

.EXAMPLE
    powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Install-OfficeLTSC2024.ps1 -Language en-us

.EXAMPLE
    powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Install-OfficeLTSC2024.ps1 -ProductKey XXXXX-XXXXX-XXXXX-XXXXX-XXXXX

.EXAMPLE
    powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Install-OfficeLTSC2024.ps1 -KmsHost kms.example.org
#>
[CmdletBinding()]
param(
    [ValidateSet('de-de', 'en-us')]
    [string]$Language = 'de-de',

    [ValidatePattern('^$|^[A-Za-z0-9]{5}(-[A-Za-z0-9]{5}){4}$')]
    [string]$ProductKey = '',

    [ValidatePattern('^$|^[A-Za-z0-9.-]+(:\d{1,5})?$')]
    [string]$KmsHost = '',

    [switch]$Force,
    [switch]$PrepareOnly
)

$ErrorActionPreference = 'Stop'

# Known-good, current ODT link (Microsoft Download Center, id 49117, version 16.0.20527.20150, 2026-12-30).
$script:FallbackOdtUrl = 'https://download.microsoft.com/download/6c1eeb25-cf8b-41d9-8d0d-cc1dbc032140/officedeploymenttool_20527-20150.exe'
$script:DownloadCenterUrl = 'https://www.microsoft.com/en-us/download/details.aspx?id=49117'
$script:C2rRegPath = 'HKLM:\SOFTWARE\Microsoft\Office\ClickToRun\Configuration'

function Write-Step {
    param([string]$Text)
    Write-Host ""
    Write-Host "== $Text ==" -ForegroundColor Cyan
}

function Test-IsAdmin {
    $identity = [Security.Principal.WindowsIdentity]::GetCurrent()
    $principal = New-Object Security.Principal.WindowsPrincipal($identity)
    return $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
}

function Assert-MicrosoftSigned {
    param([string]$Path)
    $sig = Get-AuthenticodeSignature -FilePath $Path
    if ($sig.Status -ne 'Valid' -or -not $sig.SignerCertificate -or
        $sig.SignerCertificate.Subject -notmatch 'O=Microsoft Corporation') {
        throw "Signature of '$Path' is not a valid Microsoft signature (status: $($sig.Status))."
    }
}

function Resolve-OdtFile {
    param([string]$ScriptDir)

    $urls = New-Object 'System.Collections.Generic.List[string]'
    try {
        $page = Invoke-WebRequest -Uri $script:DownloadCenterUrl -UseBasicParsing -TimeoutSec 30
        $matches = [regex]::Matches($page.Content, 'https://download\.microsoft\.com/[^"''\s<>]+officedeploymenttool_[^"''\s<>]+\.exe', 'IgnoreCase')
        foreach ($m in $matches) {
            $u = $m.Value
            if (-not $urls.Contains($u)) { $urls.Add($u) }
        }
    }
    catch {
        Write-Warning "Download Center page not reachable, using known ODT link. ($($_.Exception.Message))"
    }
    if (-not $urls.Contains($script:FallbackOdtUrl)) { $urls.Add($script:FallbackOdtUrl) }

    foreach ($url in $urls) {
        $fileName = [System.IO.Path]::GetFileName(([uri]$url).AbsolutePath)
        $localPath = Join-Path $ScriptDir $fileName

        if (-not (Test-Path -LiteralPath $localPath)) {
            Write-Host "  Downloading Office Deployment Tool: $fileName"
            $partPath = "$localPath.part"
            try {
                $oldProgress = $ProgressPreference
                $ProgressPreference = 'SilentlyContinue'
                try {
                    Invoke-WebRequest -Uri $url -OutFile $partPath -UseBasicParsing -TimeoutSec 300
                }
                finally {
                    $ProgressPreference = $oldProgress
                }
                Move-Item -LiteralPath $partPath -Destination $localPath -Force
            }
            catch {
                if (Test-Path -LiteralPath $partPath) { Remove-Item -LiteralPath $partPath -Force -ErrorAction SilentlyContinue }
                Write-Warning "Download failed: $url"
                continue
            }
        }

        try {
            Assert-MicrosoftSigned -Path $localPath
            return $localPath
        }
        catch {
            Write-Warning $_.Exception.Message
        }
    }

    # Last resort: any ODT file in the script folder with a valid Microsoft signature.
    $localOdts = @(Get-ChildItem -LiteralPath $ScriptDir -Filter 'officedeploymenttool_*.exe' -File -ErrorAction SilentlyContinue |
        Sort-Object LastWriteTime -Descending)
    foreach ($f in $localOdts) {
        try {
            Assert-MicrosoftSigned -Path $f.FullName
            Write-Warning "Using local ODT file: $($f.Name)"
            return $f.FullName
        }
        catch { }
    }

    throw 'No valid Office Deployment Tool found and download failed.'
}

function New-OfficeConfigFile {
    param(
        [string]$Path,
        [string]$Language,
        [string]$ProductKey
    )

    $pidKeyAttribute = ''
    if ($ProductKey) { $pidKeyAttribute = ' PIDKEY="' + $ProductKey.ToUpperInvariant() + '"' }
    $configId = [guid]::NewGuid().ToString()

    $xml = @"
<?xml version="1.0" encoding="UTF-8"?>
<!-- Generated by Install-OfficeLTSC2024.ps1 -->
<Configuration ID="$configId">
  <Add OfficeClientEdition="64" Channel="PerpetualVL2024">
    <Product ID="ProPlus2024Volume"$pidKeyAttribute>
      <Language ID="$Language" />
      <ExcludeApp ID="Access" />
      <ExcludeApp ID="Groove" />
      <ExcludeApp ID="Lync" />
      <ExcludeApp ID="OneDrive" />
      <ExcludeApp ID="OneNote" />
      <ExcludeApp ID="Outlook" />
      <ExcludeApp ID="OutlookForWindows" />
      <ExcludeApp ID="Teams" />
    </Product>
  </Add>
  <Property Name="FORCEAPPSHUTDOWN" Value="TRUE" />
  <Property Name="AUTOACTIVATE" Value="1" />
  <Updates Enabled="TRUE" Channel="PerpetualVL2024" />
  <Display Level="Full" AcceptEULA="TRUE" />
  <AppSettings>
    <User Key="software\microsoft\office\16.0\excel\options" Name="defaultformat" Value="51" Type="REG_DWORD" App="excel16" Id="L_SaveExcelfilesas" />
    <User Key="software\microsoft\office\16.0\powerpoint\options" Name="defaultformat" Value="27" Type="REG_DWORD" App="ppt16" Id="L_SavePowerPointfilesas" />
    <User Key="software\microsoft\office\16.0\word\options" Name="defaultformat" Value="" Type="REG_SZ" App="word16" Id="L_SaveWordfilesas" />
  </AppSettings>
</Configuration>
"@

    $utf8NoBom = New-Object System.Text.UTF8Encoding($false)
    [System.IO.File]::WriteAllText($Path, $xml, $utf8NoBom)
}

# ---------------------------------------------------------------------------
# Elevation (skipped for -PrepareOnly)
# ---------------------------------------------------------------------------
if (-not $PrepareOnly -and -not (Test-IsAdmin)) {
    Write-Host "Administrator rights are required for installing Office. Opening UAC prompt..."
    $argList = @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', ('"' + $PSCommandPath + '"'), '-Language', $Language)
    if ($ProductKey) { $argList += @('-ProductKey', $ProductKey) }
    if ($KmsHost) { $argList += @('-KmsHost', $KmsHost) }
    if ($Force) { $argList += '-Force' }

    try {
        $elevated = Start-Process -FilePath 'powershell.exe' -Verb RunAs -ArgumentList ($argList -join ' ') -Wait -PassThru
        exit $elevated.ExitCode
    }
    catch {
        Write-Host "Elevation cancelled or not possible: $($_.Exception.Message)" -ForegroundColor Red
        exit 1
    }
}

$scriptDir = $PSScriptRoot
if (-not $scriptDir) { $scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Definition }

if ($PrepareOnly) {
    $workRoot = Join-Path $env:TEMP 'OfficeLTSC2024-Setup'
}
else {
    $workRoot = Join-Path $env:ProgramData 'OfficeLTSC2024-Setup'
}

try {
    # -----------------------------------------------------------------------
    # 1. Get ODT
    # -----------------------------------------------------------------------
    Write-Step 'Step 1/5: Locate Microsoft Office Deployment Tool (ODT)'
    $odtFile = Resolve-OdtFile -ScriptDir $scriptDir
    Write-Host "  Using: $odtFile"
    Write-Host "  Version: $((Get-Item -LiteralPath $odtFile).VersionInfo.ProductVersion)"

    # -----------------------------------------------------------------------
    # 2. Extract ODT
    # -----------------------------------------------------------------------
    Write-Step 'Step 2/5: Extract ODT'
    if (-not (Test-Path -LiteralPath $workRoot)) {
        New-Item -ItemType Directory -Path $workRoot -Force | Out-Null
    }
    $odtDir = Join-Path $workRoot 'odt'
    if (Test-Path -LiteralPath $odtDir) { Remove-Item -LiteralPath $odtDir -Recurse -Force }
    New-Item -ItemType Directory -Path $odtDir -Force | Out-Null

    $extract = Start-Process -FilePath $odtFile -ArgumentList ('/extract:"' + $odtDir + '" /quiet') -Wait -PassThru
    if ($extract.ExitCode -ne 0) {
        throw "Extracting the ODT failed (exit code $($extract.ExitCode))."
    }
    $setupExe = Join-Path $odtDir 'setup.exe'
    if (-not (Test-Path -LiteralPath $setupExe)) {
        throw 'setup.exe was not extracted.'
    }
    Write-Host "  setup.exe: $setupExe"

    # -----------------------------------------------------------------------
    # 3. Write configuration
    # -----------------------------------------------------------------------
    Write-Step 'Step 3/5: Write configuration (Office LTSC Professional Plus 2024, Word/Excel/PowerPoint)'
    $configPath = Join-Path $workRoot 'Configuration-Office2024.xml'
    New-OfficeConfigFile -Path $configPath -Language $Language -ProductKey $ProductKey
    Write-Host "  Language: $Language"
    if ($ProductKey) { Write-Host '  Product key: supplied (will be applied after installation)' }
    else { Write-Host '  Product key: none (Office installs with the public GVLK; activation still requires a licence)' }
    if ($KmsHost) { Write-Host "  KMS host: $KmsHost" }
    Write-Host "  Config: $configPath"

    if ($PrepareOnly) {
        Write-Host ''
        Write-Host 'PrepareOnly finished. Nothing was installed.' -ForegroundColor Green
        exit 0
    }

    # -----------------------------------------------------------------------
    # 4. Check existing installation and install
    # -----------------------------------------------------------------------
    $c2r = Get-ItemProperty -Path $script:C2rRegPath -ErrorAction SilentlyContinue
    $skipInstall = $false
    if ($c2r -and $c2r.ProductReleaseIds) {
        if ($c2r.ProductReleaseIds -match 'ProPlus2024Volume') {
            Write-Step 'Step 4/5: Office LTSC Professional Plus 2024 is already installed - skipping installation'
            Write-Host "  Products: $($c2r.ProductReleaseIds)"
            Write-Host "  Version:  $($c2r.VersionToReport)"
            $skipInstall = $true
        }
        elseif (-not $Force) {
            Write-Warning "Another Click-to-Run Office installation was found: $($c2r.ProductReleaseIds)"
            throw 'Uninstall the existing Office first or run the script with -Force.'
        }
    }

    if (-not $skipInstall) {
        Write-Step 'Step 4/5: Install Office LTSC Professional Plus 2024 (Word, Excel, PowerPoint)'
        Write-Host '  Downloading from Microsoft Office CDN and installing. This can take 5-20 minutes.'
        Write-Host '  Do not close this window.'
        $install = Start-Process -FilePath $setupExe -ArgumentList ('/configure "' + $configPath + '"') -Wait -PassThru
        Write-Host "  ODT exit code: $($install.ExitCode)"
        if (@(0, 3010, 1641) -notcontains $install.ExitCode) {
            throw "Office installation failed (ODT exit code $($install.ExitCode)). Check the logs in $env:TEMP\OfficeSetup*.log"
        }
    }

    # -----------------------------------------------------------------------
    # 5. Locate installation, activation, status
    # -----------------------------------------------------------------------
    Write-Step 'Step 5/5: Check installation and activation status'
    $c2r = Get-ItemProperty -Path $script:C2rRegPath -ErrorAction SilentlyContinue
    $installCandidates = @()
    if ($c2r -and $c2r.InstallationPath) { $installCandidates += [string]$c2r.InstallationPath }
    $installCandidates += 'C:\Program Files\Microsoft Office'
    $installCandidates += 'C:\Program Files (x86)\Microsoft Office'

    $ospp = $null
    foreach ($root in ($installCandidates | Select-Object -Unique)) {
        foreach ($rel in @('Office16\ospp.vbs', 'ospp.vbs', 'root\Office16\ospp.vbs')) {
            $candidate = Join-Path $root $rel
            if (Test-Path -LiteralPath $candidate) { $ospp = $candidate; break }
        }
        if ($ospp) { break }
    }

    $appsDir = $null
    foreach ($root in ($installCandidates | Select-Object -Unique)) {
        $candidate = Join-Path $root 'root\Office16'
        if (Test-Path -LiteralPath (Join-Path $candidate 'WINWORD.EXE')) { $appsDir = $candidate; break }
    }
    if ($appsDir) {
        Write-Host "  Install directory: $appsDir"
        foreach ($exe in @('WINWORD.EXE', 'EXCEL.EXE', 'POWERPNT.EXE')) {
            $present = Test-Path -LiteralPath (Join-Path $appsDir $exe)
            Write-Host ("  {0,-13} {1}" -f $exe, $(if ($present) { 'installed' } else { 'NOT FOUND' }))
        }
    }
    else {
        Write-Warning 'Office directory not found under the usual paths. Check Start menu shortcuts.'
    }

    if ($ospp) {
        if ($ProductKey) {
            Write-Host '  Applying product key...'
            & cscript.exe //Nologo $ospp "/inpkey:$ProductKey" | Out-Host
        }
        if ($KmsHost) {
            Write-Host "  Setting KMS host: $KmsHost"
            & cscript.exe //Nologo $ospp "/sethst:$KmsHost" | Out-Host
        }
        if ($ProductKey -or $KmsHost) {
            Write-Host '  Trying to activate...'
            & cscript.exe //Nologo $ospp '/act' | Out-Host
        }

        Write-Host '  Licence status (ospp.vbs /dstatus):'
        & cscript.exe //Nologo $ospp '/dstatus' | Out-Host
    }
    else {
        Write-Warning 'ospp.vbs not found. Check activation in Word/Excel under File > Account.'
    }

    if (-not $ProductKey -and -not $KmsHost) {
        Write-Host ''
        Write-Host 'IMPORTANT: No product key and no KMS host were supplied.' -ForegroundColor Yellow
        Write-Host 'Office runs in grace mode (30 days) and then with reduced functionality.' -ForegroundColor Yellow
        Write-Host 'For permanent activation supply a valid key or your organisation KMS host (see Tutorial.md).' -ForegroundColor Yellow
    }

    Write-Host ''
    Write-Host 'Done.' -ForegroundColor Green
    exit 0
}
catch {
    Write-Host ''
    Write-Host "ERROR: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}
