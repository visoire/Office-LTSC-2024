# Office LTSC Professional Plus 2024 – Dauerhaft kostenlos installieren

Open-Source-Projekt: installiert **Word, Excel und PowerPoint** in der neuesten
dauerhaften Office-Version (Office LTSC Professional Plus 2024) und aktiviert sie
**ohne Geld, ohne Testphase, ohne Ablaufdatum** – mit dem Open-Source-Aktivator
[Microsoft Activation Scripts (MAS)](https://github.com/massgravel/Microsoft-Activation-Scripts),
Methode **Ohook**.

**Local-first:** Alle benötigten Dateien liegen in diesem Ordner (ODT-Installer,
Aktivierungs-Skript, Konfiguration, Dokumentation). Es wird nichts von GitHub oder
einer Website nachgeladen – auch wenn die Repositories gelöscht werden, funktioniert
die Installation von diesem Ordner allein.

## Schnellstart

**Alles auf einmal (1 UAC):** `Install-Complete.cmd` (Doppelklick) – installiert,
aktiviert (Ohook), setzt Datenschutz minimal, schaltet Updates aus.

Oder einzeln:
1. **Office installieren** (UAC bestätigen, 5–20 Minuten): `Install-Office.cmd`
   (Doppelklick) oder `powershell -File .\Install-OfficeLTSC2024.ps1`
2. **Dauerhaft aktivieren** (Word/Excel/PPT vorher schließen): `Activate-Ohook.cmd`
   → Erwartete Ausgabe: `Office is permanently activated.`
3. **Prüfen:** `Check-Status.cmd` oder Word öffnen → **Datei → Konto** → „Produkt aktiviert".

Für KI-Agenten: [AI.md](AI.md). Komplette Durchführung + Code-Prüfung: [qwen.md](qwen.md).
Office-Grundlagen (Versionen, ODT, Grace-Period): [Tutorial.md](Tutorial.md).

## Wie funktioniert der Bypass (Ohook) genau?

Ohook macht zwei Dinge, beide dauern Sekunden:

1. **Key installieren:** Der öffentliche MAK-Key `4YV2J-VNG7W-YGTP3-443TK-TF8CP`
   wird über die Windows-Lizenzdienste (SPP) installiert – derselbe Key, den
   Office bei der Installation ohnehin mitbringt.
2. **DLL-Hook:** In `root\vfs\System\` landet eine **eigene, 9-KB-`sppc.dll`**
   plus SymbolicLink `sppcs.dll` → `System32\sppc.dll`. Office lädt die Hook-DLL
   zuerst (DLL-Suchreihenfolge); sie reicht alle Lizenz-Abfragen durch, aber
   **überschreibt den Status immer auf „aktiviert"**.

Ergebnis: Office meldet sich **dauerhaft aktiviert** – ohne Erneuerung, ohne
KMS-Server, ohne Ablaufdatum, offline. Der Hook ist tiny und importiert nur
`sppcs.dll`/`KERNEL32`/`SHLWAPI` (keine Netzwerk-/Registry-APIs – im Code geprüft).

### Ist das die beste Methode overall?

Für „für immer, offline, ohne Server, ohne Aufwand": **ja.** Im Vergleich:

| Methode | Dauer | Benötigt | Für diesen Fall |
|---|---|---|---|
| **Ohook** (gewählt) | **unbegrenzt** | nichts (lokal) | ✅ beste Wahl |
| Online KMS (MAS) | 180 Tage, dann Erneuerung | (öffentlicher) KMS-Server + Internet | ⚠️ Ablauf-Risiko ohne Netz |
| KMS-Emulator (z. B. py-kms) | 180 Tage, Auto-Renewal | laufender Dienst/Python | ⚠️ mehr Aufwand, gleiches Ziel |
| OSPPREARM | max. 5× ≈ 180 Tage | nichts | ❌ kein Dauerweg |
| Echter Key (MAK/Retail) | unbegrenzt | Geld (~149–249 €) | ✅ falls Lizenz kommt (siehe Do's) |
| TSforge / HWID | unbegrenzt | – | sind **Windows**-Aktivatoren, nicht Office |

Einzierter „Schwäche": technisch kein gekaufter Key (bei Microsoft-Audit wäre
eine Volumenlizenz fällig) und der Hook kann bei **großen** Office-Updates
überschrieben werden → dann `Activate-Ohook.cmd` erneut ausführen.

## Alle Skripte & Wrappper

| Datei | Doppelklick-Bedienung | Was sie tut |
|---|---|---|
| `Install-Complete.cmd` | – | **DER Gesamt-Installer (1 UAC):** installieren + Ohook + Datenschutz + Updates aus |
| `Install-Office.cmd` | – | Office installieren (ODT, UAC) |
| `Activate-Ohook.cmd` | – | Dauerhaft aktivieren (MAS `/Ohook`, UAC) |
| `Check-Status.cmd` | – | Zeigt Apps, Hook, Lizenz-, Update- & Konto-Status |
| `Updates-Off.cmd` | – | **Auto-Updates AUS** („Crack-Modus": Fix-Stand für immer) |
| `Updates-On.cmd` | – | Auto-Updates EIN (Security-Patches bis 10.2029) |
| `Set-Privacy-Minimal.cmd` | – | Datenschutz minimal (Telemetry/Connected Experiences aus) |
| `Set-Language.cmd en-us` | – | Office-Sprache wechseln (auch fr-fr, ja-jp, zh-cn, …) |
| `Add-App.cmd outlook` | – | Weitere Apps nachrüsten (outlook, onenote, access, teams, onedrive, all) |
| `MAS_AIO.cmd` | Menü | MAS v3.14 komplett (Ohook, HWID, TSforge, Online KMS, Troubleshoot) |

Ohne Doppelklick: `Install-OfficeLTSC2024.ps1` unterstützt auch
`-ProductKey XXXXX…` (echte Lizenz) und `-KmsHost kms.firma.de` – kommt die
Lizenz, ist der Wechsel damit ease.

## Wissensstand: die häufigen Fragen

### Konto / Anmeldung – anmelden oder nicht?

**Nicht anmelden.** Office 2024 LTSC + Ohook läuft komplett ohne Microsoft-Konto
(auf diesem PC bestätigt: `SignedOutOneAuthMigrationComplete`, kein Identity-Key).
Anmeldung bringt nur OneDrive-Sync, Office-Themes und Retail-Aktivierung – hier
alles verzichtbar. Weniger Konto = weniger Daten, nichts hängt an einem Account.
**Ausnahme:** Später doch Retail-Key oder OneDrive-Sync → dann anmelden.

### Auto-Updates – an oder aus?

Beides möglich, Scripts dafür (`Updates-Off.cmd` / `Updates-On.cmd`):

- **AUS („Crack-Modus")**: nichts ändert sich je mehr, Hook wird nicht
  überschrieben, „funktioniert für immer". Kosten: keine Sicherheitsupdates.
- **EIN (Standard)**: Sicherheits-/Qualitätsupdates (Build 17932.x) bis
  **09.10.2029**; danach läuft die Software weiter, ohne Patches.
  Risiko: nach großen Updates ggf. Ohook erneut ausführen.

Empfehlung für diesen Fall: **Updates AUS**, bis eine echte Lizenz kommt.

### Auto-Updates AN lassen – funktioniert die aktivierte („gecrackte") Version dann weiter?

**Ja, ganz normal.** Zwei Mechanismen, warum das unproblematisch ist:

1. **Der MAK-Key** liegt in den Windows-Lizenzdiensten (SPP) – das ist OS-Ebene.
   Office-Updates fassen ihn nicht an.
2. **Der Ohook-Hook** (`sppc.dll` in `root\vfs\System\`) liegt im Office-Baum.
   So funktioniert er: Office startet → DLL-Suchreihenfolge findet **zuerst die
   eigene Hook-DLL** (bevor `System32\sppc.dll`) → die Hook-DLL leitet jede
   Lizenzabfrage an die echte DLL weiter (SymbolicLink `sppcs.dll`), überschreibt
   aber die Antwort immer auf „aktiviert". Updates ersetzen die App-Binaries in
   `Office16`, fassen den Hook aber in der Regel **nicht** an.

**Was kann trotzdem passieren:**

- Ein **großes** Build-Update überschreibt den Hook → Office meldet sich
  wieder als nicht aktiviert → `Activate-Ohook.cmd` (10 Sekunden) repariert es.
- **Vollständige Deinstallation** von Office entfernt den Hook → nachher Ohook erneut.
- **Smart App Control** (falls später aktiv) blockiert die unsignierte DLL →
  Office startet gar nicht → SAC deaktivieren.

**Fazit:** Updates AN = Sicherheits-Patches bis 10/2029 + minimale Chance,
dass man nach einem großen Update einmal `Activate-Ohook.cmd` erneut ausführt.
Updates AUS = Fix-Stand, nichts ändert sich je. Beides läuft – wer patches will,
kann sie anlassen; der „Crack" überlebt die Updates.

### Datenschutz – welche Daten gehen an Microsoft?

Fünf Stellschrauben (Microsoft-Doku „manage-privacy-controls"), gesetzt durch
`Set-Privacy-Minimal.cmd`:

| Was | Default | Minimal (Skript) |
|---|---|---|
| Diagnosedaten (`SendTelemetry`) | Optional + Required | **Neither** (keine) |
| Verbundene Erfahrungen, die Content analysieren | an | **aus** (`UserContentDisabled`) |
| Verbundene Erfahrungen, die Online-Content laden (Bing, Aktien, Übersetzung…) | an | **aus** (`DownloadContentDisabled`) |
| Optionale verbundene Dienste | an | **aus** (`ControllerConnectedServicesEnabled`) |
| Gesamt: verbundene Erfahrungen | an | **aus** (`DisconnectedState`) |

Bleibt immer: **Required service data** (Lizenz-/Update-Basics – auch bei
Neither) und der Update-Check an officecdn.microsoft.com (solange
`UpdatesEnabled=1`). Beides sind Minimal-Telefonate, kein Nutzungsverhalten.
Für alle Profile: `Set-Privacy-Minimal.ps1 -AllUsers`.

### OneDrive?

**Nicht installiert** (`ExcludeApp OneDrive` in der Konfiguration) – kein Sync,
keine Cloud-Aufforderung, kein Speicher-Zwang. Nachrüsten: `Add-App.cmd onedrive`.

### Microsoft Defender?

- Defender meldet `MAS_AIO.cmd` als `Wacatac.B!ml`/`HackTool` – **False Positive**
  beim Batch-Aktivator (der Skript-Header beschwert sich selbst darüber).
  **Exclusion für den Ordner ist gesetzt** – sonst quarantänisiert Defender die
  Datei sofort (passiert beim ersten Download genau so).
- **Smart App Control** (Windows 11) steht auf „Evaluation": aktiviert sie sich
  später, blockiert sie evtl. die unsignierte `sppc.dll` → Office startet nicht
  mehr. Dann SAC in den Windows-Sicherheitseinstellungen deaktivieren.
- Office selbst braucht keine Defender-Ausnahmen.

### Sprachen?

`Set-Language.cmd <code>` wechselt die Office-Oberflächensprache in-place
(1–5 Minuten, kein Voll-Download). ODT-Codes: `de-de`, `en-us`, `en-gb`,
`fr-fr`, `es-es`, `it-it`, `nl-nl`, `pt-br`, `ru-ru`, `ja-jp`, `ko-kr`,
`zh-cn`, `zh-tw`, `ar-sa` u. a. Mehrere Sprachen gleichzeitig: die
`Configuration-Office2024.xml`Editieren (mehrere `<Language ID="…"/>`-Zeilen)
und `setup.exe /configure` direkt laufen lassen.

## Do's & Don'ts

**Do's**
- ✅ Word/Excel/PowerPoint **schließen** vor `Activate-Ohook.cmd`
- ✅ Nach großen Office-Updates oder Deinstallation: Ohook **erneut** ausführen
- ✅ `MAS_AIO.cmd` vom **lokalen** Ordner nutzen (nicht `irm get.activated.win`
  mit veränderter URL – dort kursieren gefälschte Kopien)
- ✅ Defender-**Exclusion** behalten (sonst Quarantäne)
- ✅ Mit `Check-Status.cmd` prüfen, bevor man „repariert"
- ✅ Kommt eine echte Lizenz: `Install-OfficeLTSC2024.ps1 -ProductKey …` oder `-KmsHost …`
- ✅ Andere Sprache: `Set-Language.cmd en-us`; andere Apps: `Add-App.cmd outlook`

**Don'ts**
- ❌ `OOB_GRACE 30 days` in `OSPP.VBS /dstatus` **nicht „reparieren"** – bei
  Ohook normal (SPP-Ebene), der Hook wirkt in den Apps
- ❌ Office deinstallieren ohne danach Ohook erneut auszuführen
- ❌ Smart App Control einschalten, ohne zu wissen, dass sie die Hook-DLL
  blockieren kann
- ❌ Ohook mit offenen Office-Apps ausführen
- ❌ `sppc.dll` im `vfs\System`-Ordner „löschen, weil komisch" – das ist der Hook
- ❌ Updates an machen **und** vergessen, dass der Hook dabei überschrieben
  werden kann (dann eben Ohook erneut)
- ❌ Einloggen „sichershalber" – braucht nichts, kostet nur Daten

## Was ist drin?

| Datei | Zweck |
|---|---|
| `Install-Office.cmd` / `Install-OfficeLTSC2024.ps1` | Installation (ODT lokal, Konfiguration, Status) |
| `Configuration-Office2024.xml` | ODT-Konfiguration (Referenz/manuelle Nutzung) |
| `Activate-Ohook.cmd` | Dauerhafte Aktivierung (MAS `/Ohook`) |
| `MAS_AIO.cmd` | MAS v3.14 (GPL-3.0) – der Aktivator |
| `Check-Status.cmd` | Status: Apps, Hook, Lizenz, Updates, Konto |
| `Updates-Off.cmd` / `Updates-On.cmd` | Auto-Updates umschalten |
| `Set-Privacy-Minimal.cmd` / `.ps1` | Datenschutz minimal |
| `Set-Language.cmd` / `.ps1` | Sprache wechseln |
| `Add-App.cmd` / `.ps1` | Apps nachrüsten |
| `officedeploymenttool_20527-20150.exe` | Microsofts ODT v16.0.20527.20150 |
| `AI.md` | Anleitung für KI-Agenten |
| `SOURCES.md` | Herkunft + SHA256 aller Fremdateien |
| `Tutorial.md` | Office-Grundlagen (Versionen, ODT, Grace-Period) |
| `qwen.md` | Durchführungs-Protokoll + Code-Prüfung |
| `office-pdf.md`, `office-txt.md` | Recherche-Notizen (aus office.pdf/office.txt konvertiert, Originale entfernt) |

## Lizenz

- `MAS_AIO.cmd`: GPL-3.0, © massgravel (Microsoft-Activation-Scripts), v3.14
- Skripte und Dokus in diesem Projekt: MIT – siehe [LICENSE.md](LICENSE.md)
