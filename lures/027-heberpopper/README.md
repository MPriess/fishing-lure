# 027 – Heberpopper

![Vorschau](preview.png)
![Schnitt: Tank oben vorn (hell), Düse und Heber (blau), Luftkammer (grau)](mechanik.png)

## Konzept
Ein Popper mit **eingebautem Wasser-Taktgeber**. Er arbeitet nach dem Prinzip des *Glockenhebers* bzw. Tantalusbechers, den man aus Aquaponik-Becken und Toilettenspülungen kennt. Beim stumpfen, gleichmäßigen Durchkurbeln **nickt der Köder von selbst im Takt**, ganz ohne Rutenarbeit:

1. **Füllen:** Im Becher des Poppers staut sich das Wasser (Staudruck ½ρv²). Eine feine Düse Ø1,2 führt vom Becher in einen Tank im Kopf, der **über der Wasserlinie** liegt. Der Staudruck drückt Wasser hinein, die Luft entweicht oben durch ein Entlüftungsloch.
2. **Kopflastig werden:** Der Kopf wird langsam schwerer, die Nase senkt sich, der Becher gräbt sich tiefer und die Plopps werden lauter. Der Tank sinkt dadurch tiefer zur Wasserlinie, und das Füllen beschleunigt sich (Mitkopplung).
3. **Kippen:** Erreicht der Pegel den Scheitel des Hebers, springt der Heber (Ø3) an und **leert den Tank in 1–2 s** nach unten durch den Bauch. Die Nase schnellt hoch. Je leichter der Kopf wird, desto höher steigt er, und desto vollständiger läuft der Tank leer (wieder Mitkopplung).
4. **Neu füllen:** Sobald Luft in den Heber eintritt, reißt er ab und der Zyklus beginnt von vorn.

**Geschwindigkeitsschalter:** Unter ≈ 0,37 m/s reicht der Staudruck nicht bis zum Heberscheitel. Dann läuft der Popper nur gleichmäßig etwas kopflastig. Darüber beginnt der Takt, und je schneller man kurbelt, desto kürzer wird er.

