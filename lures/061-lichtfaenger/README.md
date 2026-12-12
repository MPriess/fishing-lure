# 061 – Lichtfänger

![Lichtfänger](preview.png)

> **Claim:** „Sammelt das letzte Licht – und schießt es dem Barsch in die Augen.“

## Konzept

Im Winter stehen Barsche tief (6–15 m), oft unter Eis oder in trübem, kaltem Wasser. Dort kommt kaum Licht an, und fast nur noch **Grün**: In 8 m bleiben vom Oberflächenlicht ≈ 2,7 % Grün, aber nur ≈ 0,17 % Blau. Normale Fluo-Farben leuchten nur mit dem Licht, das genau auf ihre eigene Fläche fällt.

Der Lichtfänger hat ein **Lichtskelett**: eine durchgehende Platte aus orange fluoreszierendem, klarem PETG. Sie bildet Rücken-, Schwanz- und Afterflosse und läuft durch den Körper bis zu den Augen. Die Flossen fangen das grüne Restlicht ein, das PETG wandelt es in Orange um. Durch **Totalreflexion** wird dieses Licht in der Platte zu zwei Lichtleiter-Zapfen geführt, und die kommen als **Pupillen** und **Kiemenfleck** an die Oberfläche. Das Prinzip heißt **Lumineszenz-Konzentrator (LSC)** und kommt aus der Solartechnik. Dadurch leuchten die Augen 3- bis 5-mal heller als normale Fluo-Farbe.

**Warum er im Winter beim Barsch funktioniert:**
- Barsche jagen träge Winterfische gezielt über die **Augen** und den Kiemenbereich. Die hellsten Punkte des Köders liegen genau dort.
- Das System funktioniert umso besser, je dunkler und grüner das Wasser ist, also gerade in der Wintertiefe.
- Der Körper ist **schwebend austariert**. Am Dropshot oder an der Carolina-Montage steht er ruhig im Wasser, und das Leuchten wirkt auch ohne Bewegung.
- Mit 6,5 cm Körper (7 cm mit Schwanz) entspricht er der typischen Beutefischgröße im Winter (Jungbarsch, Rotauge).

## Was ist neu?

- **Kernidee:** Ein gedruckter Lumineszenz-Konzentrator im Köder. Die große Flossenfläche (≈ 1120 mm²) sammelt das Licht, eine kleine Austrittsfläche (≈ 22 mm²) gibt es konzentriert ab. Die Flossen sind also keine Deko, sondern die „Solarzellen“ der Augen.
- **Wasserspalt als Lichtleiter-Mantel:** Die Platte liegt in einem 0,3-mm-Spalt, der sich mit Wasser füllt. Zwischen PETG (n ≈ 1,57) und Wasser (n = 1,33) gibt es Totalreflexion ab 58°, ganz ohne Beschichtung. Nur vier winzige Anlagepunkte halten die Platte.
- **Abgrenzung:** UV- und Fluo-Lacke, Glow-Farben und eingeklebte 3D-Augen leuchten nur lokal oder brauchen Aufladung. Lichtleitende „Fiber-Optic“-Fliegen gibt es, aber keinen Kunstköder, der Licht über die Fläche sammelt und konzentriert an die Augen bringt. Markt-Check ohne Online-Recherche (Nutzervorgabe), aus Fachwissen; im Repo existiert kein Lichtleiter-Köder (siehe KATALOG.md).

## Physik in Zahlen

Rechnung: [`lichtbudget.py`](lichtbudget.py) → ![Lichtbudget](lichtbudget.png)

| Größe | Wert |
|---|---|
| Totalreflexion PETG/Wasser | θc = 58° (cos θc = 0,53) |
| Sammelfläche Flossen + Platte (beidseitig) | ≈ 1120 mm² |
| Austrittsfläche (2 Pupillen Ø3, 2 Kiemenflecke Ø2,25) | ≈ 22 mm² |
| Mittlerer Lichtweg zur Pupille | ≈ 18 mm |
| Restlicht in 8 m (Blau / Grün) | 0,17 % / 2,7 % |

**Helligkeit der Augen gegenüber normaler Fluo-Farbe** (λ = Dämpfungslänge im gedruckten PETG, C_geo = geometrische Einkopplung):

| λ | C_geo 0,2 | C_geo 0,35 | C_geo 0,5 |
|---|---|---|---|
| 8 mm | 0,6× | 1,1× | 1,5× |
| 15 mm | 1,7× | **3,0×** | 4,3× |
| 30 mm | 3,1× | **5,5×** | 7,9× |
| 60 mm | 4,2× | 7,4× | 10,6× |

Realistisch für sauber gedrucktes, klares PETG: **3–5×**. Der Hebel ist die Klarheit des Drucks (λ).

**Schwebe:**
- Verdrängung ≈ 4,22 ml.
- Luftkammern 0,31 ml (Wandabstand zur Außenhaut ≥ 1,35 mm).
- Körper bei 100 % Füllung: sinkt mit ≈ +0,8 g. Neutral wird er bei einer mittleren Körperdichte ≈ 0,87 → 3 Perimeter + 30–40 % Gyroid. Feintrimmen über die Hakengröße.

