# 047 – Ringelwurm

![Vorschau](preview.png)

## Konzept

Ein flacher Egel, der aus **8 Schnapp-Zellen** besteht. Er wird in einem Stück flach aus PETG gedruckt, ohne Montage der Zellen.

Jede Zelle ist ein Paar vorgekrümmter Biegebalken mit h/t = 1,8. Eine solche Zelle ist **monostabil, aber mit Hysterese**:
- Unter Zug bleibt sie steif, bis die Kraft F_aus erreicht ist. Dann **schnappt sie mit einem Klick** um etwa 1,3 mm auf.
- Zurück springt sie erst, wenn die Kraft unter F_ein ≈ 0,4·F_aus fällt, wieder mit Klick.

Die Balkenbreite steigt vom Kopf zum Schwanz von 0,8 auf 1,2 mm, damit steigt auch F_aus von 0,25 auf 0,37 N. Am Schwanz sitzt ein Saugnapf als Bremsscheibe. So entsteht folgendes Verhalten:

- **Langsames Einholen** (0,3 m/s): Alle Ringe bleiben zusammen, der Egel läuft als ruhiges Band.
- **Twitch:** Eine **Klick-Salve läuft als Streckwelle vom Kopf zum Schwanz**. Der Wurm wird in etwa 30 ms um bis zu 12 mm länger, Ring für Ring.
- **Stopp:** Eine zweite Salve folgt, die Ringe ziehen sich wieder zusammen, ebenfalls vom Kopf zum Schwanz. Das ist die peristaltische Bewegung eines kriechenden Wurms oder Egels.
- **Die Twitch-Stärke wählt die Zahl der Ringe:** Ein schwacher Zupfer streckt nur 2 Ringe am Kopf, ein kräftiger alle 8. Der Angler „spielt“ also die Länge der Welle und die Zahl der Klicks.

![Mechanik](mechanik.png)

*Zwei Zellen von oben: Querriegel, zwei Kosinusbalken (Scheitel zum Kopf) und der Schieber zur nächsten Zelle.*

## Was ist neu?

**Kernidee:** Ein Köderkörper als **abgestufte Kette monostabiler Schnapp-Zellen**, also ein mechanisches Metamaterial. Ein einzelner Zug wird so in eine zeitlich gestaffelte Folge von Schnapp-Ereignissen zerlegt: eine laufende Streckwelle mit Klick-Takt. Die Twitch-Stärke bestimmt, wie viele Ringe mitmachen.

