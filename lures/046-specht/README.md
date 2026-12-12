# 046 – Specht

![Vorschau](preview.png)

## Konzept

Ein kleiner Fisch, der sich **von selbst und klopfend an der straffen Hauptschnur abwärts pickt**, nach dem Prinzip des alten Klopfspecht-Spielzeugs.

Aufbau:
- Eine kurze Hülse mit Edelstahlröhrchen läuft mit etwas Spiel auf der Schnur.
- Eine winzige Federstahl-Spiralfeder verbindet die Hülse mit dem wolframbeschwerten Körper.

So läuft der Zyklus:
- Schwingt der Körper nach unten, **verkantet die Hülse** und hält auf der Schnur.
- Schwingt er zurück, **gibt sie frei** und rutscht ein Stück abwärts.
- Beim erneuten Verkanten wird ein Teil der Fallenergie wieder in Schwingung umgesetzt. Das ist ein selbsterregter Grenzzyklus.
- Die Kinnöse aus Stahldraht schlägt dabei bei jedem Zyklus **hörbar gegen die Hülse**.

Montage und Führung:
- Hauptschnur durch die Hülse, darunter Stopperperle, Wirbel und ein bleifreies Grundgewicht (≥ 30 g).
- Aus dem Boot oder durchs Eisloch senkrecht ablassen und die Schnur straff halten.
- Der Specht klettert dann in kleinen, ruckartigen Schritten mit Klopfgeräusch von der Rutenspitze zum Grund. Ein Fisch sieht nicht einfach etwas Sinkendes, sondern etwas, das **ruckweise und in eigenem Takt** pickend nach unten wandert.
- Ist er unten angekommen: Gewicht anheben (der Specht fährt mit nach oben), wieder ablassen, er pickt erneut los.
- Bleibt er hängen, genügt ein leichtes Antippen der Rute.

![Mechanik](mechanik.png)

## Was ist neu?

**Kernidee:** Ein Köder, der sich selbstständig an der Angelschnur herunterbewegt, als **reibungs- und stoßgetriebener Grenzzyklus (Klemmen/Gleiten)**. Die Bewegung kommt aus der Lageenergie, ohne Rutenarbeit. Schrittgröße und Takt hängen nur von Feder, Spiel und Gewicht ab.

