# 053 – Tastfisch

![Vorschau](preview.png)

*Schwimmender Crankbait mit zwei Fühlern an der Nase und einem Heckruder; beides ist innen über eine Schubstange gekoppelt.*

## Konzept

Ein Crankbait, der **tastet und ausweicht** wie ein Fisch mit Barteln:

- An der Nase sitzt ein drehbarer **Fühlerbügel** auf einem senkrechten Filamentstift. Aus seinen Armen ragen zwei **Fühler** (0,4–0,5 mm Federstahl oder 0,6 mm Mono, 30 mm) unter ±35° schräg nach vorn durch Schlitze in den Flanken.
- Eine **Schubstange** (0,8-mm-Edelstahldraht) läuft innen von einem Anlenkpunkt 2 mm neben dem Drehstift zum Horn eines **Heckruders** mit senkrechtem Scharnier.
- Die Kopplung ist **gekreuzt**: Streift der linke Fühler einen Ast, dreht der Bügel gegen den Uhrzeigersinn, die Stange wird nach hinten geschoben und die Ruder-Hinterkante schwenkt nach rechts. Das Heck wird nach links gedrückt, die Nase zeigt nach rechts, **der Köder bricht nach rechts weg**, also vom Hindernis weg.
- **Ohne Kontakt** stellt die Anströmung das Ruder von selbst gerade (Windfahnen-Prinzip: Scharnier vor dem Druckpunkt) und zieht über die Stange auch die Fühler in die Mittellage zurück. Es braucht **keine Feder**.

**Warum?** Ein Crankbait, der an Holz und Steine stößt, fängt, weil er dabei kurz ausbricht. Das passiert bisher nur zufällig und mit Hängergefahr. Der Tastfisch erzeugt den Ausbrecher schon **bevor** Körper und Haken anstoßen: Die Fühler reichen ≈ 25 mm vor die Nase. Der seitliche Haken-Schlag zum Hindernis entfällt, der Köder schwenkt von der Kante weg und läuft dann wieder gerade. Das ist das Fluchtbild eines Kleinfischs, der an ein Hindernis stößt.

![Mechanik](mechanik.png)

*Draufsicht in der Bügelebene: Der linke Fühler berührt das Hindernis (rot), der Bügel ist um 18° gedreht, die Stange nach hinten verschoben, die Ruder-Hinterkante steht nach rechts. In der Mitte die geschlossene Auftriebskammer.*

## Was ist neu?

**Kernidee:** **Taktile Rückkopplung von der Nase zum Heckruder:** Fühler → Drehbügel → gekreuzte Schubstange → strömungszentriertes Heckruder. Der Köder lenkt bei Berührung **aktiv zur Gegenseite** und richtet sich danach selbst wieder aus. Fühler dienen hier nicht als Krautschutz, sondern als Sensor eines mechanischen Ausweichreflexes.

