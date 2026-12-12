# 056 – Wechselfeder

![Vorschau](preview.png)

*Vertikal-Pilker aus zwei gleichen Dreiflügel-Körpern und einer gedruckten, dreigängigen Steilfeder (hier um 50° gegeneinander verdreht dargestellt).*

## Konzept

Ein Vertikalköder (≈ 60 g, Boot und Eis), gebaut als **Wilberforce-Pendel**:

- Zwei gleiche Körper mit je drei Flügeln, oben der **Kopf** an der Schnur und unten der **Rumpf** mit Haken. Verbunden sind sie durch eine **gedruckte PETG-Schraubenfeder mit steiler Steigung**: drei Stränge, Helixwinkel 50°, 2,5 Windungen.
- Steile Schraubenfedern **koppeln Dehnung und Verdrehung**: Wer sie zieht, verdreht sie, und umgekehrt. Bei der Wechselfeder beträgt der Kopplungsgrad ≈ 0,16.
- Sind **Hubfrequenz** (Rumpf wippt auf der Feder) und **Drehfrequenz** (Kopf und Rumpf drehen gegeneinander) gleich, wandert die Energie zwischen beiden Bewegungen hin und her:
  - **Ein Rutenhub, dann stillhalten.** Der Rumpf wippt zuerst kräftig. Nach ≈ 0,3 s ruht er fast, und Kopf und Rumpf drehen mit bis zu ±85° gegeneinander, die Flügel blitzen.
  - Dann **wippt er wieder**, dann dreht er wieder. So geht es mehrere Sekunden lang mit abnehmender Stärke weiter.
- **Abstimmen:** In jedem Flügel liegt eine Stahlkugel Ø8 in einem radialen Kanal. Distanzringe (1,25–5 mm) setzen sie weiter nach außen und machen die Drehung langsamer. Steht sie richtig, ist das Wechselspiel am stärksten.

**Warum?** Beim Vertikalangeln (Dorsch, Zander, Barsch unter dem Boot oder auf dem Eis) hängt ein Pilker nach dem Anheben nur noch still. Die Wechselfeder macht aus **einem** Anheben ein **mehrere Sekunden langes, sich veränderndes Spiel**: wippen, drehen und blitzen, wieder wippen. Das ist eine ständig wechselnde Druckwelle und ein wechselndes Lichtbild, gerade in der Pause, in der die meisten Bisse kommen.

![Schnitt](mechanik.png)

*Schnitt durch einen Körper: Draht-Achse, Stahlschrot-Kammern oben und unten, Kugelkanäle in den Flügeln mit Trimmkugeln, außen das Querloch für den Haltestift.*

## Was ist neu?

**Kernidee:** **Wilberforce-Energieaustausch als Köderaktion:** eine gedruckte Steilfeder als Kopplungselement zwischen zwei Körpern, abgestimmt über verschiebbare Trimmkugeln. Nach einem einzigen Impuls entsteht ein selbsttätiges Wechselspiel aus Wippen und Gegendrehen.