**Festigkeit:** Die gedruckte Nasenöse (Ring ri 1,4 / ro 3,4, Stärke 3,2 mm) hält in PETG ≈ 190 N (45 MPa, Sicherheitsfaktor 3).

## Steckbrief

| | |
|---|---|
| Länge | ≈ 70 mm (Körper 56 mm) |
| Gewicht | ≈ 4,2 g + Haken (schwebend) |
| Lauftiefe | Montage-abhängig, 3–15 m |
| Führung | Dropshot, Carolina, Faulenzen sehr langsam, Eisangeln mit Pausen |
| Teile | 3 gedruckte Teile + Drillingshaken/Einzelhaken + Sprengring |

## Druckeinstellungen

| Teil | Material | Einstellungen |
|---|---|---|
| `plate` | **klares, orange fluoreszierendes PETG** | flach liegend, 0,12 mm Schicht, 100 % Füllung **konzentrisch**, 0 Top/Bottom-Muster-Wechsel, **Ironing oben**, glattes Glas- oder PEI-Bett, Temperatur eher hoch (bessere Klarheit), Lüfter niedrig |
| `body_right`, `body_left` | PETG oder PLA, deckende Farbe | Schnittfläche aufs Bett, 0,16 mm, 3 Perimeter, 30–40 % Gyroid, kein Support |

## Teile & Montage

1. Die Platte auf Grate prüfen und die Kanten **nicht** schleifen: Kratzer zerstören die Totalreflexion.
2. Die Platte in eine Körperhälfte legen. Die vier Anlagepunkte zentrieren sie im 0,3-mm-Spalt.
3. Die zweite Hälfte aufsetzen und am **Rand verkleben** (wasserfester 2K-Epoxid oder Cyano). Klebstoff nur am Außenrand und an den Anlagepunkten verwenden, **nicht** auf die Plattenflächen.
4. Die Zapfen stehen bündig an der Oberfläche. Mit 2000er-Papier nass glätten und mit Polierpaste polieren.
5. Einzelhaken mit Sprengring an die Nasenöse oder (Dropshot) Haken durch die Öse führen.
6. Im Eimer austarieren und, falls nötig, die Hakengröße ändern.

## Parameter

`061-lichtfaenger.scad`:
- `prof`: Körperprofil
- `pt` = 1,6: Plattendicke
- `gap` = 0,3: Wasserspalt
- `bosses`: Position und Ø der Lichtleiter-Zapfen
- `studs`: Anlagepunkte
- `nose`: Ösenposition
- `part`: `body_right` / `body_left` / `plate` / `render`

**Geprüft:** Alle drei STLs sind wasserdicht und bestehen aus je einem Körper. Körperhälften je 1,42 ml, Platte 1,14 ml (≈ 1,44 g PETG). Luftkammer zur Außenhaut ≥ 1,35 mm (0 % unter 1,2 mm). Die Afterflosse hängt am Kern.

![Mechanik](mechanik.png)

## Design & Vermarktung

- **Claim:** „Sammelt das letzte Licht – und schießt es dem Barsch in die Augen.“
- **USPs:**
  1. **Augen, die aus sich heraus leuchten:** 3- bis 5-mal heller als Fluo-Lack, ohne Batterie und ohne Aufladen.
  2. **Sichtbare Technik:** Das leuchtende Skelett zieht sich durch den ganzen Fisch und fällt am Regal sofort auf.
  3. **Schwebt am Dropshot**, gemacht für die dunkle Wintertiefe.
- **Farbvarianten:** ![Farben](farben.png)
  - *Glut*: Anthrazit/Orange
  - *Rubin*: Oliv/Rot-Fluo
  - *Neon*: Silber/Gelbgrün
- **Zielgruppe:** Winter-Barschangler, Vertikal- und Dropshot-Spezialisten, Technik-Fans, Eisangler.

## Offene Punkte

- **Klarheit des Drucks (λ) ist unbekannt.** Gedrucktes PETG streut an den Schichtgrenzen. Unter λ ≈ 8 mm bringt der Konzentrator nichts. Test: Platte in Wasser, dunkle Box, grüne LED von oben, Augen mit Handykamera gegen ein Fluo-lackiertes Referenzteil vergleichen.
- An den Anlagepunkten und an Klebestellen wird die Totalreflexion lokal gestört, mit wenigen Prozent Verlust.
- Ob das Material tatsächlich grünes Licht in Orange umwandelt, hängt vom Farbstoff ab (viele „Fluo-Orange“-Filamente regen am besten im Blauen an). Filamentsorten vergleichen.
- Schwebe-Trimmung je nach Slicer prüfen (Infill-Dichte beeinflusst die Dichte stark).
- Der 0,3-mm-Spalt muss sich beim Eintauchen mit Wasser füllen. Falls Luft hängen bleibt, ist das sogar besser (n = 1, mehr Totalreflexion). Funktion trotzdem testen.

## Ideen für Varianten

- Gummifisch-Version: Lichtskelett eingegossen in klaren Weich-TPU-Körper.
- Leuchtender Seitenlinien-Streifen statt Kiemenfleck.
- Eisangel-Balancer mit Lichtskelett als Schwanzflosse.

*Lizenz: CC BY-SA 4.0*
