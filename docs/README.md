# Lenge – Produktplanung

Arbeitsentwurf für unser Interview, keine Freigabe zur App-Entwicklung.
Dein ausführlicher Funktionsprompt steht noch aus. Neue Antworten werden hier
und in den Grundlagen ergänzt; Vorschläge sind noch keine Entscheidungen.

## Grundlagen

- [GOALS.md](GOALS.md): Nutzen, Ziele und Erfolg der ersten Version.
- [ICP.md](ICP.md): die Menschen, für die wir zuerst bauen.
- [INVARIANTS.md](INVARIANTS.md): Regeln, die das Produkt verlässlich machen.

## Aus deinem Briefing

Lenge (lenge.club) hilft beim gemeinsamen Aufbau von Gewohnheiten durch
Accountability und positive Konkurrenz. Die Basis ist ein ästhetischer
Habit-Tracker; das spätere Herzstück sind Challenges mit Freunden und Rankings.
Das Design soll minimalistisch sein, mit vibranten, energischen Farben.

**Für die erste Version gewünscht:** Mehrere tägliche Gewohnheiten anlegen,
jeweils mit eigenem Ja/Nein-Haken abhaken, Streaks nach „Never miss twice“
und eine Heatmap.

**Für später vorgemerkt, nicht Teil dieses ersten Bauplans:** Challenges,
Freundesfunktionen, Rankings, weiterführende Statistiken und Share-Karten für
TikTok/Instagram. Ihre genaue Reihenfolge ist offen.

**Noch abzugrenzen:** Bearbeiten/Archivieren, Erinnerungen, Tagesgrenze,
Konto/Sync und Datenschutz.

## Technik – einfach erklärt

| Bereich | Stand und Bedeutung |
| --- | --- |
| iPhone-App | Bereits entschieden: Swift mit SwiftUI, also Apples native Oberfläche. Das bestehende Projekt setzt iOS 17+ voraus. Android/Web gehören derzeit nicht zum vereinbarten Bauplan. |
| Speicherung | Vorschlag: zunächst offline auf dem iPhone, ohne Konto und Sync. SwiftData wäre dafür Apples eingebauter Speicher. Erst nach Zustimmung festlegen; Wiederherstellung bei Geräteverlust ist damit noch nicht zugesagt. |
| Späterer Server | Bereits entschieden: TypeScript mit Effect. Für die neue Tracker-Version ist noch kein Backend eingerichtet. Hosting ist offen; Cloudflare Workers ist nur ein Kandidat. |
| Überprüfung | iOS-Build und sichtbarer App-Test benötigen einen Mac mit Xcode/iPhone-Simulator. Diese Planungsrunde läuft auf Linux und ändert nur Dokumentation. |

## Sprache und Markt – entschieden

- **App-Sprache zuerst Englisch**, auch für die private Testrunde mit deinen
  Leuten in Deutschland/DACH. Ausgangspunkt ist die internationale,
  englischsprachige Challenge-Community rund um 75 Hard und Project 50.
- **Deutsch folgt als zweite Sprache später.** Weitere Sprachen sollen leicht
  ergänzbar sein; jetzt weder deutsche Übersetzung noch eigene Sprachauswahl.
- **Von Anfang an lokalisierbar bauen.** Für die spätere SwiftUI-Umsetzung sind
  Apples String Catalogs (`.xcstrings`) mit Englisch als Ausgangs- und
  Rückfallsprache vorgesehen. Texte, Platzhalter und Pluralformen gehören in
  die Lokalisierung, nicht als zusammengesetzte Satzfragmente in die Ansichten.
  Datums- und Zahlenformate verwenden Apples Formatierung statt fester Muster.

Das ist eine Leitplanke für die spätere Umsetzung, keine Freigabe zum Ausbau
über den bestehenden Startbildschirm hinaus.

## Gewohnheiten zum Start – entschieden

- **Mehrere Gewohnheiten pro Tag**, jede täglich mit einem eigenen Haken:
  erledigt oder nicht erledigt. Kein einzelner Haken für den gesamten Tag.
- **Mengen zunächst nur als Ja/Nein-Ziel:** „2 Liter Wasser“ ist eine
  Gewohnheit zum Abhaken, kein Literzähler und kein Teilfortschritt.
