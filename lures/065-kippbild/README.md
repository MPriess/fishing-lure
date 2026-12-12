# 065 – Kippbild

![Kippbild](preview.png)

> **Claim:** „Er blinzelt – mit jeder Schwingung.“

## Konzept

Ein **Vibe / Blade Bait für das Vertikalangeln auf Winterbarsch**, dessen Flanken wie ein Wackelbild (Lentikular) aus dem 3D-Drucker funktionieren:

- Auf jeder Flanke sitzt eine **klare PETG-Linsenplatte**. Außen ist sie glatt, innen trägt sie fünf waagerechte Zylinderrippen (Teilung 2,0 mm, Radius 1,625 mm).
- Dahinter folgt ein **abgedichteter Luftspalt von 1,75 mm**.
- Darunter liegt die **Streifenebene**: 0,5 mm breite orange Kammzähne in den Nuten des dunklen Kupfer-PLA-Kerns. Pro Linse gibt es 2 Streifenpaare.
- Jede Linse bildet aus Blickrichtung genau einen Streifen ab. Kippt der Köder um die Längsachse (Rollen), wandert der abgebildete Streifen: **alle ≈ 8° wechselt die ganze Flanke zwischen Orange und Dunkel.**

Beim Anheben vibriert die Klinge. Das Rollen von ±10–15° bei 6–10 Hz wird so zu einem **Farbflackern mit 20–60 Wechseln pro Sekunde**. In der Absinkpause genügt schon leichtes Schaukeln für einzelne, deutlich sichtbare „Blinzler“, ganz ohne Bewegung des Köders im Raum.

**Warum er im Winter beim Barsch funktioniert:**
- Im kalten Wasser verfolgt der Barsch wenig und schaut lange hin. Ein Köder, der **auf der Stelle** Signale gibt, passt dazu besser als Strecke. Das Kippbild blinzelt schon bei Rollwinkeln von wenigen Grad, also auch bei sehr sanfter Führung, wie man sie im Winter anbietet.
- Die Vibe-Klinge ist eine bewährte Winter-Vertikaltechnik: mit 23,5 g für 4–15 m Tiefe am Eisloch und vom Boot.
- Ruhe und Flackern lassen sich mit der Führung dosieren. Ein langsames Anheben mit kleiner Amplitude bleibt unter der angenommenen Flimmer-Verschmelzung des kalten Barschauges (≲ 25/s), sodass er einzelne Wechsel sieht. Ein schneller Zug erzeugt Flimmern.
- Orange/Dunkel ist der Winterkontrast in trübem Wasser. Glow-Weiß und Chartreuse decken klares und tiefes Wasser ab.

## Was ist neu?

- **Kernidee:** Ein **gedrucktes Linsenraster** als Köderflanke. Der Farbwechsel entsteht optisch aus der Lage des Köders, ohne bewegliches Teil, ohne Lack-Effekt und ohne Elektronik.
- **Die Luftschicht ist der Trick:** Eine nasse Linse (PETG gegen Wasser, Brechzahlverhältnis 1,18) bräuchte ≈ 5,6 mm Abstand bis zu den Streifen. Deshalb liegen die Rippen innen gegen eine eingeschlossene Luftschicht (PETG gegen Luft). Außen ist die Platte flach, sodass das Wasser die Optik nicht verändert. Die Luft liefert zugleich 0,9 ml Auftrieb und lässt die Klinge beim Absinken leicht taumeln.
- **Alle Teile sind gedruckt:** Linsen, Streifenkamm, Kern und Rückgrat. Die Streifenbreite (0,5 mm) entspricht genau einer Druckbahn mit 0,4-mm-Düse.
- **Abgrenzung:** Holografische Folien und 3D-Wackelbild-Aufkleber kennt man von Kunstködern. Sie sind aber dünne Linsenfolien direkt auf den Streifen und verlieren unter Wasser fast ihre ganze Linsenwirkung. Einen Köder mit **wasserunabhängiger Luftspalt-Linse**, die auf Rollwinkel des Vibes abgestimmt ist, kenne ich nicht. Markt-Check ohne Online-Recherche (Nutzervorgabe), aus Fachwissen. Im [Katalog](../../KATALOG.md) gibt es Flankenblitz nur über Bewegung (063 Zweitakt) oder Reflektoren, nicht über ein Linsenraster.

## Physik in Zahlen

Rechnung: [`linsen.py`](linsen.py) (2D-Raytracing mit Brechung und Totalreflexion, über Blickwinkel und Spaltmaß)

![Mechanik](mechanik.png)

