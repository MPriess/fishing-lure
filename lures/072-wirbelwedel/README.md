# 072 – Wirbelwedel

![Wirbelwedel](preview.png)

> **Claim:** „Egal wie langsam du kurbelst – er wedelt im Takt.“

## Konzept

Ein Winter-Barsch-Swimbait mit einem **selbstabgestimmten Wirbel-Resonanzschwanz**. Er kommt ganz ohne Feder und Antrieb aus.

- Am Schwanzansatz sitzt ein **runder Gelenkkragen (Ø 8 mm)**. Er löst beim Einholen eine Kármán-Wirbelstraße ab, mit **f_Wirbel = St · U / D** (St ≈ 0,21).
- Dahinter dreht sich eine kurze, hohe **Fächerflosse frei auf einem senkrechten Stift**. Ihre einzige Rückstellung ist die Anströmung, sie wirkt wie eine Wetterfahne. Steifigkeit wächst mit U², Trägheit bleibt gleich, also wächst ihre Eigenfrequenz **proportional zum Tempo**.
- Weil beide Frequenzen mit dem Tempo wachsen, hängt ihr Verhältnis nur von der Geometrie ab. Die Flosse (9 mm lang, 20 mm hoch) ist so bemessen, dass **f_Flosse / f_Wirbel = 1,00** gilt. Der Schwanz steht damit **bei jedem Einholtempo in Resonanz** und wedelt mit **±10°** bei 2,6 Hz (0,10 m/s) bis 6,6 Hz (0,25 m/s).

**Warum er im Winter beim Barsch funktioniert:**
- **Kein Mindesttempo:** Gummi-Schaufelschwänze brauchen Tempo, bevor sie anspringen. Der Wirbelwedel ist bei 5 cm/s genauso abgestimmt wie bei 25 cm/s, nur langsamer. Gerade das Schneckentempo, das Winterbarsche wollen, ist abgedeckt.
- **Natürlicher Rhythmus:** Die Wedelfrequenz folgt dem Tempo wie bei einem echten Fischchen, das langsamer schwimmt.
- **Seitenlinie:** Kragen-Wirbel und Flossenschlag bilden eine regelmäßige Druckspur. Unter Eis und in trübem Winterwasser ist das das stärkere Signal.
- **Tief und stabil:** 17 g, 9,3 gf. Das Kupfer-Unterteil hält ihn rollstabil, er hängt waagerecht an der Rückenöse.

## Was ist neu?

- **Kernidee:** **Geometrische Resonanzabstimmung ohne Feder.** Wirbelfrequenz und Wetterfahnen-Eigenfrequenz skalieren beide linear mit dem Tempo. Bei gleichem Verhältnis ist der Schwanz tempounabhängig in Resonanz.
- **Abgrenzung:**
  - 003 Wirbelharfe nutzt Kármán-Wirbel an einem starren Kiel, ohne Resonator.
  - 010 Steinschatten ist ein biegeweicher TPU-Fisch im Wirbelfeld eines vorgelagerten Steins.
  - 032 Galopper ist ein galoppierendes Vierkantprisma an einer TPU-Parallelfeder (Selbsterregung, Federabstimmung, Mindesttempo).
  - 059 Zitterkrebs braucht Rutenzittern auf eine feste Frequenz.
  - Neu ist der *starre, federlose* Gelenkschwanz, dessen Eigenfrequenz über die Strömung mit dem Tempo mitwandert und auf den eigenen Kragen-Nachlauf abgestimmt ist.
  - Markt-Check ohne Online-Recherche (Nutzervorgabe), aus Fachwissen: Einen Köder mit tempounabhängig abgestimmtem Wirbel-Resonanzschwanz kenne ich nicht.

## Physik in Zahlen

Rechnung: [`wirbelwedel.py`](wirbelwedel.py). Massen und Schwerpunkte stammen aus den STLs. Die Flosse wird in Streifen aus dem STL-Schnitt zerlegt. Steifigkeit und Dämpfung aus der Anströmung folgen der Theorie schlanker Flügel (C_Lα aus der Streckung), die Trägheit enthält die Zusatzmasse der quer bewegten Platte. Die Strouhal-Zahl für den Kragen ist 0,21. Die Wirbelböe v′/U ≈ 0,35 im Bildungsbereich klingt über 2,5 D ab (Schätzung).

