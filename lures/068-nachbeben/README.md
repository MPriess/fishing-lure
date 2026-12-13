# 068 – Nachbeben

![Nachbeben](preview.png)

> **Claim:** „Ein Ruck – und er bebt weiter, wenn du stillhältst.“

## Konzept

Ein Vertikalköder mit einem **unsichtbaren Feder-Masse-Schwinger** im Bauch. Er sitzt in einer abgedichteten **Luftkammer**: Zwei hauchdünne PETG-Zungen (0,42 mm) bilden eine Parallelfeder. Sie sind Teil des Rückgrats und tragen einen 1,76-g-Block aus Kupfer-PLA.

- **Rutenruck** (ab ≈ 0,21 m/s): Die Masse bleibt kurz zurück und **klickt** an die gedruckten Anschläge (±1,2 mm).
- **Pause:** Die Feder ist geladen. Die Masse schwingt in Luft kaum gedämpft mit **≈ 26 Hz** weiter. Weil sie 8 % der Köder­masse ausmacht, **bebt der ganze Körper** mit: ±0,08 mm direkt nach dem Ruck, ≈ 1,3 s lang abklingend.
- **Absenken / Hängen:** Keine Anregung, also Stille. Der Köder steht ruhig.

So wird aus jedem kurzen Anheben ein „Nachbeben“: Der Köder hängt still in der Pause, aber er lebt.

**Warum er im Winter beim Barsch funktioniert:**
- Im 2–8 °C kalten Wasser jagen Barsche wenig und nehmen am liebsten **in der Pause**. Genau dann arbeitet der Nachbeben, ohne dass der Köder sich von der Stelle bewegt. Das Wasser muss keine Energie liefern, die kommt aus dem gespeicherten Ruck.
- **Seitenlinie statt Augen:** In 4–15 m Tiefe unter Eis oder bei trübem Winterwasser ist es dunkel. Die Seitenlinie des Barschs spricht auf Nahfeld-Schwingungen im Bereich 10–100 Hz besonders gut an. 26 Hz liegt mitten darin und erinnert an das Flossenzittern eines ruhenden Kleinfischs.
- **Kleine, feine Reize:** Das Beben ist winzig (Zehntelmillimeter), es klingt natürlich ab. Kein Rasselstakkato, das träge Winterbarsche eher verschreckt.
- 22 g, 14,5 gf unter Wasser: genug für 4–15 m auch bei etwas Drift, kompakt (64 mm) wie ein Winterbeutefisch.

## Was ist neu?

- **Kernidee:** Ein **innen liegender, auf ≈ 26 Hz abgestimmter Feder-Masse-Speicher in Luft**. Er nimmt die Energie des Rutenrucks auf und gibt sie in der Pause als Körperzittern ab. Der Köder arbeitet also *nach* der Bewegung, nicht während.
- **Feder und Rückgrat aus einem Stück:** Die beiden Zungen sind direkt aus dem PETG-Rückgrat gedruckt (Parallelfeder: Masse verschiebt sich, ohne zu kippen). Die Vorbiegung im Druck (0,40 mm) hebt den Durchhang durch das Eigengewicht genau auf.
- **Abgrenzung:**
  - *Rasseln* (freie Kugeln) klicken nur, solange der Köder bewegt wird. Ohne Feder schwingen sie nicht nach.
  - *Blade Baits / Vibes* vibrieren nur unter Zug.
  - *Elektronische Vibrationsköder* brauchen Akku und Motor. Hier steckt kein Fremdteil drin.
  - Im Katalog: 059 Zitterkrebs hat einen außen liegenden TPU-Fächer bei 4,4 Hz, der im Wasser stark gedämpft wird. 054 Resonanzrassel nutzt rollende Kugeln, die nur bei passender Wobbelfrequenz klopfen. Beim Nachbeben sitzt der Schwinger unsichtbar innen in Luft, hat Klick-Anschläge und bewegt den ganzen Körper.
  - Markt-Check ohne Online-Recherche (Nutzervorgabe), aus Fachwissen: Einen gedruckten Vertikalköder mit innerem, abgestimmtem Feder-Masse-Nachschwinger kenne ich nicht.

## Physik in Zahlen

Rechnung: [`nachbeben.py`](nachbeben.py) (Massen und Schwerpunkte aus den STLs, Parallelfeder, mitbewegtes Wasser, Zeitsimulation mit Anschlagstößen)

![Mechanik](mechanik.png)

