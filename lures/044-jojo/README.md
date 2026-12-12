# 044 – Jojo

![Vorschau: zwei silberne Scheiben Ø24 mit Fadenspalt, Wolfram-Taschen, Drahtbügel mit Hakenöse und Vorfach](preview.png)
![Schnitt: Nabe mit Fadenspalt zwischen den Scheiben, Edelstahlstift als Achse, Drahtbügel pendelt auf den Stiftenden](mechanik.png)

## Konzept
Ein Vertikalköder (Eisangeln, Bootsangeln senkrecht, Hafenmauer), der **wie ein Jojo** funktioniert.

Zwei Scheiben (Ø24) mit 16 Wolframkugeln im Rand sitzen auf einer Nabe. Darauf ist ein 25 cm langes Vorfach gewickelt, das fest am Achsstift angeknotet ist. Oben hängt es am Wirbel der Hauptschnur.

1. **Fallen lassen:** Der Köder wickelt sich ab. Die Fallenergie wird zum großen Teil zu **Drehung**: Er fällt gebremst (25 cm in ≈0,8 s statt frei) und dreht dabei bis ≈**23 U/s**. Die Scheibenflanken blitzen dabei stroboskopartig.
2. **Fadenende:** Wie beim Jojo kehrt er um. Die Drehung wickelt den Faden andersherum wieder auf, und der Köder **klettert von selbst** ≈6–7 cm nach oben. Dann fällt er wieder, dreht andersherum, klettert erneut ... Ohne Zutun klingt das in ≈3 s mit kleiner werdenden Hüpfern aus (siehe Simulation).
3. **Weiterspielen:** Ein kurzer Rutenzupfer im Moment der Umkehr unten pumpt Energie nach, genau wie beim Jojo-Spielen. So tanzt er beliebig lange 15–20 cm auf und ab, mit wechselnder Drehrichtung.

Der Haken dreht nicht mit: Er hängt an einem **Drahtbügel**, der frei auf den Stiftenden pendelt.

