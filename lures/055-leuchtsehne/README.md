# 055 – Leuchtsehne

![Vorschau](preview.png)

*Zweiteiliger Swimbait. Die grüne „Sehne“ an der Flanke leuchtet auf, sobald der Schwanzschlag sie dehnt.*

## Konzept

Ein zweiteiliger Gelenk-Swimbait (≈ 11 cm), dessen Gelenk links und rechts von je einer **Sehne aus Silikon mit mechanolumineszentem ZnS:Cu-Leuchtstoff** überspannt wird:

- **Mechanolumineszenz:** Kupferdotiertes Zinksulfid (ZnS:Cu, der Leuchtstoff aus Elektrolumineszenz-Folien), eingebettet in weiches Silikon, sendet grünes Licht aus, **während es gedehnt wird**. Das ist kein Nachleuchten und keine Chemie: Das Licht entsteht direkt aus der mechanischen Verformung und wiederholt sich über viele tausend Zyklen.
- Beim Schwimmen schlägt der Schwanzteil hin und her. Die Sehne auf der Außenseite der Biegung wird um **15–30 %** gedehnt und blitzt auf, die innere wird entlastet.
- Der Köder **blitzt also im Takt seines Schwanzschlags abwechselnd links und rechts**, etwa 4–6 Blitze pro Sekunde, ohne Batterie, ohne Elektronik und ohne vorheriges Aufladen mit der Taschenlampe.

**Warum?** Leuchtköder gibt es nur als **Nachleuchter**, die vorher aufgeladen werden müssen und dann gleichmäßig schwächer werden, oder mit **Batterie und LED**. Ein Nachleuchter leuchtet auch, wenn der Köder stillsteht; ein Raubfisch sieht dann einen gleichmäßig glimmenden Klotz. Die Leuchtsehne leuchtet nur, wenn der Köder sich bewegt, und zwar genau dort, wo bei einem Fisch die Muskeln arbeiten. Gedacht ist sie für Nacht, Dämmerung, Trübwasser und Tiefe.

![Mechanik](mechanik.png)

*Draufsicht, Schwanzteil um 25° ausgelenkt: Die äußere Sehne ist ≈ 26 % gedehnt und leuchtet (hellgrün), die innere ist entlastet. Das Gelenk bilden zwei ineinander gehängte Drahtösen (senkrecht/waagrecht).*

## Was ist neu?

**Kernidee:** **Selbstleuchten aus der Bewegung des Köders selbst:** ein mechanolumineszentes Elastomer als Gelenksehne, die der Schwanzschlag zyklisch dehnt. Licht, Takt und Seite des Blitzes folgen direkt der Schwimmbewegung.

