# 022 – Spurleger

![Vorschau](preview.png)
![Unterteil mit Oszillator (Nase rechts)](mechanik.png)

## Konzept
Ein schaufelloser Nachtköder, der hinter sich eine **künstliche Schwimmspur** wie ein Fisch hinterlässt.

Ein schwimmender Fisch lässt mit jedem Schwanzschlag einen seitlich pendelnden Strahl zurück: die Schubspur (inverse Kármán-Wirbelstraße). Ein starrer Köder hinterlässt dagegen nur eine Bremsspur. Welse verfolgen solche Schwimmspuren nachts nachweislich über bis zu 55 Beutelängen und greifen dann von hinten an.

Im Spurleger sitzt ein **fluidischer Oszillator**, eine Schwingdüse ohne bewegliche Teile, wie sie in Scheibenwaschdüsen und Whirlpools steckt:

1. **Zulauf:** Am Maul tritt Wasser ein. Ein Kanal führt es zur Düse.
2. **Mischkammer:** Der Düsenstrahl legt sich an eine Kammerwand an (Coanda-Effekt).
3. **Rückkopplung:** Ein Teil des Stroms läuft durch den Rückkopplungskanal dieser Seite zurück zur Düse. Dort drückt er den Strahl auf die andere Wand. Danach wiederholt sich das Ganze spiegelbildlich.
4. **Austritt:** Aus dem Fächer am Heck kommt ein Strahl, der **periodisch links-rechts pendelt**.

Die Pendelfrequenz wächst **proportional zum Tempo**, weil die Strouhalzahl nahezu konstant ist. Beim Fisch wächst die Schwanzschlagfrequenz ebenfalls mit dem Tempo. Die Spur stimmt also bei jedem Einholtempo.

## Was ist neu?
- **Kernidee:** Ein Köder, der eine *fischähnliche Schubspur* erzeugt statt nur zu wackeln. Das leistet ein fluidischer Oszillator im Körper, der rein strömungsgetrieben einen pendelnden Heckstrahl erzeugt, dessen Frequenz mit dem Tempo mitläuft.
- **Abgrenzung:**
  - Wobbler und Gummifische erzeugen Bewegung und dadurch Wirbel. Ihr Nachlauf ist aber meist eine Widerstandsspur des ganzen Körpers.
  - Der Wirbelharfe-Köder (003) nutzt Wirbelablösung an Saiten.
  - Das Wallerherz (019) nutzt ein fluidisches *Ventil* als Pumpe. Der Spurleger nutzt einen fluidischen *Oszillator* als Signalgeber.
  - Fluidische Oszillatoren gibt es bisher nur in Düsen (Sprühen, Reinigen, Strömungsbeeinflussung), nicht in Ködern.
