# 071 – Kurbler

![Kurbler](preview.png)

> **Claim:** „Kurbeln – und der Schwanz zittert. Garantiert.“

## Konzept

Ein Winter-Barsch-Swimbait, dessen Schwanz beim Einholen **zwangsgeführt zittert**. Er ist nicht nur angeströmt und hofft auf eine Schwingung, er wird angetrieben:

1. Ein dreiflügliger **Nasenpropeller** läuft beim Einholen als Turbine frei mit.
2. Er dreht eine durchgehende, gedruckte **Welle (Ø 1,8 mm)** in Lagerbohrungen des Körpers.
3. Am Heck sitzt auf der Welle eine Kurbelwange mit **Kugelkopf (Exzentrizität 0,6 mm)**. Er läuft in einer Kurbelschleife des Schwanzes.
4. Der Schwanz sitzt auf einer senkrechten Gelenkachse und wird bei jeder Umdrehung einmal links und einmal rechts herumgeführt, **±9°**. Die Flossenspitze schlägt dabei ±2,3 mm.

Die Zitterfrequenz ist die Propellerdrehzahl: **≈ 4,6 Hz bei 0,10 m/s, 7 Hz bei 0,15 m/s, 12 Hz bei 0,25 m/s**. Der Ausschlag bleibt dabei immer gleich, nur das Tempo des Zitterns folgt dem Einholen.

**Warum er im Winter beim Barsch funktioniert:**
- **Arbeitet im Schneckentempo:** Er beginnt schon ab ≈ 0,05 m/s zu zittern, also bei Einholtempi, bei denen ein Gummifisch-Schaufelschwanz noch steif bleibt. Im 2–8 °C kalten Wasser jagen Barsche nur langsame Beute.
- **Gleichmäßiger, feiner Reiz:** Der Ausschlag ist fest (±9°), nur die Frequenz folgt dem Tempo. So entsteht ein kleines, nervöses Schwanzzittern wie bei einem langsam schwimmenden Kleinfisch, ohne wildes Schlagen.
- **Seitenlinie im Dunkeln:** 4–12 Hz liegt im Bereich, den die Seitenlinie des Barschs gut wahrnimmt. Unter Eis und in 4–10 m Tiefe zählt das mehr als Farbe.
- **Tief und kontrolliert:** 16,5 g bei 8,9 gf unter Wasser. Mit dem Kupfer-Unterteil ist er rollstabil und kippt auch durch das Propeller-Gegenmoment nur 0,2–2°.

## Was ist neu?

- **Kernidee:** **Formschlüssiger Kurbeltrieb vom Nasenpropeller zur Schwanzflosse**, vollständig gedruckt: Welle, Kurbelwange mit Kugelkopf, Kurbelschleife, Gelenkstift. Der Schwanz zittert mit festem Ausschlag und tempoabhängiger Frequenz, ohne Strömungsinstabilität, ohne Feder und ohne Mindesttempo-Fenster.
- **Abgrenzung:**
  - Propellerköder drehen nur den Propeller.
  - *Gummischaufelschwänze* schlagen erst ab einem Mindesttempo und frei.
  - Im Katalog: 037 Schrittmacher macht 90°-Schritte über ein Malteserkreuz, 051 Leierkasten steuert Brustflossen über eine Stiftwalze, 001 nutzt einen Unwucht-Propeller zur Autorotation im Fall.
  - Ein kontinuierlicher Kurbeltrieb, der den Schwanz mit jeder Umdrehung einmal hin und her führt, ist im Katalog neu.
  - Markt-Check ohne Online-Recherche (Nutzervorgabe), aus Fachwissen: Einen Kunstköder mit propellergetriebener Kurbel zum Schwanz kenne ich nicht.
- **Verworfene Vorstufe:** Zuerst war ein innerer Unwucht-Läufer geplant („Summer“). Die Rechnung ergab wegen der Wasser-Zusatzmasse (≈ 18 g) nur 20–40 µm Körperzittern. Das ist nicht sichtbar, deshalb kam der Kurbeltrieb.

## Physik in Zahlen

Rechnung: [`kurbler.py`](kurbler.py). Massen und Schwerpunkte stammen aus den STLs. Der Propeller ist als Blattelement-Turbine mit Plattenpolaren modelliert. Das Lastmoment des Schwanzes setzt sich zusammen aus quasistationärer Anstellung und Querströmung je Streifen (Fläche aus dem STL-Schnitt), Trägheit mit Zusatzmasse, Kurbelschleifen-Kinematik und Lagerreibung.

![Mechanik](mechanik.png)

