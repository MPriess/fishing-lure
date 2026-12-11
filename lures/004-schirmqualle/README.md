# 004 – Schirmqualle

![Vorschau](preview.png)

## Konzept
Ein Vertikal- und Meeresjig mit einem **nachgiebigen Schirm aus TPU**, der wie eine Qualle pulsiert.
- **Anheben:** Das Wasser strömt von oben an, drückt die acht Lappen nach unten an den Kern, und der Köder schießt schlank nach oben.
- **Fallen:** Das Wasser strömt von unten in die hohle Schirmseite. Die Lappen schnappen in ihre gedruckte Ruheform zurück, spreizen sich darüber hinaus auf und bremsen wie ein Fallschirm.

So wird jeder Zupfer zu einem Pulsschlag: schnell hoch, schwebend runter. Dabei blitzen die Lappen, und die Silikonfäden („Tentakel“) unter dem Kern wehen. Das Gewicht stellst du **modular mit 1–4 Edelstahl-Muttern M8** im Kern ein, vom Barsch im See bis zum Dorsch in der Ostsee.

## Was ist neu?
- **Kernidee:** Ein federnder Schirm, der *aus der Anströmung allein* zwischen „zu“ (beim Steigen) und „offen“ (beim Fallen) wechselt. Gedruckt ist er in einem Stück aus TPU, ohne Gelenke, Federn oder Weichplastik.
- **Abgrenzung:**
  - *Oktopus-Röcke* und *Skirts* sind schlaffe Fransen. Sie wehen, bilden aber keinen Schirm, der sich schließt und als Bremse öffnet.
  - *Slow-Pitch-Jigs* bremsen mit starren Mulden oder Flächen, ein Beispiel ist ein „Medusa“-Jig mit vier Mulden am Rücken. Ihre Form ändert sich dabei nicht.
  - *Jerk-Squids* bewegen Tentakel in der Pause, haben aber keinen Schirm.
- **Recherche (11.12.2026):**
  - Gesucht wurde nach „jellyfish medusa lure pulsating bell compliant snaps open on pause jig“. Gefunden wurden nur der erwähnte starre Medusa-Slow-Pitch-Jig, Pulse-Jigs und Jerk-Squids. Ein Köder mit nachgiebigem Schirm, der sich öffnet und schließt, war nicht darunter.
  - Verworfen wurde ein Wobbler mit Venturi-Kanal und Schnorchel. Das Prinzip, über einen Venturi-Kanal Luft anzusaugen, ist bereits patentiert (US5915945).
  - Verworfen wurde auch ein „Hüpfstein“-Köder, der über die Oberfläche springt. Das gibt es als Wurftechnik und als Skipping-Köder.

## Steckbrief
| | |
|---|---|
| Kategorie | Vertikaljig / Meeresjig |
| Zielfisch | Dorsch, Makrele, Wolfsbarsch; mit 1 Mutter Barsch und Zander |
| Schirm-Ø / Gesamthöhe | 45 mm / ca. 55 mm (ohne Draht) |
| Gewicht (berechnet) | 13 g (1 Mutter) · 18 g (2) · 24 g (3) · 29 g (4), ohne Haken |
| Verhalten | **sinkend**; Fall mit offenem Schirm ca. 0,26–0,45 m/s, geschlossen etwa doppelt so schnell |
| Gewässer / Technik | Vertikal vom Boot, Slow-Pitch, Faulenzen an Kanten, Hafenbecken |

Physik-Check (trimesh):
- Alle Teile sind wasserdicht und bilden saubere Volumen. Der Schirm wiegt 1,8 g (TPU), der Kern 5,4 g (PETG).
- Die Fallgeschwindigkeit ist mit v = √(2·W / (ρ·c_w·A)) abgeschätzt:
  - offen: c_w ≈ 1,3 (hohle Halbkugel), A = π·22²
  - zu: c_w ≈ 0,8, A = π·13²
- Weil der Schirm die Fallgeschwindigkeit etwa halbiert, verlängert sich die Absinkphase, in der die meisten Bisse kommen.

