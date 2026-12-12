# 048 – Tiefenknacker

![Vorschau](preview.png)

## Konzept

Ein Vertikaljig (Pilker-Form, ≈ 23 g), der **genau dann klickt, wenn er eine eingestellte Wassertiefe durchquert**.

Im Körper sitzen zwei **hydrostatische Knackkapseln**. Jede besteht aus:
- einer handelsüblichen **Metall-Schnappscheibe** (Tastschalter-Dome Ø 12 mm, wie unter Handy- und Fernbedienungstasten),
- darüber einem gedruckten **Druckteller** mit Zapfen,
- einer **Gummimembran** (z. B. aus einem Nitrilhandschuh), die ein Rahmen festklemmt.

So funktioniert eine Kapsel:
- Unter der Scheibe liegt eine gemeinsame Luftkammer mit 1,7 ml und Oberflächendruck.
- Mit zunehmender Tiefe drückt das Wasser über Membran und Teller immer stärker auf den Scheitel der Scheibe.
- Bei **p = F_Auslöse / A_Teller** schnappt sie hörbar durch, **„Klack“**.
- Beim Aufsteigen springt sie bei etwa der halben Tiefe zurück, zweiter Klack.
- **Die Tellerfläche legt die Knacktiefe fest:** Die große Rückenkapsel knackt flach, die kleine Bauchkapsel tief.

So sieht das im Einsatz aus (Beispiel 250-gf-Scheiben):
- Beim Absinken knackt der Jig bei ≈ 1,9 m und bei ≈ 4,5 m.
- Beim Hochkurbeln knackt er bei ≈ 2,3 m und ≈ 0,9 m.
- Zander, die auf 4–5 m stehen, hören also genau beim Eintreffen des Köders einen harten Klick. Barsche im Freiwasser bekommen beim Durchkurbeln der Sprungschicht ein Signal.
- Die Knacktiefe wählt man über die Scheibenkraft (160–450 gf, Cent-Artikel) oder einen anderen Teller.

![Mechanik](mechanik.png)

*Längsschnitt: oben die Rückenkapsel (Rahmen, Teller, Schnappscheibe über dem Durchschnapp-Freiraum), Mitte die Luftkammer, unten die Bauchkapsel. Dazu Draht und Wolfram vorn und hinten.*

## Was ist neu?

**Kernidee:** Ein **druckgesteuerter Schnappschalter als Schallquelle**. Der Köder gibt ein Signal nur an einer festen Tiefenschwelle, mit Hysterese (ab- und aufwärts verschieden). Die Schwelle wird mechanisch über Tellerfläche und Scheibenkraft eingestellt.

