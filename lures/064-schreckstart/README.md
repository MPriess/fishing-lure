# 064 – Schreckstart

![Schreckstart](preview.png)

> **Claim:** „Ein Ruck – und er krümmt sich zum Fluchtstart.“

## Konzept

Wenn ein Fisch erschrickt, macht er den **C-Start**: Der Körper krümmt sich blitzartig zur C-Form, dann schnellt der Schwanz zurück und schiebt ihn weg. Für Raubfische ist das *das* Signal „Beute in Panik“. Die gängigen Vertikalköder können das nicht: Balancer schwimmen Kreise, Jigs hüpfen, Gummifische hängen schlaff.

Beim Schreckstart ist die **Schnur selbst die Sehne**. Sie tritt über dem Schwerpunkt in den Kopf ein, biegt in einem Kanal nach hinten ab und läuft **2,4 mm rechts neben einem TPU-Rückgrat** durch drei Kupferwirbel bis zum Schwanzwirbel. Dort ist sie an der Hakenöse angeknotet. Der Schnurzug T erzeugt im gegliederten Hinterleib das Biegemoment M = T·e.

| Zustand | Schnurzug | Hinterleib |
|---|---|---|
| Absinken (Schnur locker) | 0 | −30° (gedruckte Vorkrümmung, leicht nach links) |
| Hängen | Eigengewicht ≈ 10 gf | gerade (4 °C) |
| Ruck | 30–40 gf | **C-Krümmung +65…100° zur Schnurseite** |
| Rute absenken | fällt ab | Schwanz schnellt zurück (Schwanzschlag) |

**Warum er im Winter beim Barsch funktioniert:**
- Der Barsch spart im kalten Wasser Energie und schlägt dann zu, wenn die Beute Schwäche oder Panik zeigt. Der C-Start ist genau dieses Signal, und zwar **auf der Stelle**: Die Krümmung kostet kaum Weg, der Köder bleibt über dem Schwarm.
- Die Aktion braucht nur kurze, kleine Rucke, wie beim Vertikalangeln üblich. Ein normaler Ruck von etwa 10 cm in 0,15 s erzeugt schon 30–40 gf Schnurzug.
- Kupferkopf und Kupferwirbel bringen 14 g auf 6,3 cm, also genug Gewicht für 3–15 m Tiefe auch bei Wind am Eisloch.
- Die Auslegung gilt für kaltes Wasser (TPU bei 4 °C). Im Winter liegt der Köder also genau richtig.

## Was ist neu?

- **Kernidee:** Ein Sehnenantrieb wie in der Robotik („tendon-driven continuum“), bei dem die **Angelschnur selbst** die Sehne ist. Es gibt keine Mechanik zwischen Schnur und Aktion. Das Biegemoment ist proportional zum Zug, die Krümmung also direkt mit der Rute dosierbar.
- **Drei Stellungen aus einem Bauteil:** Das TPU-Rückgrat ist mit −30° vorgekrümmt gedruckt. Es hebt das Eigengewicht beim Hängen genau auf, krümmt den Körper beim Ruck zur C-Form und zieht ihn bei lockerer Schnur gegenläufig zurück.
- **Kraftweg nur über die Schnur:** Der Drilling hängt an der Öse, an der die Schnur angeknotet ist. Kopf und Wirbel sind reine Masse und Führung.
- **Abgrenzung:** Gliederwobbler (Swimbaits) bewegen ihre Glieder über den Wasserwiderstand beim Einholen, nicht über die Schnurspannung. Einen Köder, durch den die Schnur seitlich versetzt als Sehne läuft, kenne ich nicht. Markt-Check ohne Online-Recherche (Nutzervorgabe), aus Fachwissen. Im Repo stellt 062 Fächler Flossen über die Schnurspannung (über einen Schieber), 041 Drehzug koppelt Zug und Drehung im Gelenk. Eine Körperkrümmung über eine seitliche Sehne gibt es dort nicht.

## Physik in Zahlen

Rechnung: [`sehne.py`](sehne.py)

![Mechanik](mechanik.png)

