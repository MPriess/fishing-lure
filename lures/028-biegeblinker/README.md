# 028 – Biegeblinker

![Vorschau](preview.png)
![Seitenansicht: Ruhelage (grau) und abgeflachte Zunge bei schneller Führung (blau, Schätzung)](mechanik.png)

## Konzept
Ein Löffelblinker, der sich **selbst an die Führungsgeschwindigkeit anpasst**. Das Grundproblem jedes Blinkers: Er ist für ein Tempo gebaut. Zu langsam geführt läuft er tot, zu schnell **überdreht** er, rotiert und verdrallt die Schnur.

Beim Biegeblinker ist die vordere Hälfte steif. Die hintere Hälfte ist eine **dünne, stark vorgekrümmte Biegezunge** von nur 0,45 mm.

- **Langsam:** Die Zunge behält ihre tiefe Krümmung. Der Blinker taumelt weit und träge, ideal für langsames Einholen und Absinken.
- **Schnell:** Der Staudruck wächst mit v². Er biegt die Zunge zunehmend flach, und die wirksame Krümmung sinkt bei 2 m/s auf rund ein Viertel. Die Krümmung ist der Motor der Taumelbewegung, deshalb bleibt die Aktion ein Taumeln statt in Rotation umzuschlagen.

Das ist passive **aeroelastische Anpassung** (wie bei adaptiven Flügeln), angewendet auf einen Blinker. Gedruckt wird er **hochkant**: Die Krümmung liegt in der Druckebene, und die Zunge ist eine einzelne Wandbahn. Die Biegespannung läuft dadurch entlang der Bahnen und nicht über die Schichtgrenzen.

