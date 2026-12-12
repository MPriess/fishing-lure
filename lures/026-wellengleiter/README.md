# 026 – Wellengleiter

![Vorschau](preview.png)
![Mechanik: Flügel beim Heben (orange, −25°) und beim Sinken (blau, +25°)](mechanik.png)

## Konzept
Ein Fischköder mit einem **frei kippenden Flügelpaar**, der **reine Auf-und-ab-Bewegung in Vorwärtsschwimmen umsetzt**. Das Prinzip stammt vom *Wave Glider*, einer wellengetriebenen Meeresdrohne: Ein Schwimmkörper an der Oberfläche zieht an einem Seil einen Unterwasser-Gleiter mit Federflügeln. Für Angelköder habe ich das nicht gefunden.

1. **Flügelwelle:** Beide Flügel sitzen auf einer gemeinsamen Welle Ø4 quer durch den Körper und kippen frei. Eine Nase auf der Welle läuft in einer Tasche und begrenzt den Winkel auf **±25°**.
2. **Heben:** Der Köder wird hochgezogen, das Wasser strömt relativ von oben. Die Flügel stellen sich auf den Anschlag, die Hinterkante zeigt nach unten.
3. **Sinken:** Der Köder fällt, das Wasser strömt von unten. Die Flügel schlagen auf den anderen Anschlag.
4. In **beiden Phasen** stehen die Flügel schräg und lenken Wasser nach hinten ab. Es entsteht **Vortrieb nach vorn**, beim Heben wie beim Fallen.

**Zwei Einsatzarten:**

- **Unter einer Pose in Wellen (Meer, Bodden, windiger See):** Die Pose hebt und senkt den Köder mit jeder Welle. Der Köder **schwimmt selbstständig vom Angler weg** und hält die Schnur gespannt, wie ein Sideplaner ohne Bootsfahrt. Er durchsucht ruhig eine Bahn in konstanter Tiefe.
- **An der Rute (Vertikal/Faulenzer):** Jedes Anheben und jedes Absinken lässt ihn ein Stück **vorwärts gleiten**. Ein normaler Jig fällt dagegen senkrecht zurück. Vom Boot oder der Mole aus „wandert“ der Köder so weg und deckt Fläche ab.

