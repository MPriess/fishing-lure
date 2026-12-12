# 062 – Fächler

![Fächler](preview.png)

> **Claim:** „Der Köder, der mit den Flossen atmet.“

## Konzept

Ein Fisch, der im Winter fast reglos im Wasser steht, bewegt trotzdem ständig die **Brustflossen**: Er fächelt, um die Position zu halten. Für einen Barsch ist das bei 2–8 °C oft der einzige Hinweis auf lebende Beute. Klassische Vertikalköder (Balancer, Zocker, Jigs) bewegen sich in den Pausen gar nicht. Starten sie dagegen durch, ist das für einen trägen Winterbarsch oft schon zu hektisch.

Der Fächler hängt den Körper **nicht starr an die Schnur**, sondern über ein gedrucktes TPU-Flossenkreuz an einen Schieber. Die **Schnurspannung stellt die Brustflossen**:

| Zustand | Schnurzug | Flossen |
|---|---|---|
| Absinken (Schnur locker) | 0 | **25° hoch (V)**: flacher, stabiler Fall |
| Hängen | Eigengewicht ≈ 12 gf | **waagerecht** |
| Rutenzittern 3–5 Hz | ± wenige gf | **fächeln ±10–35°** |
| Ruck | > 21 gf | **schnappen an** (Anschlag −40°), wie ein erschreckter Fisch |

**Warum er im Winter beim Barsch funktioniert:**
- Die Aktion entsteht bei **null Vortrieb**. Der Köder bleibt im Sichtfeld des Barschs auf der Stelle stehen und lebt trotzdem.
- Feinstes Rutenzittern, wie man es beim Eis- und Vertikalangeln ohnehin macht, wird zu deutlich sichtbarem Flossenschlag.
- Die Brustflossen sind signalorange, der Farbreiz eines Barschs (Bauch- und Afterflossen).
- Mit 6 cm und 17,6 g passt er gut zu Winter-Vertikalmontagen in 4–15 m Tiefe.

## Was ist neu?

- **Kernidee:** Ein nachgiebiger Mechanismus aus TPU-Biegegelenken übersetzt die Schnurspannung in den Flossenwinkel. Der Köder hat **drei feste Stellungen** (Fall, Hängen, Ruck) und dazu ein **Fächeln**, das der Angler über die Rute steuert. Die Feder ist dabei kippend ausgelegt: Ab etwa 21 gf schnappen die Flossen hörbar und sichtbar an.
- **Durchgehender Kraftweg:** Schnuröse und Hakenöse sitzen am selben PETG-Schieber. Der Fisch zieht nie über TPU, Gelenke oder Klebungen. Das ist das Prinzip eines Drahtsystems, nur gedruckt.
- **Abgrenzung:** Balancer, Zocker und Jigging-Raps haben starre Flossen oder Kunststoffschwänze. Bewegliche Flossen gibt es sonst nur bei Swimbaits, und dort gelenkig und vom Wasserstrom angetrieben, nicht von der Schnurspannung. Einen Köder, dessen Flossenstellung von der Schnurspannung abhängt, kenne ich nicht. Markt-Check ohne Online-Recherche (Nutzervorgabe), aus Fachwissen; im Repo nutzen 059 Zitterkrebs (Resonanzfeder) und 046 Specht (Klopfhülse) zwar ebenfalls das Rutenzittern, aber keiner stellt Flossen über die Schnurspannung.

## Physik in Zahlen

Rechnung: [`faecheln.py`](faecheln.py)

![Kennlinie und Fächeln](faecheln.png)

**Kinematik:** Jede Strebe läuft von der Schiebermitte durch eine **Doppelkeil-Taille** in der Körperwand (y = ±4,5 mm). Dort kippt sie und gleitet durch. Der Flossenwinkel ψ ergibt sich aus tan ψ = (z_Taille − z_Mitte)/3,3 mm. Die Feder bilden die beiden TPU-Biegegelenke an der Mitte (0,60 × 2,0 × 1,5 mm), gedruckt in V-Stellung (25°).

