# 031 – Würfelwobbler

![Vorschau](preview.png)
![Würfelkammer von oben (Oberteil weggeschnitten): vier Taschen um einen Hügel, Kugeln zur Veranschaulichung in allen Taschen](mechanik.png)

## Konzept
Ein schwimmender Crankbait, der **bei jedem Wurf anders läuft**. Im Bauch sitzt eine **Würfelkammer**: vier Taschen (vorn, hinten, links, rechts) um einen kleinen Hügel. Darin liegt **eine** Kugel (Ø6 mm, Stahl oder Wolfram).

1. Beim Wurf überschlägt sich der Köder leicht, und die Kugel wird aus ihrer Tasche geschleudert.
2. Nach dem Aufschlag richtet sich der Köder auf. Die Kugel liegt jetzt auf dem Hügel und rollt in **eine zufällige Tasche**.
3. Dort bleibt sie während des Einholens, denn um herauszukommen müsste sie rund 4 mm bergauf.

Jede Tasche verlagert den Schwerpunkt anders:

| Tasche | Lage im Wasser | Lauf |
|---|---|---|
| vorn | kopflastig | taucht steiler, enge, schnelle Aktion |
| hinten | hecklastig | läuft flacher, weiter Ausschlag |
| links / rechts | Schlagseite | zieht eine leichte Kurve, flankt einseitig, läuft „lahm“ |

So bekommt der Fisch keinen festen Bewegungsablauf zu sehen, an den er sich gewöhnen kann. Hechte lernen Köder nachweislich zu meiden: Beukema (1970), *Acquired hook-avoidance in the pike Esox lucius*, J. Fish Biol. 2:155–160. Bei stark befischten Gewässern ist das ein echter Faktor. Der Würfelwobbler ändert die Aktion zufällig, ohne dass man den Köder wechselt.

