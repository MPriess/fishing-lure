# 057 – Zwitscherpopper

![Zwitscherpopper – Eisvogel](preview.png)

> **„Er ploppt – und er zwitschert.“**

## Konzept
Ein Popper mit einer **eingebauten, komplett gedruckten Vogelpfeife**. Beim Rutenruck staut der Becher Wasser.
Dieses Wasser strömt durch einen Ø4-Maulkanal in eine Pumpkammer und drückt die Luft darin durch einen
0,5 × 1,6 mm feinen Windkanal über eine Schneide im Rücken. Ein kleiner Helmholtz-Resonator stimmt den Ton auf
≈ 2,2 kHz. So „zwitschert“ jeder Plopp etwa 0,1 s lang, ähnlich wie ein ins Wasser gefallener Jungvogel oder ein
großes, zappelndes Insekt. In der Pause läuft das Wasser durch den Maulkanal ab und die Pfeife saugt über das
Fenster neue Luft an. Ohne Batterie, Rassel oder Fremdteile: Bis auf Haken und Sprengringe ist alles gedruckt.

![Mechanik](mechanik.png)

## Was ist neu?
- **Kernidee:** Der Popper-Becher dient als **Wasserpumpe für eine Luftpfeife**. Der Ton entsteht also nicht
  durch Klappern oder Rasseln, sondern als echter Schneidenton mit fester Tonhöhe, und er ertönt nur beim Ruck,
  synchron zum Plopp. Kraft des Rucks und Tonlänge hängen zusammen: Ein sanfter Ruck klingt kurz und leise,
  ein harter Ruck länger und lauter.
