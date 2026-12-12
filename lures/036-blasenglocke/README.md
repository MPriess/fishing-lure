# 036 – Blasenglocke

![Vorschau: geschlossener, schlanker Lipless-Vibe-Körper](preview.png)
![Längsschnitt: nach unten offene Luftglocke mit Hals und Kamin, Stahl-Rasselkugel in der Luft, Wolfram im Kinn, Drahtdurchzug](mechanik.png)

## Konzept
Ein sinkender Lipless-Vibe, in dem eine **nach unten offene Luftglocke** sitzt, wie eine umgedrehte Flasche. Beim Eintauchen bleibt Luft darin gefangen. Das Wasser steht nur im engen **Hals**, der durch den Bauch nach außen führt.

Luftpolster und Wasserpfropfen im Hals bilden einen **wassergeladenen Helmholtz- bzw. Blasenresonator**: Die Luft wirkt als Feder, das Wasser im Hals als Masse. Eine Stahlkugel rollt *in der Luftglocke* und schlägt bei jedem Zupfer an die Wand. Die Glocke klingt danach als tiefer, dumpfer „Gong“ mit einigen 10 Hz direkt **ins Wasser** aus, nicht wie ein trockener Rasselklick.

Mit der Tiefe wird die Luft zusammengedrückt, und der Ton **steigt**: An der Oberfläche liegt er bei ≈53 Hz, in 3 m Tiefe bei ≈69 Hz und in 10 m Tiefe bei ≈107 Hz. Damit liegt er mitten im Empfindlichkeitsbereich der Seitenlinie.