| Größe | Wert |
|---|---|
| Masse / Volumen / Unterwassergewicht | 16,5 g (Kupfer-Unterteil 10,8, PETG-Oberteil 4,2) / 7,5 ml / 8,9 gf |
| Rollstabilität (Auftriebspunkt über Schwerpunkt) | +1,8 mm |
| Hängelage an der Rückenöse | 2° kopfunter (Wirkpunkt x 2,4, Öse x 3,0) |
| Kurbel | e = 0,6 mm, Hebel 3,0 mm → ±11,5°, mit 0,12 mm Spiel **±9,2°** |
| Schwanzfläche / Schwerpunktabstand | 89 mm² / 7,6 mm |
| Zittern bei 0,10 / 0,15 / 0,20 / 0,25 m/s | 4,6 / 7,2 / 9,7 / 12,3 Hz (Freilauf ohne Last: 11 / 17 / 22 / 28 Hz) |
| Lastmoment mittel / Spitze bei 0,15 m/s | 2,1 / 3,9 µN·m (Antrieb im Stillstand 2,7 µN·m) |
| Anlauf | ab ≈ 0,05 m/s |
| Gegenrollen durch das Propellermoment | 0,4° (0,10 m/s) … 2,1° (0,25 m/s) |

**Festigkeit:** Die Zuglinie Rückenöse → Hakenöse läuft durch **zwei PETG-Rückgratplatten** (je 1,2 mm, bei y = ±1,6…2,8 mm, links und rechts an der Welle vorbei, flach gedruckt). Doppelösen: 2 Platten × 2 Stege × 1,3 × 1,2 mm² × 45 MPa ≈ **280 N**, Steg ≈ 345 N. Welle, Schwanz und Propeller liegen nicht im Kraftweg.

## Steckbrief

| | |
|---|---|
| Kategorie | Winter-Barsch / Swimbait (Zitterschwanz) |
| Zielfisch | Barsch (Winter, 3–10 m) |
| Länge / Höhe / Breite | ≈ 70 mm mit Propeller und Schwanz / 20 mm Körper (31 mm mit Ösen) / 13 mm (Propeller Ø 17) |
| Gewicht (berechnet) | 16,5 g ohne Haken, sinkend (8,9 gf) |
| Verhalten | Zittert ab ≈ 0,05 m/s; 4–12 Hz bei 0,1–0,25 m/s; in der Pause sinkt er waagerecht (Wirkpunkt unter der Öse) |
| Technik | Langsames Einholen knapp über Grund, Faulenzen mit Schleichphasen, vom Boot und vom Ufer |

## Druckeinstellungen

| Teil | Material | Einstellungen |
|---|---|---|
| `lower_right`, `lower_left` | Kupfer-PLA | Innenfläche aufs Bett, 0,12 mm, 100 % |
| `upper_right`, `upper_left` | PETG (oliv / dunkeloliv / perlweiß) | Innenfläche aufs Bett, 0,12 mm, 100 % |
| `spine` (2×) | PETG | flach, 0,2 mm, 100 % |
| `shaft` | PETG | liegend, 0,1 mm, langsam (Ø 1,8 mm, 52 mm lang), Kugelkopf oben |
| `prop` | PETG | Nabe stehend, **organische Stützen unter den Blättern** (Blattspitzen fast in der Drehebene, das geht nicht stützenfrei) |
| `tail_half` (2×) | PETG | flach, 0,12 mm |
| `pin`, `eye` (2×) | PETG | liegend bzw. flach, 0,12 mm |

## Teile & Montage

Stückliste: 13 gedruckte Teile (2 Ober- und 2 Unterteile, 2 Rückgratplatten, Welle, Propeller, 2 Schwanzhälften, Gelenkstift, 2 Augen) · 1 Sprengring Gr. 3 · Drilling Gr. 12 oder Einzelhaken Gr. 6–8 (schonend: Widerhaken andrücken) · 2K-Epoxid.

