# 018 – Drohkrebs

![Vorschau](preview.png)

## Konzept
Ein Grund-Krebs, dessen Scheren als **umgekehrte Fahne** (*inverted flag*) arbeiten. Jede Schere ist eine dünne TPU-Platte. Sie ist **hinten** im Körper eingespannt, ihr **freies Ende zeigt gegen die Strömung**.

Physikalisch hat so eine Platte drei Zustände:

1. **Zu langsam:** Sie bleibt gerade.
2. **Im Tempo-Fenster:** Sie verliert ihre Stabilität (Divergenz) und schlägt **selbsterregt mit großer Amplitude** auf und ab.
3. **Zu schnell:** Sie klappt ganz weg und bleibt dort liegen.

Ein Krebs droht einem Räuber mit erhobenen, schlagenden Scheren. Genau diese Drohgebärde entsteht hier nur, wenn der Köder **kopfvoran im richtigen Tempo** gezogen wird.

Rückwärts gezogen (die natürliche Fluchtrichtung eines Krebses) sind die Scheren normale Schleppfahnen. Sie liegen dann ruhig an. Ein einziger Köder hat damit zwei klar getrennte Laufbilder:

- **Kopfvoran im Fenster:** Drohen.
- **Rückwärts oder langsam:** Flucht bzw. Verharren.

## Was ist neu?
- **Kernidee:** Die Scheren nutzen die Flatter-Instabilität der umgekehrten Fahne, die bisher nur aus der Strömungsforschung bekannt ist. Daraus folgt:
  - Die Bewegung beginnt erst **oberhalb einer Schwellgeschwindigkeit** und endet oberhalb einer zweiten.
  - Sie tritt nur **in einer Zugrichtung** auf.
  - Die **Plattendicke** verschiebt das Fenster: Die Scheren sind steckbar und in 0,4 / 0,5 / 0,6 mm tauschbar.
- **Abgrenzung:**
  - Bei Krebs-Softbaits mit „Action-Claws“ und bei US 6,393,755 bewegen sich die Scheren über Anströmflächen bzw. Öffnungen. Das ist ein passives Wackeln, das mit dem Tempo stetig zunimmt.
  - US 6,032,400 hat ebenfalls flexible Arme, die der Strömung einfach folgen.
  - US 5,456,039 hat einen Mittelteil, der ab einer Geschwindigkeit einmal umklappt. Das ist ein statischer Zustandswechsel, keine Schwingung.
  - Keines dieser Beispiele nutzt eine eingespannte Platte mit freiem Vorderende und ihr Flatterfenster.
