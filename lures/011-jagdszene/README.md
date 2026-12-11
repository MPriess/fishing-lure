# 011 – Jagdszene

![Vorschau](preview.png)

## Konzept
Ein Köder-Gespann, das **eine Verfolgungsjagd aufführt**. Vorn schwimmt ein kleiner Beutefisch (Rotauge, 64 mm), dahinter ein junger Hecht (82 mm). Der Hecht **gleitet auf einer Drahtschiene**, die an der Schwanzöse der Beute hängt. Zwei Kräfte wirken gegeneinander:
- Ein weicher **Elastikzug** zwischen Beuteschwanz und Jägerkopf zieht den Jäger nach vorn. Das ist ein Stipp-Gummi oder die mitgelieferte TPU-Mäanderfeder.
- Die **große Tauchschaufel** des Jägers erzeugt Strömungswiderstand und drückt ihn nach hinten.

Der Abstand zwischen beiden hängt deshalb vom Tempo ab:
- **Twitch oder Zupfer:** Die Beute schießt davon, der Widerstand des Jägers steigt mit v², und **der Abstand wächst** auf bis zu 40 mm.
- **Pause:** Der Widerstand fällt weg, und der Gummizug katapultiert den Jäger nach vorn, bis er **an die Beute heranschnappt**.

Bei jedem Zupfer gibt es also eine Attacke. Das zielt auf **Futterneid und Konkurrenz**: Ein großer Raubfisch sieht, wie ein Konkurrent gerade eine Beute stellt. Solche Situationen senken nachweislich die Vorsicht der Räuber und verkürzen ihre Reaktionszeit (siehe Recherche).

## Was ist neu?
- **Kernidee:** Eine *dynamische Räuber-Beute-Szene*, deren Abstand sich aus Elastikzug gegen Strömungswiderstand passiv mit dem Tempo ändert. Der Jäger „jagt“ und „schnappt“ im Rhythmus der Rutenführung, und zwar auf einer Schiene, nicht frei an einem Vorfach.
- **Abgrenzung:**
  - *Tandem- und Schwarm-Rigs* (Umbrella-Rigs, Teaser-Ketten) halten mehrere Köder in festem Abstand, alle als Beute.
  - *Köder 008 „Schwebungspaar“* sind zwei gleichartige Beutefische nebeneinander mit Schwingungskopplung.
  - Gefunden wurden nur Artikel über Futterneid als Auslöser, kein Köder, der eine Jagd mit variablem Abstand darstellt.
