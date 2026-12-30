# Office LTSC Professional Plus 2024 – Dauerhaft kostenlos installieren

Open-Source-Projekt: installiert **Word, Excel und PowerPoint** in der neuesten
dauerhaften Office-Version (Office LTSC Professional Plus 2024) und aktiviert sie
**ohne Geld, ohne Testphase, ohne Ablaufdatum** – mit dem Open-Source-Aktivator
[Microsoft Activation Scripts (MAS)](https://github.com/massgravel/Microsoft-Activation-Scripts),
Methode **Ohook**.

**Local-first:** Alle benötigten Dateien liegen in diesem Ordner (ODT-Installer,
Aktivierungs-Skript, Konfiguration, Dokuseration). Es wird nichts von GitHub oder
einer anderen Website nachgeladen – auch wenn die Repositories irgendwann gelöscht
werden, funktioniert die Installation von diesem Ordner allein.

## Schnellstart

1. **Office installieren** (UAC-Dialog bestätigen, 5–20 Minuten):
   ```
   Install-Office.cmd        (Doppelklick)
   ```
   oder:
   ```powershell
   powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Install-OfficeLTSC2024.ps1
   ```
2. **Dauerhaft aktivieren** (Word/Excel/PowerPoint vorher schließen):
   ```
   MAS_AIO.cmd /Ohook        (Doppelklick bzw. in erhöhter Eingabeaufforderung)
   ```
   Erwartete Ausgabe am Ende: `Office is permanently activated.`
3. **Prüfen:** Word öffnen → **Datei → Konto** → „Produkt aktiviert".

Mehr Details, Fehlersuche und die komplette Geschichte: [qwen.md](qwen.md) und
[Tutorial.md](Tutorial.md). Für KI-Agenten: [AI.md](AI.md).

## Was ist drin?

| Datei | Zweck |
|---|---|
| `Install-Office.cmd` / `Install-OfficeLTSC2024.ps1` | Installation: Office Deployment Tool prüfen (lokal!), Konfiguration schreiben, Word/Excel/PowerPoint installieren, Status ausgeben |
| `Configuration-Office2024.xml` | ODT-Konfiguration: ProPlus2024Volume, 64 Bit, `de-de`, nur Word/Excel/PowerPoint (Referenz/manuelle Nutzung) |
| `MAS_AIO.cmd` | MAS v3.14 (GPL-3.0) – Aktivator. Mit `/Ohook` = dauerhafte Aktivierung ohne Ablauf |
| `officedeploymenttool_20527-20150.exe` | Microsofts Office Deployment Tool v16.0.20527.20150 (Authenticode-geprüft) |
| `AI.md` | Anleitung für KI-Agenten: einfach „installier Office" sagen |
| `SOURCES.md` | Herkunft + SHA256-Prüfsummen aller Fremdateien |
| `Tutorial.md` | Originale Recherche: Office-Versionen, ODT, Grace-Period, Fehlerbehebung |
| `qwen.md` | Protokoll + Tutorial dieser Durchführung (inkl. Code-Prüfung, Gemini-Zweitmeinung) |
| `office.pdf`, `office.txt` | Ursprüngliche Notizen/Recherche-Zusammenfassung |

## Warum dieser Weg?

- Ohne Aktivierung läuft LTSC 2024 nur **30 Tage**, dann Nur-Lesen-Modus.
- `OSPPREARM` hilft maximal 5× (~180 Tage) – kein Dauerweg.
- Microsoft 365 (Version 2612) ist ein Abo – „geht nach 1 Monat aus".
- Ein Key kostet (~149–249 €).
- **Ohook** (MAS) aktiviert dauerhaft: generischer Key wird installiert und ein
  Hook auf `sppc.dll`/`sppcs.dll` sorgt dafür, dass Office sich immer aktiviert meldet.
  Keine Erneuerung, kein KMS-Server, kein Ablaufdatum.

## Lizenz

- `MAS_AIO.cmd`: GPL-3.0, © massgravel (Microsoft-Activation-Scripts), v3.14
- Skripte und Dokus in diesem Projekt: MIT, siehe [LICENSE.md](LICENSE.md)
