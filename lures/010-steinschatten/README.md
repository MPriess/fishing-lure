# 010 – Steinschatten

![Vorschau](preview.png)

## Konzept
Ein Strömungsköder, der **im Stand schwimmt**. Vorn sitzt ein beschwerter, senkrechter **„Stein“**, ein Rundkörper mit Ø 14 mm. In der Strömung löst er eine Kármánsche Wirbelstraße ab, genauso wie ein echter Stein im Bach. Dahinter hängt an einer frei drehenden Öse ein **flacher TPU-Fisch**, der zum Schwanz hin immer dünner und weicher wird. Er sitzt genau dort, wo Forellen hinter Steinen stehen, etwa 1,5–2 Steindurchmesser stromab. Die abwechselnd links und rechts vorbeiziehenden Wirbel versetzen ihn **passiv in den typischen Schlängellauf**, den „Kármán-Gang“. Er pendelt mit dem Kopf zwischen den Wirbeln und schlägt mit dem Schwanz im Takt der Wirbel.

Biologisch ist das gut belegt. Ein *toter* Fisch hinter einem Zylinder schwimmt im Strömungskanal passiv stromauf, weil sein biegsamer Körper mit den Wirbeln mitschwingt (Beal et al. 2006). Lebende Forellen halten so teils ganz ohne Muskelarbeit ihre Position (Liao et al.).

Der Köder imitiert damit das Bild, das ein Raubfisch täglich sieht: **ein kleiner Fisch, der im Strömungsschatten eines Steins steht**. Er arbeitet, ohne dass man ihn einholt; das Wasser macht die Arbeit.

## Was ist neu?
- **Kernidee:** Ein Köder, der Wirbelablöser und passiven „Kármán-Gänger“ zu *einer* Einheit vereint. Der Fischkörper schwimmt dabei **nicht durch eigene Aktion beim Einholen**, sondern zieht Energie aus der Wirbelstraße des eigenen Steins, ganz ohne Ruder, Tauchschaufel oder Motor.
- **Abgrenzung:**
  - *Köder 003 „Wirbelharfe“* nutzt die Wirbel eines Kiels, um einen *starren* Körper zu schaukeln.
  - *Gummifische* brauchen Zug, ihr Schaufelschwanz arbeitet nur in der Anströmung des eigenen Körpers.
  - *Wobbler in der Strömung* arbeiten über die Tauchschaufel.
  - Einen Köder mit eigenem vorgelagerten Wirbel-Hindernis wurde nicht gefunden.