| Größe | Wert |
|---|---|
| Kraft für waagerechte Flossen (TPU 85A, 4 °C / 20 °C) | 12,9 / 7,8 gf |
| Kippkraft (Anschnappen bei −28°) | 21 gf (4 °C) |
| Unterwassergewicht Körper (4,85 ml Kupfer-PLA, ρ 3,5) | ≈ 12,1 gf → bei 4 °C Flossen ≈ waagerecht |
| Ruck (10 cm in 0,15 s) | ≈ 38 gf → Flossen schnappen sicher an |
| Federrate / Eigenfrequenz Körper an der Flossenfeder | 88 N/m / 9,1 Hz |
| Fächeln bei 5 mm Rutenzittern | 2 Hz ±4°, 3 Hz ±10°, 4 Hz ±20°, 5 Hz ±34° |
| Max. Randdehnung im Gelenk | 23 % (TPU 85A: Bruchdehnung > 400 %) |
| Sinkgeschwindigkeit Flossen offen / angelegt | 0,52 / 0,62 m/s |
| Schieberweg (Ruhe → Anschlag) | 4,3 mm |

**Festigkeit (Schieber, PETG, flach gedruckt, Last in Faserrichtung):** Der schwächste Querschnitt ist der Steg neben der Flossenkerbe (2,7 × 2,4 mm, außermittig belastet). Bei Sicherheitsfaktor 3 hält er ≈ **50 N**, Stange und Ösen mehr. Für Barsch reicht das mit Reserve. Der Haken hängt direkt an der unteren Schieberöse.

## Steckbrief

| | |
|---|---|
| Länge | 60 mm |
| Flossenspannweite | 45 mm (waagerecht) |
| Gewicht | ≈ 17,6 g + Drilling (sinkend, 0,5–0,6 m/s) |
| Führung | Vertikal vom Boot, Eisangeln, Zittern auf der Stelle, kurze Rucke mit Absinkphase |
| Teile | 6 gedruckte Teile (2 Körperhälften, Schieber, Flossenkreuz, 2 Flossen) + Drilling + Sprengring |

## Druckeinstellungen

| Teil | Material | Einstellungen |
|---|---|---|
| `body_right`, `body_left` | **Kupfer-PLA** (ρ ≈ 3,5) | Schnittfläche aufs Bett, 0,16 mm, **100 % Füllung**, gehärtete Düse 0,4 |
| `slider` | PETG | flach, 0,2 mm, 100 %, 4 Perimeter |
| `wing` | **TPU 85A** | Sehne senkrecht (wie exportiert, 2 mm hoch), 0,1 mm Schicht, Linienbreite 0,6 (Gelenk = 1 Linie), langsam 15 mm/s |
| `fin` (2×) | TPU 85A | flach, 0,15 mm |

## Teile & Montage

1. Das Flossenkreuz mit seinem Mittelstück in die **Kerbe des Schiebers** schieben. Die Kerbe ist nach vorn offen.
2. Schieber und Flossenkreuz in die rechte Körperhälfte legen: die Stange in die Bahn, den Kragen in die Kammer, die rechte Strebe durch die Taille nach außen.
3. Die linke Hälfte aufsetzen. Dabei gleitet die linke Taille seitlich über die Strebe. Danach am Rand verkleben (2K-Epoxid). Es darf **kein Kleber in Kammer oder Taille** gelangen.
4. Die Flossen auf die Strebenenden stecken (Tasche 2,0 × 1,0 mm) und mit Cyanacrylat plus TPU-Primer fixieren. Die Flossen tragen nur Wasserkräfte.
5. Den Sprengring mit Drilling an die untere Schieberöse hängen, die Schnur an die obere.
6. Im Eimer prüfen: Hängt der Köder ruhig, sollen die Flossen etwa waagerecht stehen. Ein kurzer Zupfer lässt sie anschnappen.

