# Invariants – Regeln, auf die man sich verlassen kann

Eine Invariante ist eine Regel, die immer gelten soll, auch wenn wir später
weitere Funktionen ergänzen. Status: Vorschläge zur gemeinsamen Bestätigung,
noch keine freigegebene technische Spezifikation.
Siehe [Planung und Interview](README.md).

## Vorgeschlagene Produktregeln

1. **Ehrlicher Fortschritt:** Ein ausgelassener Tag wird nie als erledigt
   dargestellt. Auch ein erlaubter Fehltag bleibt in der Heatmap sichtbar.
2. **Eine gemeinsame Wahrheit:** Tagesansicht, Streak und Heatmap verwenden
   dieselben gespeicherten Erfolge und dieselben Tagesregeln.
3. **Kein Doppelzählen:** Bei einer täglichen Ja/Nein-Gewohnheit zählt ein Tag
   höchstens einmal. Gilt nur, falls wir dieses einfache Modell wählen.
4. **Verlässliches Speichern:** Ein als gespeichert bestätigter Haken bleibt
   nach Schließen und Neustart erhalten. Gerätesicherung und Sync sind davon
   getrennte, noch offene Entscheidungen.
5. **Motivation statt Beschämung:** Ein Fehltag führt zu einem ermutigenden
   Wiedereinstieg, nicht zu abwertenden Texten oder erfundenen Erfolgen.
6. **Privat als Ausgangspunkt:** Persönliche Gewohnheiten werden nicht ohne
   bewusste Freigabe öffentlich oder geteilt. Keine vorsorglichen Social- oder
   Analyse-Dienste in der ersten Version.
7. **Verständliches Design:** Farbe vermittelt Energie, ist aber nicht der
   einzige Hinweis auf „erledigt“ oder „ausgelassen“. Text und Symbole bleiben
   lesbar, auch bei größerer Schrift.

## Bestätigte Sprachleitplanke

Englisch ist die erste App-Sprache, auch auf deutsch eingestellten Geräten der
DACH-Testrunde. Weitere Sprachen müssen ohne Umbau der Ansichten ergänzbar sein;
Deutsch wird erst später ausgeliefert. Die geplante native Lokalisierung steht
in der [Planung](README.md#sprache-und-markt--entschieden).

Übersetzungen betreffen App-Texte, nicht die vom Nutzer eingegebenen
Gewohnheitsnamen. Gespeicherte Daten und Fortschrittsregeln dürfen nicht von
übersetzten Anzeigetexten abhängen.

## Vor der Umsetzung entscheiden

- **Streak:** Endet sie beim ersten Fehltag, oder erst bei zwei Fehltagen
  hintereinander? „Never miss twice“ allein beantwortet das nicht.
- **Zählweise bei erlaubter Lücke:** Vorschlag: nur tatsächliche Erfolge zählen.
  Montag ✓, Dienstag – , Mittwoch ✓ ergibt dann 2, nicht 3. Zwei aufeinanderfolgende
  Fehltage setzen die Serie zurück; der nächste Erfolg startet wieder bei 1.
- **Rhythmus:** Nur tägliche Gewohnheiten oder auch ausgewählte Wochentage?
  Falls Letzteres: Welche Tage gelten überhaupt als verpasst?
- **Tagesgrenze:** Vorschlag: Kalendertag nach lokaler Zeit statt rollender
  24 Stunden. Verhalten bei Reisen/Zeitzonenwechsel vor Umsetzung festlegen.
- **Korrekturen:** Nur heute abhaken/zurücknehmen oder auch rückwirkend?
- **Heatmap:** Pro Gewohnheit oder eine Gesamtübersicht? Vorschlag: zunächst
  pro Gewohnheit; zukünftige Tage und Tage vor dem Anlegen sind keine Fehltage.
  Zeitraum und Legende vor der Umsetzung kurz festlegen.
- **Lebenszyklus:** Dürfen Gewohnheiten umbenannt, archiviert oder gelöscht
  werden, und was geschieht dann mit dem Verlauf?

## Beispiele für spätere Tests

Erst nach Bestätigung der Regeln als Soll-Verhalten verwenden:

- Mehrfaches Abhaken desselben Tages erzeugt keinen zusätzlichen Erfolg.
- Ein einzelner Fehltag und zwei Fehltage hintereinander zeigen die jeweils
  vereinbarte Wirkung auf die Serie; die Heatmap zeigt die echten Lücken.
- Eine erlaubte Korrektur aktualisiert Tagesansicht, Serie und Heatmap gemeinsam.
- Tageswechsel und Neustart verlieren keine gespeicherten Erfolge.

Es sind noch keine dieser App-Regeln implementiert oder automatisch getestet.
