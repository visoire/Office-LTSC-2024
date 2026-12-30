# Office-Versionen, Suites und Installation – Tutorial

Stand: 30.12.2026

## 0. Kurzfassung

- Die **neueste dauerhafte (Perpetual-)Ausgabe** von Microsoft Office ist **Office LTSC 2024** (Professional Plus, Standard, Embedded) bzw. für Privatkunden **Office Home 2024** / **Office Home & Business 2024** (Retail). Ein „Office 2026“, „Office 2026 Professional“ oder „Office LTSC 2026“ gibt es auf Microsofts offiziellen Seiten (Stand 30.12.2026) **nicht**.
- Was oft als „Version 26“ auftaucht, ist **Microsoft 365 Apps, Current Channel, Version 2612** (Build 20729.20116, 24.12.2026). Das ist die **Abo-Version**; die Nummer 2612 bedeutet Jahr 2026 / Monat 12. Sie braucht ein aktives Microsoft-365-Abo und ist nicht dauerhaft kostenlos.
- **LTSC** heißt *Long Term Servicing Channel*: eine Ausgabe für Organisationen mit festem Funktionsumfang, ohne neue Features nach dem Release, mit Sicherheitsupdates über fünf Jahre, Volumenlizenzierung und Aktivierung über KMS oder MAK.
- **Es gibt keinen legalen Weg, Word, Excel und PowerPoint auf dem Desktop dauerhaft kostenlos und ohne Ablaufdatum zu betreiben** – weder mit LTSC 2024 noch mit Microsoft 365 Apps 2612. Ohne gültige Lizenz läuft Office LTSC 2024 nur **30 Tage** (Grace Period) und danach im eingeschränkten Funktionsumfang (Dokumente nur lesen). Das bestätigt auch deine Recherche (`office-pdf.md`).
- Dieses Paket installiert **Office LTSC Professional Plus 2024** (Kanal `PerpetualVL2024`) mit **Word, Excel und PowerPoint** über Microsofts offizielles Office Deployment Tool (ODT). Dauerhaft aktiv wird die Installation nur mit gültigem Product Key oder KMS-Server deiner Organisation (Firma, Hochschule, Behörde).

## 1. Was ist LTSC?

**LTSC = Long Term Servicing Channel** (deutsch etwa „langfristiger Wartungskanal“; Microsoft schreibt in der Office-Doku auch „Long Term Service Channel“). LTSC ist **kein eigenes Programm und keine kostenlose Lizenz**, sondern eine **Servicing-Variante** von Office für Organisationen:

| Merkmal | Office LTSC 2024 | Microsoft 365 Apps (Abo) |
|---|---|---|
| Art | Perpetual Edition mit festem Feature-Stand | Abo-Edition mit laufenden Feature-Updates |
| Neue Funktionen | **Keine** nach dem Release | Regelmäßig (monatlich) |
| Updates | Sicherheits- und Qualitätsupdates für den Build 2408 | Neue Versionen/Features (z. B. 2612) |
| Support | 5 Jahre Mainstream-Support: **18.09.2024 – 09.10.2029** (PT) | Solange das Abo aktiv ist |
| Bezug | Volumenlizenzierung (Organisationen) | Microsoft 365 Personal/Family/Business/Enterprise/Education |
| Aktivierung | KMS-Server der Organisation oder MAK-Key | Anmeldung mit Microsoft-Konto und aktivem Abo |
| Apps | feste Auswahl je Edition (z. B. Professional Plus, Standard) | je nach Abo, inkl. Teams/OneDrive/Copilot |
| Cloud/Copilot | Nur Basisumfang, keine neuen cloudgestützten Features | Ja, abhängig vom Abo |
| Gedacht für | regulierte/abgeschottete Umgebungen, die keine Feature-Updates wollen | Nutzer, die immer die neuesten Funktionen wollen |

Wichtig:

- **LTSC ist nicht „lebenslang kostenlos“.** Die Lizenz ist dauerhaft (perpetual), kostet aber Geld und wird über Volumenlizenzverträge erworben. Nach dem Support-Ende 2029 funktioniert die Software weiter, bekommt aber keine Sicherheitsupdates mehr.
- **„Perpetual“ ≠ kostenlos, „LTSC“ ≠ Crack.** LTSC ist einfach die langfristig gepflegte, funktionsstabile Ausgabe.
- Die aktuelle LTSC-Generation heißt **Office LTSC 2024**; die vorherige **Office LTSC 2021** ist seit Oktober 2026 ohne Support. Die alte `Configuration.xml` in diesem Ordner gehört noch zu Office LTSC Professional Plus 2021 und ist deshalb veraltet.
- Warum das Skript LTSC 2024 nimmt: Nur diese Schiene ist dauerhaft lizenzierbar (Perpetual) und über ODT mit KMS/MAK aktivierbar. Microsoft 365 Apps 2612 ist dagegen untrennbar an ein Abo gebunden.

## 2. Alle Office-Suites und Versionen (Stand 30.12.2026)

### 2.1 Produktfamilien

| Familie / Produkt | Aktuelle Version | Bezug und Lizenz | Aktivierung | Support-Ende | Zielgruppe |
|---|---|---|---|---|---|
| **Microsoft 365 Apps** (Abo) | Current Channel **Version 2612, Build 20729.20116** (24.12.2026); Product ID `O365ProPlusRetail`, Kanal `Current` | Microsoft-365-Abo (monatlich/jährlich); Testphase üblich 1 Monat | Microsoft-Konto + aktives Abo | Abo-Ende | Privatnutzer/Unternehmen, die neueste Features und Cloud-Funktionen wollen |
| **Office LTSC 2024** (Volumen) | **Version 2408, Build 17932.21236** (18.12.2026); Kanal `PerpetualVL2024` | Einmalkauf über Volumenlizenz (Organisationen) | KMS oder MAK | **09.10.2029** (PT) | Firmen, Behörden, Hochschulen, regulierte Umgebungen mit festem Feature-Stand |
| **Office 2024 Retail** (Privatkunden) | Version 2408 (gleiche Sicherheitsbuilds wie Office 2024) | Einmalkauf für 1 PC/Mac: **Office Home 2024** oder **Office Home & Business 2024** | Microsoft-Konto | **09.10.2029** (PT) | Privatanwender, die einmal kaufen und dauerhaft nutzen wollen |
| **„Office 2026“ / „Office 2026 Professional“ / „Office LTSC 2026“** | **existiert nicht** | – | – | – | – |
| Office LTSC 2021 (alt) | 2021er-Generation | Volumenlizenz | KMS/MAK | **Support beendet (Oktober 2026)** | veraltet – nicht mehr verwenden |
| Office 2016 / 2019 | 2016er-Generation | Volumenlizenz/Retail | KMS/MAK | Support beendet (14.10.2025) | veraltet |

Hinweis zu Datumsangaben: Microsoft nennt Zeiten in Pacific Time (PT). „09.10.2029“ entspricht dem 10.10.2029, 06:59:59 PT.

### 2.2 Enthaltene Apps je Suite

| Suite | Enthaltene Apps |
|---|---|
| **Office LTSC Professional Plus 2024** | Access, Excel, OneNote, Outlook, PowerPoint, Word; Skype for Business optional; **Publisher nicht mehr enthalten** (wird nach Oktober 2026 eingestellt), Teams nicht vorinstalliert |
| Office LTSC Standard 2024 | kleinere Volumen-Edition (ohne Access) |
| Office LTSC Embedded 2024 | Volume-Edition für eingebettete/OEM-Szenarien |
| **Office Home 2024** | Word, Excel, PowerPoint, OneNote (ohne Outlook) |
| **Office Home & Business 2024** | Word, Excel, PowerPoint, Outlook, OneNote |
| **Microsoft 365 Apps** | Word, Excel, PowerPoint, Outlook, Access, OneNote, OneDrive, Teams, Copilot – je nach Abo/Plan |
| **Unsere Installation** (`Configuration-Office2024.xml`) | **nur Word, Excel, PowerPoint** (alle anderen Apps per `ExcludeApp` ausgeschlossen) |