| Größe | Wert |
|---|---|
| Linsenteilung / Radius / Scheitelhöhe | 2,0 / 1,625 / 0,344 mm |
| Paraxiale Brennweite (Rippe gegen Luft) | 2,85 mm |
| Luftspalt (Rippenscheitel → Streifen), Varianten | 1,25 / **1,75** / 2,25 mm |
| Streifen | Orange / Dunkel je 0,5 mm, 2 Paare pro Linse |
| Kontrast (max − min Orange-Anteil) | 0,92 |
| Farbwechsel alle | **8,3°** Rollwinkel (Periode 16,6°) |
| Orange-Anteil bei 0 / 5 / 10 / 15 / 20° | 0,50 / 0,94 / 0,43 / 0,04 / 0,45 |
| Totalreflexions-Anteil (Lichtverlust) | ≤ 0,23 |
| Farbwechsel/s bei 8 Hz, ±10° | ≈ 40 |
| Masse / Volumen / Unterwassergewicht | 23,5 g / 9,3 ml (davon 0,9 ml Luft) / 14,2 gf (ohne Drillinge) |
| Schwerpunkt / Auftriebspunkt x | 2,1 / 2,1 mm (fast deckungsgleich) |
| Hängewinkel (Schwanz tief) vorderes / hinteres Schnurloch | 8,5° / 30° |
| Durchbiegung Linsenplatte bei 1,5 bar (15 m) | ≈ 0,02 mm (vernachlässigbar) |

**Abgestimmt** ist die Optik im Verhältnis: Das Raster ist skaleninvariant. Ein kleineres Raster (p 1,6, R 1,3, Spalt 1,4) liefert denselben Kontrast mit 6,6° Wechselwinkel, braucht aber feinere Streifen (0,4 mm).

**Festigkeit:** Die Schnurlöcher (Rückenlasche) und beide Hakenösen (Bauchlaschen) sitzen im selben **PETG-Rückgrat** (1,6 mm), sodass die Fischlast nicht über Klebung läuft. Schnurlöcher: Rand 1,2 mm, ≈ 60 N. Hakenösen: Rand 1,5 mm, ≈ 80 N (geschätzt).

## Steckbrief

| | |
|---|---|
| Länge | 59 mm (mit Schwanz), Höhe 20 mm, Dicke 13,8 mm |
| Gewicht | 23,5 g ohne Drillinge |
| Tiefe | 4–15 m, vertikal (Eis, Boot) |
| Führung | Anheben 20–50 cm (vibriert, flackert), auf gespannter Schnur absinken lassen; in der Pause leicht zittern → Blinzeln |
| Teile | 7 gedruckte Teile: Kern rechts/links (Kupfer-PLA), Rückgrat (PETG), 2 Streifenkämme (PETG farbig), 2 Linsenplatten (PETG klar) + 2 Drillinge + 2 Sprengringe |

## Druckeinstellungen

| Teil | Material | Einstellungen |
|---|---|---|
| `core_right`, `core_left` | Kupfer-PLA | Teilungsfläche aufs Bett, 0,12 mm, 100 % Füllung, gehärtete Düse. Variante *Glut*: nach dem Druck mit Schwefelleber patinieren (fast schwarz) |
| `spine` | PETG (Farbe wie Kamm) | flach, 0,15 mm, 100 %, 4 Perimeter |
| `comb` (2×) | PETG orange / Glow / Chartreuse | Zähne nach oben, 0,1 mm, Linienbreite 0,45–0,5, 100 %. Zähne = 1 Bahn |
| `lens` (2×) | **PETG klar** | **stehend wie exportiert** (Rippenprofil liegt in der XY-Ebene → exakte Krümmung), 0,1 mm, 100 % Füllung, 0,4er Düse, langsam (20 mm/s), 245 °C, Lüfter niedrig, Brim. Außenfläche danach mit 2000er-Nassschliff und Polierpaste glätten |

## Teile & Montage

1. Die Streifenkämme mit den Zähnen in die Nuten der Kernhälften drücken (Presssitz, je ein Tropfen Cyanacrylat an den Enden).
2. Das Rückgrat in die Tasche der rechten Kernhälfte legen, die linke Hälfte aufsetzen und mit 2K-Epoxid verkleben.
3. **Linsen einsetzen:** Den Flansch der Linsenplatte rundum dünn mit klarem 2K-Epoxid einstreichen und in die Auflage setzen. Die Rippen zeigen nach innen; die Fuge ist 0,15 mm breit. Mindestens 12 h aushärten. **Die Luftkammer muss dicht sein.**
4. Dichtprobe: 2 min unter warmes Wasser halten. Steigen keine Bläschen auf, ist die Kammer dicht. Beschlägt sie innen, die Platte ablösen und neu einsetzen.
5. Drillinge Gr. 10–12 mit Sprengringen in die Bauchösen hängen. Die Schnur mit Snap ins vordere Loch (ruhiger, 8° Hängewinkel) oder ins hintere Loch (aggressiver, 30°).

