# Excel-Installation & Lizenz – Recherche-Zusammenfassung

> Ursprünglich `office.pdf` (PDF notizen aus vier YouTube-Videos plus
> Lizenz-Recherche). Original nach Konvertierung entfernt.
> Stand: 30.12.2026

## Video 1: „How to Download Excel For Free 2026" (HowToQurTu)

- **URL:** youtube.com/watch?v=gPREJRptghI
- **Veröffentlicht:** 10.02.2024 · **Länge:** 3:45 · **Aufrufe:** 937.602

### Ablauf (Schritt für Schritt)

1. Browser: nach „Office Deployment Tool" suchen, Microsoft-Ergebnis öffnen
   (Download-Center id 49117). Bei Browser-Pause: „Unverifizierte Datei" wählen.
2. Nach „Office Customization Tool" suchen, Microsoft-Ergebnis öffnen
   (config.office.com/deploymentsettings).
3. Architektur 64 Bit lassen; unter Office Suites **Office LTSC Professional Plus
   2021** Volumenlizenz wählen.
4. Alle Apps außer Excel ausschalten, Sprache wählen, weiter.
5. „MSI-Version deinstallieren" aus, fertig → Export (Office Open XML).
6. Downloads → Ordner `office` anlegen, beide Dateien hinein; ODT als
   Administrator entpacken; Ordner auf `C:\office` verschieben.
7. CMD als Administrator: `cd c:\office` + `setup /configure configuration.xml`.
8. Nach Abschluss Excel im Startmenü prüfen.

### Lücken

- Titel sagt 2026, Upload ist von 2024.
- Das Video endet mit „Excel ist da" — **keine Lizenz-/Aktivierungsprüfung**,
  kein Nachweis für kostenlose Dauerhaftigkeit.
- Versprochene Abschnitte (Windows 7, Mac, Telugu/Hindi, gekappte Versionen)
  fehlen komplett.

## Video 2: „How to Download and Install Microsoft Excel for Free" (Shax Finds)

- **URL:** youtube.com/watch?v=6c8KK7hcsUc
- **Veröffentlicht:** 13.08.2026 · **Länge:** 0:54 · **Aufrufe:** 12.916

### Ablauf

- **Weg A (Microsoft Store):** Store öffnen → „Microsoft 365 Copilot" (kostenlos)
  installieren → App starten → mit Microsoft-Konto anmelden → über das App-Menü
  Excel öffnen.
- **Weg B (Web-Installer):** microsoft.com/en-us/download-office →
  „Download for Windows" → installieren → Konto-Anmeldung → Excel.

### Lücken

- Beschreibt die **Abo-/Store-Variante** (Microsoft 365), nicht LTSC.
- Bestätigt nirgends, dass die Desktop-App ohne bezahltes Abo free bleibt.
- Zeigt weder Excel for Web noch eine Tabellenberechnung.

## Video 3: „Install Microsoft Office 2024 & 365 – EXPLAINED!" (ITInsider)

- **URL:** youtube.com/watch?v=Hc6mqMY8JgU
- **Veröffentlicht:** 03.12.2026 · **Länge:** 7:57 · **Aufrufe:** 8.405

### Ablauf

1. Office Customization Tool: 64 Bit, **Office LTSC Professional Plus 2024**
   Volumenlizenz, Kanal/Version unverändert.