Wichtig: „Professional“ allein ist bei Office 2024 keine offizielle Retail-Edition. Die Volumen-Edition heißt **Professional Plus**; im Privatkundenbereich heißen die Perpetual-Editionen **Home** und **Home & Business**.

### 2.3 Versionsnummern richtig lesen

| Schreibweise | Bedeutung |
|---|---|
| **2024** | Produktgeneration (Jahr der Veröffentlichung) von Office LTSC 2024 und Office 2024 Retail |
| **2408** | Feature-Build von Office 2024/LTSC 2024 (August 2024). LTSC bleibt auf diesem Build; nur die Sicherheitsbuilds steigen (z. B. 17932.21236) |
| **2612** | Microsoft-365-Apps-Release **Jahr 2026, Monat 12** (Dezember 2026), Build 20729.20116. **Kein Produkt „Office 2026“!** |
| **16.0.20527.20150** | Version des Office Deployment Tool (ODT), unabhängig von der Office-Version |
| **16.0** | gemeinsame Hauptversionsnummer aller modernen Click-to-Run-Office-Versionen |

### 2.4 Was ist mit „Office 2026 Professional“?

- Microsoft führt auf seinen offiziellen Seiten und in der Lifecycle-Datenbank (Stand 30.12.2026) **kein** Produkt „Office 2026“, „Office 2026 Professional“ oder „Office LTSC 2026“.
- Die offizielle aktuelle Perpetual-Ausgabe ist **Office LTSC 2024** (Professional Plus / Standard / Embedded) und im Handel **Office Home 2024** / **Office Home & Business 2024**.
- Die einzige „26“-Nummer ist die Abo-Version **Microsoft 365 Apps Version 2612** (Dezember 2026). Sie ist kein neuer Perpetual-Nachfolger.
- **Vorsicht bei Angeboten wie „Office 2026 Professional“ oder billigen „Office 2024 Professional Plus“-Keys im Netz:** Solche Bezeichnungen sind keine offiziellen Microsoft-Produkte. Häufig handelt es sich um Graumarkt-/Volumen-Keys oder Abo-Bundles, deren Herkunft und dauerhafte Nutzbarkeit unklar sind. Der öffentliche GVLK ist ausdrücklich nicht für die Aktivierung einer privaten Office-Kopie zu Hause gedacht.

### 2.5 Kann man Microsoft 365 Apps (Version 2612) installieren?

Technisch ja – über ODT mit einer anderen Konfiguration:

```xml
<Configuration>
  <Add OfficeClientEdition="64" Channel="Current">
    <Product ID="O365ProPlusRetail">
      <Language ID="de-de" />
      <ExcludeApp ID="Access" />
      <ExcludeApp ID="Groove" />
      <ExcludeApp ID="Lync" />
      <ExcludeApp ID="OneDrive" />
      <ExcludeApp ID="OneNote" />
      <ExcludeApp ID="Outlook" />
      <ExcludeApp ID="Teams" />
    </Product>
  </Add>
  <Display Level="Full" AcceptEULA="TRUE" />
</Configuration>
```

Das ist **nicht** Teil dieses Skripts, weil daran ein kostenpflichtiges Microsoft-365-Abo hängt: Nach Ablauf/Testende schaltet die App in den eingeschränkten Modus. Wenn du ein gültiges Abo hast und trotzdem Version 2612 möchtest, sag Bescheid – dann kann eine separate Konfiguration dafür angelegt werden.

## 3. Wichtig: Kostenlos und ohne Ablauf geht nicht

- Ohne gültige Lizenz läuft Office LTSC 2024 nur **30 Tage** (Grace Period) und danach im eingeschränkten Funktionsumfang (Dokumente nur lesen).
- Updates abschalten oder die Firewall blockieren hält den Countdown nicht auf; der Timer läuft lokal.
- `OSPPREARM` setzt den Timer zurück, ist aber auf 5 Wiederholungen begrenzt (maximal etwa 180 Tage) und verstößt bei reiner Verlängerung gegen die Lizenzbedingungen.
- Öffentliche KMS-Server, Aktivierer-Skripte und Cracks sind keine gültige Lizenz, meist illegal und oft mit Malware verseucht.

