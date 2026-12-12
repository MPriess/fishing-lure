# 029 – Knackquappe

![Vorschau](preview.png)
![Draufsicht Schwanzrahmen: die beiden stabilen Lagen des vorgespannten Streifens](mechanik.png)

## Konzept
Eine Kaulquappe mit **schnappendem Schwanz**. Der Schwanz ist ein dünner TPU-Streifen, der in einem starren Rahmen zwischen zwei Klemmen eingespannt ist. Die Klemmen stehen **näher beieinander, als der Streifen lang ist** (d/L = 0,9). Der Streifen knickt deshalb zur einen oder zur anderen Seite aus und ist **bistabil**, ähnlich einem Knackfrosch-Blech.

In der Anströmung bleibt so ein Streifen nicht ruhig. Oberhalb einer kritischen Geschwindigkeit **schlägt er von selbst periodisch von einer Seite auf die andere durch**. Strömungsmechanisch ist das gut belegt als *strömungsinduziertes periodisches Durchschlagen* (Kim et al., J. Fluid Mech. 913, A52, 2021).

**Für den Köder bedeutet das:**

- **Schlag – Pause – Schlag:** Jeder Durchschlag ist eine schnelle Schwanzbewegung mit Druckstoß (Seitenlinie!) und Lichtblitz. Dazwischen hängt der Streifen kurz in seiner Lage. Kaulquappen und Fischbrut schwimmen genauso, mit Schlag und Gleiten statt einem gleichmäßigen Wedeln, wie es Gummischwänze zeigen.
- **Geschwindigkeitsschwelle:** Unter der Schwelle läuft der Köder ruhig mit gebogenem Schwanz. Darüber setzt das Schnappen ein, umso schneller, je schneller man kurbelt. Ein kurzer Spurt bringt also eine Serie von Schlägen.
- **Abstimmbar:** Drei Streifenstärken setzen die Schwelle, ohne dass man den Rahmen neu drucken muss.

