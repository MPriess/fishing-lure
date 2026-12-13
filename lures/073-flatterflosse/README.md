# 073 – Flatterflosse

![Flatterflosse](preview.png)

> **Claim:** „Keine Feder, kein Motor – der Schwanz flattert von selbst.“

## Konzept

Ein Winter-Barsch-Swimbait mit einem **federlosen Zwei-Glied-Flatterschwanz**:

- Am Körper hängt über **Gelenk 1** ein kurzer Stiel (5,5 mm), daran über **Gelenk 2** eine Fächerflosse. Beide Gelenke sind senkrechte, gedruckte Stifte. Es gibt keine Federn.
- Die Anströmung wirkt auf beide Glieder als **Folgekraft**. Eine einzelne frei drehbare Flosse ist stabil, sie stellt sich in den Strom. Eine Zwei-Glied-Kette unter Folgekraft wird dagegen **flatterinstabil**. Das ist der Mechanismus von Zieglers Doppelpendel.
- Die hintere Flossenhälfte ist ein **Kupfersaum** (0,19 g, 5,2 mm hinter Gelenk 2). Masse hinter der Drehachse ist im Flugzeugbau der Grund, Ruder mit Gewichten auszugleichen, damit sie nicht flattern. Hier passiert bewusst das Gegenteil: Der Kupfersaum verstärkt die Anfachung **≈ 2,4-fach**.
- Der Ausschlag wächst, bis der Stiel an die Anschläge (±30°) klickt. Daraus entsteht ein **stabiler Grenzzyklus**: Flosse ±37°, Flossenspitze ±7 mm, **3,7 Hz bei 0,15 m/s, 6,5 Hz bei 0,25 m/s**.

**Warum er im Winter beim Barsch funktioniert:**
- **Selbsterregt:** Der Schwanz holt sich die Energie aus der Anströmung. Er flattert schon bei gemächlichem Einholen deutlich und braucht keinen Rutenschlag.
- **Klick und Flattern:** Bei jedem Schlag tickt der Stiel leise an den Anschlag. Für die Seitenlinie ist das ein rhythmischer Druckpuls plus Klickgeräusch, beides gut wahrnehmbar unter Eis und in trübem Winterwasser.
- **Frequenz folgt dem Tempo:** langsam geführt langsam, schneller geführt schneller. Wie ein lebendes Fischchen, nie hektisch.
- **Kupfersaum als Blitz:** Der glänzende Rand schlägt bei jedem Zyklus von Seite zu Seite und blitzt.
- 16,8 g, 9,2 gf unter Wasser. Das Kupfer-Unterteil hält ihn rollstabil, er hängt waagerecht.

## Was ist neu?

- **Kernidee:** **Folgekraft-Flattern einer federlosen Gelenkkette**, verstärkt durch Masse hinter der Flossenachse (umgekehrter Massenausgleich) und begrenzt durch Anschläge zu einem festen Grenzzyklus.
- **Abgrenzung:**
  - *Gelenk-Swimbaits* schlagen durch die Körperbewegung, die das Einholen erzwingt.
  - 029 Knackquappe hat einen bistabilen TPU-Streifen, der durchschlägt.
  - 032 Galopper ist ein Galoppier-Prisma an TPU-Feder.
  - 045 Schuppenfahne ist eine biegeschlaffe Kettenhemd-Fahne aus 37 Gliedern, flattert ohne Mindestzug, aber ohne Folgekraft-Mechanismus.
  - 072 Wirbelwedel ist ein *eingliedriger* freier Schwanz, fremderregt durch Wirbel.
  - Neu ist die zweigliedrige, starre Kette mit gezielter Massenunwucht und definierten Anschlägen.
  - Markt-Check ohne Online-Recherche (Nutzervorgabe), aus Fachwissen: Einen Köder, der Flattern über Massenunwucht hinter einer Gelenkachse gezielt anfacht, kenne ich nicht.

## Physik in Zahlen

Rechnung: [`flatterflosse.py`](flatterflosse.py). Massen und Schwerpunkte stammen aus den STLs. Die Kette wird in Streifen aus den STL-Schnitten zerlegt (Stiel, PETG-Flosse, Kupfersaum). Die Normalkraft ist quasistationär (Anstellung plus Querströmung, C_Lα aus der Streckung), dazu kommen die Zusatzmasse je Streifen und verteilte Massen. Daraus folgen die lineare Stabilität (Eigenwerte, proportional zu U) und der nichtlineare Grenzzyklus mit Anschlagstößen (Stoßzahl 0,3).

