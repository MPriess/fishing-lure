# 051 – Leierkasten

![Vorschau](preview.png)

## Konzept

Ein langsam sinkender Propellerköder (≈ 11 cm, ≈ 32 g), der beim Einholen ein **selbst programmiertes Flossenmuster** spielt – mechanisch wie eine Drehorgel, ohne Batterie und ohne Elektronik.

1. **Antrieb:** Ein Heckpropeller (Ø 24, Steigung 60 mm) dreht eine Edelstahlwelle Ø 1,5 durch den Körper.
2. **Zählwerk:** Vorn auf der Welle sitzt ein **Daumen**. Er greift bei jeder Wellenumdrehung einmal in das **Zählrad** (12 Zähne) und rückt es um genau einen Zahn (30°) weiter – ein Schritt pro Umdrehung, das Rad steht dazwischen still.
3. **Stiftwalze:** Unter dem Zählrad sitzt eine Walze mit **zwei Spuren zu je 12 Stiftplätzen**. Der Angler steckt kurze **Filamentstücke (1,75 mm)** in die Löcher. Jeder Stift ist eine „Note“.
4. **Flossen:** Je eine Brustflosse aus **TPU** mit Festkörpergelenk greift mit einem Finger in eine Spur: Spur A (unten) zupft die **linke**, Spur B (oben) die **rechte** Flosse. Ein Stift lenkt den Finger 1 mm aus (Flosse ≈ 14°), dann schnappt die Flosse zurück.
5. Das Muster wiederholt sich jede Walzenumdrehung: **1,1–2,2 s** je nach Tempo.
6. **Umprogrammieren am Wasser:** Querstift ziehen, Bodenklappe mit der Walze nach unten herausnehmen, Stifte umstecken, wieder einsetzen. Dauert eine Minute.

Beispiele (x = Stift, . = leer, je 12 Plätze):

| Programm | links (A) | rechts (B) | Wirkung |
|---|---|---|---|
| Standard | `x.x...x.x...` | `..x.x.x.....` | unregelmäßiges Flossenspiel mit Lücken, wie ein suchender Fisch |
| Flucht | `xxxxxx......` | `......xxxxxx` | erst links ein Schwall, dann rechts – Zickzack-Impuls, dann Ruhe |
| Wechsel | `x.x.x.x.x.x.` | `.x.x.x.x.x.x` | gleichmäßiges Paddeln links-rechts |
| Lahm | `x..x..x..x..` | `............` | nur eine Flosse arbeitet – verletzter Fisch |

Unter ≈ 0,45 m/s reicht das Propellermoment nicht für die Flossen: Dann dreht der Propeller nur, die Walze bleibt stehen. Das ist ein natürlicher „Ruhegang“ für ganz langsames Führen.

![Mechanik](mechanik.png)

*Mechanik (Körper halbtransparent, rechte Seite): Welle mit Daumen (orange), Zählrad mit 12 Zähnen und Stiftwalze (gelb) auf der senkrechten Achse, rechte Brustflosse (grün) mit Finger in Spur B, darunter die Bodenklappe. Rechts das Wolfram in der Nase, unten die Drahtösen.*

## Was ist neu?

**Kernidee:** Ein **vom Angler programmierbarer mechanischer Ablauf** im Köder: Strömungsantrieb → Schrittschaltwerk (Daumen/Zählrad) → Stiftwalze mit steckbaren Noten → zwei unabhängig angesteuerte Flossen. Das Bewegungsmuster ist nicht durch die Bauform festgelegt, sondern wird am Wasser umgesteckt.