| Größe | Wert |
|---|---|
| Masse / Unterwassergewicht | 14,2 g / 9,9 gf (mit Drilling Gr. 10) |
| Schwerpunkt x / Schnureintritt x | 7,6 / 7,9 mm → hängt waagerecht |
| Sehnenabstand e, freie Biegelänge | 2,4 mm, 4 × 3 mm |
| Rückgrat | TPU 95A, 0,5 × 4 mm, EI = 3,3 N·mm² (4 °C, E ≈ 80 MPa angenommen) |
| Seilreibung im Kopfbogen (μ ≈ 0,2, 114°) | Faktor 1,5 |
| Krümmung hängend / Ruck 3·W / Ruck 4·W (4 °C) | +2° / +67° / +99° |
| dasselbe bei 20 °C | +22° / +125° / Anschlag |
| Anschlag (Wirbel berühren sich) | ≈ 140° |
| Rückschnell-Frequenz des Hinterleibs | 1,4 Hz (4 °C), 82 % der Trägheit ist mitbewegtes Wasser |
| Randdehnung Rückgrat bei +60° | 3,3 % |

**Hysterese:** Wegen der Seilreibung im Kopfbogen bleibt die C-Krümmung nach dem Ruck stehen, solange die Rute oben bleibt (≈ +40° beim Hängen). Erst beim Absenken schnellt der Schwanz zurück. Daraus ergibt sich der Ablauf: **Ruck = C-Start, Absenken = Schwanzschlag.**

**Festigkeit:**
- Die Fischlast trägt die Schnur von der Rute bis zur Hakenöse. Die Öse ist aus PETG (2,4 mm dick, Rand 1,5 mm) und hält ≈ 110 N (Sicherheitsfaktor 3).
- Kopf und Wirbel werden nur durch die Umlenkung belastet.

## Steckbrief

| | |
|---|---|
| Länge | 63 mm (Kopf 26 mm) |
| Gewicht | 14,2 g mit Drilling |
| Tiefe | 3–15 m, vertikal (Eis, Boot) |
| Führung | kurze Rucke (5–15 cm), oben halten, absenken; dazwischen ruhig hängen lassen |
| Teile | 7 gedruckte Teile: Kopf rechts/links, 3 Wirbel (Kupfer-PLA), Schwanzwirbel (PETG), Rückgrat mit Schwanzflosse (TPU 95A) + Drilling + Sprengring |

## Druckeinstellungen

| Teil | Material | Einstellungen |
|---|---|---|
| `head_right`, `head_left` | Kupfer-PLA | Teilungsfläche aufs Bett, 0,12 mm (Schnurkanal Ø1,3), 100 % Füllung, gehärtete Düse; den Kanal mit 0,3-mm-Mono durchziehen und glätten |
| `seg1`–`seg3` | Kupfer-PLA | stehend (Schnurloch senkrecht), 0,12 mm, 100 % |
| `tailseg` | PETG | auf der Seite, 0,15 mm, 100 % |
| `spine` | **TPU 95A** | stehend (wie exportiert, vorgekrümmt), 0,15 mm, Linienbreite 0,5 (= 1 Linie), langsam |

## Teile & Montage

1. Das Rückgrat mit dem Anker in die Tasche der rechten Kopfhälfte legen. Die Wirbel von unten auf das Band schieben (Schlitz unten offen) und mit einem Tropfen Cyanacrylat in der Mitte fixieren. Spaltabstand 3 mm, Lehre: Inbusschlüssel.
2. Als **Vorfach** dient 30–40 cm Fluorocarbon 0,25–0,30 mm. Ein Ende von oben in den Kopfkanal legen; der Kanal ist in den Hälften offen, daher geht das ohne Einfädeln. Danach durch die drei Wirbel und den Schwanzwirbel fädeln.
3. Die linke Kopfhälfte aufsetzen und mit 2K-Epoxid verkleben. Kein Kleber in den Kanal!
4. Das Vorfach am Schwanzwirbel durch die Hakenöse führen und mit einem Clinch-Knoten befestigen. Den Sprengring mit dem Drilling ebenfalls in die Öse hängen.
5. Das obere Vorfachende mit einem Wirbel an die Hauptschnur. Die Vorfachlänge ist egal, der Kanal führt die Schnur.
6. Prüfen: Hängend ist der Hinterleib in kaltem Wasser gerade, ein Zupfen krümmt ihn sichtbar.

## Parameter

