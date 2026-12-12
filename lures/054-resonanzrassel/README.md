# 054 – Resonanzrassel

![Vorschau](preview.png)

*Crankbait mit zwei abgestimmten Kugelbahnen im Bauch: Er klopft nur in zwei Tempofenstern.*

## Konzept

Gewöhnliche Rasseln klappern bei jedem Tempo, weil die Kugeln lose in einer Kammer liegen. Die **Resonanzrassel** hat stattdessen zwei **abgestimmte Kugelbahnen**:

- Jede Bahn ist ein **quer liegender Kreisbogen** in einer geschlossenen, trockenen Kammer. Die Kugel darin ist ein rollendes Pendel mit eigener Frequenz f0 = √(5g / 7l) / 2π, wobei l der Abstand ihrer Mitte zum Bahnmittelpunkt ist.
- Der Köder wobbelt (rollt) beim Einholen mit einer Frequenz, die etwa proportional zum Tempo ist: f ≈ k_f · U, Annahme ≈ 6 Hz bei 1 m/s.
- **Weit unter der Resonanz** bleibt die Kugel in der Bahnmitte und läuft mit. **Weit darüber** bleibt sie praktisch stehen, während der Köder um sie herum rollt. In beiden Fällen bleibt der Ausschlag unter dem Anschlag (±28°) und der Köder ist **still**.
- **Nur nahe der Resonanz** schaukelt sich die Kugel auf und schlägt bei jedem Wobbel an beide Bahnenden: ein **Klopfen im Takt des Wobbelns**.
- **Bahn A** (Stahlkugel Ø8, R ≈ 14 mm) klopft **dumpf um 0,6–0,85 m/s**. **Bahn B** (Ø6, R ≈ 7 mm) klopft **hell um 1,0–1,25 m/s**.
- **Langsamer als 0,55 m/s, zwischen 0,9 und 1,0 m/s und schneller als 1,3 m/s läuft der Köder lautlos.**

**Wozu?**
- Der Angler wählt mit dem **Tempo** zwischen drei Klangbildern: still, dumpf und hell. Der Köder muss dafür nicht gewechselt werden.
- Bei Stop-and-Go klickt der Köder nur in den Beschleunigungs- und Abbremsphasen, wenn er ein Fenster durchläuft: kurze „Rufe“ statt Dauerrasseln.
- Die Fenster werden über die Bahnradien vor dem Druck auf das eigene Gewässer und den eigenen Führungsstil abgestimmt (Parameter `U_A`, `U_B`).

![Querschnitte](mechanik.png)

*Querschnitte von vorn: links Bahn A (Ø8), rechts Bahn B (Ø6); die Kugeln in Mittellage und blass am Anschlag. Der schwarze Punkt ist der Bahnmittelpunkt.*

## Was ist neu?

**Kernidee:** Eine **Rassel als abgestimmter Resonator (Pendel-Tilger mit Anschlägen)**. Die Kugel klopft nur, wenn die Wobbelfrequenz ihre Eigenfrequenz trifft. Zwei verschieden abgestimmte Bahnen ergeben zwei getrennte, hörbar unterschiedliche Tempofenster. Der Klang wird so zur Funktion des Einholtempos.