## Was ist neu?
- **Kernidee:** Eine bistabile (hier: vierstabile) Kugelkammer, die **pro Wurf einen zufälligen Trimmzustand** auswählt und ihn beim Einholen hält. Die Zufälligkeit wird bewusst als Mittel gegen Köder-Lernen eingesetzt.
- **Abgrenzung:**
  - Weight-Transfer-Systeme (z. B. Fenwick „Frantic Action“ und viele Wurf-Wobbler mit Magnet-Kugel) schieben die Kugel beim Wurf nach hinten und beim Einholen *immer* in dieselbe Arbeitsposition. Ziel ist Wurfweite, nicht Variation.
  - [US 2010/0000145 A1](https://patents.google.com/patent/US20100000145A1) nutzt eine quer liegende Kugel in einem Rohr, die *während* des Laufs hin und her rollt (Geräusch und Wackeln).
  - [US 6,718,684](https://patents.google.com/patent/US6718684) beschreibt ein verstellbares Gewichtssystem, das man von Hand einstellt.
  - Keine dieser Lösungen wählt **pro Wurf zufällig** einen von mehreren stabilen Zuständen und hält ihn dann fest.
- **Verworfen in dieser Runde:**
  - Wurfenergie-Speicher (Propeller spannt im Flug eine Feder): zu nah an [US 6,631,581](https://patents.google.com/patent/US6631581).
  - Auxetischer Körper: gibt es schon als 016 Pulsfisch.
  - Köder mit Maximaltiefen-Schreiber: als Schnurgerät bekannt ([US 5,191,719](https://patents.google.com/patent/US5191719)).

## Physik in Zahlen
**Volumen und Masse:**

- Verdrängung ≈ 18,5 ml, Körper ≈ 10,1 cm³ Material (PLA, 100 %).
- Mit Stahlkugel ≈ 16,0 g, mit Wolframkugel ≈ 17,2 g. Das ergibt **+2,5 g bzw. +1,3 g Auftrieb**: Der Köder schwimmt, taucht beim Einholen über die Schaufel ab und steigt in der Pause auf.
- Metazentrische Höhe GM ≈ 3 mm: stabil, aber weich genug, damit die Kugel spürbar Schlagseite erzeugt.

**Trimmzustände** (Gleichgewicht im Ruhewasser, berechnet am Netz):

| Kugel | Schlagseite links/rechts | Trimm (Kopf nach unten) hinten … vorn |
|---|---|---|
| Stahl Ø6 (0,89 g) | ±4,7° | 5,2° … 14,4° |
| **Wolfram Ø6 (2,06 g)** | **±10,3°** | **−2,5° … 17,6°** |

Mit Wolfram sind die vier Zustände deutlich verschieden, deshalb ist **Wolfram empfohlen**.

**Kammer:**

- Taschen 4,5 mm neben der Mitte, Rand 1,5 mm, Hügel 3,5 mm über dem Taschenrand. Damit muss die Kugel ≈ 4 mm steigen, um die Tasche zu verlassen.
- Die Rampen steigen mit 28–38°. Normale Rucke reichen nicht zum Wechsel. Ein harter Jerk *kann* die Kugel umsetzen, was als Bonus durchgeht: ein Zustandswechsel mitten im Lauf.

## Steckbrief
| | |
|---|---|
| Kategorie | Crankbait / Wobbler, schwimmend |
| Zielfisch | Hecht, Barsch, Zander, Schwarzbarsch |
| Abmessungen | 76 mm Körper (+ Schaufel), Höhe 24 mm |
| Gewicht | ≈ 16–17 g |
| Aktionsprinzip | Würfelkammer: Eine Kugel fällt nach jedem Wurf zufällig in eine von vier Taschen und legt so Trimm und Schlagseite für diesen Wurf fest |
| Führung | Werfen und gleichmäßig einkurbeln. Jeder Wurf zeigt eine andere Laufart. Für einen neuen „Wurf“ ohne Auswerfen: Köder kurz aus dem Wasser heben und kippen. |

## Druckeinstellungen
- **Hälften:** PLA oder PETG, flach auf der Teilungsfläche (so exportiert), 0,2 mm Schicht, 3 Wände, 15–20 % Infill. Die Luftkammer ist im Modell schon ausgespart.
- **Schaufel:** PETG, flach, 100 % Infill.
- Keine Stützen nötig. Kammer und Taschen sind halbkugelig und drucken auf der Teilungsfläche sauber.

## Teile & Montage
| Datei | Material | Anzahl |
|---|---|---|
| `stl/031-wuerfelwobbler-right.stl` | PLA/PETG | 1 |
| `stl/031-wuerfelwobbler-left.stl` | PLA/PETG | 1 |
| `stl/031-wuerfelwobbler-lip.stl` | PETG (klar) | 1 |

Zusätzlich nötig:

- 1 Kugel Ø6 mm, Wolfram (empfohlen) oder Stahl;
- Edelstahldraht Ø1,2 mm für Durchzugsachse mit Bauch- und Schwanzöse;
- 2 Drillinge Gr. 6 mit Sprengringen;
- 4 Passstifte aus 1,75-mm-Filament;
- Klebeaugen Ø5, wasserfester Zweikomponentenkleber.

Montage:

1. Draht nach Rille biegen: Leinenöse vorn, Bauchöse bei x = 6, Schwanzöse bei x = −26.
2. Draht in die rechte Hälfte legen, **Kugel in die Kammer legen**, Passstifte setzen.
3. Hälften verkleben. Dabei kein Kleber in die Kammer! Die Kugel muss frei rollen. Vor dem Aushärten schütteln und auf das Klackern achten.
4. Schaufel in den Schlitz kleben.
5. **Test in der Wanne:** Köder mehrmals umdrehen und ablegen. Er sollte jedes Mal mit einer anderen Lage zur Ruhe kommen.

## Parameter
| Parameter | Bedeutung | Standard |
|---|---|---|
| `pr` | Abstand der Taschen von der Mitte: Stärke der Trimmänderung | 4,5 mm |
| `hill` | Hügelhöhe: wie „zufällig“ die Kugel fällt | 3,5 mm |
| `lip_h` | Taschenrand: wie fest die Kugel beim Einholen hält | 1,5 mm |
| `ball_d` | Kugeldurchmesser | 6 mm |
| `lip_ang`, `lip_L`, `lip_W` | Schaufelwinkel und -größe (Tauchtiefe) | 32°, 20, 11 mm |
| `prof` | Körperprofil | – |

**Geprüft:**

- Alle drei STLs sind wasserdicht, Volumenkörper, je ein Körper.
- Wandstärke an Kammer, Draht- und Stiftbohrungen ≥ 1,2 mm. Die einzigen dünneren Stellen sind die gewollten Öffnungen: Schaufelschlitz und Austritt der Schwanzöse.

## Offene Punkte
- Die Verteilung auf die Taschen ist nicht gleichmäßig. Weil der Köder in Ruhe leicht kopflastig liegt, gewinnt vermutlich „vorn“ öfter. Mit `hill` und `cx` lässt sich das ausgleichen. Das muss im Wasser ausgezählt werden.
- Wie oft ein harter Jerk die Kugel umsetzt, ist ungeprüft.

## Ideen für Varianten
- Sechs Taschen (zusätzlich „vorn links“, „vorn rechts“) für mehr Zustände.
- Zwei Kugeln in getrennten Kammern: 16 Kombinationen.
- Sinkende Version mit Wolfram Ø8 als Jerkbait.

*Lizenz: CC BY-SA 4.0*