Deshalb enthält dieses Paket **bewusst keinen Crack, keinen öffentlichen KMS-Server und keine OSPPREARM-Schleife**. Das Skript installiert Office sauber über Microsofts offiziellen Kanal. Dauerhaft aktiv wird es nur mit einer gültigen Lizenz (Schlüssel oder KMS-Server deiner Organisation). Deshalb wurde Office auch noch nicht ungefragt installiert: Eine unaktivierte Installation wäre genau die 30-Tage-Testphase, die du nicht willst.

Die einzige dauerhaft kostenlose offizielle Option sind die Microsoft-365-Web-Apps im Browser (kein Desktop, nicht Teil dieses Skripts).

## 4. Dateien in diesem Ordner

Neu erstellt:

| Datei | Zweck |
|---|---|
| `officedeploymenttool_20527-20150.exe` | Aktuelles Office Deployment Tool (ODT) von Microsoft, Version 16.0.20527.20150, Signatur geprüft |
| `Configuration-Office2024.xml` | Konfiguration: Office LTSC Professional Plus 2024, 64 Bit, Deutsch, nur Word/Excel/PowerPoint (Referenz bzw. für manuelle Nutzung) |
| `Install-OfficeLTSC2024.ps1` | Installationsskript (nutzt/herunterlädt ODT, erzeugt die Konfiguration, installiert, prüft Aktivierung) |
| `Install-Office.cmd` | Komfort-Wrapper: per Doppelklick starten, UAC bestätigen |
| `Tutorial.md` | Diese Anleitung |

Hinweis: Das PowerShell-Skript erzeugt seine eigene Konfiguration unter `C:\ProgramData\OfficeLTSC2024-Setup\Configuration-Office2024.xml` (Inhalt wie die XML-Datei hier, ggf. mit angepasster Sprache/Key). Wer die XML hier ändert (z. B. Outlook zusätzlich zulassen), muss sie manuell mit `setup.exe /configure Configuration-Office2024.xml` verwenden oder die ExcludeApp-Zeilen im Skript anpassen. Der feste ASCII-Dateiname vermeidet Probleme mit lokalisierten Dateinamen (siehe Abschnitt 6, Möglichkeit C).

Alte Dateien (unverändert liegen gelassen, nicht verwenden):

| Datei | Warum veraltet |
|---|---|
| `setup.exe`, `officedeploymenttool_18827-20140.exe` | ODT 16.0.18827.20140 (Juni 2025) |
| `Configuration.xml` | Office LTSC Professional Plus **2021**, Kanal `PerpetualVL2021`, Sprache `en-us`; Office LTSC 2021 hat seit Oktober 2026 keinen Support mehr |
| `configuration-Office365-x64.xml` | Microsoft-365-Beispielkonfiguration |
| `office-txt.md`, `office-pdf.md` | Notizen bzw. Recherche-Zusammenfassung (aus den früheren office.txt/office.pdf konvertiert) |

## 5. Voraussetzungen

- Windows 10 oder Windows 11, 64 Bit (hier: Windows 11 Home, 64 Bit)
- Administratorkonto (der UAC-Dialog muss bestätigt werden)
- Internetverbindung zu Microsoft (Office CDN)
- etwa 6 GB freier Speicherplatz
- Word, Excel und PowerPoint dürfen gerade nicht laufen
- keine andere Click-to-Run-Office-Version installiert (falls doch: vorher deinstallieren oder `-Force` verwenden)

## 6. Schritt 1: Installation starten

### Möglichkeit A – Doppelklick

1. Im Explorer in diesen Ordner wechseln.
2. `Install-Office.cmd` doppelklicken.
3. Im UAC-Dialog **Ja** klicken.
4. Das Fenster offen lassen, bis **Done.** erscheint (5–20 Minuten, je nach Internet).

### Möglichkeit B – PowerShell

PowerShell (bzw. Windows Terminal) **als Administrator** öffnen, dann:

```powershell
cd "C:\Users\root\Desktop\Dokumenten\office"
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Install-OfficeLTSC2024.ps1
```

Standardsprache ist Deutsch (`de-de`). Englische Oberfläche:

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Install-OfficeLTSC2024.ps1 -Language en-us
```

Was das Skript macht:

1. Holt die aktuelle ODT-Download-Adresse von der Microsoft-Downloadseite (Fallback: bekannte Direkt-URL) und prüft die Microsoft-Signatur.
2. Entpackt die ODT nach `C:\ProgramData\OfficeLTSC2024-Setup\odt`.
3. Schreibt die Konfiguration nach `C:\ProgramData\OfficeLTSC2024-Setup\Configuration-Office2024.xml`.
4. Führt `setup.exe /configure ...` aus und installiert **Office LTSC Professional Plus 2024** mit **Word, Excel, PowerPoint** (Access, Outlook, OneNote, OneDrive, Teams usw. sind ausgeschlossen).
5. Prüft die installierten Programme und gibt den Lizenzstatus aus (`ospp.vbs /dstatus`).

Nur vorbereiten/testen, ohne zu installieren (funktioniert auch ohne Adminrechte):

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Install-OfficeLTSC2024.ps1 -PrepareOnly
```

### Möglichkeit C – Offizielle manuelle Installation mit CMD (Office Customization Tool + ODT)

So funktioniert die Installation von Hand, wie in vielen Anleitungen/Videos gezeigt:

1. **Konfiguration erstellen:** <https://config.office.com/deploymentsettings> (Office Customization Tool) öffnen, Produkt/Sprache/Apps wählen, exportieren (Office Open XML Formats).
   - **Achtung:** Die heruntergeladene Datei heißt je nach Systemsprache **nicht** zwingend `configuration.xml`, sondern z. B. `configurazione.xml` (Italienisch), `Konfiguration.xml` (Deutsch) oder `configuración.xml` (Spanisch). Das ist die häufigste Ursache für den Fehler `ERROR 0-2048 (0)` / „Couldn't install“.
2. **Datei bereitlegen:** Die XML in `Configuration.xml` umbenennen (oder den tatsächlichen Namen im Befehl verwenden) und im selben Ordner wie die passende `setup.exe` ablegen, z. B. in `C:\office2024`.
   - **Nicht die alte Datei in diesem Ordner verwenden:** Die hier vorhandene `Configuration.xml` gehört noch zu **Office LTSC 2021**. Die neue Konfiguration heißt hier `Configuration-Office2024.xml`; also entweder `setup.exe /configure Configuration-Office2024.xml` oder in einem eigenen Ordner `C:\office2024` mit `Configuration.xml` arbeiten.
   - **Aktuelles ODT verwenden:** Die `setup.exe` im Ordner ist die alte ODT-Version 16.0.18827.20140. Nutze den aktuellen ODT `officedeploymenttool_20527-20150.exe` (entpacken, z. B. nach `C:\office2024`) oder nach `-PrepareOnly` die Datei `C:\ProgramData\OfficeLTSC2024-Setup\odt\setup.exe`.
3. **CMD als Administrator öffnen:** Startmenü → `cmd` tippen → Rechtsklick auf „Eingabeaufforderung“ → **Als Administrator ausführen**. Der Fenstertitel muss mit `Administrator:` beginnen (oder Win+X → Terminal (Admin)). Ohne Adminrechte schlägt die Installation fehl.
4. **Befehl ausführen:**
   ```cmd
   cd /d C:\office2024
   setup.exe /configure Configuration.xml
   ```
   Falls die Datei anders heißt (z. B. `Configuration-Office2024.xml`):
   ```cmd
   setup.exe /configure Configuration-Office2024.xml
   ```
5. Warten, bis die Installation fertig ist, dann das Fenster schließen.

Wichtig: Der Dateiname im Befehl muss zum tatsächlich vorhandenen Dateinamen passen. Groß-/Kleinschreibung spielt unter Windows keine Rolle, der Name selbst aber schon.

## 7. Schritt 2: Dauerhaft aktivieren

### 7.1 Status prüfen