- **Nur heute ändern:** Heutige Haken lassen sich setzen und zurücknehmen.
  Für vergangene Tage lassen sich weder Haken nachtragen noch zurücknehmen.
- **Später:** rückwirkendes Abhaken, bestimmte Wochentage und echtes
  Mengen-Tracking. Die genaue Tagesgrenze bleibt noch festzulegen.

Damit lassen sich mehrere tägliche Aufgaben wie bei 75 Hard als einzelne
Gewohnheiten abbilden. Das bedeutet noch keine eigene Challenge-Funktion oder
automatische Prüfung der 75-Hard-Regeln.

## Never miss twice – entschieden

**Variante B:** Ein einzelner Fehltag beendet die Serie nicht; erst zwei
Fehltage in Folge setzen sie zurück. Nur echte Erfolge erhöhen die Serie,
Lücken bleiben im Kalender sichtbar. Montag ✓, Dienstag – , Mittwoch ✓
ergibt daher 2, nicht 3. Regeln und Beispiele stehen in den
[Invarianten](INVARIANTS.md#never-miss-twice--entschieden).

Nach einem Fehltag motiviert Lenge ohne Vorwurf, wie in deinem Beispiel:
„Okay, passiert. Heute geht's weiter.“ Die App bleibt dabei Englisch;
ein englischer Textvorschlag ist „It happens. Let’s keep going today.“

## Schritte nach dem Interview

1. Antworten und ausführlichen Prompt abgleichen; offene Regeln entscheiden und
   den kleinen ersten Umfang gemeinsam freigeben.
2. Die Ansichten für „Heute“, Anlegen und Verlauf/Heatmap kurz skizzieren.
3. Gewohnheiten anlegen, speichern und abhaken umsetzen.
4. Die vereinbarten Tages-/Streak-Regeln und die Heatmap umsetzen und testen.
5. Auf einem iPhone-Simulator prüfen und mit ersten Testpersonen ausprobieren.

Der aktuelle App-Stand ist weiterhin nur der bereits angelegte Startbildschirm
„Halomika“. Das Interview ist keine Freigabe, darüber hinaus Code zu schreiben.

## Interview – acht Antworten in Alltagssprache genügen

1. **Erste Nutzer:** Wer wären deine ersten 10–20 Nutzer? Beschreibe eine
   typische Person, ihre bisherige Lösung und eine konkrete Gewohnheit.
2. **Erfolg und Start – beantwortet:** Kostenlose private Testrunde mit 10–20
   Leuten, idealerweise gemeinsamer Januar-Start. Nach zwei Wochen Dranbleiben,
   eigenständige Nutzung, Teilen und Nutzen prüfen; Messschwellen noch offen.
   Bezahlversion und öffentlicher Start bleiben außen vor. Siehe [Ziele](GOALS.md).
3. **Sprache und Markt – beantwortet:** App zuerst Englisch für die internationale
   Challenge-Community; private Testrunde in DACH, Deutsch als zweite Sprache später.
4. **Gewohnheiten – beantwortet:** Mehrere tägliche Gewohnheiten, je ein
   Ja/Nein-Haken. Auch „2 Liter Wasser“ wird nur abgehakt; bestimmte Wochentage
   und echtes Mengen-Tracking folgen später.
5. **Never miss twice – beantwortet:** Variante B. Ein Fehltag ist erlaubt,
   zwei in Folge beenden die Serie. Nur echte Erfolge zählen, die Lücke
   bleibt sichtbar. Nach einem Fehltag ermutigen statt Vorwürfe machen.
6. **Korrekturen – beantwortet:** Nur heute abhaken und heutige Haken
   zurücknehmen. Rückwirkendes Abhaken kommt später.
7. **Daten:** Ist ein Start ohne Konto, nur auf diesem iPhone, für dich okay,
   oder brauchst du sofort Sicherung/Wiederherstellung oder mehrere Geräte?
8. **Gefühl:** Nenne ein bis zwei visuelle Vorbilder oder Wunschfarben und
   weitere No-Gos für Ton oder Design. Ermutigung nach einem Fehltag ist bestätigt.

Weitere Entscheidungen – etwa Bezahlmodell, Erinnerungen und soziale
Sichtbarkeit – sammeln wir nach deinen Antworten und vor der jeweils
betroffenen Umsetzung. Wir planen dafür jetzt noch keine Systeme.