![Mechanik](mechanik.png)

| Größe | Wert |
|---|---|
| Masse / Volumen / Unterwassergewicht | 17,0 g (Kupfer-Unterteil 11,3, PETG-Oberteil 4,5, Flosse 0,23) / 7,7 ml / 9,3 gf |
| Rollstabilität / Hängelage | +1,73 mm / 0,2° (waagerecht) |
| Flosse | 54 mm², Streckung 2,2, I = 28 g·mm² mit Wasser |
| Eigenfrequenz Wetterfahne | 26,2 Hz je m/s |
| Wirbelablösung Kragen Ø 8 | 26,2 Hz je m/s → **Verhältnis 1,00** |
| Dämpfungsgrad aus der Anströmung | ζ = 0,74 (tempounabhängig, geometriebedingt) |
| Ausschlag | **±10,5°** (wirksame Böe ≈ 16°), Flossenspitze ±2,4 mm, Anschlag ±17° |
| Frequenz bei 0,05 / 0,10 / 0,15 / 0,20 / 0,25 m/s | 1,3 / 2,6 / 3,9 / 5,2 / 6,6 Hz |
| Re am Kragen | 250–1300 (Kármán-Straße stabil ausgebildet) |

**Was die Abstimmung bringt:** Wegen ζ ≈ 0,74 ist die Resonanz breit. Bei f_Flosse/f_Wirbel = 1,58 (erste Fassung mit langer Flosse) lagen nur ±4,7° vor, abgestimmt sind es ±10,5°, und das bei jedem Tempo.

**Festigkeit:** Rückenöse → Hakenöse in einem durchgehenden PETG-Rückgrat (3,0 mm, flach gedruckt). Ösenränder 1,3 mm × 3 mm × 2 → **≈ 350 N**. Flosse und Kragen liegen nicht im Kraftweg.

## Steckbrief

| | |
|---|---|
| Kategorie | Winter-Barsch / Swimbait (Zitterschwanz) |
| Zielfisch | Barsch (Winter, 3–10 m) |
| Länge / Höhe / Breite | ≈ 65 mm / 20 mm Körper, Flosse 20 mm (31 mm mit Ösen) / 13 mm |
| Gewicht (berechnet) | 17,0 g ohne Haken, sinkend (9,3 gf) |
| Verhalten | Wedelt ab Schritttempo; ±10°, 2,6–6,6 Hz bei 0,1–0,25 m/s; sinkt waagerecht |
| Technik | Langsames Einholen grundnah, Schleppen mit Elektromotor, Faulenzen mit Schleichphasen |

## Druckeinstellungen

| Teil | Material | Einstellungen |
|---|---|---|
| `lower_right`, `lower_left` | Kupfer-PLA | Innenfläche aufs Bett, 0,12 mm, 100 % |
| `upper_right`, `upper_left` | PETG | Innenfläche aufs Bett, 0,12 mm, 100 % |
| `spine` | PETG | flach, 0,2 mm, 100 % |
| `tail_half` (2×) | PETG (gold / Chartreuse / pink) | flach, 0,12 mm, 100 % |
| `pin`, `eye` (2×) | PETG | liegend bzw. flach, 0,12 mm |

Stützen: keine.

## Teile & Montage

Stückliste: 10 gedruckte Teile (2 Ober- und 2 Unterteile, Rückgrat, 2 Flossenhälften, Stift, 2 Augen) · 1 Sprengring Gr. 3 · Drilling Gr. 12 oder Einzelhaken Gr. 6–8 (Widerhaken andrücken für schonendes Lösen) · 2K-Epoxid.

