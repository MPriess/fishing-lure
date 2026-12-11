# 014 – Flettnerkopf

![Vorschau](preview.png)

## Konzept
Ein **Seitenläufer**, der beim geraden Einholen von selbst **zur Seite ausschert**: unter Stege, unter überhängende Büsche, an die Schilfkante. Den Weg bahnt ihm ein senkrechter **Savonius-Rotor** vor dem Fischkörper, der zwischen zwei Endscheiben sitzt, so wie bei einem Flettner-Rotorschiff.
1. Die Anströmung treibt den Rotor von selbst an. Er braucht keinen Propeller und keine Feder.
2. Der drehende Rotor reißt das Wasser auf einer Seite mit. Dort strömt es schneller, und der Druck sinkt (**Magnus-Effekt**). Es entsteht eine Querkraft.
3. Der Fischkörper dahinter wirkt wie eine **Windfahne** und hält die Ausrichtung. Gezogen wird vor dem Rotor auf Rotormitte, deshalb kippt die Querkraft den Köder nicht.

Ergebnis: Wird vom Ufer aus parallel zur Kante eingeholt, läuft der Köder **≈ 30° seitlich versetzt** und gerät in Bereiche, die man nicht anwerfen kann. Zusätzlich blinkt und brummt der Rotor mit **300–1000 U/min**.

**Rotor R oder L:** Der Rotor lässt sich in einer Minute tauschen. „R“ schert nach rechts aus, „L“ (gespiegelte Schaufeln) nach links. Den Rotor immer mit dem **Kennbuchstaben nach oben** einbauen; umgedreht kehrt sich die Richtung um.

