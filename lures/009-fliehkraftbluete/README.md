# 009 – Fliehkraftblüte

![Vorschau](preview.png)
*Links: langsam eingeholt (geschlossen). Rechts: schnell eingeholt (offen, ca. 60–70°).*

## Konzept
Ein Spinner, dessen Rotor seine **Größe mit dem Einholtempo ändert**, wie ein Fliehkraftregler. Der Rotor aus TPU besteht aus einer Nabe mit vier kleinen Antriebsflügeln und vier **Blütenblättern an weichen Biegegelenken**. In jeder Blattspitze sitzt eine 4-mm-Stahlkugel.
- **Langsam:** Der Rotor dreht gemächlich, die Gelenkfedern halten die Blätter fast an der Achse. Der Köder ist schlank, der Druck klein und das Blitzen dezent, passend für kalte, träge Fische.
- **Schnell:** Mit steigender Drehzahl schleudert die Fliehkraft die beschwerten Spitzen nach außen. Die Blüte öffnet sich zu einer großen, blitzenden Scheibe mit kräftigem Druck. Der Strömungswiderstand begrenzt dabei die Öffnung und wirkt wie eine Dämpfung.

Der Angler regelt so **mit einem einzigen Köder** stufenlos zwischen „Finesse“ und „Krawall“, nur über das Kurbeltempo. Jede Temposchwankung, etwa beim Stop-and-go, lässt die Blüte sichtbar „atmen“.

## Was ist neu?
- **Kernidee:** Ein Rotor, dessen Durchmesser sich durch die Fliehkraft *passiv und stufenlos mit der Drehzahl* verändert. Eine Feder legt dabei die Einsatzschwelle fest, beschwerte Blattspitzen liefern das Moment.
- **Abgrenzung:**
  - *Spinnerblätter* haben einen festen Durchmesser; der Anstellwinkel lässt sich höchstens von Hand verstellen (US4800669).
  - *Rotierende Spreizer* zum Schleppen (US2930159, US4998374) haben feste Arme; ihre Drehzahl hängt von verstellbaren Flügeln ab.
  - *Starre oder klappende Schirmköder* (siehe Köder 004) reagieren auf die Strömungsrichtung und nicht auf die Drehzahl.
- **Recherche (11.12.2026):**
  - Gesucht wurde nach „fishing lure centrifugal governor arms spread out with rotation speed hinged flaps spinner“: kein Fliehkraft-Mechanismus, nur feste Spreizer und Blätter.
  - Verworfen wurde eine fluidische Diode (Tesla-Ventil). Sie wurde zwar in keinem Köder gefunden, aber es gibt einen nahen Verwandten (US4102075, ein Köder mit Fluidik-Verstärker). Außerdem wäre ihr Effekt bei Ködergröße klein.

## Physik: Öffnungswinkel über dem Tempo
Das Modell setzt drei Momente am Biegegelenk ins Gleichgewicht:
- **Fliehkraftmoment:** m·ω²·(R₀ + l·sin θ)·l·cos θ
- **Strömungsmoment:** ½·ρ·v²·c_w·A·sin θ·l_c (wirkt schließend)
- **Federmoment:** k·(θ − θ₀)

Getroffene Annahmen:
- 50 mm Weg pro Rotorumdrehung, θ₀ = 12° Ruhewinkel
- Gelenk 0,6 × 3 × 4 mm aus TPU 95A (E ≈ 26 MPa)
- Kugel 4 mm (0,26 g), Hebel l = 17 mm, Blattfläche 80 mm²

| Einholtempo | 0,2 m/s | 0,3 | 0,4 | 0,5 | 0,7 | 1,0 m/s |
|---|---|---|---|---|---|---|
| Öffnungswinkel | 14° | 18° | 24° | 33° | 47° | 58° |
| Wirk-Ø der Blüte (ca.) | 19 mm | 22 mm | 26 mm | 31 mm | 37 mm | 41 mm |