`064-schreckstart.scad`:
- `e`: Sehnenabstand; Krümmung ∝ e
- `t`: Rückgratdicke; Krümmung ∝ 1/t³
- `th0`: Vorkrümmung
- `xg`: Schnureintritt = Schwerpunkt
- `bend`: Darstellung
- `prof`: Körperform

**Feintrimm:**
- Hängt der Hinterleib im kalten Wasser nach rechts gekrümmt → `t` 0,55.
- Hängt er nach links → `t` 0,45.

**Geprüft:**
- Alle 7 STLs sind wasserdicht und bestehen aus je einem Körper.
- **Kollisionsfrei** bei −30°, 0° und +60°: Schnittvolumen zwischen allen Starrteilen 0 mm³. Rückgrat gegen Teile ≈ 0,03 mm³, das ist nur ein Facettenkontakt in den Schlitzen.
- Wandstärke außerhalb der gewollten Öffnungen: Kopf ≥ 1,09 mm (nur direkt am Schnureintritt, sonst ≥ 1,2 mm), Wirbel ≥ 1,56 mm, Schwanzwirbel ≥ 1,02 mm (nur am Schnuraustritt zur Öse).
- Masse, Schwerpunkt und Rückschnell-Frequenz stammen aus den STL-Volumina.

## Design & Vermarktung

- **Claim:** „Ein Ruck – und er krümmt sich zum Fluchtstart.“
- **USPs:**
  1. **Echter C-Start:** die Fluchtbewegung, auf die Räuber anspringen, dosiert über die Rute.
  2. **Die Schnur ist der Muskel:** keine Feder-, Hebel- oder Schiebermechanik, nur Schnur, Rückgrat und Wirbel. Das System ist sichtbar und erklärt sich selbst.
  3. **Kraftweg nur über die Schnur:** Der Drilling hängt direkt am Vorfach.
- **Farbvarianten:** ![Farben](farben.png)
  - *Kupferbarsch*: Kupfer, Orange, Gelb
  - *Rotfeder*: Oliv, Rot, Orange
  - *Silberling*: Silber-PLA-Wirbel, Anthrazit, Pink. Silber-PLA ist leichter; dafür `prof` um 10 % vergrößern oder den Kopf in Kupfer lassen.
- **Zielgruppe:** Eis- und Vertikalangler, Fans von Gliederködern. Die Krümmung beim Zupfen lässt sich im Glas zeigen und eignet sich gut für Kurzvideos.

## Offene Punkte

- **Seilreibung:** Der Reibwert μ zwischen Fluorocarbon und Kupfer-PLA ist geschätzt (0,2). Er bestimmt die Hysterese. Bei zu viel Reibung bleibt der Körper krumm hängen; dann den Kanal glätten oder einen PETG-Einsatz für den Bogen vorsehen.
- **Temperatur:** Ausgelegt ist der Köder für 4 °C, der E-Modul von TPU 95A ist angenommen (80 MPa kalt, 50 MPa bei 20 °C). In warmem Wasser hängt der Hinterleib bereits mit +22° gekrümmt.
- **Schnurverschleiß** an Kopfbogen und Wirbelkanten: das Vorfach regelmäßig prüfen. Die Kanäle sind mit Ø1,1–1,3 knapp für Schnüre über 0,30 mm.
- Die **Geschwindigkeit** des C-Starts hängt vom Ruck des Anglers ab (≈ 0,1 s) und ist damit langsamer als ein echter C-Start (≈ 20 ms). Wirkung im Feld prüfen.
- Die **Querstabilität** des schmalen Rückgrats beim Ruck (Verdrehen um die Längsachse) ist nicht berechnet.
- Der Drilling hängt am Schwanz. Barsche, die auf den Kopf zielen, haken eventuell schlechter. Variante mit Einzelhaken an einer zweiten Kopföse prüfen; deren Kraftweg muss ebenfalls über das Vorfach gehen.

## Ideen für Varianten

- Zwei Sehnen links und rechts an zwei Vorfächern: Fluchtstart wahlweise in beide Richtungen.
- Dropshot-Version (leicht, PETG-Wirbel), bei der die Zwischenschnur zum Blei die Sehne ist.
- Längerer Gliederfisch mit 6 Wirbeln für eine S-Form.

*Lizenz: CC BY-SA 4.0*