## Parameter

`062-faechler.scad`:
- `wt` (Gelenkdicke, Kraft ∝ wt³) und `lc` (Gelenklänge)
- `p0`: gedruckte Ruhelage
- `ps`: Anschlag
- `Le`/`La`: Hebel
- `xs`: Schieberachse, gleich dem Körperschwerpunkt (x = 4,9)
- `sc`: Körpergröße, bestimmt das Gewicht
- `psi`: Darstellung

**Feintrimm:**
- Flossen hängen zu tief (Wasser wärmer, TPU weicher) → `wt` 0,65.
- Flossen stehen zu hoch → `wt` 0,55.

**Geprüft:**
- Alle 6 STLs sind wasserdicht und bestehen aus je einem Körper.
- Körper 4,85 ml (≈ 17,0 g Kupfer-PLA), Schwerpunkt x = 4,93 bei Schieberachse x = 4,8.
- **Kollisionsfrei** in Ruhe (+25°), waagerecht (0°) und am Anschlag (−40°). Geprüft wurden die Schnittvolumen Körper ↔ Flossenkreuz/Flossen/Schieber, jeweils 0 mm³.
- Wandstärke außerhalb der gewollten Öffnungen (Taillen, Fenster, Schieberbahnen, Augenmulden) ≥ 2,26 mm.

![Mechanik](mechanik.png)

## Design & Vermarktung

- **Claim:** „Der Köder, der mit den Flossen atmet.“
- **USPs:**
  1. **Lebt auf der Stelle:** Leichtes Rutenzittern lässt die Flossen fächeln, ohne dass sich der Köder fortbewegt.
  2. **Drei Gesichter aus einer Feder:** V-Fall, Fächeln, Anschnappen beim Ruck.
  3. **Drahtsystem in gedruckt:** Die Fischlast läuft nur durch den Schieber von Öse zu Öse.
- **Farbvarianten:** ![Farben](farben.png)
  - *Barschling*: Oliv mit Bändern, Flossen Orange
  - *Nachtbarsch*: Blaugrau, Flossen Gelb
  - *Eisblitz*: Silber, Flossen Pink

  Die Flossen in Kontrastfarbe sind das Markenzeichen.
- **Zielgruppe:** Eisangler, Vertikalangler vom Boot (Winter-Barsch), Tüftler, die einen Köder wollen, bei dem man die Funktion im Glas sofort sieht.

## Offene Punkte

- **Temperatur:** TPU wird in der Kälte steifer. Die Auslegung gilt für ≈ 4 °C mit einem angenommenen E-Modul von 20 MPa. Bei 20 °C (Test in der Badewanne!) hängen die Flossen deutlich tiefer. Die Funktion deshalb in kaltem Wasser prüfen.
- Der E-Modul von gedrucktem TPU 85A streut stark (Hersteller, Füllgrad). Das Feintrimmen über `wt` ist eingeplant.
- Die Reibung der Strebe in der Taille ist nicht modelliert. Sie kann das Fächeln bei kleinen Amplituden dämpfen.
- Dauerfestigkeit der Gelenke bei 23 % Randdehnung über viele tausend Zyklen: im Langzeittest prüfen.
- Kupfer-PLA-Dichte je nach Hersteller 3,0–4,0. Davon hängt das Hängegewicht ab, gegebenenfalls `sc` anpassen.
- Ein Drilling unter dem Bauch kann bei −40° die Flossenspitzen berühren (seitlicher Abstand ≈ 7 mm, Drillinge bis Größe 10). Bei größeren Haken einen Einzelhaken verwenden.

## Ideen für Varianten

- Eiskunstläufer: zusätzlich Bauchflossen am selben Schieber.
- Grundel-Version für den Dropshot mit großen Fächer-Brustflossen.
- Leichtversion (PETG-Körper) für den Rapfen im Sommer, dann mit `wt` 0,45.

*Lizenz: CC BY-SA 4.0*