1. **Schwanz:** Die beiden Schwanzhälften um den Kugelkopf der Welle legen (Kugel in der Kurbelschleife) und verkleben. Kein Kleber an die Kugel. Die Welle muss sich in der Schleife frei drehen.
2. **Unterteile:** Die Rückgratplatten in ihre Taschen legen. Die Welle in die Lagerrinne eines Kupfer-Unterteils legen, dabei sitzt das Schwanz-Gelenkauge zwischen den Laschen. Gelenkstift von unten durch Laschen und Gelenkauge stecken.
3. **Schließen:** Zweites Unterteil, dann beide PETG-Oberteile aufsetzen und alle Fugen dünn verkleben. Die Lagerbohrung der Welle und der Kurbelraum müssen klebstofffrei bleiben, sonst klemmt die Welle.
4. **Propeller:** Auf das vordere Wellenende stecken und mit einem Tropfen Sekundenkleber sichern. Hinter der Nabe 0,3 mm Spiel zur Nase lassen.
5. **Probelauf:** In der Badewanne langsam durchziehen. Der Schwanz muss ab Schritttempo zittern. Läuft er zäh, Welle und Bohrung nachpolieren.
6. Augen einkleben. Haken mit Sprengring an die Bauch-Doppelöse, Schnur mit Snap an die Rücken-Doppelöse.

## Parameter zum Anpassen

`071-kurbler.scad`:
- `ec`: Exzentrizität. Mehr ergibt mehr Ausschlag, braucht aber mehr Moment und dreht langsamer.
- `xbk`: Lage des Kugelkopfs, Hebel zur Gelenkachse.
- `gy`: Spiel in der Schleife (Ausschlagverlust).
- `Rp`, `Pp`, `nb`: Propellerradius, Steigung, Flügelzahl. Kleinere Steigung zittert schneller, braucht aber mehr Tempo.
- `rs`: Wellenradius (Reibmoment).
- `xe`, `xh`: Ösenlage. `prof`, `outl()`: Körperform.

**Geprüft:**
- Alle 11 STLs sind wasserdicht und einteilig (Rückgrat und Schwanzhälfte je 2× drucken).
- **Kollisionsfrei über eine volle Umdrehung** (0°, 30°, 45°, 60°, 90°, 120°, 135°, 150°, 180°, 225°, 270°, 315°): Welle–Körper, Welle–Rückgrat, Schwanz–Körper (beide Seiten), Schwanz–Stift jeweils 0 mm³. Der Kugelkopf liegt in der Schleife an (Antriebskontakt).
- Ober- und Unterteil, Rückgrat und Körper, Propeller und Welle überschneiden sich nicht.

## Design & Vermarktung

- **Claim:** „Kurbeln – und der Schwanz zittert. Garantiert.“
- **USPs:**
  1. **Zittert schon im Schneckentempo** (ab ≈ 5 cm/s), wenn Gummischwänze noch stillhalten.
  2. **Immer gleicher Ausschlag:** Der Schwanz ist mechanisch geführt und kann nicht überschlagen oder ausbrechen.
  3. **Sichtbare Technik:** Propeller vorn, Kurbel hinten, Doppelösen. Ein Hingucker im Regal, im Glas sofort vorführbar.
- **Farbvarianten:** ![Farben](farben.png)
  - *Barschling*: PETG oliv, Kupfer-Unterteil, oranges Rückgrat, Schwanz creme, Propeller orange
  - *Nachtschatten*: PETG dunkeloliv, Kupfer oliv patiniert, Schwanz und Propeller Chartreuse
  - *Ukelei*: PETG perlweiß, helles Kupfer, Schwanz und Propeller pink
- **Zielgruppe:** Barschangler, die im Winter langsam und grundnah fischen, und Technikfans.

## Offene Punkte

- **Spitzenmoment über dem Anlaufmoment:** Bei 0,15 m/s liegt das Spitzenlastmoment (3,9 µN·m) über dem Moment des stehenden Propellers (2,7 µN·m). Im Lauf trägt die Drehträgheit von Propeller und mitlaufendem Wasser über diese Stelle. Wie zuverlässig er aus dem Stillstand in ungünstiger Kurbelstellung anläuft, ist ungetestet.
- **Reibwerte** (PETG auf Kupfer-PLA nass, μ = 0,25) und die Blattpolare sind geschätzt. Die Frequenzen können ±30 % abweichen.
- **Sand und Algen** in Lager und Kurbelraum bremsen. Nach jedem Angeltag spülen.
- **Schnurdrall:** Das Propeller-Gegenmoment rollt den Köder 1–2°, die Schnur bleibt drallfrei. Ein Wirbel ist trotzdem sinnvoll.
- Wassertest und Fischreaktion ungetestet.

## Ideen für Varianten

- **Doppelkurbel:** zweite Kurbel für Brustflossen, 90° versetzt.
- **Größere Exzentrizität** (`ec` 0,9) für ein deutliches Schwanzschlagen bei 0,2–0,3 m/s im Frühjahr.
- **Kurbler-Mini** mit 50 mm für Eis-Swimbait-Führung.

*Lizenz: CC BY-SA 4.0*
