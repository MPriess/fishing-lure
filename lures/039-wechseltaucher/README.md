# 039 – Wechseltaucher

![Vorschau: schlanker Jerkbait mit Tauchschaufel und zwei Bauchösen](preview.png)
![Längsschnitt: Schlitten (orange) im Kanal, hinten eingerastet, Druckfeder dahinter, Drahtfühler von oben, Luftkammern, Kinngewicht, Lippe](mechanik.png)
![Herzkurve: simulierte Bahn der Fühlerspitze über zwei Twitches](herzkurve.png)

## Konzept
Ein Suspending-Jerkbait mit **Kugelschreiber-Mechanik**: ein mechanisches T-Flipflop, das bei jedem Twitch umschaltet.

Im Körper gleitet ein Schlitten mit zwei Wolframkugeln in einem Kanal. Eine weiche Druckfeder schiebt ihn nach vorn. Ein Twitch lässt ihn durch seine Trägheit bis zum hinteren Anschlag schießen. Ein Drahtfühler läuft dabei in einer **Herzkurve** auf der Schlittenoberseite, nach demselben Prinzip wie die Push-Push-Raste in Kugelschreibern oder in Tip-Öffnern für Schubladen:

- **1. Twitch:** Der Schlitten rastet hinten ein und der Schwerpunkt wandert nach hinten. Der Köder steht in der Pause **kopfhoch** (≈ −20°, „flieht nach oben“).
- **2. Twitch:** Die Raste gibt frei, der Schlitten läuft nach vorn. Der Köder steht **kopfunter** (≈ +32°, „pickt am Grund“).
- **3. Twitch:** wieder kopfhoch, und so weiter.

Der Rhythmus wechselt also **bei jedem Twitch**, unabhängig von Tempo und Pausenlänge. Ein schwacher Zupfer, der den Anschlag nicht erreicht, schaltet nicht um. Damit hat der Angler die Wahl: kräftig für einen Wechsel, sanft für ein Zittern in derselben Lage.

