# 068 Nachbeben – Zwischenstand (unfertig)

Diese Datei ist eine Übergabe an die nächste Sitzung. Nach Fertigstellung des Köders löschen.

## Idee
Winter-Barsch-Vertikalköder (Eis/Boot). Im Körper sitzt ein Feder-Masse-Schwinger in einer abgedichteten Luftkammer:
- Feder: zwei PETG-Zungen als Parallelfeder (0,42 × 1,0 × 19 mm), Teil des Rückgrats.
- Masse: Kupfer-PLA-Block (10 × 6,4 × 8,4 mm, 1,76 g), mit Epoxid auf den Ankerkopf geklebt.
- Ein Rutenruck lädt den Schwinger auf. Ab etwa 0,21 m/s Ruck klickt die Masse an die Anschläge (±1,2 mm).
- Danach bebt der Köder in der Pause mit ≈ 26 Hz nach.
- Abgrenzung zu 059 Zitterkrebs (außen liegender TPU-Fächer, 4,4 Hz): Hier sitzt der Schwinger unsichtbar innen, in Luft. Er hat Klick-Anschläge und bewegt den ganzen Körper.

## Stand
- `068-nachbeben.scad` ist fertig.
  - 4 STLs in `stl/`: body_right/left, spine, mass.
  - Alle Teile sind wasserdicht und einteilig.
  - Keine Kollisionen bei d = −1,2 / 0 / +1,2 (Masse liegt am Anschlag genau an).
  - Wände: Körper ≥ 0,55 (Kante), Zungen 0,42 (gewollt), Masse ≥ 2,2.
- `nachbeben.py` läuft. Ergebnisse:
  - 22,0 g, W' 14,5 gf
  - Wirkpunkt x 4,05 → in der SCAD `xg` auf 4,0 setzen und neu exportieren.
  - k 43 N/m, Durchhang 0,40 mm (`sag` 0,45 → 0,40 setzen), f0 25,7 Hz
  - Spannung: statisch 2,8 MPa, am Anschlag 11,2 MPa (Ermüdung als offener Punkt)
  - Abklingen auf 10 % in ≈ 1,3 s (0,7 s bei doppelter PETG-Dämpfung)

## Bekannter Fehler in nachbeben.py (vor README beheben)
- „Körpergeschwindigkeit“ enthält die Drift nach dem Ruck. Der Körper fliegt frei weiter, weil keine Schnur und kein Wasserwiderstand für die mittlere Bewegung modelliert sind.
- Lösung: Körper nach dem Ruck an einer weichen Schnurfeder hängen lassen, oder die Drift herausrechnen (Hochpass bzw. nur die Schwingkomponente vb − mittlere vb). Danach die Zitteramplitude neu angeben.
- Der Körperanteil der Relativbewegung beträgt ≈ 6,7 %. Bei 1 mm Massenweg zittert der Körper also mit ≈ ±0,07 mm (≈ 11 mm/s bei 26 Hz).

## Offen
1. Renderings: preview.png, mechanik.png (Sequenz + nachbeben.png), farben.png.
2. README.
3. Eintrag in KATALOG (`068 | Nachbeben | Winter-Barsch / Vertikalköder (Eis, Boot) | …`).
4. Eintrag in UPDATES.
5. Push, PushNotification, Chat-Update.