| Muttern M8 | Gesamt | Netto im Wasser | Fall offen | Fall zu |
|---|---|---|---|---|
| 1 | 13,2 g | 6,8 g | 0,26 m/s | 0,56 m/s |
| 2 | 18,4 g | 11,3 g | 0,34 m/s | 0,72 m/s |
| 3 | 23,6 g | 15,9 g | 0,40 m/s | 0,86 m/s |
| 4 | 28,8 g | 20,4 g | 0,45 m/s | 0,97 m/s |

## Druckeinstellungen
**Schirm** `stl/004-schirmqualle-bell.stl`:
- Material: TPU 95A (oder 85A für einen weicheren Puls).
- Lage: Rand auf dem Bett, Nabe oben, ohne Stützen. Die Kegelwand neigt sich um ca. 48° über; das schafft TPU bei langsamer Druckgeschwindigkeit (20–25 mm/s) und guter Kühlung.
- 2 Perimeter (entspricht 1,0 mm Wand), 0,2 mm Schichthöhe.

**Kern** `stl/004-schirmqualle-core.stl`:
- Material: PETG.
- Lage: Sechskant-Öffnung nach unten, Spitze oben, ohne Stützen. Der Taschenabschluss ist als 45°-Kegel ausgeführt und braucht keine Brücke.
- 3 Perimeter, 30 % Füllung.

**Platzhalter** `stl/004-schirmqualle-spacer.stl`:
- Material: PETG.
- Druck 1–3 Stück. Sie füllen die freien Mutterplätze, damit der Stapel nicht klappert.

## Teile & Montage
**Stückliste:**
- 1–4 Sechskantmuttern M8, DIN 934, **Edelstahl A2/A4** (je ca. 5,2 g, rosten nicht im Salzwasser)
- 0–3 gedruckte Platzhalter
- 15 cm Edelstahldraht Ø 0,8 mm (Meer: Ø 1,0 mm, dann `bore_d = 1.4`)
- 3 Perlen Ø 4 mm
- 1 Sprengring Gr. 3
- 1 Einzelhaken Gr. 1/0–3/0 oder ein Assist-Hook
- Silikonfäden für den Skirt und ein Gummiring

**Montage:**
1. Eine Schnuröse biegen und eine Perle auffädeln.
2. Den **Schirm** von oben durch die Nabe fädeln, mit der hohlen Seite nach unten.
3. Den **Kern** auffädeln, Sechskant-Öffnung nach oben zum Schirm. Muttern und Platzhalter in die Sechskanttasche stapeln, der Schirm deckt sie ab.
4. Unter der Kernspitze zwei Perlen auffädeln und die Hakenöse biegen. Den Sprengring mit dem Haken einhängen.
5. Die Silikonfäden mit einem Gummiring in die Rille an der Kernspitze binden; sie sollten etwas länger als der Haken sein.
6. Prüfen: Den Schirm nach unten zusammendrücken und loslassen. Er muss von selbst wieder aufspringen.

## Parameter zum Anpassen
| Variable | Wirkung |
|---|---|
| `bell_t` | Wandstärke: dünner heißt weicher und mehr Puls; dicker heißt straffer und öffnet schneller |
| `bell_R`, `bell_H` | Schirmgröße: größer heißt mehr Bremse und langsameres Absinken |
| `lobes`, `slit_frac` | Anzahl und Länge der Lappen |
| `nut_n`, `nut_af`, `nut_h` | Mutterplätze, Mutternorm (z. B. M6: af = 10, h = 5) |
| `bore_d` | Drahtbohrung |

## Ideen für Varianten
- Ein Schirm aus nachleuchtendem TPU für die Dämmerung und tiefes Wasser.
- Zwei Schirme übereinander mit versetzten Lappen erzeugen einen doppelten Pulsschlag.
- Ein Mini-Schirm (`bell_R = 12`) als Trailer auf einem Dropshot-Vorfach.