## Was ist neu?
- **Kernidee:** Ein **Heber-Kippschwinger** (Relaxationsoszillator aus Füllen und Abhebern) im Köder, angetrieben vom Staudruck im Popper-Maul. Er erzeugt bei gleichmäßigem Einholen einen periodischen Wechsel von Abtauchen und Auftauchen, mit Geschwindigkeitsschwelle und einstellbarer Periode über die Düse.
- **Abgrenzung:**
  - [US 2,871,609](https://patents.google.com/patent/US2871609A/en) hält Luft in einem Kanal und lässt den Köder einmalig aufsteigen.
  - [US 2,636,316](https://patents.google.com/patent/US2636316) ist ein Frosch, der mit einer Gas-Tablette aufsteigt. Er arbeitet chemisch und muss nachgeladen werden.
  - [US 670,727](https://patents.google.com/patent/US670727A/en) (1901) ist ein Tauch-Spielzeug mit Gasdruck-Zyklus, kein Köder und kein Heber.
  - [US 4,161,841](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/4161841) ist ein Schleppzubehör für Auf- und Abtauchen.
  - Einen Köder mit Heber bzw. Kipptank, der vom Staudruck gespeist wird, habe ich nicht gefunden.
- **Recherche:**
  - „fishing lure siphon chamber fills and empties periodically automatic rise dive cycle patent“: nur die genannten Patente.
- **Verworfen in dieser Runde:**
  - Lichtsammelndes Leuchtauge wie bei Visier-Fiberoptik: [US 6,318,016](https://patents.google.com/patent/US6318016) (Lichtleiter-Auge aus Umgebungslicht).
  - Selbstlaufender Walk-the-dog-Stickbait mit bistabiler Schleppöse: Physikalisch verworfen. Bei gleichmäßigem Zug stellt sich ein stationärer Seitenlauf ein, wie bei einem Sideplaner. Es gibt keine wachsende Größe, die das Umschalten auslösen würde.

## Physik in Zahlen
**Schwimmlage** (aus dem Modell berechnet: Verdrängung 29,9 ml, Gewicht 17,6 g):

| Tank | Trimm | Wasserlinie am Tank |
|---|---|---|
| leer | −0,8° (fast waagerecht) | z ≈ +1,5 mm (Tankboden bei +3 mm: frei) |
| bis zum Heberscheitel gefüllt (2,9 ml) | ≈ +4° Nase unten | ≈ 4 mm höher am Kopf |
| ganz voll (4,4 ml) | +5,7° | +6,8 mm |

**Schwelle:** Der Pegel muss ≈ 7 mm über die Wasserlinie steigen. Das braucht v = √(2·g·h) ≈ **0,37 m/s** (≈ 22 m/min) bei voller Stauwirkung im Becher.

**Takt (Schätzung):**

| Einholtempo | Füllen 2,9 ml (Düse Ø1,2) | Entleeren | Periode |
|---|---|---|---|
| 0,5 m/s | ≈ 0,27 ml/s, also ≈ 11 s | 1–2 s | ≈ 12 s |
| 0,7 m/s | ≈ 0,43 ml/s, also ≈ 7 s | 1–2 s | ≈ 8 s |

Der Heber Ø3 leert mit ≈ 1,5–2 ml/s, also ≥ 5-mal schneller als die Düse nachfüllt. Er kippt deshalb sicher durch.

## Steckbrief
| | |
|---|---|
| Kategorie | Popper (Oberfläche, selbsttaktend) |
| Zielfisch | Barsch, Black Bass, Rapfen, Hecht; im Meer Wolfsbarsch |
| Länge | 70 mm, Ø 28 mm |
| Gewicht | ≈ 17,6 g (schwimmend, ≈ 12 g Reserveauftrieb) |
| Aktionsprinzip | Glockenheber-Kippschwinger: Staudruck füllt einen Kopftank über der Wasserlinie, der Heber leert ihn schlagartig. Periodisches Nicken mit Geschwindigkeitsschwelle. |
| Führung | Gleichmäßig zügig kurbeln (≥ 25 m/min): Der Köder nickt alle 8–12 s. Langsam gekurbelt läuft er als normaler Popper mit Rutenschlägen. |

## Druckeinstellungen
- **Hälften:** PLA oder PETG, mit der Teilungsfläche aufs Bett, ohne Stützen, 0,15 mm Schicht.
- **100 % Infill:** Die Luftkammer ist modelliert, und die Wände um Tank und Kanäle müssen dicht sein.
- **Wichtig:** Düse Ø1,2 und Heber Ø3 nach dem Druck mit einem Bohrer bzw. Draht freimachen. Die Kanäle liegen genau in der Teilungsebene, jede Hälfte enthält eine Halbrinne.

## Teile & Montage
| Datei | Material | Anzahl |
|---|---|---|
| `stl/027-heberpopper-right.stl` | PLA/PETG | 1 |
| `stl/027-heberpopper-left.stl` | PLA/PETG | 1 |

Zusätzlich nötig:

- 1 Stahlkugel Ø6;
- Edelstahldraht Ø1,2 mm (≈ 50 mm) für Nasen- und Bauchöse;
- eine eingeklebte Drahtöse am Schwanz;
- 4 Stücke 1,75-mm-Filament als Passstifte;
- 2 Drillinge Gr. 4 bis 6;
- 2 Augen Ø4;
- Epoxid.

Montage:

1. Kugel einlegen, Draht biegen (Nasenöse unter dem Becher, Bauchöse) und einlegen.
2. Die Teilungsflächen **dünn und vollflächig** mit Epoxid einstreichen. Die Rinnen von Düse, Heber und Tank dürfen dabei nicht zulaufen, also nur außerhalb der Rinnen auftragen. Stifte stecken und pressen.
3. Mit Druckluft oder einer Spritze prüfen: Wasser in die Düse drücken, es muss oben aus der Entlüftung kommen. Füllt man den Tank über den Scheitel, muss der Heber anspringen und alles unten herauslaufen lassen.
4. Schwanzöse einkleben und lackieren. **Entlüftung, Düse und Heberauslass offen lassen!**

## Parameter
| Parameter | Bedeutung | Standard |
|---|---|---|
| `inlet_d` | Düse: bestimmt die Taktdauer (kleiner = langsamer) | 1,2 mm |
| `crest_z` | Heberscheitel: bestimmt Schwelle und Füllmenge | 10 mm |
| `tank_x`, `tank_z` | Tankbereich (über der Wasserlinie halten!) | 4…28 / 3…12,5 mm |
| `siph_d` | Heber-Ø (≥ 3 mm, damit er sicher abreißt) | 3 mm |
| `balls` | Ballast (Lage, Rollstabilität) | 1 × Ø6 |

**Geprüft:**

- Beide STLs sind wasserdicht und bestehen aus je einem Körper.
- Wände ≥ 0,95 mm. Die engsten Stellen liegen an den gewollten Mündungen von Entlüftung und Düse.
- Die Schwimmlage ist für leeren und vollen Tank berechnet: Leer liegt der Tankboden 1,5 mm über der Wasserlinie.

## Ideen für Varianten
- Tank im Heck statt im Kopf: Der Popper richtet sich periodisch auf und „spuckt“ dann, statt zu nicken.
- Zwei Heber mit verschiedenen Scheiteln für einen unregelmäßigen Doppeltakt.
- Düseneinsätze zum Wechseln (Ø1,0 / 1,2 / 1,5) als Steckröhrchen.

*Lizenz: CC BY-SA 4.0*
