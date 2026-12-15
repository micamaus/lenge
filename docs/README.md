# Lenge – Produktplanung

Produktgrundlagen und bestätigte Interview-Antworten. **Freigegeben und jetzt
umgesetzt ist Schritt 1: der persönliche Offline-Tracker.** Weitere Vorschläge
sind noch keine Entscheidungen; die vollständige V1 ist noch nicht fertig.

## Aktueller Umsetzungsschritt

- Today, tägliche Gewohnheiten anlegen, heute abhaken/zurücknehmen, lokale
  Speicherung, Never-miss-twice-Serie und schreibgeschützte Heatmap je Gewohnheit.
- Englisch, feste Tagesgrenze **Europe/Berlin**, Systemschrift und Systemmodus
  (hell/dunkel). Heute zählt unerledigt noch nicht als Fehltag. Die Heatmap zeigt
  zwölf Montag–Sonntag-Wochen einschließlich der laufenden Woche; Zukunft und
  Tage vor Anlage sind nicht fällig.
- Speicherung als kleine versionierte JSON-Datei mit atomarem Schreiben statt
  SwiftData: keine Abfragen/Beziehungen oder externen Abhängigkeiten nötig.
  Speicherfehler werden angezeigt; unlesbare Daten werden nicht leer überschrieben.
- Noch kein Konto/Sync/Challenge, kein Umbenennen/Archivieren/Löschen. Apple-Konto,
  Sync und private Challenge bleiben Teil der geplanten V1, nicht dieses Schritts.
- Automatische Kernprüfungen sind auf Linux möglich. Native Build-Prüfung in
  macOS-CI; sichtbare Abnahme auf Mac/iPhone noch nötig. Anleitung im [Projekt-README](../README.md).

Die folgenden Interview-Abschnitte dokumentieren auch den früheren Planungsstand;
bei Tagesgrenze, Schrift/Systemmodus und lokalem Start gilt der obige Schritt.

**Aktueller [kompakter V1-Bauplan](V1.md):** konkrete vorgeschlagene
Challenge-Aufgaben und Regeln, textuelle Screen-Entwürfe, Empfehlungen zu
Tagesgrenze, Beitritt, Offline/Sync und Design sowie Baufolge und Abnahmefälle.
Er trennt bestätigte Vorgaben von noch freizugebenden Empfehlungen; die unten
als offen markierten Details sind dadurch noch nicht entschieden.

## Grundlagen

- [Design-Favoriten](design/favorites/README.md): **Pferdekopf, Drei-Pferde-Gruppe
  und schwarzes Einzelpferd** gespeichert, jeweils als PNG/SVG mit Vorschau und Quelle.
- [App-Icon-Entwürfe](design/app-icons/README.md): **Auge 15 % größer, danach
  gesamter Kopf 20 % größer** (Runde 34). Zentrierung, relative Augenposition,
  40° Neigung, Formen, Farben und fehlende Mähne erhalten. PNG/SVG und Vorher/Nachher;
  frühere Varianten unverändert, keine finale Freigabe oder Integration.
- [GOALS.md](GOALS.md): Nutzen, Ziele und Erfolg der ersten Version.
- [ICP.md](ICP.md): die Menschen, für die wir zuerst bauen.
- [INVARIANTS.md](INVARIANTS.md): Regeln, die das Produkt verlässlich machen.

## Aus deinem Briefing

Lenge (lenge.club) hilft beim gemeinsamen Aufbau von Gewohnheiten durch
Accountability und positive Konkurrenz. Die Basis ist ein ästhetischer
Habit-Tracker; schon die erste Version ergänzt eine private Challenge mit Leaderboard.
Das Design ist minimalistisch und clean; Energie kommt aus Farben, nicht aus
Überladung.

**Für die erste Version gewünscht:** Mehrere tägliche Gewohnheiten anlegen,
jeweils mit eigenem Ja/Nein-Haken abhaken, Streaks nach „Never miss twice“
und eine Heatmap. Dazu kommen Anmeldung mit Apple, eine private Challenge
mit Leaderboard und ein offline nutzbarer persönlicher Tracker mit Sync.

**Für später vorgemerkt:** Erweiterte Freundes- und Challenge-Funktionen,
weiterführende Statistiken und Share-Karten für TikTok/Instagram.
Ihre genaue Reihenfolge ist offen.

**Noch abzugrenzen:** Bearbeiten/Archivieren, Erinnerungen,
konkrete Challenge-Aufgaben und Zeitraum, Beitrittsablauf, Sync-Regeln
und Datenschutzumsetzung.

## Technik – einfach erklärt

