# 058 – Klepsydra

![Klepsydra – Eisbarsch](preview.png)

> **„Die Uhr, die den Köder langsamer macht.“**

## Konzept
Ein schwimmender Wobbler für das **Winter-Barschangeln am Carolina- oder Dropshot-Rig** mit eingebauter,
komplett gedruckter **Wasseruhr** (Klepsydra). Im Bauch sitzt ein 2,3-ml-Tank. Vorne lässt ihn ein gedrucktes
Kapillar-Labyrinth (34 mm, Querschnitt 1,0 × 0,8 mm) langsam voll Wasser laufen; hinten entweicht die Luft
durch eine Entlüftung in der „Schnorchelflosse“ als feiner Blasenfaden.

- **Beim Absinken** drückt der Wasserdruck die Tankluft zusammen (Boyle). Der Köder verliert schon auf dem
  Weg nach unten einen Teil seines Auftriebs.
- **Am Grund** perlt die Restluft aus, und innerhalb von ≈ 25 s (Halbwert, ganz voll nach ≈ 70–85 s) sinkt die Auftriebsreserve von
  ≈ 1,6 g auf **0,36 g**. Der Köder steigt nach jedem Zupfer erst mit 13 cm/s, später nur noch mit
  **≈ 6 cm/s** in Zeitlupe auf und steht zaghaft über dem Blei.
- **Der nächste Wurf** schleudert das Wasser durch die Entlüftung wieder hinaus (≈ 0,1 s bei Wurf-
  Beschleunigung, ≈ 0,6 s beim Hängen an der Rutenspitze). Danach beginnt die Uhr von vorn.

**Warum das im Winter beim Barsch funktioniert:** Bei 2–6 °C ist der Stoffwechsel der Barsche stark gedrosselt.
Sie stehen tief und dicht am Grund, verfolgen kaum und nehmen am ehesten, was langsam und lange im Blickfeld
schwebt. Die Klepsydra liefert beides von selbst: Gleich nach dem Absinken steht sie hoch und gut sichtbar
über dem Blei und lockt die Barsche heran. Je länger der Angler wartet, desto zaghafter wird sie, und der
Blasenfaden aus der Flosse ist ein zusätzlicher leiser Reiz. Damit bekommt die typische Winterführung
„lange Pause, minimal zupfen“ ein eingebautes Tempo-Programm.

![Mechanik](mechanik.png)

## Was ist neu?
- **Kernidee:** Eine **zeitgesteuerte Auftriebsabnahme**: Ein Tank, der über ein gedrucktes Kapillar-Labyrinth
  definiert langsam vollläuft, verwandelt den Köder nach jedem Wurf selbsttätig vom auftriebsstarken Floater
  in einen fast neutralen „Zeitlupen-Steiger“. Der Wurf setzt die Uhr zurück. Die Zeitkonstante ergibt sich
  aus der Länge des Labyrinths (Parameter `pass_x`).
- **Abgrenzung (Markt-Check):** *Markt-Check ohne Online-Recherche (Nutzervorgabe), aus Fachwissen.*
  Bekannt sind wasserbefüllbare Wurfposen und Bombarden (von Hand befüllt, keine Zeitsteuerung), Suspender
  mit festem Trimm und Rassel- oder Lockstoffkammern. Eine Kapillar-Wasseruhr, die den Auftrieb eines Köders
  nach jedem Wurf automatisch über die Zeit absenkt, ist mir nicht bekannt.
  Im Repo: 027 Glockenheber (Kippschwingung an der Oberfläche), 040 Druck-Hochpass (Luftpolster + Kapillare
  als Filter für Druckwechsel) und 052 Luftfeder-Kolben verfolgen andere Ziele. Die Klepsydra ist der erste
  Köder mit einer zeitabhängigen Auftriebskurve.