**Abgrenzung (Markt-Check):**
- Propellergetriebene Kurbelwellen und Nocken für Beine, Kiefer oder Gliedmaßen gibt es ([US3791064](https://patents.google.com/patent/US3791064A/forum.php), [US2737748](https://patents.google.com/patent/US2737748), [US2444707](https://patents.google.com/patent/US2444707)); ebenso Getriebe mit einem Nockenstift auf einem Zahnrad ([US6622419](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/6622419)) und federgetriebene Uhrwerke ([US5035075](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/5035075), [US4674223](https://patentimages.storage.googleapis.com/5d/db/e5/8a5df93e7f7a56/US4674223.pdf)). Alle spielen eine **feste, periodische** Bewegung.
- Programmierbare Bewegungsfolgen gibt es nur **elektronisch** mit Mikrocontroller ([US6807766](https://patents.google.com/patent/US6807766), „Electronic programmable fishing lure“).
- Im Katalog: 037 Schrittmacher (Malteserkreuz, feste 90°-Schritte der Schwanzflosse), 049 Spieluhr (wurfgespannt, Flossen über einen festen Kamm). Neu ist hier die **frei steckbare Programmierung zweier Spuren**.

**Verworfen in dieser Runde:**
- Propeller-Kurbelwelle mit Laufbeinen (Krebs): [US3791064](https://patents.google.com/patent/US3791064A/forum.php), [US6000165](https://patents.google.com/patent/US6000165).
- Schwungrad, das nach dem Stopp weiterläuft: Energiespeicher am Propeller sind beansprucht ([US6631581](https://patents.google.com/patent/US6631581)), Trägheits-Nachlauf schon 1956 ([US3035367](https://patents.google.com/patent/US3035367A/en)).
- Kreisel-Köder (Präzession beim Twitch → Seitensprung): eigene Abschätzung zeigt, dass das Kreiselmoment (≈ 0,3 mNm) gegen die Strömungsmomente (≈ 100 mNm/rad) bedeutungslos ist.

## Physik in Zahlen

Rechnung in `leierkasten_sim.py` (Takt, Kraftbedarf), Taktbilder in `leierkasten-takt.png`.

| Größe | Wert |
|---|---|
| Propeller | Ø 24, Steigung 60 mm, Schlupf ≈ 35 % → 5,4 U/s bei 0,5 m/s, 10,8 U/s bei 1,0 m/s |
| Schritte | 1 je Wellenumdrehung → 5–11 Noten/s; Programm 2,2 s (0,5 m/s) … 1,1 s (1,0 m/s) |
| Flossengelenk | TPU 95A, 0,8 × 2,5 × 6 mm → 0,46 mNm/rad |
| Fingerhebel / Überdeckung | 3,2–4 mm / 1,0 mm → Flossenwinkel ≈ 14°, Blattspitze ≈ 3,5 mm |
| Stiftkraft | ≈ 29 mN → Wellenmoment nötig ≈ 0,13 mNm (mit Reibung ×2) |
| Verfügbares Moment | Turbine mit Cp ≈ 0,15: 0,13 mNm bei 0,5 m/s, 0,32 mNm bei 0,8 m/s, 0,5 mNm bei 1,0 m/s |
| Masse | Körper PLA 50 % ≈ 21 g + Walze, Klappe, Propeller ≈ 3 g + Welle 0,9 g + 2 × Wolfram Ø 6 (4,4 g) + Draht, Haken ≈ 1,6 g → **≈ 32 g** |
| Verdrängung | ≈ 31 ml (Walzenkammer geflutet) → **sinkt langsam (≈ +0,7 g)** |
| Maße | 108 × 25 × 24 mm Körper, mit Propeller ≈ 120 mm |

![Takt](leierkasten-takt.png)

## Steckbrief

- **Kategorie:** Slow-Sinking-Propbait / Swimbait mit Flossenprogramm
- **Zielfisch:** Barsch, Schwarzbarsch, Zander, Forelle – überall, wo Fische einem Köder lange folgen und ein gleichförmiges Muster durchschauen
- **Führung:** gleichmäßig mit 0,5–1 m/s einkurbeln; ganz langsam läuft er ruhig (Walze steht). Programm je nach Tag umstecken.
- **Gewicht:** ≈ 32 g

## Druckeinstellungen

| Teil | Lage | Schicht | Infill | Material | Hinweis |
|---|---|---|---|---|---|
| `051-leierkasten-body_right.stl` / `-body_left.stl` | Schnittfläche unten | 0,16 mm | 50 % | PLA | ohne Stützen |
| `051-leierkasten-drum.stl` | Zählrad unten | 0,12 mm | 100 % | PLA/PETG | Stiftlöcher waagrecht (überbrückt) |
| `051-leierkasten-cap.stl` | Kragen unten | 0,16 mm | 100 % | PLA | |
| `051-leierkasten-thumb.stl` | Nabe stehend | 0,12 mm | 100 % | PETG | kleiner Überhang am Finger |
| `051-leierkasten-prop.stl` | Nabe stehend | 0,12 mm | 100 % | PETG | Blätter mit Baumstützen oder Harzdruck |
| `051-leierkasten-fin_left.stl` / `-fin_right.stl` | flach | 0,2 mm | 100 % | **TPU 95A** | Gelenk 0,8 mm |

## Teile & Montage

| Teil | Material |
|---|---|
| Welle | Edelstahlstab Ø 1,5 × 63 mm |
| Walzenachse, Querstift, Programmstifte | Filament 1,75 mm (Stifte: 24 × ≈ 5 mm Stücke) |
| Ballast | 2× Wolframkugel Ø 6 (Nase) |
| Draht | Edelstahl 0,8 mm: Schnuröse + vordere Bauchöse, hintere Bauchöse separat; Ösen innen Ø 1,6 |
| Stifte | 4 Stück Filament 1,75 mm |
| Perle | 1 Glas- oder Messingperle Ø 3 als Anlaufscheibe zwischen Heck und Propeller |
| Klebstoff | 2K-Epoxid |

1. Flossen mit dem Anker in die Taschen kleben (links = Spur A unten, rechts = Spur B oben). Der Finger zeigt zur Walzenachse.
2. Daumen auf die Welle kleben (3 mm hinter dem Wellenende). Welle, Wolfram und Draht in eine Hälfte legen, Hälften mit Stiften verkleben. Die Kammer bleibt offen (geflutet).
3. Perle und Propeller von hinten auf die Welle, Propeller verkleben; die Welle muss leicht drehen.
4. **Programm stecken:** Stifte bis zum Anschlag in die Walze drücken (ragen 2 mm vor). Achse (Filament) durch Klappe und Walze stecken.
5. **Einsetzen:** Daumen nach oben drehen, Walze so drehen, dass die Flossenfinger zwischen zwei Stiftplätzen stehen, und mit der Klappe von unten einschieben, bis die Achse oben einrastet. Querstift durch Körper und Klappe stecken.
6. **Haken:** Drilling oder **Einzelhaken** am **Sprengring** an den beiden Bauchösen. Kein Haken am Heck (Propeller).
7. **Test:** Unter dem Wasserhahn oder im Bach: Der Propeller muss frei laufen, die Walze tickt hörbar Schritt für Schritt.

## Parameter

| Parameter | Bedeutung |
|---|---|
| `progA`, `progB` | Programm für die Darstellung (wirkt nur auf das Bild) |
| `Z`, `Rw`, `Rr` | Zähne/Stiftplätze und Zählradmaße |
| `Rd`, `zA`, `zB`, `pin_out` | Walze, Spurhöhen, Stiftüberstand (= Flossenausschlag) |
| `zs`, `rod`, `xr`, `rt` | Welle und Daumen |
| `fin_t`, `yh`, `xa`, `fin2d()` | Flossen, Gelenk, Anker |
| `cap_d`, `cp_z` | Bodenklappe, Querstift |
| `balls`, `prof` | Trimm und Körperquerschnitte |

`part` = `body_right` | `body_left` | `drum` | `cap` | `thumb` | `prop` | `fin_left` | `fin_right` | `all` | `cut` | `mech`

**Geprüft:**
- Alle STLs wasserdicht, je 1 Körper.
- Wände um Walzenkammer, Klappenöffnung, Ankertaschen, Welle, Wolfram, Draht und Stifte ≥ 1,2 mm; Ausnahmen nur beabsichtigte Öffnungen (Flossenschlitze, Klappe, Querstift, Wellen-, Draht- und Stiftaustritte).
- Stiftspuren (z = −4,2 / −1,4) und Flossenbänder (je 2,5 mm) überlappen sich nicht: Jede Flosse sieht nur ihre Spur.
- Ösen innen Ø 1,6.

## Offene Punkte

- **Zählrad ohne Rastfeder:** Ob das Rad zwischen den Schritten sauber stehen bleibt (Achsreibung) oder bei Erschütterung mitdreht, muss der Test zeigen; sonst eine kleine Rastfeder (TPU) vorne am Rad nachrüsten.
- Das verfügbare Propellermoment ist mit Cp ≈ 0,15 geschätzt; die Einsatzschwelle (≈ 0,45 m/s) kann real höher liegen. Abhilfe: weichere Flossen (Gelenk 0,7 mm) oder größerer Propeller.
- Verschleiß von Daumen und Zahnflanken (PETG/PLA) über viele Würfe.
- Sand und Kraut in der gefluteten Kammer.
- Schwimmlage und Laufstabilität mit Heckpropeller ohne Tauchschaufel sind nicht berechnet; ggf. Wolfram umverteilen.

## Ideen für Varianten

- Dritte Spur für eine **Rassel** (Stift schlägt eine Edelstahlzunge an).
- Walze mit 24 Plätzen und Zählrad mit Doppelgang für längere Programme.
- **Programmkarten:** fertige Walzen mit eingedruckten Noten zum Tauschen statt Stiften.
- Spur B steuert statt der rechten Flosse ein Gewicht, das kurz zur Seite kippt – programmierter Seitensprung.

*Lizenz: CC BY-SA 4.0*
