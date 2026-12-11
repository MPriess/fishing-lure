# 006 – Windmotte

![Vorschau](preview.png)

## Konzept
Ein **Oberflächenköder mit Windantrieb**. Auf dem Rücken eines schwimmenden Käfer- oder Mottenkörpers sitzt ein kleiner **Savonius-Rotor**, der bei jeder Windrichtung anläuft. Der Rotorfuß hat sechs Zähne. Sie **zupfen bei jeder Umdrehung zwei Monofil-„Fühlerbeine“**, die über den Körperrand gebogen sind und mit der Spitze auf dem Wasser liegen. Die Beine zucken, und auf der Oberfläche entstehen feine, unregelmäßige Ringwellen, wie bei einem ins Wasser gefallenen Insekt, das zappelt. Die übrigen sechs Beine nehmen die Vibration des Körpers auf und spreizen den Oberflächenfilm. Der Köder **arbeitet, während er völlig stillliegt**, ohne Einholen und ohne Batterie. Er eignet sich für scheue Döbel, Alande und Forellen, die einen gezogenen Köder verweigern.

## Was ist neu?
- **Kernidee:** Ein Köder, der seine Bewegung aus dem *Wind über dem Wasser* bezieht statt aus dem Zug der Schnur, einer Batterie oder einem Motor. Er kann minutenlang an einer Stelle „zappeln“, auch beim Treibenlassen an der Strömungskante.
- **Abgrenzung:**
  - *Propeller-Oberflächenköder* (US4510710, US5428917, US11116194) werden durch das *Wasser* beim Einholen angetrieben.
  - *Insektenköder mit Flügelbewegung* brauchen einen Motor mit Batterie (US5694714) oder das Einholen (US3003276).
  - *Geflügelte Köder*, die der Wind beim Wurf bewegt (US2935809, US8869445), arbeiten nur in der Luft.
  - Einen Köder, der auf dem Wasser liegend vom Wind angetrieben wird, gab es in den Ergebnissen nicht.
- **Recherche (11.12.2026):**
  - Gesucht wurde nach „wind powered fishing lure sail wings flutter in breeze surface insect moth“: nur Wurfflug-, Motor- und Zug-Insektenköder.
  - Gesucht wurde auch nach „fishing lure wind vane propeller above water drives vibration while resting floating patent“: nur Propellerköder, die das Wasser antreibt.

## Steckbrief
| | |
|---|---|
| Kategorie | Oberflächenköder / Insekt |
| Zielfisch | Döbel, Aland, Forelle, Rapfen; im Sommer auch Barsch |
| Körper L / B / H | 44 / 38 / 14 mm, Rotor Ø 24 × 16 mm |
| Gewicht (berechnet) | ≈ 8,1 g mit Kugel, Draht und Haken |
| Verhalten | **schwimmend**, Tiefgang 7 mm, 47 % Auftriebsreserve |
| Gewässer / Technik | Stillliegen lassen, Treiben an Strömungskanten, unter überhängenden Bäumen; Wind ab ca. 2 m/s (leichte Brise) |

Physik-Check (trimesh, Hydrostatik):
- Beide Teile sind wasserdicht und bilden saubere Volumen.
- **Schwimmlage:** Tiefgang 7,0 mm. Für die Stabilität zählen drei Höhen über dem Boden: Auftriebsschwerpunkt KB 3,3 mm, Schwerpunkt KG 6,6 mm, metazentrischer Radius BM 8,2 mm. Daraus folgt eine **metazentrische Höhe GM = +4,9 mm**: Der Köder richtet sich selbst auf.
- **Windlast:** Bei 4 m/s Wind wirken ca. 4 mN auf den Rotor, die Krängung beträgt ca. 10°. Dieses leichte Schaukeln ist erwünscht und verstärkt die Wellenringe.
- **Antrieb:**
  - Der Rotor liefert bei 3 m/s ein Drehmoment von etwa 1,5·10⁻⁵ N·m.
  - Ein Monofil-Bein (Ø 0,3 mm, 15 mm frei) braucht beim Zupfen um 1 mm nur ca. 0,3 mN, am Zahnradius also ≈ 3·10⁻⁶ N·m.
  - Die Lagerreibung auf dem 0,8-mm-Draht ist bei 1 g Rotor ≈ 10⁻⁶ N·m.
  - Der Rotor hat damit etwa **4–5-fache Reserve**.
  - **Faustregel:** dünneres Monofil, wenn der Rotor bei wenig Wind stehen bleibt; dickeres, wenn die Beine zu schwach zucken.