| Bereich | Stand und Bedeutung |
| --- | --- |
| iPhone-App | Bereits entschieden: Swift mit SwiftUI, also Apples native Oberfläche. Das bestehende Projekt setzt iOS 17+ voraus. Android/Web gehören derzeit nicht zum vereinbarten Bauplan. |
| Speicherung | Entschieden: persönlicher Tracker funktioniert offline und synchronisiert bei wieder verfügbarer Verbindung. Der lokale Schritt speichert eine versionierte JSON-Datei; SwiftData wird derzeit nicht benötigt. Wiederherstellung und Mehrgeräte-Verhalten sind noch festzulegen. |
| Konto und Server | Anmeldung mit Apple und gemeinsamer Datenbestand ab Version 1. TypeScript mit Effect bleibt entschieden; noch kein Backend eingerichtet. Hosting ist offen und muss die EU-Datenanforderung nachweisbar erfüllen; Cloudflare Workers ist nur ein Kandidat, keine EU-Zusage. |
| Überprüfung | iOS-Build und sichtbarer App-Test benötigen einen Mac mit Xcode/iPhone-Simulator. Die aktuelle Umsetzung läuft auf Linux; Core-Tests ersetzen keine native Abnahme. |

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

Der lokale Tracker verwendet jetzt einen englischen String Catalog; Deutsch folgt später.

## Gewohnheiten zum Start – entschieden

- **Mehrere Gewohnheiten pro Tag**, jede täglich mit einem eigenen Haken:
  erledigt oder nicht erledigt. Kein einzelner Haken für den gesamten Tag.
- **Mengen zunächst nur als Ja/Nein-Ziel:** „2 Liter Wasser“ ist eine
  Gewohnheit zum Abhaken, kein Literzähler und kein Teilfortschritt.
- **Nur heute ändern:** Heutige Haken lassen sich setzen und zurücknehmen.
  Für vergangene Tage lassen sich weder Haken nachtragen noch zurücknehmen.
- **Später:** rückwirkendes Abhaken, bestimmte Wochentage und echtes
  Mengen-Tracking. Für den lokalen Tracker gilt jetzt Europe/Berlin.

Damit lassen sich mehrere tägliche Aufgaben wie bei 75 Hard als einzelne
Gewohnheiten abbilden. Eine private Challenge mit Leaderboard gehört nun zum
Erstumfang; eine automatische Prüfung der 75-Hard-Regeln ist nicht beschlossen.

## Private Challenge – Regeln bestätigt

| Punkt | Regel für die Testrunde |
| --- | --- |
| Teilnahme | Du erstellst die Pilot-Challenge und lädst deine Leute über einen privaten Link ein. |
| Aufgaben | Alle haben dieselben täglichen Challenge-Aufgaben: **30 Minuten Sport/Bewegung, 30 Minuten lesen, vor 7 Uhr aufstehen**. Zusätzliche persönliche Gewohnheiten zählen nicht ins Ranking. |
| Leaderboard | Ein vollständig erledigter Challenge-Tag gibt einen Punkt, höchstens einen pro Tag. Gleichstand bedeutet denselben Rang. |
| Fehltage | Kein Rauswurf, kein Löschen bisheriger Punkte. „Never miss twice“ bleibt die motivierende Serienregel, getrennt von der Punktesumme. |
| Sichtbarkeit | Anzeigename und Challenge-Fortschritt für Mitglieder; keine persönlichen Gewohnheiten außerhalb der Challenge. |