![Mechanik](mechanik.png)

| Größe | Wert |
|---|---|
| Masse / Unterwassergewicht | 16,8 g (Kupfer-Unterteil 11,1, Stiel 0,10, Flosse 0,03, Kupfersaum 0,19) / 9,2 gf |
| Rollstabilität / Hängelage | +1,72 mm / 0,3° |
| Flosse | 53 mm², davon Kupfersaum 46 mm² |
| Lineare Anfachung (je m/s Tempo) | **+11,4 1/s** mit Kupfersaum, +4,8 1/s mit PETG-Saum (> 0 = flattert) |
| Grenzzyklus 0,15 / 0,20 / 0,25 m/s | **3,7 / 5,2 / 6,5 Hz**, Stiel ±29° (Anschlag 30°), Flosse ±37°, Spitze ±6,9 mm |
| 0,10 m/s | Ausschlag wächst langsamer (±27° nach 3 s), Frequenz ≈ 2,5 Hz |
| Anschläge (Kollisionsprüfung) | Stiel ≈ ±30° (frei bis 26°, Kontakt bei 32°), Flosse ≈ ±42° relativ (Kontaktbeginn 40°) |

**Festigkeit:** Rückenöse → Hakenöse in einem durchgehenden PETG-Rückgrat (3,0 mm, flach gedruckt). Ösenränder 1,3 mm × 3 mm × 2 → **≈ 350 N**. Die Schwanzkette liegt nicht im Kraftweg.

## Steckbrief

| | |
|---|---|
| Kategorie | Winter-Barsch / Swimbait (Zitterschwanz) |
| Zielfisch | Barsch (Winter, 3–10 m) |
| Länge / Höhe / Breite | ≈ 68 mm / 20 mm Körper, Flosse 17 mm (31 mm mit Ösen) / 13 mm |
| Gewicht (berechnet) | 16,8 g ohne Haken, sinkend (9,2 gf) |
| Verhalten | Flattert selbsterregt ab ≈ 0,1 m/s mit Anschlag-Klick; 3,7–6,5 Hz bei 0,15–0,25 m/s; sinkt waagerecht |
| Technik | Langsames, gleichmäßiges Einholen grundnah, Schleppen, Faulenzen mit Schleichphasen |

## Druckeinstellungen

| Teil | Material | Einstellungen |
|---|---|---|
| `lower_right`, `lower_left` | Kupfer-PLA | Innenfläche aufs Bett, 0,12 mm, 100 % |
| `upper_right`, `upper_left` | PETG | Innenfläche aufs Bett, 0,12 mm, 100 % |
| `spine` | PETG | flach, 0,2 mm, 100 % |
| `stalk` | PETG | stehend, 0,1 mm, langsam (kleine Überhänge an den Laschen ≤ 3 mm) |
| `fin_half` (2×) | PETG (creme / Chartreuse / rosa) | flach, 0,1 mm |
| `rim` | Kupfer-PLA | flach, 0,1 mm, 100 % |
| `pin` (2×), `eye` (2×) | PETG | liegend bzw. flach, 0,1 mm |

Stützen: keine.

## Teile & Montage

Stückliste: 13 gedruckte Teile (2 Ober- und 2 Unterteile, Rückgrat, Stiel, 2 Flossenhälften, Kupfersaum, 2 Stifte, 2 Augen) · 1 Sprengring Gr. 3 · Drilling Gr. 12 oder Einzelhaken Gr. 6–8 (Widerhaken andrücken für schonendes Lösen) · 2K-Epoxid, Sekundenkleber.

