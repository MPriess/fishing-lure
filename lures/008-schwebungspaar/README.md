# 008 – Schwebungspaar

![Vorschau](preview.png)

## Konzept
Zwei schlanke Mini-Wobbler (53 mm) schwimmen **nebeneinander an einem Joch**. Jeder Körper hängt mit einer Drahtöse gelenkig am Joch und wobbelt mit seiner eigenen Tauchschaufel. Die beiden Schaufeln sind absichtlich **verstimmt**: Körper A hat eine kürzere Schaufel und wobbelt schneller, Körper B eine längere und wobbelt langsamer. In der Mitte verbindet eine weiche **TPU-Mäanderfeder** die beiden Rücken. Zwei leicht verstimmte, schwach gekoppelte Schwinger erzeugen eine **Schwebung**, wie zwei Pendel an einer gemeinsamen Schnur. Die Schwingungsenergie wandert dabei hin und her: Mal wobbeln beide **gleichphasig** nebeneinander, dann laufen sie **gegenphasig** auseinander und wieder zusammen, mal schlägt nur einer stark aus. Für den Raubfisch sieht das aus wie zwei Beutefische, die mal im Gleichtakt ziehen und sich mal zanken. Die Druckwelle schwillt dabei im Schwebungstakt an und ab, statt gleichförmig zu brummen.

## Was ist neu?
- **Kernidee:** Die Aktion entsteht durch eine *Schwebung zweier gekoppelter, absichtlich verstimmter Oszillatoren*. Ein langsamer, sich wiederholender Wechsel der Bewegungsmuster entsteht dadurch ganz ohne Zutun des Anglers beim gleichmäßigen Einholen. Mit Verstimmung und Federhärte lässt sich die Schwebungsfrequenz einstellen.
- **Abgrenzung:**
  - *Twin-Minnow-Gummiköder* (zwei Gummifische nebeneinander auf einem Jigkopf) bewegen sich unabhängig voneinander und ohne Kopplung oder Verstimmung.
  - *Gegliederte Wobbler* (zweiteilig hintereinander, z. B. US 12,433,273 B2) koppeln Kopf und Schwanz in Reihe.
  - *Umbrella- und Schwarm-Rigs* tragen mehrere unabhängige Köder.
  - Ein seitliches Paar harter Wobbler mit Federkopplung und verstimmten Schaufeln wurde nicht gefunden.
- **Recherche (11.12.2026):**
  - Gesucht wurde nach „twin body crankbait two bodies side by side connected flexible bridge each with lip coupled wobble“. Gefunden wurden nur der Gummi-Twin-Minnow, gegliederte Wobbler und das genannte Patent für einen zweiteiligen Körper.
  - Verworfen wurden zwei Alternativen:
    - ein Frosch- oder Mausköder, dessen Beine ein Propeller antreibt (US3791064, US2444707, US2607151)
    - ein Köder mit Luftkammer, deren Auftrieb sich mit der Tiefe ändert (US5355613, US3973350, US9738361)

## Physik in Kürze
- Wobbelfrequenz eines Mini-Minnows bei 0,5 m/s: grob 6–10 Hz. Die längere Schaufel B (13 statt 11 mm) senkt die Frequenz um ca. 10–15 %.
- Die **Schwebungsfrequenz** ist f_A − f_B ≈ **0,7–1,5 Hz**. Zu sehen ist das als Wechsel zwischen „synchron“ und „gegeneinander“ etwa einmal pro Sekunde.
- Damit die Schwebung erhalten bleibt, muss die Feder **schwach** koppeln. Ist sie zu steif, rasten beide Körper auf eine gemeinsame Frequenz ein. Ist sie zu weich, laufen die Körper unabhängig. Feinjustiert wird über `spring_turns`, `spring_amp` und `spring_t`.