| Größe | Wert |
|---|---|
| Masse / Verdrängung / Unterwassergewicht | 22,0 g (Körper 19,3, Rückgrat 1,0, Schwingmasse 1,76) / 7,5 ml / 14,5 gf (ohne Haken) |
| Wirkpunkt x / Schnuröse x | 4,04 / 4,0 mm → hängt waagerecht |
| Federsteifigkeit (2 Zungen 0,42 × 1,0 × 19 mm, E = 2 GPa) | 43 N/m |
| Durchhang durch Eigengewicht = Vorbiegung im Druck | 0,40 mm |
| Eigenfrequenz (Masse + 37 % Zunge gegen Körper + 4,3 g Wasser) | **25,7 Hz** |
| Anschlag-Schwelle (Ruck-Geschwindigkeit) | ≈ 0,21 m/s |
| Abklingen auf 10 % | ≈ 1,3 s (0,8 s bei doppelter PETG-Dämpfung) |
| Körperanteil der Relativbewegung | 6,7 % |
| Körperzittern nach Ruck 0,25 m/s | **±0,08 mm / 13 mm/s** direkt danach, ±0,04 mm nach 0,5 s |
| Körperzittern nach sanftem Ruck 0,10 m/s | ±0,05 mm (ohne Klick) |
| Biegespannung Zungenwurzel | 2,8 MPa statisch, 11,2 MPa am Anschlag |

*Korrektur gegenüber dem ersten Rechenstand:* Der Körper hängt nach dem Ruck jetzt an einer weichen Schnurfeder (Rutenspitze + Mono, 8 N/m) mit Wasserwiderstand. Für das Zittern wird nur die Schwingkomponente gewertet (gleitender Mittelwert über eine Periode abgezogen). Vorher war die freie Drift des Körpers mitgezählt.

**Festigkeit:** Schnuröse, Bauchöse und Schwanzöse sitzen im durchgehenden **PETG-Rückgrat** (1,6 mm, flach gedruckt, Zug in der Schichtebene). Ösenränder 1,2 / 1,3 / 1,1 mm breit → 2 × 1,2 × 1,6 mm² × 45 MPa ≈ **170 N** (Schnuröse), 185 N (Bauch), 160 N (Schwanz). Um die Kammer läuft das Rückgrat in zwei Stegen von je ≈ 1,9 × 1,6 mm (≈ 270 N zusammen). Die Last läuft nicht über Klebung.

## Steckbrief

| | |
|---|---|
| Kategorie | Winter-Barsch / Vertikalköder (Eis, Boot) |
| Zielfisch | Barsch (Winter, 4–15 m) |
| Länge / Höhe / Breite | 64 mm (mit Schwanz) / 21 mm Körper (31 mm mit Ösen) / 12,4 mm |
| Gewicht (berechnet) | 22,0 g ohne Haken, sinkend (14,5 gf) |
| Lauftiefe / Verhalten | 4–15 m vertikal; Ruck → Klick + 1,3 s Beben, Pause still bebend, Absenken ruhig |
| Gewässer / Technik | Eisloch, Vertikal vom Boot, Faulenzen am kurzen Strich |

## Druckeinstellungen

| Teil | Material | Einstellungen |
|---|---|---|
| `body_right`, `body_left` | Kupfer-PLA (≈ 3,5 g/cm³) | Teilungsfläche aufs Bett, 0,12 mm, 100 % Füllung, gehärtete Düse. Kammer und Taschen liegen offen nach oben, keine Stützen |
| `spine` | PETG (Orange / Chartreuse / Pink) | flach, **0,2 mm**, 100 %. Wird mit Vorbiegung gedruckt (`sag` = 0,40). Die Zungen sind **eine Extrusionsbahn** (0,42 mm): im Slicer „dünne Wände drucken“ / Arachne aktivieren und in der Vorschau prüfen, dass jede Zunge als durchgehende Linie erscheint. Langsam (20 mm/s), Lüfter 30 % |
| `mass` | Kupfer-PLA | Taschenöffnung oben, 0,12 mm, 100 % |
| `eye` (2×) | PETG Orange / Weiß / Schwarz | flach, 0,12 mm, 100 % |

Stützen: keine.

## Teile & Montage

Stückliste: 6 gedruckte Teile (2 Körperhälften, Rückgrat mit Feder, Schwingmasse, 2 Augen) · 2 Sprengringe Gr. 3–4 · Drilling Gr. 10 oder Einzelhaken Gr. 6–8 · 2K-Epoxid (5 min) · optional Snap mit kleinem Wirbel.

1. **Masse aufsetzen:** Etwas Epoxid in die Tasche des Masseblocks, Block auf den Ankerkopf an den Zungenspitzen schieben. Rückgrat flach hinlegen, aushärten lassen. Kein Kleber an die Zungen!
2. **Freigang prüfen:** Rückgrat am Schwanz halten, den Block antippen. Er muss frei und hell nachschwingen.
3. **Gehäuse schließen:** Rückgrat in die Tasche der rechten Hälfte legen. Die Fugenflächen außerhalb der Kammer dünn mit Epoxid bestreichen, linke Hälfte aufsetzen, zusammenpressen. Die **Kammer muss luftdicht** werden, sonst dämpft eindringendes Wasser den Schwinger.
4. **Dichtprobe:** 2 min in warmes Wasser halten. Es dürfen keine Bläschen aufsteigen. Undichte Fugen außen mit dünnem Epoxid überziehen.
5. **Klickprobe:** Köder an der Schnur hängen, kurz anrucken. Er muss hörbar klicken und spürbar in der Hand nachzittern.
6. Augen in die Mulden kleben.
7. Drilling Gr. 10 (oder schonender: Einzelhaken Gr. 6–8 mit angedrückten Widerhaken) per Sprengring an die Bauchöse, optional einen zweiten Einzelhaken an die Schwanzöse. Schnur mit Snap an die Rückenöse.

