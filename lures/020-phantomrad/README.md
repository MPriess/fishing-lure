# 020 – Phantomrad

![Vorschau](preview.png)

## Konzept
Ein Schlepp-Teaser, der 50–80 cm vor dem eigentlichen Köder läuft und aus einer **trägen Drehung ein schnelles, großes Flackern** macht. Er besteht aus zwei Käfigen:

- **Außenkäfig (Stator):** 8 gerade Stäbe. Er dreht sich nicht, weil ein Kiel mit Ballastkugel ihn aufrecht hält.
- **Innenkäfig (Rotor):** 7 Stäbe, leicht schraubig (10°) verdreht. Die Strömung durch den Käfig treibt ihn langsam an.

Von der Seite sieht ein Fisch durch beide Gitter hindurch:

- Wo die Stäbe beider Käfige **verzahnt** stehen, ist der Teaser dunkel und dicht.
- Wo sie **fluchten**, öffnet sich ein helles Fenster.

Weil die Stabzahlen um eins verschieden sind, gibt es genau **ein** großes dunkles Moiré-Band (Nonius-Prinzip). Dreht der Rotor mit ω, läuft dieses Band mit **7·ω gegen die Drehrichtung** um. Dreht sich der Rotor also gemächlich mit 0,7 U/s, wandert ein handbreiter Schatten etwa 5-mal pro Sekunde rückwärts um den Teaser. So viel Bewegung lässt sich ohne Elektronik, Spiegel oder hohe Drehzahl sonst kaum erzeugen.

## Was ist neu?
- **Kernidee:** Moiré bzw. Nonius-Übersetzung als Lockreiz. Zwei koaxiale Stabkäfige mit N und N−1 Stäben verwandeln eine langsame Rotordrehung in ein großes, schnell und **gegenläufig** umlaufendes Hell-Dunkel-Band. Die Drehzahl wird optisch vervielfacht, ohne dass etwas schneller dreht.
- **Abgrenzung:**
  - Flasher, Dodger und Spinnerblätter blitzen durch Spiegelreflexe. Ihre Frequenz ist an die Drehzahl gebunden.
  - Elektronische Lockgeräte blinken mit Lampen (z. B. US 5,003,719, US 3,213,562).
  - Der Jalousiefisch (007) zeigt eine vom Rollwinkel abhängige Silhouette mit nur *einem* Lamellenwerk. Beim Phantomrad entsteht die Bewegung erst aus der Überlagerung zweier unterschiedlich geteilter Gitter mit Relativdrehung.
  - In der Recherche fand sich kein Köder oder Teaser mit zwei koaxialen Gittern und Moiré-Effekt.
