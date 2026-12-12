# 050 – Widder

![Vorschau](preview.png)

## Konzept

Ein schwimmender Wakebait (≈ 12 cm, ≈ 19 g) mit eingebautem **hydraulischem Widder** (Stoßheber). Das ist die Pumpe aus dem 18. Jahrhundert, die ohne Motor Wasser aus einem Bach bergauf fördert. Ihre Energie bezieht sie allein aus dem Wasserschlag.

So funktioniert es im Köder:
1. **Treibrohr:** Der Einlass am Kinn liegt ≈ 6 mm unter der Wasserlinie. Der Staudruck des Einholens (q = ½ρU²) beschleunigt die Wassersäule in einem 76 mm langen Rohr (Ø 5).
2. **Stoßventil:**
   - Am Ende des Rohrs liegt eine **Glaskugel Ø 5** durch ihr Gewicht auf einem Zentrierkegel. Das Ventil ist offen, das Wasser strömt um die Kugel durch den Sitz und seitlich wieder hinaus.
   - Ab einer Grenzgeschwindigkeit der Säule (≈ 0,2 m/s) übersteigt der Druckabfall am Spalt das Unterwassergewicht der Kugel. Die Kugel wird gegen den Sitz gerissen, das Ventil **schlägt zu: „tock“**.
3. **Wasserschlag:**
   - Die laufende Säule prallt auf das geschlossene Ventil. Der Druckstoß öffnet ein **Entenschnabelventil** und drückt einen Schluck Wasser (20–50 µl) in den **Windkessel**, ein Luftpolster im Rücken.
4. **Rückprall:**
   - Die Säule federt zurück. Der kurze Unterdruck saugt die Kugel vom Sitz, sie fällt zurück auf den Kegel, und das Spiel beginnt von vorn.
   - **3–15 Schläge pro Sekunde**, je schneller, desto dichter.
5. **Springbrunnen:**
   - Aus dem Windkessel führt eine **Dosiernadel 21G** als Steigrohr durch den Rücken nach oben.
   - Der Luftdruck im Kessel (1–2,5 kPa) treibt einen haarfeinen Strahl **5–20 cm** in die Luft. Er zerfällt in Tropfen und rieselt hinter dem Köder auf die Oberfläche, wie aufgescheuchte Brut oder fallende Insekten.

Der Köder bietet damit drei Reize zugleich:
- das harte Klopfen des Stoßventils im Rohr, ein Druckimpuls für das Seitenlinienorgan,
- die V-Welle des Wakebaits,
- den Tropfenregen.

**Langsam geführt (< 0,5 m/s mit Glaskugel) bleibt das Ventil offen.** Dann ist er ein stiller Wakebait. Das Einsatztempo wählt man über die Kugel:

| Ventilkugel Ø 5 | Unterwassergewicht | Widder läuft ab |
|---|---|---|
| Glas | 98 mg | ≈ 0,5 m/s |
| Siliziumnitrid (Keramik-Lagerkugel) | 144 mg | ≈ 0,6 m/s |
| Stahl | 448 mg | ≈ 1,1 m/s (schnelles Einkurbeln, Rapfen) |

![Mechanik](mechanik.png)

*Längsschnitt (linke Hälfte, Teilungsebene). Vorn der Einlauftrichter am Kinn. Hinten die Ventilkammer mit der Glaskugel im geschlossenen Zustand, darüber Sitz und Abflussschacht. Oben der Windkessel mit der Dosiernadel als Steigrohr und Düse. Das Treibrohr läuft in der Mitte seitlich versetzt (y = 3,6 mm) und ist deshalb nur an Nase und Kammer geschnitten. Dazu 3 Wolfram-Trimmkugeln, Draht mit Schnur-, Bauch- und Heckauge.*

## Was ist neu?

**Kernidee:** Das **Stoßheber-Prinzip** (hydraulischer Widder) als selbsterregter Köder-Antrieb. Ein schwerkraftgeöffnetes Stoßventil schlägt im Takt des Wasserschlags zu und erzeugt so Klopfen und Druckimpulse. Die gewonnene Druckenergie fördert Wasser über die eigene Antriebshöhe hinaus: der Staudruck von ≈ 250 Pa wird zu ≈ 2 kPa im Windkessel und daraus eine Fontäne. Das Einsatztempo legt die Dichte der Ventilkugel fest.