## Parameter zum Anpassen

`068-nachbeben.scad`:
- `Lz`, `tz`, `tw`: Zungenlänge, -dicke, -breite → Federsteifigkeit k ∝ tw·tz³/Lz³. Länger = tiefer gestimmt.
- `bl`, `bh`, `bw`: Größe des Masseblocks → schwerere Masse = tiefere Frequenz, stärkeres Körperbeben.
- `s`: Anschlagweg (±1,2 mm). Kleiner = mehr Klicks, früher Schwelle.
- `sag`: Vorbiegung im Druck = Durchhang (mit `nachbeben.py` neu rechnen, wenn Masse oder Feder geändert werden).
- `xg`: Schnuröse x (= Wirkpunkt, hängt waagerecht).
- `prof`, `outl()`: Körperform. `er`: Augenradius.

**Feintrimm:**
- Klickt zu selten → `s` 1,0.
- Bebt zu kurz → Kammer besser abdichten (Wasser dämpft), oder PETG statt PLA für die Zungen prüfen.
- Hängt schräg → `xg` um ±0,5 mm.

**Geprüft:**
- Alle 6 STLs sind wasserdicht und einteilig.
- **Kollisionsfrei** bei Massenweg −1,2 / 0 / +1,2 mm: Schnittvolumen Rückgrat–Körper, Masse–Körper, Masse–Rückgrat = 0 mm³. An den Anschlägen liegt die Masse genau an.
- Wände: Körper ≥ 0,55 mm (nur an der Kante), Zungen 0,42 mm (gewollt), Masse ≥ 2,2 mm.
- Massen, Schwerpunkte und Verdrängung stammen aus den STL-Volumina.

## Design & Vermarktung

- **Claim:** „Ein Ruck – und er bebt weiter, wenn du stillhältst.“
- **USPs:**
  1. **Arbeitet in der Pause:** Der Köder zittert nach jedem Anheben über eine Sekunde weiter. Genau dann, wenn Winterbarsche beißen.
  2. **Klick + Beben:** Kurzer Anschlag-Klick beim Ruck, danach feines 26-Hz-Beben für die Seitenlinie.
  3. **Unsichtbare Technik:** Feder und Masse sitzen geschützt in einer trockenen Kammer. Nichts hängt außen, nichts verkrautet, kein Akku.
- **Farbvarianten:** ![Farben](farben.png)
  - *Kaulbarsch*: braun patiniertes Kupfer, oranges Rückgrat, oranges Auge
  - *Eisbarsch*: oliv patiniertes Kupfer, Chartreuse-Rückgrat, weißes Auge
  - *Kupferblitz*: poliertes Kupfer, pinkes Rückgrat, schwarzes Auge
- **Zielgruppe:** Eis- und Vertikalangler, die mit Balancern und Blade Baits fischen und einen Köder für die „Pause“ suchen. Der Effekt lässt sich in der Hand sofort spüren (anrucken → es kribbelt) und gut im Video mit Zeitlupe zeigen.

## Offene Punkte

- **Ermüdung der Zungen:** 11,2 MPa am Anschlag bei jedem Klick. Pro Ruck ≈ 35 Schwingungen; über eine Saison sind das Hunderttausende Lastwechsel. Die Dauerfestigkeit dünner gedruckter PETG-Bahnen ist unsicher. Im Dauertest prüfen, eventuell `s` verkleinern.
- **Druckgenauigkeit:** Eine 0,42-mm-Zunge schwankt im Druck um ±0,05 mm. Das verschiebt k um ±35 % und f₀ um ±17 % (22–30 Hz). Für die Funktion unkritisch, aber die Vorbiegung passt dann nicht exakt (Ruhelage bis ±0,15 mm außermittig).
- **Dämpfung** (Wasser am Körper, Werkstoffdämpfung PETG) ist geschätzt. Abklingzeit 0,7–1,3 s.
- **Dichte Kammer:** Dringt Wasser ein, wird der Schwinger stark gedämpft. Dann bleibt nur der Klick.
- Lauf und Bisswirkung im Wasser ungetestet.

## Ideen für Varianten

- **Zwei Schwinger** mit verschiedenen Frequenzen (z. B. 18 und 35 Hz) für ein Schwebungs-Beben.
- **Eis-Mini** mit 12 g und kürzeren Zungen für 2–6 m.
- **Schwinger quer zur Längsachse**, damit der Köder in der Pause seitlich schüttelt statt vertikal.

*Lizenz: CC BY-SA 4.0*