## Was ist neu?
- **Kernidee:** Seitliches Ausscheren durch **Magnus-Querkraft eines selbstdrehenden Rotors**. Der Ausscherwinkel hängt nicht vom Tempo ab, weil Querkraft und Widerstand beide mit v² wachsen. Er wird über den Rotortyp gewählt.
- **Abgrenzung:**
  - Bekannte Seitenläufer arbeiten mit **schräg angestellten Platten**: Sideplaner und Planerboards, asymmetrische Tauchschaufeln, [Hansen-Gleitflügel US5732502](https://patents.google.com/patent/US5732502).
  - [US9700028](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/9700028) nutzt eine flatternde Platte und ausdrücklich keine Rotation.
  - Köder 006 „Windmotte“ hat zwar auch einen Savonius-Rotor, der aber vom Wind getrieben wird und Beine zupft. Eine Querkraft erzeugt er nicht.
- **Recherche (11.12.2026):**
  - „Magnus effect fishing lure spinning body sideways lift“ fand nur Physik-Erklärungen und keinen Köder: [Wikipedia](https://en.wikipedia.org/wiki/Magnus_effect), [AIAA](https://www.aiaa.org/microlesson22/), [Britannica](https://www.britannica.com/print/article/357684), [Cambridge](https://www-mdp.eng.cam.ac.uk/web/library/enginfo/aerothermal_dvd_only/aero/fprops/poten/node42.html), [EBSCO](https://ebsco.com/research-starters/science/magnus-effect), [Wikiwand](https://www.wikiwand.com/en/articles/Magnus_force).
  - Dazu ein allgemeines Rotor-Patent ohne Köderbezug: [US12534192](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/12534192).
  - Verworfen in dieser Runde:
    - Gleit-Pilker mit Flügeln, die beim Absinken seitlich weggleiten. Gibt es schon: [US5732502](https://patents.google.com/patent/US5732502), [US4845883](https://patents.google.com/patent/US4845883), [US4926577](https://patents.google.com/patent/US4926577), [US5461819](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/5461819); siehe auch [Horizontal-Jigs](https://www.outdoorcanada.ca/?p=27033).
    - „Galopp-Köder“, der erst ab einer Schwellgeschwindigkeit arbeitet. Gummifische mit Schaufelschwanz haben bereits eine Anlaufgeschwindigkeit, ähnlich auch [US8806802](https://patents.google.com/patent/US8806802).
    - Stick-Slip-Krebs, der auf dem Grund ruckweise kriecht. Die dehnbare Schnur erzeugt diesen Effekt schon bei jedem Grundköder, Mehrwert zu gering. Gefunden wurden nur Krebsköder mit anderer Mechanik, z. B. [US9474257](https://patents.google.com/patent/US9474257).

## Physik in Zahlen
Der Rotor misst Ø 16 × 14 mm (Projektionsfläche 2,24 cm²). Für einen Savonius-Rotor mit Endscheiben gilt bei Schnelllaufzahl ≈ 0,8: Auftriebsbeiwert c_A ≈ 0,8, Widerstandsbeiwert c_W ≈ 1,2 (Literaturwerte, grob).

| Tempo | 0,3 m/s | 0,5 m/s | 0,8 m/s | 1,0 m/s |
|---|---|---|---|---|
| Magnus-Querkraft | 8 mN | 22 mN | 57 mN | 90 mN |
| Widerstand gesamt | 14 mN | 39 mN | 101 mN | 158 mN |
| Ausscherwinkel | ≈ 30° | ≈ 30° | ≈ 30° | ≈ 30° |
| Rotordrehzahl | ≈ 290 U/min | ≈ 480 U/min | ≈ 760 U/min | ≈ 950 U/min |

**Beispiel:** Bei 15 m Schnur vor der Rutenspitze läuft der Köder rund **7 m seitlich versetzt**, sofern die Schnur nicht durchhängt. Bei kurzer Schnur ist der Versatz entsprechend kleiner.

**Gewicht und Lage** (PETG massiv, Wände tragen das meiste Volumen):
- Körper 10,5 g, Rotor 1,0 g, Stahlkugel 6 mm 0,9 g, Draht 0,7 g, 2 Drillinge mit Ringen 1,1 g. Gesamt **≈ 14,2 g**, im Wasser **+3,8 g sinkend**.
- Eine geschlossene Luftkammer im Rücken (0,9 ml) hebt den Auftriebspunkt an. Der Schwerpunkt liegt 1,9 mm unter dem Auftriebspunkt, der Köder läuft also aufrecht.
- Die Kammer ist mit ≥ 1,2 mm Wand gegen Außenhaut und Bohrungen abgedichtet (per Abstandsanalyse geprüft).

Physik-Check: Beide Körperhälften und beide Rotoren sind wasserdicht, haben saubere Volumen und bestehen aus je einem zusammenhängenden Körper (trimesh).

## Steckbrief
| | |
|---|---|
| Kategorie | Seitenläufer (Uferkanten-/Stegköder) |
| Zielfisch | Hecht, Barsch, Rapfen, Döbel; auch Forelle im Bach (unter Uferbüsche) |
| Länge | 88 mm inkl. Rotorkäfig, Körperhöhe 20 mm |
| Gewicht | ≈ 14 g, sinkend (≈ 3,8 g netto) |
| Verhalten | Schert bei jedem Tempo ≈ 30° zur Rotorseite aus, Rotor blinkt und vibriert |
| Technik | Parallel zur Kante werfen, gleichmäßig einholen; Rotor R für das rechte Ufer, L für das linke (von der Rute aus gesehen) |

## Druckeinstellungen
- **Körperhälften** `right` und `left`:
  - Teilungsfläche aufs Bett, ohne Stützen.
  - PLA oder PETG, 3 Perimeter, 100 % Füllung.
  - Die Käfigscheiben stehen beim Druck senkrecht.
- **Rotor** `rotorR` oder `rotorL`:
  - Stehend drucken, untere Scheibe aufs Bett.
  - Die obere Scheibe überbrückt die Schaufelöffnungen (≤ 9 mm Brücke, klappt mit Brückenkühlung).
  - PETG, 0,2 mm Schichthöhe. Glänzende Silk- oder Chrom-Filamente blitzen schön.

## Teile & Montage
**Stückliste:**
- 1 × `stl/014-flettnerkopf-right.stl`
- 1 × `stl/014-flettnerkopf-left.stl`
- 1 × `stl/014-flettnerkopf-rotorR.stl` und/oder `rotorL.stl`
- 150 mm Edelstahldraht 0,8 mm
- 17 mm Edelstahlstift 1,0 mm (Achse, z. B. abgelängter Federstahldraht)
- 1 Stahlkugel 6 mm
- 3 Stück 1,75-mm-Filament (Passstifte)
- 2 Drillinge Gr. 8 mit Sprengringen, oder Einzelhaken (schonhakig)
- Epoxid oder Sekundenkleber

**Montage:**
1. **Draht biegen.** Vorn eine Zugöse formen, die ≈ 7 mm vor dem Rotor auf Höhe der Rotormitte liegt. Von dort schräg nach unten in die Rille der unteren Käfigscheibe führen, dann im Körper nach hinten zur Schwanzöse. Unterwegs eine Bauchöse als Schlaufe durch die beiden senkrechten Rillen legen.
2. Kugel und Passstifte einlegen und die Hälften wasserdicht verkleben, denn die Luftkammer muss dicht bleiben.
3. **Rotor einsetzen.** Den Rotor mit dem Buchstaben nach oben zwischen die Käfigscheiben halten. Die Achse von oben durchschieben und oben wie unten mit einem Tropfen Kleber in den Scheiben fixieren. **Der Rotor selbst muss frei drehen**: Anpusten, er soll leicht laufen.
4. **Zugöse nachbiegen.** Läuft der Köder in Schräglage, die Öse minimal nach oben oder unten biegen.
5. **Rotor wechseln:** Achse herausziehen, anderen Rotor einsetzen, Achse wieder einkleben. Alternativ die Achse oben umbiegen statt sie zu kleben; dann geht der Wechsel ohne Werkzeug.

## Parameter (Auszug aus der .scad)
| Parameter | Standard | Wirkung |
|---|---|---|
| `rot_d`, `rot_e` | 9 / 2 | Schaufeldurchmesser und Überlappung (Drehzahl, Anlauf) |
| `rot_H` | 14 | Rotorhöhe → Querkraft |
| `cage_r` | 10,5 | Endscheiben-Radius (größer = mehr Magnus-Auftrieb) |
| `prof` | 6 Stationen | Körperform (Windfahne) |
| `air` | 3 Stationen | Luftkammer im Rücken → Sinkrate, Stabilität |
| `ball_d` | 6 | Stahlkugel → Sinkrate |
| `wire_path` | – | Drahtweg inkl. Zugpunkt vor dem Rotor |
