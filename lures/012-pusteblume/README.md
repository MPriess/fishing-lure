# 012 – Pusteblume

![Vorschau](preview.png)

## Konzept
Ein Eis- und Vertikalköder, der **so fällt wie ein Löwenzahnsamen**. Ein schlanker Samenkörper hängt an einem Stiel unter einem flachen **Speichenkranz**, dem Pappus. Der Kranz ist zu **82–92 % offen** (Porosität). Durch diese Lücken bildet sich beim Absinken über dem Kranz ein **abgelöster Wirbelring** („separated vortex ring“, Cummins et al., *Nature* 2018). Der Wirbelring bremst stark und hält den Köder dabei senkrecht und ruhig.

Ablauf beim Eisangeln:
1. **Anheben:** Ein kurzer Ruck zieht die Pusteblume 20–40 cm hoch. Der Kranz klappt dabei nicht ein, er bremst auch nach oben, sodass der Köder nicht wild ausschlägt.
2. **Fall:** Der Köder „segelt“ mit **ca. 13–17 cm/s** senkrecht zurück. Ein gleich schwerer Mikro-Jig ohne Kranz fällt mit ca. 80 cm/s, also etwa **fünfmal so schnell**. Der Fisch hat viel mehr Zeit, den Köder zu inspizieren, und genau beim Absinken nehmen träge Winterbarsche am liebsten.
3. **Variante „Taumel“:** Der Kranz hat nur 6 Speichen, die Porosität liegt bei etwa 0,92. Das ist die Stabilitätsgrenze, die die Nature-Studie für den Wirbelring nennt. Der Wirbelring wird unruhig, und der Köder pendelt und taumelt beim Fallen leicht, wie ein angeschlagenes Insekt.