- **Abgrenzung (Markt-Check):** Popper mit hohlen Rasselkammern und einen „sound resonance chamber“ für
  Quietsch-/Klickgeräusche gibt es ([Dick's – Topwater Poppers](https://www.dickssportinggoods.com/a/topwater-popper-0rtz02b.html),
  [Wikipedia – Fishing popper](https://en.wikipedia.org/wiki/Fishing_popper)). Eine durch den Becher angeblasene
  Pfeife mit Schneide und Resonator fand die Suche nicht. Das beruht auf einer einzelnen Websuche und ist
  deshalb **kein** Patent-Freedom-to-Operate.
- **Verworfen in dieser Runde (Stand der Technik gefunden):**
  - Aufstellende Fächer-Rückenflosse: [US5661921](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/5661921), [US6061949](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/6061949), [US5003723](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/5003723)
  - Photochromer Farbwechsel: [US5465524](https://patents.google.com/patent/US5465524), [US 2005/0274055](https://patents.justia.com/patent/20050274055)
  - Glitzer-Flüssigkeitskammer (US5044110, US11930796), Brausetablette (US2910800, US4044490), Aufzieh-Insekt (US6050022, US2468877)

## Physik in Zahlen
Rechnung: [`zwitschern.py`](zwitschern.py) (Bernoulli-Ausfluss mit Cd-Werten, Luft adiabat), Plot: `zwitschern.png`.

| Ruck | Kammerdruck | Luftstrahl an der Schneide | Ton (Strahl > 8 m/s) | Wasser in der Kammer |
|---|---|---|---|---|
| 0,8 m/s | 46 Pa | 8,7 m/s | ≈ 40 ms | 0,50 ml |
| 1,1 m/s | 87 Pa | 12,0 m/s | ≈ 80 ms | 0,69 ml |
| 1,4 m/s | 141 Pa | 15,3 m/s | ≈ 97 ms | 0,88 ml |
| 1,8 m/s | 232 Pa | 19,7 m/s | ≈ 110 ms | 1,13 ml |

- **Tonhöhe:** Fenster 2,1 × 1,6 mm, Resonator 0,55 ml ergibt f ≈ 2,2 kHz. Das liegt im Bereich, den Barsche
  und Hechte über das Seitenlinien-/Hörsystem kaum noch hören; entscheidend ist der Druckimpuls an der
  Oberfläche, und für Angler ist der Ton deutlich hörbar.
- **Flutschutz:** Über der Wasserlinie liegen ≈ 1,45 ml Luft in der Pumpkammer, beim härtesten Ruck strömen
  aber höchstens 1,13 ml Wasser ein. Damit bleiben 22 % Reserve, und das Wasser erreicht den Windkanal nicht.
  Der Maulkanal ist bewusst auf Ø4 gedrosselt: Mit Ø6 würde die Kammer bei 1,1 m/s geflutet.
- **Schwimmlage** (Infill-Dichte 0,55 g/cm³, 2 Drillinge #6 mit Sprengringen): 10,9 g, Nase 3° tief.
  Der Maulkanal liegt 3,6 mm unter Wasser, das Pfeifenfenster 10,6 mm darüber, das Heck 1,9 mm unter
  Wasser. Ein klassischer, fast waagrechter Popper.
- **Festigkeit der gedruckten Ösen:** Der Ösenring liegt in der Schichtebene, jede Hälfte trägt 2 Stege à
  2 × 1,6 mm, zusammen 12,8 mm². Bei PETG mit ≈ 45 MPa in Schichtrichtung und einem Biegeabschlag Faktor 3
  im Ring ergibt das **≈ 190 N** (Ziel ≥ 100 N). Das Rückgrat bildet die Außenhaut mit 3 Perimetern,
  ≈ 80 mm² Querschnitt an der dünnsten Stelle bei der Pumpkammer.

## Steckbrief
| | |
|---|---|
| Kategorie | Popper / Topwater mit Pfeife |
| Zielfisch | Barsch, Rapfen, Hecht, Schwarzbarsch, Döbel |
| Länge / Gewicht | 91 mm (inkl. Schwanzflosse) / ≈ 11 g mit Haken |
| Teile | 2 Körperhälften, 2 Augen (gedruckt) + 2 Sprengringe, 2 Drillinge #6 |
| Aktion | Plopp + ≈ 2,2-kHz-Zwitschern pro Ruck, Walk-the-dog möglich |

## Druckeinstellungen
- PETG, 0,4-mm-Düse, 0,12 mm Schichthöhe (der Windkanal ist nur 0,5 mm hoch).
- **3 Perimeter, 20 % Gyroid** (ergibt ≈ 0,55 g/cm³). Die Ösen bestehen durch die Perimeter automatisch aus vollem Material.
- Hälften liegen auf der Teilungsfläche (`body_right` mit `rotate([-90,0,0])`, `body_left` mit `rotate([90,0,0])`,
  in der STL bereits gedreht). So liegen Ösen und Rückgrat in der Schichtebene, und es sind **keine Stützen** nötig.
- Mehrfarbig: Rücken- und Bauchfarbe per Farbwechsel/AMS. Die Trennung liegt bei z = 2 mm am Körper,
  bezogen auf die liegende Hälfte ist das ein Schnitt quer zur Schicht; beim Einfarbdruck die Farbe danach
  per Airbrush. Augen separat in Kontrastfarbe.

## Teile & Montage
1. `body_right`, `body_left`, 2 × `eye` drucken.
2. Windkanal und Fenster mit einem 0,4-mm-Draht oder einer Nadel von Fäden befreien (nur zum Reinigen, der Draht bleibt nicht im Köder).
3. Hälften mit wasserfestem 2K-Epoxid verkleben, die gedruckten Passnoppen zentrieren. **Kein Kleber in den
   Windkanal:** nur einen dünnen Rand außerhalb der Kammern auftragen.
4. Dichtprobe: In den Maulkanal blasen, die Pfeife muss pfeifen. Danach den Köder unter Wasser drücken; aus
   der Auftriebskammer dürfen keine Blasen steigen.
5. Augen in die Fassungen kleben, Sprengringe und Drillinge an Bauch- und Heckhakenöse, Schnur oder Snap an die Becheröse.

## Parameter
`port_d` (Maulkanal), `duct_h`/`duct_w` (Windkanal), `win`/`labium_x` (Fenster & Schneide), Resonator in `whistle()`,
`col_back`/`col_belly`/`col_eye` (Renderfarben).

**Geprüft:** Alle STLs sind dicht und bestehen aus je einem Körper. Mindestwand 1,2 mm an allen Hohlräumen
außer an den gewollten Öffnungen (Maulkanal, Fenster, Augenfassungen, Kiemenrille), dichte Auftriebskammer.
Schwimmlage und Pumpe sind gerechnet (siehe oben).

## Design & Vermarktung
![Farbvarianten](farben.png)
- **Claim:** „Er ploppt – und er zwitschert.“
- **USPs:**
  1. Hörbares Zwitschern bei jedem Plopp, rein hydraulisch: keine Batterie, keine Rassel.
  2. 100 % gedruckt (nur Haken/Ringe zugekauft), ohne Blei und ohne Draht.
  3. Der Ton folgt dem Ruck: Sanft gezupft zirpt er kurz, hart geschlagen pfeift er lang.
- **Farbvarianten:** *Eisvogel* (Blau/Orange, Auge Gelb), *Zaunkönig* (Braun/Creme, Auge Orange), *Grünfink*
  (Grün/Hellgelb, Auge Rot). Die Vogelnamen erzählen die Geschichte „Vogel fällt ins Wasser“.
- **Zielgruppe:** Topwater-Fans und Barsch-/Rapfenangler, außerdem Sammler von Ködern mit „Gimmick“, die
  das Zwitschern im Social-Media-Clip vorführen.

## Offene Punkte
- **Hörbarkeit unter Wasser:** Der Ton entsteht in der Luft über der Oberfläche. Luftschall dringt wegen des
  Impedanzsprungs nur zu ≈ 0,1 % ins Wasser. Ob Fische das Zwitschern selbst wahrnehmen oder nur Plopp und
  Spritzer, muss ein Praxistest mit Hydrofon klären. Für Angler ist der Ton aber gut hörbar, das ist das
  Verkaufsargument.
- Die Tonschwelle v_min ≈ 8 m/s ist ein Richtwert für kleine Schneidenpfeifen; die gedruckte Schneide (0,5 mm)
  kann je nach Drucker etwas mehr Anblasgeschwindigkeit brauchen. Gegebenenfalls `labium_x` um ±0,3 mm verschieben.
- Spritzwasser im Fenster: Ein Tropfen im Windkanal verstimmt den Ton, bis er ausgeblasen ist (das dauert meist einen Ruck).
- Mehrfarbige Trennlinie im liegenden Druck: Sie verläuft quer zu den Schichten und braucht deshalb ein
  Farbwechsel-System mit Bemalen per Slicer, sonst muss lackiert werden.

## Ideen für Varianten
- Zwei Resonatoren (2,2 + 3,1 kHz) für einen Zweiklang „zi-züü“.
- Längerer Windkanal mit Labyrinth für einen Triller.
- Größerer Swimbait-Popper (12 cm) mit 4 ml Pumpkammer für lange Pfiffe.

*Lizenz: CC BY-SA 4.0*