## Was ist neu?
- **Kernidee:** Eine Blinkerkrümmung, die über eine vorgekrümmte Biegezunge vom Staudruck geregelt wird. Daraus folgen geschwindigkeitskompensierte Aktion und Überdrehschutz ohne Ballast- oder Formkompromiss.
- **Abgrenzung:**
  - [US 4,713,906](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/4713906) erreicht tempounabhängiges Taumeln über ein festes Konvex/Konkav-Verhältnis.
  - [US 5,009,023](https://patents.google.com/patent/US5009023) verhindert Rotation bei hohem Tempo durch ein schweres, breites Heck.
  - [US 5,412,901](https://patents.google.com/patent/US5412901) hat einen *von Hand* verbiegbaren Körper.
  - Ein Blinker, dessen Krümmung sich *im Lauf* mit dem Tempo ändert, war nicht zu finden.
- **Recherche:**
  - „spoon lure flexible body curvature changes with retrieve speed“ und „flexible tail flap bends under water pressure prevents spinning“: nur starre Lösungen.
- **Verworfen in dieser Runde:**
  - Frosch mit schnurbetätigten Schnappbeinen: Schnurgetriebene Beine gibt es ([US 5,088,227](https://patents.google.com/patent/US5088227), [US 2,867,933](https://patents.google.com/patent/US2867933), [US 8,156,682](https://patents.google.com/patent/US8156682)).
  - Induktions-Spinner (rotierender Magnet erzeugt ein E-Feld für Elektrorezeptoren): [US 10,856,533](https://patents.google.com/patent/US10856533), [US 11,229,192](https://patents.google.com/patent/US11229192).

## Physik in Zahlen
**Zunge:** 28 mm lang, 20 mm breit, PETG (E ≈ 2,1 GPa). Vorkrümmung R = 60 mm, die Spitze steht 6,5 mm unter der Tangente am Zungenansatz.

| Tempo | Druck auf die Zunge (Cp ≈ 0,5) | Durchbiegung 0,45 mm | Durchbiegung 0,60 mm |
|---|---|---|---|
| 0,5 m/s | 63 Pa | 0,3 mm | 0,1 mm |
| 1,0 m/s | 250 Pa | 1,2 mm | 0,5 mm |
| 1,5 m/s | 560 Pa | 2,7 mm | 1,1 mm |
| 2,0 m/s | 1000 Pa | **4,8 mm** (≈ 75 % gestreckt) | 2,0 mm |
| 3,0 m/s | 2250 Pa | – | **4,6 mm** |

Gerechnet als Kragbalken unter Streckenlast, δ = qL⁴/(8EI). Das ist eine Schätzung, weil sich die Druckverteilung mit der Form ändert.

**Flattergrenze** (Fahne mit fester Vorderkante, Steifigkeitszahl K = EI/(ρU²L³b) < 0,1): oberhalb ≈ 3,2 m/s (0,45) bzw. ≈ 4,9 m/s (0,60). Im üblichen Angeltempo flattert die Zunge also nicht. Die 0,45er Zunge beginnt erst bei Vollgas-Schleppen zusätzlich zu vibrieren.

**Gewicht:**

- PETG ≈ 2,6 g plus Stahl-Zylinderstift Ø6 × 18 (4,0 g) ergibt **≈ 6,6 g**.
- Mit Wolframstift sind es ≈ 10 g.

## Steckbrief
| | |
|---|---|
| Kategorie | Blinker (Hybrid: Kopfgewicht + Biegezunge) |
| Zielfisch | Forelle, Barsch, Rapfen, Meerforelle; Schleppen auf Seeforelle und Hecht |
| Länge | 67 mm (inkl. Öse), Breite 20 mm |
| Gewicht | ≈ 6,6 g (Stahl) / ≈ 10 g (Wolfram) |
| Aktionsprinzip | Staudruck streckt eine vorgekrümmte Biegezunge: geschwindigkeitskompensierte Taumelbewegung, überdrehsicher |
| Führung | Werfen und Einholen von sehr langsam bis sehr schnell, Absinken lassen, Schleppen. Das Tempo darf man frei variieren. |

## Druckeinstellungen
- **Hochkant drucken**, also so, wie die STL liegt: Breite = Druckhöhe, Kopfwulst steht senkrecht.
- PETG, 0,4er Düse, 0,2 mm Schicht, **Linienbreite 0,45 mm** (Arachne bzw. „dünne Wände drucken“ aktivieren).
- Der Kopfbereich wird mit 100 % Infill gedruckt, die Zunge ist automatisch eine einzelne Bahn.
- Für die 0,60er Zunge: 2 Bahnen à 0,3 mm oder 0,6er Düse.
- Brim 5 mm, weil das Teil schmal ist.

## Teile & Montage
| Datei | Material | Wofür |
|---|---|---|
| `stl/028-biegeblinker-flap045.stl` | PETG | Werfen/Einholen 0,3–2 m/s |
| `stl/028-biegeblinker-flap060.stl` | PETG | Schleppen und schnelles Einholen 0,8–3 m/s |

Zusätzlich nötig:

- Zylinderstift Ø6 × 18 aus Stahl (DIN 6325) oder Wolfram, mit Epoxid eingeklebt;
- 2 Sprengringe;
- Wirbel an der Nasenöse;
- Drilling Gr. 8–10 an der Hakenöse am Schwanzpolster.

Lackieren nur dünn, sonst wird die Zunge steifer. Am besten Folie oder Nagellack.

## Parameter
| Parameter | Bedeutung | Standard |
|---|---|---|
| `flap_t` | Zungendicke (kleiner = weicher, früher flach) | 0,45 / 0,60 mm |
| `R2` | Vorkrümmung der Zunge (kleiner = mehr Taumeln langsam) | 60 mm |
| `R1` | Krümmung des steifen Vorderteils | 150 mm |
| `x_hinge`, `x_end` | Zungenansatz, Länge | 28 / 56 mm |
| `W` | Breite | 20 mm |

**Geprüft:** Beide STLs sind wasserdicht und bestehen aus je einem Körper.

## Ideen für Varianten
- Gewölbte Zunge (Querwölbung), die erst ab einer Schwelle durchschnappt: ein Blinker, der bei Tempo X schlagartig die Aktion wechselt.
- Zwei Zungen hintereinander mit verschiedenen Dicken für zweistufige Anpassung.

*Lizenz: CC BY-SA 4.0*
