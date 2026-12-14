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
4. **Offline-Tracker mit Sync (bestätigt):** Persönliche Haken und ihr
   Zurücknehmen funktionieren offline und bleiben nach Neustart erhalten.
   Änderungen werden bei wieder verfügbarer Verbindung synchronisiert;
   Wiederherstellung und Mehrgeräte-Verhalten sind noch festzulegen.
5. **Motivation statt Beschämung (bestätigt):** Ein Fehltag führt zu einem
   ermutigenden Wiedereinstieg, nicht zu abwertenden Texten oder erfundenen Erfolgen.
6. **Privat als Ausgangspunkt:** Persönliche Gewohnheiten werden nicht ohne
   bewusste Freigabe öffentlich oder geteilt. Bestätigte Challenge-Sichtbarkeit:
   Anzeigename und Challenge-Fortschritt für Mitglieder, keine persönlichen
   Gewohnheiten außerhalb der Challenge. Keine zusätzlichen Analyse-Dienste
   ohne Entscheidung.
7. **Verständliches Design:** Farbe vermittelt Energie, ist aber nicht der
   einzige Hinweis auf „erledigt“ oder „ausgelassen“. Text und Symbole bleiben
   lesbar, auch bei größerer Schrift.
8. **Nur heute ändern (bestätigt):** Haken lassen sich nur für heute setzen
   und zurücknehmen. Vergangene und zukünftige Tage sind nicht änderbar.
   Rückwirkendes Abhaken kommt später; der lokale Tracker nutzt Europe/Berlin.