**Abgrenzung (Markt-Check):**
- Krautschutz-Bügel und -Drähte vor dem Haken gibt es in vielen Formen ([US2921400](https://patents.google.com/patent/US2921400), [US5379544](https://patents.google.com/patent/US5379544), [US2539605](https://patents.google.com/patent/US2539605), [US4819365](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/4819365)). Sie lenken Kraut ab, sind aber starr bzw. federnd ohne Verbindung zu einer Steuerfläche.
- Fühler/Barteln als Dekor oder Reizgeber ([D654980](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/D654980), [US1893686](https://patents.google.com/patent/US1893686), [US2817921](https://patents.google.com/patent/US2817921)) bewegen sich frei und steuern nichts.
- Verstellbare Tauchschaufeln und Ruder werden vor dem Wurf von Hand gestellt. Eine Steuerung, die eine Berührung in eine Lenkbewegung zur Gegenseite übersetzt, wurde nicht gefunden.
- Im Katalog weichen Köder durch Zufall oder Takt aus (z. B. 037 Schrittmacher, 051 Leierkasten). Keiner reagiert auf eine Berührung.

**Verworfen in dieser Runde:**
- Kreisel-Präzession als Seitensprung: Das Moment ist bei Ködergröße zu klein.
- Propeller-Kurbel mit Laufbeinen: [US3791064](https://patents.google.com/patent/US3791064), [US6000165](https://patents.google.com/patent/US6000165).
- Schwungrad-Nachlauf: [US6631581](https://patents.google.com/patent/US6631581), [US3035367](https://patents.google.com/patent/US3035367).
- Superhydrophobe Luftschicht (Plastron): Luftpolster-Köder sind bekannt.
- Metronom-Hemmung: zu viele Teile für die Ködergröße.

## Physik in Zahlen

Rechnung in `tastreflex.py`, Diagramm `tastreflex.png`. Ebenes Modell (Gieren + Querversatz) mit Tauchschaufel, Rumpf, Heckruder, Schnurmoment und 10 m Schnur. Kontakt links 0,4 s, Ruder 18°.

| Größe | Wert |
|---|---|
| Übersetzung | Bügelarm 2 mm : Ruderhorn 2 mm → Ruderwinkel = Bügelwinkel, Anschlag ≈ ±24° |
| Ruder | ≈ 24 × 11 mm (2,3 cm²), Seitenverhältnis ≈ 0,8, Scharnier ≈ 8 mm vor dem Druckpunkt |
| Rückstellmoment bei 18°, 0,8 m/s | ≈ 0,26 mNm → **Tastkraft am Fühlerende ≈ 8 mN** (≈ 0,8 g; ein Grashalm reicht) |
| Kontakt 0,4 s | Ausweichen **≈ 3,7 cm (0,5 m/s) · 5,4 cm (0,8 m/s) · 7,8 cm (1,2 m/s)**, Gierausschlag ≈ 13° |
| Kontakt 0,2 s / 0,8 s (0,8 m/s) | ≈ 2,9 cm / ≈ 10 cm |
| Nach Kontaktende | Ruder zentriert sich in ≈ 0,05 s; der Köder läuft auf der neuen Bahn weiter und kehrt über die Schnur langsam zurück |
| Schnurzug | 0,07 N (0,5 m/s) … 0,43 N (1,2 m/s) |
| Masse | Körper PLA 50 % ≈ 14 g + Bügel/Ruder 0,7 g + Draht, Stange, Stifte ≈ 1 g + 2 Drillinge #8 mit Ringen ≈ 1,6 g → **≈ 17 g** |
| Verdrängung | ≈ 24 ml (davon 4,3 ml Auftriebskammer) → **schwimmt, ≈ +7 g** (Schätzung) |
| Maße | Körper 93 mm, mit Schaufel und Ruder ≈ 122 mm; 19 × 22 mm Querschnitt |

Ehrlich: Das Ausweichen ist ein kurzer **Ausbrecher von wenigen Zentimetern**, kein Umfahren eines Hindernisses. Es reicht aber, um den Körper an einem einzelnen Ast oder Halm vorbeizulenken und um im Freiwasser bei jeder Berührung (Kraut, Grund, Fisch) ein auffälliges Zucken zu erzeugen.

![Tastreflex](tastreflex.png)

## Steckbrief

- **Kategorie:** Crankbait (Floating Diver, ≈ 1–2 m)
- **Zielfisch:** Barsch, Schwarzbarsch, Hecht, Döbel an Totholz, Seerosenfeldern, Steinpackungen und Krautkanten
- **Führung:** Gleichmäßig an Strukturen entlang kurbeln. Jede Berührung erzeugt einen Ausbrecher zur Gegenseite. Bei Pause steigt der Köder auf.
- **Gewicht:** ≈ 17 g

## Druckeinstellungen

| Teil | Lage | Schicht | Infill | Hinweis |
|---|---|---|---|---|
| `053-tastfisch-body_right.stl` / `-body_left.stl` | Schnittfläche unten | 0,16 mm | 50 % | ohne Stützen; Tauchschaufel als 2,2-mm-Wand, Stangenkanal zur Schnittfläche offen |
| `053-tastfisch-bar.stl` | flach | 0,12 mm | 100 % | PETG oder PLA; Rillen oben für die Fühler |
| `053-tastfisch-rudder.stl` | stehend, Nabe senkrecht | 0,12 mm | 100 % | 1,6-mm-Platte; Kontrastfarbe (Orange) |

Material: PLA oder PETG. Bügel und Ruder müssen leichtgängig sein, Löcher Ø1,95 ggf. mit 2-mm-Bohrer nachreiben.

## Teile & Montage

Zusätzlich: 3 Stücke 1,75-mm-Filament (Drehstift 8 mm, Ruderstift 11 mm, 2 Passstifte), 0,8-mm-Edelstahldraht (Schnur-/Bauchöse, Heckauge, Schubstange ≈ 80 mm), Fühlerdraht 2 × 32 mm, Sekundenkleber, 2 Sprengringe + Drillinge #8 (oder Einzelhaken).

1. **Draht biegen:** Schnuröse an der Nase → Bauchöse (x = 16) in einem Stück, dazu den kurzen Stummel für das hintere Bauchauge (x = −29). Beide liegen in der Teilungsebene.
2. **Fühler** in die Rillen auf dem Bügel legen, mit Sekundenkleber fixieren, einige Windungen Nähfaden darüber. Länge nach dem Kleben auf ≈ 30 mm kürzen.
3. **Schubstange biegen:** beide Enden 90° nach unten, Abstand der Knicke = Abstand Bügel-Anlenkpunkt ↔ Ruderhorn in Mittellage (71 mm; Maß am Modell abnehmen).
4. **Einlegen in die linke Hälfte** (Schnittfläche oben): Bügel mit Drehstift, Ruder mit Ruderstift, Stange in den Kanal, Enden in Bügel- und Hornloch. Fühler durch die Schlitze führen. Drahtgestell einlegen.
5. **Prüfen:** Bügel muss frei schwenken und das Ruder gleichsinnig über ±20° mitnehmen; nichts darf klemmen.
6. Passstifte setzen, **Hälften verkleben** (die mittlere Auftriebskammer muss dicht sein). Bügel- und Ruderraum bleiben geflutet und offen.
7. Lackieren, Klarlack. Bügel- und Ruderspalt frei halten.
8. Haken an Sprengringen an Bauchöse und hinterem Bauchauge. **Einzelhaken-Option:** Je ein Einzelhaken an beiden Bauchösen, Spitze nach oben, verringert Hänger; der Ruderausschlag bleibt frei.

## Parameter

| Parameter | Standard | Wirkung |
|---|---|---|
| `w_ang` | 35° | Fühlerwinkel zur Längsachse: kleiner = tastet weiter vorn, größer = breiter |
| `arm` / `boss` | 3,8 / 1,6 mm | Fühleransatz am Bügel |
| `r_rod` / `horn` | 2 / [2, 2] mm | Übersetzung Bügel → Ruder (größeres Horn = kleinerer Ruderausschlag) |
| `hg` | [−34, 0] | Scharnierlage; Ruderform im Polygon von `rudder()` |
| `turn` | 0 | nur Darstellung: Bügeldrehung |
| `part` | `all` | `all`, `cut`, `mech`, `top`, `body_right`, `body_left`, `bar`, `rudder` |

**Geprüft:** Alle 4 STL wasserdicht, je 1 Körper. Wandstärke an allen Hohlräumen ≥ 1,2 mm, abgesehen von den gewollten Öffnungen (Fühlerschlitze, Heckschlitz, Drahtaustritte, bündige Stifte). Die Auftriebskammer ist allseitig geschlossen. Bügel-Schwenkraum ±24° mit 0,5 mm Luft.

## Offene Punkte

- Das Strömungsmodell ist grob (ebene Bewegung, Beiwerte geschätzt). Die tatsächlichen Ausbrecher müssen im Wasser gemessen werden (Video von oben).
- Das Ruder sitzt oberhalb der Längsachse; die Seitenkraft kann den Köder etwas rollen lassen.
- Die Rückstellung kommt nur aus der Anströmung. Bei sehr langsamer Führung können die Fühler schief stehen bleiben; dann hilft eine kleine Torsionsfeder aus 0,2-mm-Draht.
- Sand und Kraut im gefluteten Bügelraum: nach dem Angeln ausspülen.
- Die Fühler können sich im Kraut verhaken; Mono ist weicher und hakt weniger als Stahl, tastet aber schwächer.
- Wie Fische auf den Ausbrecher reagieren, ist ungetestet.

## Ideen für Varianten

- **Ungekreuzt** (Horn auf die andere Seite): Der Köder dreht **zum** Hindernis hin und klappert daran entlang, als „Kanten-Schleifer“.
- Nur ein Fühler (rechts) für Ufer-Parallelführung: Der Köder hält sich selbsttätig vom Steg fern.
- Größere Version für Hecht mit 45-mm-Fühlern und 3-cm²-Ruder.
- Fühler-Enden mit kleinen Rasselkugeln als zusätzlichem Reiz.

*Lizenz: CC BY-SA 4.0*
