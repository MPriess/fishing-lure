# 059 – Zitterkrebs

![Zitterkrebs – Kupfer pur](preview.png)

> **„Du zitterst – er tanzt.“**

## Konzept
Ein Vertikalköder in Balancer-Lage für **Winterbarsche** mit einem **resonant abgestimmten Schwanzfächer**.
Der Fächer sitzt auf einer gedruckten TPU-Blattfeder (8 × 5 × 0,6 mm). Feder und Fächer (einschließlich des
mitbewegten Wassers) bilden einen Schwinger mit **f₀ ≈ 4,4 Hz**, also genau in dem Bereich, in dem man die
Rutenspitze beim Vertikal- und Eisangeln zittern lässt (3–7 Hz).

Schon ±0,5 mm Rutenbewegung lassen den Fächer bis **5×** stärker ausschlagen. Hört das Zittern auf, schlägt
er noch ≈ 0,7 s nach, wie der Fluchtschlag eines Bachflohkrebses oder einer Schwebgarnele (Mysis).

**Warum das im Winter beim Barsch funktioniert:** Kalte Barsche reagieren auf kleine, natürliche Bewegungen
statt auf große Sprünge. Die Hauptnahrung im Winter sind Kleinkrebse, Zuckmückenlarven und Jungfisch. Der
Zitterkrebs macht aus fast reglosem Halten am Grund eine deutlich sichtbare und über das Seitenlinienorgan
spürbare Bewegung, ohne dass der Köder selbst springt. So bleibt er lange im Blickfeld des trägen Fisches.
Der Körper aus Kupfer-Filament bringt ≈ 13 g ohne Blei auf 4–12 m Tiefe.

![Mechanik](mechanik.png)

## Was ist neu?
- **Kernidee:** Ein **mechanischer Resonanzverstärker für das Rutenzittern**: Ein abgestimmtes, gedrucktes
  Biegegelenk zwischen Körper und Fächer setzt winzige Bewegungen an der Rutenspitze in große Fächerschläge
  um und schwingt nach. Die Abstimmung (f₀) erfolgt über Federlänge und -dicke, nicht über Material oder Zufall.
- **Abgrenzung (Markt-Check):** *Markt-Check ohne Online-Recherche (Nutzervorgabe), aus Fachwissen.*
  - Bekannt sind Balancer und Eisköder mit starren Schwanzflossen, Gummischwänze (Weichplastik, ohne
    definierte Abstimmung), Spinnerblätter und Gelenkköder mit freien Gelenken.
  - Ein auf die Zitterfrequenz abgestimmtes Feder-Masse-System als Schwanz ist mir nicht bekannt.
  - Im Repo nutzen andere Köder andere Schwingprinzipien: 018 (Strömungsflattern), 029 (bistabiler
    Streifen), 030 und 056 (Kopplung), 032 (Galoppieren). Der Zitterkrebs ist der erste mit
    Fußpunkterregung durch die Rute.

## Physik in Zahlen
Rechnung: [`resonanz.py`](resonanz.py) (Streifenmethode: Zusatzmasse ρπb²/4, quadratische Dämpfung, Cd 1,9),
Plot: `resonanz.png`.

| Rutenspitze | 3 Hz | 4 Hz | 5 Hz | 6 Hz | 8 Hz |
|---|---|---|---|---|---|
| ±0,5 mm | 1,2× | **5,2×** (6°) | 4,9× | 3,1× | 2,7× |
| ±1 mm | 1,2× | **4,0×** (10°) | 4,1× | 2,7× | 2,2× |
| ±2 mm | 1,2× | 3,1× (15°) | 3,3× (16°) | 2,5× | 1,9× |

- Drehfeder k = E·w·t³/(12·L) = 0,39 N·mm/rad bei E = 35 MPa (TPU 95A bei ≈ 4 °C). Trägheit inklusive
  Wasser-Zusatzmasse 528 g·mm², daraus **f₀ = 4,35 Hz**. Bei 20 °C (E ≈ 26 MPa) sind es 3,75 Hz; ein
  härteres TPU (50 MPa) liegt bei 5,2 Hz.
- Nachschwingen: Nach dem Stopp der Rute (±1 mm bei f₀) bleibt der Ausschlag noch 0,66 s über 3°.
- Dehnung der Blattfeder bei 16°: ε ≈ 1 %, für TPU unkritisch (Bruchdehnung > 400 %).
- **Balance:** Schwerpunkt im Wasser liegt 0,2 mm hinter der Vorfach-Öse, der Köder hängt also ≈ 1° hecklastig,
  praktisch waagrecht. Masse ≈ 13 g bei Kupfer-Filament mit ρ ≈ 3,5 g/cm³, im Wasser ≈ 9,3 g.