## Was ist neu?
- **Kernidee:** Ein vorgespannter, bistabiler Schwanzstreifen in einem Klemmrahmen. Er nutzt das strömungsinduzierte Durchschlagen als Antrieb der Köderaktion: ruckartige Einzelschläge mit Geschwindigkeitsschwelle statt eines frei schwingenden Schwanzes.
- **Abgrenzung:**
  - Paddle-, Curly- und Flatterschwänze schwingen kontinuierlich und harmonisch.
  - Bistabile Schwänze kennt man aus der Robotik (Fischroboter mit Doppelmulden-Schwanz, [Clemson 2024](https://par.nsf.gov/servlets/purl/10553759)). Dort werden sie aber von einem Motor getrieben, nicht von der Strömung.
  - Die Strömungsforschung ([Kim et al. 2021](https://www.cambridge.org/core/journals/journal-of-fluid-mechanics/article/flowinduced-periodic-snapthrough-dynamics/2455883516B123F25845A3A0CA110197), [Mahravan et al. 2023](https://arxiv.org/abs/2309.00137)) zielt auf Energiegewinnung und Wirbelerzeugung.
  - Einen Köder mit diesem Prinzip habe ich nicht gefunden.
- **Recherche:**
  - „fishing lure bistable buckled tail snaps side to side in flow“: nur Robotik und Grundlagenforschung.
- **Verworfen in dieser Runde:**
  - Wirbelring-Köder (Staudruck-Kanal mit Düse am Schwanz): Physikalisch verworfen. Ein reiner Staudruck-Kanal stößt das Wasser höchstens mit Ködergeschwindigkeit aus. Im ruhenden Wasser entsteht dadurch keine Scherung und kein Ring. Mit Pumpe wäre es möglich, schnurbetätigte Pumpen gibt es aber schon ([US 4,267,658](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/4267658), [US 4,676,020](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/4676020), [US 7,788,841](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/7788841)).

## Physik in Zahlen
**Knickform:** freie Länge L = 33,3 mm, Klemmabstand d = 30 mm. Die Auslenkung in der Mitte ist a = (2/π)·√(L·(L−d)) ≈ **6,7 mm** zu jeder Seite.

**Steifigkeit der Streifen** (TPU 95A, E ≈ 26 MPa, Höhe 9 mm):

| Streifen | EI | Schnappkraft (≈ 100·EI·a/L³, grobe Schätzung) | geschätzte Schwelle |
|---|---|---|---|
| 0,6 mm | 4,2 N·mm² | ≈ 0,08 N | ≈ 0,65 m/s |
| 0,8 mm | 10 N·mm² | ≈ 0,18 N | ≈ 1,0 m/s |
| 1,0 mm | 19,5 N·mm² | ≈ 0,35 N | ≈ 1,4 m/s |

Die Schwelle folgt aus ½ρU²·C·A ≥ Schnappkraft, mit Streifenfläche A ≈ 3 cm² und C ≈ 1,2 (gewölbte Platte). Das ist nur die Größenordnung. Laut Kim et al. sinkt die kritische Geschwindigkeit, wenn d/L steigt (weniger Vorspannung). Mit `ratio` lässt sie sich also zusätzlich feinstellen.

Die Axialkraft im Rahmen ist die Eulerlast: ≤ 0,7 N bei 1,0 mm TPU. Die PETG-Holme 3 × 2 mm nehmen das als Zug problemlos auf.

**Gewicht:**

- Kopf (PLA) 4,8 g, Stahlkugel Ø6 0,9 g, Rahmen (PETG) 1,2 g, Streifen 0,3 g, Draht und Drilling Gr. 8 0,6 g.
- Gesamt **≈ 7,7 g** bei 5,5 ml Verdrängung, also ≈ 2,3 g Abtrieb: langsam sinkend.

## Steckbrief
| | |
|---|---|
| Kategorie | Kaulquappe (Schwanzköder mit Schnappschwanz) |
| Zielfisch | Barsch, Hecht, Döbel, Forelle, Black Bass (Frühjahr/Laichzeit der Amphibien) |
| Länge | 82 mm (Kopf 34 mm) |
| Gewicht | ≈ 7,7 g, langsam sinkend |
| Aktionsprinzip | Strömungsinduziertes periodisches Durchschlagen eines vorgespannten, bistabilen Schwanzstreifens: Schlag–Pause-Schwimmen mit Geschwindigkeitsschwelle |
| Führung | Absinken lassen, dann kurze schnelle Kurbelspurts (Serie von Schnapp-Schlägen) im Wechsel mit Pausen. Alternativ in die Strömung halten. |

## Druckeinstellungen
- **Kopfhälften:** PLA, mit der Teilungsfläche aufs Bett, 100 % Infill.
- **Rahmen:** PETG, flach (wie exportiert), ohne Stützen. Die Streifenschlitze werden als schmale Spalten überbrückt.
- **Streifen:** TPU 95A flach gedruckt, 0,2 mm Schicht (3, 4 bzw. 5 Lagen), 100 % Infill, Linien in Längsrichtung.

## Teile & Montage
| Datei | Material | Anzahl |
|---|---|---|
| `stl/029-knackquappe-right.stl` | PLA | 1 |
| `stl/029-knackquappe-left.stl` | PLA | 1 |
| `stl/029-knackquappe-frame.stl` | PETG | 1 |
| `stl/029-knackquappe-strip060.stl` | TPU 95A | 1 (Schwelle ≈ 0,65 m/s) |
| `stl/029-knackquappe-strip080.stl` | TPU 95A | 1 (≈ 1,0 m/s) |
| `stl/029-knackquappe-strip100.stl` | TPU 95A | 1 (≈ 1,4 m/s) |

Zusätzlich nötig:

- 1 Stahlkugel Ø6;
- Edelstahldraht Ø1,2 mm (≈ 40 mm) für Nasen- und Bauchöse;
- 2 Stücke 1,75-mm-Filament als Passstifte;
- Drilling Gr. 8;
- Epoxid und Sekundenkleber (für TPU mit Primer).

Montage:

1. Kugel und Draht in eine Kopfhälfte legen. Die **Zunge des Rahmens** in den Schacht stecken, Stifte setzen und die Hälften samt Zunge verkleben.
2. Streifen biegen und beide Enden in die Klemmschlitze schieben, je 3 mm tief. Mit Sekundenkleber fixieren, dünnere Streifen dabei mit Kleber unterfüttern.
3. **Test:** Den Streifen mit dem Finger auf die andere Seite drücken. Er muss deutlich knacken und in der neuen Lage bleiben. Danach im Wasser zügig ziehen, der Schwanz muss hörbar und sichtbar hin und her schlagen.

## Parameter
| Parameter | Bedeutung | Standard |
|---|---|---|
| `ratio` | d/L, Vorspannung (höher = weniger Vorspannung, niedrigere Schwelle, kleinere Auslenkung) | 0,90 |
| `d` | Klemmabstand | 30 mm |
| `h` | Streifenhöhe | 9 mm |
| `strip_t` | Streifenstärke | 0,6 / 0,8 / 1,0 mm |
| `ball` | Kopfballast | Ø6 Stahl |

**Geprüft:**

- Alle sechs STLs sind wasserdicht und bestehen aus je einem Körper.
- Wände im Kopf ≥ 1 mm. Die engsten Stellen liegen nur an den gewollten Austritten (Nasenöse, Zungenschacht).
- Der Streifen hat in beiden Knicklagen freien Raum (±6,7 mm) im Rahmen.

## Ideen für Varianten
- Zwei Streifen übereinander mit verschiedener Vorspannung: unregelmäßiger Doppelrhythmus.
- Schnappstreifen als Rückenflosse eines Twitchbaits.
- Streifen mit Glitter-TPU für maximalen Blitz beim Umschlagen.

*Lizenz: CC BY-SA 4.0*