## Was ist neu?
- **Kernidee:** Der **Jojo-Mechanismus**, der Lage- in Drehenergie umsetzt (Faden auf einer Nabe, Schwungmasse im Rand), dient als Köderantrieb. Kontrollierter, drehender Fall, selbsttätiges Umkehren und Klettern am Vorfachende, und mit Takt-Zupfern ein dauerhaftes Auf und Ab. Die Drehrichtung wechselt bei jedem Zyklus.
- **Abgrenzung (Markt-Check):**
  - „Yo-yo“ heißt beim Angeln nur eine **Technik**: Vertikaljiggen ([Okuma: YoYo-Jig](https://okumafishingusa.com/blogs/news/tune-up-tuesday-yoyo-jig-fishing-techniques), [Field & Stream](https://fieldandstream.com/stories/fishing/yo-yo-fishing-bass)) oder Lipless Crank heben und fallen lassen ([Bassresource](https://www.bassresource.com/bass-fishing-forums/topic/115771-what-does-it-mean-to-yoyo-a-lure/)).
  - Außerdem eine **Handrolle** ([Cuban Yo-Yo](https://thetackleroom.com/blogs/news/cuban-yo-yo-fishing-reel-a-simplified-approach-to-angling)).
  - Drehend fallende Köder nutzen Blätter oder Propeller ([US4881341](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/4881341), [US6108961](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/6108961)).
  - Eine Federspule, die per Schnurzug Flossen antreibt: [US4674223](https://patentimages.storage.googleapis.com/5d/db/e5/8a5df93e7f7a56/US4674223.pdf).
  - Einen Köder, der sich selbst an seinem Vorfach ab- und aufwickelt, fand ich nicht.
  - Im Katalog dreht 001 durch **Autorotation**. Hier treibt der Faden die Drehung **zwangsweise** an, und die Energie fließt hin und her.
- **Verworfen** (in dieser Runde):
  - Langusten-Schnarre (Haft-Gleit-Reibung eines weichen Plektrums, [Patek-Labor, Duke](https://pateklab.biology.duke.edu/research/acoustic-biomechanics/sound-in-the-sea-spiny-lobsters/)): Reibegeräusch-Köder gibt es im Kern schon (Zahn reibt an Scheibe, genannt in [US6453599](https://patents.google.com/patent/US6453599)), und der Katalog hat schon viele Klangköder.

## Physik in Zahlen
Simulation (`jojo_sim.py`): Fadenkopplung v = r·ω, Strömungswiderstand der Scheibe kantig (c_w ≈ 1,1), Reibungsmoment der drehenden Scheibe (c_M = 3,87/√Re, beide Seiten), 10 % Stoßverlust bei der Umkehr.

![Simulation: Fall, Umkehr, gedämpftes Auf und Ab, Drehzahl](jojo-sim.png)

| Größe | Wert |
|---|---|
| Masse | ≈15 g (2 Scheiben ≈3,7 g bei 75 % Material, 16 × Wolfram Ø4 = 10,3 g, Stift + Bügel ≈1,2 g); im Wasser ≈10 g |
| Trägheitsmoment | ≈820 g·mm², davon ≈56 % aus dem Wolfram im Rand |
| Wickelradius | 3,5 mm (Nabe Ø7) → effektive Trägheit I/r² ≈ 67 g, also ≈4,4-mal die Masse: Der Fall ist ≈5-fach langsamer als frei. |
| Erster Fall 25 cm | 0,76 s, Endgeschwindigkeit 0,52 m/s, **≈23 U/s** |
| Selbsttätige Rücksprünge | 6,6 → 3,4 → 2,1 → 1,4 cm (ohne Zupfen). Wasserwiderstand und Drehreibung kosten ≈70 % je Zyklus. |
| Takt zum Nachpumpen | erste Umkehr nach 0,76 s, danach ≈0,4–0,6 s pro Hüpfer. Ein kurzer Zupfer von ≈5–10 cm im unteren Umkehrpunkt hält den Tanz am Laufen. |
| Blitzfrequenz | 2 Flanken × 23 U/s ≈ 46 Blitze/s beim Fall: im Wasser als Flimmern bzw. Stroboskop sichtbar |

Aus dem Parametervergleich: Größere Scheiben (Ø28) drehen langsamer und fallen träger, kleinere (Ø20) fallen schneller. Ø24 mit Nabe Ø7 gab den größten Rücksprung.

## Steckbrief
| | |
|---|---|
| Kategorie | Vertikalköder / Eis- und Bootsjigging |
| Zielfisch | Barsch, Zander, Forelle (Eis), Dorsch und Wittling (Hafen, kleine Größe) |
| Größe / Gewicht | Ø24 × 12 mm + Bügel / ≈15 g |
| Laufverhalten | Fällt gebremst und drehend mit Flimmern, kehrt am Vorfachende um und klettert wieder, tanzt mit Takt-Zupfern auf und ab. In der Ruhe hängt er still am Vorfach. |

## Druckeinstellungen
- `stl/044-jojo-disc.stl` **zweimal** drucken. PLA oder PETG in Silber oder Weiß, 0,12–0,16 mm, 100 % oder 3 Perimeter + 40 % Füllung.
- Außenseite auf dem Bett, **ohne Stützen**. Die Wolframtaschen sind nach unten offen, ihr Boden ist eine kurze Brücke (Ø4).
- Die Innenseite mit der halben Nabe liegt oben; der Fadenschlitz ist eine offene Nut.

## Teile & Montage
1. In jede Scheibe **8 × Wolfram Ø4** drücken und die Taschen mit Epoxid bündig verschließen. Glatt schleifen, dann eventuell Chromfolie oder Lack auf die Außenflächen.
2. **Vorfach:** 25–30 cm geflochtene Schnur 0,10–0,15 mm (dünn = viele Windungen, gleichmäßiger Lauf). Ein Ende durch den Fadenschlitz um den Stift legen und mit einem kleinen Schlaufenknoten fest machen.
3. **Achse:** Edelstahlstift Ø2 × 18 mm durch beide Scheiben stecken. Die Nabenflächen mit Sekundenkleber oder Epoxid verkleben, dabei den Fadenspalt (1 mm) frei halten. Der Stift steht beidseitig ≈3 mm über.
4. **Bügel:** Edelstahldraht Ø1,0–1,2 biegen: an beiden Enden eine Öse um die Stiftenden (lose, sie muss frei drehen), U-förmig unter der Scheibe, unten eine Öse Ø5. Die Stiftenden mit einer Klemmhülse oder einem Tropfen Lot sichern.
5. **Haken:** Einzelhaken #6–#4 oder ein kleiner Drilling #10 über Sprengring an der Bügelöse. Ein **Einzelhaken** wird empfohlen, weil er sich weniger im Vorfach verfängt.
6. Vor dem Ablassen das Vorfach **von Hand aufwickeln** (wie beim Jojo). Beim Spielen wickelt er sich von selbst immer wieder auf.

## Parameter
| Parameter | Bedeutung |
|---|---|
| `R`, `t` | Scheibengröße: Fallgeschwindigkeit und Drehzahl |
| `hub_d` | Wickeldurchmesser: kleiner → langsamer Fall, schnellere Drehung |
| `w_n`, `w_r` | Wolfram im Rand (Trägheitsmoment) |
| `gap`, `slot_w` | Fadenspalt und -schlitz (für dickere Schnur vergrößern) |

**Geprüft:**
- Die STL ist wasserdicht (watertight), ein gültiger Volumenkörper und ein Körper.
- Wandstärke an Taschenboden (1,43 mm) und Rand (≥1,45 mm) ≥1,2 mm; offen sind nur die beabsichtigten Taschenmündungen und die Stiftbohrung.
- Fall, Drehzahl und Rücksprung simuliert (siehe oben).

## Offene Punkte
- Das Reibungsmoment der drehenden Scheibe ist aus der Theorie für glatte Scheiben geschätzt. Gedruckte Rillen erhöhen es, deshalb glatt schleifen oder lackieren.
- In Strömung kann das Vorfach zur Seite treiben. Gedacht ist er für ruhiges oder senkrechtes Wasser.
- Ob sich das Vorfach im Bügel verfängt, ist im Becken zu prüfen. Notfalls den Bügel weiter machen.

## Ideen für Varianten
- Eine Rasselkammer in der Nabe: Ein Klick bei jeder Umkehr unten.
- Die Scheiben als Fischprofil (oval) statt rund: Taumeln statt reinem Drehen.
- Ein Leuchtring (Nachleucht-Filament) für Eis und Nacht.

*Lizenz: CC BY-SA 4.0*