## Physik in Zahlen
Rechnung: [`wasseruhr.py`](wasseruhr.py) (Volumina aus den CAD-STLs), Plot: `wasseruhr.png`.
Wasser bei ≈ 4 °C (Viskosität 1,6 mPa·s), Labyrinth 34 mm.

| Tiefe | Reserve nach dem Absinken (Boyle) | Halbwertszeit | nach 60 s | Endzustand |
|---|---|---|---|---|
| 4 m | +1,95 g (steigt 15 cm/s) | 25 s | +0,54 g | +0,36 g (6,4 cm/s) |
| 8 m | +1,60 g (13 cm/s) | 23 s | +0,44 g | +0,36 g (6,4 cm/s) |
| 12 m | +1,38 g (12,5 cm/s) | 22 s | +0,39 g | +0,36 g (6,4 cm/s) |

- **Trocken** an der Oberfläche: Hülle 17,4 ml, Masse 14,9 g mit zwei Drillingen #6–8 und Sprengringen (je ≈ 0,75 g gerechnet),
  Reserve +2,56 g (17 cm/s).
- **Ausperlen:** Die Blase am Ø3,5-Auslass braucht 4σ/d ≈ 86 Pa. Die Schnorchelflosse hebt den Auslass auf
  z = 15,5 mm, dadurch reicht die Wassersäule bis zum Tankdach (z ≈ 6,5), und der Tank läuft unter Wasser
  vollständig voll.
- **Zeitkonstante einstellbar:** 20 mm Labyrinth ergibt ≈ 14 s, 34 mm ≈ 23 s, 54 mm ≈ 37 s Halbwertszeit.
  Kaltes Wasser ist zäher, deshalb läuft die Uhr im Winter etwa 1,6× langsamer als im Sommer.
- **Druckfestigkeit:** Die geschlossene Luftschale hat 2,8 mm Wand. Bei 12 m (118 kPa) liegt die
  Membranspannung in der gewölbten Schale bei ≈ 0,2 MPa. Die ebenen Tankwände (≥ 1,35 mm, Spannweite ≈ 10 mm)
  kommen auf ≈ 3 MPa, bei einer PETG-Festigkeit von ≈ 50 MPa.
- **Gedruckte Ösen:** 2 mm breite Ringstege in der Schichtebene, je Hälfte 2 × 2 × 1,6 mm. Mit Biegeabschlag
  ergibt das **≈ 190 N** (Ziel ≥ 100 N).

## Steckbrief
| | |
|---|---|
| Kategorie | Winter-Barsch / Schwebe-Wobbler für Carolina- und Dropshot-Rig |
| Zielfisch | Barsch (Winter, 4–12 m) |
| Länge / Gewicht | ≈ 98 mm inkl. Lippe / 14,9 g mit Haken |
| Teile | 2 Körperhälften, 2 Augen (gedruckt) + 2 Drillinge #6–8, 2 Sprengringe |
| Rig | Carolina (Vorfach 40–80 cm, 10–20 g Blei) oder Dropshot mit Seitenarm-Blei |

## Druckeinstellungen
- PETG, 0,12 mm Schichthöhe, **100 % Infill** (die Auftriebskurve ist auf Vollmaterial gerechnet,
  der Auftrieb kommt allein aus den konstruierten Luftkammern).
- Hälften liegen auf der Teilungsfläche (`body_right`, `body_left`, in der STL bereits gedreht), ohne Stützen.
  Das Labyrinth liegt als 0,4 mm tiefe Rinne in der Bettseite, die Luftkammern jeder Hälfte sind durch einen
  0,8-mm-Mittelsteg schon vor dem Kleben dicht.
- Flusskalibrierung prüfen: 3 % Überextrusion entsprechen ≈ 0,3 g Mehrgewicht. Das ist fast die ganze Endreserve.

