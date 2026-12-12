# 042 – Tragflügler

![Vorschau von unten: schlanker Oberflächenköder mit V-Tragflügel unter dem Vorderbauch und kleiner Höhenflosse hinten](preview.png)
![Längsschnitt: gerader Durchgangsdraht, Luftkammern über und unter dem Draht, Stahlkugel im Kugelsitz, Stege der beiden Flügel](mechanik.png)

## Konzept
Ein Oberflächenköder, der zum **Tragflügelboot** wird.

Unter dem Vorderbauch sitzt an einem Steg ein **V-förmiger Tragflügel**. Die beiden Flügel steigen mit 30° nach außen-oben an, ihre Spitzen reichen bis knapp unter den Bauch. Hinten trägt ein zweiter, kurzer Steg eine kleine waagerechte **Höhenflosse**.

- **Langsam (< ≈0,7 m/s):** Der Köder schwimmt (Wasserlinie ≈3 mm unter dem Rücken). Der Flügel wirkt als Kiel, und der Köder zieht als ruhiger, gerader **Wake-Bait** eine V-Welle.
- **Schnell (≥ ≈0,75–0,9 m/s):** Der Auftrieb am Flügel hebt den **ganzen Körper aus dem Wasser**. Nur der Steg und ein Teil der Flügel schneiden durch die Oberfläche. Von unten sieht der Räuber einen Fischschatten, der über die Oberfläche rennt, mit einer feinen, zischenden Schnittlinie. Das ist das Bild eines Fischchens, das auf der Flucht „aufsteht“.
- **Höhenregelung ohne Steuerung:** Steigt der Köder, tauchen die Spitzen des V aus, die nasse Flügelfläche sinkt und damit auch der Auftrieb. Er pendelt sich auf einer Flughöhe ein, die mit dem Tempo wächst. Diese Selbststabilisierung durch die durchstoßende V-Form stammt aus dem Bootsbau und ist hier auf einen Köder übertragen.
- **Pause:** Er setzt sanft auf und liegt wieder als Schwimmer.