## Parameter

`065-kippbild.scad`:
- `p`, `R`, `t0`: Linsenteilung, Rippenradius, Plattendicke
- `g`: Luftspalt
- `M`: Streifenpaare je Linse
- `nlz`: Linsen übereinander
- `wx`: Fensterlänge
- `prof`: Körperbauch
- Rückenlasche / Schnurlöcher in `spine2d()`

**Feintrimm:**
- Wechselt die Farbe zu träge → `g` 1,5 oder `M` 3 (Streifen 0,33 mm, dann 0,25er Düse).
- Bild verschwommen → `g` 2,0 (größerer Spalt gleicht dicke Druckrippen aus).

**Geprüft:**
- Alle 5 STLs (Kern rechts/links, Rückgrat, Kamm, Linse) sind wasserdicht und bestehen aus je einem Körper.
- **Kollisionsfrei:** Das Schnittvolumen zwischen Kern, Rückgrat, Kämmen und Linsen ist 0 mm³.
- Wandstärken: Kern ≥ 0,85 mm (nur am Fensterrand vorn, sonst ≥ 1,1 mm), Rückgrat ≥ 1,09 mm. Kammzähne und Rückenplatte 0,5/0,6 mm sind so gewollt.
- Masse, Auftrieb und Schwerpunkt stammen aus den STL-Volumina (Kupfer-PLA 3,5 g/ml, PETG 1,27 g/ml).

## Design & Vermarktung

- **Claim:** „Er blinzelt – mit jeder Schwingung.“
- **USPs:**
  1. **Wackelbild-Flanke unter Wasser:** echte Linsenoptik, die nass funktioniert. Das ist neu und im Laden sofort erklärbar: Köder drehen, Flanke springt Orange ↔ Dunkel.
  2. **Signal ohne Strecke:** Farbwechsel bei Kippbewegungen von wenigen Grad, ideal für den trägen Winterbarsch.
  3. **Robust und dicht:** glatte Außenfläche, keine Folie, die abplatzt. Die Last läuft über das durchgehende PETG-Rückgrat.
- **Farbvarianten:** ![Farben](farben.png)
  - *Glut*: patiniertes Kupfer (fast schwarz), Orange
  - *Eisblitz*: poliertes Kupfer, Glow-Weiß (vorher mit der Lampe aufladen)
  - *Chartreuse*: natürliches Kupfer, UV-Chartreuse
- **Zielgruppe:** Eis- und Vertikalangler, Vibe-Fans, Technik- und Gadget-Käufer. Der Wackelbild-Effekt eignet sich hervorragend für Kurzvideos und Verpackung mit Sichtfenster.

## Offene Punkte

- **Klarheit gedruckter Linsen:** PETG wird beim Druck mit Bahnen und Lagen eher trüb. Gerechnet ist eine ideale Rippe. Ob die Rippen sauber genug abbilden, muss ein Testdruck zeigen (stehend, 0,1 mm, 100 %, langsam). Notfalls die Rippen dünn mit klarem Lack fluten (gedruckt bleibt es trotzdem).
- **Dichtigkeit über die Saison:** Dringt Wasser in die Luftkammer ein, bricht die Optik zusammen (nasse Linse). Wiederholtes Kältewechseln und Druck auf 15 m sind nicht geprüft.
- **Streifenpräzision:** 0,5-mm-Zähne als Einzelbahn. Abweichungen von ±0,05 mm verwischen den Kontrast etwas, sind aber nicht kritisch.
- **Die Vibe-Aktion ist nicht simuliert.** Rollamplitude (±10–15°) und Frequenz (6–10 Hz) sind Erfahrungswerte typischer Klingenköder. Die tatsächliche Rollbewegung im Wasser messen (Video im Becken).
- Die **Flimmer-Verschmelzung des Barschauges bei 4 °C** (≲ 25/s) ist angenommen und nicht belegt.
- 2D-Raytracing: Schräger Lichteinfall längs der Rippen und Streulicht im Wasser sind nicht berücksichtigt.
- Das Raster ist nur von der Seite wirksam. Von oben oder unten sieht der Fisch die dunkle Kante. Das ist gewollt, als Kontrast zum Rücken.

## Ideen für Varianten

- **Fisch-Wackelbild:** statt Streifen zwei verschachtelte Muster (Barschstreifen ↔ Rotauge) auf einem Mehrfarbdrucker, sodass beim Kippen die Art wechselt.
- Linsen senkrecht (Rippen quer zur Längsachse), damit das **Nicken** beim Anheben die Farbe schaltet, für Zocker ohne Vibe.
- Kleine 12-g-Version für 2–6 m mit `p` 1,6 / `R` 1,3 / `g` 1,4.

*Lizenz: CC BY-SA 4.0*