**Abgrenzung (Markt-Check):**
- Der Klopfspecht als Spielzeug und Physik-Demonstration ist bekannt: [UMK Toruń, Fizyka zabawki](https://dydaktyka.fizyka.umk.pl/fizyka_zabawki/sites/mech/en/dzieciol-en.html), [Science Toymaker](https://sciencetoymaker.org/the-oscillating-woodpecker/how-does-the-oscillating-woodpecker-work/), [Univ. of Iowa Demo](https://instructional-resources.physics.uiowa.edu/node/8961). Als Köder habe ich ihn nirgends gefunden.
- Gleiter auf der Hauptschnur gibt es nur als passive Teile: der [Slide Diver](https://www.overtons.com/slide-diver-lite-bite-263334_CLE.html) rutscht erst beim Biss ab, [US7980022](https://patents.google.com/patent/US7980022) ist ein Gleitclip für den Downrigger.
- [US4528767](https://patents.google.com/patent/US4528767) rüttelt die Schnur von außen. Keiner dieser Ansätze nutzt einen selbsterregten Klemm-Gleit-Zyklus.

**Verworfen in dieser Runde (Stand der Technik):**
- Luftzellen und Luftblasen-Köder: [US4197667](https://patents.google.com/patent/US4197667), [US3992800](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/3992800)
- Tiefengeregelte Tauchschaufel über Druckblase: [US9738361](https://patents.google.com/patent/US9738361), [US3973350](https://patents.google.com/patent/US3973350)
- Rotor mit Wasserstrahlantrieb (Segnerrad): [US3728811](https://patents.google.com/patent/US3728811A/en)
- Wellengetriebene Beine: [US1239724](https://patents.google.com/patent/US1239724)
- Thermokline suchender Wachsköder: [US3974590](https://patents.google.com/patent/US3974590), [US3973349](https://patents.google.com/patent/US3973349A/en)
- Galvanischer Köder: [US7240453](https://patents.google.com/patent/US7240453)

## Physik in Zahlen

Simulation: `specht_sim.py` (Ergebnis in `specht-sim.png`). Das Modell ist nichtglatt mit zwei Moden: Klemmen (Drehpunkt fest, Federschwingung) und Gleiten (Feder momentfrei, freier Fall). Der Stoß beim Verkanten erhält den Drall um den Drehpunkt. Berücksichtigt sind Zusatzmasse, Zusatzträgheit und quadratische Drehdämpfung im Wasser.

| Größe | Wert |
|---|---|
| Kippspiel der Hülse φc | atan((1,0 − 0,30)/6,5) = **6,1°** |
| Federsteifigkeit (0,5 mm, Dm 3, 4 Wdg.) | k = 1/[l·(1/2EI + 1/2GJ)] ≈ **0,0144 Nm/rad** |
| Eigenfrequenz Körper an Feder (mit Zusatzträgheit) | 10,6 Hz |
| Körper: Masse / Verdrängung / Abtrieb | 6,4 g / 1,92 ml / 4,4 g |
| Schwerpunktabstand vom Drehpunkt | 15,7 mm |
| **Grenzzyklus (Dämpfung ×1 / ×2 / ×3)** | **6,1 / 4,5 / 3,0 Klopfer pro s**, Abstieg **11 / 17 / 25 cm/s** |
| Schwingweite | −21° … −3° (Kinnöse schlägt bei −21° an) |
| Biegespannung in der Feder | max. ≈ 170 MPa (Federstahl ≫ 600 MPa Dauerfestigkeit) |
| Klemmbedingung | μ ≥ L/(2a) = 6,5/(2·22,5) ≈ **0,15** (Stahlröhrchen/Mono ≈ 0,15–0,25) |
| Gesamt | ≈ **7,1 g**, Verdrängung 2,5 ml, sinkt |

Die Dämpfung im Wasser ist der unsicherste Wert. Deshalb habe ich sie ×1 bis ×3 variiert, und der Zyklus läuft in allen drei Fällen. Wird die Dämpfung zu groß, bleibt der Specht in der unteren Klemmlage stehen. Ein Antippen der Rute stößt ihn dann wieder an.

## Steckbrief

- **Kategorie:** Vertikalköder / Eisangeln / Schnurläufer
- **Zielfisch:** Barsch, Zander, Dorsch (Ostsee-Vertikal), Eisangeln auf Barsch und Forelle
- **Führung:** Senkrecht, Schnur über ein Grundgewicht ≥ 30 g gestrafft (Stein, Stahl oder Wolfram, kein Blei). Der Specht arbeitet sich in 10 m Tiefe in etwa 40–90 s nach unten.
- **Gewicht:** ≈ 7,1 g, Länge ≈ 46 mm (mit Hülse)

## Druckeinstellungen

| Teil | Lage | Schicht | Infill | Hinweis |
|---|---|---|---|---|
| `046-specht-sleeve.stl` | stehend wie exportiert (Röhrchenbohrung senkrecht) | 0,12–0,16 mm | 100 % | ohne Stützen |
| `046-specht-body_right.stl` / `-body_left.stl` | Schnittfläche unten | 0,16 mm | 75 % | ohne Stützen |

Bohrungen nacharbeiten: Federbeine mit Ø 1,0 mm, Sicherungsloch mit Ø 1,6 mm.

## Teile & Montage

| Teil | Material |
|---|---|
| Röhrchen | Edelstahl 1,5 × 0,25 mm (innen 1,0), 6,5 lang, Enden entgratet und verrundet |
| Feder | Federstahldraht 0,5 mm: 4½ Windungen eng um einen 2,5-mm-Bohrerschaft wickeln (springt auf Dm ≈ 3 auf), beide Enden 4 mm gerade |
| Ballast | 2× Wolframkugel Ø 6 |
| Draht | Edelstahl 0,8 mm mit Kinnöse und Bauchöse, innen Ø 1,6 |
| Sicherung | Geflecht 0,15 mm (≥ 10 kg) |
| Stifte | 2 Stück Filament 1,75 mm |
| Haken | Einzelhaken Gr. 6–2 am **Sprengring** an der Bauchöse (wahlweise kleiner Drilling Gr. 10) |

1. Röhrchen in die Hülse kleben (2K oder CA).
2. Draht nach `wpath` biegen und in eine Körperhälfte legen, zusammen mit den Wolframkugeln. Stifte setzen und die Hälften verkleben.
3. Feder einkleben: ein Bein in die schräge Bohrung der Hülse, das andere in die Nase des Körpers. Die Schräge in der Hülse gibt den Federvorwinkel von 8,7° vor.
4. **Sicherungsschlaufe:** Das Geflecht durch das Querloch der Hülse und die Kinnöse ziehen und mit 3–4 mm Spiel verknoten. Im Drill trägt die Schlaufe die Last, nicht die Feder.
5. **Klopfspalt einstellen:** In Ruhe soll die Kinnöse etwa 0,4 mm vor der Hülse stehen. Mit der Flachzange nachbiegen, bis das Klopfen gleichmäßig ist.
6. Rig von oben nach unten: Hauptschnur → Specht → Gummistopper → Wirbel → 20–50 cm Vorfach → Grundgewicht ≥ 30 g.

## Parameter

| Parameter | Bedeutung |
|---|---|
| `line_d` | Schnurdurchmesser (Kippspiel φc wird daraus berechnet) |
| `tube_id`, `tube_len` | Röhrchen innen und Führungslänge |
| `theta_s` | Federvorwinkel |
| `spring_*` | Federmaße |
| `balls` | Wolframkugeln |
| `chin` | Kinnöse, also der Klopfpunkt |
| `prof` | Körperprofil |
| `rel_draw` | Darstellungswinkel |

`part` = `sleeve` | `body_right` | `body_left` | `all` | `cut`

Für Schnur 0,20 mm: `tube_len` auf 8 mm erhöhen, damit φc bei ≈ 6° bleibt.

**Geprüft:**
- Alle STLs wasserdicht und je 1 Körper.
- Wände des Körpers um Wolfram, Draht, Feder und Stifte ≥ 1,25 mm. Ausnahmen sind nur die gewollten Durchtritte an Nase, Kinn und Bauch.
- Wände der Hülse um Röhrchen, Schnurkanal, Federbein und Sicherungsloch ≥ 1,2 mm.
- Ösen innen Ø 1,6.
- Grenzzyklus in der Simulation mit Dämpfung ×1 bis ×3 stabil.

## Offene Punkte

- Der wichtigste Test: Läuft der Zyklus im Wasser wirklich selbsttätig? Das Modell vernachlässigt die Hülsenmasse und die Reibung beim Gleiten. Wird er zu schnell oder rutscht er durch, ist die Reibung zu klein: ein Messingröhrchen nehmen (μ höher) oder `tube_len` verkürzen.
- Wie das Verkanten auf geflochtener Schnur wirkt, ist ungetestet. Monofil ist empfohlen.
- Hält eine starke Strömung die Schnur schräg, ändert sich die Klemmgeometrie. Gedacht ist der Köder für stilles Wasser, Boot und Eis.
- Ob das Klopfgeräusch (Stahl auf PLA) unter Wasser weit genug trägt, ist offen. Option: ein dünnes Stahlplättchen auf die Hülsenfront kleben.

## Ideen für Varianten

- Zwei Spechte übereinander auf einer Schnur, mit verschiedenen Federn und damit verschiedenen Takten.
- Ein Krebs- oder Grundel-Körper für den Grund.
- Eine Leuchtkugel als Ballast zum Eisangeln.
- Eine größere Version (Wolfram Ø 8) für Dorsch in der Ostsee.

*Lizenz: CC BY-SA 4.0*