- **Ösen:** Ringstege 2,5 × 4 mm, Querschnitt 20 mm². Kupfer-PLA mit ≈ 20 MPa und Biegeabschlag Faktor 3
  ergibt **≈ 130 N** (Ziel ≥ 100 N).

## Steckbrief
| | |
|---|---|
| Kategorie | Winter-Barsch / Vertikal- und Eisköder (Balancer-Lage) |
| Zielfisch | Barsch (Winter, 4–12 m) |
| Länge / Gewicht | 47 mm Körper + 24 mm Schwanz / ≈ 13 g |
| Teile | 2 Körperhälften (Kupfer-Filament), 1 Schwanz (TPU 95A) + 1 Drilling #10–12, 1 Sprengring |
| Führung | an der Rutenspitze zittern (±0,5–2 mm, 4–5 Hz), Pausen, kurze Hüpfer |

## Druckeinstellungen
- **Körper:** Kupfer- oder Bronze-gefülltes PLA (ρ 3,0–4,0), gehärtete 0,4-mm-Düse, 0,12 mm, 100 % Infill.
  Hälften liegend auf der Teilungsfläche, ohne Stützen. Nach dem Kleben schleifen und polieren, das ergibt
  echten Kupferglanz.
- **Schwanz:** TPU 95A, flach gedruckt, 0,1–0,15 mm Schichthöhe. Die 0,6-mm-Blattfeder besteht aus 4–6
  Schichten und biegt in der Schichtebene, also ohne Delaminationsgefahr.
- Ohne Kupfer-Filament: Körper in PETG ergibt nur ≈ 4 g. Das reicht fürs Eisloch auf 2–4 m.

## Teile & Montage
1. Körperhälften mit 2K-Epoxid verkleben (Passnoppen). Die Heck-Tasche (2,4 × 1,6 mm) freihalten.
2. Die Steckzunge des TPU-Schwanzes mit Cyanacrylat plus Primer für TPU (oder flexiblem Kleber) in die
   Tasche kleben.
3. Augen: Halbkugeln in Kontrastfarbe drucken oder lackieren.
4. Drilling mit Sprengring an die Bauchöse, Vorfach mit Snap an die Rückenöse.
5. Abstimmen: Den Köder im Wasserglas an der Hand zittern lassen. Schwingt der Fächer am stärksten bei
   schnellerem Zittern als gewünscht, `leaf_L` verlängern (f₀ ∝ 1/√L).

## Parameter
`leaf_L`, `leaf_t`, `leaf_w` (Abstimmung f₀ ∝ √(w·t³/L)), `fan_L` (Fächerlänge), `line_eye`/`hook_eye`
(Balance), `prof` (Körperform), Farben `col_*`, `tail_ang` (nur für Renderings).

**Geprüft:** Alle STLs dicht und je ein Körper. Wand um die Heck-Tasche mindestens 1,22 mm, Wand zwischen
den Augenfassungen 2,7 mm. Balance und Resonanz sind aus den CAD-Volumina bzw. -Maßen gerechnet.

## Design & Vermarktung
![Farbvarianten](farben.png)
- **Claim:** „Du zitterst – er tanzt.“
- **USPs:**
  1. Abgestimmter Resonanz-Schwanz: Minimales Rutenzittern ergibt maximales Fächerspiel, mit Nachzittern.
  2. Kupferkörper ohne Blei, poliert ein echter Hingucker.
  3. Die Feder lässt sich auf das eigene Zittertempo stimmen (Parameter `leaf_L`).
- **Farbvarianten:** *Kupfer pur* (poliert, Fächer Orange), *Gammarus* (Oliv, Fächer Orange),
  *Mysis* (Perlweiß, Fächer Chartreuse).
- **Zielgruppe:** Eis- und Vertikalangler auf Barsch, Hafen- und Bootsangler im Winter.

## Offene Punkte
- Die TPU-Steifigkeit hängt stark von Temperatur und Marke ab: Bei 2–20 °C liegt f₀ zwischen 3,7 und 5,2 Hz.
  Ein Glas-Test zum Stimmen ist empfohlen.
- Die Dämpfung (Cd = 1,9) ist geschätzt. Höhere Dämpfung senkt die Verstärkung, die Resonanzlage bleibt.
- Der Kleber zwischen TPU und Kupfer-PLA ist die Schwachstelle; der Schwanz trägt aber keine Fischlast,
  weil der Haken am Körper sitzt.
- Design: Die Segmentrillen (Krebspanzer) sind im Modell nur angedeutet; eine Lackierung mit
  Segmentstreifen würde den Krebs-Look stärken.

## Ideen für Varianten
- Zwei Fächer mit verschiedener Abstimmung (4 und 7 Hz) für langsames und schnelles Zittern.
- Seitlich schwingende Version (Feder hochkant) als „Fischchen“ statt Krebs.
- Mini-Version 30 mm für das Eisloch mit Kupferkörper ≈ 4 g.

*Lizenz: CC BY-SA 4.0*