## Steckbrief
| | |
|---|---|
| Kategorie | Wobbler (Doppelkörper, suspending) |
| Zielfisch | Barsch, Forelle, Döbel, Rapfen |
| Maße | 2 × 63 mm (mit Flosse), Spurbreite 25 mm, Höhe 14 mm |
| Gewicht (berechnet) | je Körper ≈ 3,2–3,4 g; mit Joch und Feder ≈ 8 g gesamt |
| Verhalten | **suspending bis langsam sinkend**: 15 % Füllung ergibt netto +0,01 g (schwebt), 25 % Füllung +0,19 g |
| Gewässer / Technik | Gleichmäßig einholen, auch Stop-and-go, Lauftiefe ca. 0,5–1 m; schonende Einzelhaken |

Physik-Check (trimesh):
- Alle sechs Teile sind wasserdicht und bilden saubere Volumen, jedes als zusammenhängender Körper.
- Volumen: Körper 2,8 cm³, Joch 1,1 g, Feder 0,23 g.

## Druckeinstellungen
**Körperhälften** `008-schwebungspaar-right.stl` und `008-schwebungspaar-left.stl`:
- **Je 2× drucken**, für zwei Körper.
- Teilungsfläche aufs Bett, ohne Stützen.
- PLA oder PETG, 3 Perimeter, **15 % Füllung** (suspending).

**Tauchschaufeln** `lipA` (kurz) und `lipB` (lang):
- Je 1×, flach, PETG, 100 % Füllung.
- Am besten in zwei Farben drucken, damit du A und B unterscheiden kannst.

**Joch** `008-schwebungspaar-yoke.stl`:
- Flach, PETG, 100 % Füllung.

**Feder** `008-schwebungspaar-spring.stl`:
- **TPU 95A**, flach, 100 % Füllung.

## Teile & Montage
**Stückliste:**
- Edelstahldraht Ø 0,8 mm: 1 × 8 cm für das T-Joch, 2 × 7 cm für die Körperdrähte, 2 × 1,5 cm für die Federzapfen
- 2 Stahlkugeln Ø 4,5 mm
- 4 Stücke 1,75-mm-Filament à 3,5 mm als Passstifte
- 2 Sprengringe Gr. 0
- 2 Einzelhaken Gr. 10–12, schonhakig
- 2K-Epoxid, Lack

**Montage:**
1. **Joch:** Den Draht T-förmig biegen. Die vordere Schnuröse ragt vorne heraus, die beiden seitlichen Arme enden je in einer kleinen Öse. Den Draht in die Rinne legen und mit Epoxid vergießen.
2. **Körper:** Jeden Körperdraht so biegen, dass die Bugöse **in die Arm-Öse des Jochs eingehängt** ist, wie ein Kettenglied. Diese Verbindung ist das Gelenk. Hinten eine Schwanzöse biegen; eine Bauchöse an der Bauchbohrung als Wickel ergänzen.
3. Draht, Kugel und Passstifte in eine Hälfte legen, die zweite aufkleben.
4. **Schaufel A** in Körper A und **Schaufel B** in Körper B einkleben.
5. Die Federzapfen in die Rückenlöcher kleben (1,5 cm Draht, 3 mm überstehend). Die TPU-Feder aufstecken und die Zapfenenden umbiegen.
6. Lackieren, z. B. zwei unterschiedliche Barsch- oder Ukelei-Dekore. Die Haken an die Schwanz- oder Bauchösen hängen. **Für Hecht ungeeignet**, denn das Joch ist für kleine Köder ausgelegt.

## Parameter zum Anpassen
| Variable | Wirkung |
|---|---|
| `lipA_len`, `lipB_len` | **Verstimmung:** größere Differenz heißt schnellere Schwebung; gleiche Länge gibt keine Schwebung |
| `spring_turns`, `spring_amp`, `spring_t` | Kopplungsstärke: weicher heißt deutlichere Schwebung; zu steif rasten die Körper ein |
| `spacing` | Abstand der Körper |
| `lip_ang` | Lauftiefe |
| `ball_d` | Trimm (4,5 mm schwebend, 6 mm sinkend) |

## Ideen für Varianten
- Drei Körper mit drei Stimmungen ergeben eine komplexe Schwebung mit drei Frequenzen, wie ein kleiner Schwarm.
- Einen Körper deutlich kleiner bauen, als Mutter und Jungfisch.
- Die Feder durch eine Klapper-Brücke ersetzen: Gegenphasig schlagen die Körper an und klicken im Schwebungstakt.