## Was ist neu?
- **Kernidee:** Das Schallorgan ist eine *offene, wassergekoppelte Luftblase*. Ihre Eigenfrequenz kommt aus Luftsteifigkeit und Wasser-Halsmasse (Minnaert/Helmholtz), und die Rasselkugel regt sie mechanisch an. Eine abgeschlossene Rasselkammer im Plastik strahlt dagegen nur über die Wandkopplung ab.
- **Abgrenzung (Markt-Check):**
  - Luft-Köder wie [US4197667 „Bubbling fishing lure“](https://patents.google.com/patent/US4197667) und [US2871609](https://patents.google.com/patent/US2871609A/en) **lassen die Luft als Blasen entweichen**. Hier wird sie dagegen gehalten (Kamin) und als Resonator genutzt.
  - [US5497581](https://patents.google.com/patent/US5497581) und [US4744169](https://patents.google.com/patent/US4744169) nutzen **geschlossene** bzw. luftseitige Resonanzkammern.
  - [US4098017](https://patents.google.com/patent/US4098017) erzeugt Klang durch Wasserdurchströmung.
  - [US4805339](https://patents.google.com/patent/US4805339) nutzt einen elektrischen Wandler.
  - Im Handel fand ich keinen Köder mit tiefenabhängig steigender Tonhöhe.
- **Verworfen:**
  - Offene Glocke ohne Kamin: Die Kugel kann den Hals verschließen, und bei Schräglage entweicht Luft.
  - Hals seitlich: Die Luft geht schon bei leichter Krängung verloren.

## Physik in Zahlen
| Größe | Wert |
|---|---|
| Außenvolumen (Verdrängung) | 13,4 cm³ → 13,4 g Auftrieb |
| Druckteil PLA (100 %) | 11,7 cm³ ≈ 14,6 g |
| 2× Wolfram Ø6 (Kinn) + Stahl Ø6 (Rassel) + Draht | 4,1 g + 0,9 g + 0,5 g |
| Gesamt | **≈20 g, sinkend, ≈−6,6 g Abtrieb** |
| Luftglocke | ≈1,1 ml (20 × 6,4 × 11 mm) |
| Hals Ø4, Länge ≈11 mm, L_eff ≈14,4 mm | f = 1/2π·√(κ·p·A/(ρ·V·L_eff)) |
| Ton an der Oberfläche / 3 m / 10 m | ≈53 / 69 / 107 Hz (f ∝ p) |
| Hals Ø6 (Variante) | ≈76 Hz an der Oberfläche |
| Freie Blase gleichen Volumens (Minnaert) | ≈510 Hz, zum Vergleich: Der Hals senkt den Ton um fast 3 Oktaven |
| Luft hält bis | ≈60° Schräglage (Kamin 3 mm über dem Glockenboden) |

Schwerpunkt ≈(7,1 / −1,3) mm, Auftriebsmitte ≈(3,4 / 0) mm. Der Köder liegt damit stabil aufrecht und sinkt leicht kopflastig. Beim Zug läuft er dank Kinngewicht und Öse auf dem Rücken (Lipless-Vibe-Geometrie) mit hochfrequentem Wackeln.

## Steckbrief
| | |
|---|---|
| Kategorie | Lipless-Vibe, sinkend |
| Zielfisch | Barsch, Zander, Hecht, Döbel, Karpfenartige |
| Länge / Gewicht | ≈76 mm / ≈20 g |
| Laufverhalten | Wackelnder Vibe beim Zug. Jeder Zupfer oder Bodenkontakt schlägt die Glocke an, und der Ton steigt mit der Tiefe. |

## Druckeinstellungen
- PLA oder PETG, 0,2 mm Schichthöhe, 4 Perimeter, 100 % Infill (oder 40 % Gyroid, dann leichter)
- Beide Hälften flach auf der Schnittfläche drucken, **ohne Stützen**. Glocke und Hals sind als Halbkanäle offen zur Teilungsebene.
- Teile:
  - `stl/036-blasenglocke-right.stl`
  - `stl/036-blasenglocke-left.stl`

## Teile & Montage
1. Edelstahldraht Ø0,8–1,0 mm nach `wfront` biegen: Rückenöse für die Schnur bei x = 12, darunter die Bauchöse für den Drilling bzw. Einzelhaken. Den Schwanzdraht `wtail` mit Ankerschenkel biegen, Heckhaken am Schwanz. Beide Drähte in die Nut einer Hälfte legen.
2. Zwei Wolframkugeln Ø6 in die Kinnsitze legen.
3. Eine **Stahlkugel Ø6** in die Luftglocke legen. Sie muss frei rollen.
4. Fünf Pins aus 1,75-mm-Filament einsetzen. Die Hälften mit 2K-Epoxid verkleben. **Glocke und Hals dabei sauber halten:** kein Kleber an den Glockenrändern, sonst dämpft er den Klang.
5. Grundieren und lackieren, Halsöffnung freihalten. Haken immer über Sprengringe; ein Einzelhaken an der Bauchöse ist hängerärmer.
6. Funktionstest: Den Köder aufrecht ins Wasser tauchen (nicht kopfüber), dann sollte keine Blase aus dem Hals steigen. Den Köder im Eimer anzupfen und den dumpfen Ton mit einem Hydrofon oder einem Ohr am Eimerrand prüfen.

## Parameter
| Parameter | Bedeutung |
|---|---|
| `neck_d` | Halsdurchmesser: größer = höherer Ton (Ø4 → 53 Hz, Ø6 → 76 Hz) |
| `cav_x`, `cav_y`, `cav_z` | Glockengröße: größer = tieferer, lauterer Ton |
| `chim_h` | Kaminhöhe: höher = Luft hält bei mehr Schräglage, dafür kleineres Luftvolumen |
| `balls` | Kinngewichte (Lage, Durchmesser) |
| `prof` | Körperprofil |

**Geprüft:**
- Beide Hälften sind wasserdicht (watertight), gültige Volumenkörper und jeweils ein einziger Körper (5871 mm³).
- Wandstärke ≥1,2 mm überall außer an den beabsichtigten Öffnungen (Hals, Ösen, Pins). Gemessen mit 14 000 Stichproben auf den Innenflächen gegen die Außenhaut.
- Die Rasselkugel Ø6 passt in die 6,4 mm breite Glocke und kann den Kamin (Ø6) nicht verschließen.

## Offene Punkte
- Die Dämpfung des wassergeladenen Resonators ist unbekannt. Möglicherweise klingt er nur 2–5 Perioden nach (ein dumpfes „Tock“ statt eines Gongs). Das muss ein Hydrofon-Test zeigen.
- Beim Eintauchen kopfüber läuft die Glocke voll. Nach dem Absinken füllt sie sich nicht von selbst wieder. Abhilfe wäre ein Lufteinlass am Rücken mit Rückschlagklappe (Variante).
- Bei sehr großer Tiefe (>10 m) schrumpft die Luft auf unter die Hälfte. Wasser steigt dann über den Kamin, und die Kugel rollt teilweise im Wasser.
- Der Einfluss von Lackschichten auf den Hals ist noch nicht untersucht.

## Ideen für Varianten
- Zwei Glocken mit verschiedenen Hälsen erzeugen ein Intervall bzw. einen Schwebungston.
- Eine austauschbare Halsdüse (Ø3/4/6) als Einschraubteil dient als „Stimmschlüssel“.
- Mit einer Mini-Rückschlagklappe am Rücken (TPU) nachfüllbare Luft: Beim Hochziehen tritt Wasser aus, Luft strömt nach.

*Lizenz: CC BY-SA 4.0*