1. **Flosse:** Die beiden Flossenhälften bündig verkleben, die Stiftbohrung muss frei bleiben.
2. **Rückgrat und Unterteile:** Rückgrat in die Tasche eines Kupfer-Unterteils legen, zweites Unterteil aufkleben.
3. **Flosse einsetzen:** Das Gelenkauge der Flosse zwischen die Kragenlaschen setzen und den Stift von unten durchstecken.
4. **Oberteile aufkleben.** Kragenlaschen und Stift dürfen keinen Kleber abbekommen. Die Flosse muss mit einem Anpusten frei hin und her pendeln (Anschlag ±17°).
5. Augen einkleben, Haken an die Bauchöse, Schnur mit Snap an die Rückenöse.
6. **Probe:** Im Waschbecken langsam durchziehen. Die Flosse wedelt gleichmäßig, bei doppeltem Tempo doppelt so schnell.

## Parameter zum Anpassen

`072-wirbelwedel.scad`:
- `Dk`: Kragendurchmesser. Größer heißt langsamer wedeln (f ∝ 1/D). Die Flosse muss dann mitwandern.
- `Lf`, `Hf`: Flossenlänge und -höhe, bestimmen die Abstimmung. Kürzer und höher erhöht f_Flosse.
- `thmax`: Anschlaggeometrie.
- `xe`, `xh`: Ösen. `prof`, `outl()`: Körperform.
- **Abstimmen:** `python3 wirbelwedel.py Lf=9 Hf=10` rechnet Varianten und gibt das Verhältnis f_n/f_s aus.

**Geprüft:**
- Alle 8 STLs sind wasserdicht, einteilig und liegen flach auf.
- **Kollisionsfrei** bei −10°, 0°, +10°: Flosse gegen Ober- und Unterteil beider Seiten sowie gegen den Stift jeweils 0 mm³. Der **Anschlag greift ab ≈ ±17°** (Anschlagnase am Gelenkauge gegen die Ringsektoren im Kragen, Kontakt 0,02 mm³ bei 17°).
- Rückgrat gegen Körper: 0 mm³.

## Design & Vermarktung

- **Claim:** „Egal wie langsam du kurbelst – er wedelt im Takt.“
- **USPs:**
  1. **Wedelt schon im Schneckentempo** und bleibt bei jedem Tempo gleich stark.
  2. **Keine Feder, kein Gummi:** Nichts ermüdet, nichts reißt ab, auch bei 2 °C kein steifer Schwanz.
  3. **Markanter Look:** Gelenkkragen und Fächerflosse in Leuchtfarbe.
- **Farbvarianten:** ![Farben](farben.png)
  - *Goldflosse*: PETG oliv, Kupfer-Unterteil, Flosse gold-orange
  - *Grünschimmer*: PETG dunkeloliv, Kupfer oliv patiniert, Chartreuse-Flosse
  - *Silberling*: PETG silbergrau, helles Kupfer, pinke Flosse
- **Zielgruppe:** Barschangler, die im Winter langsam und grundnah fischen und eine Alternative zum Gummifisch suchen, der bei Kälte steif wird.

## Offene Punkte

- **Wirbelstärke am Flossenort** (v′/U ≈ 0,35, Abklingen 2,5 D) ist geschätzt. Der echte Ausschlag kann zwischen ±5° und ±15° liegen.
- **Strouhal-Zahl** bei Re 250–1300 liegt zwischen 0,19 und 0,21. Die Abstimmung verschiebt sich damit um < 10 %, unkritisch bei ζ = 0,74.
- **Wechselwirkung:** Die schwingende Flosse wirkt auf die Wirbelablösung zurück (Lock-in). Das kann den Ausschlag vergrößern, ist aber nicht modelliert.
- **Reibung am Stift** und Algen bremsen die freie Flosse. Nach jedem Angeltag spülen.
- Wassertest und Fischreaktion ungetestet.

## Ideen für Varianten

- **Doppelkragen:** zwei Kragen übereinander mit verschiedenen Durchmessern, die zwei Flossenteile in Schwebung treiben.
- **Großer Wirbelwedel** (Ø 12) für Hecht im Frühjahr: langsamer, kräftiger Schlag.
- **Wirbelwedel als Dropshot-Fisch** mit seitlicher Öse.

*Lizenz: CC BY-SA 4.0*