## Was ist neu?
- **Kernidee:** Ein **oberflächendurchstoßender V-Tragflügel** hebt einen Oberflächenköder ab einer Schwellgeschwindigkeit vollständig aus dem Wasser („foilen“). Der Köder hat zwei Betriebsarten: Wake-Bait unterhalb der Schwelle, Tragflügel-Flug darüber, mit selbstgeregelter Flughöhe.
- **Abgrenzung (Markt-Check):**
  - Der bekannte Tragflügel-Köder [US11751551](https://patents.google.com/patent/US11751551) ist ein **getauchter Schleppköder** (Kite/Trolling) mit Steg und Flügel zum Stabilisieren und Lenken, nicht zum Ausheben.
  - [US12465032](https://patentsgazette.uspto.gov/week45/OG/html/1540-2/US12465032-20251111.html): Ein Blinker pendelt durch seinen Auftrieb zwischen Steigen und Fallen.
  - **Skitter- und Wake-Baits** gleiten bzw. hüpfen über ihren Rumpf auf der Oberfläche: [Rapala Flash-X Skitter](https://hottackle.com.au/product/rapala-flash-x-skitter-22), [6th Sense Speed Wake](https://6thsensefishing.com/products/speed-wake), [Sebile Flat Belly Walker mit „Surfbrett-Bauch“](https://www.sportfishingmag.com/?p=44273), [Nomad Dartwing](https://nomadtackle.com/collections/dartwing).
  - Oberflächendurchstoßende Flügel gibt es bei Booten und Boards ([US10988216](https://patents.google.com/patent/US10988216)), aber nicht an einem Köder, der dadurch abhebt.
- **Verworfen** (in dieser Runde):
  - Kreisel-Köder (Schwungscheibe macht aus Nicken Gieren): Das gyroskopische Moment ist im Wasser ≈1000-fach zu klein.
  - Wilberforce-Pendel-Köder: zu nah an 041 (Zug-Dreh-Kopplung).
  - Bodeneffekt-Gleiter: Das Tempofenster ist nur ≈±10 % breit.

## Physik in Zahlen
| Größe | Wert |
|---|---|
| Masse (3 Perimeter + 30–40 % Gyroid ≈75 %, Flügel massiv, Stahl Ø5, Draht, Drilling #8) | ≈7,7 g (Gewicht 76 mN) |
| Außenvolumen | 8,45 ml → schwimmt, Wasserlinie bei z ≈ +4,6 mm (≈3 mm Freibord) |
| Rollstabilität in Ruhe | Schwerpunkt 0,8 mm unter der Auftriebsmitte + Wasserlinien-Metazentrum ≈0,8 mm → GM ≈1,6 mm |
| Längslage in Ruhe | Schwerpunkt 3,6 mm hinter der Auftriebsmitte → ≈7° hecklastig (typisch für Wake-Baits) |
| Hauptflügel | 2 × 22 × 12 mm, V-Stellung 30°, Anstellwinkel 6°, Re ≈ 10⁴ → c_A ≈ 0,5 (konservativ für dünne Platten bei kleiner Re) |
| Höhenflosse | 2 × 8,5 × 8 mm, 3° (Schränkung 3° gegen den Hauptflügel); trägt ≈17 % und stabilisiert die Nicklage |
| Abheben (Rumpf frei, Hauptflügel voll getaucht) | **v ≈ 0,75 m/s**. Ab ≈0,55 m/s entlastet der Flügel den Rumpf schon merklich. |
| Getauchter Flügelanteil | 1,0 m/s: 55 % · 1,2 m/s: 38 % · 1,5 m/s: 24 % · 2,0 m/s: 14 % |
| Bauch über Wasser | 1,0 m/s: ≈5 mm · 1,5 m/s: ≈9 mm · 2,0 m/s: ≈10 mm |
| Schnurzug beim Flug | Gleitzahl ≈5–8 → ≈10–15 mN, ziehbar mit jeder UL-Rute |
| Nicken durch Schnurzug | Der Zug greift über dem Widerstand an → leicht kopfunter. Das senkt den Anstellwinkel und begrenzt den Auftrieb (stabil). Feinabstimmung über `rf_aoa`. |

## Steckbrief
| | |
|---|---|
| Kategorie | Oberflächenköder: Wake-Bait / „Foiler“ |
| Zielfisch | Rapfen, Wolfsbarsch, Hecht, Schwarzbarsch, Forelle (Oberflächenjäger) |
| Länge / Gewicht | 76 mm (ohne Ösen) / ≈7,7 g |
| Laufverhalten | Langsam ein ruhiger Wake-Bait mit V-Welle. Schnell hebt er ab und rennt mit dem Bauch über dem Wasser, nur der Flügel zischt durch die Oberfläche. Beim Stopp setzt er auf und liegt still. Ein Wechsel zwischen Fliegen und Landen ist der Auslöser. |

## Druckeinstellungen
- PLA oder PETG, 0,2 mm (Flügel besser 0,12–0,16 mm), **3 Perimeter**, 30–40 % Gyroid. Die Flügel werden dabei automatisch massiv.
- `stl/042-tragfluegler-right.stl`, `stl/042-tragfluegler-left.stl`: flach auf der Teilungsfläche, **ohne Stützen**.
  - Der halbe Steg liegt auf dem Bett.
  - Der V-Flügel steht 60° steil.
  - Die Höhenflosse steht senkrecht.
- Brim (5 mm) gegen Ablösen der Flügel. Den Lüfter voll für die dünnen Hinterkanten.

## Teile & Montage
1. **Draht** Edelstahl Ø1,0, gerade, ≈95 mm: an beiden Enden Ösen biegen, zuerst eine, nach dem Verkleben die zweite.
2. Draht und Stahlkugel Ø5 in eine Hälfte legen und zwei Pins (1,75-mm-Filament) setzen.
3. Beide Hälften **wasserdicht** verkleben (2K-Epoxid, entlang beider Luftkammern). Die Stege und Flügel ebenfalls auf der ganzen Länge verkleben, denn sie tragen.
4. Mit Epoxid oder Lack überziehen: Das schließt Poren, und die Flügelkanten werden glatter. Kanten leicht schleifen: vorne rund, hinten scharf.
5. **Haken:** ein Drilling #8 oder ein Einzelhaken #4 über Sprengring an der **Schwanzöse**. Keine Bauchöse, sonst schleift der Haken über den Flügel. Beim Biss von unten sitzt der Haken genau dort, wo der Räuber den „Flüchtling“ packt.
6. **Test:** In einem Bach oder Fluss in die Strömung halten oder zügig kurbeln. Abheben je nach Bauteilgüte ab ≈0,7–1 m/s.

## Parameter
| Parameter | Bedeutung |
|---|---|
| `mf_span`, `mf_x` | Flügelfläche: größer → früheres Abheben |
| `mf_aoa` | Anstellwinkel (4–8°): mehr → früheres Abheben, mehr Widerstand |
| `mf_dih` | V-Stellung: steiler → stärkere Höhenregelung, weniger Auftrieb |
| `mf_z` | Steglänge, damit die maximale Flughöhe |
| `rf_aoa` | Schränkung der Höhenflosse: Nicklage im Flug |
| `steel` | Rollstabilität in Ruhe |

**Geprüft:**
- Beide STLs sind wasserdicht (watertight), gültige Volumenkörper und jeweils ein Körper.
- Wandstärke ≥1,2 mm überall, außer an den beabsichtigten Drahtaustritten. Gemessen mit 16 000 Stichproben.
- Schwimmlage, Rollstabilität, Abhebegeschwindigkeit und Flughöhe berechnet (siehe Tabelle).

## Offene Punkte
- c_A dünner, gedruckter Profile bei Re ≈ 10⁴ ist unsicher (0,4–0,7). Die Abhebegeschwindigkeit kann daher bei 0,65–1 m/s liegen.
- Die Nickdynamik beim Abheben ist nicht simuliert. Eventuell braucht es ±2° an `rf_aoa`.
- Bei Wellengang schlägt der Köder öfter auf. Das ist vermutlich gewollt, aber zu prüfen.
- Kraut sammelt sich an Steg-Vorderkanten. Wie bei jedem Oberflächenköder ist er eher etwas für freie Flächen.

## Ideen für Varianten
- Breiterer, flacher Rumpf, der beim Fliegen Spray zieht (Schnittwasser am Steg als „Fluchtspur“).
- Klappflügel (TPU-Gelenk): Beim Absinken legen sich die Flügel an, und der Köder wird zum Jerkbait.
- Ein Paar mit verschieden großen Flügeln: Der eine fliegt schon langsam, der andere erst schnell.

*Lizenz: CC BY-SA 4.0*