- **Recherche:**
  - [US 6,393,755 – Fishing lure (Krebs, Scheren über Öffnungen bewegt)](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/6393755)
  - [US 6,032,400 – Fishing lure assembly (flexible Arme)](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/6032400)
  - [US 5,456,039 – Fishing lure (Klappen ab Grenzgeschwindigkeit)](https://patents.google.com/patent/US5456039)
  - [US 8,793,924 – Crawfish fishing lure](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/8793924)
  - Physik: [Kim, Cossé, Huertas Cerdeira & Gharib (2013), *Flapping dynamics of an inverted flag*, JFM 736 R1](https://resolver.caltech.edu/CaltechAUTHORS:20131216-092317508) und [Sader et al. (2016), *Large-amplitude flapping of an inverted flag … a vortex-induced vibration*](https://www.cambridge.org/core/journals/journal-of-fluid-mechanics/article/largeamplitude-flapping-of-an-inverted-flag-in-a-uniform-steady-flow-a-vortexinduced-vibration/388AEE925ABB33381CEE0157F32737DF)
  - Die Suche nach „inverted flag“ zusammen mit Köder, Lure, Flatter oder Krebs ergab keinen Köder dieser Art.
- **Verworfen in dieser Runde:**
  - Fluoreszenz-Kantenleuchter (US 4,700,504 u. a.)
  - galvanischer Welsköder (US 4,970,808 u. a.)
  - Gleitpilker (US 5,732,502 u. a.)
  - Bimetall-Lippe (US 3,973,349 u. a.)
  - Strömungspfeife (US 4,453,335 u. a.)

## Physik in Zahlen
Die Steifigkeitszahl lautet K = E·I / (ρ·U²·L³), mit I = t³/12 pro Breite. Annahmen:

- TPU 95A mit E ≈ 26 MPa;
- freie Scherenlänge L = 18 mm;
- Wasser, ρ = 1000 kg/m³.

Nach Kim et al. flattert die Platte grob im Bereich 0,1 ≲ K ≲ 0,3:

| Schere | Dicke | Flattern ab (K≈0,3) | gerade bis darunter / weggeklappt über (K≈0,1) | Einsatz |
|---|---|---|---|---|
| `claw04` | 0,4 mm | ≈ 0,28 m/s | ≈ 0,49 m/s | langsames Schleifen, Faulenzen |
| `claw05` | 0,5 mm | ≈ 0,39 m/s | ≈ 0,68 m/s | Standard |
| `claw06` | 0,6 mm | ≈ 0,52 m/s | ≈ 0,90 m/s | Strömung, schnelles Jiggen |

- Die Geschwindigkeit geht mit t^1,5 ein. Schon 0,1 mm verschiebt das Fenster also um rund 30 %.
- Mit TPU 85A (E ≈ 10 MPa) liegt das Fenster um den Faktor ≈ 0,6 niedriger.
- Bei Re ≈ 5 000–15 000 (bezogen auf L) liegen wir im Bereich der Messungen.
- Die Schlagfrequenz liegt nach Kim et al. bei Strouhal St ≈ 0,1–0,2, also bei f ≈ St·U / A. Bei 15 mm Amplitude sind das ungefähr **2–5 Hz**. Das ist ein langsames, deutlich sichtbares Drohen, kein Vibrieren.

Gewicht und Auftrieb:

| | Wert |
|---|---|
| Körper PLA | 5 680 mm³ → 7,0 g |
| 2 Stahlkugeln Ø4,5 | 0,75 g |
| 2 Scheren TPU | ≈ 0,4 g |
| Gesamt | ≈ 8,2 g |
| Verdrängung | ≈ 6,0 ml |
| Abtrieb im Wasser | **≈ +2,2 g** (ohne Haken) |

Der Köder sinkt also langsam und liegt auf dem flachen Bauch stabil am Grund. Die Kugeln sitzen in Kopf und Brust, deshalb neigt sich der Köder kopflastig nach vorn wie ein fressender Krebs.

## Steckbrief
| | |
|---|---|
| Kategorie | Krebs (Grundköder) |
| Zielfisch | Barsch, Rapfen, Döbel, Schwarzbarsch, Aal (nachts) |
| Länge | 73 mm Körper + 18 mm Scheren ≈ 95 mm |
| Gewicht | ≈ 8,2 g (+ Haken) |
| Aktionsprinzip | umgekehrte Fahne: selbsterregtes Flattern nur im Tempo-Fenster und nur kopfvoran |
| Führung | kopfvoran zupfen/schleifen = Drohen; rückwärts = ruhige Flucht |

## Druckeinstellungen
- **Körperhälften (PLA/PETG):**
  - 0,2 mm Schicht, 3 Perimeter, 20 % Infill;
  - mit der Teilungsfläche aufs Bett, ohne Stützen.
- **Scheren (TPU 95A, bei Bedarf 85A):**
  - 0,1 mm Schicht, also 4 / 5 / 6 Lagen;
  - flach aufs Bett, 100 % Infill;
  - langsam drucken (≤ 20 mm/s);
  - Steckfuß 2,4 mm dick.
  - Wichtig: Die Plattendicke bestimmt das Fenster. Nach dem Druck mit dem Messschieber prüfen. Weicht sie ±0,05 mm ab, verschiebt sich das Fenster um rund 10 %.

## Teile & Montage
| Datei | Material | Anzahl |
|---|---|---|
| `stl/018-drohkrebs-right.stl` | PLA/PETG | 1 |
| `stl/018-drohkrebs-left.stl` | PLA/PETG | 1 |
| `stl/018-drohkrebs-claw04.stl` / `claw05` / `claw06` | TPU | je 2 (ein Satz pro Fenster) |

Zusätzlich nötig:

- Edelstahldraht Ø1,0–1,2 mm (ca. 80 mm);
- 2 Stahlkugeln Ø4,5 mm (BB);
- 3 Stück 1,75-mm-Filament als Passstifte;
- 0,6-mm-Monofil als Fühler (2 × 40 mm);
- Haken: Einzelhaken Gr. 4–1 oder ein kleiner Drilling.

Montage:

1. Draht biegen:
   - vorn eine Zugöse;
   - die gerade Strecke in den Kanal der Teilungsebene legen;
   - am Knick (x = −38) schräg nach unten führen;
   - unter dem Schwanzansatz die Hakenöse biegen.
2. Kugeln in die Kammern legen, Passstifte stecken.
3. Die Hälften verkleben, mit Epoxid oder 2K-PU.
4. Die Fühler in die Bohrungen kleben.
5. Die Scheren von vorn in die Schlitze stecken. Der Wasserdruck schiebt sie hinein. Für den Dauereinsatz einen Tropfen Sekundenkleber auf den Fuß geben. Zum Tauschen lieber nur klemmen.

**Test am Ufer:**

- Den Köder kopfvoran im Flachwasser vor sich herziehen und dabei das Tempo steigern.
- Gesucht ist der Punkt, an dem die Scheren plötzlich zu schlagen beginnen.
- Rückwärts gezogen müssen sie ruhig bleiben.

## Parameter
| Parameter | Bedeutung | Standard |
|---|---|---|
| `claw_L`, `claw_W` | freie Scherenlänge/-breite (Fenster ∝ L^-1,5) | 18 / 14 mm |
| `claw(h)` | Plattendicke | 0,4 / 0,5 / 0,6 |
| `tab_L`, `tab_W`, `tab_T` | Steckfuß | 5 / 6 / 2,4 mm |
| `slot_w`, `slot_t`, `slot_d` | Schlitz im Armblock | 6,2 / 2,6 / 5,2 mm |
| `arm_y`, `arm_z` | Lage der Armblöcke | 8,8 / 1,6 mm |
| `ball_d`, `balls`, `ball_z` | Ballast | 4,5 mm, x = −5,5 / −14 |
| `wire_z`, `wire_bend` | Drahtführung | −1,0 / −38 mm |
| `prof`, `belly_z` | Körperprofil, flacher Bauch | – |

Geprüft:

- Alle STLs sind wasserdicht und bestehen aus je einem Körper.
- Minimale Wandstärken:
  - Kugelkammern 1,55 mm;
  - Passstifte 1,19 mm;
  - Drahtkanal 1,39 mm;
  - Scherenschlitz 1,0 mm.

*Lizenz: CC BY-SA 4.0*