## Druckeinstellungen
**Körper** `stl/006-windmotte-body.stl`:
- PETG, Unterseite flach aufs Bett, ohne Stützen.
- **3 Perimeter, 5 Deck- und Bodenschichten, 5 % Gyroid-Füllung.** So bleibt der Körper dicht und leicht; die Auftriebsrechnung setzt das voraus.
- Nach dem Druck außen mit Lack versiegeln.

**Rotor** `stl/006-windmotte-rotor.stl`:
- PETG oder PLA, Fußscheibe aufs Bett, ohne Stützen.
- Schaufeln mit 2 Linien à 0,4 mm, ohne Füllung. Wenn der Slicer die Schalen nicht als Wand erkennt, „Detect thin walls“ einschalten.

## Teile & Montage
**Stückliste:**
- 10 cm Edelstahldraht Ø 0,8 mm für die Durchgangsachse und den Haken
- 4 cm Edelstahldraht Ø 0,8 mm als Rotorachse
- 1 Stahlkugel Ø 6 mm
- 2 Glasperlen Ø 2–3 mm
- Monofil Ø 0,3 mm für die Zupfbeine und Ø 0,4 mm für die Laufbeine
- 1 Sprengring Gr. 0
- 1 Einzelhaken Gr. 10–12, oder ein Drilling Gr. 12, schonhakig empfohlen
- 2K-Epoxid, Lack

**Montage:**
1. Die Kugel von unten in die Tasche kleben und mit Epoxid bündig verschließen.
2. Den Durchgangsdraht einschieben: vorne eine Schnuröse, hinten die Hakenöse unter dem Körperende.
3. Den Achsdraht (4 cm) in das obere Mittelloch kleben, er muss senkrecht stehen. Eine Perle als Abstand auffädeln, dann den Rotor, dann die zweite Perle. Die Drahtspitze umbiegen, mit 0,5 mm Axialspiel.
4. Die **Zupfbeine** setzen: je 4 cm Monofil 0,3 mm in die zwei Löcher neben dem Rotor kleben. Sie müssen so weit hochstehen, dass die Zähne sie streifen, ca. 1 mm Überdeckung. Darüber nach außen und unten biegen, mit heißer Luft oder einem heißen Messer. Die Spitzen sollen auf dem Wasser liegen.
5. Die **Laufbeine** setzen: 6 × 2,5 cm Monofil 0,4 mm in die Flankenlöcher kleben und schräg nach außen und unten biegen.
6. Lackieren, z. B. Maikäfer-braun oder Nachtfalter-grau. Den Rotor in Signalfarbe lackieren, damit du ihn auf Distanz siehst.
7. Den Haken einhängen. Fischen mit langem, leichtem Vorfach (Fluorocarbon). Die Schnur locker lassen, damit der Köder frei treibt.

## Parameter zum Anpassen
| Variable | Wirkung |
|---|---|
| `rot_h`, `blade_r` | Größerer Rotor: läuft schon bei weniger Wind an, krängt aber stärker |
| `overlap` | Überlappung der Schalen (ca. 15–20 % des Durchmessers ist optimal) |
| `teeth`, `tooth_l` | Mehr Zähne bedeuten schnelleres Zucken; längere Zähne stärkeres Zucken |
| `body_b`, `body_c` | Breite und Höhe des Körpers: Stabilität und Auftrieb |
| `ball_d` | Ballast (mehr Ballast: stabiler, aber weniger Freibord) |

## Ideen für Varianten
- Eine Version für Nachtangeln auf Wels mit einem großen Rotor (Ø 50 mm) und einer Klapper statt der Beine. Sie klackert dann im Nachtwind.
- Ein Rotor aus nachleuchtendem Filament für die Dämmerung.
- Eine Pose mit Windrotor, die einen Naturköder darunter rhythmisch anzupft.
