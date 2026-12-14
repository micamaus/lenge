# Invariants – Regeln, auf die man sich verlassen kann

Eine Invariante ist eine Regel, die immer gelten soll, auch wenn wir später
weitere Funktionen ergänzen. Status: teils bestätigte Leitplanken, teils
Vorschläge; noch keine freigegebene technische Gesamtspezifikation.
Siehe [Planung und Interview](README.md).

## Produktregeln

Vorschläge, sofern nicht ausdrücklich als bestätigt markiert.

1. **Ehrlicher Fortschritt (bestätigt):** Ein ausgelassener Tag wird nie als
   erledigt dargestellt. Auch ein erlaubter Fehltag bleibt in der Heatmap sichtbar.
2. **Eine gemeinsame Wahrheit:** Tagesansicht, Streak und Heatmap verwenden
   dieselben gespeicherten Erfolge und dieselben Tagesregeln.
3. **Ein Haken je Gewohnheit und Tag (bestätigt):** Mehrere tägliche
   Gewohnheiten haben jeweils einen eigenen Ja/Nein-Status. Ein Haken erledigt
   keine andere Gewohnheit; erneutes Abhaken zählt nicht zusätzlich.
   Auch Mengen-Ziele werden zunächst nur als erledigt oder nicht erfasst.
4. **Verlässliches Speichern:** Ein als gespeichert bestätigter Haken bleibt
   nach Schließen und Neustart erhalten. Gerätesicherung und Sync sind davon
   getrennte, noch offene Entscheidungen.
5. **Motivation statt Beschämung (bestätigt):** Ein Fehltag führt zu einem
   ermutigenden Wiedereinstieg, nicht zu abwertenden Texten oder erfundenen Erfolgen.
6. **Privat als Ausgangspunkt:** Persönliche Gewohnheiten werden nicht ohne
   bewusste Freigabe öffentlich oder geteilt. Keine vorsorglichen Social- oder
   Analyse-Dienste in der ersten Version.
7. **Verständliches Design:** Farbe vermittelt Energie, ist aber nicht der
   einzige Hinweis auf „erledigt“ oder „ausgelassen“. Text und Symbole bleiben
   lesbar, auch bei größerer Schrift.
8. **Nur heute ändern (bestätigt):** Haken lassen sich nur für heute setzen
   und zurücknehmen. Vergangene und zukünftige Tage sind nicht änderbar.
   Rückwirkendes Abhaken kommt später; die genaue Tagesgrenze bleibt offen.

## Never miss twice – entschieden

**Variante B:** Ein einzelner Fehltag lässt die Serie bestehen, erhöht sie
aber nicht. Die Serie zählt nur tatsächliche Erfolge, nicht die Länge des
Kalenderzeitraums. Nach einem Erfolg ist ein weiterer einzelner Fehltag
wieder möglich; entscheidend sind zwei Fehltage direkt hintereinander.

Nach dem zweiten aufeinanderfolgenden Fehltag steht die Serie auf 0. Der
nächste Erfolg startet bei 1. Bisherige Erfolge und echte Lücken bleiben
im Kalender bzw. in der Heatmap erhalten; ein Fehltag wird nie aufgefüllt.
Die Beispiele unten gelten für eine tägliche Gewohnheit und abgeschlossene
Tage; die genaue Tagesgrenze ist weiterhin offen.

## Bestätigte Sprachleitplanke

Englisch ist die erste App-Sprache, auch auf deutsch eingestellten Geräten der
DACH-Testrunde. Weitere Sprachen müssen ohne Umbau der Ansichten ergänzbar sein;
Deutsch wird erst später ausgeliefert. Die geplante native Lokalisierung steht
in der [Planung](README.md#sprache-und-markt--entschieden).

Übersetzungen betreffen App-Texte, nicht die vom Nutzer eingegebenen
Gewohnheitsnamen. Gespeicherte Daten und Fortschrittsregeln dürfen nicht von
übersetzten Anzeigetexten abhängen.

## Vor der Umsetzung entscheiden

- **Tagesgrenze:** Vorschlag: Kalendertag nach lokaler Zeit statt rollender
  24 Stunden. Verhalten bei Reisen/Zeitzonenwechsel vor Umsetzung festlegen.
- **Heatmap:** Pro Gewohnheit oder eine Gesamtübersicht? Vorschlag: zunächst
  pro Gewohnheit; zukünftige Tage und Tage vor dem Anlegen sind keine Fehltage.
  Zeitraum und Legende vor der Umsetzung kurz festlegen.
- **Lebenszyklus:** Dürfen Gewohnheiten umbenannt, archiviert oder gelöscht
  werden, und was geschieht dann mit dem Verlauf?

## Beispiele für spätere Tests

Für bestätigte Regeln als Soll-Verhalten verwenden, offene Regeln erst nach
Bestätigung:

- Mehrere Gewohnheiten desselben Tages lassen sich unabhängig abhaken;
  der Haken einer Gewohnheit verändert die anderen nicht.
- Einen heutigen Haken setzen, zurücknehmen und erneut setzen zählt
  höchstens als ein Erfolg dieser Gewohnheit für heute.
- „2 Liter Wasser“ hat nur den Status erledigt/nicht erledigt, keinen Mengenwert
  oder Teilfortschritt.
- Montag ✓, Dienstag –: Serie bleibt 1; mit Mittwoch ✓ wird sie 2, nicht 3.
  Der Dienstag bleibt im Kalender sichtbar ausgelassen.
- Montag ✓, Dienstag – , Mittwoch –: Serie 0; Donnerstag ✓ startet bei 1.
  Die frühere Erledigung und beide Lücken bleiben sichtbar.
- Montag ✓, Dienstag – , Mittwoch ✓, Donnerstag – , Freitag ✓: Serie 3.
  Zwei getrennte einzelne Fehltage beenden sie nicht.
- Nach einem Fehltag erscheint eine ermutigende Nachricht ohne Vorwurf;
  sie behauptet weder eine Erledigung noch einen höheren Serienstand.
- Ein heutiger Haken lässt sich zurücknehmen: Heute ist wieder nicht erledigt;
  Tagesansicht, Serie und Heatmap spiegeln diesen Status gemeinsam wider.
- Für vergangene Tage lassen sich weder Haken nachtragen noch zurücknehmen;
  auch für zukünftige Tage lässt sich kein Haken setzen.
- Tageswechsel und Neustart verlieren keine gespeicherten Erfolge.

Es sind noch keine dieser App-Regeln implementiert oder automatisch getestet.
