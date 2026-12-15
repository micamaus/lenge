# Lenge – App-Icon-Entwürfe

**Vier Favoriten gespeichert:** Origin · Long Shoulder (R37 · 09), Pferdekopf
(Runde 34), Dreiergruppe (Runde 25) und schwarzes Einzelpferd (Runde 28),
je PNG/SVG im [Design-Favoritenordner](../favorites/README.md).

Basis ist die [vereinbarte Farbwelt](../../README.md#gefühl-und-design--entschieden).
**Ausgewählt und als App-Icon übernommen: 09 · Long Shoulder aus Runde 37.**
Lime-Kontur auf Schwarz, verlängerte rechte Schulter; Motiv unverändert.
Im iOS-Assetkatalog als deckendes RGB-PNG mit 1024 × 1024 Pixeln hinterlegt,
in Debug und Release als `AppIcon` konfiguriert. Native Build-/Homescreen-Prüfung
auf Mac/iPhone noch ausstehend. Frühere Runden bleiben unverändert erhalten.

## Runde 37 – Origin, zehn kleine Detailänderungen

Basis: **01 Origin aus Runde 36**, vom Nutzer als Favorit gewählt.
Jede Variante verändert gezielt ein Detail; keine neue Stil- oder Farbrichtung.
Konstant: 256er Zeichenfläche, Platzierung, `#B6F23A` auf `#0E0E10`, keine Effekte.
Die weiße Lichtspur in 06 nutzt das vorhandene Off-White `#FAFAF7`.

![Zehn Detailvarianten von Origin mit Referenz und kleinen Vorschauen](round-37/overview.png)

**[Übersicht PNG](round-37/overview.png) · [Übersicht SVG](round-37/overview.svg) ·
[Einzel-PNGs 1024 × 1024](round-37/png/) · [Editierbare SVGs](round-37/svg/)**

| Nr. | Detailvariante | Änderung gegenüber Origin |
| --- | --- | --- |
| 01 | Soft Elbow | Rechte äußere Schulter durch eine weichere Kurve ersetzt. |
| 02 | Bold | Konturstärke 15 statt 13 Zeichenflächeneinheiten, ca. +15 %. |
| 03 | Precision | Abgeschrägte statt runde Kontur-Ecken. |
| 04 | Upper Break | Kleine Öffnung in der oberen rechten Flanke, runde Enden. |
| 05 | Lower Break | Kleine Öffnung in der unteren linken Flanke, runde Enden. |
| 06 | Light Trace | Eine feine weiße Lichtspur als Bezug zum alten Logo. |
| 07 | Inner Echo | Ein kurzer Lime-Strich im unteren Innenraum. |
| 08 | Shoulder Cut | Ein schräger schwarzer Schnitt durch die rechte Schulter. |
| 09 | Long Shoulder | Rechte Schulter um 6 Einheiten verlängert. |
| 10 | Short Tail | Untere Spitze um 10 Einheiten nach oben und 2 nach rechts versetzt. |

**Empfehlung:** 02 stärkt die kleine Darstellung ohne zusätzliche Details;
04 bringt einen eigenständigen, subtilen Bruch; 06 bewahrt die Lichtspur des alten
Logos. Feine Akzente in 06–08 sind bei 32 px bewusst zurückhaltend – die Grundform
muss dort allein funktionieren. Keine durch Nutzertests belegte Wiedererkennbarkeit.

**Prüfung:** Übersicht mit 60-/32-Pixel-Vorschauen und
[einfarbiger Formvergleich](round-37/silhouettes.png); zehn unterschiedliche,
deckende 1024er PNGs. Im einfarbigen Vergleich werden alle Akzentfarben Schwarz,
die weiße Lichtspur bleibt dort daher nicht separat erkennbar. Einzeldateien
quadratisch ohne eingebackene Eckenmaske; Rundungen nur im Board simuliert.
Generator: `python3 round-37/generate.py` aus diesem Ordner (`cairosvg`, `Pillow`).
Keine App-Assets oder Anwendungscode geändert; Runde 36 bleibt unverändert.

## Runde 36 – Heritage-Blitz, Apple-inspirierte Reduktion

Referenz: `legacy-lenge-expo/assets/images/logo.svg` und `icon.png` (nur gelesen).
Übernommen werden die **schlanke asymmetrische Form, die steile obere Spitze,
die kurze rechte Schulter und die lange untere Flanke**. Neu gezeichnet, nicht
pixelidentisch übernommen. Drei weiße Binnenstriche des Originals auf höchstens
eine Lichtspur reduziert; der Schriftzug entfällt für ein bildhaftes App-Icon.
Aktuelle Lenge-Palette statt des historischen Gelbgrüns.

![Zehn vom alten Lenge-Blitz inspirierte App-Icons](round-36/overview.png)

**[Übersicht PNG](round-36/overview.png) · [Übersicht SVG](round-36/overview.svg) ·
[Einzel-PNGs 1024 × 1024](round-36/png/) · [Editierbare SVGs](round-36/svg/)**

| Nr. | Design | Schwerpunkt |
| --- | --- | --- |
| 01 | Origin | Reine Lime-Kontur auf Schwarz, eng am alten Zeichen. |
| 02 | Essential | Schlanker weißer Vollflächen-Blitz auf Blau. |
| 03 | Contour | Kräftige schwarze Kontur auf Off-White. |
| 04 | Highlight | Lime-Kontur mit einer weißen Lichtspur. |
| 05 | Seal | Negativer Blitz in schwarzer Scheibe auf Lime. |
| 06 | Soft Frame | Violetter Blitz in einer weißen Kapsel. |
| 07 | Open | Bewusst geöffnete schwarze Kontur auf Orange. |
| 08 | Fold | Gefüllter Kopf und offene untere Flanke auf Pink. |
| 09 | Inset | Blauer Negativ-Blitz in weich gerundetem weißen Feld. |
| 10 | Signature | Besonders kräftige Lime-Kontur mit weißer Lichtspur. |

**Empfehlung:** 01 für maximale Nähe zur alten Marke, 02 für die klarste
Reduktion, 10 für eine kräftige Weiterentwicklung mit dem alten Lichtspur-Motiv.
Wiedererkennbarkeit ist eine gestalterische Einschätzung, kein Nutzertest.

**Geprüft:** Vergleich bei 60 und 32 px im Originalboard sowie
[einfarbiger Formvergleich](round-36/silhouettes.png); zehn vollständig deckende
1024er PNGs. Rundungen nur im Vergleichsboard simuliert, Einzeldateien quadratisch
ohne eingebackene Maske. Keine Anwendungscode-/App-Asset-Änderungen.
Generator: `python3 round-36/generate.py` aus diesem Ordner, benötigt
`cairosvg` und `Pillow`. Vorherige Runden bleiben unverändert.

## Runde 35 – Blitz im Fokus

Bold, flächig, minimalistisch: je ein dominantes Zeichen, keine Schrift,
Verläufe oder Schatten. App-Icon-Prinzipien statt Kopien bestehender Marken.

![Zehn Blitz-Icons in der Lenge-Palette](round-35/overview.png)

**[Übersicht PNG](round-35/overview.png) · [Übersicht SVG](round-35/overview.svg) ·
[Einzel-PNGs 1024 × 1024](round-35/png/) · [Editierbare SVGs](round-35/svg/)**

| Nr. | Entwurf | Idee |
| --- | --- | --- |
| 01 | Strike | Breiter weißer Blitz auf Electric Blue; maximal direkt. |
| 02 | Soft Power | Schwarzer Blitz mit weichen Ecken auf Hot Pink. |
| 03 | Blackout | Negativ-Blitz in schwarzer Scheibe auf Lime. |
| 04 | L / Volt | L und Blitz als gemeinsame kantige Silhouette auf Violett. |
| 05 | Split | Zweifarbiger Impuls in Electric Blue und Lime auf Schwarz. |
| 06 | Orbit | Weißer Blitz mit kräftigem Lime-Ring auf Blau. |
| 07 | Flash | Breiter, vorwärts gerichteter schwarzer Blitz auf Orange. |
| 08 | Fault | Negativ-Blitz als Bruch durch einen weißen Block auf Violett. |
| 09 | Pulse | Schwarzer Blitz mit zwei kurzen Impulslinien auf Pink. |
| 10 | Monolith | Kompakte Lime-Silhouette mit flachen Enden auf Schwarz. |

**Empfehlung:** 04 für den Lenge-Bezug, 10 für eine besonders reduzierte Form,
01 als klarste klassische Richtung. Wiedererkennbarkeit ist eine Designhypothese,
noch kein Nutzertest; ein Blitz allein ist ein verbreitetes Motiv.

Sichtprüfung mit identischen Motiven bei 60 und 32 px (Übersicht in Originalgröße)
und [einfarbiger Silhouettenprüfung](round-35/silhouettes.png).
PNG-Exporte sind vollständig deckend, quadratisch und ohne eingebackene Rundungen;
die Rundungen im Board simulieren eine App-Icon-Maske. Alle Farben aus der
vereinbarten Palette. Keine Änderung an App-Assets oder Anwendungscode.
Reproduzierbar mit `python3 round-35/generate.py` aus diesem Ordner
(Python-Pakete `cairosvg` und `Pillow` erforderlich).

## Runde 34 – zuerst Auge +15 %, danach ganzer Kopf +20 %

**Auftrag:** Auge 15 % größer machen und danach den gesamten Kopf um 20 % skalieren.

- **Zuerst die gesamte Augengruppe um 15 % vergrößert** (`1.15`), einschließlich
  Sternpupille, grüner Kontur und Wimpern. Pivot bleibt die bisherige lokale
  Augenmitte `(546.7, 133.046875)`; Augenposition relativ zum Kopf und **40° Neigung** erhalten.
- **Danach komplettes Kopfmotiv um 20 % vergrößert** (`1.20`, auf 120 % der
  bisherigen Größe) – inklusive des bereits vergrößerten Auges. Pivot ist die
  Icon-Mitte `(512, 512)`, der Kopf bleibt zentriert.
- **Im fertigen Icon Auge insgesamt +38 %** gegenüber Runde 33 (`1.15 × 1.20 = 1.38`),
  relativ zum Kopf +15 %. Lokaler Augenfaktor kumuliert `1.05 × 1.15 = 1.2075`.
  Keine zweite Anwendung der bestehenden Vergrößerung oder zusätzliche Drehung.
- **Nur zwei grafische Transformationsattribute geändert.** Alle Pfade, Formen
  und Farben sowie fehlende Mähne erhalten. Ohren, Schnauze und Auge vollständig
  im Bild; Hals weiterhin bewusst unten links angeschnitten. Frühere Exporte unverändert.

![Erst Augengruppe 15 Prozent größer und danach den gesamten Kopf um 20 Prozent vergrößert](round-34/overview.png)

**[PNG 1024 × 1024](round-34/png/96-wild-blue-pop-ink-head-eye15-head20.png) ·
[Editierbares SVG](round-34/svg/96-wild-blue-pop-ink-head-eye15-head20.svg)**

[Vorher/Nachher als PNG](round-34/overview.png) · [SVG](round-34/overview.svg), mit
60-/120-Pixel-Vorschauen. Augendetails je Auge zentriert im gleichen Icon-Pixelmaßstab,
inklusive beider Vergrößerungen. [Vorherige Fassung](round-33/png/95-wild-blue-pop-ink-head-eye-up-tilt40.png)
unverändert archiviert. Keine finale Icon-Freigabe oder App-Integration.

<details>
<summary>Runde 33 – Auge höher und 40° geneigt, Basis der beiden Vergrößerungen</summary>

## Runde 33 – Auge 20 % höher und etwas weiter nach rechts geneigt

**Auftrag:** Auge um 20 % nach oben schieben und etwas weiter nach rechts kippen.

- **20 % der bisherigen Augengruppen-Höhe** im 1024er Export: einschließlich Kontur
  und Wimpern **180 Pixel** hoch, davon **36 Pixel nach oben** (`−11.953125` lokale
  Einheiten). Neue Augenmitte `(546.7, 133.046875)`; keine horizontale Verschiebung.
- **Etwas weiter kippen als zusätzliche 10° im Uhrzeigersinn umgesetzt**:
  insgesamt **40° statt 30°** gegenüber der Waagerechten. Augenfläche, Kontur,
  Sternpupille und Wimpern starr gemeinsam bewegt und geneigt.
- **Größe beibehalten**: Faktor `1.05` weiterhin genau einmal, keine weitere
  Vergrößerung. Alle Pfade, Farben und Proportionen, Kopfprofil, Ausschnitt und
  fehlende Mähne unverändert. Nur ein grafisches Transformationsattribut geändert;
  frühere Exporte nicht verändert.

![Augengruppe 20 Prozent ihrer bisherigen Höhe nach oben versetzt und zusätzliche zehn Grad nach rechts geneigt](round-33/overview.png)

**[PNG 1024 × 1024](round-33/png/95-wild-blue-pop-ink-head-eye-up-tilt40.png) ·
[Editierbares SVG](round-33/svg/95-wild-blue-pop-ink-head-eye-up-tilt40.svg)**

[Vorher/Nachher als PNG](round-33/overview.png) · [SVG](round-33/overview.svg), mit
60-/120-Pixel-Vorschauen. Augendetails je Auge zentriert im gleichen Maßstab.
[Vorherige Fassung](round-32/png/94-wild-blue-pop-ink-head-eye-left-tilt30.png)
unverändert archiviert. Keine finale Icon-Freigabe oder App-Integration.

</details>

<details>
<summary>Runde 32 – Auge weiter links und 30° geneigt, Basis des Anhebens und Weiterkippens</summary>

## Runde 32 – Auge 50 % weiter links und 30° nach rechts geneigt

**Auftrag:** Auge 50 % weiter nach links setzen und um 30 Grad nach rechts neigen.

- **50 % als halbe bisherige Mandelbreite ausgelegt**: `72 × 1.05 = 75.6` lokale
  Einheiten aus Runde 31, davon die Hälfte nach links (`−37.8`, rund **114 Pixel**
  im 1024er Icon). Neue Augenmitte `(546.7, 145)`; keine vertikale Verschiebung.
- **Gesamte Augengruppe 30° im Uhrzeigersinn geneigt**: Augenfläche, Kontur,
  Sternpupille und Wimpern werden starr gemeinsam gedreht, nicht einzeln verändert.
- **Letzte Größe beibehalten**: vorhandener Faktor `1.05` bleibt genau einmal
  erhalten; keine weitere Vergrößerung. Originale Pfade, Farben und Proportionen,
  Kopfprofil, Ausschnitt und fehlende Mähne unverändert. Nur ein grafisches
  Transformationsattribut geändert; frühere Exporte nicht verändert.

![Auge eine halbe bisherige Breite weiter links und 30 Grad im Uhrzeigersinn geneigt](round-32/overview.png)

**[PNG 1024 × 1024](round-32/png/94-wild-blue-pop-ink-head-eye-left-tilt30.png) ·
[Editierbares SVG](round-32/svg/94-wild-blue-pop-ink-head-eye-left-tilt30.svg)**

[Vorher/Nachher als PNG](round-32/overview.png) · [SVG](round-32/overview.svg), mit
60-/120-Pixel-Vorschauen. Augendetails je Auge zentriert im gleichen Maßstab.
[Vorherige Fassung](round-31/png/93-wild-blue-pop-ink-head-horizontal-eye.png)
unverändert archiviert. Keine finale Icon-Freigabe oder App-Integration.

</details>

<details>
<summary>Runde 31 – waagerechtes Auge unter den Ohren mit +5 %, Basis der neuen Position und Neigung</summary>

## Runde 31 – Auge unter den Ohren, waagerecht, dann 5 % größer

**Auftrag:** Auge eher unter den Ohren zentrieren, horizontal ausrichten und
anschließend um 5 % vergrößern.

- **Optisch mittig unter dem Ohrenpaar**: neue Augenmitte `(584.5, 145)` in lokalen
  Kopfkoordinaten. Die Kopfzentrierung im Icon bleibt unverändert.
- **Lange Mandelachse waagerecht, Wimpern oben**: den ursprünglichen vertikalen
  Augenpfad mit `−90°` ausgerichtet; keine neue Augenform gezeichnet.
- **Erst ausrichten, danach genau 5 % größer**: gesamte Augengruppe mit Faktor
  `1.05` um die neue Augenmitte skaliert, einschließlich Sternpupille, grüner Kontur
  und Wimpern. Nur einmal angewandt; keine Vergrößerung des Kopfes.
- **Schwarzer Stern bleibt aufrecht und unverzerrt.** Originale Pfade und Palette,
  Kopfprofil, Ausschnitt und fehlende Mähne erhalten; frühere Exporte nicht verändert.

![Auge mittig unter dem Ohrenpaar, waagerecht mit Wimpern oben und anschließend 5 Prozent vergrößert](round-31/overview.png)

**[PNG 1024 × 1024](round-31/png/93-wild-blue-pop-ink-head-horizontal-eye.png) ·
[Editierbares SVG](round-31/svg/93-wild-blue-pop-ink-head-horizontal-eye.svg)**

[Vorher/Nachher als PNG](round-31/overview.png) · [SVG](round-31/overview.svg), mit
60-/120-Pixel-Vorschauen. Augendetails jeweils auf das Auge zentriert, im gleichen
Maßstab. [Vorherige Fassung](round-30/png/92-wild-blue-pop-ink-head-eye-aligned.png)
unverändert archiviert. Keine finale Icon-Freigabe oder App-Integration.

</details>

<details>
<summary>Runde 30 – Auge weiter links und aufrechter, Basis der waagerechten Ausrichtung</summary>

## Runde 30 – Auge etwas nach links und gerader ausgerichtet

**Auftrag:** das Auge in der Kopf-Nahaufnahme etwas weiter nach links und gerader setzen.

- **Augenmittelpunkt ca. 30 Pixel nach links** im 1024er Icon (`−10` lokale Einheiten).
  Helle Fläche, grüne Kontur und Wimpern gemeinsam von **−16° auf −6°** aufgerichtet.
- **Sternpupille folgt der Augenposition und bleibt aufrecht**: ursprünglicher
  Vierpunkt-Pfad, Größe und schwarze Füllung unverändert; keine Verzerrung.
- **Nur drei grafische Transformationsattribute geändert.** Kopfprofil, Zentrierung,
  Nahaufnahme, alle Pfade, Strichstärken und Farben bleiben identisch zu Runde 29.
  Weiterhin ohne Mähne; frühere Varianten nicht verändert.

![Auge etwas nach links verschoben und aufrechter ausgerichtet, Kopf und Ausschnitt unverändert](round-30/overview.png)

**[PNG 1024 × 1024](round-30/png/92-wild-blue-pop-ink-head-eye-aligned.png) ·
[Editierbares SVG](round-30/svg/92-wild-blue-pop-ink-head-eye-aligned.svg)**

[Vorher/Nachher als PNG](round-30/overview.png) · [SVG](round-30/overview.svg), mit
Augenausschnitten im gleichen Detailmaßstab und 60-/120-Pixel-Vorschauen.
[Vorherige Kopf-Nahaufnahme](round-29/png/91-wild-blue-pop-ink-head-star-eye.png)
unverändert archiviert. Keine finale Icon-Freigabe oder App-Integration.

</details>

<details>
<summary>Runde 29 – Kopf-Nahaufnahme mit Sternpupille ohne Mähne, Basis der Augenausrichtung</summary>

## Runde 29 – Kopf-Nahaufnahme mit Sternpupille, ohne Mähne

**Auftrag:** Kopf des schwarzen Pferdes in den Mittelpunkt des Icons setzen,
Augenmitte wie den Stern formen und bei der Nahaufnahme die Mähne weglassen.

- **Originales Kopfprofil aus Runde 28 vergrößert und zentriert**: Kopfmittelpunkt
  auf `(512, 512)`. Ohren, Schnauze und Auge vollständig im Bild; der Hals läuft
  bewusst unten links aus dem Format. Keine neue Kopfsilhouette gezeichnet.
- **Schwarze Sternpupille statt Oval**: exakt derselbe geschwungene Vierpunkt-Pfad
  wie beim Bauchstern, gleichmäßig mit `0.32` verkleinert. Bisheriger Pupillenmittelpunkt
  erhalten, Stern wie der Bauchstern aufrecht, keine Verzerrung oder ovale Zusatzkontur.
- **Mähne vollständig entfernt**; auch Beine, Schwanz und Bauchstern nicht übernommen.
  Helle Augenfläche, Lime-Kontur und Wimpern bleiben unverändert. Gleiche Palette
  aus Electric Blue, Ink, Off-White und Lime; keine zusätzlichen Hintergrundelemente.

![Schwarzer Pferdekopf mittig ohne Mähne und mit Sternpupille](round-29/overview.png)

**[PNG 1024 × 1024](round-29/png/91-wild-blue-pop-ink-head-star-eye.png) ·
[Editierbares SVG](round-29/svg/91-wild-blue-pop-ink-head-star-eye.svg)**

[Vergleich als PNG](round-29/overview.png) · [SVG](round-29/overview.svg), mit
Augenausschnitten im gleichen Detailmaßstab und 60-/120-Pixel-Vorschauen.
[Vorheriges ganzes Pferd](round-28/png/90-wild-blue-pop-solo-ink-black-pupil.png) und
alle früheren Exporte unverändert archiviert. Keine finale Freigabe oder App-Integration.

</details>

<details>
<summary>Runde 28 – schwarzes Einzelpferd mit schwarzer Augenmitte, Basis der Nahaufnahme</summary>

## Runde 28 – schwarze Augenmitte beim schwarzen Einzelpferd

**Auftrag:** die bisher grüne Augenmitte des schwarzen Pferdes vollständig schwarz füllen.

- **Nur die Pupillenfüllung geändert:** Lime `#B6F23A` → Ink `#0E0E10`, passend
  zum Pferdekörper und zur vorhandenen feinen Kontur (`1.25` lokale Einheiten).
- **Helle Augenfläche, grüne Augenkontur und Wimpern bleiben unverändert.** Ebenso
  alle übrigen Pfade, Farben, Sterne, Beine, Solo-Größe, Zentrierung und blauer Grund.
- [Weißes](round-27/png/87-wild-blue-pop-solo-white.png) und
  [pinkes Einzelpferd](round-27/png/89-wild-blue-pop-solo-pink.png) sowie die
  Dreiergruppe bleiben unberührt. Genau ein grafisches Attribut geändert.

![Vorher und nachher: Augenmitte am schwarzen Einzelpferd vollständig schwarz gefüllt](round-28/overview.png)

**[PNG 1024 × 1024](round-28/png/90-wild-blue-pop-solo-ink-black-pupil.png) ·
[Editierbares SVG](round-28/svg/90-wild-blue-pop-solo-ink-black-pupil.svg)**

[Vergleich als PNG](round-28/overview.png) · [SVG](round-28/overview.svg), mit identisch
vergrößerten Augenausschnitten und 60-/120-Pixel-Vorschauen.
[Vorherige Fassung](round-27/png/88-wild-blue-pop-solo-ink.png) und alle früheren
Exporte unverändert archiviert. Keine finale Icon-Freigabe oder App-Integration.

</details>

<details>
<summary>Runde 27 – drei Einzelpferde, schwarzes Pferd in Runde 28 am Auge verfeinert</summary>

## Runde 27 – jedes Pferd allein auf einem Icon

**Auftrag:** drei Icons, jeweils mit einem der bestehenden Pferde allein.

- **Originale Pferde aus Runde 25 isoliert** und in derselben Solo-Größe auf
  `(512, 512)` zentriert; Zielbreite **864 Pixel** im 1024er Icon.
- **Nur äußere Platzierung und Skalierung angepasst.** Alle Pferde-Pfade,
  Proportionen, Farben, vier Beine, vergrößerten Sterne und Augenattribute erhalten.
  Die feine Ink-Kontur der grünen Pupille bleibt ausschließlich bei **B** erhalten.
- **Electric Blue `#2F5BFF` ohne Zusätze**: Aus Runde 26 wurde noch kein Hintergrund
  gewählt. Keine neue Farbpalette und keine Ersetzung der bisherigen Dreiergruppe.

![Drei Einzel-Icons: weißes, schwarzes und pinkes Pferd jeweils allein auf Blau](round-27/overview.png)

[Übersicht als PNG](round-27/overview.png) · [Editierbares SVG](round-27/overview.svg),
mit gleich großen Hauptansichten und 60-/120-Pixel-Vorschauen.

| Variante | Pferd / Details | 1024-PNG | SVG |
| --- | --- | --- | --- |
| **A** | Weiß / Pink | [PNG](round-27/png/87-wild-blue-pop-solo-white.png) | [SVG](round-27/svg/87-wild-blue-pop-solo-white.svg) |
| **B** | Schwarz / Lime | [PNG](round-27/png/88-wild-blue-pop-solo-ink.png) | [SVG](round-27/svg/88-wild-blue-pop-solo-ink.svg) |
| **C** | Pink / Blau | [PNG](round-27/png/89-wild-blue-pop-solo-pink.png) | [SVG](round-27/svg/89-wild-blue-pop-solo-pink.svg) |

[Unveränderte Dreiergruppe als Basis](round-25/png/76-wild-blue-pop-herd-plus3.png).
Alle früheren Exporte bleiben erhalten. Keine finale Icon-Freigabe oder App-Integration.

</details>

<details>
<summary>Runde 26 – zehn weiterhin ungewählte Hintergrundvorschläge</summary>

## Runde 26 – zehn minimalistische Hintergrundvorschläge

**Auftrag:** Blau beibehalten, sehr reduzierte grüne Elemente auf einer Ebene
hinter den Pferden ergänzen. Das Icon etwas hervorheben, ohne das Motiv zu überladen.

- **Electric Blue `#2F5BFF` bleibt**, neue Akzente ausschließlich **Lime `#B6F23A`**.
  Eigene Ebene zwischen blauer Grundfläche und Pferdegruppe, keine Verläufe oder
  großen Farbflächen. Pro Vorschlag nur **1–3 kleine Elemente**.
- **Alle Pferde exakt wie in Runde 25**: letzter +3%-Schritt, Proportionen,
  Positionen, Beinstellungen, Farben, vergrößerte Sterne und feine Augenkontur erhalten.
- Mindestens **16 Pixel Abstand** zwischen Akzenten und Pferden; kein Überdecken
  oder Beschnitt. Akzente belegen jeweils **weniger als 0,2 % der Iconfläche**.

![Zehn Hintergrundvorschläge A bis J mit kleinen Lime-Akzenten auf Blau](round-26/overview.png)

[Übersicht als PNG](round-26/overview.png) · [Editierbares SVG](round-26/overview.svg),
mit gleich großen Hauptansichten und 60-/120-Pixel-Vorschauen.

| Variante | Idee | 1024-PNG | SVG |
| --- | --- | --- | --- |
| **A · Punktduett** | Zwei ruhige Punkte. Diagonal als Gegengewicht. | [PNG](round-26/png/77-wild-blue-pop-lime-dots.png) | [SVG](round-26/svg/77-wild-blue-pop-lime-dots.svg) |
| **B · Leises Funkeln** | Zwei kleine Sternformen. Echo der Bauchsterne. | [PNG](round-26/png/78-wild-blue-pop-lime-sparkles.png) | [SVG](round-26/svg/78-wild-blue-pop-lime-sparkles.svg) |
| **C · Windstriche** | Zwei kurze Windlinien. Bewegung, ohne Kulisse. | [PNG](round-26/png/79-wild-blue-pop-lime-wind.png) | [SVG](round-26/svg/79-wild-blue-pop-lime-wind.svg) |
| **D · Offener Bogen** | Ein offener, leichter Bogen. Spannung im freien Blau. | [PNG](round-26/png/80-wild-blue-pop-lime-arc.png) | [SVG](round-26/svg/80-wild-blue-pop-lime-arc.svg) |
| **E · Mini-Konfetti** | Zwei Mini-Striche, ein Punkt. Sehr wenig, etwas spielerischer. | [PNG](round-26/png/81-wild-blue-pop-lime-confetti.png) | [SVG](round-26/svg/81-wild-blue-pop-lime-confetti.svg) |
| **F · Kleiner Orbit** | Ein dünner Ring mit Punkt. Kleiner Akzent im Freiraum. | [PNG](round-26/png/82-wild-blue-pop-lime-orbit.png) | [SVG](round-26/svg/82-wild-blue-pop-lime-orbit.svg) |
| **G · Blattpaar** | Zwei abstrahierte Blätter. Organisch zur Folk-Art-Form. | [PNG](round-26/png/83-wild-blue-pop-lime-leaves.png) | [SVG](round-26/svg/83-wild-blue-pop-lime-leaves.svg) |
| **H · Drei Takte** | Drei schlanke Schrägstriche. Echo des Mähnenrhythmus. | [PNG](round-26/png/84-wild-blue-pop-lime-rhythm.png) | [SVG](round-26/svg/84-wild-blue-pop-lime-rhythm.svg) |
| **I · Pluspunkt** | Ein kleines Plus, ein Punkt. Ein reduzierter Energieimpuls. | [PNG](round-26/png/85-wild-blue-pop-lime-plus.png) | [SVG](round-26/svg/85-wild-blue-pop-lime-plus.svg) |
| **J · Bodenbogen** | Ein flacher Bogen darunter. Gibt den Hufen leise Halt. | [PNG](round-26/png/86-wild-blue-pop-lime-ground.png) | [SVG](round-26/svg/86-wild-blue-pop-lime-ground.svg) |

**Empfehlung, noch keine Auswahl:** **B · Leises Funkeln** greift die bestehenden
Sterne auf. **A · Punktduett** ist die noch ruhigere Alternative.

[Unveränderte Basis ohne Zusätze](round-25/png/76-wild-blue-pop-herd-plus3.png).
Alle früheren Exporte bleiben erhalten. Keine finale Icon-Freigabe oder App-Integration.

</details>

<details>
<summary>Runde 25 – unveränderte Pferdegruppe als Basis der Hintergrundvorschläge</summary>

## Runde 25 – gesamte Gruppe nochmals 3 % größer

**Auftrag:** die gesamte Gruppe nochmal 3 % vergrößern.

- **Weitere 3 % gegenüber Runde 24**, gleichmäßig um denselben optischen
  Mittelpunkt `(512, 513)`. Bisheriger Gruppenskalierungsfaktor `1.08 × 1.03 = 1.1124`.
- **Nur der übergeordnete Gruppentransform geändert.** Alle Pferde-Teilbäume,
  relativen Proportionen/Positionen, Farben, Beinstellungen, vergrößerten Sterne
  und die feine Augenkontur bleiben erhalten. Hintergrund und 1024er Format gleich.
- Motivgrenzen jetzt **894 × 805 Pixel bei `(65, 110)`**, statt 868 × 782 bei
  `(78, 122)`. Links/rechts jeweils **65 Pixel** Luft; kein Beschnitt am
  quadratischen Rand oder an der angenäherten runden Präsentationsmaske.

![Vorher und nachher: gesamte Gruppe weitere 3 Prozent größer bei gleichem Mittelpunkt](round-25/overview.png)

**[PNG 1024 × 1024](round-25/png/76-wild-blue-pop-herd-plus3.png) ·
[Editierbares SVG](round-25/svg/76-wild-blue-pop-herd-plus3.svg)**

[Vergleich als PNG](round-25/overview.png) · [SVG](round-25/overview.svg), mit gleich
großen Icon-Ansichten und 60-/120-Pixel-Vorschauen.
[Vorherige Fassung](round-24/png/75-wild-blue-pop-larger-herd.png) und alle früheren
Exporte unverändert archiviert. Keine finale Icon-Freigabe oder App-Integration.

</details>

<details>
<summary>Runde 24 – gesamte Gruppe +8 %, Basis für die weiteren 3 % in Runde 25</summary>

## Runde 24 – die ganze Illustration etwas größer

**Auftrag:** die gesamte Illustration noch etwas vergrößern.

- **Pferdegruppe weitere 8 % größer als in Runde 23**, gleichmäßig um den festen
  optischen Mittelpunkt `(512, 513)`. Hintergrund und 1024er Format bleiben gleich.
- **Nur der übergeordnete Gruppentransform geändert.** Alle Pferde-Teilbäume,
  relativen Proportionen/Positionen, Farben, Beinstellungen, die vergrößerten
  Sterne und die feine Augenkontur bleiben erhalten.
- Motivgrenzen jetzt **868 × 782 Pixel bei `(78, 122)`**, statt 804 × 724 bei
  `(110, 151)`. Links/rechts bleiben jeweils **78 Pixel** Luft; kein Beschnitt
  am quadratischen Rand oder an der angenäherten runden Präsentationsmaske.

![Vorher und nachher: gesamte Pferdegruppe 8 Prozent größer bei gleichem Mittelpunkt](round-24/overview.png)

**[PNG 1024 × 1024](round-24/png/75-wild-blue-pop-larger-herd.png) ·
[Editierbares SVG](round-24/svg/75-wild-blue-pop-larger-herd.svg)**

[Vergleich als PNG](round-24/overview.png) · [SVG](round-24/overview.svg), mit gleich
großen Icon-Ansichten und 60-/120-Pixel-Vorschauen.
[Vorherige Fassung](round-23/png/74-wild-blue-pop-matched-larger-stars.png) und alle
früheren Exporte unverändert archiviert. Keine finale Icon-Freigabe oder App-Integration.

</details>

<details>
<summary>Runde 23 – drei vergrößerte Sterne, in Runde 24 beibehalten</summary>

## Runde 23 – auch die anderen Sterne 15 % größer

**Auftrag:** die Sterne der anderen Pferde ebenfalls um 15 % vergrößern.

- **Pinkfarbener Stern am weißen Pferd und blauer Stern am pinken Pferd** erhalten
  dieselbe gleichmäßige 115%-Skalierung um `(356, 240)` wie der grüne Stern.
- **Der mittlere grüne Stern bleibt unverändert zu Runde 22**, wird also nicht
  erneut vergrößert. Alle drei stehen jetzt bei **115 % ihrer ursprünglichen Größe**.
- Mittelpunkte, Grundformen, Farben, feine Augenkontur, Körper, Positionen und
  Beinstellung unverändert. Genau zwei lokale Skalierungsattribute ergänzt.

![Vorher und nachher: alle drei Sterne gleichmäßig 15 Prozent größer](round-23/overview.png)

**[PNG 1024 × 1024](round-23/png/74-wild-blue-pop-matched-larger-stars.png) ·
[Editierbares SVG](round-23/svg/74-wild-blue-pop-matched-larger-stars.svg)**

[Vergleich als PNG](round-23/overview.png) · [SVG](round-23/overview.svg), mit identisch
vergrößerten Ausschnitten beider betroffenen Sterne und 60-/120-Pixel-Vorschauen.
[Vorherige Fassung](round-22/png/73-wild-blue-pop-larger-middle-star.png) und alle früheren
Exporte unverändert archiviert. Keine finale Icon-Freigabe oder App-Integration.

</details>

<details>
<summary>Runde 22 – grüner Stern vergrößert, in Runde 23 unverändert beibehalten</summary>

## Runde 22 – grüner Stern am schwarzen Pferd etwas größer

**Auftrag:** den Stern etwas vergrößern; hier den grünen Bauchstern des schwarzen
Pferdes, an dem zuletzt die Augenmitte verfeinert wurde.

- **Nur dieser Stern wächst gleichmäßig um 15 %**, um den festen lokalen
  Mittelpunkt `(356, 240)`. Keine Verschiebung; Lime-Farbe und Grundform unverändert.
- **Feine Augenkontur aus Runde 21 erhalten.** Alle übrigen Details, die Sterne
  der anderen Pferde, Körper, Farben, Größen, Positionen und Hinterbeine bleiben gleich.
  Genau ein lokales Skalierungsattribut ergänzt.

![Grüner Stern vorher und nachher: 15 Prozent größer bei unveränderter Position](round-22/overview.png)

**[PNG 1024 × 1024](round-22/png/73-wild-blue-pop-larger-middle-star.png) ·
[Editierbares SVG](round-22/svg/73-wild-blue-pop-larger-middle-star.svg)**

[Vergleich als PNG](round-22/overview.png) · [SVG](round-22/overview.svg), mit identisch
vergrößerten Stern-Ausschnitten und 60-/120-Pixel-Vorschauen.
[Vorherige Fassung](round-21/png/72-wild-blue-pop-ink-eye-outline.png) und alle früheren
Exporte unverändert archiviert. Keine finale Icon-Freigabe oder App-Integration.

</details>

<details>
<summary>Runde 21 – feine Augenkontur, in Runde 22 beibehalten</summary>

## Runde 21 – hauchdünne Kontur an der grünen Augenmitte

**Auftrag:** den Augenkern des schwarzen Pferdes mit einer ganz feinen schwarzen
Linie umranden, damit er deutlicher hervortritt. Basis bleibt Runde 19.

- **Nur die grüne Augenmitte/Pupille des mittleren schwarzen Pferdes** erhält
  eine Kontur in Tiefschwarz `#0E0E10`, **1,25 lokale SVG-Einheiten** breit
  (etwa **1 Pixel im 1024er Export**).
- Grüne Füllung, helle Augenfläche, äußere grüne Augenlinie und Wimpern unverändert.
  Ebenso sämtliche übrigen Details, Farben, Formen, Größen, Positionen und Hinterbeine.
  Genau zwei Grafikattribute ergänzt: `stroke` und `stroke-width` an dieser einen Pupille.

![Vorher und nachher mit vergrößertem Augendetail: feine schwarze Kontur um die grüne Augenmitte](round-21/overview.png)

**[PNG 1024 × 1024](round-21/png/72-wild-blue-pop-ink-eye-outline.png) ·
[Editierbares SVG](round-21/svg/72-wild-blue-pop-ink-eye-outline.svg)**

[Vergleich als PNG](round-21/overview.png) · [SVG](round-21/overview.svg), mit identisch
vergrößerten Augenausschnitten und 60-/120-Pixel-Vorschauen.
[Gewählte Basis aus Runde 19](round-19/png/69-wild-blue-pop-ink-pink-blue-details.png)
und alle früheren Exporte bleiben unverändert. Keine finale Icon-Freigabe oder App-Integration.

</details>

<details>
<summary>Runde 19 – gewählte Farb-/Formbasis, unveränderte Originalexporte</summary>

## Runde 19 – Variante C: Pink am weißen Pferd, Blau vorne

**Auswahl:** Diese Farb-/Formbasis bleibt gewählt. Runde 21 ergänzt nur die feine
Kontur an der grünen Augenmitte des schwarzen Pferdes. Die beiden Runde-20-Varianten
bleiben ungewählte Alternativen; die ursprünglichen Runde-19-Exporte bleiben unverändert.

**Auftrag:** mit Variante C weiterarbeiten, die Details des weißen Pferdes pink
und die des pinken Pferdes blau machen.

- **Weißes Pferd oben links:** Stern, Mähne, Augenkontur, Pupille und Wimpern
  in Hot Pink `#FF3D8B` statt Tiefschwarz.
- **Pinkes Pferd vorne:** dieselben fünf Details in Electric Blue `#2F5BFF` statt Lime.
- **Mittleres Pferd unverändert:** Tiefschwarz `#0E0E10` mit Lime `#B6F23A`.
  Helle Augenflächen, sämtliche Formen, Größen, Positionen und die geöffnete
  Hinterbein-Stellung bleiben erhalten. Genau zehn Farbwerte geändert.

![Gewählte Basis Runde 19: weißes Pferd mit Pink, schwarzes mit Lime, pinkes mit Blau](round-19/png/69-wild-blue-pop-ink-pink-blue-details.png)

**[PNG 1024 × 1024](round-19/png/69-wild-blue-pop-ink-pink-blue-details.png) ·
[Editierbares SVG](round-19/svg/69-wild-blue-pop-ink-pink-blue-details.svg)**

[Vorher/Nachher als PNG](round-19/overview.png) · [SVG](round-19/overview.svg), mit
60-/120-Pixel-Vorschauen. [Ursprüngliche Variante C](round-18/png/68-wild-blue-pop-middle-ink.png)
und alle vorherigen Exporte unverändert archiviert. Keine finale Icon-Freigabe oder App-Integration.

</details>

<details>
<summary>Runde 20 – nicht gewählt, beide Varianten unverändert archiviert</summary>

## Runde 20 – zwei neue Detailfarbvarianten für C

**Auftrag:** eine Variante mit schwarzen Details am pinken Pferd und blauen am
schwarzen; eine zweite mit blauen Details am weißen, pinken am schwarzen und
weißen am pinken Pferd. Jeweils **Stern, Mähne, Augenkontur, Pupille und Wimpern**.

![Zwei Detailfarbvarianten nebeneinander, mit bisheriger Fassung als Referenz](round-20/overview.png)

| Variante | Details weißes Pferd | Details schwarzes Pferd | Details pinkes Pferd | Dateien |
| --- | --- | --- | --- | --- |
| **1** | Hot Pink `#FF3D8B` wie bisher | Electric Blue `#2F5BFF` | Tiefschwarz `#0E0E10` | [PNG](round-20/png/70-wild-blue-pop-ink-blue-black-details.png) · [SVG](round-20/svg/70-wild-blue-pop-ink-blue-black-details.svg) |
| **2** | Electric Blue `#2F5BFF` | Hot Pink `#FF3D8B` | Off-White `#FAFAF7` | [PNG](round-20/png/71-wild-blue-pop-blue-pink-white-details.png) · [SVG](round-20/svg/71-wild-blue-pop-blue-pink-white-details.svg) |

In **Variante 2** ist die Augeninnenfläche des pinken Pferdes **Pink**, damit die
weiße Pupille sichtbar bleibt. **Keine zusätzliche dunkle Kontur**, keine Formänderung.
Alle übrigen Augeninnenflächen bleiben Off-White.

Beide Varianten nutzen nur vier vorhandene Palettenfarben, ohne Lime. Körper,
Schweife, Beine, Größen, Positionen und Strichgewichte unverändert; in Variante 1
bleibt das weiße Pferd vollständig wie in Runde 19. Zwei neue **1024 × 1024 PNG-/SVG-Paare**.

[Vergleich als PNG](round-20/overview.png) · [SVG](round-20/overview.svg), mit gleichen
Ansichtsgrößen, 60-/120-Pixel-Vorschauen und der [bisherigen Fassung](round-19/png/69-wild-blue-pop-ink-pink-blue-details.png)
als Referenz. **Nicht gewählt:** Die Arbeitsbasis bleibt unverändert Runde 19.
Beide Runde-20-Varianten bleiben im Archiv; keine App-Integration.

</details>

<details>
<summary>Runde 18 – C zur Weiterarbeit gewählt, A/B als Alternativen archiviert</summary>

## Runde 18 – drei Farbideen für die Mitte, passende Details links

**Auftrag:** mindestens drei Vorschläge aus der vereinbarten Palette für das mittlere
Pferd; die Details des linken Pferdes jeweils darauf abstimmen.
**Links** meint hier das weiße Pferd oben links: Stern, Mähne, Augenkontur,
Pupille und Wimpern greifen exakt die neue Mittelfarbe auf.

![Drei Farbvarianten: Sunset Orange, Violett und Tiefschwarz, mit passenden Details links](round-18/overview.png)

| Vorschlag | Mittleres Pferd | Details in der Mitte | Wirkung / Dateien |
| --- | --- | --- | --- |
| **A · Sunset Orange** | `#FF7A1A`; Details links ebenfalls Orange. | Blau wie bisher. | Warm und energetisch. [PNG](round-18/png/66-wild-blue-pop-middle-orange.png) · [SVG](round-18/svg/66-wild-blue-pop-middle-orange.svg) |
| **B · Violett** | `#8B5CFF`; Details links ebenfalls Violett. | Mähne/Stern Off-White für Kontrast; Auge weiterhin blau. | Kühler und tonaler. [PNG](round-18/png/67-wild-blue-pop-middle-violet.png) · [SVG](round-18/svg/67-wild-blue-pop-middle-violet.svg) |
| **C · Tiefschwarz** | `#0E0E10`; Details links ebenfalls Tiefschwarz. | Lime-Akzente für klaren Kontrast. | Grafischer und kontrastreicher. [PNG](round-18/png/68-wild-blue-pop-middle-ink.png) · [SVG](round-18/svg/68-wild-blue-pop-middle-ink.svg) |

**Auswahl:** C/Tiefschwarz wird ab Runde 19 weitergeführt. A/Orange und B/Violett
bleiben ungewählte Alternativen im Archiv; die frühere Empfehlung für A ist abgelöst.

Genau drei neue **1024 × 1024 PNG-/SVG-Paare**. **Nur Farben geändert** – keine neuen
Konturen, Form-/Größenänderungen oder Verschiebungen. Das pinke Pferd vorne mit
seinen Lime-Details bleibt vollständig unverändert, ebenso die geöffnete Beinstellung.

[Vergleich als PNG](round-18/overview.png) · [SVG](round-18/overview.svg), mit gleich
großen Ansichten, 60-/120-Pixel-Vorschauen und der [bisherigen Lime-Fassung](round-17/png/65-wild-blue-pop-open-hindlegs.png)
oben rechts als Referenz. Bisherige Exporte unverändert; keine App-Integration.

</details>

<details>
<summary>Runde 17 – geöffnete Hinterbeine, unveränderte Formbasis der Farbvarianten</summary>

## Runde 17 – mehr Luft zwischen den Hinterbeinen

**Auftrag:** die Hinterbeine etwas weiter auseinanderstellen, damit dazwischen
mehr freier Raum entsteht, ähnlich wie bei den Vorderbeinen.

- **Beide Hinterbeine leicht um die Hüfte aufgefächert**, bei allen drei Pferden gleich.
  Beine nicht verlängert oder verzerrt; weiche Rundungen und gerade Hufenden bleiben erhalten.
- **Vorderbeine, Körper, Schweife, Größen und Positionen unverändert.** Auch Farben,
  Augen, Mähnen und Sterne bleiben wie in Runde 16: Lime vorne, Pink am weißen Pferd.

![Blue Pop vorher und nachher: mehr Abstand zwischen den Hinterbeinen](round-17/overview.png)

**[PNG 1024 × 1024](round-17/png/65-wild-blue-pop-open-hindlegs.png) ·
[Editierbares SVG](round-17/svg/65-wild-blue-pop-open-hindlegs.svg)**

[Vorher/Nachher als PNG](round-17/overview.png) · [Vergleich als SVG](round-17/overview.svg),
mit gleich großen Hinterbein-Details und 60-/120-Pixel-Vorschauen.
[Vorherige Fassung](round-16/png/64-wild-blue-pop-lime-details.png) unverändert archiviert.
Keine App-Integration oder finale Freigabe.

</details>

<details>
<summary>Runde 16 – grüne Details vorne, unveränderte Basis der Bein-Korrektur</summary>

## Runde 16 – grüne Details vorne statt Weiß

**Auftrag:** Weiß verwerfen und Stern, Mähne und Augen des pinken Pferdes im
Grünton des zweiten, mittleren Pferdes gestalten.

- **Stern, Mähne, Augenkontur, Pupille und Wimpern in Lime `#B6F23A`**,
  direkt von der Fellfarbe des mittleren Pferdes übernommen.
- Dunkle Zusatzkonturen des Weiß-Versuchs entfernt; etablierte farbige
  Augenfassung wiederhergestellt. Die bestehende helle Augenfläche bleibt Off-White.
- Formen, Größen, Anordnung, alle übrigen Farben und die anderen beiden Pferde unverändert.

![Blue Pop mit grünen Details am pinken Pferd vorne](round-16/png/64-wild-blue-pop-lime-details.png)

**[PNG 1024 × 1024](round-16/png/64-wild-blue-pop-lime-details.png) ·
[Editierbares SVG](round-16/svg/64-wild-blue-pop-lime-details.svg)**

[Weiß-Versuch aus Runde 15](round-15/png/63-wild-blue-pop-white-eye.png) verworfen,
aber unverändert archiviert. Keine App-Integration oder finale Freigabe.

</details>

<details>
<summary>Runde 15 – weißes Auge verworfen, unverändertes Archiv</summary>

**Status:** Der Weiß-Versuch ist verworfen und durch die Lime-Details aus Runde 16 ersetzt.

## Runde 15 – weißes Auge mit feiner dunkler Kontur vorne

**Auftrag:** das Auge des pinken Pferdes ganz vorne ebenfalls weiß, aber mit
sehr dünner dunkler Kontur zum Abheben.

- **Augenfläche, Pupille und Wimpern in Off-White `#FAFAF7`**, passend zu Mähne und Stern.
- **Sehr feine Kontur in Tiefschwarz `#0E0E10`** um Augenfläche und Pupille,
  jeweils 1,25 lokale SVG-Einheiten; die weiße Pupille bleibt so im Auge erkennbar.
- Nur dieses Auge angepasst; Augenform, alles Übrige und die anderen beiden
  Pferde einschließlich der pinken Details am weißen Pferd bleiben unverändert.

![Blue Pop mit weißem Auge und feiner dunkler Kontur am pinken Pferd vorne](round-15/png/63-wild-blue-pop-white-eye.png)

**[PNG 1024 × 1024](round-15/png/63-wild-blue-pop-white-eye.png) ·
[Editierbares SVG](round-15/svg/63-wild-blue-pop-white-eye.svg)**

[Vorherige Fassung](round-14/png/62-wild-blue-pop-pink-eye.png) unverändert archiviert.
Keine App-Integration oder finale Freigabe.

</details>

<details>
<summary>Runde 14 – pinkes Auge am weißen Pferd, unveränderte Basis</summary>

## Runde 14 – auch das Auge am weißen Pferd in Pink

**Auftrag:** sein Auge im gleichen Pink wie Mähne und Stern.
Nur **Augenkontur, Pupille und Wimpern** des weißen Pferdes von Electric Blue auf
**Hot Pink `#FF3D8B`** geändert. Die helle Augenfläche bleibt Off-White;
Augenform, alle übrigen Details und die anderen beiden Pferde sind unverändert.

![Blue Pop mit pinkem Auge, Mähne und Stern am weißen Pferd](round-14/png/62-wild-blue-pop-pink-eye.png)

**[PNG 1024 × 1024](round-14/png/62-wild-blue-pop-pink-eye.png) ·
[Editierbares SVG](round-14/svg/62-wild-blue-pop-pink-eye.svg)**

[Vorherige Fassung](round-13/png/61-wild-blue-pop-pink-accents.png) unverändert archiviert.
Keine App-Integration oder finale Freigabe.

</details>

<details>
<summary>Runde 13 – pinke Mähne und Stern, unveränderte Basis der Augenfarbe</summary>

## Runde 13 – pinke Akzente am weißen Pferd

**Auftrag:** Stern und Mähne des weißen Pferdes im Pinkton des vordersten Pferdes.
Nur diese beiden Farbwerte geändert: **Electric Blue → Hot Pink `#FF3D8B`**.
Augen, übrige Farben, Formen, Größen und Anordnung bleiben exakt wie in Runde 12.

![Blue Pop mit pinker Mähne und pinkem Stern am weißen Pferd](round-13/png/61-wild-blue-pop-pink-accents.png)

**[PNG 1024 × 1024](round-13/png/61-wild-blue-pop-pink-accents.png) ·
[Editierbares SVG](round-13/svg/61-wild-blue-pop-pink-accents.svg)**

[Vorherige Fassung](round-12/png/60-wild-blue-pop-almond-eye.png) unverändert archiviert.
Keine App-Integration oder finale Freigabe.

</details>

<details>
<summary>Runde 12 – längliche Augen nach Fotoreferenz, unveränderte Basis der Farbanpassung</summary>

## Runde 12 – Augenform näher am Foto

**Auftrag:** das Pferdeauge länglicher und detailtreuer zum Foto gestalten; die
Referenz wurde erneut als Ganzes und im Augenausschnitt betrachtet.

![Blue Pop vorher und nachher: längliche Mandelaugen statt runder Ovalaugen](round-12/overview.png)

- **Längliche, schräg stehende Mandelform** mit zulaufenden Lidwinkeln statt rundem Oval.
- **Ovales, leicht gedrehtes Augeninneres** statt kleiner Kreis-Pupille.
- **Fünf fein gefächerte Wimpern entlang einer Lidkante**, wie bei der textilen
  Vorlage vereinfacht; nicht mehr drei einzelne Wimpern über einem runden Auge.
- An allen drei Pferden konsistent; bestehende blaue Gesichtsdetails beibehalten.
  **Außerhalb von Augen/Pupillen/Wimpern keine Änderungen:** Körper, Mähnen,
  Stickblumen, Beine, Schweife, Größen, Positionen und Hintergrund bleiben gleich.

**[PNG 1024 × 1024](round-12/png/60-wild-blue-pop-almond-eye.png) ·
[Editierbares SVG](round-12/svg/60-wild-blue-pop-almond-eye.svg)**

[Vorher/Nachher als PNG](round-12/overview.png) · [Vergleich als SVG](round-12/overview.svg),
mit gleich großen Augen-Details und 60-/120-Pixel-Vorschauen.
[Vorherige Fassung](round-11/png/59-wild-blue-pop-harmony.png) ·
[vorheriges SVG](round-11/svg/59-wild-blue-pop-harmony.svg) unverändert archiviert.
Das Originalfoto bleibt außerhalb des Repositorys und ist nicht in den Exporten
enthalten. Keine finale Freigabe, App-Integration oder Änderung des übrigen UI-Stils.

</details>

<details>
<summary>Runde 11 – harmonisierte Details, unveränderte Basis der Augen-Korrektur</summary>

## Runde 11 – Blue Pop, harmonisch abgestimmte Details

**Auftrag:** die Details weiter verfeinern und möglichst harmonisch aufeinander abstimmen.
Keine neue Motivrichtung oder Auswahlmatrix; die größere Fassung bleibt die Basis.

![Blue Pop vorher und nachher: abgestimmte Augen, Mähnen, Stickblumen und Konturen](round-11/overview.png)

- **Ruhigere Augen:** leicht kompakter, mit feinerer Kontur und geschwungenen Wimpern.
  Pupillen und Wimpern nutzen jetzt ebenfalls Electric Blue statt separatem Schwarz.
- **Ein gemeinsamer Rhythmus:** drei gleiche Mähnenstreifen folgen dem Halsverlauf;
  exakt gleiche Abstände, gleiche Strichstärke und runde Enden auf allen Pferden.
- **Symmetrische Stickblumen:** vier identische Spitzen mit tangential verbundenen
  Kurven; etwas mehr Luft um das Motiv, keine zusätzlichen Ornamente.
- **Fließendere Konturen:** weichere Rücken-/Hals-, Ohr- und Schnauzenübergänge,
  leichtere Schweife mit stetigen Bögen und weichere Knie bei weiterhin flachen Hufenden.

Beibehalten: drei rennende Pferde, Laufrichtung und Größenverhältnisse sowie
Off-White, Lime und Pink auf Electric Blue. Die **12-%-Skalierung aus Runde 10**
bleibt erhalten; nur ein kleiner optischer Feinausgleich der Gesamtgruppe.

**[PNG 1024 × 1024](round-11/png/59-wild-blue-pop-harmony.png) ·
[Editierbares SVG](round-11/svg/59-wild-blue-pop-harmony.svg)**

[Vorher/Nachher als PNG](round-11/overview.png) · [Vergleich als SVG](round-11/overview.svg),
mit 60-/120-Pixel-Vorschauen und gleich großen Detailvergleichen.
[Vorherige Fassung](round-10/png/58-wild-blue-pop-refined.png) ·
[vorheriges SVG](round-10/svg/58-wild-blue-pop-refined.svg) bleiben unverändert.
Keine finale Freigabe, App-Integration oder Änderung des übrigen UI-Stils.

</details>

<details>
<summary>Runde 10 – erster Blue-Pop-Feinschliff und Vergrößerung, unveränderte Vergleichsbasis</summary>

## Runde 10 – Blue Pop, größer und verfeinert

**Auftrag:** an den Details von Blue Pop arbeiten und die Illustration etwas vergrößern.
Eine gezielte Weiterentwicklung, keine neue Auswahlmatrix und keine neue Farbwelt.

![Blue Pop vorher und nachher, mit Detailvergleichen und kleinen Vorschauen](round-10/overview.png)

- **Illustration gleichmäßig +12 %**, leicht optisch zentriert; dieselben drei
  Pferde, Laufrichtung und Größenverhältnisse. Körper-/Kopfkonturen bleiben erhalten.
- **Augen vereinheitlicht:** blaue Kontur hält die Augenform auch auf hellem Fell
  erkennbar; etwas größere Pupillen und sauber anliegende Wimpern.
- **Mähnen präzisiert:** drei exakt gleich lange, parallele Rundstreifen,
  etwas kräftiger und mit mehr Zwischenraum.
- **Stickblumen und Huf-/Beinkanten sanft gerundet**, ohne zusätzliche Ornamente.
  Off-White, Lime und Pink auf Electric Blue bleiben unverändert.

**[PNG 1024 × 1024](round-10/png/58-wild-blue-pop-refined.png) ·
[Editierbares SVG](round-10/svg/58-wild-blue-pop-refined.svg)**

[Vorher/Nachher als PNG](round-10/overview.png) · [Vergleich als SVG](round-10/overview.svg).
Das Blatt zeigt auch 60-/120-Pixel-Vorschauen und gleich groß vergrößerte
Detailvergleiche ohne den zusätzlichen Skalierungssprung.
[Bisheriges Blue Pop](round-9/png/51-wild-blue-pop.png) ·
[bisheriges SVG](round-9/svg/51-wild-blue-pop.svg) bleiben unverändert archiviert.
Keine App-Integration, finale Freigabe oder Änderung des übrigen UI-Stils.

</details>

<details>
<summary>Runde 9 – zehn Varianten; Blue Pop (D) ist die Basis des aktuellen Feinschliffs</summary>

## Runde 9 – dieselben drei Pferde, zehn Varianten

**Präzisierung:** Gewünscht sind zehn Versionen des ursprünglichen Dreier-Galopps,
nicht zehn neue Pferdemotive wie in Runde 8. **Alle zehn behalten exakt dieselben
Pferdeformen, Posen, Augen, Mähnen und Bauchblumen.** Geändert sind ausschließlich
Farben, Positionen und gleichmäßige Skalierung; keine Spiegelung, Drehung oder
Verzerrung. Alle drei Pferde laufen weiterhin nach rechts.
[Unverändertes Original: Wild Company, Runde 7 · E](round-7/png/37-wild-company-cream.png) ·
[Original-SVG](round-7/svg/37-wild-company-cream.svg).

![A–E: Classic XL, Classic Air, Equal Crew, Blue Pop und Pink Ink](round-9/overview-01.png)

![F–J: Lime Hero, Violet Ice, Night Festival, Orange Rally und Blue Print](round-9/overview-02.png)

| Variante | Farbwelt | Größe / Anordnung | Dateien |
| --- | --- | --- | --- |
| **A · Classic XL** | Original: Violett, Blue und Pink auf Off-White. | Ganze Originalgruppe auf **110 %**, gleichmäßig um die Bildmitte vergrößert. | [PNG](round-9/png/48-wild-classic-xl-cream.png) · [SVG](round-9/svg/48-wild-classic-xl-cream.svg) |
| **B · Classic Air** | Dieselben Originalfarben. | Ganze Originalgruppe auf **82 %**, mehr Luft am Rand. | [PNG](round-9/png/49-wild-classic-air-cream.png) · [SVG](round-9/svg/49-wild-classic-air-cream.svg) |
| **C · Equal Crew** | Dieselben Originalfarben. | Alle drei Pferde gleich groß (**0,74 / 0,74 / 0,74**), eng diagonal gestaffelt. | [PNG](round-9/png/50-wild-equal-crew-cream.png) · [SVG](round-9/svg/50-wild-equal-crew-cream.svg) |
| **D · Blue Pop** | Off-White, Lime und Pink auf Electric Blue. | **Originalgrößen und -positionen**, nur neue Farben. | [PNG](round-9/png/51-wild-blue-pop.png) · [SVG](round-9/svg/51-wild-blue-pop.svg) |
| **E · Pink Ink** | Schwarze Pferde auf Hot Pink, helle Bauchblumen. | Alle drei **0,65**, lockerer vertikaler Abstand. | [PNG](round-9/png/52-wild-pink-ink.png) · [SVG](round-9/svg/52-wild-pink-ink.svg) |
| **F · Lime Hero** | Schwarz, Blue und Violett auf Lime. | **0,46 / 0,68 / 1,02**: deutlich größerer Vorreiter, kleine Begleiter. | [PNG](round-9/png/53-wild-lime-hero.png) · [SVG](round-9/svg/53-wild-lime-hero.svg) |
| **G · Violet Ice** | Off-White-Pferde auf Violett, bunte Stickdetails. | Alle drei **0,72**, locker und überwiegend vertikal gestaffelt. | [PNG](round-9/png/54-wild-violet-ice.png) · [SVG](round-9/svg/54-wild-violet-ice.svg) |
| **H · Night Festival** | Violett, Pink und Lime auf Tiefschwarz. | **Dieselbe XL-Komposition wie A**, als direkter Colorway-Vergleich. | [PNG](round-9/png/55-wild-night-festival.png) · [SVG](round-9/svg/55-wild-night-festival.svg) |
| **I · Orange Rally** | Off-White, Blue und Schwarz auf Sunset Orange. | **0,54 / 0,70 / 0,78**, weiter nach vorn versetzt, breitere Diagonale. | [PNG](round-9/png/56-wild-orange-rally.png) · [SVG](round-9/svg/56-wild-orange-rally.svg) |
| **J · Blue Print** | Blaue Pferde auf Off-White, helle Stickdetails. | Alle drei **0,70**, ruhige Staffelung mit größerem vertikalem Abstand. | [PNG](round-9/png/57-wild-blue-print-cream.png) · [SVG](round-9/svg/57-wild-blue-print-cream.svg) |

Skalierungsfaktoren beziehen sich auf dieselbe lokale Pferde-Vektorform, jeweils
hinten / Mitte / vorne. Das Original nutzt **0,62 / 0,75 / 0,90**. Die Prozentwerte
bei A/B beziehen sich dagegen auf die gesamte Originalgruppe, nicht aufs Einzelpferd.

**Genau zehn neue SVG/PNG-Paare**, PNG jeweils 1024 × 1024.
[Übersicht A–E](round-9/overview-01.png) · [SVG](round-9/overview-01.svg) ·
[Übersicht F–J](round-9/overview-02.png) · [SVG](round-9/overview-02.svg), jeweils
mit 60-Pixel-Vorschauen und dem unveränderten Original oben rechts als Referenz.
Das Original und alle früheren Exporte bleiben unverändert. Keine finale Auswahl,
App-Integration oder Änderung des übrigen UI-Stils.

</details>

<details>
<summary>Runde 8 – breitere Pferde-Motivsuche, nicht der aktuelle Fokus</summary>

## Runde 8 – zehn neue Pferde-Richtungen

**Einordnung:** Das war die breitere Motivsuche. Aktuell werden ausschließlich
die ursprünglichen drei rennenden Pferde in Runde 9 weiterverfolgt.

**Briefing dieser Runde:** Der Pferde-Ansatz ist gut; gewünscht sind **zehn weitere Icons**, die
sich möglichst deutlich voneinander abheben. Ausgangspunkt bleiben Folk-Art-Pferd,
gemeinsame Bewegung und die vereinbarte Palette – keine bloße Farbmatrix.

![A–E: Folk Solo, Kindred, Stride, Roundup und Mane Flow](round-8/overview-01.png)

![F–J: Patchwork, Herdmark, Afterimage, Pocket Pony und Paper Run](round-8/overview-02.png)

| Variante | Eigenständige Richtung | Colorway | Dateien |
| --- | --- | --- | --- |
| **A · Folk Solo** | Stehendes Textil-/Spielzeugpferd mit Bauchblume, Ziernähten und gestreifter Mähne; nah am Referenzfoto. | Pink und Blue auf Off-White. | [PNG](round-8/png/38-folk-solo-cream.png) · [SVG](round-8/svg/38-folk-solo-cream.svg) |
| **B · Kindred** | Zwei spiegelbildliche Pferdeporträts mit gemeinsamem Zielpunkt statt vollständiger Körper. | Blue, Pink und Lime auf Off-White. | [PNG](round-8/png/39-kindred-cream.png) · [SVG](round-8/svg/39-kindred-cream.svg) |
| **C · Stride** | Sportliches Einzelpferd im Galopp als geschwungene Silhouette, ohne Folk-Ornamente. | Tiefschwarz auf Sunset Orange. | [PNG](round-8/png/40-stride-orange.png) · [SVG](round-8/svg/40-stride-orange.svg) |
| **D · Roundup** | Drei bekannte Folk-Pferdesilhouetten neu als kreisende Herde um ein gemeinsames Zentrum. | Off-White und Lime auf Blue. | [PNG](round-8/png/41-roundup-blue.png) · [SVG](round-8/svg/41-roundup-blue.svg) |
| **E · Mane Flow** | Elegantes, großes Pferdeprofil mit fließender Mähne und wenigen Flächen statt ganzer Körper. | Off-White und Pink auf Violett. | [PNG](round-8/png/42-mane-flow-violet.png) · [SVG](round-8/svg/42-mane-flow-violet.svg) |
| **F · Patchwork** | Kantiges Ganzkörper-Pferd als Farbmosaik mit Rauten-Stickmotiv. | Pink, Orange, Lime und Blue auf Off-White. | [PNG](round-8/png/43-patchwork-cream.png) · [SVG](round-8/svg/43-patchwork-cream.svg) |
| **G · Herdmark** | Abstraktes, symmetrisches Signet: zwei Pferdeköpfe bilden ein Hufeisen. | Lime auf Blue. | [PNG](round-8/png/44-herdmark-blue.png) · [SVG](round-8/svg/44-herdmark-blue.svg) |
| **H · Afterimage** | Kantige Pferdebüste als Neon-Kontur mit Farbversatz und Bewegungslinien. | Off-White, Blue und Pink auf Tiefschwarz. | [PNG](round-8/png/45-afterimage-night.png) · [SVG](round-8/svg/45-afterimage-night.svg) |
| **I · Pocket Pony** | Weiche, freundliche Frontansicht mit Stirnlocke und breitem Maul, bewusst charakterhafter. | Off-White und Blue auf Pink. | [PNG](round-8/png/46-pocket-pony-pink.png) · [SVG](round-8/svg/46-pocket-pony-pink.svg) |
| **J · Paper Run** | Ganzkörper-Pferd aus gefalteten Papierflächen und Dreiecken, ohne Stickornamente. | Off-White, Violett und Blue auf Lime. | [PNG](round-8/png/47-paper-run-lime.png) · [SVG](round-8/svg/47-paper-run-lime.svg) |

**Genau zehn neue SVG/PNG-Paare**, jeweils PNG in 1024 × 1024. Unterschiede in
Silhouette, Perspektive, Komposition und Ausarbeitung, nicht nur in der Farbe.
[Übersicht A–E](round-8/overview-01.png) · [SVG](round-8/overview-01.svg) ·
[Übersicht F–J](round-8/overview-02.png) · [SVG](round-8/overview-02.svg), jeweils
mit 60-Pixel-Vorschauen. Der bisherige Wild-Company-Entwurf bleibt unverändert.
Noch keine finale Auswahl, App-Integration oder Änderung des übrigen UI-Stils.

</details>

<details>
<summary>Runde 7 – Ursprung von Wild Company und damalige Alternativen</summary>

## Runde 7 – fünf neue Richtungen

**Weiterverfolgter Ansatz:** E · Wild Company. Zuerst entstanden die breiteren
Pferde-Studien in Runde 8; aktuell bleibt Runde 9 exakt bei seiner Dreierherde.
Noch keine finale Auswahl.

**Briefing dieser Runde:** zuerst ein minimales, abstraktes Zeichen für Menschen, die sich
zu einem gemeinsamen Vorhaben zusammenschließen. Dazu zwei eigenständige,
verspielte Richtungen, ein extrem poppiges Icon mit TikTok-artiger Energie und ein
Pferde-/Herdenmotiv nach dem bereitgestellten Foto. Keine Weiterentwicklung der
alten Club-, Schrift- oder Ameisen-Entwürfe.

![Fünf neue Richtungen: Gather, Daymaker, Boing, Amplify und Wild Company](round-7/overview.png)

| Variante | Richtung / Idee | Colorway | Dateien |
| --- | --- | --- | --- |
| **A · Gather** | Drei abstrakte Menschen schließen ihre Arme um ein gemeinsames Ziel. Minimal, ohne Gesichter oder Maskottchen. | Off-White und Lime auf Electric Blue. | [PNG](round-7/png/33-gather-blue.png) · [SVG](round-7/svg/33-gather-blue.svg) |
| **B · Daymaker** | Ein schiefer, aufgeblasener Stern mit frechen Augen und einer versetzten Sticker-Kante. Verspielte Charakter-Richtung. | Electric Blue und Off-White auf Sunset Orange. | [PNG](round-7/png/34-daymaker-orange.png) · [SVG](round-7/svg/34-daymaker-orange.svg) |
| **C · Boing** | Eine offene, gummiartige Feder als plastisches Spaß-Objekt: zurückfedern und weitermachen. Kein Gesicht. | Blue–Violett-Verlauf und Pink auf Lime. | [PNG](round-7/png/35-boing-lime.png) · [SVG](round-7/svg/35-boing-lime.svg) |
| **D · Amplify** | Ein kantiger, asymmetrischer Funke mit versetzten Neon-Farbschatten. TikTok ist nur Energie-/Kontrastreferenz, nicht das Noten-Zeichen. | Off-White, Electric Blue und Hot Pink auf Tiefschwarz. | [PNG](round-7/png/36-amplify-night.png) · [SVG](round-7/svg/36-amplify-night.svg) |
| **E · Wild Company** | Drei Pferde in derselben Laufrichtung: gemeinsame Bewegung und Stärke in der Gruppe. | Violett, Electric Blue und Hot Pink auf Off-White. | [PNG](round-7/png/37-wild-company-cream.png) · [SVG](round-7/svg/37-wild-company-cream.svg) |

**Fünf neue SVG/PNG-Paare**, PNG jeweils 1024 × 1024. [Vergleich als PNG](round-7/overview.png) ·
[editierbare SVG-Übersicht](round-7/overview.svg), einschließlich 60-Pixel-Vorschauen.
Alle Zeichen sind neu konstruiert; keine früheren Motiv-Dateien wurden übernommen.

**Pferde-Referenz:** Das gelieferte Foto zeigt textile Folk-Art-Pferde. Aufrechte
Ohren, kantige Schnauzen, gestreifte Mähnen, Wimpern und ein vereinfachtes
Blumenmotiv am Bauch greifen diese Formensprache auf. Versetzte Größen und gebeugte
Beine übersetzen sie in eine laufende Herde. Eigenständige Vektorkonstruktion,
keine Fotodurchpausung; das Originalfoto bleibt außerhalb des Repositorys.

Nur Logo-Studien, keine Freigabe für einen verspielteren UI-Stil. Noch keine Auswahl,
App-Integration oder nativen iOS-Tests.

</details>

<details>
<summary>Verworfen: Runden 1–6 – ausschließlich Archiv, keine aktuellen Richtungen</summary>

**Alle folgenden Vorschläge wurden mit dem Neustart verworfen.** Die Dateien
bleiben unverändert, damit frühere Gesprächsstände nachvollziehbar bleiben.

## Runde 6 – mehr Buddy, weniger Insekt

**Damals gegebenes Feedback:** Die Ameisen sehen zu gruselig und zu nah an echten Insekten
aus. Gewünscht sind **abstraktere und vielleicht auch süßere** Varianten. Die Idee
von Disziplin, Beständigkeit und Zusammenarbeit bleibt, die Anatomie fällt weg.

Vier freundliche Fantasie-Charaktere mit **weichen Rundungen, kurzen Knubbel-Fühlern
und dezenten Gesichtern**. Keine Krabbelbeine, Mandibeln, Panzerformen oder schmale
Insekten-Taille. Die Ameise ist nur noch eine Anspielung. Keine schwarzen
Ganzkörper-Silhouetten: Farbe und Off-White bestimmen die großen Formen.

![Vier weichere, abstrakte Ameisen-Buddies](round-6/overview.png)

| Variante | Aufbau | Colorway | Dateien |
| --- | --- | --- | --- |
| **A · Buddy** | Ein weicher Kopf mit zwei kurzen Fühlern, kleinen Augen, Lächeln und dezenten Wangen. Kein sichtbarer Körper. | Off-White auf Hot Pink. | [PNG](round-6/png/29-soft-ant-buddy-pink.png) · [SVG](round-6/svg/29-soft-ant-buddy-pink.svg) |
| **B · Pebble** | Kompakter, leicht geneigter Kiesel-Charakter mit zwei breit überlappenden weichen Formen und einem Zwinkern. Keine Beine oder enge Taille. | Lime auf Violett. | [PNG](round-6/png/30-soft-ant-pebble-violet.png) · [SVG](round-6/svg/30-soft-ant-pebble-violet.svg) |
| **C · Together** | Zwei freundliche, aneinandergelehnte Köpfe als Sinnbild für Zusammenarbeit. | Electric Blue und Hot Pink auf Off-White. | [PNG](round-6/png/31-soft-ant-together-cream.png) · [SVG](round-6/svg/31-soft-ant-together-cream.svg) |
| **D · Club Buddy** | Die ursprüngliche runde Club-Viererform mit zwei kurzen Fühlern und einem entspannten Gesicht. Kein Insektenkörper. | Electric Blue auf Sunset Orange. | [PNG](round-6/png/32-soft-ant-club-buddy-orange.png) · [SVG](round-6/svg/32-soft-ant-club-buddy-orange.svg) |

**Genau vier neue Logo-Dateipaare** als PNG in 1024 × 1024 und selbstenthaltendes SVG.
[Vergleichsübersicht als PNG](round-6/overview.png) ·
[editierbare SVG-Übersicht](round-6/overview.svg), einschließlich 60-Pixel-Vorschauen.
Die freundlichere Charakter-Richtung gilt für diese Logo-Studien, nicht als
freigegebener Wechsel des übrigen UI-Stils. Noch keine Auswahl oder App-Integration.

<details>
<summary>Runde 5 – zu insektenhafte Ameisen, nur als Archiv</summary>

## Runde 5 – Ameise: kleine Schritte, große Ziele

**Stand:** Die Darstellung wurde als zu gruselig und zu nah an echten Insekten
abgelehnt. Die Ameisen-Metapher bleibt; diese konkrete Formensprache wird nicht
weiterverfolgt. Die Dateien bleiben nur als Archiv erhalten.

**Briefing dieser Runde:** eine Ameise als Sinnbild für **Disziplin, Beständigkeit,
Zusammenarbeit und kleine Schritte zu großen Zielen**. Vier reduzierte Logo-Richtungen
in der bestehenden Palette, keine niedlichen Comic-Maskottchen.

![Vier Ameisen-Logos, groß und als kleine Vorschau](round-5/overview.png)

| Variante | Gedanke / Aufbau | Colorway | Dateien |
| --- | --- | --- | --- |
| **A · Steady** | Ruhige, symmetrische Einzelameise als prägnantes Signet für tägliches Dranbleiben. | Tiefschwarz auf Hot Pink. | [PNG](round-5/png/25-ant-steady-pink.png) · [SVG](round-5/svg/25-ant-steady-pink.svg) |
| **B · Small Steps** | Vorwärts gerichtete Ameise mit drei größer werdenden Punkten als Schrittspur. | Off-White und Lime auf Electric Blue. | [PNG](round-5/png/26-ant-small-steps-blue.png) · [SVG](round-5/svg/26-ant-small-steps-blue.svg) |
| **C · Colony** | Ameise im ursprünglichen Club-Abzeichen: Verbindung von Gemeinschaft und Dranbleiben. | Tiefschwarz und Lime auf Violett. | [PNG](round-5/png/27-ant-colony-violet.png) · [SVG](round-5/svg/27-ant-colony-violet.svg) |
| **D · Carry** | Eine Ameise trägt einen großen Kreis; große Ziele durch beständiges Weiterarbeiten. | Tiefschwarz und Off-White auf Sunset Orange. | [PNG](round-5/png/28-ant-carry-orange.png) · [SVG](round-5/svg/28-ant-carry-orange.svg) |

**Vier neue Logo-Dateipaare**, jeweils PNG in 1024 × 1024 und eigenständig editierbare
SVG-Vektorformen. [Vergleich als PNG](round-5/overview.png) ·
[editierbare SVG-Übersicht](round-5/overview.svg), einschließlich 60-Pixel-Vorschauen.

Die Ameisen sind stilisiert, aber bewusst mit **drei Hauptkörperteilen, schmaler
Taille, sechs Beinen und zwei geknickten Fühlern** konstruiert. Keine Flügel, Augen
oder Comic-Gesichter. Keine externen Bilder, Schriftdateien oder neuen Abhängigkeiten;
noch keine Auswahl oder App-Integration. Vorherige Entwürfe bleiben unverändert.

</details>

## Runde 4 – chinesisches Wortlogo: 俱乐部

**Briefing dieser Runde:** das chinesische Wort „Club“ als Logo, **vier Designs**.
Verwendet wird **俱乐部**, vereinfachtes Chinesisch für Club im Sinne einer Gruppe
oder Organisation ([Wörterbucheintrag](https://en.wiktionary.org/wiki/%E4%BF%B1%E4%B9%90%E9%83%A8)).
Es sind drei vollständige Schriftzeichen: **俱 · 乐 · 部** (U+4FF1, U+4E50, U+90E8),
keine erfundenen Zeichen und keine japanische Schreibweise.

![Vier chinesische Club-Wortlogos, groß und bei 60 Pixeln](round-4/overview.png)

| Variante | Aufbau / Colorway | Leserichtung | Dateien |
| --- | --- | --- | --- |
| **A · Wortmarke** | Kräftige Sans-Serif, Tiefschwarz auf Hot Pink; kleines ursprüngliches Club-Signet darüber. | 俱乐部 von links nach rechts. | [PNG](round-4/png/21-chinese-club-wordmark-pink.png) · [SVG](round-4/svg/21-chinese-club-wordmark-pink.svg) |
| **B · Vertikal** | Off-White auf Electric Blue, kleiner Lime-Akzent. | 俱, 乐, 部 von oben nach unten. | [PNG](round-4/png/22-chinese-club-vertical-blue.png) · [SVG](round-4/svg/22-chinese-club-vertical-blue.svg) |
| **C · Rahmen** | Kräftige Serifenschrift, Tiefschwarz auf Sunset Orange. Typografischer Rahmen, keine historische Siegelschrift. | Oben 俱乐 von links nach rechts, darunter 部. | [PNG](round-4/png/23-chinese-club-frame-orange.png) · [SVG](round-4/svg/23-chinese-club-frame-orange.svg) |
| **D · Club-Kacheln** | Drei Schriftzeichen in der bekannten Viererform; Lime und Tiefschwarz auf Violett. | Oben 俱乐, unten links 部; die Raute unten rechts ist nur ein grafisches Element. | [PNG](round-4/png/24-chinese-club-tiles-violet.png) · [SVG](round-4/svg/24-chinese-club-tiles-violet.svg) |

[Übersicht als PNG](round-4/overview.png) · [editierbare SVG-Übersicht](round-4/overview.svg).
**Genau vier neue Logo-Dateipaare, keine zusätzliche Farbmatrix.**

Schriftbasis: **Noto Sans CJK SC Black** (A/B/D) und **Noto Serif CJK SC Black** (C),
jeweils **SIL Open Font License 1.1**. Die echten SC-Glyphen sind unverformt als
Vektorpfade enthalten; weder PNG noch SVG braucht eine installierte Schrift oder
einen Font-Download. Die volle Schreibweise steht zusätzlich im SVG-Titel und in
der Beschreibung. [Schriftquellen, Copyright, Versionen und SHA-256](round-4/font-sources.json) ·
[OFL-Lizenztext](round-4/OFL.txt). Keine Schriftdateien oder neuen App-Abhängigkeiten
im Repository; noch keine Auswahl oder App-Integration.

## Runde 3 – zurück zum ursprünglichen Club

**Briefing dieser Runde:** Runde 2 gefällt nicht. Gewünscht sind genau **sechs nahe
Varianten von Club 05 aus Runde 1**, mit unterschiedlichen Colorways und nur
leichten Formänderungen. Keine neuen Motive, Ketten, Schnitte oder Metalleffekte.

Alle sechs behalten die **vier kreisförmigen Lappen und den zentralen Freiraum**,
sind achsengerade, flach und zweifarbig. In der Übersicht steht das unveränderte
Original oben rechts als Referenz; A–F sind jeweils groß und bei 60 Pixeln zu sehen.

![Sechs nahe Club-Varianten mit dem Original als Referenz](round-3/overview.png)

| Variante | Colorway | Kleine Änderung gegenüber Club 05 | Dateien |
| --- | --- | --- | --- |
| **A · Pink / Classic** | Tiefschwarz auf Hot Pink | Etwas vollere Kreise, minimal kleinere Raute; sehr nah am Original. | [PNG](round-3/png/15-club-classic-pink.png) · [SVG](round-3/svg/15-club-classic-pink.svg) |
| **B · Lime / Open** | Tiefschwarz auf Lime | Kreise etwas weiter auseinander, etwas größere Mitte. | [PNG](round-3/png/16-club-open-lime.png) · [SVG](round-3/svg/16-club-open-lime.svg) |
| **C · Blue / Soft** | Off-White auf Electric Blue | Etwas vollere Kreise und leicht abgerundete Ecken im Innenraum. | [PNG](round-3/png/17-club-soft-blue.png) · [SVG](round-3/svg/17-club-soft-blue.svg) |
| **D · Orange / Air** | Tiefschwarz auf Sunset Orange | Original-Silhouette, nur die mittlere Raute wird größer. | [PNG](round-3/png/18-club-air-orange.png) · [SVG](round-3/svg/18-club-air-orange.svg) |
| **E · Violet / Compact** | Lime auf Violett | Kreise dichter verbunden, kleinere mittlere Raute. | [PNG](round-3/png/19-club-compact-violet.png) · [SVG](round-3/svg/19-club-compact-violet.svg) |
| **F · Pink / Night** | Hot Pink auf Tiefschwarz | Original-Silhouette, etwas längere und schmalere mittlere Raute. | [PNG](round-3/png/20-club-night-pink.png) · [SVG](round-3/svg/20-club-night-pink.svg) |

**Genau sechs neue Icon-Dateipaare, keine zusätzliche Farbmatrix.**
[Übersicht als PNG](round-3/overview.png) · [editierbare SVG-Übersicht](round-3/overview.svg).
Noch keine Variante ausgewählt oder in die App übernommen.

<details>
<summary>Runde 2 – abgelehnte Varianten, nur als Archiv</summary>

## Runde 2 – Club. Chain. Chaos.

**Stand:** Alle Vorschläge dieser Runde wurden abgelehnt; keine aktuelle Designrichtung.

**Damals gewünschte Richtung:** Club (05) und Kette/Loop (06) gefallen am besten. Die nächste
Runde soll frecher, rauer, abstrakter und weniger glatt werden, mit allen Farbthemen.
Daraus entstehen **sieben neue Motive, jeweils in allen fünf leuchtenden Colorways:
35 Varianten**. Schwarz und Off-White dienen zusätzlich als Kontrastflächen.

![Runde 2: sieben neue Motive, groß und als 60-Pixel-Vorschau](round-2/overview.png)

**[Alle 35 Varianten im Farbvergleich](round-2/colorways.png)** ·
[Editierbare Auswahlübersicht](round-2/overview.svg) ·
[Editierbare Farbmatrix](round-2/colorways.svg)

| Nr. | Motiv / Richtung | Blue | Pink | Orange | Lime | Violett |
| --- | --- | --- | --- | --- | --- | --- |
| 08 | **Rivet** – blockiger, schräg gestellter Club | [PNG](round-2/png/08-rivet-blue.png) | [PNG](round-2/png/08-rivet-pink.png) | [PNG](round-2/png/08-rivet-orange.png) | [PNG](round-2/png/08-rivet-lime.png) | [PNG](round-2/png/08-rivet-violet.png) |
| 09 | **Bite** – zerrissener Club mit scharfem Stern-Loch | [PNG](round-2/png/09-bite-blue.png) | [PNG](round-2/png/09-bite-pink.png) | [PNG](round-2/png/09-bite-orange.png) | [PNG](round-2/png/09-bite-lime.png) | [PNG](round-2/png/09-bite-violet.png) |
| 10 | **Shackle** – eckige, ineinandergreifende Industrie-Glieder | [PNG](round-2/png/10-shackle-blue.png) | [PNG](round-2/png/10-shackle-pink.png) | [PNG](round-2/png/10-shackle-orange.png) | [PNG](round-2/png/10-shackle-lime.png) | [PNG](round-2/png/10-shackle-violet.png) |
| 11 | **Molten** – abstrakter Club als flüssiges Farbmetall | [PNG](round-2/png/11-molten-blue.png) | [PNG](round-2/png/11-molten-pink.png) | [PNG](round-2/png/11-molten-orange.png) | [PNG](round-2/png/11-molten-lime.png) | [PNG](round-2/png/11-molten-violet.png) |
| 12 | **Cut Club** – versetztes, diagonal zerschnittenes Emblem | [PNG](round-2/png/12-cut-club-blue.png) | [PNG](round-2/png/12-cut-club-pink.png) | [PNG](round-2/png/12-cut-club-orange.png) | [PNG](round-2/png/12-cut-club-lime.png) | [PNG](round-2/png/12-cut-club-violet.png) |
| 13 | **Tag** – rohe, handgezogene Ketten-/Marker-Schlinge | [PNG](round-2/png/13-tag-blue.png) | [PNG](round-2/png/13-tag-pink.png) | [PNG](round-2/png/13-tag-orange.png) | [PNG](round-2/png/13-tag-lime.png) | [PNG](round-2/png/13-tag-violet.png) |
| 14 | **Crowd** – vier Glieder als Club-Knoten in allen fünf Farben | [PNG](round-2/png/14-crowd-blue.png) | [PNG](round-2/png/14-crowd-pink.png) | [PNG](round-2/png/14-crowd-orange.png) | [PNG](round-2/png/14-crowd-lime.png) | [PNG](round-2/png/14-crowd-violet.png) |

Alle Einzeldateien: **[PNG](round-2/png/)** · **[SVG](round-2/svg/)** mit identischen
Dateinamen. Blue = `#2F5BFF`, Pink = `#FF3D8B`, Orange = `#FF7A1A`,
Lime = `#B6F23A`, Violett = `#8B5CFF`.

Bei **Molten** sitzt die Themenfarbe im Metall auf Tiefschwarz, bei **Cut Club**
im Zeichen auf Off-White; bei den anderen Motiven im Hintergrund. **Crowd** enthält
in jeder Variante alle fünf leuchtenden Farben, mit wechselnder Rollenverteilung.
Die Themenbezeichnungen bedeuten daher nicht immer eine andere Hintergrundfarbe.

</details>

## Runde 1 – die ursprünglichen sieben Richtungen

Sieben eigenständig konstruierte Vektorentwürfe mit unterschiedlichen Bildideen,
Silhouetten und Anmutungen. Ausgangspunkt für Runde 2 sind **05 Club** und **06 Loop**.

![Runde 1: sieben ursprüngliche Entwürfe](overview.png)

| Nr. | Richtung | Idee und Stil | Dateien |
| --- | --- | --- | --- |
| 01 | **Electric L** | Geometrisches L mit Lime-Punkt auf Electric Blue. Reduziert, markenbezogen, prägnant. | [PNG](png/01-electric-l.png) · [SVG](svg/01-electric-l.svg) |
| 02 | **Streak** | Eigenständig gezeichnete Flamme, Orange–Pink auf Tiefschwarz. Warme Energie und Dranbleiben. | [PNG](png/02-streak.png) · [SVG](svg/02-streak.svg) |
| 03 | **Daily Grid** | Modulare Heatmap auf Lime; einzelne Lücken und ein blauer Heute-Haken. Direkter Bezug zum Tracker. | [PNG](png/03-daily-grid.png) · [SVG](svg/03-daily-grid.svg) |
| 04 | **Daybreak** | Orange Sonne und zwei blaue Horizontlinien auf Off-White. Ruhig, optimistisch und grafisch. | [PNG](png/04-daybreak.png) · [SVG](svg/04-daybreak.svg) |
| 05 | **Club** | Vier verbundene Kreisformen mit zentralem Freiraum auf Hot Pink. Community als kompaktes, weiches Emblem. | [PNG](png/05-club.png) · [SVG](svg/05-club.svg) |
| 06 | **Loop** | Zwei räumlich schattierte, ineinandergreifende Glieder auf Violett. Verbindung und Accountability, plastisch statt flach. | [PNG](png/06-loop.png) · [SVG](svg/06-loop.svg) |
| 07 | **Momentum** | Kantiger schwarzer Blitz auf Sunset Orange. Sportlich, direkt und besonders kontrastreich. | [PNG](png/07-momentum.png) · [SVG](svg/07-momentum.svg) |


</details>

## Dateien und Prüfung

- **124 vollständige SVG/PNG-Paare**: eine Größenanpassung aus Runde 34,
  je eine Augenausrichtung aus Runden 30–33,
  eine Kopf-Nahaufnahme aus Runde 29, ein Augenfeinschliff aus Runde 28,
  drei Einzelpferde aus Runde 27, zehn Hintergründe aus Runde 26, je ein Feinschliff
  aus Runden 21–25, zwei aus Runde 20, ein Feinschliff aus Runde 19, drei aus Runde 18,
  je ein Feinschliff aus Runden 10–17, zehn aus Runde 9,
  zehn aus Runde 8, fünf aus Runde 7 und 60 verworfene aus Runden 1–6.
  Dazu 33 Vergleichsblätter.
  Alte Exporte bleiben unverändert.
  Je Icon ein **1024 × 1024 PNG**, vollständig deckend/RGB, und ein skalierbares
  SVG mit Titel und Beschreibung. Runden 1–3 und 5–34 sind selbst konstruierte Vektorformen,
  Runde 4 verwendet die oben belegten Noto-Schriftkonturen. Alle Icon-SVGs sind
  selbstenthaltend, ohne externe Bilder, Schriftdateien oder Skripte.
- Vollflächige quadratische Hintergründe, **keine eingebrannten runden Ecken**.
  Die Rundungen in den Übersichten zeigen nur eine angenäherte Systemmaske.
- Flache Farben entsprechen der Palette; die Metall-/Plastikentwürfe ergänzen
  abgeleitete Licht- und Schattenfarben. Die Übersichten nutzen Lato mit
  Sans-Serif-Fallback; die einzelnen Icon-SVGs brauchen keine Schrift.
- Geprüft: alle Paare, SVG-Syntax/IDs/interne Referenzen, Themenabdeckung,
  PNG-Abmessungen/Deckkraft sowie Darstellung groß und als kleine Vorschau.
  Die 60-Pixel-Vorschauen sind **keine iOS-Screenshots**. Kein App-Build ausgeführt,
  weil ausschließlich Design-Dateien und Dokumentationslinks geändert wurden.
- Vor Veröffentlichung der ausgewählten Richtung: Feinschliff, native
  Homescreen-Prüfung und Ähnlichkeits-/Markenrecherche.

PNG-Exporte mit librsvg, vom Repository-Stamm aus:

```sh
for source in docs/design/app-icons/svg/*.svg docs/design/app-icons/round-*/svg/*.svg; do
  folder=$(dirname "$(dirname "$source")")
  name=$(basename "$source" .svg)
  rsvg-convert "$source" -o "$folder/png/$name.png"
done
for sheet in docs/design/app-icons/overview.svg docs/design/app-icons/round-*/*.svg; do
  rsvg-convert "$sheet" -o "${sheet%.svg}.png"
done
```
