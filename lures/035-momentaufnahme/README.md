# 035 – Momentaufnahme

![Vorschau: Gliederkette in einer erstarrten, gekrümmten Haltung](preview.png)
![Längsschnitt: fünf Glieder mit Kugelgelenken, Schnurkanal durch alle Kugelmittelpunkte, Luftkammern, Wolfram im Kopf](mechanik.png)

## Konzept
Ein Gliederfisch nach dem Prinzip des **Kamera-Gelenkarms**: Das ist eine Kette aus Kugelgelenken mit einem Seilzug durch die Mitte. Ist das Seil locker, ist der Arm schlaff. Zieht man das Seil an, erstarrt er durch Reibung in der Haltung, die er gerade hat.

**Aufbau:**
- Fünf Glieder (Kopf, drei Rumpfglieder, Schwanz) sitzen mit Kugelgelenken aufeinander.
- Das Vorfach läuft durch alle Kugelmittelpunkte bis zum Haken am Schwanzende, wie bei einem Line-Thru-Köder.

**Ablauf:**
1. **Pause, Schnur locker:** Die Kette ist schlaff. Der schwere Kopf sinkt, die luftgefüllten Rumpfglieder treiben, und der Fisch **faltet sich zufällig** zusammen.
2. **Ruck, Schnur straff:** Der Haken zieht die Kette gegen den Kopf. Alle Kugeln werden in ihre Pfannen gepresst, und die Reibung **verriegelt jedes Gelenk in seiner momentanen Stellung**. Weil die Schnur genau durch die Kugelmitten läuft, erzeugt der Zug *kein* Moment, das die Kette gerade richten würde. Der Fisch bleibt also **krumm erstarrt** und schießt mit dieser Krümmung **seitlich und in eine zufällige Richtung** davon.
3. **Nächste Pause:** wieder schlaff, neue Faltung.
4. **Nächster Ruck:** eine neue „Momentaufnahme“ mit neuer Fluchtrichtung.

Ein gewöhnlicher Jerkbait springt bei jedem Ruck ungefähr gleich nach links und rechts. Dieser Köder bekommt bei jedem Ruck eine neue Form und damit einen neuen Fluchtwinkel. Dass der Köder keinem Muster folgt, ist hier das Prinzip.