**Abgrenzung (Markt-Check):**
- Leuchtende Köder nutzen Nachleuchtpigmente ([US5490344](https://patents.google.com/patent/US5490344)) oder Chemolumineszenz, bei der beim Gebrauch zwei Stoffe gemischt werden ([US4638584](https://patents.google.com/patent/US4638584)). Beide leuchten unabhängig von der Bewegung.
- Gebrauchsmuster für Köder mit Hologrammfolie zeigen nur Reflexe bei Biegung, kein Eigenlicht ([US9095128](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/9095128)).
- ZnS:Cu-Silikon als Dehnungsleuchte ist aus der Forschung bekannt: Leuchten unter zyklischer Dehnung bis 30 % bei 1–80 Hz ([RSC, J. Mater. Chem. C 2017](https://pubs.rsc.org/en/content/articlehtml/2017/tc/c7tc01146f)) und als Dehnungssensor ([US11047750](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/11047750)). In Ködern wurde es nicht gefunden.
- Im Katalog: 043 Meeresleuchten nutzt lebende Algen, die bei Scherung blitzen (Biolumineszenz). Die Leuchtsehne ist rein anorganisch, dauerhaft und an die Schwanzbewegung gekoppelt.

**Verworfen in dieser Runde:**
- Brausetabletten-Kammer für Blasen und Duft: [US2910800](https://patents.google.com/patent/US2910800), [US4044490](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/4044490), [US 2015/0373957](https://patents.justia.com/patent/20150373957).
- „Schneekugel“ mit Glitzer in Flüssigkeit: [US5044110](https://patents.google.com/patent/US5044110), [US4437256](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/4437256), [US11930796](https://patents.justia.com/patent/11930796).

## Physik in Zahlen

Rechnung in `leuchtsehne.py`, Diagramm `leuchtsehne.png`.

| Größe | Wert |
|---|---|
| Anker | ±9,5 mm vor/hinter dem Gelenk, 8,5 mm seitlich → Sehnenlänge 19 mm, gegossen 17,6 mm (8 % Vorspannung) |
| Dehnung außen | 10° → 16 % · 20° → 23 % · 25° → 26 % · 30° → 29 % |
| Leuchtschwelle (Annahme) | ≈ 10 % Dehnung → Blitz ab ≈ 3° Schwanzwinkel |
| Blitze | 2 pro Schwanzschlag-Periode, abwechselnd; bei 2–3 Hz Schwanzschlag 4–6 Blitze/s |
| Sehne | 4 × 1,2 mm Querschnitt, Ankerblöcke 3 × 3 × 4 mm |
| Rückstellmoment bei 25° | Shore 00-30: 0,55 mNm · Shore 10A: 2,0 mNm · Shore 20A: 4,7 mNm |
| Strömungsmoment am Schwanz | ≈ 0,8 mNm (0,4 m/s) · 2,6 mNm (0,7 m/s) · 5,3 mNm (1 m/s) |
| → Empfehlung | **Shore 00-30 bis 00-50**. Härteres Silikon bremst den Schwanz bei langsamer Führung. |
| Masse | PLA 40 % ≈ 15 g + Draht 0,8 g + Sehnen 0,4 g + 2 Drillinge #8 mit Ringen ≈ 2 g → **≈ 18 g** |
| Verdrängung | ≈ 21 ml → **steigt langsam (≈ +2 g, Schätzung)**; mit 100 % Infill langsam sinkend |
| Maße | Körper 92 mm, mit Schaufel und Schwanzflosse ≈ 110 mm |

![Dehnung](leuchtsehne.png)

## Steckbrief

- **Kategorie:** Swimbait (zweiteilig, Floating/Suspending Diver)
- **Zielfisch:** Zander, Barsch, Hecht, Meerforelle/Wolfsbarsch nachts
- **Führung:** Gleichmäßig langsam bis mittel (0,4–0,8 m/s). In Pausen erlischt das Licht, beim Anziehen blitzt es wieder: ein Signal genau in der Bewegung.
- **Gewicht:** ≈ 18 g

## Druckeinstellungen

| Teil | Lage | Schicht | Infill | Hinweis |
|---|---|---|---|---|
| `055-leuchtsehne-front_right.stl` / `-front_left.stl` | Schnittfläche unten | 0,16 mm | 40 % | ohne Stützen; Tauchschaufel als 2,2-mm-Wand |
| `055-leuchtsehne-tail_right.stl` / `-tail_left.stl` | Schnittfläche unten | 0,16 mm | 40 % | ohne Stützen |
| `055-leuchtsehne-mold.stl` | flach | 0,12 mm | 100 % | Gießform für 2 Sehnen, glatte Oberseite |

Körper in **dunkler Farbe** (Schwarz, Dunkelblau) drucken: Das grüne Licht wirkt dann stärker, und Streulicht im Kunststoff wird vermieden.

## Sehnen gießen

- **Material:** Platin-Silikon Shore 00-30 bis 00-50 (z. B. Ecoflex-Klasse), **ZnS:Cu-Leuchtstoff** als Pulver (grüner EL-Phosphor, wie er für Elektrolumineszenz-Folien verkauft wird; ≈ 20–30 µm). **Nicht** das übliche Nachleucht-Pulver (Strontiumaluminat); das leuchtet kaum durch Dehnung.
- **Mischung:** 30–50 Gew.-% Leuchtstoff in die Silikon-Komponente A rühren, dann B. Kurz entgasen oder langsam einstreichen.
- In die Form gießen, mit einer Karte glatt abziehen und aushärten lassen. Die Sehnen mit den Ankerblöcken herausnehmen.

## Teile & Montage

Zusätzlich: 0,8-mm-Edelstahldraht, 4 Stücke 1,75-mm-Filament (Passstifte), Sekundenkleber oder Epoxid, 2 Sprengringe + Drillinge #8.

1. **Vorderdraht biegen:** Schnuröse → Bauchöse (V-förmig hin und zurück) → hinten eine **senkrechte** Gelenköse.
2. **Schwanzdraht biegen:** vorn eine **waagrechte** Gelenköse, durch die senkrechte Öse des Vorderdrahts gefädelt, bevor sie geschlossen wird. Dann Schaft zur Bauchöse des Schwanzteils.
3. Beide Drähte in ihre Hälften einlegen, Passstifte setzen, **Hälften verkleben**.
4. **Sehnen einsetzen:** Ankerblöcke von oben in die Schächte schieben, vorn zuerst. Hinten mit leichter Vorspannung einfädeln. Ein Tropfen Silikonkleber im Schacht sichert sie; zum Tauschen herausziehen.
5. **Test im Dunkeln:** Schwanzteil mit der Hand schnell hin und her biegen: Die gedehnte Sehne muss grün aufleuchten. Vorher kurz ins Dunkle halten, damit kein normales Nachleuchten stört.
6. Haken an den Sprengringen der beiden Bauchösen. **Einzelhaken-Option:** zwei Einzelhaken mit Spitze nach oben.

## Parameter

| Parameter | Standard | Wirkung |
|---|---|---|
| `xa`, `w` | 9,5 / 8,5 mm | Ankerlage: größeres w = mehr Dehnung je Grad, kürzeres xa = mehr Dehnung, aber höheres Moment |
| `eps0` | 8 % | Vorspannung (hält die entlastete Sehne gestreckt) |
| `bh`, `bt` | 4 / 1,2 mm | Sehnenhöhe und -dicke (Leuchtfläche vs. Steifigkeit) |
| `vang`, `gap` | 22°, 2 mm | Gelenkspalt; Anschlag bei ≈ ±40° |
| `turn` | 0 | nur Darstellung |
| `part` | `all` | `all`, `top`, `front_right`, `front_left`, `tail_right`, `tail_left`, `mold` |

**Geprüft:** Alle 5 STL wasserdicht, je 1 Körper. Wandstärke an Draht und Stiften ≥ 1,2 mm, abgesehen von den gewollten Öffnungen (Ankerschächte, Sehnennuten, Gelenk, Drahtaustritte).

## Offene Punkte

- **Helligkeit:** Mechanolumineszenz ist schwach. Sie ist bei Nacht, in der Tiefe und im Trübwasser sichtbar, bei Tageslicht vermutlich nicht. Wie hell weiches Silikon (00-30) bei 15–25 % Dehnung leuchtet, ist ungetestet; härteres Silikon leuchtet heller, bremst aber den Schwanz.
- Die Leuchtschwelle von 10 % ist eine Annahme. Unter der Schwelle gibt es kaum Licht, darüber nimmt es mit Dehnung und Dehnrate zu.
- Bezugsquelle und Körnung des ZnS:Cu-Pulvers beeinflussen die Helligkeit stark (Mechanolumineszenz-Qualität).
- Haltbarkeit der Sehnen (Einreißen an den Ankerblöcken, Hechtzähne): Ersatz-Sehnen vorhalten.
- Ob Fische auf das Blitzen positiv reagieren oder es scheuen, ist ungetestet.

## Ideen für Varianten

- **Drei Glieder** mit zwei Sehnenpaaren: Die Blitze laufen als Welle nach hinten.
- Sehne als **Seitenlinie** über die volle Länge eines weichen TPU-Körpers.
- Mehr Leuchtstoff an der Oberseite (zur Rute hin sichtbar) als **Bissanzeiger in der Nacht** beim Schleppen.
- Leuchtstoff mit anderer Dotierung (ZnS:Mn, orange) für eine zweifarbige Version.

*Lizenz: CC BY-SA 4.0*