Nach der Installation in einer Eingabeaufforderung (oder PowerShell):

```powershell
cd "C:\Program Files\Microsoft Office\Office16"
cscript //Nologo ospp.vbs /dstatus
```

Bedeutung:

- `LICENSE STATUS: ---LICENSED---` → dauerhaft aktiviert (bei KMS: 180 Tage, verlängert sich automatisch im Organisationsnetz)
- `LICENSE STATUS: ---GRACE---` mit `REMAINING GRACE: ...` → **nicht aktiviert**, läuft nach 30 Tagen ab
- `LICENSE STATUS: ---NOTIFICATIONS---` → abgelaufen, nur noch eingeschränkt nutzbar

### 7.2 Variante A: Gültiger Product Key (MAK/Volumenlizenz)

Falls du einen gültigen 25-stelligen Schlüssel für Office LTSC 2024 hast (z. B. von deiner Organisation):

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Install-OfficeLTSC2024.ps1 -ProductKey XXXXX-XXXXX-XXXXX-XXXXX-XXXXX
```

Das Skript erkennt die bereits installierte 2024er-Version, überspringt die Installation und aktiviert mit dem Schlüssel. Alternativ manuell:

```powershell
cscript //Nologo ospp.vbs /inpkey:XXXXX-XXXXX-XXXXX-XXXXX-XXXXX
cscript //Nologo ospp.vbs /act
cscript //Nologo ospp.vbs /dstatus
```

### 7.3 Variante B: KMS-Server deiner Organisation

Nur verwenden, wenn du dafür berechtigt bist (Firma, Hochschule, Behörde):

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Install-OfficeLTSC2024.ps1 -KmsHost kms.example.org
```

Alternativ manuell (`host` oder `host:1688`):

```powershell
cscript //Nologo ospp.vbs /sethst:kms.example.org
cscript //Nologo ospp.vbs /act
cscript //Nologo ospp.vbs /dstatus
```

Wichtig: Der öffentliche Generic Volume License Key (`XJ2XN-FW8RK-P4HMP-DKDBV-GCVGB`) für Office LTSC Professional Plus 2024, den Office standardmäßig installiert, ist **keine Lizenz**. Microsoft schreibt ausdrücklich, dass GVLKs nicht geeignet sind, eine persönliche Office-Kopie zu Hause zu aktivieren. Ohne KMS-Server deiner Organisation passiert damit nichts.

### 7.4 Variante C: Einmalkauf (kostenpflichtig, Retail)

Für Privatpersonen sind das die dauerhaften Retail-Versionen zum Einmalkauf (Aktivierung über Microsoft-Konto, Installation über Microsoft-Konto/office.com – **nicht** über dieses Volume-Skript):

- **Office Home 2024**: Word, Excel, PowerPoint, OneNote
- **Office Home & Business 2024**: zusätzlich Outlook

Preise laut Microsoft/Handel (USA, Stand 2026): etwa 149 USD (Home) bzw. 249 USD (Home & Business); Euro-Preise können abweichen. Support bis 09.10.2029.

### 7.5 Variante D: Kostenlos, aber kein Desktop

Microsoft 365 Web-Apps (Word, Excel, PowerPoint im Browser) sind offiziell dauerhaft kostenlos, benötigen ein Microsoft-Konto und Internet. Kein Ersatz für die Desktop-Apps.

## 8. Schritt 3: Installation kontrollieren

