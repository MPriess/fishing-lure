# 041 – Drehzug

![Vorschau: zweiteiliger Twitchbait, Kopf und Schwanz durch einen Korb aus sechs schrägen TPU-Stäben verbunden](preview.png)
![Längsschnitt: Durchgangsdraht von der Nasenöse durch Kopf, Gelenkmitte und Schwanz bis zur Schwanzöse; Luftkammern oben, Wolfram/Stahl unten](mechanik.png)

## Konzept
Ein Twitchbait aus **Kopf und Schwanz**. Dazwischen sitzt kein Scharnier, sondern ein **Zug-Dreh-Gelenk** aus TPU: sechs schräg gestellte Stäbe zwischen zwei Scheiben, ein kleiner Korb in Hyperboloid-Form (wie ein verdrehter Strohhalm-Korb).

Zieht man an einem solchen Korb, wollen sich die Stäbe aufrichten. Das geht nur, wenn sich die beiden Scheiben **gegeneinander verdrehen**. Axialer Zug wird so zur Drehung.

- **Gleichmäßiges Einholen:** Der Zug im Gelenk ist klein (≈0,02–0,05 N). Der Schwanz bleibt fast aufrecht (1–4°).
- **Twitch:** Trägheit und Widerstand des Schwanzes ziehen kurz mit ≈0,2–0,5 N am Gelenk. Der Schwanz **rollt um ≈20–50°** und kippt seine breite Flanke zur Seite: ein Blitz nur am Hinterteil, während der Kopf ruhig läuft.
- **Pause:** Die Stäbe federn zurück, und der Schwanz dreht sich aufrecht zurück, gedämpft und mit einem kleinen Nachschwingen.

Die Last eines Fisches läuft **nie über das TPU**: Der Edelstahldraht geht von der Nasenöse durch das Gelenk und den Schwanz bis zur Schwanzöse. Der Schwanz gleitet höchstens 1,6 mm auf dem Draht nach hinten und liegt dann an der Öse an.

## Was ist neu?
- **Kernidee:** Ein **Zug-Dreh-Kopplungsgelenk** (chirales Stabgitter, Hyperboloid) verbindet Kopf und Schwanz. Der Rollwinkel des Schwanzes folgt dem momentanen Zug, also der Stärke des Rucks. Kopf und Schwanz rollen dadurch **gegeneinander**, ohne Scharnier, Achse oder Strömungsfläche, die das Rollen antreibt.
- **Abgrenzung (Markt-Check):**
  - Bekannte Schwänze verdrehen sich durch **Strömung** an einer versetzten Fläche ([US7168203](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/7168203)) oder sind fest verdreht geformt ([US8782945](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/8782945)).
  - Zug am Schwanzöhr **biegt** einen Körper ([US10206381](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/10206381)); ein Ruck **knickt** das Hinterteil an einer Biegezone ([US6546663](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/6546663)).
  - Gelenkköder mit Wirbelgelenk: [US6647660](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/6647660).
  - Ein Gelenk, das **Zug in eine Rolldrehung** des Hinterteils übersetzt, fand ich nicht. Im Katalog arbeiten 016 (auxetisch: Zug → Aufblähen), 021 (Kirigami: Zug → Schuppen) und 035 (Zug → Verriegeln) mit Zug, aber keiner mit Zug → Drehung.