2. Alle Apps außer Word + Excel ausschalten, Sprache wählen (EN-GB), Export.
3. ODT herunterladen, Ordner `Office 2024` anlegen, XML hinein, ODT als Admin
   entpacken, Ordner auf `C:\` kopieren.
4. CMD als Administrator: `cd` + `setup.exe /configure configuration.xml`.
5. Word starten, Lizenz annehmen; Excel prüfen; **Datei → Konto** zeigt
   „Aktivierung erfordert einen gültigen Produktschlüssel".
6. Offline-Betrieb: Defender-Firewall → Outbound/Inbound-Regeln für
   `winword.exe`/`excel.exe` „Verbindung blockieren".
7. `OSPPREARM.EXE` in `C:\Program Files\Microsoft Office\Office16` als
   Administrator ausführen (setzt Grace-Period zurück).

### Lücken

- Titel verspricht „2024 & 365", gezeigt wird nur LTSC 2024.
- Firewall-Blockade ersetzt keine Lizenz; kein Nachweis für Dauerhaftigkeit.
- OSPPREARM wird als „Grace-Period-Verwaltung" beschrieben, aber seine
  **5×-Grenze** (~180 Tage) nicht erwähnt.

## Video 4 (älter): „Download and Install Office 2024 … Genuine Version" (Michael Akpatsu)

- **URL:** youtube.com/watch?v=Hp7J0T8lIEQ
- **Veröffentlicht:** 27.11.2024 · **Länge:** 4:52 · **Aufrufe:** 3.839.266

### Ablauf

Wie Video 3 (OCT → ODT → CMD als Admin → `setup.exe /configure`), aber:
- Suite-Choice vage („Office 365 oder Office 2024"),
- endet sofort nach dem Start von Word — **keine Aktivierung, kein Konto,
  keine Prüfung**,
- Drittanbieter-Werbelinks in der Beschreibung (4DDiG File Repair,
  WhatsApp-Support-Gruppe).

### Vergleich Video 3 vs. Video 4

Beide nutzen OCT + ODT + CMD (Admin). Video 3 (Dez 2026) ergänzt
Aktivierungsprüfung, Firewall-Blockade und OSPPREARM; Video 2 (Nov 2024,
viel mehr Aufrufe) lässt alles außer „Word starten" weg. **Keines der beiden
Videos zeigt eine legale Aktivierung für die kostenlose Dauerhaftigkeit.**

## Lizenz-Frage: „Wie lange hält das aus, ohne abzulaufen? 7 Tage / 1 Monat?"

**Unaktivierte Office-LTSC-Professional-Plus-2024-Volumen-Installationen laufen
standardmäßig 30 Tage** auf dem lokalen Grace-Timer (Quelle:
it.cornell.edu/software-licensing; Microsoft-Doku nennt ein 25-Tage-Fenster
vor bestimmten Benachrichtigungen). Automatic Updates abschalten oder Office in
der Firewall blockieren **stoppt den Countdown nicht** — der Timer läuft lokal.

### Wie lange hält welcher Aufbau ohne Aktivierung?

| Aufbau | Haltet ohne Aktivierung |
|---|---|
| **Office LTSC 2024 / 2021 Volumen** (ODT, Videos 1, 3, 4) | **30 Tage** Grace → danach Nur-Lesen-Modus (Dokumente nur ansehen) |
| **Office Retail** (Home, Personal) | bis **5 Tage**, nur **1** Rearm via OSPPREARM |
| **Microsoft 365 Desktop/Store-App** (Video 2) | Nur-Lesen ohne Abo bzw. **1 Monat** Gratis-Test, der in ein bezahltes Abo übergeht; OSPPREARM setzt M365-Abo-Lizenzen nicht zurück |

### Was Blockieren/Abschalten bewirkt

Weder Auto-Update aus noch Firewall-In-/Outbound-Regeln (Video 3) stoppen das
Ablauf. Blockade verhindert nur Kontakt zu Aktivierungs-/Update-Servern und
Cloud-Features — der lokale Countdown läuft trotzdem.

### OSPPREARM und seine Grenze

`OSPPREARM.EXE` ist ein Microsoft-IT-Admin-Werkzeug: setzt den lokalen
Grace-Timer auf 30 Tage zurück und friert ihn ein, bis eine Office-App startet
oder `ospp.vbs` läuft; resetet auch die Client-Maschinen-ID (CMID).
**Harte Grenze: 5 Rearms** pro Installation (danach Fehler wie `0xc004d307`,
außer die Maschine aktiviert gegen einen KMS-Server — das restored 1 Rearm).
Mit den ersten 30 Tagen = theoretische Obergrenze **180 Tage** (6 Zyklen);
dritte Guides berichten je nach Rearm-Stand auch 120 Tage. Reines Hintendrehen
außerhalb der Lizenz kann gegen Microsofts Lizenzbedingungen verstoßen.

### Exakte Resttage prüfen

```cmd
:: CMD als Administrator (Titel beginnt mit "Administrator:")
cd "C:\Program Files\Microsoft Office\Office16"
cscript ospp.vbs /dstatus        :: LICENSE STATUS (GRACE/NOTIFICATIONS) + REMAINING GRACE
cd C:\Windows\System32
cscript slmgr.vbs /dlv all       :: Rest-Rearm-Zahl zum Office-LTSC-SKU
```

### Offizielle Wege ohne Ablauf (kein Grace-Timer)

- **Microsoft 365 for Web** (kostenlos): excel.cloud.microsoft mit kostenlosem
  Microsoft-Konto, 5 GB OneDrive; Formeln, Sortieren, Filtern, Charts,
  PivotTables; Export als .xlsx/.pdf/.csv. Nachteile: nur mit Internet, keine
  Makros, keine Desktop-Tools (Power Pivot, Erweiterter Filter).
- **LibreOffice** (offline, kostenlos): .docx/.xlsx/.pptx lokal öffnen/bearbeiten.
- **Bezahlt Perpetual-Lizenz** (Office 2024 Home / Home & Business): Einmalkauf
  ~149 $ / 249 $ (USA 2025/26), Support bis **09.10.2029**, danach weiter nutzbar
  ohne Patches. Euro-Preise weichen ab → deutsche Preise vor Kauf prüfen.
- **Institutionelle Lizenzen:** Office 365 A1 (nur Web; Verkauf via Web Direct
  endet 05.11.2026, Ablösung 01.01.2028) oder A3/A5 (Desktop-Apps) über die
  Schule/Behörde. KMS-Aktivierung im Organisationsnetz: 180 Tage zwischen
  Check-ins, Erneuerung alle 7 Tage.

### Hinweis zum aktuellen Stand

Datumsabhängige Lizenz- und Ablöseregeln (Support-Ende LTSC 2024 im Oktober
2029, A1-Veränderungen 2026→2028) können sich durch Microsoft-Policy ändern —
vor Verwendung auf microsoft.com gegengeprüfen.