- **Recherche (11.12.2026):**
  - Gesucht wurde nach „lure small predator fish chasing baitfish two bodies tandem chase scene competitive feeding trigger“. Gefunden wurden nur Fachartikel über Futterneid, die genau diesen Auslöser beschreiben: [The Fisherman: Feeding Competition](https://www.thefisherman.com/article/breaking-it-down-feeding-competition/) und [Bait ball](https://en.wikipedia.com/wiki/Bait_ball). Einen Köder fand die Suche nicht.
  - Verworfen wurden zwei Alternativen:
    - Kiemendeckel, die sich bewegen; die gibt es schon, z. B. beim Acme Hyper-Glide und in US9271481
    - eine Farbänderung über die Schnurspannung (US4676020)

## Physik in Zahlen
Widerstand der Jägerschaufel (15 × 16 mm, ~30° angestellt, c_w ≈ 1,2) gegen eine Zugfeder mit **k ≈ 4 N/m**:

| Tempo | 0,3 m/s | 0,5 m/s | 1,0 m/s | 1,5 m/s (Twitch-Spitze) |
|---|---|---|---|---|
| Widerstand | 6 mN | 16 mN | 65 mN | 146 mN |
| Abstand Beute → Jäger | +1 mm | +4 mm | +16 mm | +36 mm (max. 40) |

Gleichmäßig langsam eingeholt bleibt der Jäger dicht hinter der Beute, er „verfolgt“. Erst die Twitch-Spitzen reißen die beiden auseinander, und in jeder Pause folgt der Vorstoß.

**Federtest ohne Messgerät:** Ein Gewicht von 10 g an den Elastikzug hängen. Er soll sich um ca. 25 mm dehnen; das entspricht k ≈ 4 N/m.

## Steckbrief
| | |
|---|---|
| Kategorie | Swimbait-Gespann (Beute + Verfolger) |
| Zielfisch | Hecht, Zander, großer Barsch, Rapfen |
| Länge | Beute 64 mm + Abstand 0–40 mm + Jäger 82 mm ≈ 15–19 cm |
| Gewicht (berechnet) | Beute ≈ 4,7 g, Jäger ≈ 6,3 g, Schiene und Haken ≈ 1,5 g, gesamt ≈ 12,5 g |
| Verhalten | Beute **schwebend** (30 % Füllung, netto +0,03 g), Jäger **leicht schwimmend** (−0,5 g). In der Pause steigt der Jäger ein wenig, wie beim Angriff von schräg unten. |
| Technik | Twitchen und Jerken mit deutlichen Pausen, an Krautkanten und im Freiwasser |

Physik-Check: Alle sieben Teile sind wasserdicht, saubere Volumen und je ein zusammenhängender Körper (trimesh).

## Druckeinstellungen
- **Körperhälften** `prey_r/prey_l` und `pred_r/pred_l`:
  - Teilungsfläche aufs Bett, ohne Stützen.
  - PLA oder PETG, 3 Perimeter, **30 % Füllung**.
- **Tauchschaufeln** `lip_prey` (klein) und `lip_pred` (groß): flach, PETG, 100 % Füllung.
- **Feder** `spring`: TPU 95A, flach, optional. Ein Stipp-Gummi ist einfacher abzustimmen.

## Teile & Montage
**Stückliste:**
- Edelstahldraht: 7 cm Ø 0,8 mm für die Beute, 12 cm Ø 1,0 mm für die **Schiene**
- 2 Stahlkugeln Ø 4,5 mm
- 4 Stücke 1,75-mm-Filament als Passstifte
- 2 Perlen Ø 3 mm als Stopper
- 1 Quetschhülse oder Schrumpfschlauch
- Stipp-Gummi (Hohlgummi, ca. Ø 1,0 mm, 6 cm), alternativ die TPU-Feder
- 1 Einzelhaken Gr. 4 am Beutebauch, 1 Drilling Gr. 4 an der Schienenspitze (schonhakig: auch hier Einzelhaken)
- Epoxid, Lack (Rotauge silbern mit roten Flossen; Hecht grün-gelb gebändert)

**Montage:**
1. **Beute:** Den Draht mit Schnuröse vorn und Schwanzöse hinten biegen und die Bauchöse als Wickel anbringen. Draht, Kugel und Stifte einlegen, verkleben und die kleine Schaufel einsetzen.
2. **Jäger:** Kugel und Stifte einlegen, die Hälften verkleben. Die **Gleitbohrung muss frei bleiben**: vorher einen 1,0-mm-Draht als Lehre einlegen und nach dem Aushärten herausziehen. Die große Schaufel einkleben und einen 1,5 cm langen Zapfen oben in den Kopf kleben.
3. **Schiene:** Den 1,0-mm-Draht vorn zu einer Öse biegen, die in die Schwanzöse der Beute greift wie ein Kettenglied, damit die Beute frei wobbeln kann. Eine Perle als vorderen Stopper aufschieben, dann den Jäger auffädeln. Hinten eine Perle als Endstopper setzen, die Hakenöse biegen und den Drilling einhängen.
4. **Elastikzug:** Vom Beute-Schwanzring zum Jäger-Kopfzapfen spannen. Im Ruhezustand liegt der Jäger am vorderen Stopper an.
5. Den Federtest machen (siehe oben). In der Badewanne prüfen: Bei einem schnellen Zug muss der Jäger deutlich zurückfallen.

**Hinweis:** Der Gleitweg des Jägers beträgt rund 40 mm. Die Schiene läuft durch die Schwanzflosse des Jägers; dort ist die Flosse geschwächt, deshalb bei Bedarf `pred` dicker skalieren.

## Parameter zum Anpassen
| Variable | Wirkung |
|---|---|
| `lip_pred` | Größere Jägerschaufel: mehr Widerstand, der Jäger fällt schon bei langsamem Tempo zurück |
| `rail_len` | Maximaler Abstand (Gleitweg) |
| Federhärte (Gummi bzw. TPU-Meander) | Weicher: größere Abstände; härter: der Jäger klebt an der Beute |
| `prey`, `pred` | Körperformen; z. B. Barsch statt Hecht als Jäger |
| `prey_ball`, `pred_ball` | Trimm |

## Ideen für Varianten
- Ein Barsch jagt Grundeln am Grund, kombiniert mit Köder 005 als Beute.
- Zwei kleine Jäger links und rechts auf zwei Schienen, als Rudeljagd.
- Eine Oberflächenversion: ein Hecht jagt einen Frosch.