## Was ist neu?
- **Kernidee:** Eine **Herzkurven-Raste als Trägheits-Flipflop** im Köder. Die Ballaststellung ist ein gespeicherter Zustand, den jeder kräftige Twitch umschaltet.
- **Abgrenzung (Markt-Check):**
  - Bewegliche Gewichte in Ködern dienen bisher dem **Weitwurf**: Sie rutschen beim Wurf nach hinten und werden beim Einholen vorn gehalten, per Magnet oder Riegel ([US6609326](https://patents.google.com/patent/US6609326), [US6718684](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/6718684), [US5992084](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/5992084), [US6922939](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/6922939)). Oder sie sind einstellbar ([US6904712](https://patents.google.com/patent/US6904712)).
  - Motorisch verlagerte Massen gibt es mit Elektronik ([US9700029](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/9700029), [US10827732](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/10827732), [US10588299](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/10588299)).
  - Eine Push-Push-Kurvenraste fand ich im Angelbereich nur in einem Rutenzubehör ([US4177594](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/4177594)), nicht im Köder.
  - Abgrenzung im eigenen Katalog: 025 Kipplippe schaltet über eine Tempo-Schwelle (Magnet-Bistabilität), 031 Würfelwobbler zufällig. Hier wird **abgezählt**: jeder zweite Twitch.
- **Verworfen:**
  - Kugel-Flipflop ohne Feder (Kugel in Mulden): Abbremsen und Neigung werfen die Kugel unkontrolliert um.
  - Druckknopf-Mechanik über Schnurzug: Schnurlast im Mechanismus und Verschleiß.

## Physik in Zahlen
| Größe | Wert |
|---|---|
| Schlitten | 20 × 7 × 7 mm, PLA + 2× Wolfram Ø5 → 3,5 g (2,6 g im Wasser) |
| Hub bis Anschlag / Raststellung | 10 mm / 6,7 mm hinter Ruhelage |
| Feder | Druckfeder Ø4,5, Draht 0,15 mm, ≈20 Windungen, L₀ ≈30 mm → k ≈0,003 N/mm |
| Federkraft vorn / am Anschlag | ≈0,036 N / ≈0,066 N |
| Nötige Twitch-Beschleunigung | ≈30 m/s². Ein kräftiger Twitch erreicht etwa 50–100 m/s² (Schätzung). |
| Rasthaltekraft (Feder auf Fühlerspitze) | ≈0,056 N, axial auf den Fühlerdraht |
| Masse / Auftrieb (3 Perimeter, 20–40 % Gyroid) | ≈14–15 g / ≈12,9 g → **langsam sinkend** (−1,1 bis −2,4 g). Mit Suspend-Dots oder einer leichteren Kinnkugel tarieren. |
| Ruhelage Schlitten vorn | ≈ +32 … +37° (kopfunter) |
| Ruhelage Schlitten hinten | ≈ −16 … −20° (kopfhoch) |
| Stabilität (Auftriebsmitte über Schwerpunkt) | ≈1,1 mm |

**Herzkurve geprüft:** Eine quasistatische 2D-Simulation der Fühlerspitze (r = 0,4 mm, reibungsfreies Gleiten, `herzkurve_sim.py`) ergibt über 8 Twitches die Folge H-V-H-V… Das gilt, solange der Schlitten den Anschlag ±0,4 mm genau erreicht, und auch mit zufälligem Querversatz der Spitze bis ±0,15 mm. Die Gleitflanken stehen 32–60° zur Bewegungsrichtung und liegen damit innerhalb des Reibungswinkels (Stahl auf PLA, nass) mit Reserve.

## Steckbrief
| | |
|---|---|
| Kategorie | Jerkbait / Twitchbait mit Tauchschaufel, langsam sinkend (tarierbar) |
| Zielfisch | Barsch, Hecht, Zander, Forelle, Rapfen |
| Länge / Gewicht | 88 mm (ohne Lippe) / ≈14–15 g |
| Laufverhalten | Twitch → Ausbruch und Lagewechsel. Die Pause zeigt abwechselnd ein „Pick“-Bild (kopfunter) und ein „Flucht“-Bild (kopfhoch). Beim Einholen läuft der Köder mit Schwerpunkt vorn tiefer als mit Schwerpunkt hinten. |

## Druckeinstellungen
- PLA oder PETG, 0,2 mm Schichthöhe.
- Teile:
  - `stl/039-wechseltaucher-right.stl`, `stl/039-wechseltaucher-left.stl`: Körperhälften flach auf der Teilungsfläche, **ohne Stützen**, 3 Perimeter, 20–40 % Gyroid.
  - `stl/039-wechseltaucher-slider.stl`: Schlitten mit der Herzkurve nach oben. Kugeltaschen und Federzapfen drucken ohne Stützen. 0,12 mm Schichthöhe für saubere Kurvenkanten, 100 % Infill.
  - `stl/039-wechseltaucher-lip.stl`: Tauchschaufel flach, 100 %. Alternativ aus 1,5-mm-Polycarbonat aussägen.
- Den Kanal und die Kurvenflanken nach dem Druck mit feinem Schleifpapier entgraten. Der Schlitten muss leicht gleiten.

## Teile & Montage
1. Zwei Wolframkugeln Ø5 von unten in die Schlittentaschen kleben.
2. **Fühler:** Edelstahl- oder Federstahldraht Ø0,8 mm zu einem Z biegen: 4,3 mm Drehachse nach oben, 14 mm Arm, 1,7 mm Spitze nach unten. Die Spitze leicht verrunden.
3. **Durchgangsdraht** Ø1,2 mm nach `wmain` biegen: Schnuröse an der Nase, Bauchösen bei x = 18 und x = −12. In die rechte Hälfte legen.
4. Feder (Ø4,5, weich) in die Federtasche, Schlitten davor in den Kanal. Den Fühler mit der Achse in die Lagerbohrung stecken, die Spitze in die Herzkurve (Ruhelage: Spitze am unteren Trichter).
5. Stahlkugel Ø6 ins Kinn, Lippe in den Schlitz. Vier Pins (1,75 mm Filament) setzen und die Hälften mit 2K-Epoxid verkleben. **Kein Kleber in Kanal, Federtasche oder Fühlerraum.**
6. **Funktionstest vor dem Lackieren:** Den Köder kräftig in der Hand nach vorn rucken. Es muss abwechselnd „klack – hält“ und „klack – zurück“ kommen.
7. Haken über Sprengringe an beide Bauchösen. Ein Einzelhaken hinten empfiehlt sich (schonender, weniger Hänger).

## Parameter
| Parameter | Bedeutung |
|---|---|
| `heart_outer`, `heart_island` | Herzkurve (Schlitten-Koordinaten) |
| `stroke`, `x_front`, `sl_L` | Hub und Lage des Schlittens |
| `sl_balls` | Schlittenballast (mehr = stärkerer Lagewechsel, schwerer) |
| `balls` | Kinnkugel: verschiebt beide Ruhelagen gemeinsam (Trimm) |
| `airF`, `airR`, `air_k` | Luftkammern (Tarierung) |
| `lip_ang`, `lip_out` | Tauchschaufel |

**Geprüft:**
- Alle vier STLs sind wasserdicht (watertight), gültige Volumenkörper und jeweils ein Körper.
- Wandstärke ≥1,2 mm überall, außer an den beabsichtigten Öffnungen (Schnuröse, Lippenschlitz, Bauchösen, Pins). Gemessen mit 16 000 Stichproben.
- Herzkurve: siehe Simulation oben.

## Offene Punkte
- Die echte Reibung im nassen Kanal ist unbekannt. Klemmt der Schlitten, die Feder kürzen bzw. weicher wählen oder den Kanal mit Silikonspray behandeln.
- Beim Auswerfen rutscht der Schlitten ebenfalls. Der Zustand nach dem Wurf ist also zufällig, der erste Twitch zeigt ihn an.
- Die Kurvenkanten sind kleine Druckdetails (0,3-mm-Rundungen). Die Druckqualität entscheidet über die Zuverlässigkeit, daher am besten 0,12 mm Schichthöhe und eine 0,25-mm-Düse.
- Neigungswinkel und Sinkrate sind berechnet, nicht gemessen.

## Ideen für Varianten
- **Dreitakt:** eine Kurve mit drei Rastpunkten (wie Zählwerk-Kurven), die vorn, Mitte und hinten durchschaltet.
- **Seitlicher Schlitten:** Die Schaltung verlagert das Gewicht quer. Dann gibt es abwechselnde Fluchten nach links und rechts, bei jedem Twitch genau gezählt.
- **Rassel-Quittung:** Der Anschlag hinten aus Messing macht jede Umschaltung hörbar.

*Lizenz: CC BY-SA 4.0*