## Was ist neu?
- **Kernidee:** Wellen- bzw. hubgetriebener Vortrieb durch passiv kippende, anschlagbegrenzte Flügel an einem Köder. Dazu kommt die Montage Pose + Gleiter, die bei Wellengang ohne Einholen selbst schwimmt und die Schnur gespannt hält.
- **Abgrenzung:**
  - Der Wave Glider (z. B. [US 8,764,498](https://patents.google.com/patent/US8764498B2/en), Liquid Robotics) ist ein Meeresfahrzeug, kein Köder.
  - [US 5,197,221](https://patents.google.com/patent/US5197221A/en), der „vertically oscillating fishing lure“, hat einen *festen* Flügel und erzeugt eine Sinusbahn beim Einholen. Er hat keine kippenden Flügel und keinen Vortrieb aus Hubbewegung.
  - Gleitende Eisangel-Jigs (Balance-Jigs) schwingen durch einen festen Schwanz im Kreis und kehren zurück. Sie haben keinen gerichteten Vortrieb in beiden Hubphasen.
  - Sideplaner und Scherbretter brauchen Bootsfahrt oder Strömung.
- **Recherche:**
  - „fishing lure wave glider principle spring loaded hinged wings“: nur Wave-Glider-Patente und US 5,197,221.
- **Verworfen in dieser Runde:**
  - Helmholtz-Popper: Resonanzkammern in Ködern gibt es schon ([US 5,497,581](https://patents.google.com/patent/US5497581), [US 5,926,995](https://patents.google.com/patent/US5926995)).
  - Blasen-Pumpköder mit Luftnachfüllung: [US 4,197,667](https://patents.google.com/patent/US4197667), [US 10,897,883](https://patents.google.com/patent/US10897883), [US 2,871,609](https://patents.google.com/patent/US2871609A/en).
  - Luftschuppen (Taschen halten Luftbläschen als Spiegel): Lufthaltende Taschen gibt es schon (Softbait-Patent, siehe [US 6,115,956](https://patents.google.com/patent/US6115956) und Verwandte).
  - Polarisations-Muster: [US 3,631,625](https://insight.rpxcorp.com/pat/US3631625A) (doppelbrechender Film zwischen Polfiltern).

## Physik in Zahlen
**Flügel:** 2 × 30 mm Spannweite außen, Sehne 20 → 15 mm, zusammen **10,5 cm²**. Achse bei 30 % der Sehne, damit sich der Flügel wie eine Wetterfahne auf den Anschlag stellt.

**Wellen-Einsatz (Schätzung):**

- Welle 30 cm hoch, 3 s Periode. Die Pose bewegt sich vertikal mit bis ≈ 0,3 m/s.
- Beim Wave Glider liegt die Vorwärtsgeschwindigkeit bei etwa 30–50 % der vertikalen Geschwindigkeit. Für den Köder ergibt das **≈ 0,1 m/s (6 m/min)**.
- Die Flügelkraft bei 0,3 m/s und Anstellwinkel ~25° liegt bei ≈ 20–40 mN. Das reicht, um Pose und Köder zu ziehen. Die Geschwindigkeit begrenzen der Posen- und Schnurwiderstand.

**Rute (Schätzung):** Ein 30-cm-Hub bringt ≈ 10–15 cm Vortrieb, ebenso jeder Fall. Der Köder „treppt“ in einer Sägezahnbahn vorwärts.

**Gewicht, Schwerpunkt, Lage:**

| | |
|---|---|
| PLA-Hälften (100 % Infill) | 22,1 g |
| PETG-Flügel | 3,3 g |
| 3 Stahlkugeln (2 × Ø8, 1 × Ø6) | 5,0 g |
| Draht + Drilling Gr. 6 | 1,0 g |
| **Gesamt** | **≈ 31 g** |
| Verdrängung | 21,6 ml, also **≈ 10 g Abtrieb** |

- Der Schwerpunkt liegt bei x = 7,8 mm, 1,1 mm unter der Mittellinie. Er sitzt knapp unter und hinter der Rückenöse (x = 10), sodass der Köder an der Leine fast waagerecht hängt.
- Der Abtrieb ist nötig, damit das Seil zur Pose auch beim Absinken gespannt bleibt. Der Wave Glider braucht das ebenso.

## Steckbrief
| | |
|---|---|
| Kategorie | Posen-Gleiter / Vertikalköder (wellengetrieben) |
| Zielfisch | Makrele, Hornhecht, Wolfsbarsch, Dorsch; im See Hecht und Zander unter der Pose |
| Länge | 92 mm, Spannweite 86 mm |
| Gewicht | ≈ 31 g (sinkend) |
| Aktionsprinzip | Wave-Glider-Prinzip: anschlagbegrenzt frei kippende Flügel setzen Heben UND Sinken in Vortrieb um |
| Führung | Unter einer Pose (≥ 15 g Tragkraft, Vorfach 0,5–3 m) im Wellengang treiben lassen und nur Schnur geben. Oder an der Rute langsam heben und fallen lassen. |

## Druckeinstellungen
- **Hälften:** PLA, mit der Teilungsfläche aufs Bett, ohne Stützen, 0,2 mm Schicht, 100 % Infill (Gewicht!).
- **Flügel:** PETG (zäh), flach gedruckt, ohne Stützen. Die Welle hat eine flache Unterseite auf dem Bett, die Anschlagnase zeigt nach oben. 4 Wände.

## Teile & Montage
| Datei | Material | Anzahl |
|---|---|---|
| `stl/026-wellengleiter-right.stl` | PLA | 1 |
| `stl/026-wellengleiter-left.stl` | PLA | 1 |
| `stl/026-wellengleiter-wing.stl` | PETG | 1 |

Zusätzlich nötig:

- Stahlkugeln 2 × Ø8 und 1 × Ø6;
- Edelstahldraht Ø1,2 mm (≈ 60 mm);
- 4 Stücke 1,75-mm-Filament als Passstifte;
- Drilling Gr. 6 mit Sprengring;
- 2 Augen Ø3,5;
- Epoxid.

Montage:

1. Draht senkrecht einlegen. Oben eine Rückenöse für Vorfach bzw. Schnur biegen, unten eine Bauchöse für den Drilling.
2. Kugeln in die Taschen legen und den Flügel mit der Welle in die Bohrung der rechten Hälfte setzen. Die Nase gehört in die Anschlagtasche.
3. Stifte stecken und die linke Hälfte aufkleben. **Kein Epoxid an Welle und Tasche.** Danach muss der Flügel frei zwischen den Anschlägen klappen.
4. **Test:** Den Köder an der Rückenöse im Wasser auf und ab bewegen. Er muss bei jeder Richtung nach vorn wandern.

## Parameter
| Parameter | Bedeutung | Standard |
|---|---|---|
| `stop` | Sweep der Anschlagtasche. Mit Spiel ist der Anschlag ≈ stop + 3° (größer = mehr Schub bei großen Wellen, kleiner = schneller bei kleinen) | 22 (≈ ±25°) |
| `c_front`, `c_rear`, `c_tip` | Sehne vor / hinter der Achse, Spitzensehne | 6 / 14 / 15 mm |
| `tip_y` | halbe Spannweite | 40 mm |
| `balls` | Ballast (Lage und Abtrieb) | 2 × Ø8 + Ø6 |
| `wire_x` | Lage der Rückenöse (über den Schwerpunkt legen) | 10 mm |

**Geprüft:**

- Alle drei STLs sind wasserdicht und bestehen aus je einem Körper.
- Wände ≥ 1,0 mm, Kugeltaschen ≥ 1,6 mm.
- Die Flügel kollidieren bei ±25° nicht mit dem Körper. Die Nase trifft erst ab ≈ ±28° auf die Tasche.

## Ideen für Varianten
- Eigene Gleiter-Pose mit Kiel, die sich im Wind ausrichtet und die Richtung vorgibt.
- Federsteg aus TPU statt fester Anschläge, so wie die echten Wave-Glider-Flügel federn.
- Leichte Flachwasser-Version mit Hohlkörper für Rapfen und Hornhecht direkt unter der Oberfläche.

*Lizenz: CC BY-SA 4.0*
