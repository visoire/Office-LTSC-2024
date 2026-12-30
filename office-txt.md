# Office-Notizen (ursprünglich `office.txt`)

> Kurznotizen aus der Anfangsphase — Original nach Konvertierung entfernt.
> **Hinweis: veralteter Stand.** Die Notizen stammen aus einer Phase, in der
> noch Office LTSC 2021 installiert werden sollte („ONLY VERSION 2019/2021 NOT
> 2024!"). Mittlerer Weile ist **Office LTSC Professional Plus 2024** die
> aktuelle Perpetual-Version (siehe `Tutorial.md` und `qwen.md`).

## Links (aus den Notizen)

- **Office Customization Tool:** https://config.office.com/deploymentsettings
- **Office Deployment Tool:** https://www.microsoft.com/en-us/download/details.aspx?id=49117

## Vorgehen (aus den Notizen)

```text
Ordnername: office

CMD als Administrator:
  cd C:\office
  setup /configure configuration.xml
```

## Was daraus wurde

- Der Ordner heißt heute `Office LTSC Professional Plus 2024` (dieses Projekt).
- Die Installation läuft über `Install-Office.cmd` bzw.
  `Install-Complete.cmd` (gesamter Einrichter: Installation + Ohook +
  Datenschutz + Updates).
- Die Aktivierung übernimmt `MAS_AIO.cmd /Ohook` (dauerhaft, ohne Ablauf).
- Die alte `Configuration.xml` im übergeordneten Ordner gehört noch zu
  Office LTSC 2021 und ist damit veraltet (siehe `Tutorial.md`, Abschnitt 4).