Beim Zurücknehmen eines heutigen Challenge-Hakens entfällt der heutige Tagespunkt,
falls dadurch nicht mehr alle Challenge-Aufgaben erledigt sind. Punkte
früherer Tage bleiben erhalten; ein Serienreset setzt die Punktesumme nicht zurück.
Start/Dauer, Tagesgrenze und genauer Beitrittsablauf sind noch festzulegen.
Empfehlungen zur Aufgabenauslegung (z. B. Zeit aufsummieren und später am
selben Tag abhaken) stehen im [V1-Bauplan](V1.md#2-konkrete-challenge-regeln). Die bestätigten Regeln sind noch keine Codefreigabe.

## Never miss twice – entschieden

**Variante B:** Ein einzelner Fehltag beendet die Serie nicht; erst zwei
Fehltage in Folge setzen sie zurück. Nur echte Erfolge erhöhen die Serie,
Lücken bleiben im Kalender sichtbar. Montag ✓, Dienstag – , Mittwoch ✓
ergibt daher 2, nicht 3. Regeln und Beispiele stehen in den
[Invarianten](INVARIANTS.md#never-miss-twice--entschieden).

Nach einem Fehltag motiviert Lenge ohne Vorwurf, wie in deinem Beispiel:
„Okay, passiert. Heute geht's weiter.“ Die App bleibt dabei Englisch;
ein englischer Textvorschlag ist „It happens. Let’s keep going today.“

## Konto, Sync und Datenschutz – entschieden

- **Anmeldung mit Apple ab Version 1**, weil die private Challenge und ihr
  Leaderboard Daten mehrerer Teilnehmender zusammenführen. Das ersetzt den
  bisherigen Vorschlag eines rein lokalen Starts ohne Konto.
- **Persönlicher Tracker offline:** Haken und Zurücknehmen bleiben ohne Netz
  möglich; Änderungen werden später bei Verbindung synchronisiert, nicht
  erst in einer späteren App-Version. Apple-Erstanmeldung benötigt Netz;
  Nutzung vor der ersten Anmeldung und das genaue Sitzungsverhalten sind offen.
- **EU-Datenhaltung und DSGVO-Konformität sind Anforderungen.** Für eigene
  Serverdaten einschließlich Backups und Logs muss die EU-Datenhaltung
  geprüft werden. Apple-Anmeldung und weitere Dienstleister sind gesondert
  auf Datenflüsse und mögliche Drittlandtransfers zu prüfen.
- **Vor Umsetzung klären:** Challenge-Details, Berechtigungen, Sync-Verhalten
  sowie Hosting und Datenschutzprozesse; siehe [offene Entscheidungen](INVARIANTS.md#vor-der-umsetzung-entscheiden).
  EU-Hosting allein belegt keine DSGVO-Konformität; bislang ist nichts davon
  implementiert oder geprüft.

## Gefühl und Design – entschieden

- **Minimalistisch und clean, vibrant und energisch.** Farbe liefert die
  Energie, nicht eine überladene Oberfläche.
- **Typografie:** Fette Sans-Serif für große Zahlen; für den lokalen Schritt ist die native
  Systemschrift gewählt.
- **Abhaken:** Knackige, kurze und belohnende Animationen.
- **Dark Mode:** Die Farben sollen leuchten, ohne die Oberfläche zu überladen.
  Der lokale Schritt folgt dem hellen/dunklen Systemmodus.
- **No-Gos:** verspielt-kindlich, überladen, Schuld-Texte. Nach einem Fehltag
  locker und motivierend, wie „Okay, passiert. Heute geht's weiter.“
  Die App startet weiterhin Englisch; der Text beschreibt den Ton.

| Farbe | Hex |
| --- | --- |
| Electric Blue | `#2F5BFF` |
| Hot Pink | `#FF3D8B` |
| Sunset Orange | `#FF7A1A` |
| Lime | `#B6F23A` |
| Violett | `#8B5CFF` |
| Off-White | `#FAFAF7` |
| Tiefschwarz | `#0E0E10` |

Konkrete Farbrollen/-kombinationen, Kontraste, helle Darstellung und
Standardmodus sind vor der Umsetzung zu klären. Die Palette ist noch kein
fertiges oder auf Lesbarkeit geprüftes Oberflächendesign.

## Schritte nach dem Interview

1. Antworten und ausführlichen Prompt abgleichen; offene Details einschließlich
   Challenge-Zeitraum, Tagesgrenze, Sync und Datenschutz entscheiden und den
   Erstumfang freigeben.
2. Ansichten für Tracker, Apple-Anmeldung und private Challenge/Leaderboard skizzieren.
3. Persönlichen Tracker mit lokalem Speichern, Abhaken und Zurücknehmen umsetzen.
4. Apple-Anmeldung, Backend, Sync und private Challenge/Leaderboard umsetzen.
5. Tages-/Streak-Regeln und Heatmap testen, ebenso Offline-Nutzung, spätes
   Synchronisieren und Zugriffsgrenzen zwischen Teilnehmenden.
6. Auf iPhone-Simulatoren und mit ersten Testpersonen prüfen.

Der freigegebene lokale Tracker ersetzt den Startbildschirm „Halomika“;
die weiteren V1-Schritte benötigen ihre jeweiligen Betriebs-/Datenentscheidungen.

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
7. **Konto und Daten – beantwortet:** Apple-Anmeldung, private Challenge mit
   Leaderboard ab Version 1. Persönlicher Tracker offline mit späterem Sync;
   EU-Datenhaltung und DSGVO-Konformität als zu erfüllende Anforderungen.
8. **Gefühl und Design – beantwortet:** Minimalistisch/clean, Energie aus der
   festgelegten Farbpalette, große fette Sans-Serif-Zahlen, kurze belohnende
   Abhak-Animationen und leuchtender Dark Mode. Nicht verspielt-kindlich,
   überladen oder vorwurfsvoll; nach Fehltagen locker und motivierend.

Weitere Entscheidungen – etwa Erinnerungen und konkrete Challenge-Details –
klären wir vor der betroffenen Umsetzung. Bezahlversion und öffentlicher Start
bleiben außen vor; die Freigabe des lokalen Trackers gilt nicht automatisch für weitere Schritte.