- Startmenü öffnen und nach `Word`, `Excel`, `PowerPoint` suchen.
- In Word/Excel: **Datei → Konto** zeigt unter „Produktinformationen“ den Aktivierungsstatus.
- Programme liegen unter `C:\Program Files\Microsoft Office\root\Office16\` (`WINWORD.EXE`, `EXCEL.EXE`, `POWERPNT.EXE`).

## 9. Deinstallieren

Einstellungen → Apps → Installierte Apps → **Microsoft Office LTSC Professional Plus 2024** (bzw. „Microsoft Office LTSC …“) → Deinstallieren. Danach ggf. neu starten.

## 10. Fehlerbehebung

### Video-Bericht: „Fix Product Activation Failed in Microsoft Excel“ (Tech Decode, 01.10.2025)

Quelle: <https://www.youtube.com/watch?v=l555b4UfZio> (abgerufen am 30.12.2026), Dauer 1:02 Min.

**Was im Video gezeigt wird:**

- Excel startet mit der Meldung **„Product Activation Failed“** in der Titelzeile und dem „Microsoft Office Activation Wizard“ für eine nicht aktivierte Installation von **Office LTSC Professional Plus 2024**.
- Der Autor öffnet `C:\Program Files\Microsoft Office\Office16` (bei 32-Bit-Installation stattdessen `C:\Program Files (x86)\Microsoft Office\Office16`) und startet dort **`OSPPREARM.EXE`** (ca. 232 KB) per Rechtsklick **„Als Administrator ausführen“** dreimal hintereinander.
- Danach ist die Meldung in Excel zunächst verschwunden und der Aktivierungsassistent erscheint beim nächsten Start nicht mehr.

**Einordnung – warum das kein dauerhafter Fix ist:**

- `OSPPREARM.EXE` **aktiviert Office nicht.** Es ist ein offizielles Microsoft-Werkzeug für IT-Administratoren, das den lokalen **30-Tage-Grace-Timer neu startet** (Rearm) und die Client-Machine-ID zurücksetzt. Der Timer bleibt bis zum nächsten Start einer Office-App bzw. von `ospp.vbs` eingefroren.
- Die Meldung verschwindet dadurch nur **vorübergehend**; nach Ablauf der rund 30 Tage erscheint sie wieder.
- Microsoft begrenzt die Zahl der Rearms auf **5** pro Installation (theoretisch maximal etwa 180 Tage). Danach liefert `OSPPREARM` einen Fehler wie `0xc004d307`, sofern keine KMS-Aktivierung stattgefunden hat.
- Das Video zeigt keine Aktivierung, keinen Product Key und keinen KMS-Server, sondern nur das kurzfristige Verschieben der Ablaufmeldung. Es erklärt auch nicht, ob oder wann die Meldung zurückkommt.
- `OSPPREARM` wiederholt nur zur Vermeidung einer Lizenz einzusetzen, kann gegen Microsofts Lizenzbedingungen verstoßen. Es ist kein Ersatz für einen gültigen Product Key oder KMS-Server und deshalb hier nicht als Aktivierungsweg eingebaut.

Status und Restzeit lassen sich jederzeit prüfen mit `cscript //Nologo ospp.vbs /dstatus` (Felder `LICENSE STATUS` und `REMAINING GRACE`, siehe Abschnitt 7.1).

### Weitere Fehlerbilder

- **`ERROR 0-2048 (0)` / „Couldn't install“ bei manueller Installation:** Meist passt der Dateiname in `setup.exe /configure <datei>` nicht zur Konfigurationsdatei. Der Office Customization Tool exportiert die XML je nach Systemsprache nicht als `configuration.xml`, sondern z. B. als `configurazione.xml` (Italienisch) oder `Konfiguration.xml` (Deutsch). Lösung: Datei in `Configuration.xml` umbenennen (oder den tatsächlichen Namen im Befehl verwenden), im selben Ordner wie `setup.exe` ablegen und CMD **als Administrator** ausführen. Außerdem prüfen, dass du nicht versehentlich die alte `Configuration.xml` (Office 2021) in diesem Ordner aufrufst.
- **„It can work for only one month“ / Erfahrungsberichte über einen Monat Laufzeit:** Das ist kein Fehler und kein Trick, sondern die normale **30-Tage-Grace-Phase** einer nicht aktivierten Volumen-Installation. Nach etwa einem Monat schaltet Office auf eingeschränkten Funktionsumfang (Dokumente nur lesen). Das lässt sich nur mit einem gültigen Product Key oder KMS-Server dauerhaft ändern; Updates abschalten, Firewall-Regeln oder `OSPPREARM` helfen nicht dauerhaft (siehe Abschnitte 3 und 7 sowie den Video-Bericht oben).
- **UAC abgebrochen:** Skript erneut starten und im UAC-Dialog „Ja“ wählen.
- **Andere Office-Version gefunden:** zuerst deinstallieren; oder `-Force` an das Skript anhängen.
- **Download/Installation schlägt fehl:** Internet, Proxy und Zeitsynchronisation prüfen. Logs liegen unter `%TEMP%\OfficeSetup*.log` sowie im ODT-Ordner `C:\ProgramData\OfficeLTSC2024-Setup\odt`.
- **Exitcode 3010 oder 1641:** Neustart erforderlich – das Skript wertet das als Erfolg.
- **Kein Internet auf der Downloadseite:** Skript nutzt automatisch die bekannte Direkt-URL. Die mitgelieferte `officedeploymenttool_20527-20150.exe` wird samt Signatur geprüft und direkt verwendet.
- **Aktivierung schlägt fehl:** Schlüssel/KMS-Host prüfen; KMS braucht Sichtbarkeit zum Server (Port 1688/TCP). `ospp.vbs /dstatus` zeigt den genauen Fehlercode.

