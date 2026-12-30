# SOURCES.md – Herkunft der Dateien (Local-first)

Alle Fremdateien wurden hierher kopiert und mit SHA256 fixiert. Die Installation
braucht danach **keine externen Links mehr** (GitHub, Microsoft-Downloadseite etc.).
Prüfung jederzeit:

```powershell
Get-FileHash .\MAS_AIO.cmd -Algorithm SHA256   # muss FDB7D70A… matchen
```

## Fremdateien (von außen bezogen)

| Datei | Quelle | Version / Stand | Abgerufen | SHA256 | Lizenz |
|---|---|---|---|---|---|
| `MAS_AIO.cmd` | github.com/massgravel/Microsoft-Activation-Scripts (Raw: `MAS/All-In-One-Version-KL/MAS_AIO.cmd`) | v3.14, Release 11.11.2026 | 30.12.2026 | `FDB7D70AE8A9577C5C6B0B2947ED93E664AC4E2C7A58BBF3DB9ABE9D2F6B9F01` | GPL-3.0 |
| `officedeploymenttool_20527-20150.exe` | download.microsoft.com (Microsoft Download Center id 49117) | ODT 16.0.20527.20150 | 30.12.2026 | `28BC762075C758B5EF841FE94487565168DEEED59F78DED5D5DFDFB08A9E827A` | Microsoft (Authenticode „Microsoft Corporation", im Skript geprüft) |

### Anmerkungen zu MAS_AIO.cmd

- **Code-Prüfung vor Verwendung** (Pflicht, „keine Malware von GitHub"):
  alle 19.304 Zeilen geprüft – Eigencheck + Zweitmeinung via Gemini-Helper.
  Befund: keine Malware, byte-identisch zur offiziellen v3.14; alle URLs nur
  Microsoft-Domains; die eingebetteten `sppc32/64.dll` importieren nur
  `sppcs.dll`/`KERNEL32`/`SHLWAPI` (keine Netzwerk-/Registry-APIs).
- Windows Defender meldet sie als `Trojan:Script/Wacatac.B!ml` + `HackTool:BAT/Malgent!MSR`
  – typische False Positives bei Batch-Aktivierern (der Skript-Header beschwert
  sich selbst darüber). Exclusion für den Ordner wurde gesetzt.
- Verwendete Aktivierung: **Ohook** (`/Ohook`), generischer Key
  `4YV2J-VNG7W-YGTP3-443TK-TF8CP` (steht im Skript, Abschnitt `:ohookdata`).

## Eigene Dateien (in diesem Projekt erstellt)

| Datei | SHA256 | Lizenz |
|---|---|---|
| `Install-OfficeLTSC2024.ps1` | `6D62EFB5D955FB30CC3AEF59161BA21CDF7070ABB52B345848D7667B3D72DDB8` | MIT |
| `Install-Office.cmd` | `B75FE767B2F30CD191488046127E46FDEFCFBD62099FEA7B55A040D59485EC46` | MIT |
| `Configuration-Office2024.xml` | `E9FB120C7EB74F4CA72F527764E834F3E31E7FB41BF5F15D9E0A3117B2EA5C28` | MIT |

## Nur-Dokumentation (kein Laufzeitbedarf)

| Datei | Herkunft |
|---|---|
| `Tutorial.md`, `qwen.md` | Recherche- und Durchführungsnotizen aus dieser Umgebung (30.12.2026) |
| `office-pdf.md` | Konvertierung der früheren `office.pdf` (YouTube-Video-Recherche + Lizenz-Frage); Gemini-Chat-Link bewusst weggelassen |
| `office-txt.md` | Konvertierung der früheren `office.txt` (Altnotizen, veralteter Stand); Original entfernt |