- **Verworfen** (in dieser Runde):
  - Fin-Ray-Schwanz (Festo-Effekt): Mein Rahmenmodell zeigte beim Ködermaßstab und TPU keinen brauchbaren Effekt.
  - Knickender TPU-Rücken mit Geschwindigkeitsschwelle: gibt es ([US5456039](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/5456039)).
  - Wasser-Sirene (Lochscheibe zerhackt den Durchfluss): gibt es ([US6427375](https://patents.google.com/patent/US6427375)).

## Physik in Zahlen
Modell: Die Scheiben sind starr. Jeder Stab ist ein Balken, beidseitig eingespannt, mit axialer Steifigkeit EA/l und Quersteifigkeit 12EI/l³. Die Energie wird über Hub H und Drehwinkel φ minimiert (`drehzug_sim.py`). TPU 95A: E ≈ 26 MPa.

![Kennlinie: Rollwinkel über Zug, Stäbe Ø1,0 und Ø1,2](kennlinie.png)

| Größe | Wert |
|---|---|
| Gelenk | 6 Stäbe Ø1,0, Kreisradius 4,5 mm, freie Höhe 12 mm, Vordrall 60°, Stablänge 12,8 mm |
| Kopplung | ≈ **33° Rollen je mm Hub**. Axial ist der Korb über 100-mal steifer als in der Verdrehung, deshalb dreht er statt sich zu dehnen. |
| Zug → Rollwinkel (Ø1,0) | 0,02 N → 2° · 0,1 N → 9° · 0,2 N → 19° · 0,3 N → 30° · 0,5 N → 51° |
| Variante Ø1,2 (straffer) | 0,3 N → 14° · 0,5 N → 24° · 1 N → 49° |
| Anschlag | 1,6 mm Hub ≈ 53°. Darüber trägt der Draht. |
| Zug beim gleichmäßigen Einholen | Widerstand des Schwanzes ≈0,02–0,05 N bei 0,5–0,8 m/s |
| Zug beim Twitch | Schwanz ≈2,6 g × 30–60 m/s² + Widerstand ≈0,1 N → **≈0,2–0,4 N** |
| Rolldrehung | Zusatzträgheit der Schwanzflanke ≈1·10⁻⁷ kg·m², Antriebsmoment F·dH/dφ ≈0,4 mN·m → **30° in ≈15–20 ms**, schnell genug für einen Twitch |
| Masse / Auftrieb (3 Perimeter + 30–40 % Gyroid ≈75 % Material, mit 2 Drillingen #8) | 10,2 g / 7,7 g → **sinkt, +2,5 g**. Mit 15 % Füllung ≈+1,4 g. |
| Lage | ≈ +3° (fast waagerecht). Kopf und Schwanz sind einzeln rollstabil (Schwerpunkt 1,6 bzw. 0,7 mm unter der Auftriebsmitte). |

## Steckbrief
| | |
|---|---|
| Kategorie | Sinkender Twitchbait / Jerkbait, zweiteilig |
| Zielfisch | Barsch, Forelle, Rapfen, Hecht (klein), Zander |
| Länge / Gewicht | 80 mm (ohne Ösen) / ≈10 g mit Haken |
| Laufverhalten | Beim Kurbeln ein ruhiger, gerader Läufer. Bei jedem Ruck rollt nur das Hinterteil blitzend auf die Seite: stärker rucken heißt weiter rollen. Danach dreht es sich zurück. Beim Absinken mit Zupfern gibt es kurze Flanken-Blitzer. |

## Druckeinstellungen
- **Kopf und Schwanz:** PLA oder PETG, 0,2 mm, 3 Perimeter, 15–40 % Gyroid. Alle vier Hälften flach auf der Teilungsfläche, **ohne Stützen**.
  - `stl/041-drehzug-head_right.stl`, `stl/041-drehzug-head_left.stl`
  - `stl/041-drehzug-tail_right.stl`, `stl/041-drehzug-tail_left.stl`
- **Gelenk:** `stl/041-drehzug-joint.stl` aus TPU 95A, stehend, 0,12–0,16 mm Schichthöhe, langsam (15–20 mm/s), 100 % Füllung, Lüfter voll.
  - Die Stäbe stehen ≈21° schräg und lassen sich gut drucken.
  - Die obere Scheibe wird als **Brücke** über die sechs Stabköpfe gelegt (≈9 mm Spannweite). Die erste Brückenlage darf etwas durchhängen. Ist sie unsauber, die Scheibe von innen mit einem Cutter glätten; Lochbild und Mittelloch nachbohren (Ø2,0 und Ø2,4).

## Teile & Montage
1. **Draht** (Edelstahl Ø1,0, ≈130 mm): Nasenöse biegen. Bei x = 22 die **Bauchöse** als V nach unten mit einer Schlaufe biegen, wie in `wpath_head`. Danach ist der Draht hinten gerade.
2. **Kopf:** Draht, Wolfram Ø5 (Kinn) und Ø4 in eine Kopfhälfte legen, zwei Pins (1,75-mm-Filament) setzen und die Hälften verkleben.
3. **Schwanz:** Stahlkugel Ø4 einlegen und die Hälften mit zwei Pins verkleben. Die Drahtbohrung (Ø2) bleibt frei.
4. **Gelenk:**
   - Die vordere Scheibe mit drei Filament-Stiften (je 5 mm) in die Lochbilder der Kopf-Rückfläche stecken und mit Sekundenkleber (mit Primer für TPU) sichern.
   - Den Draht durch das Gelenk und den Schwanz fädeln.
   - Die hintere Scheibe genauso mit dem Schwanz verbinden. Die Lochbilder sind um den Vordrall verdreht und passen nur in einer Stellung.
5. **Schwanzöse:** Eine 1,6-mm-Distanzlehre (z. B. Plättchen) zwischen Schwanzende und Biegestelle legen. Den Draht zur Öse biegen und das Ende 2–3 Windungen um sich selbst wickeln. Danach die Lehre entfernen. Der Schwanz muss leicht rollen und lässt sich nur bis zur Öse nach hinten ziehen.
6. **Test:** Den Schwanz am Haken mit ≈30 g (0,3 N) belasten. Er muss sich ≈30° verdrehen und beim Loslassen zurückdrehen.
7. **Haken:** Drillinge #8 über Sprengringe an Bauch- und Schwanzöse. Ein **Einzelhaken** am Schwanz rollt mit und blitzt zusätzlich.

## Parameter
| Parameter | Bedeutung |
|---|---|
| `rod_d` | Stabdicke: 1,0 weich (Barsch-Twitch), 1,2 straff (harte Jerks, Hecht) |
| `twist0` | Vordrall. Mehr Drall gibt mehr Rollwinkel je mm Hub, aber eine geringere Endstellung. |
| `hand` | Rollrichtung ±1. Zwei Köder mit gegenläufigem `hand` bilden ein Paar. |
| `n_rod`, `rod_R`, `rod_H` | Korbgeometrie und Steifigkeit |
| `stroke_max` | Hub bis zum Anschlag an der Schwanzöse (über die Biegelehre) |
| `ball_head`, `ball_tail` | Trimm und Rollstabilität |

**Geprüft:**
- Alle fünf STLs sind wasserdicht (watertight), gültige Volumenkörper und jeweils ein Körper.
- Wandstärke ≥1,2 mm überall, außer an beabsichtigten Öffnungen (Lochbilder an den Stirnflächen, Drahtaustritte, Pins). Gemessen mit 16 000 Stichproben je Teil.
- Gelenk: Die Lochbilder von Kopf und Schwanz sind aus derselben Gelenkgeometrie abgeleitet und passen deckungsgleich.
- Trimm und Kennlinie berechnet (siehe Tabelle, `drehzug_sim.py`).

## Offene Punkte
- Das Balkenmodell ist linear-elastisch. TPU kriecht etwas; nach längerem Lagern unter Zug kann ein kleiner Restdrall bleiben.
- Der tatsächliche Zug beim Twitch hängt von Rute, Schnur und Twitch-Art ab. Den Rollwinkel im Becken mit Ø1,0 und Ø1,2 prüfen.
- Die Reaktion des Kopfes (Gegenrollen) ist durch das tiefe Wolfram klein, aber nicht null.
- Der Hecht-Biss trifft den Draht, nicht das TPU. Ein zerbissenes Gelenk ist schnell ersetzt (fünf Filament-Stifte).
- Die Brücke der oberen Gelenkscheibe in TPU muss je nach Drucker nachbearbeitet werden.

## Ideen für Varianten
- Längere Stäbe, mehr Vordrall: der Schwanz rollt beim Ruck bis 90° und liegt flach (Blitz von oben sichtbar).
- Zwei Gelenke in Reihe mit entgegengesetztem `hand`: Das Mittelstück rollt, Kopf und Schwanz bleiben aufrecht.
- Ein Schwanz mit einer Seite in Chrom und der anderen dunkel: Jeder Ruck wechselt von dunkel auf hell.

*Lizenz: CC BY-SA 4.0*