## 11. Quellen (abgerufen am 30.12.2026)

- Office Customization Tool (OCT): <https://config.office.com/deploymentsettings>
- Office Deployment Tool (Microsoft Download Center): <https://www.microsoft.com/en-us/download/details.aspx?id=49117> – aktuelle Version 16.0.20527.20150
- Office LTSC 2024 bereitstellen: <https://learn.microsoft.com/en-us/office/ltsc/2024/deploy>
- Überblick Office LTSC 2024 (Definition LTSC, Apps, Support): <https://learn.microsoft.com/en-us/office/ltsc/2024/overview>
- Office LTSC 2024 Lifecycle (Support bis 09.10.2029 PT): <https://learn.microsoft.com/en-us/lifecycle/products/office-ltsc-2024>
- Office 2024 Retail Lifecycle (Home/Home & Business, Support bis 09.10.2029 PT): <https://learn.microsoft.com/en-us/lifecycle/products/office-2024>
- Office LTSC 2021 Lifecycle (Support beendet Oktober 2026): <https://learn.microsoft.com/en-us/lifecycle/products/office-ltsc-2021>
- Release Notes Microsoft 365 Apps Current Channel (Version 2612, Build 20729.20116): <https://learn.microsoft.com/en-us/officeupdates/current-channel>
- Update-Verlauf Microsoft 365 Apps nach Datum: <https://learn.microsoft.com/en-us/officeupdates/update-history-microsoft365-apps-by-date>
- Update-Verlauf Office LTSC 2024 / Office 2024 (Version 2408, Build 17932.21236): <https://learn.microsoft.com/en-us/officeupdates/update-history-office-2024>
- ODT-Konfigurationsoptionen (Product IDs, Channel `PerpetualVL2024`, ExcludeApp): <https://learn.microsoft.com/en-us/microsoft-365-apps/deploy/office-deployment-tool-configuration-options>
- GVLKs für KMS (Professional Plus 2024: `XJ2XN-FW8RK-P4HMP-DKDBV-GCVGB`): <https://learn.microsoft.com/en-us/office/volume-license-activation/gvlks>
- Microsoft-Vergleich Microsoft 365 / Office 2024 (Home & Business 2024): <https://www.microsoft.com/en-us/microsoft-365/buy/compare-all-microsoft-365-products>
- KMS-Ablauf (180 Tage, Verlängerung): <https://it.cornell.edu/software-licensing/timetable-kms-activation-and-reactivation>
- Rearm/OSPPREARM: <https://learn.microsoft.com/en-us/office/volume-license-activation/rearm-an-office-installation-on-an-image-when-using-kms-to-activate>
- Video „Fix Product Activation Failed in Microsoft Excel“ (Tech Decode, 01.10.2025): <https://www.youtube.com/watch?v=l555b4UfZio> – zeigt dreimaliges Ausführen von `OSPPREARM.EXE`; verschiebt nur die Ablaufmeldung, aktiviert Office nicht
- `office-pdf.md` in diesem Ordner (aus der früheren office.pdf konvertiert)