**Abgrenzung (Markt-Check):**
- Rasselkammern zielen darauf, **bei jedem Tempo** zu klappern. [US7827730](https://patents.google.com/patent/US7827730) wählt die Kammerkrümmung ausdrücklich so, dass die Kugeln „unabhängig von Tempo und Bahn“ klappern. Klemmende Kugeln gelten dort als Fehler ([US8601737](https://patents.google.com/patent/US8601737)).
- [US6155000](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/6155000) nutzt einen geneigten Kammerboden für Rasseln bei Rucken und Beschleunigung, nicht abgestimmt auf ein Tempo. Weitere Rasselkonzepte: [US4791750](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/4791750), [US5524379](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/5524379), [US5926995](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/5926995).
- Ein Pendel im Köder ([US5189825](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/5189825)) schwingt einen Haken, nicht als abgestimmter Resonator. Schwingungstilger kennt man aus Bauwerken, in Ködern wurde keiner gefunden.
- Im Katalog erzeugen 033 Stimmzunge und 036 Blasenglocke Töne mit fester Tonhöhe. Ihre Frequenz hängt nicht von einem Tempofenster ab, und sie verstummen nicht oberhalb davon.

**Verworfen in dieser Runde:**
- Thermostat-Köder (Wachs/Bimetall stellt die Aktion nach Wassertemperatur): [US3974590](https://patents.google.com/patent/US3974590), [US3796000](https://patents.google.com/patent/US3796000), [US3973349](https://patents.google.com/patent/US3973349A/en), [US4079539](https://patents.google.com/patent/US4079539A/en).
- Lochsirene (Propeller unterbricht Wasserstrahl): [US4135323](https://patents.google.com/patent/US4135323).
- Venturi-Luftansaugung für Blasenspur: [US5915945](https://patents.google.com/patent/US5915945).
- Galvanisches Feld für Welse (zwei Metalle): [US7240453](https://patents.google.com/patent/US7240453), [US4970808](https://patents.google.com/patent/US4970808).
- Gleitring-Schnuröse auf Drahtbügel (Zickzack): ähnliche Lösungen am Markt ([US5119581](https://patents.google.com/patent/US5119581), [US4640040](https://patents.google.com/patent/US4640040)).
- Wellenkörper mit innerer Schraubennocke: zu nah am Kurbelwellen-Gliederkörper ([US4055018](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/4055018)).
- Wobbel-Tilger, der das Wobbeln bei einem Tempo auslöscht: Die nötige Kugelmasse (> 10 g Wolfram) wäre zu groß.

## Physik in Zahlen

Rechnung in `tempofenster.py` (Lagrange-Modell der rollenden Kugel mit Anschlägen, Stoßzahl 0,45, Dämpfung ζ = 0,06), Diagramm `tempofenster.png`.

| Größe | Bahn A | Bahn B |
|---|---|---|
| Kugel | Stahl Ø8 (2,1 g) | Stahl Ø6 (0,9 g) |
| Pendellänge l / Bahnradius R | 10,1 / 14,1 mm | 4,1 / 7,1 mm |
| Eigenfrequenz | 4,2 Hz | 6,6 Hz |
| Bahnmitte über Rollachse | 4 mm | 0,5 mm |
| Klopf-Fenster (Simulation) | **0,6–0,85 m/s**, 2–10 Schläge/s | **1,0–1,25 m/s**, 4–14 Schläge/s |
| Außerhalb | Kugelausschlag ≤ 21° (Anschlag 28°) → still | ≤ 26° → still |

Allgemein: l = 5g / (7 (2π k_f U)²). Ein Tempo von 0,5 m/s bräuchte l ≈ 20 mm (zu groß für den Körper), 1,4 m/s nur l ≈ 2,5 mm.

| Weitere Größen | Wert |
|---|---|
| Annahmen | Wobbeln = Rollen ±12° bei f = 6 Hz · U; Seitenschwanken vernachlässigt (kann die Anregung je nach Phase stärken oder schwächen) |
| Masse | Körper PLA 35 % ≈ 20 g + Kugeln 3 g + Draht 0,6 g + 2 Drillinge #6 mit Ringen ≈ 2 g → **≈ 25 g** |
| Verdrängung | ≈ 31 ml → **schwimmt, ≈ +5 g** (Schätzung); die Kugeln liegen tief und wirken als Kiel |
| Maße | Körper 85 × 23 × 26 mm, mit Schaufel und Schwanz ≈ 108 mm |

![Tempofenster](tempofenster.png)

## Steckbrief

- **Kategorie:** Crankbait (Floating Diver, ≈ 1,5–2,5 m)
- **Zielfisch:** Barsch, Schwarzbarsch, Zander, Hecht
- **Führung:** Tempo bestimmt den Klang. Langsam = still (scheue Fische, klares Wasser), mittel = dumpfes Klopfen, schnell = helles Klopfen; Stop-and-Go = kurze Klopfserien beim Anziehen.
- **Gewicht:** ≈ 25 g

## Druckeinstellungen

| Teil | Lage | Schicht | Infill | Hinweis |
|---|---|---|---|---|
| `054-resonanzrassel-body_right.stl` / `-body_left.stl` | Schnittfläche unten | 0,16 mm | 35 %, 3 Wände | ohne Stützen; die Kugelbahnen sind Halbrinnen in der Schnittfläche. Glatte Bahnoberfläche ist wichtig (keine Naht in der Bahn: „Naht hinten“). |

Material PLA oder PETG. Härtere Bahnwand = lauterer Klick.

## Teile & Montage

Zusätzlich: Stahlkugel Ø8 und Ø6 (Kugellager-Kugeln, rostfrei), 2 Stücke 1,75-mm-Filament als Passstifte, 0,8-mm-Edelstahldraht, Sekundenkleber oder 2K-Epoxid, 2 Sprengringe + Drillinge #6.

1. **Draht biegen:** Schnuröse vorn → Bauchöse (x = 20) in einem Stück, dazu der Stummel für das hintere Bauchauge (x = −22). Beide liegen in der Teilungsebene.
2. **Bahnen prüfen:** Kugel in jede Halbrinne legen und kippen: Sie muss frei und ohne Rattern rollen. Ggf. mit 600er-Papier glätten.
3. Drahtgestell einlegen, Kugeln in ihre Bahnen (Ø8 vorn, Ø6 hinten), Passstifte setzen.
4. **Hälften dicht verkleben**, damit die Kammern trocken bleiben. Wasser in der Bahn dämpft die Kugel und verschiebt die Fenster.
5. Lackieren, Klarlack.
6. Haken an Sprengringen an Bauchöse und hinterem Bauchauge. **Einzelhaken-Option:** zwei Einzelhaken mit Spitze nach oben.
7. **Abstimmen:** Den Köder im klaren Wasser neben dem Steg in verschiedenen Tempi führen, die Wobbelfrequenz per Handy-Zeitlupe zählen und mit `k_f` im Modell vergleichen. Bei Abweichung `k_f` anpassen und neu drucken.

## Parameter

| Parameter | Standard | Wirkung |
|---|---|---|
| `U_A` / `U_B` | 0,70 / 1,10 m/s | Mitte der beiden Tempofenster → Bahnradius wird berechnet |
| `k_f` | 6,0 Hz pro m/s | Wobbelfrequenz des Körpers; am eigenen Druck messen |
| `trA`, `trB` | [x, Ø, l, zc, ±28°] | Lage, Kugel, Bahnmitte, Anschlagwinkel (größer = schmaleres Fenster, leiser) |
| `clr` | 0,3 mm | Spiel der Kugel in der Rinne |
| `part` | `all` | `all`, `cut`, `sec`, `body_right`, `body_left` |

**Geprüft:** Beide STL wasserdicht, je 1 Körper. Wandstärke an Bahnen, Draht und Stiften ≥ 1,2 mm (außer den Drahtaustritten und bündigen Stiften). Bahnkammern allseitig geschlossen.

## Offene Punkte

- Die Wobbelfrequenz (6 Hz bei 1 m/s) ist ein Faustwert. Sie hängt von Schaufel, Körperform und Schwerpunkt ab und muss am gedruckten Köder gemessen werden. Die Fenster verschieben sich proportional.
- Seitenschwanken und Gieren regen die Kugel zusätzlich an. Je nach Phase werden die Fenster breiter oder schmaler.
- Die Rückwirkung der Kugeln auf das Wobbeln (Tilgereffekt) ist im Modell nicht enthalten. Sie könnte das Wobbeln im Fenster etwas dämpfen.
- Wie gut Fische zwischen „dumpf“, „hell“ und „still“ unterscheiden und ob das mehr Bisse bringt, ist ungetestet.

## Ideen für Varianten

- **Ein-Fenster-Version** nur mit Bahn A für langsames Kurbeln: still beim Absinken und Anlaufen, Klopfen erst im „Fangtempo“.
- Wolframkugel in Bahn A (dreimal schwerer): lauter, und die Kugel wirkt stärker als Tilger auf das Wobbeln.
- Austauschbare Bahn-Kassetten mit Schraubdeckel für die Abstimmung am Wasser.
- Längs liegende Bahn für Jerkbaits: Die Kugel klopft nur bei einer bestimmten Ruckfrequenz.

*Lizenz: CC BY-SA 4.0*