**Abgrenzung (Markt-Check):**
- Ein Schnappscheiben- oder Tiefenschalter-Köder ist mir nicht bekannt. Klangkammern mit rollenden Kugeln gibt es ([US4744169](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/4744169)), ebenso Luftkammern zur Tiefen- oder Auftriebsänderung ([US5355613](https://patents.google.com/patent/US5355613)) und Luftblasen-Kammern ([US2871609](https://patents.google.com/patent/US2871609A/en)). Keiner davon klickt an einer Druckschwelle.
- Der Maximaltiefen-Anzeiger (früher verworfen, [US5191719](https://patents.google.com/patent/US5191719)) zeigt die Tiefe nur an. Er macht kein Geräusch und schaltet nicht hin und zurück.
- Im Katalog verändert die **036 Blasenglocke** ihre Tonhöhe stetig mit der Tiefe. Hier gibt es dagegen ein Schwellen-Ereignis mit Hysterese, nach einem anderen Prinzip.

**Verworfen in dieser Runde:**
- **Doppelpendel-Chaos-Wobbler:** Einzelne Schwinggewichte sind bekannt ([US4287679](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/4287679), [US7712245](https://patents.google.com/patent/US7712245)). Meine eigene Simulation zeigt Chaos nur in einem schmalen Fenster um 4,9 Hz und bei starker Anregung, das ist nicht robust.
- **Selbst leuchtender Dynamo-Köder:** [US4114305](https://patents.google.com/patent/US4114305), [US11266134](https://patents.google.com/patent/US11266134)
- **Schnorchel-Venturi-Blasenspur:** [US5915945](https://patents.google.com/patent/US5915945)

## Physik in Zahlen

Berechnung in `knacktiefe.py`, Ergebnis im Diagramm unten.

| Größe | Rückenkapsel | Bauchkapsel |
|---|---|---|
| Tellerbohrung / Teller | 20 × 8 / 18 × 6 mm | 12 × 6 / 10 × 4 mm |
| wirksame Fläche A ≈ (L−1)(B−1) | 133 mm² | 55 mm² |
| Knacktiefe ab (160 / 250 / 340 / 450 gf) | 1,2 / 1,9 / 2,6 / 3,4 m | 2,9 / 4,5 / 6,2 / 8,2 m |
| Rückknacken auf (≈ 50 % F, + Luftgegendruck) | ≈ 0,6 + 0,6 … 1,7 + 0,6 m | ≈ 1,5 + 0,2 … 4,1 + 0,2 m |
| Luftgegendruck nach dem Schnappen (0,7 mm Hub, 1,7 ml) | 5,5 kPa | 2,3 kPa |

| Allgemein | Wert |
|---|---|
| Masse | PLA 17,3 g (100 % Infill) + Wolfram 2 × Ø 6 (4,4 g) + Kleinteile → **≈ 22,9 g** |
| Verdrängung | 17,1 ml → **sinkt mit +5,7 g** |
| Maße | 65 × 16 × 22 mm |
| Wandbelastung bei 8 m | 80 kPa auf 3,5-mm-PLA-Wände, Spannung ≈ 0,2 MPa (unkritisch) |

Der Luftgegendruck nach dem Schnappen ist kleiner als der Auslösedruck. Der Teller schnappt also ganz durch, und das Rückknacken rückt etwas tiefer, die Hysterese wird schmaler.

![Knacktiefe](knacktiefe.png)

## Steckbrief

- **Kategorie:** Vertikaljig / Pilker / Faulenzer
- **Zielfisch:** Zander, Barsch, Dorsch (mit 340–450-gf-Scheiben für 6–8 m), Forelle an der Sprungschicht
- **Führung:** Absinken lassen und hochkurbeln oder in großen Hüben jiggen, sodass die Schwelle durchquert wird.
- **Gewicht:** ≈ 23 g

## Druckeinstellungen

| Teil | Lage | Schicht | Infill | Hinweis |
|---|---|---|---|---|
| `048-tiefenknacker-body_right.stl` / `-body_left.stl` | Schnittfläche unten | 0,16 mm | **100 %** (luftdicht!) | ohne Stützen |
| `048-tiefenknacker-piston_top.stl` / `-piston_bot.stl` | Teller unten | 0,12 mm | 100 % | |
| `048-tiefenknacker-frame_top.stl` / `-frame_bot.stl` | flach | 0,2 mm | 100 % | |

## Teile & Montage

| Teil | Material |
|---|---|
| Schnappscheiben | 2× Metall-Schnappscheibe rund Ø 12 mm (Tastdome, Edelstahl), Kraft nach Wunschtiefe |
| Membran | Nitril- oder Latexhandschuh, 2 Zuschnitte |
| Ballast | 2× Wolframkugel Ø 6 |
| Draht | Edelstahl 0,8 mm mit Nasen- und Schwanzöse, innen Ø 1,6 |
| Stifte | 4 Stück Filament 1,75 mm |
| Klebstoff | 2K-Epoxid |

1. Draht nach `wpath` biegen. Wolfram, Draht und die beiden Scheiben (gewölbte Seite nach außen) in die Hälften legen.
2. Hälften mit Stiften ausrichten und **rundum mit Epoxid luftdicht verkleben**.
3. **Dichtheitsprobe** (eine von beiden):
   - Unter Wasser drücken und auf Bläschen achten.
   - Den Köder in eine wassergefüllte PET-Flasche legen, verschließen und die Flasche zusammendrücken: Er muss klicken.
4. Teller mit dem Zapfen nach innen einsetzen. Membran auflegen, Rahmen darüber mit Epoxid einkleben. Die Membran soll leicht durchhängen, nicht gespannt sein.
5. Haken: Einzelhaken oder Drilling am **Sprengring** an der Schwanzöse. Optional ein Assist-Einzelhaken an der Nasenöse.
6. **Knacktiefe eichen:** Köder in eine PET-Flasche mit Wasser legen und mit Fahrradpumpe, Ventildeckel und Manometer langsam Druck aufbauen. 0,1 bar entspricht 1 m. Oder einfach am markierten Seil im See ablassen.

## Parameter

| Parameter | Bedeutung |
|---|---|
| `caps` | Lage, Länge und Breite der Tellerbohrung, Seite → bestimmt A und damit die Tiefe |
| `dome_d`, `dome_h` | Schnappscheibe |
| `void` | Luftkammer |
| `balls`, `wpath`, `sec` | Körperquerschnitte |

`part` = `body_right` | `body_left` | `piston_top` | `piston_bot` | `frame_top` | `frame_bot` | `all` | `cut`

**Geprüft:**
- Alle STLs wasserdicht und je 1 Körper.
- Wände um Kapseln, Luftkammer, Wolfram, Draht und Stifte ≥ 1,2 mm. Ausnahmen sind nur die Drahtaustritte und die offenen Rahmentaschen.
- Luftkanäle der Kapseln (y = 2,5) laufen getrennt vom Draht (y = 0).
- Ösen innen Ø 1,6.

## Offene Punkte

- Die reale Auslösekraft unter flächiger Teller-Last ist zu eichen. Die Datenblatt-Kraft gilt für eine Stempelspitze in der Mitte, das passt zum Zapfen, aber Streuung von ±20 % ist normal.
- Die **Dichtheit** von PLA und Klebefuge über viele Tauchgänge ist offen. Bei Undichtigkeit flutet die Luftkammer, und die Kapseln knacken nicht mehr. Der Körper ist darum mit 100 % Infill ausgelegt.
- Der Gummi altert; die Membran sollte jede Saison erneuert werden.
- Wie laut und weit hörbar der Klick unter Wasser ist, muss gemessen werden.

## Ideen für Varianten

- Drei Kapseln für ein „Tiefen-Glockenspiel“ alle 2 m.
- Kapsel als Nachrüst-Clip für jeden Köder, als Ring ums Vorfach.
- Die Schnappscheibe schließt beim Knacken einen Stromkreis und lässt eine LED aufblitzen. Das wäre ein Tiefen-Blitz, der aber eine Batterie braucht.

*Lizenz: CC BY-SA 4.0*
