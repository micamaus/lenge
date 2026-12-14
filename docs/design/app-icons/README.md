# Lenge – sieben App-Icon-Richtungen

Sieben eigenständig konstruierte Vektorentwürfe zur Auswahl: unterschiedliche
Bildideen, Silhouetten und Anmutungen, nicht nur Farbvarianten desselben Icons.
Basis ist die [vereinbarte Farbwelt](../../README.md#gefühl-und-design--entschieden).
**Noch keine Auswahl oder Integration in die App.**

![Alle sieben Entwürfe, groß und als kleine Vorschau](overview.png)

| Nr. | Richtung | Idee und Stil | Dateien |
| --- | --- | --- | --- |
| 01 | **Electric L** | Geometrisches L mit Lime-Punkt auf Electric Blue. Reduziert, markenbezogen, prägnant. | [PNG](png/01-electric-l.png) · [SVG](svg/01-electric-l.svg) |
| 02 | **Streak** | Eigenständig gezeichnete Flamme, Orange–Pink auf Tiefschwarz. Warme Energie und Dranbleiben. | [PNG](png/02-streak.png) · [SVG](svg/02-streak.svg) |
| 03 | **Daily Grid** | Modulare Heatmap auf Lime; einzelne Lücken und ein blauer Heute-Haken. Direkter Bezug zum Tracker. | [PNG](png/03-daily-grid.png) · [SVG](svg/03-daily-grid.svg) |
| 04 | **Daybreak** | Orange Sonne und zwei blaue Horizontlinien auf Off-White. Ruhig, optimistisch und grafisch. | [PNG](png/04-daybreak.png) · [SVG](svg/04-daybreak.svg) |
| 05 | **Club** | Vier verbundene Kreisformen mit zentralem Freiraum auf Hot Pink. Community als kompaktes, weiches Emblem. | [PNG](png/05-club.png) · [SVG](svg/05-club.svg) |
| 06 | **Loop** | Zwei räumlich schattierte, ineinandergreifende Glieder auf Violett. Verbindung und Accountability, plastisch statt flach. | [PNG](png/06-loop.png) · [SVG](svg/06-loop.svg) |
| 07 | **Momentum** | Kantiger schwarzer Blitz auf Sunset Orange. Sportlich, direkt und besonders kontrastreich. | [PNG](png/07-momentum.png) · [SVG](svg/07-momentum.svg) |

## Dateien und Prüfung

- Je Entwurf: **1024 × 1024 PNG**, vollständig deckend/RGB, und ein skalierbares
  SVG mit Titel und Beschreibung. Keine externen Bilder, Schriften oder Abhängigkeiten
  in den einzelnen Icon-SVGs; alle Zeichen sind aus Vektorformen konstruiert.
- Hintergründe reichen bis an den quadratischen Rand. **Keine eingebrannten
  abgerundeten Ecken**: Die Rundung in der Übersicht ist nur eine Vorschau auf die
  Systemmaske. Daybreak hat ebenfalls einen deckenden Off-White-Hintergrund.
- Die flachen Entwürfe verwenden die vereinbarten Hex-Farben; Streak und Loop
  ergänzen Verläufe, Loop außerdem abgeleitete Licht- und Schattenfarben.
- [Übersicht als PNG](overview.png) und [editierbare SVG-Übersicht](overview.svg),
  jeweils mit einer zusätzlichen **60-Pixel-Vorschau** pro Entwurf. Die
  Vorschau ist kein iOS-Screenshot und keine Prüfung der nativen Systemmaske.
- Geprüft: sieben vollständige SVG/PNG-Paare, SVG-Syntax und interne Referenzen,
  PNG-Abmessungen und Deckkraft; visueller Vergleich groß und bei 60 Pixeln.
  Kein App-Build nötig, da nur Design-Dateien hinzugefügt wurden.

PNG-Export mit librsvg, vom Repository-Stamm aus:

```sh
for source in docs/design/app-icons/svg/*.svg; do
  name=$(basename "$source" .svg)
  rsvg-convert "$source" -o "docs/design/app-icons/png/$name.png"
done
rsvg-convert docs/design/app-icons/overview.svg -o docs/design/app-icons/overview.png
```

Die Übersicht nutzt Lato mit Sans-Serif-Fallback für ihre Beschriftung; die
Icon-Dateien selbst enthalten keine gerenderten Texte. Vor Veröffentlichung des
gewählten Zeichens stehen Feinschliff, native Homescreen-Prüfung und eine
Ähnlichkeits-/Markenrecherche noch aus.