Mit Kugeln Ø 3 mm würde der Rotor kaum öffnen (max. 28° bei 1 m/s). Mit TPU 85A öffnet er früher: 40° schon bei 0,4 m/s. Abgestimmt wird über `hinge_t`, `hinge_len`, `ball_d` und das Filament.

## Steckbrief
| | |
|---|---|
| Kategorie | Spinner (Rotor mit variablem Durchmesser) |
| Zielfisch | Forelle, Barsch, Döbel, Rapfen; größer skaliert auch Hecht |
| Rotor | Ø 19 mm geschlossen, bis ca. 41 mm offen, Länge 30 mm |
| Gewicht | Rotor 1,3 g + Kugeln 1,05 g + Messing-Spinnerkörper 4 g + Draht und Haken ≈ 7 g |
| Verhalten | **sinkend** (Messingkörper), Lauftiefe über das Tempo steuerbar |
| Gewässer / Technik | Gleichmäßig einholen, Tempowechsel und Stop-and-go; Bach, Fluss, See |

Physik-Check: Der Rotor ist wasserdicht, ein sauberes Volumen und ein zusammenhängender Körper (trimesh).

## Druckeinstellungen
- **Rotor** `stl/009-fliehkraftbluete-rotor.stl` in **TPU 95A**, alternativ 85A für ein früheres Öffnen.
- Lage: **Nabe unten auf dem Bett**, die Blätter stehen fast senkrecht (12°). Ohne Stützen.
- Die Antriebsflügel sind 35° geneigte Platten; die kleinen Spitzen-Naben haben nur ca. 2 mm Überstand. Bei TPU 20 mm/s drucken und gut kühlen.
- Linienbreite 0,6 mm, damit das 0,6-mm-Gelenk als **eine** saubere Linie gedruckt wird; 100 % Füllung.

## Teile & Montage
**Stückliste:**
- 1 gedruckter Rotor
- 4 Stahlkugeln Ø 4 mm
- 1 Messing-Spinnerkörper oder Messingperle 4–6 g (Zukaufteil, bleifrei)
- 2 Glasperlen Ø 3 mm
- 9 cm Edelstahldraht Ø 0,8 mm
- 1 Sprengring Gr. 1
- 1 Einzelhaken Gr. 8 oder Drilling Gr. 10, schonhakig
- Sekundenkleber für TPU

**Montage:**
1. In jede Blattspitze eine Stahlkugel drücken und mit einem Tropfen Kleber sichern. Alle vier Spitzen müssen gleich schwer sein, sonst eiert der Rotor.
2. Eine Schnuröse biegen, dann auffädeln: Messingkörper, Glasperle, **Rotor (Nabe und Antriebsflügel nach vorn, Blätter nach hinten)**, Glasperle.
3. Die Hakenöse biegen und den Haken einhängen.
4. Prüfen: Den Rotor zwischen den Fingern anschnippen. Er muss frei laufen, und die Blätter müssen sich sichtbar etwas spreizen.
5. Mit einem kleinen Wirbel vor dem Köder fischen, gegen Schnurdrall.

## Parameter zum Anpassen
| Variable | Wirkung |
|---|---|
| `hinge_t`, `hinge_len` | Federhärte: dünner oder länger öffnet früher (Einsatzschwelle) |
| `ball_d` | Spitzenmasse: schwerer öffnet weiter |
| `petal_len`, `petal_w` | Größe der Blüte; mehr Fläche heißt mehr Dämpfung |
| `vane_pitch`, `vane_len` | Drehzahl pro Meter Einholweg |
| `rest_ang` | Ruhewinkel (= Druckwinkel) |

## Ideen für Varianten
- Blätter mit eingeklebter Reflexfolie oder aus fluoreszierendem TPU, damit sich die blitzende Fläche beim Öffnen vervielfacht.
- Zwei Blüten gegenläufig auf einer Achse für einen drallfreien Lauf.
- Eine große Hecht-Version (Rotor Ø 35 mm geschlossen) vor einem Gummifisch-Trailer.