## Was ist neu?
- **Kernidee:** Ein Köder, dessen Fallverhalten über die **Porosität eines Speichenkranzes** eingestellt wird, nach dem Prinzip des abgelösten Wirbelrings. Bisher gelöste Ansätze bremsen den Fall mit geschlossenen Flächen, Rotoren oder Fransen.
- **Abgrenzung:**
  - Spinner- oder Rotorbremsen wie in [US4033065](https://patents.google.com/patent/US4033065) bremsen durch Drehung, nicht durch eine poröse Scheibe.
  - Der [Slow-Fall-Jig mit Schleppröckchen US4945669](https://patents.google.com/patent/US4945669) bremst mit einem weichen Rock, ohne definierte Porosität und ohne Wirbelring-Stabilisierung.
  - Gewichtsabstimmung allein, etwa bei Slow-Sink-Körpern ([US3230657](https://patentimages.storage.googleapis.com/de/35/61/0ef4cf9c6557d4/US3230657.pdf)) und Einsätzen ([US7743550](https://patents.justia.com/patent/7743550)), erzeugt keinen Wirbelring.
  - Köder 001 „Ahornflieger“ bremst durch Autorotation eines Flügels, also durch Drehung. Die Pusteblume dreht sich nicht.
- **Recherche (11.12.2026):**
  - „fishing lure dandelion pappus porous crown slow sink“ fand nur die Strömungsforschung, keinen Köder:
    - [Cummins et al., Nature 2018](https://ui.adsabs.harvard.edu/abs/2018Natur.562..414C)
    - [AIP Inside Science](https://www.aip.org/inside-science/how-dandelion-seeds-stay-afloat-for-so-long)
  - Die Patentsuche „parachute / drag disc slow descent lure“ ergab nur die oben genannten, anders funktionierenden Bremsen.
  - Verworfen in dieser Runde:
    - Eisjig mit fluoreszierenden „Lichtsammler“-Flossen: [US4700504](https://patents.google.com/patent/US4700504) (fluoreszierender Kantenleucht-Köder) und [US7520085](https://patents.google.com/patent/US7520085) (Umgebungslicht sammelnder Köder)
    - Selbstkrabbelnder „Bristlebot“-Krebs: ohne eigenen Antrieb nicht umsetzbar, siehe [Bristlebot](https://en.wikipedia.org/wiki/Bristlebot)

## Physik in Zahlen
Kranz Ø 44 mm, Speichen 1,0 → 0,6 mm breit und 1,0 mm hoch. Nettogewicht im Wasser ≈ 0,56–0,61 g (PETG, 60 mm Draht 0,8 mm, Haken Gr. 12).
Widerstand: c_w ≈ 1,2·(1−ε)^0,6. Das ist eine grobe Abschätzung für poröse Scheiben bei Re ≈ 5000.

| Kranz | Speichen | Porosität ε | c_w (Schätzung) | Fallgeschwindigkeit | Verhalten |
|---|---|---|---|---|---|
| `kranz6` „Taumel“ | 6 | 0,92 | 0,27 | ≈ 17 cm/s | Pendelt und taumelt leicht (Wirbelring an der Stabilitätsgrenze) |
| `kranz10` „Ruhig“ | 10 | 0,88 | 0,34 | ≈ 15 cm/s | Senkrecht, sehr ruhig, Standard |
| `kranz16` „Bremse“ | 16 | 0,81 | 0,44 | ≈ 13 cm/s | Langsamster Fall, etwas weniger stabil |
| ohne Kranz | – | – | – | ≈ 80 cm/s | Zum Vergleich |

Die Werte sind Schätzungen, die eigentliche Messung ist einfach: Im Eimer oder in einem 1-m-Rohr die Fallzeit stoppen.

**Stabilität:**
- Der Schwerpunkt liegt dank Draht und Haken am Körperende ≈ 20 mm unter dem Kranz. Der Köder hängt deshalb wie ein Pendel immer **Kranz oben**.
- Wenn der Köder umgekehrt fällt, dreht er sich nach wenigen Zentimetern selbst auf.

Physik-Check: Alle drei STLs sind wasserdicht, haben saubere Volumen und bestehen aus je einem zusammenhängenden Körper (trimesh). Druckvolumen 676 / 740 / 836 mm³.

## Steckbrief
| | |
|---|---|
| Kategorie | Eis- / Vertikalköder (Mikro-Fallköder) |
| Zielfisch | Barsch, Forelle, Saibling, Rotauge; auch vom Boot und Steg vertikal |
| Maße | Kranz Ø 44 mm, Gesamthöhe 29 mm (ohne Ösen) |
| Gewicht | ≈ 0,9–1,1 g Kunststoff + Draht + Haken ≈ 1,3–1,5 g |
| Verhalten | Sinkend, langsamer Fallschirm-Fall, Kranz immer oben |
| Technik | Anheben – fallen lassen – Pause. Ideal unter Eis, an steilen Kanten und in Bäumen (Fall entlang der Struktur). |

## Druckeinstellungen
- **Ausrichtung:** Kranz flach aufs Bett, Stiel und Körper wachsen senkrecht nach oben. Ohne Stützen; alle Überhänge sind ≤ 45°.
- **Material:**
  - PETG (zäh, Speichen brechen nicht). Leuchtendes oder UV-aktives Filament empfohlen.
  - Für den Körper genügt eine Farbe; ein Farbwechsel per Schicht (z. B. ab Stiel) ist hübsch.
- **Einstellungen:**
  - 0,4-mm-Düse, Schichthöhe **0,2 mm**, Linienbreite 0,45 mm.
  - 100 % Füllung, denn der Körper ist so klein, dass die Füllung das Gewicht kaum beeinflusst.
- **Haftung:**
  - Speichen mit einem **Brim von 3 mm** sichern.
  - Den Brim danach mit einem Cutter entfernen; die Spitzenknöpfe helfen beim Halten.
- **Druckzeit:** Geringe Geschwindigkeit für die Speichen (erste Schicht 15 mm/s). Pro Stück ca. 12 min.

## Teile & Montage
**Stückliste:**
- 1 × `stl/012-pusteblume-kranz10.stl`, optional `kranz6` und `kranz16`
- 70 mm Edelstahldraht 0,8 mm (oder 0,6 mm Federstahl)
- 1 Drilling oder Einzelhaken Gr. 12–14 (Einzelhaken schonender beim Zurücksetzen)
- 1 kleiner Sprengring

**Montage:**
1. Den Draht von der Nabenseite durch die Drahtachse (Ø 1,2 mm) schieben.
2. Auf der Körperseite eine **Hakenöse** biegen und den Haken mit dem Sprengring einhängen.
3. Den Draht zurückziehen, bis die Öse am Körperende anliegt. Auf der Nabenseite eine **Schnuröse** (Ø 3 mm) biegen und den Rest abkneifen.
4. Optional einen Tropfen Sekundenkleber an beide Durchtrittsstellen geben.
5. Zum Angeln direkt an die Hauptschnur oder ein Fluorocarbon-Vorfach knoten, **ohne Wirbel**, damit der Kranz oben frei bleibt.

**Tuning:**
- Unterschiedliche Kränze austauschen, um die Fallrate zu wählen.
- Ein Maden- oder Wurmstück am Haken senkt die Fallrate kaum, macht den Köder aber noch attraktiver.
- Im Freiwasser über Grund kann man die Pusteblume auch als Springerköder 30 cm über einem Dropshot-Blei fischen: Bei jedem Anheben steigt sie, beim Absenken segelt sie langsam zurück.

## Parameter (Auszug aus der .scad)
| Parameter | Standard | Wirkung |
|---|---|---|
| `crown_r` | 22 | Kranzradius → größere Bremsfläche |
| `spokes` | 10 | Porosität (6 / 10 / 16 als Varianten exportiert) |
| `spoke_w0/w1` | 1,0 / 0,6 | Speichenbreite → Porosität und Festigkeit |
| `stem_len` | 9 | Pendelarm, also Stabilität |
| `body_len`, `body_r` | 16 / 3,6 | Samenkörper |
| `wire_d` | 1,2 | Drahtkanal |