9. **Konto und Datenhaltung (bestätigte Anforderungen):** Apple-Anmeldung
   und private Challenge mit Leaderboard ab Version 1. Challenge-Daten sind nur
   für deren Mitglieder zugänglich; eigene Serverdaten samt Backups/Logs bleiben
   in der EU. DSGVO-Konformität ist umzusetzen und zu prüfen, nicht durch diesen
   Plan belegt. Siehe [Konto und Datenschutz](README.md#konto-sync-und-datenschutz--entschieden).
10. **Design und Ton (bestätigt):** Minimalistisch und clean, Energie aus der
    [festgelegten Palette](README.md#gefühl-und-design--entschieden), große
    fette Sans-Serif-Zahlen, kurze belohnende Abhak-Animationen und Dark Mode
    mit leuchtenden Farben. Nicht verspielt-kindlich oder überladen; keine
    Schuld-Texte, auch nach einem Fehltag.
11. **Challenge-Wertung (bestätigt):** Gleiche tägliche Aufgaben für alle;
    ein vollständig erledigter Tag zählt genau einen Punkt. Zusätzliche
    persönliche Gewohnheiten geben keine Punkte, gleiche Punktzahl ergibt
    gleichen Rang. Fehltage führen weder zu Rauswurf noch zum Verlust früherer
    Punkte; ein Serienreset ist kein Punktereset. Siehe [Challenge-Regeln](README.md#private-challenge--regeln-bestätigt).

## Never miss twice – entschieden

**Variante B:** Ein einzelner Fehltag lässt die Serie bestehen, erhöht sie
aber nicht. Die Serie zählt nur tatsächliche Erfolge, nicht die Länge des
Kalenderzeitraums. Nach einem Erfolg ist ein weiterer einzelner Fehltag
wieder möglich; entscheidend sind zwei Fehltage direkt hintereinander.

Nach dem zweiten aufeinanderfolgenden Fehltag steht die Serie auf 0. Der
nächste Erfolg startet bei 1. Bisherige Erfolge und echte Lücken bleiben
im Kalender bzw. in der Heatmap erhalten; ein Fehltag wird nie aufgefüllt.
Die Beispiele unten gelten für eine tägliche Gewohnheit und abgeschlossene
Tage. Im lokalen Tracker gilt Europe/Berlin; heute bleibt bis Mitternacht offen.

## Bestätigte Sprachleitplanke

Englisch ist die erste App-Sprache, auch auf deutsch eingestellten Geräten der
DACH-Testrunde. Weitere Sprachen müssen ohne Umbau der Ansichten ergänzbar sein;
Deutsch wird erst später ausgeliefert. Die geplante native Lokalisierung steht
in der [Planung](README.md#sprache-und-markt--entschieden).

Übersetzungen betreffen App-Texte, nicht die vom Nutzer eingegebenen
Gewohnheitsnamen. Gespeicherte Daten und Fortschrittsregeln dürfen nicht von
übersetzten Anzeigetexten abhängen.

## Vor der Umsetzung entscheiden

- **Design:** Farbrollen/-kombinationen und Kontraste, konkrete Schriftfamilie,
  helle Darstellung und Standardmodus. Für die spätere Prüfung vorgeschlagen:
  lesbare große Schrift und eine reduzierte Animation bei „Bewegung reduzieren“.
- **Konto/Sync:** Nutzung vor Erstanmeldung, Sitzungsverhalten, Konflikte,
  Tageszuordnung bei spätem Sync, Wiederherstellung und mehrere Geräte.
- **Challenge-Details:** Auslegung der bestätigten Aufgaben, Start/Dauer, genauer
  Beitrittsablauf per privatem Link und Einladungsrechte. Ein veralteter oder
  noch nicht synchronisierter Stand darf nicht als aktuelles gemeinsames
  Ergebnis erscheinen.
- **Datenschutz:** EU-Hosting samt Backups/Logs, Dienstleister und mögliche
  Drittlandtransfers (auch Apple), Auftragsverarbeitung, Rechtsgrundlagen,
  Hinweise sowie Löschung, Auskunft/Export und Aufbewahrung klären.

- **Tagesgrenze (lokaler Schritt entschieden):** Kalendertag in Europe/Berlin,
  auch bei Reisen und Geräte-Zeitzonenwechsel; Sommerzeit folgt der Zeitzone.
- **Heatmap (lokaler Schritt):** Je Gewohnheit zwölf Montag–Sonntag-Wochen
  einschließlich der laufenden Woche. Done, Missed, In progress und Not due
  haben verschiedene Symbole/Umrisse und zugängliche Labels. Zukunft und Tage
  vor dem Anlegen sind keine Fehltage.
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
- Tageswechsel und Neustart verlieren keine gespeicherten Erfolge, auch offline.
- Ein am Montag offline gesetzter Haken lässt sich am Dienstag synchronisieren:
  spätes Übertragen ist kein nachträgliches Abhaken. Das gilt ebenso für ein
  am Montag offline erfolgtes Zurücknehmen; es darf keinen doppelten oder
  wiederhergestellten Haken erzeugen. Genaue Sync-Regeln vorab festlegen.
- Bei drei Challenge-Aufgaben ergeben zwei Haken noch 0 Tagespunkte; alle
  drei ergeben 1. Eine zusätzliche persönliche Gewohnheit erhöht die Punkte nicht.
- Zurücknehmen eines heutigen Challenge-Hakens nimmt den heutigen Tagespunkt
  zurück, falls der Tag dadurch unvollständig wird. Erneutes Abhaken kann
  wieder 1, aber nie einen zweiten Punkt für diesen Tag ergeben.
- Zwei vollständige Challenge-Tage, dann zwei Fehltage: weiterhin 2 Punkte
  und kein Rauswurf, auch wenn die Serie endet. Gleiche Punktzahlen ergeben
  denselben Rang.
- Challenge-Mitglieder sehen Anzeigenamen und Challenge-Fortschritt;
  zusätzliche persönliche Gewohnheiten bleiben unsichtbar.
- Apple-Anmeldung ordnet Änderungen dem richtigen Konto zu. Nicht geteilte
  persönliche Daten sowie private Challenges ohne Mitgliedschaft sind für andere
  Konten nicht les- oder änderbar; innerhalb der eigenen Challenge gilt die
  vereinbarte Sichtbarkeit.

Die lokalen Tages-, Serien-, Haken- und Speicherregeln sind implementiert und
mit Swift-Tests abgedeckt. Sync-, Konto- und Challenge-Regeln sind noch nicht
implementiert; native Bedienbarkeit/Barrierefreiheit bleibt auf Mac/iPhone zu prüfen.
