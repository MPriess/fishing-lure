# 052 – Tiefenchamäleon

![Vorschau](preview.png)

*Links an der Oberfläche (Kiemenfleck rot/orange), rechts in der Tiefe (Kiemenfleck chartreuse).*

## Konzept

Ein schwimmender Tieftauch-Crankbait (≈ 12 cm, ≈ 23 g), dessen **Kiemenfleck mit der Tiefe die Farbe wechselt** – rein mechanisch über den Wasserdruck.

- In der Mitte liegt eine **5-ml-Einwegspritze mit verschlossener Spitze** (Luer-Verschlusskappe) als **Luftfeder**. Das offene Ende zeigt nach vorn in die geflutete Schieberkammer.
- Mit der Tiefe drückt das Wasser den Gummistopfen hinein (Boyle: L = L0 · p0/p). Die gekürzte Kolbenstange schiebt einen **Farbschieber** hinter zwei seitlichen **Kiemenfenstern** nach hinten.
- Der Schieber hat zwei Zonen: hinten **Zone A** (natürlich: Rot/Orange – „Kiemen, Blut“), davor **Zone B** (Signalfarbe: Chartreuse, Weiß, fluoreszierend).
- An der Oberfläche und im Flachen sehen die Fische A. Taucht der Köder tiefer, schiebt sich B in die Fenster; ab der **Umschlagtiefe** (Standard ≈ 2,8 m) ist das Fenster ganz B.
- Beim Aufsteigen (Pause – er schwimmt auf) drückt die Luft den Schieber zurück, das Rot kommt wieder.

**Warum?** Rot wird im Wasser am schnellsten geschluckt: In einem klaren See sind bei 3 m nur noch ≈ 35 %, bei 6 m ≈ 12 % des roten Lichts übrig, in trübem Wasser viel weniger – ein roter Fleck wird grau. Gelbgrün dringt viel tiefer (≈ 65 % bei 6 m). Der Köder wechselt also genau dann auf die Farbe, die in dieser Tiefe noch leuchtet, und behält sie flach, wo Rot natürlich wirkt.

**Einstellbar:** Die Luftsäule L0 beim Zusammenbau legt die Umschlagtiefe fest:

| L0 (Stopfenstellung an der Oberfläche) | voll Zone B ab |
|---|---|
| 32 mm | ≈ 2 m (Flachwasser-Crank) |
| 24 mm (Standard) | ≈ 2,8 m |
| 18 mm | ≈ 4 m (Deep Diver) |

![Mechanik](mechanik.png)

*Längsschnitt in ≈ 2 m Tiefe: hinten die Luer-Kappe und die Spritze (Luftsäule hinten, Stopfen), Kolbenstange zum Farbschieber in der gefluteten Kammer, oben die Entlüftung, vorn die Tauchschaufel. Draht mit Schnuröse, Bauchöse und Heckauge.*

## Was ist neu?

**Kernidee:** Eine **mechanische, druckgesteuerte Farbblende**: Luftfeder-Kolben (Boyle) → Schieber hinter Fenstern. Die Farbe passt sich stetig und reversibel der Tauchtiefe an, mit einstellbarer Umschlagtiefe und ohne Chemie, Batterie oder Temperaturabhängigkeit der Farbe.