**Abgrenzung (Markt-Check):**
- Federn in Ködern dienen als Vibrations- oder Klappererzeuger ([US4380132](https://patents.google.com/patent/US4380132), Feder mit Gewicht in einer Kammer) oder als Antrieb für Kreisschwimmen ([US5065542](https://patents.google.com/patent/US5065542)).
- Vertikalköder pendeln beim Anheben ([US5197221](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/5197221)), aber ohne abgestimmte Kopplung zweier Schwingungen.
- Das Wilberforce-Pendel selbst ist ein Physik-Demonstrationsversuch ([Wikipedia](https://en.wikipedia.org/wiki/Wilberforce_pendulum)). Als Köder wurde es nicht gefunden.
- Im Katalog koppelt 041 Drehzug Zug und Drehung **statisch** über ein chirales Gelenk am Schnurzug, 044 Jojo wandelt Fallen in Drehung über einen Faden. Keiner nutzt den **resonanten Energieaustausch** zweier abgestimmter Schwingungen.

**Verworfen in dieser Runde:**
- Gummimotor- oder Aufzieh-Insekt, das an der Oberfläche zappelt: [US6050022](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/6050022), [US2468877](https://patents.google.com/patent/US2468877), dazu Vibrationsmotoren ([US6804909](https://patents.google.com/patent/US6804909)).
- Fin-Ray-Schwanz: schon früher verworfen (s. 041).

## Physik in Zahlen

Rechnung in `wechselspiel.py`: 2-Freiheitsgrad-Modell mit Wahl'scher Federnachgiebigkeit und quadratischer Wasserdämpfung. Diagramm `wechselspiel.png`.

| Größe | Wert |
|---|---|
| Feder | 3 Stränge, Ersatz-Ø 0,75 mm (gedruckt ≈ 0,7 × 0,9 mm), Windungsradius 4,5 mm, Helixwinkel 50°, 2,5 Windungen, 84 mm + Ringe |
| Steifigkeiten | k_z ≈ 39 N/m, k_φ ≈ 0,75 mNm/rad, Kopplung ≈ 27 mN/rad, **Kopplungsgrad 0,16** |
| Hubfrequenz | ≈ 5,4 Hz (Rumpf ≈ 29 g + mitbewegtes Wasser) |
| Drehfrequenz | 5,9 Hz (Kugel innen, r = 8,4 mm) … 4,7 Hz (r = 12 mm), **abgestimmt bei r ≈ 9,4 mm** (Distanz ≈ 1,25 mm) |
| Ablauf nach 15 mm Hub | Drehung ±86° nach 0,33 s, dann Austausch mit ≈ 0,6 s Periode, sichtbar 3–5 s |
| Verstimmt (+3 mm) | Wippen bleibt fast allein, Drehung schwächer und unregelmäßig |
| Statische Dehnung im Wasser | ≈ 6 mm |
| Masse | je Körper: PLA 100 % 8,7 g + Stahlschrot 14,7 g + 3 Kugeln 6,3 g → ≈ 30 g; mit Feder, Draht, Haken **≈ 62 g** |
| Maße | Flügel-Ø 42 mm, Länge ≈ 190 mm (Kopf + Feder + Rumpf) |

Kopf und Rumpf sind gleich gebaut. Die Feder kann deshalb die Drehung nur als **Gegendrehung** speichern; die Schnur selbst hält keine Verdrehung. Deshalb gibt es zwei Körper statt eines Körpers an fester Aufhängung.

![Wechselspiel](wechselspiel.png)

## Steckbrief

- **Kategorie:** Vertikalköder / Pilker (Boot, Eis)
- **Zielfisch:** Dorsch, Zander, Barsch, Seelachs; Hecht beim Vertikalangeln
- **Führung:** Anheben (10–30 cm), dann ruhig halten: Der Köder spielt allein weiter. Kurze, harte Anhübe regen das Wippen an. Absinken lassen und am Grund wieder anheben.
- **Gewicht:** ≈ 62 g (mehr Schrot = schwerer, dann Abstimmung neu)
- **Schnur:** geflochten (dehnarm). Bei Monofil federt die Schnur mit und verstimmt das System.

## Druckeinstellungen

| Teil | Anzahl | Lage | Schicht | Infill | Hinweis |
|---|---|---|---|---|---|
| `056-wechselfeder-body.stl` | 2 | stehend | 0,16 mm | 100 % | ohne Stützen; Kanäle als Tropfenform, Flügelflanken ≤ 40° Überhang |
| `056-wechselfeder-spring.stl` | 1 | stehend | 0,12 mm | – | **PETG**, Düse 0,25–0,4 mm, langsam (20 mm/s), Lüfter mittel; Stränge 40° zur Senkrechten, ohne Stützen |
| `056-wechselfeder-spacers.stl` | 1 Satz | flach | 0,12 mm | 100 % | Distanzringe 1,25 / 2,5 / 3,75 / 5 mm, je 3 Stück |

## Teile & Montage

Zusätzlich: 6 Stahlkugeln Ø8 (rostfrei), Stahlschrot (BB 4,5 mm oder kleiner) ≈ 30 g, 2-K-Epoxid, 0,8-mm-Edelstahldraht, 7×7-Stahlvorfach 0,3 mm (≈ 100 mm) als **Sicherung**, 1,75-mm-Filament (6 Dübel, 6 Haltestifte), Drilling #2/1 oder Einzelhaken mit Sprengring.

1. **Draht:** Je Körper ein gerades Stück durch die Achse, oben und unten zu Ösen gebogen. Kopf: oben Schnuröse, unten Öse zur Sicherung. Rumpf: oben Öse zur Sicherung, unten Hakenöse.
2. **Schrot:** Kammern über die Fülllöcher mit Schrot füllen, dünnflüssiges Epoxid nachgießen (fixiert auch den Draht). Fülllöcher verschließen.
3. **Sicherungsvorfach** durch die Feder fädeln und an den beiden inneren Ösen festquetschen. Es muss **lose** sein (≈ 15 mm länger als die Feder), damit es weder die Dehnung noch die Drehung behindert. Bei einem großen Fisch trägt es die Last und nicht die Feder.
4. **Feder** mit 3 Dübeln je Seite und Epoxid an die Naben kleben. Die Strangenden müssen bündig sitzen.
5. **Trimmkugeln:** in jeden Flügel einen Distanzring (Start 1,25 mm), dann die Kugel, dann den Haltestift durch das Querloch.
6. **Abstimmen im Wasser** (Badewanne oder Steg): Köder an der Schnur 15–20 mm anheben und loslassen. Wippt er nur, sind die Kugeln zu weit innen oder außen: Distanz um 1,25 mm ändern, bis Wippen und Drehen sich klar abwechseln. In allen drei Flügeln gleich einstellen.
7. Haken an den Sprengring der unteren Öse. **Einzelhaken-Option:** ein Einzelhaken oder ein Assist-Haken an der Kopföse.

## Parameter

| Parameter | Standard | Wirkung |
|---|---|---|
| `R`, `alpha`, `turns`, `t` | 4,5 mm, 50°, 2,5, 0,7 mm | Feder: Steifigkeit und Kopplung. Größerer Helixwinkel = mehr Kopplung, aber schwer druckbar über 50° |
| `ch_in`, `ball` | 4,2 mm, Ø8 | innerster Kugelplatz; Distanzringe `sp_list` verschieben nach außen |
| `shot_r`, `shot_z` | – | Schrotkammern (Masse/Hubfrequenz) |
| `arm_r`, `fin_h` | 21 / 9 mm | Flügel: Licht und Drehdämpfung |
| `spacer`, `twist` | – | nur Darstellung |
| `part` | `all` | `all`, `body`, `spring`, `spacers`, `section` |

**Geprüft:** Körper und Feder wasserdicht, je 1 Körper (Distanzringe als 12 Einzelteile). Wandstärke ≥ 1,2 mm, abgesehen von den gewollten Öffnungen (Kanalmündungen, Haltestift, Dübel- und Fülllöcher an den Stirnseiten).

## Offene Punkte

- **Gedruckte Feder:** Steifigkeit und Kopplung hängen stark von der Druckqualität ab (Strangquerschnitt, Lagenhaftung). Kriechen von PETG unter Dauerlast und Ermüdung sind ungeprüft. Die Abstimmung über die Kugeln gleicht Steifigkeitsfehler aus, solange das Verhältnis k_φ/k_z stimmt.
- Wasserdämpfung und mitbewegtes Wasser sind grob geschätzt. In der Realität kann das Spiel kürzer sein.
- Die Schnur ist im Modell oben starr. Mit Monofil und bei Wellengang stört die Bootsbewegung das Spiel.
- Sicherungsvorfach im Federinneren: Es darf an den Strängen nicht scheuern.
- Wirkung auf Fische ist ungetestet.

## Ideen für Varianten

- **Eis-Version** mit kurzer Feder und 25 g für Barsch.
- Kopf als **Gleitblei-Ersatz** aus Stahl, Rumpf als weicher Gummifisch: Nur der Rumpf blitzt.
- Federstränge aus **TPU** für langsameres Spiel (2–3 Hz) mit leichterem Rumpf.
- Zwei Federn mit unterschiedlicher Kopplung in Reihe für unregelmäßigere Muster.

*Lizenz: CC BY-SA 4.0*