- **Recherche:**
  - „fluidic oscillator sweeping jet fishing lure“: nur Düsen-Patente, z. B. [US 4,955,547 – Fluidic oscillating nozzle](https://patents.google.com/patent/US4955547), [US 6,253,782 – Feedback-free fluidic oscillator](https://patents.google.com/patent/US6253782B1/enExample) und [US 12,318,789 – Sweeping jet device](https://patents.google.com/patent/US12318789). Kein Köder.
  - Auslegung: [Parezanovic et al., FME Transactions](https://simlab.mas.bg.ac.rs/_media/istrazivanje/fme/vol47/3/24__v_parezanovic_et_al.pdf) (St ≈ 0,013, weitgehend konstant) und [Exp. Fluids 62:250 (2021)](https://link.springer.com/10.1007/s00348-021-03342-0) (Rückkopplungslänge wirkt kaum auf die Frequenz, eine längere Mischkammer senkt sie).
  - Biologie: [Pohlmann, Grasso & Breithaupt (2001), *Tracking wakes: the nocturnal predatory strategy of piscivorous catfish*, PNAS 98:7371](https://pmc.ncbi.nlm.nih.gov/articles/PMC34675) und [Pohlmann, Atema & Breithaupt (2004), JEB 207:2971](https://cob.silverchair.com/jeb/article/207/17/2971/14844/The-importance-of-the-lateral-line-in-nocturnal).

## Physik in Zahlen
**Antrieb:** Staudruck am Maul ½ρU². Bei 1 m/s sind das 500 Pa. Der Zulauf ist breit (4,8 × 2 mm, Verlust ≈ 25 Pa), dadurch ist der Düsenstrahl ≈ 0,7·U schnell.

**Frequenz** f ≈ St·U_Strahl / w mit St ≈ 0,013 und w = 1,6 mm, also **f ≈ 5,7 Hz pro m/s Einholtempo**:

| Tempo | Strahl-Re (w) | Pendelfrequenz |
|---|---|---|
| 0,5 m/s | ≈ 560 | ≈ 3 Hz |
| 0,8 m/s | ≈ 900 | ≈ 4,5 Hz |
| 1,2 m/s | ≈ 1350 | ≈ 7 Hz |

Das ist die Größenordnung des Schwanzschlags eines 15–25 cm langen Beutefischs. Kleineres `w` hebt die Frequenz (∝ 1/w), macht den Kanal aber verstopfungsanfälliger.

Unterhalb von Re ≈ 500 kann die Schwingung aussetzen. Es gilt also eine **Mindestgeschwindigkeit von etwa 0,5 m/s**. Das ist ungeprüft und muss im Wasser bestätigt werden.

**Seitenkraft:** Der Impulsstrom des Strahls beträgt ≈ 2·10⁻³ N und pendelt ±40°. Der Körper wackelt dadurch kaum sichtbar. Der Köder läuft für das Auge **ruhig und gerade**, und das Signal liegt fast ganz in der Wasserbewegung hinter ihm. Gegen Sicht wirkt er also unauffällig, gegen die Seitenlinie fischig.

**Gewicht und Auftrieb:**

| | Wert |
|---|---|
| PLA (100 % Infill) | 18,6 cm³ → 23 g |
| 2 Stahlkugeln Ø6 | 1,8 g |
| Gesamt | ≈ 24,8 g |
| Verdrängung | 20 ml |
| Abtrieb | **≈ +4,8 g** |

Er sinkt also langsam. Die Kugeln liegen tief und richten den Körper auf.

## Steckbrief
| | |
|---|---|
| Kategorie | Swimbait, schaufellos (Nacht-/Seitenlinienköder) |
| Zielfisch | Wels, Zander, Hecht (nachts oder bei trübem Wasser) |
| Länge / Breite / Höhe | 73 / 23 / 21 mm |
| Gewicht | ≈ 25 g, langsam sinkend |
| Aktionsprinzip | Fluidischer Oszillator: Heckstrahl pendelt mit f ∝ Tempo, wie die Schubspur eines Fischs |
| Führung | gleichmäßig 0,5–1,2 m/s einholen, nachts auch schleppen. Pausen kurz halten, ohne Tempo keine Spur. |

## Druckeinstellungen
- **Ober- und Unterteil (PLA/PETG):**
  - Teilungsfläche aufs Bett, ohne Stützen;
  - 0,2 mm Schicht, 100 % Infill (für das berechnete Gewicht).
- **Erste Lage:** Elefantenfuß-Kompensation einschalten. Die Kanäle liegen direkt auf der Bettseite: Düse 1,6 mm, Rückkopplung 2,2 mm.
- **Drahttunnel:** Er liegt waagerecht im Oberteil (Ø1,3) und wird überbrückt gedruckt. Danach mit einem 1,2-mm-Bohrer nachziehen.

## Teile & Montage
| Datei | Material | Anzahl |
|---|---|---|
| `stl/022-spurleger-top.stl` | PLA/PETG | 1 |
| `stl/022-spurleger-bottom.stl` | PLA/PETG | 1 |

Zusätzlich nötig:

- Edelstahldraht Ø1,0–1,2 mm;
- 2 Stahlkugeln Ø6 mm;
- 6 Stücke 1,75-mm-Filament als Passstifte;
- Epoxid;
- Drilling am Heck, optional ein Stinger.

Montage:

1. Die Hälften mit wenig Epoxid **nur am Rand und um die Stifte** verkleben. Kleber in den Kanälen stoppt den Oszillator.
2. **Durchgangstest:** Mit einer Spritze Wasser ins Maul drücken. Der Strahl muss am Heck heraustreten und flattern.
3. Die Kugeln von unten in die Taschen drücken und mit Epoxid bündig verschließen.
4. Den Draht gerade durch den Tunnel schieben. Vorn die Zugöse biegen, hinten die Hakenöse für den Drilling.
5. **Funktionstest im Bach oder hinter dem Boot:** Eine Prise Sand oder Lebensmittelfarbe vor das Maul geben. Hinter dem Heck muss sich eine Zickzackspur zeigen.

## Parameter
| Parameter | Bedeutung | Standard |
|---|---|---|
| `w` | Düsenbreite, alle Oszillatormaße skalieren mit (f ∝ 1/w) | 1,6 mm |
| `ch_h` | Kanaltiefe | 2,0 mm |
| `chamber`, `fb`, `fb_w` | Mischkammer- und Rückkopplungsgeometrie (in w) | Kammer 8,6w lang, 5w breit |
| `diff_ang` | halber Fächerwinkel am Heck | 40° |
| `x_noz` | Lage der Düse | −10 mm |
| `feed_w` | Zulaufbreite (in w) | 3 |
| `ball_d`, `balls`, `ball_z` | Ballast | Ø6, x = 20/0, z = −6,5 |
| `wire_z` | Drahttunnel über der Kanalebene | +3 mm |

**Geprüft:**

- Beide STLs sind wasserdicht und bestehen aus je einem Körper.
- Kleinste Wand von einem Hohlraum zur Außenhaut: 0,9 mm (Kugeltasche an der Bauchöffnung). Alle Kanäle haben ≥ 1,3 mm Wand.
- Abstand Kanalebene–Draht 1,35 mm, Kanalebene–Kugeln 2,35 mm.

## Ideen für Varianten
- Zwei Oszillatoren übereinander mit unterschiedlichem `w`: Doppelspur (kleiner und großer Fisch).
- Oszillator im Jigkopf, dessen Strahl einen Gummifischschwanz anbläst.

*Lizenz: CC BY-SA 4.0*