## Teile & Montage
1. Beide Hälften und zwei Augen drucken. Labyrinth-Rinne, Einlass und Entlüftung mit einer Nadel von Fäden befreien.
2. Durchblasprobe vor dem Kleben: Hälften zusammenhalten, in den Bauch-Einlass blasen; es muss Luft aus der Flosse kommen.
3. 2K-Epoxid nur auf den Außenrand und um die Tankwand auftragen, **nicht in die Labyrinth-Rinne**. Mit den
   Passnoppen zentrieren und pressen.
4. Augen einkleben, Drillinge an Bauch- und Heckhakenöse, Vorfach an die Nasenöse.
5. Wassertest: Köder untertauchen. Nach ≈ 1 min muss er langsam aufsteigen (≈ 6 cm/s). Sinkt er, war die
   Extrusion zu hoch: Labyrinth verlängern hilft dann nicht, einen leichteren Haken (#10) verwenden.

## Parameter
`pass_x` (Anzahl und Lage der Labyrinth-Gänge, gibt die Zeitkonstante vor), `kap_w`/`kap_d` (Kanalquerschnitt),
`tank_r`/`tank_sy` (Tankgröße, gibt die Auftriebsdifferenz vor), `wall` (Schalenwand, gibt die Endreserve vor),
`vent_d` (Auslass), Farben `col_*`.

**Geprüft:** Alle STLs dicht und manifold. Je Hälfte ein Körper plus die gewollten, geschlossenen
Luftkammern. Mindestwand 1,2 mm zur Außenhaut an allen Hohlräumen außer an gewollten Öffnungen (Einlass,
Auslass, Augenfassung, Kiemenrille); Luftkammer ↔ Tank/Labyrinth mindestens 1,34 mm. Auftrieb, Füllkurve und
Entleeren sind aus den CAD-Volumina gerechnet.

## Design & Vermarktung
![Farbvarianten](farben.png)
- **Claim:** „Die Uhr, die den Köder langsamer macht.“
- **USPs:**
  1. Automatisches Tempo-Programm: erst auffällig hoch, dann Zeitlupe, bei jedem Wurf von vorn.
  2. Feiner Blasenfaden aus der Schnorchelflosse, solange die Uhr läuft.
  3. 100 % gedruckt, ohne Blei und ohne Draht; die Zeitkonstante ist per Parameter einstellbar.
- **Farbvarianten:** *Eisbarsch* (Olivgrün mit dunklen Barschbinden, orange Flossen),
  *Raureif* (Silberweiß/Eisblau, Auge Gelb, für klares Winterwasser),
  *Glut* (Chartreuse/Orange, Auge Rot, für trübes Wasser und wenig Licht).
- **Zielgruppe:** Winter-Barschangler mit Finesse-Montagen (Carolina, Dropshot), Hafen- und Kanalangler,
  Technik-Fans, die ein „Uhrwerk“ im Köder zeigen wollen.

## Offene Punkte
- Die Endreserve von 0,36 g reagiert empfindlich auf Druckertoleranzen (±0,3 g). Ein Wassertest ist Pflicht,
  ein Haken eine Nummer kleiner oder größer trimmt nach.
- Ob die Blasen gleichmäßig ausperlen oder in Schüben kommen, hängt von der Oberflächengüte im Auslass ab.
  Ein Wassertest im Glas steht noch aus.
- Treibgut oder Schlamm im 1-mm-Labyrinth verstopft die Uhr. Nach dem Angeln mit Leitungswasser durchspülen.
- Bei Wassertemperaturen um 1–2 °C wird das Wasser noch zäher, die Uhr läuft dann ≈ 10 % langsamer.

## Ideen für Varianten
- 7-cm-Version für kleinere Barsche (Volumina skalieren mit 0,51; die Zeitkonstante bleibt bei kürzerem Labyrinth gleich).
- Eisangel-Version ohne Lippe, senkrecht hängend: wird mit der Zeit langsamer im Pendeln.
- Wechselbare, steckbare Labyrinth-Patronen für 10 / 25 / 45 s.

*Lizenz: CC BY-SA 4.0*