**Abgrenzung (Markt-Check):**
- **Durchströmte Köder:**
  - Durchströmte Köder für Geräusch gibt es ([US4098017](https://patents.google.com/patent/US4098017), „Water flow through fishing lure“).
  - Ebenso Köder mit einer Kugel, die in einer durchströmten Bohrung schwingt ([US4453335](https://patents.google.com/patent/US4453335), „Audible fish lure“, Bernoulli-Schwingung an einem Stift).
  - Ein weiterer Hohlköder hat Ventile, die auf Zug Wasser einlassen und halten ([US5265368](https://patents.justia.com/patent/5265368)).
  - Keiner nutzt Wasserschlag, Druckventil und Windkessel. Keiner fördert Wasser auf höheren Druck.
- **Spritzende Oberflächenköder:**
  - Sie schaufeln Wasser mit einem Becher oder Kegel beim Ruck ([US8020338](https://patents.google.com/patent/US8020338), [US7716871](https://patents.google.com/patent/US7716871)).
  - Hier dagegen pumpt der Köder bei gleichmäßigem Einholen kontinuierlich über eine Düse.
- **Ventiltechnik außerhalb der Angelei:** Die Grundlage sind Widder-Pumpen ([US4537563](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/4537563), „Ram pumps“), als Köder habe ich sie nirgends gefunden.
- **Im Katalog:**
  - 027 Heberpopper leert einen Kopftank periodisch über einen Glockenheber, also Schwerkraft und Heber statt Wasserschlag.
  - 038 Wirbelringkanone stößt per Trägheitskolben beim Ruck aus.
  - 033 Stimmzunge erzeugt einen Ton über eine Durchschlagzunge.

## Physik in Zahlen

Modell in `widder_sim.py` (starre Säule, konzentrierte Parameter), Diagramm `widder-sim.png`:
- Beschleunigung der Säule mit Einlauf-, Rohr- und Ventilspaltverlusten.
- Abheben der Kugel bei Δp·A_Sitz = Unterwassergewicht, danach Schlag gegen den Windkessel (Fördervolumen ΔV = A·v_c²·ρL / 2(p_K − q)).
- Rückprall-Anteil e = 0,3, dann Kugelfall über den Hub.
- Der Windkesseldruck stellt sich so ein, dass Förderung und Düsenabfluss gleich sind.

| Größe | Wert |
|---|---|
| Treibrohr | Ø 5 mm, 76 mm, Einlauftrichter Ø 7,6 |
| Ventil | Sitz Ø 3,6 (A = 10,2 mm²), Kugelhub 1,2 mm, Kammer Ø 8 |
| Kugel hebt ab bei | Glas: 95 Pa am Spalt, Säule 0,20 m/s |
| Takt (Glas) | 0,5 m/s → 3 /s · 0,8 m/s → 8 /s · 1,0 m/s → 11 /s · 1,5 m/s → 15 /s |
| Windkessel | ≈ 0,8 ml Luft, 0,7–2,4 kPa |
| Förderung | 150–330 µl/s, 20–50 µl je Schlag |
| Fontäne (Glas, Düse 21G) | 4 cm bei 0,5 m/s, 13 cm bei 1,0 m/s, 19 cm bei 1,5 m/s |
| Wirkungsgrad | Förderleistung / Staudruckleistung ≈ 40–50 % (übliche Widder: 50–70 %) |

| Allgemein | Wert |
|---|---|
| Masse | Körper PLA 15 % Infill ≈ 10,6 g + 3 × Wolfram Ø 6 (6,5 g) + Kugel, Ventil, Nadel, Draht, Haken ≈ 2 g → **≈ 19 g** |
| Schwimmlage | **schwimmt**, Nase ≈ 4,5° hoch. Einlass 6 mm und Abfluss 7 mm unter, Rücken 6 mm und Düse 8 mm über der Wasserlinie (berechnet mit 0,45 g/cm³ für die gedruckte Hülle) |
| Maße | 118 × 20 × 23 mm (mit Schwanz) |

![Simulation](widder-sim.png)

## Steckbrief

- **Kategorie:** Wakebait / Oberflächenköder mit Klopfgeräusch und Fontäne
- **Zielfisch:** Rapfen (mit Stahlkugel, schnell), Barsch und Schwarzbarsch, Hecht in Flachwasser, Döbel unter überhängenden Bäumen
- **Führung:** Gleichmäßig einkurbeln, sodass er eine V-Welle zieht und klopft. Tempowechsel verändern Takt und Fontäne. Stopps lassen ihn als stillen Wakebait treiben.
- **Gewicht:** ≈ 19 g

## Druckeinstellungen

| Teil | Lage | Schicht | Infill | Hinweis |
|---|---|---|---|---|
| `050-widder-body_right.stl` / `-body_left.stl` | Schnittfläche unten | 0,16 mm | **15 %**, 3 Perimeter | ohne Stützen. Die Kanäle sind tropfenförmig oder ≤ 8 mm breit. Auftrieb hängt am Infill: dicht verkleben. |

PLA oder PETG. Die Wände um Rohr, Kammer und Windkessel bleiben geschlossen; nur die Kanäle sind geflutet.

## Teile & Montage

| Teil | Material |
|---|---|
| Ventilkugel | Glaskugel Ø 5 (Standard), alternativ Si3N4- oder Stahlkugel Ø 5 |
| Druckventil | Mini-Entenschnabelventil Ø ≤ 4,5 × ≤ 4 mm (wie bei 049) |
| Düse | stumpfe Dosiernadel 21G (Innen-Ø 0,51), Röhrchen ≈ 14 mm |
| Ballast | 3× Wolframkugel Ø 6 |
| Draht | Edelstahl 0,8 mm: Schnuröse + Bauchöse in einem Stück, Heckauge separat. Ösen innen Ø 1,6 |
| Stifte | 3 Stück Filament 1,75 mm |
| Klebstoff | 2K-Epoxid (wasserfest) |

1. Kanäle beider Hälften entgraten. Das Treibrohr und den Ventilsitz mit einem Ø-5-Bohrer bzw. einer Ø-3,6-Reibahle durchziehen. Ein glatter Sitz ist wichtig.
2. **Einlegen:**
   - Wolfram in die Taschen kleben, Draht einlegen.
   - Entenschnabel mit der Spitze nach oben (Richtung Windkessel) in den Schacht setzen.
   - Dosiernadel so einkleben, dass ihr unteres Ende ≈ 1 mm über dem Windkesselboden steht. Die Nadel hält dann ein Luftpolster.
3. Glaskugel in die Ventilkammer legen und die Hälften mit Stiften und Epoxid dicht verkleben. Die Kanäle bleiben frei: Epoxid nur außerhalb der Rinnen auftragen.
4. **Erstes Wässern:**
   - Den Köder kurz kräftig durchs Wasser ziehen. Der Windkessel füllt sich bis zur Nadelspitze, die restliche Luft bleibt als Polster.
   - Nach längerem Einsatz löst sich die Luft langsam. Den Köder dann kopfüber ausschütteln und trocknen lassen.
5. **Haken:**
   - Drilling am **Sprengring** an der Bauchöse und am Heckauge.
   - Oder ein **Einzelhaken** nur am Heck, weniger Hänger im Kraut.
6. **Test:** Im Waschbecken unter den laufenden Hahn halten, Kinn gegen den Strahl. Ab ≈ 0,5 m/s tickt es, und aus der Nadel steigt ein dünner Strahl.

## Parameter

| Parameter | Bedeutung |
|---|---|
| `D`, `tube` | Treibrohr: Durchmesser und Verlauf (Länge L bestimmt die Wucht pro Schlag) |
| `ball_d`, `lift`, `seat_d`, `ch_d` | Stoßventil: Kugel, Hub, Sitz, Kammer |
| `z_port` | Höhe der seitlichen Abflüsse (unter der Wasserlinie halten) |
| `xd`, `yd` | Lage des Druckventils |
| `wk`, `needle` | Windkessel und Düsennadel |
| `balls` | Wolfram-Trimm (bestimmt die Schwimmlage) |
| `prof` | Körperquerschnitte |

`part` = `body_right` | `body_left` | `all` | `cut`

Das Einsatztempo stellt man **über die Kugel** ein, nicht im CAD (Tabelle oben, `widder_sim.py`).

**Geprüft:**
- Beide STLs wasserdicht, je 1 Körper.
- Wände um Treibrohr, Ventilkammer, Druckventil, Windkessel, Wolfram, Draht und Stifte ≥ 1,2 mm. Ausnahmen sind nur die beabsichtigten Öffnungen: Einlauf, Abflüsse, Düse, Draht- und Stiftaustritte.
- Schwimmlage berechnet: Einlass und Abfluss unter, Düse über Wasser.
- Ösen innen Ø 1,6.

## Offene Punkte

- **Rückprall:** Im Modell ist der Rückprall pauschal mit e = 0,3 angesetzt. Ob der Unterdruck die Kugel in einem gedruckten (nachgiebigen) Rohr zuverlässig vom Sitz holt, muss der Versuch zeigen. Falls das Ventil „hängt“ (dauerhaft zu), hilft eine schwerere Kugel oder ein kürzerer Hub.
- Die Schwimmlage hängt stark vom Infill ab; 0,45 g/cm³ für die Hülle ist geschätzt. Mit den Wolframkugeln nachtrimmen.
- Luftverlust im Windkessel über lange Einsätze.
- Lautstärke und Frequenzinhalt des Klopfens sind nicht gemessen.
- Die feine Düse kann verstopfen: Nadel mit einem Draht freihalten.
- Sand oder Algen im Treibrohr.

## Ideen für Varianten

- **Tiefläufer-Version:** Ohne Fontäne, die Düse zeigt nach hinten unter Wasser. Dann wirkt der Druckstoß als pulsierender Rückstoßstrahl mit Blasen, falls etwas Luft eingesaugt wird.
- **Lockstoff-Widder:** Der Windkessel ist eine Lockstoff-Kartusche, jeder Schlag drückt einen Schluck Aroma hinaus.
- **Zwei Rohre unterschiedlicher Länge:** zwei Takte, die gegeneinander schweben.
- **Schnüffelventil (Snifter):** Ein Mini-Loch, wie bei echten Widdern, saugt beim Rückprall etwas Luft nach und hält den Windkessel dauerhaft gefüllt.

*Lizenz: CC BY-SA 4.0*