**Abgrenzung (Markt-Check):**
- Würmer, die sich bei Zug strecken, gibt es, z. B. [US4890412 „Life-like fish lure“](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/4890412): Ein Kragen klappt beim Ziehen ein und der Körper streckt sich. Das ist **kontinuierlich und ohne Schnappen, Klicks oder Abstufung**. [US6138399](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/6138399) ist ein gewendelter Wurm.
- Peristaltik mit bistabilen Origami-Segmenten gibt es nur in der Robotik-Forschung ([arXiv 1906.04091](https://ar5iv.arxiv.org/html/1906.04091)). Als Köder habe ich sie nicht gefunden.
- Im Katalog gibt es Formänderung durch Zug, etwa 021 Igelwurm (Kirigami) und 016 Pulsfisch (auxetisch), aber stetig. Die Knackquappe (029) hat einen einzelnen bistabilen Streifen, angeregt durch die Strömung. Neu sind hier die abgestufte Zellkette, das Schnappen unter Kraftsteuerung mit Hysterese und die laufende Welle.

## Physik in Zahlen

Kennlinie je Zelle nach Qiu/Lang/Slocum (2004), Modus 1:
F = U·c·D·((D−1,5)² + a), mit c = 1,5·π⁴·Q², a = 4/(3Q²) − ¼, D = x/h, U = 2·E·I·h/l³.

| Größe | Wert |
|---|---|
| Balken | t = 0,40 mm, l = 24 mm, h = 0,72 mm (Q = 1,8), b = 0,8 … 1,2 mm |
| PETG | E ≈ 2,0 GPa |
| Schnappkraft „aus“ (Zelle 1 → 8) | 0,25 → 0,37 N bei D = 0,56 |
| Rückschnappkraft „ein“ | 0,10 → 0,15 N bei D = 1,44 |
| Sprung je Zelle | D 0,56 → 1,9, also ≈ 1,0 mm (bis ≈ 1,6 mm bei voller Dehnung) |
| Biegedehnung im Balken | ≈ 1,0 % (PETG-Streckgrenze ≈ 4 %) |
| **Simulation** (8 Massen, nichtlineare Federn, Widerstand, `ringelwurm_sim.py`) | Twitch 1,0 m/s: 0 Ringe · **1,2 m/s: 2 Ringe, 4 Klicks** · **1,6 m/s: alle 8 Ringe, 18 Klicks**. Die Welle läuft vom Kopf zum Schwanz in ≈ 30 ms. Bei 0,3 m/s Einholen gibt es keine Klicks. |
| Masse | Band 2,35 g · Saugnapf 0,59 g · Kopf PLA 1,9 g · Wolfram Ø6 2,18 g · Draht und Haken 0,6 g → **≈ 7,6 g** |
| Verdrängung | ≈ 4,9 ml → **sinkt mit ≈ +2,7 g**, Kopf voran |
| Länge | ≈ 117 mm (Kopf 30 + Band 76 + Saugnapf) · Breite 27 mm |

![Simulation](ringelwurm-sim.png)

## Steckbrief

- **Kategorie:** Jig-Trailer / Faulenzer-Köder / Twitchbait für den Grund
- **Zielfisch:** Barsch, Zander, Forelle, Aland. Egel sind eine natürliche Beute.
- **Führung:** Faulenzen und Jiggen mit unterschiedlich harten Zupfern. Kurz anzupfen bringt 2–3 Klicks, kräftig anschlagen bringt die volle Salve.
- **Gewicht:** ≈ 7,6 g

## Druckeinstellungen

| Teil | Material | Lage | Schicht | Hinweis |
|---|---|---|---|---|
| `047-ringelwurm-band.stl` | **PETG** (oder PA) | flach | **0,2 mm** | 0,4-mm-Düse, Arachne-Wände, damit die 0,4-mm-Balken als eine Bahn gedruckt werden. 100 % Infill, keine Stützen, kein Bügeln. Nach dem Druck jede Zelle einmal von Hand auseinanderziehen, bis sie schnappt. |
| `047-ringelwurm-paddle.stl` | PETG | Scheibe unten | 0,2 mm | Nabe nach oben |
| `047-ringelwurm-head_top.stl` / `-head_bottom.stl` | PLA | Teilungsfläche unten | 0,16 mm | 75 % Infill, ohne Stützen |

## Teile & Montage

1. Draht: Edelstahl 0,8 mm nach `wpath` biegen. Vorn die Schnuröse, unten die Bauchöse, beide innen Ø 1,6.
2. Wolframkugel Ø6 und Draht in die untere Kopfhälfte legen. Die Kopfplatte des Bands in den Schlitz stecken und zwei Filamentstifte (1,75 mm) durch Kopf und Platte führen. Die obere Hälfte aufkleben (CA oder 2K).
3. Saugnapf auf die Schwanzzunge kleben.
4. **Haken:** Einzelhaken Gr. 4–1 am **Sprengring** an der Bauchöse, Hakenspitze nach hinten (wahlweise ein kleiner Drilling Gr. 8). Die Last im Drill geht nur über Kopf und Draht, **nie über das Band**.
5. Variante Stinger am Schwanz: Nur mit einem Geflechtvorfach (≥ 10 kg), das vom Bauchauge **außen** am Band entlang lose zum Saugnapf läuft. Es braucht 15 mm Durchhang, damit die Welle nicht blockiert.

## Parameter

| Parameter | Bedeutung |
|---|---|
| `n` | Zellenzahl |
| `t`, `Q`, `l` | Balkengeometrie. Achtung: Q muss zwischen 1,16 und 2,31 bleiben, sonst wird die Zelle bistabil oder schnappt nicht mehr. |
| `b0`, `b1` | Abstufung der Balkenbreite |
| `sb`, `gapS`, `c0` | Abstände |
| `pd` | Saugnapfgröße |
| `prof`, `ball`, `wpath` | Kopf |

`part` = `band` | `paddle` | `head_top` | `head_bottom` | `all` | `cut` | `zelle`

Weichere Klicks und schon bei sanften Zupfern: `b0`, `b1` verkleinern oder `l` vergrößern.

**Geprüft:**
- Alle STLs wasserdicht und je 1 Körper. Das Band ist ein durchgehendes Teil.
- Spalt Balkenscheitel–Riegel 0,6 mm, Luft zwischen den Segmenten 2,4 mm (Hub ≤ 1,7 mm).
- Kopfwände um Wolfram, Draht, Stifte und Schlitz ≥ 1,2 mm. Ausnahmen sind nur die gewollten Drahtaustritte und die Schlitzmündung.
- Ösen innen Ø 1,6.

## Offene Punkte

- Wie gut sich die 0,4-mm-Balken drucken lassen und wie lange sie halten, ist der Knackpunkt. Wichtig sind Slicer-Einstellungen, die einbahnige Wände zulassen. PETG und PA sind gut, PLA wird spröde.
- Die reale Kennlinie weicht vom Modell ab (Druckgenauigkeit). Die Schnappkräfte also mit einer Federwaage nachmessen und bei Bedarf `b0`/`b1` anpassen.
- Wie laut die Klicks unter Wasser sind, ist noch nicht gemessen.
- Wie stabil der flache, offene Körper im Lauf ist (Flattern bei schnellem Einholen), ist im Becken zu prüfen.

## Ideen für Varianten

- Eine Haut aus dünnem TPU über die Rahmen ziehen, als geschlossener Egel mit einer Welle, die man sieht.
- Die Abstufung umdrehen, damit die Welle vom Schwanz zum Kopf läuft.
- 12 Zellen für einen Hechtköder.
- Zwei Bänder übereinander mit verschiedenen Klickfrequenzen.

*Lizenz: CC BY-SA 4.0*