## Was ist neu?
- **Kernidee:** Reibverriegelung durch Seilzug (Gelenkarm-Prinzip) in einem Gliederköder. Die Schnurspannung schaltet zwischen *schlaff* (Pause) und *starr in zufälliger Pose* (Ruck) um. Der Seilzug geht durch die Gelenkmitten und richtet die Kette deshalb nicht gerade.
- **Abgrenzung:**
  - Gelenk-Swimbaits und Line-Thru-Köder ([US 9,433,196](https://patents.google.com/patent/US9433196), [US 6,460,286](https://patents.google.com/patent/US6460286), [US 12,284,994](https://patents.google.com/patent/US12284994)) haben frei schwenkende Gelenke, die unter Zug *frei* bleiben, und schwimmen deshalb immer gleich.
  - [US 2,845,743](https://patents.google.com/patent/US2845743) nutzt Federschlaufen, die bei starkem Zug ihre Form halten. Das ist eine Feder, keine zugverriegelte Reibkette mit zufälliger Pose.
  - Zugverriegelnde Gelenke habe ich bei Ködern nicht gefunden.
  - Im Repo nutzt 031 Würfelwobbler ebenfalls Zufall, dort aber über eine rollende Kugel, die die *Trimmlage* pro Wurf wählt. Hier wählt die Faltung in der Pause die *Körperform* pro Ruck.
- **Verworfen in dieser Runde:** Ein Körper, der sich unter Zug verdreht (Schrauben-/Torsionskopplung): Schraubenförmige Federkörper gibt es ([US 3,054,209](https://patents.google.com/patent/US3054209A/en), [US 5,121,567](https://patents.google.com/patent/US5121567)).

## Physik in Zahlen
**Verriegelung:**

- Haltemoment je Gelenk M ≈ μ · T · r_Kugel, mit r = 4 mm.
- μ ist bei PLA auf PLA nass ≈ 0,3 und mit gummierten Kugeln ≈ 0,8.

| Schnurzug T | M bei μ = 0,3 | M bei μ = 0,8 |
|---|---|---|
| 0,2 N (langsames Einholen) | 0,24 N·mm | 0,64 N·mm |
| 1 N (Ruck) | 1,2 N·mm | 3,2 N·mm |
| 3 N (harter Ruck) | 3,6 N·mm | 9,6 N·mm |

**Gegenmoment der Strömung** beim Ausbrechen:

- Schwanzglied (28 × 10 mm, 15° angestellt) bei 1,5 m/s: ≈ 0,16 N Querkraft bei 14 mm Hebelarm, also ≈ 2,2 N·mm.
- Bei 0,5 m/s ist es nur ≈ 0,25 N·mm.

**Fazit:** Beim Ruck hält die Pose, besonders mit gummierten Kugeln. Langsam und gleichmäßig eingeholt richtet sich der Fisch dagegen allmählich wieder etwas gerade.

**Knickwinkel:** Seitlich bis ±24° je Gelenk, senkrecht bis ±19°. Beides ist geprüft: In diesen Winkeln stoßen die Glieder nicht aneinander. Über vier Gelenke sind damit bis zu ≈ 90° Gesamtkrümmung möglich.

**Auftrieb:**

| Teil | Netto-Auftrieb |
|---|---|
| Rumpfglieder 1–3 (geschlossene Luftkammern) | +0,75 / +0,64 / +0,27 g |
| Schwanz (massiv) | −0,17 g |
| Kopf mit Wolfram Ø5 | −0,74 g |
| Drilling Gr. 8 mit Perle | −0,4 g |
| **Gesamt** | **+0,35 g** (schwimmt langsam auf) |

- Für schwebende Führung etwa 0,4 g Wolframpaste (bleifrei) an den Kopf drücken.
- Weil der Kopf schwer und die Mitte leicht ist, faltet sich die Kette in der Pause zu einer U- oder S-Form. Jede Pause ergibt eine andere Form.

## Steckbrief
| | |
|---|---|
| Kategorie | Gliederköder / Jerkbait, Line-Thru, schwimmend (tarierbar schwebend) |
| Zielfisch | Hecht, Barsch, Zander, Rapfen, Wolfsbarsch |
| Abmessungen | 90 mm gestreckt, Höhe 20 mm, 5 Glieder |
| Gewicht | ≈ 11 g |
| Aktionsprinzip | Gelenkarm-Prinzip: Schnurzug durch die Kugelmitten verriegelt alle Gelenke reibschlüssig in der momentanen, zufälligen Pose. Locker = schlaff, straff = starr gekrümmt, und jeder Ruck ergibt eine neue Fluchtrichtung. |
| Führung | Ruck – lange Pause – Ruck. In der Pause muss die Schnur wirklich locker sein, damit sich die Kette neu faltet. Einen Wirbel 30 cm vor dem Köder setzen, denn eine gekrümmte Pose kann den Köder drehen. |

## Druckeinstellungen
- **Rumpf- und Schwanzglieder:** PLA, **stehend mit der Pfannenseite auf dem Bett**, die Kugel zeigt nach oben. 0,15 mm Schicht, 3 Wände, Brim. Der Kugelhals hat ≈ 41° Überhang und braucht keine Stützen. Die Luftkammern schließen mit einer Brücke.
- **Kopf:** zwei Hälften, flach auf der Teilungsfläche. Die Wolframkugel kommt beim Kleben hinein.
- **Reibung:** Die Kugeln dünn mit Flüssiggummi (z. B. Plasti Dip) einstreichen oder mit 240er Papier aufrauen. Das verdoppelt bis verdreifacht die Verriegelung.

## Teile & Montage
| Datei | Material | Anzahl |
|---|---|---|
| `stl/035-momentaufnahme-head_r.stl`, `-head_l.stl` | PLA | je 1 |
| `stl/035-momentaufnahme-seg1.stl` … `-seg4.stl` | PLA | je 1 |

Zusätzlich nötig:

- Wolframkugel Ø5;
- 2 Stifte aus 1,75-mm-Filament;
- Fluorocarbon-Vorfach 0,35–0,45 mm (≈ 50 cm);
- 1 Perle 3 mm;
- 1 Drilling Gr. 8 oder ein Einzelhaken;
- Wirbel.

Montage:

1. Die Kopfhälften mit Kugel und Stiften verkleben. Der Schnurkanal muss frei bleiben, mit einem Stück Vorfach prüfen.
2. Vorfach von vorn durch Kopf, Glied 1, 2, 3 und Schwanz fädeln.
3. Am Schwanz die Perle aufziehen und den Haken anknoten. Der Zug des Fischs geht so direkt über das Vorfach auf den Haken, unabhängig von den Gliedern.
4. Vorne einen Wirbel anknoten.
5. **Test in der Hand:** Locker hängt die Kette schlaff. Zieht man am Wirbel und hält den Haken fest, wird sie in der gerade gebogenen Form steif.

## Parameter
| Parameter | Bedeutung | Standard |
|---|---|---|
| `J` | Gelenkpositionen (Anzahl und Länge der Glieder) | 30, 15, 0, −15 |
| `rb` | Kugelradius: Haltemoment ∝ rb | 4 mm |
| `gf`, `gb` | Spalte vor/hinter dem Gelenk: maximaler Knickwinkel | 3,3 / 0,5 mm |
| `clr` | Spiel Kugel–Pfanne (mit Gummierung 0,3 mm) | 0,2 mm |
| `ch_d` | Schnurkanal | 1,4 mm |
| `balls` | Wolfram im Kopf | Ø5 bei (37, −5) |

**Geprüft:**

- Alle STLs sind wasserdicht und je ein Körper. Die Rumpfglieder enthalten zusätzlich ihre geschlossene Luftkammer.
- Wand um die Luftkammern ≥ 1,2 mm.
- Kollisionsfrei bei ±24° seitlich und ±19° senkrecht an allen vier Gelenken gleichzeitig.

## Offene Punkte
- Wie zufällig und wie stark die Fluchtrichtungen im Wasser wirklich ausfallen, ist ungetestet. Vermutlich ist es eine Mischung aus Seitwärts-Ausbrechen und kurzem Kreiseln.
- Die Reibwerte nass hängen stark von der Oberfläche ab. Die Gummierung ist deshalb dringend empfohlen.
- Langsames, gleichmäßiges Einholen lässt die Kette sich allmählich etwas strecken. Das ist gewollt, denn dann schwimmt der Köder wie ein normaler Gliederköder.

## Ideen für Varianten
- Mehr Glieder (7–9) für eine Schlangen- oder Aalform mit stärkerer Krümmung.
- Ein Glied mit leichter Gegenkrümmung als Vorspannung: Die Kette erstarrt dann eher in S-Form.
- Pfannen mit TPU-Einlage für noch mehr Reibung.

*Lizenz: CC BY-SA 4.0*