1. **Flosse:** Die Feder des Kupfersaums zwischen die beiden Flossenhälften legen und alles bündig verkleben. Die Stiftbohrung bleibt frei.
2. **Gelenk 2:** Das Flossenauge zwischen die Laschen des Stiels setzen und Stift 2 durchstecken. Die Stiftenden mit einem Tropfen Sekundenkleber sichern, **nur an den Laschen**.
3. **Körper:** Rückgrat in ein Kupfer-Unterteil legen. Das Stielauge zwischen die Kragenlaschen setzen und Stift 1 von unten durchstecken. Zweites Unterteil, dann die Oberteile aufkleben. Kragen und Krallen klebstofffrei halten.
4. **Gängigkeit prüfen:** Stiel und Flosse müssen bis zu den Anschlägen frei fallen. Hakt etwas, die Augen mit einem Bohrer Ø 1,3 nachreiben.
5. Augen einkleben, Haken an die Bauchöse, Schnur mit Snap an die Rückenöse.
6. **Probe:** In der Badewanne gleichmäßig durchziehen. Nach ein bis zwei Schlägen schaukelt sich der Schwanz auf und tickt an die Anschläge.

## Parameter zum Anpassen

`073-flatterflosse.scad`:
- `L1`: Gelenkabstand (Stiellänge). Kürzer heißt schneller.
- `cf`, `Hf`: Flossentiefe und -höhe.
- `xcut`: Trennlinie zum Kupfersaum. Kleiner heißt mehr Kupfer und mehr Anfachung.
- `st1`, `st2`: Anschlagwinkel (Ausschlag des Grenzzyklus).
- `rk`, `rpn`: Gelenkaugen und Stifte. `xe`, `xh`: Ösen.

**Geprüft:**
- Alle 10 STLs sind wasserdicht, einteilig und liegen flach auf. Flossenhälfte, Stift und Auge je 2× drucken.
- **Kollisionsfrei** im ganzen Arbeitsbereich (Stiel 0, ±26°, Flosse 0, ±40° relativ und kombiniert): Stiel–Körper, Flosse–Körper, Flosse–Stiel, Saum–Stiel, Saum–Körper jeweils 0 mm³. Erst die Anschläge berühren sich (Stiel ab ≈ 30°, Flosse ab ≈ 40–42°).
- Rückgrat gegen Körper: 0 mm³.

## Design & Vermarktung

- **Claim:** „Keine Feder, kein Motor – der Schwanz flattert von selbst.“
- **USPs:**
  1. **Flattert von selbst**, sobald er eingeholt wird, mit hörbarem Klick bei jedem Schlag.
  2. **Kupfersaum:** Blitzt bei jedem Schlag und ist zugleich der „Motor“ der Instabilität.
  3. **Keine Verschleißteile:** keine Feder, kein Gummi, nur zwei Stifte.
- **Farbvarianten:** ![Farben](farben.png)
  - *Kupfersaum*: PETG blaugrau, Kupfer-Unterteil, Flosse creme mit Kupfersaum
  - *Moorbarsch*: PETG dunkeloliv, Kupfer oliv patiniert, Chartreuse-Flosse
  - *Rosenschwanz*: PETG silbergrau, helles Kupfer, rosa Flosse
- **Zielgruppe:** Barschangler, die im Winter einen Swimbait für sehr langsames, gleichmäßiges Einholen suchen. Ein Technikköder zum Vorführen.

## Offene Punkte

- **Quasistationäres Modell:** Instationäre Effekte (Wirbelablösung an der Flosse, Theodorsen-Verzögerung) sind nicht enthalten. Sie können die Anfachung erhöhen oder senken. Ob der Schwanz bei 0,10 m/s anschwingt, muss der Wassertest zeigen.
- **Stoßzahl am Anschlag** (0,3) und Gelenkreibung sind geschätzt. Viel Reibung kann das Anschwingen bei sehr kleinem Tempo verhindern.
- **Kleine Bauteile:** Stifte Ø 1,2 mm und Augen r 1,7 mm sind die Grenze für FDM-Genauigkeit. Ersatzstifte mitdrucken.
- **Krautanfälligkeit:** Zwei Gelenke sammeln eher Fäden und Algen.
- Wassertest und Fischreaktion ungetestet.

## Ideen für Varianten

- **Drei-Glied-Kette** für eine wellenförmige, aalartige Bewegung.
- **Massenausgleich zum Umstecken:** Kupfersaum vorn oder hinten einsetzbar, um „ruhig“ und „flatternd“ umzuschalten.
- **Brustflossen-Flatterer** nach demselben Prinzip.

*Lizenz: CC BY-SA 4.0*