- **Recherche:**
  - „moiré pattern fishing lure two gratings parallax“: nur Optik-Literatur, z. B. [Moiré-Effekt (Wikipedia)](https://wikipedia.com/wiki/Moire) und [SPIE: Moiré effect in displays – a tutorial](https://spiedigitallibrary.org/journals/optical-engineering/volume-57/issue-3/030803/Moir%c3%a9-effect-in-displays-a-tutorial/10.1117/1.OE.57.3.030803.full);
  - „fishing attractor two coaxial slotted discs … flicker“: nur Lichtköder mit Elektronik, z. B. [US 5,003,719](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/5003719) und [US 3,213,562](https://patents.google.com/patent/US3213562A/en), sowie der rotierende Reflektor [US 4,501,086](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/4501086).
- **Verworfen in dieser Runde:**
  - Jig mit Ratschenruder, das bei jedem Ruck die Seite wechselt: [US 6,122,854](https://patents.google.com/patent/US6122854) verstellt das Ruder bereits per Ruck. Ähnlich [US 2,708,804](https://patents.google.com/patent/US2708804).
  - Snap-Dome-Klicker: Klickende Körperteile gibt es schon, z. B. [US 6,233,864](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/6233864) und [US 4,203,246](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/4203246).
  - Hornhecht-Fadenfalle: Hakenlose Seidenköder gibt es schon.

## Physik in Zahlen
**Moiré:** Für die Bandgeschwindigkeit gilt Ω = (N1·ω1 − N2·ω2)/(N1 − N2). Mit N1 = 8 (Stator, ω1 = 0) und N2 = 7 ergibt sich Ω = −7·ω2. Es gibt genau **1** Band, weil |N1 − N2| = 1.

**Rotordrehzahl (Schätzung):**

- Annahmen: Durchströmung im Käfig etwa die halbe Schleppgeschwindigkeit, 60 % Schlupf, mittlerer Radius 11,3 mm.
- Damit gilt n ≈ 0,5·U·tan(α)·0,6 / (2π·r).

| Schlepptempo | Schraubwinkel 10° (Standard) | Band | 15° | Band |
|---|---|---|---|---|
| 0,6 m/s | 0,45 U/s | **3 Hz** | 0,7 U/s | 5 Hz |
| 1,0 m/s | 0,75 U/s | **5 Hz** | 1,1 U/s | 8 Hz |
| 1,4 m/s | 1,0 U/s | **7 Hz** | 1,6 U/s | 11 Hz |

Damit liegt das Band deutlich unter der Flimmerverschmelzung der meisten Raubfische (≈ 20–60 Hz). Es ist also als Bewegung sichtbar und nicht nur als graues Flimmern. Der Rotor selbst dreht so langsam, dass er kaum Drall in die Schnur bringt. Trotzdem gehört ein Wirbel davor.

**Gewicht und Auftrieb:**

| | Wert |
|---|---|
| PLA (Stator, Deckel, Rotor) | 18,1 g |
| Stahlkugel Ø8 im Kiel | 2,1 g |
| Gesamt | ≈ 20 g |
| Abtrieb | **≈ +5 g** |

Der Schwerpunkt liegt ≈ 9 mm unter der Achse und richtet den Stator auf. Gegen das Reibmoment des Rotors (Glasperlen-Lager) reicht das gut.

## Steckbrief
| | |
|---|---|
| Kategorie | Teaser/Flasher (Schlepp-Vorläufer) |
| Zielfisch | Meerforelle, Makrele, Hecht, Zander (Schleppen) |
| Maße | Ø30 × 66 mm, Kiel 15 mm |
| Gewicht | ≈ 20 g, langsam sinkend |
| Aktionsprinzip | Moiré/Nonius: Rotor mit 7 Stäben in einem Stator mit 8 Stäben, das Band läuft 7× schneller und gegenläufig |
| Einsatz | 50–80 cm vor einem Wobbler, Gummifisch oder Blinker, Schlepptempo 0,6–1,5 m/s |

## Druckeinstellungen
- **Material:** PLA oder PETG in **Schwarz oder Dunkelgrau**. Hoher Kontrast der Stäbe gegen das Restlicht ergibt das kräftigste Moiré. Alternativ der Stator weiß und der Rotor schwarz.
- **Stator:** stehend drucken, vordere Speichenscheibe aufs Bett. Stäbe und Kiel stehen senkrecht. Ohne Stützen. 0,2 mm Schicht, 3 Perimeter.
- **Rotor:** stehend drucken, Speichenscheibe aufs Bett. Die oberen Speichen werden auf ≈ 9 mm frei überbrückt. Die Schrägstäbe neigen sich höchstens 10°.
- **Deckel:** flach drucken.

## Teile & Montage
| Datei | Material | Anzahl |
|---|---|---|
| `stl/020-phantomrad-stator.stl` | PLA/PETG | 1 |
| `stl/020-phantomrad-cap.stl` | PLA/PETG | 1 |
| `stl/020-phantomrad-rotor.stl` | PLA/PETG | 1 |

Zusätzlich nötig:

- Edelstahldraht Ø1,0 mm (≈ 100 mm);
- 2 Glasperlen Ø3 mm (Lager);
- 1 Stahlkugel Ø8 mm;
- 3 Stücke 1,75-mm-Filament als Passstifte;
- 2 Wirbel;
- Epoxid.

Montage:

1. Die Stahlkugel seitlich in die Kieltasche drücken und die Öffnung mit Epoxid verschließen.
2. In den Draht vorn eine Öse biegen und ihn durch die Stator-Nabe fädeln. Dann die Glasperle aufschieben, den Rotor (mit der Speichenscheibe voran) einsetzen und die zweite Glasperle aufschieben.
3. Den Deckel mit den Passstiften aufsetzen und verkleben. Der Kiel des Deckels muss mit dem Kiel des Stators fluchten.
4. Hinten die zweite Öse biegen und mit einem Wirbel das Vorfach zum Köder anbringen. Vorne ebenfalls einen Wirbel setzen.
5. **Test:** Den Teaser im Bach oder am Steg ins strömende Wasser halten. Der Rotor muss frei anlaufen. Das dunkle Band läuft sichtbar *entgegen* der Rotordrehung.

## Parameter
| Parameter | Bedeutung | Standard |
|---|---|---|
| `N1`, `N2` | Stabzahl Stator/Rotor. Bänder = \|N1−N2\|; Übersetzung = N2/(N1−N2) | 8 / 7 |
| `helix` | Schraubwinkel der Rotorstäbe (Drehzahl ∝ tan) | 10° |
| `s_duty`, `r_duty` | Stabanteil am Umfang (0,5 = stärkster Kontrast) | 0,5 |
| `s_ro`, `r_ro`, `s_t`, `r_t` | Radien und Stabdicken | 15 / 12 / 1,6 / 1,4 mm |
| `L`, `r_len` | Länge Stator/Rotor | 66 / 52 mm |
| `keel_h`, `bulb_d`, `ball_d` | Kiel mit Ballast | 11 / 11 / 8 mm |

- Mit `N2 = N1 + 1` läuft das Band **mit** der Rotordrehung statt dagegen.
- Mit `N2 = N1 − 2` gibt es zwei Bänder bei halber Übersetzung.

**Geprüft:**

- Alle STLs sind wasserdicht und bestehen aus je einem Körper.
- Radialspalt Rotor–Stator 1,4 mm; axialer Platz für die Perlen 3 mm je Seite.
- Wand an der Kieltasche 1,35 mm.

## Ideen für Varianten
- Statt Stäben Punktraster (2D-Moiré): Es entstehen wandernde „Augenflecken“.
- Rotor und Stator mit kleinen Stabzahlen als Kopf eines Gummifischs (Moiré-Kopf).

*Lizenz: CC BY-SA 4.0*