- **Recherche (11.12.2026):** Gesucht wurde nach „lure flexible fish behind cylinder bluff body vortex wake swims passively current stationary Kármán gait“. Gefunden wurde nur Forschung, aber kein Köder:
  - [Beal et al. 2006, Passive propulsion in vortex wakes](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/A431EC18AAEDA78CC6572FB62A249005/S0022112005007925a.pdf/passive-propulsion-in-vortex-wakes.pdf)
  - [Liao 2004, Neuromuscular control of trout in a vortex street](https://pubmed.ncbi.nlm.nih.gov/15339945/)
  - [Simulationen zum Kármán-Gang flexibler Platten](https://www.nature.com/articles/s41598-022-16181-8.pdf)

  Verworfen wurden vier andere Ideen:
  - ein magnetisch zentrierter Gelenk-Swimbait (gibt es als Produkt, Shimano Armajoint)
  - ein Köder, der beim Abriss eine Bergungsboje freigibt (US4290159)
  - ein gyroskopischer Seitwärts-Darter (bei Ködergröße physikalisch zu schwach)
  - eine Sanduhr-Gewichtsverlagerung (Granulat fließt nicht „bergauf“, deshalb kein Zyklus)

## Physik in Zahlen
- **Wirbelfrequenz** f = St · v / D mit St ≈ 0,2 und D = 14 mm:

| Strömung | 0,3 m/s | 0,5 m/s | 0,8 m/s | 1,0 m/s |
|---|---|---|---|---|
| Wirbel pro Sekunde (je Seite) | 4,3 Hz | 7,1 Hz | 11,4 Hz | 14,3 Hz |
| Reynoldszahl | 4 200 | 7 000 | 11 200 | 14 000 |

- **Wellenlänge der Wirbelstraße** λ ≈ D / St ≈ 70 mm. Der Fisch ist mit 52 mm Rumpf ≈ 0,75 λ lang, also eine Größe, bei der Körper und Wirbel im Takt laufen.
- **Biegeweichheit:** Die Dicke fällt von 4,5 mm am Kopf auf 1,0 mm am Schwanzstiel. Die Biegesteifigkeit sinkt dadurch um den Faktor ~90, und der Schwanz folgt schon kleinen Querkräften.
- **Aufrecht:** Der Schwerpunkt des Steins liegt bei z ≈ 8,5 mm, die Drahtachse bei 12,2 mm. Der Stein hängt deshalb senkrecht und kippt nicht auf die Seite.

## Steckbrief
| | |
|---|---|
| Kategorie | Strömungsköder (stationär) / Fisch-Trailer |
| Zielfisch | Bachforelle, Äsche, Döbel, Barbe; Barsch in Buhnen |
| Maße | Stein Ø 14 × 18 mm, Fisch 64 mm (mit Flosse), Gesamtlänge ≈ 90 mm |
| Gewicht (berechnet) | Stein 6,5 g (2 Stahlkugeln Ø 8), Fisch 2,3 g, gesamt ≈ 9,4 g |
| Verhalten | **sinkend**: Stein netto +3,7 g, Fisch +0,4 g (nahezu schwebend) |
| Technik | Stromab gestellt halten oder langsam treiben lassen; am Seitenarm-Paternoster vor Steinpackungen, Buhnenköpfen, Brückenpfeilern; in Stillwasser sehr langsam einholen (≈ 0,3 m/s) |

Physik-Check: Beide Teile sind wasserdicht, saubere Volumen und je ein zusammenhängender Körper (trimesh).

## Druckeinstellungen
**Stein** `stl/010-steinschatten-stone.stl`:
- PETG, stehend drucken, Kugeltasche unten offen, ohne Stützen.
- 3 Perimeter, 30 % Füllung.

**Fisch** `stl/010-steinschatten-fish.stl`:
- **TPU 85A** (am besten) oder 95A.
- Flach liegend drucken, ebene Seite unten, ohne Stützen.
- 2 Perimeter, 30 % Füllung, sodass er nahezu schwebt. 100 % Füllung macht ihn steifer und schwerer.

## Teile & Montage
**Stückliste:**
- 2 Stahlkugeln Ø 8 mm
- 8 cm Edelstahldraht Ø 0,8 mm
- 1 Wirbel Gr. 14
- 1 kleiner Sprengring Gr. 0
- 10 cm geflochtene Schnur (ca. 10 kg) als Hakenvorfach (Assist)
- 1 Einzelhaken Gr. 10–12 ohne Widerhaken (Salmoniden!)
- Epoxid, Lack (der Stein marmoriert grau, der Fisch als Elritze oder Jungforelle)

**Montage:**
1. Die Kugeln von unten in den Stein schieben und die Öffnung mit Epoxid verschließen.
2. Den Draht durch die Steinbohrung führen. Vorne eine Schnuröse biegen. Hinten den Draht **gap · D ≈ 22 mm** hinter der Steinmitte zu einem kleinen Ring biegen.
3. Den Fisch mit der Kopföse in diesen Ring hängen. Er muss sich frei nach links und rechts drehen können. Ein Sprengring Gr. 0 als Zwischenglied macht ihn noch freier.
4. Das Hakenvorfach am Drahtring befestigen, an der Bauchlasche des Fisches **lose** durchführen und den Einzelhaken anknoten. Der Haken hängt unter dem Fisch und hindert den Körper nicht am Schlängeln.
5. Testen: den Köder in einem Bach oder unter dem Wasserhahn in die Strömung halten. Der Fisch sollte deutlich pendeln. Wenn nicht, `gap` (1,2–2,2 D) oder die Fischsteifigkeit (`t_tail`, TPU-Härte) anpassen.

## Parameter zum Anpassen
| Variable | Wirkung |
|---|---|
| `D` | Steindurchmesser: größer heißt langsamere, kräftigere Wirbel. Dann `fish_L` ≈ 3,7 · D mitskalieren |
| `gap` | Abstand Stein → Fisch (in D); Optimum meist 1,5–2 D |
| `t_head`, `t_tail` | Biegeweichheit des Fisches |
| `fish_L`, `fish_h` | Fischgröße |
| `ball_d` | Gewicht (stärkere Strömung braucht mehr Gewicht oder ein Zusatzblei am Paternoster) |

## Ideen für Varianten
- Ein Stein mit Lockstoffkammer: Die Duftspur zieht genau durch die Wirbelstraße zum Fisch.
- Zwei Fische versetzt hinter einem breiteren Stein, als kleiner Schwarm im Strömungsschatten.
- Eine Version für Meerforellen an der Küste mit einem flachen „Seegras-Stein“.
