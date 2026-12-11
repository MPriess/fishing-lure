# 001 – Ahornflieger

![Vorschau](preview.png)

## Konzept
Ein einflügliger Vertikalköder für Barsch und Zander. Er ist einem Ahornsamen nachgebildet und dreht sich frei um eine durchgehende Drahtachse. Fällt er durchs Wasser, kreiselt er wie ein fallender Ahornsamen, weil sich die Masse in der „Nuss“ sammelt und die Vorderkante des Flügels dicker ist. Er sinkt dadurch langsam, blitzt und schwingt. Hebt man die Rute an, läuft der Körper als **einflügliger Propeller** um den Draht. Weil die Masse außermittig sitzt, erzeugt jede Umdrehung einen deutlichen Druckpuls. Der Draht dient zugleich als eingebauter Wirbel: Die Schnur verdrallt nicht, und der Haken hängt ruhig unter dem Köder.

## Was ist neu?
- **Kernidee:** Der *ganze Köderkörper* ist ein einzelner, asymmetrisch gewichteter Flügel, der in der Absinkphase von selbst rotiert (Autorotation wie beim Ahornsamen). Er dreht dabei auf der Achse zwischen Schnur und Haken, der Haken dreht nicht mit.
- **Abgrenzung:**
  - *Airplane-Jigs* fliegen beim Absinken einen Halbkreis, rotieren aber nicht um die eigene Achse.
  - *Helikopter- und Spin-Jigs* haben ein kleines Metallblatt an einem sonst starren Körper.
  - *Flat-Fall-Jigs* flattern beim Absinken, drehen aber nicht durchgehend.
  - *Propellerköder* tragen symmetrische, mehrflüglige Propeller an einem Körper, der nicht mitdreht.

  Beim Ahornflieger *ist* der Körper der Propeller, und er hat nur einen Flügel.
- **Recherche (11.12.2026):**
  - Gesucht wurde nach „fishing lure maple seed samara autorotation helicopter fall jig“ und „Köder Ahornsamen Propeller Absinken rotierend Jig“.
  - Gefunden wurden nur die oben genannten Gattungen, kein Köder in Ahornsamen-Form mit Autorotation.
  - Eine verworfene Alternative war ein Wobbler mit einer Turbine in einem Strömungskanal. Dafür gibt es mehrere Patente, z. B. US2629960 und US6523297.

## Steckbrief
| | |
|---|---|
| Kategorie | Vertikalköder / Jig-Hybrid |
| Zielfisch | Barsch, Zander (auch Forelle im See) |
| Länge / Breite / Höhe | 55 / 25 / 9,6 mm |
| Gewicht (berechnet) | 4,8 g (PLA, 100 % Füllung, 6-mm-Stahlkugel) + Haken und Draht ≈ 5,5 g |
| Verhalten | **sinkend**, Nettogewicht im Wasser ≈ 1,5 g → langsames, kreiselndes Absinken |
| Gewässer / Technik | Vertikalangeln vom Boot, Faulenzen, „Lift & Drop“ an Kanten, Eisangeln |

Physik-Check (trimesh):
- Beide Teile sind wasserdicht.
- Plastikvolumen 3,15 cm³, Verdrängung 3,34 cm³.
- Schwerpunkt bei x ≈ 7,6 mm. Die Achse liegt bei x = 5 mm, also bewusst 2,6 mm daneben: Diese Unwucht erzeugt den Druckpuls.
- Für mehr Tempo beim Absinken eine 6-mm-Wolframkugel einsetzen (+1,3 g).

## Druckeinstellungen
- PLA oder PETG, 0,2 mm Schichthöhe, Düse 0,4 mm.
- 3 Perimeter, 100 % Füllung. Bei dünnen Flügeln wird die Füllung ohnehin massiv. Ist der Köder zu schwer, kann die Nuss mit 30 % Gyroid gedruckt werden.
- **Beide Teile mit der Teilungsebene aufs Bett legen**, ohne Stützen:
  - `stl/001-ahornflieger-base.stl` (Flügel und untere Nuss-Schale)
  - `stl/001-ahornflieger-cap.stl` (obere Nuss-Schale)

## Teile & Montage
**Stückliste:**
- 1 Stahlkugel Ø 6 mm
- 1 Stück 1,75-mm-Filament, ca. 4 mm lang, als Passstift
- 8 cm Edelstahldraht Ø 0,8 mm
- 2 Glas- oder Messingperlen Ø 3 mm
- 1 Sprengring Gr. 1
- 1 Einzelhaken Gr. 6–8, schonhakig empfohlen
- wasserfester 2K-Epoxidkleber, Lack

**Montage:**
1. Die Bohrung (Ø 1,2 mm) in beiden Teilen mit einem 1,2-mm-Bohrer von Hand nachdrehen.
2. Die Kugel in die Tasche der Unterschale legen und den Filamentstift ins Passloch stecken.
3. Einen Draht als Lehre durch beide Bohrungen schieben. Dann die Schalen verkleben, ohne dass Kleber in die Bohrung läuft. Danach den Lehrdraht herausziehen.
4. Den Köder lackieren, auch die Teilungsnaht versiegeln.
5. Eine Öse an den Draht biegen und eine Perle auffädeln. Dann den Körper und die zweite Perle auffädeln und die Hakenöse biegen. Der Körper muss sich leicht drehen.
6. Den Sprengring mit dem Haken an die untere Öse hängen, die Schnur an die obere.

## Parameter zum Anpassen
| Variable | Wirkung |
|---|---|
| `wing_L`, `wing_max` | Größere Flügelfläche: langsameres Absinken, mehr Rotation |
| `t_le` / `t_te` | Dickenunterschied zwischen Vorder- und Hinterkante bestimmt, wie stark er rotiert |
| `ball_d`, `ball_x` | Gewicht und dessen Lage |
| `bore_x`, `bore_y` | Abstand der Achse zum Schwerpunkt: näher heißt ruhiger, weiter heißt stärkerer Puls |
| `fn` | Auflösung; zum Export `-D fn=96` verwenden |

## Ideen für Varianten
- Zwei Ahornflieger gegenläufig auf einem Draht, als drallfreier Doppelrotor.
- Ein Flügel mit Fensterchen für Reflexfolie, damit er bei jeder Umdrehung blitzt.
- Ein großer Ahornflieger mit 120 mm Flügellänge als Hechtköder für Wels und Hecht im Freiwasser.