**Abgrenzung (Markt-Check):**
- Ein Köder, dessen Innenflüssigkeit mit Druck/Temperatur die Farbe ändert, ist beansprucht ([US4676020](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/4676020)) – das ist ein Farbstoff-Effekt, kein mechanischer Schieber, und nicht einstellbar.
- Temperaturabhängige Farben ([US4835899](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/4835899)) und Flüssigkristall-Köder ([US4787167](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/4787167); dort verstellt ein Schieber die Tauchschaufel, nicht die Farbe) reagieren auf Temperatur, nicht auf Tiefe.
- Kommerziell lösen LED-Köder das Tiefenproblem mit Licht (Actiglo, [Bericht](https://ptonline.com/articles/new-tpe-lures-could-change-fishing-forever)).
- Im Katalog nutzt 048 Tiefenknacker den Wasserdruck für einen Klick an einer Schwelle; 007 Jalousiefisch und 015 Glasbrut verändern das Aussehen über Rollwinkel bzw. Polarisation – nicht über die Tiefe.

**Verworfen in dieser Runde:**
- Sanduhr-Gewichtsverlagerung: bewegliche Gewichte sind breit beansprucht ([US12185703](https://patentsgazette.uspto.gov/week01/OG/html/1530-1/US12185703-20250107.html), [US6609326](https://patents.google.com/patent/US6609326)).
- Kartesischer Taucher/Luftkammer-Tiefe: [US4630389](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/4630389), [US10897883](https://patents.google.com/patent/US10897883), [US5329721](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/5329721).
- Fluoreszenz-Lichtsammler (Kantenleuchten): [US4700504](https://patents.google.com/patent/US4700504), [US6318016](https://patents.google.com/patent/US6318016).
- Klappflügel für Gleitflug beim Absinken: [US2760294](https://patents.google.com/patent/US2760294).
- Pendel mit Magneten (Chaos): [US3196574](https://patents.google.com/patent/US3196574), [US5924236](https://patents.google.com/patent/US5924236).
- Mehrgliedriger Körper mit Kurbelwelle: [US4055018](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/4055018), [US11116194](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/11116194).

## Physik in Zahlen

Rechnung in `farbtiefe.py`, Diagramm `farbtiefe.png`.

| Größe | Wert |
|---|---|
| Spritze | 5 ml, Innen-Ø 12,06 mm, A = 114 mm² |
| Kolbenweg (L0 = 24 mm) | 1 m → 2,1 mm · 2 m → 3,9 mm · 3 m → 5,4 mm · 6 m → 8,8 mm |
| Umschlag | 5 mm Weg (Zone A 5 mm im Fenster → Zone B) |
| Stopfenreibung 0,35 N | Totband ≈ ±0,3 m (Hysterese ab/auf) |
| Staudruck beim Kurbeln (1 m/s) | 0,5 kPa ≈ 5 cm – vernachlässigbar |
| Temperatur | 10 K kälter → Luft −3,4 % → wirkt wie ≈ 0,35 m mehr Tiefe |
| Auftriebsverlust durch Kompression | 2,7 ml → 1,7 ml bei 6 m: ≈ 1 g weniger Auftrieb |
| Masse | Körper PLA 50 % ≈ 16 g + Spritze/Stopfen/Stange ≈ 2,6 g + Schieber 1,1 g + Draht, Haken ≈ 2,5 g → **≈ 23 g** |
| Verdrängung | ≈ 28 ml → **schwimmt, ≈ +5 g** an der Oberfläche, ≈ +4 g in 6 m (Schätzung) |
| Maße | 106 × 24 × 23 mm Körper, mit Tauchschaufel und Schwanz ≈ 118 mm |

![Farbtiefe](farbtiefe.png)

## Steckbrief

- **Kategorie:** Tieftauchender Crankbait (Floating Diver)
- **Zielfisch:** Zander, Barsch, Schwarzbarsch, Hecht an Kanten und Plateaus (2–5 m)
- **Führung:** Einkurbeln bis zur Lauftiefe (Rot weicht Chartreuse), Pause → Köder steigt, Rot kehrt zurück; über Kanten kurbeln, wo sich die Tiefe ändert.
- **Gewicht:** ≈ 23 g

## Druckeinstellungen

| Teil | Lage | Schicht | Infill | Hinweis |
|---|---|---|---|---|
| `052-tiefenchamaeleon-body_right.stl` / `-body_left.stl` | Schnittfläche unten | 0,16 mm | 50 % | ohne Stützen; die Tauchschaufel steht als 2,2-mm-Wand |
| `052-tiefenchamaeleon-slider.stl` | stehend | 0,16 mm | 100 % | in Chartreuse/Weiß drucken, Zone A (bis zur Kerbe) rot bemalen – oder Zweifarbdruck |

## Teile & Montage

| Teil | Material |
|---|---|
| Spritze | 5-ml-Luer-Einwegspritze: Zylinder auf 40 mm kürzen (offenes Ende), Kolbenstange auf ≈ 22 mm |
| Verschluss | Luer-Verschlusskappe (Combi-Stopper), mit Epoxid gesichert |
| Draht | Edelstahl 0,8 mm: Schnuröse + Bauchöse in einem Stück, Heckauge separat; Ösen innen Ø 1,6 |
| Stifte | 2 Stück Filament 1,75 mm |
| Farbe | wasserfester Lack: Zone A rot/orange; Zone B fluoreszierend (Chartreuse) |
| Klebstoff | 2K-Epoxid |

1. **Luftsäule einstellen:** Stopfen mit der Kolbenstange so weit einschieben, dass zwischen Zylinderboden und Stopfen **L0** Luft bleibt (Standard 24 mm, siehe Tabelle). Kappe aufsetzen und mit Epoxid abdichten. Stopfen leicht mit Silikonfett gängig machen.
2. Kolbenstange so kürzen, dass der Schieber in Ruhe vorn an der Kammer anliegt (Zone A im Fenster), und den Schieber auf die Stange kleben.
3. Spritze, Schieber und Draht in eine Hälfte legen; Hälften mit Stiften verkleben. Schieberkammer, Fenster und Entlüftung bleiben offen (geflutet).
4. **Test:** Köder in eine wassergefüllte PET-Flasche, zudrehen und die Flasche kräftig drücken – der Kiemenfleck muss von Rot nach Grün wandern. Oder mit Fahrradpumpe und Ventil-Deckel: 0,3 bar ≈ 3 m.
5. **Haken:** Drilling am **Sprengring** an Bauchöse und Heckauge, oder ein **Einzelhaken** am Heck.

## Parameter

| Parameter | Bedeutung |
|---|---|
| `L0` | Luftsäule → Umschlagtiefe (nur Darstellung; eingestellt wird beim Zusammenbau) |
| `xb`, `bar_od`, `bar_id`, `luer` | Spritze und Kappe |
| `ch`, `sl_l`, `zoneA`, `win`, `win_z` | Schieberkammer, Schieber, Zonen, Fenster |
| `depth_shift` | Schieberweg in der Darstellung |
| `prof`, `lip()` | Körper und Tauchschaufel |

`part` = `body_right` | `body_left` | `slider` | `all` | `cut`

**Geprüft:**
- Alle STLs wasserdicht, je 1 Körper.
- Wände um Spritze, Kappe, Schieberkammer, Draht und Stifte ≥ 1,2 mm (eine Ecke der Kammer 1,19 mm); Ausnahmen nur beabsichtigte Öffnungen (Fenster, Entlüftung, Draht- und Stiftaustritte).
- Kolbenweg bis 12 mm (≈ 10 m) passt in Kammer und Zylinder.
- Ösen innen Ø 1,6.

## Offene Punkte

- Die **Stopfenreibung** bestimmt die Hysterese (±0,3 m); trockene Stopfen können deutlich mehr haben – Silikonfett.
- Luftdichtheit von Kappe und Stopfen über viele Tauchgänge; ein langsamer Luftverlust verschiebt die Umschlagtiefe nach oben.
- Lauf- und Schwimmlage mit der Spritze im Bauch sind nur geschätzt (≈ +5 g Auftrieb); ggf. Wolfram Ø 5 am Kinn nachrüsten.
- Ob Fische den Farbwechsel nutzen, ist Hypothese – aber der Wechsel macht in der Tiefe aus einem grauen Fleck wieder einen sichtbaren.

## Ideen für Varianten

- Zweite Blende auf dem Rücken: dunkler Rücken oben, heller Rücken in der Tiefe.
- Schieber mit drei Zonen (Rot → Orange → Chartreuse) für einen stufigen Verlauf.
- **Tiefenanzeige für den Angler:** Ein Schleppzeiger mit Reibbremse bleibt am tiefsten Punkt stehen – nach dem Einholen sieht man, wie tief der Köder war.
- Statt Farbe öffnet der Kolben eine Klappe mit UV-reflektierender Folie.

*Lizenz: CC BY-SA 4.0*
