# 038 – Wirbelringkanone

![Vorschau: schlanker Twitchbait mit runder Heckdüse und zwei Bauchösen](preview.png)
![Längsschnitt: geneigte Bohrung mit Kolbenkugel (vorn = Ruhelage, blass = Hubende), Kegel und Düsenrohr zum Heck, Entlüftung nach oben, Kopf-Luftkammer, Wolfram, Drahtdurchzug](mechanik.png)

## Konzept
Ein Twitchbait, der **bei jedem Rutenschlag einen Wirbelring nach hinten schießt**, wie ein Rauchring, nur unter Wasser.

Im Körper liegt eine schwere Kugel als **Trägheitskolben** in einer Bohrung. Beim Ruck nach vorn bleibt die Kugel zurück und drückt das Wasser hinter sich durch eine scharfkantige Heckdüse. Dieser kurze Stoß ist so bemessen, dass **genau ein kompakter Wirbelring** entsteht: Das Verhältnis von Stoßlänge zu Düsendurchmesser liegt bei L/D ≈ 3,9, nahe der „Formationszahl“ ≈ 4.

Der Ring wandert von selbst weiter nach hinten. Trifft er einen **Nachläufer**, spürt der Fisch ihn als deutlichen Druck- und Strömungspuls im Seitenlinienorgan, auch wenn der Köder schon wieder stillsteht.

Beim Abbremsen nach dem Ruck und in der Pause rollt die Kugel durch die Neigung der Bohrung (10°, vorn tiefer) wieder nach vorn. Dabei saugt sie die Kammer langsam und wirbelarm über die Düse wieder voll. An beiden Hubenden klickt die Kugel zusätzlich.

## Was ist neu?
- **Kernidee:** Ein Köder als **Wirbelring-Generator**: Ein passiver Trägheitskolben ist über das Hub-Düsen-Verhältnis gezielt auf die Formationszahl ausgelegt (Gharib, Rambod & Shariff 1998, *J. Fluid Mech.* 360). Bei L/D ≈ 4 nimmt der Ring die maximal mögliche Zirkulation auf, ohne dass ein nachlaufender Strahl folgt. Das ergibt einen kompakten, weit tragenden Puls statt eines verwirbelnden Strahls.
- **Abgrenzung (Markt-Check):**
  - Für einen Angelköder, der Wirbelringe erzeugt, fand ich weder Produkt noch Patent.
  - Pumpende Kolben gibt es in Ködern für Farbeffekte ([US4676020](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/4676020)).
  - Schallköder nutzen Wandler ([US4805339](https://patents.google.com/patent/US4805339)).
  - Wirbelring-Geräte gibt es außerhalb des Angelns, z. B. [US8556674](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/8556674) (Unterwasser-Wirbelringkanone, aktiv betrieben).
  - Abgrenzung im eigenen Katalog: 034 Knallkrebs erzeugt einen Knall durch Kavitation bzw. Schnappen, 019 Wallerherz eine kontinuierliche Pumpströmung, 012 Pusteblume einen gebundenen Wirbelring zum Bremsen beim Fallen. Hier wird dagegen ein **freier** Ring als Fernsignal ausgestoßen.
- **Verworfen:**
  - Feder als Rückstellung (TPU ermüdet und lagert sich in der Bohrung) → Neigung und Abbremsen erledigen die Rückstellung.
  - Rückschlagklappe am Einlass: unnötig, weil das Ansaugen durch die Düse als Senkenströmung keinen Ring bildet.

## Physik in Zahlen
| Größe | Wert |
|---|---|
| Kolbenkugel / Bohrung / Hub | Ø10 / Ø10,4 / 6 mm |
| Ausgestoßenes Volumen | ≈0,51 ml |
| Düse D | Ø5,5 mm, scharfkantiger Austritt |
| Stoßlänge L = Hub·(D_Bohrung/D)² | ≈21,5 mm → **L/D ≈ 3,9** (Formationszahl ≈ 4) |
| Antriebsdruck bei 40 m/s² Ruck, Stahlkugel | (ρ_K − ρ_W)·V·a / A ≈ 1,7 kPa → Strahl ≈1,8 m/s |
| … mit Wolframkugel Ø10 | ≈4,5 kPa → Strahl ≈3,0 m/s |
| Ringgeschwindigkeit (≈0,4–0,5 × Strahl) | ≈0,8 m/s (Stahl) / ≈1,3 m/s (Wolfram) |
| Stoßdauer | ≈12 ms, also deutlich kürzer als ein Rutenschlag (≈100 ms): Der Hub läuft vollständig durch |
| Rückstellung (nur Neigung, ohne Abbremsen) | ≈1,5 m/s² entlang der Bohrung → ≈0,1–0,2 s |
| Leckspalt um die Kugel (Ringspalt 0,2 mm) | ≈6,4 mm² gegenüber 23,8 mm² Düse (≈27 % – mindert den Strahl etwas; Bohrung Ø10,2 halbiert den Spalt) |

**Masse und Auftrieb** (Auftrieb = Feststoff + Luftkammer, die Kanone ist geflutet):

| Ausführung | Masse | Auftrieb | Ergebnis |
|---|---|---|---|
| PLA 100 %, Stahlkugel | 22,8 g | 14,3 g | sinkt mit −8,5 g |
| PLA 100 %, Wolframkugel | 28,8 g | 14,3 g | sinkt mit −14,5 g (Meer/Strom) |
| **PLA 3 Perimeter + 40 % Gyroid, Stahlkugel** | **≈16,7 g** | 14,3 g | **langsam sinkend, −2,4 g** (empfohlen) |

Der Schwerpunkt liegt ≈1,3 mm unter der Auftriebsmitte, der Köder steht also aufrecht stabil. Die Kugel verlagert sich bei jedem Ruck um 6 mm nach hinten. Dabei hebt sich kurz der Kopf, was den Ausbruch nach oben verstärkt.

## Steckbrief
| | |
|---|---|
| Kategorie | Twitchbait / Jerkbait (lippenlos), langsam sinkend |
| Zielfisch | Hecht, Barsch, Zander, Rapfen, Wolfsbarsch (besonders für Nachläufer) |
| Länge / Gewicht | 85 mm / ≈17 g (Stahl, 40 % Infill) |
| Laufverhalten | Bei jedem Twitch kurzer Ausbruch nach oben, Klick, und ein Wirbelring läuft hinten weg. In der Pause rollt die Kugel mit zweitem Klick nach vorn. Gleichmäßiges Einholen: ruhiger Lauf ohne Ringe. |

## Druckeinstellungen
- PLA oder PETG, 0,2 mm Schichthöhe, **3 Perimeter, 40 % Gyroid**, 4 Boden- und Deckschichten.
- Beide Hälften flach auf der Teilungsfläche, **ohne Stützen**. Bohrung, Kegel, Düse und Entlüftung sind halbe Kanäle in der Teilungsebene.
- Die **Düsenkante** am Heck scharf lassen, nicht verrunden oder dick lackieren. Die scharfe Kante löst den Ring sauber ab.
- Teile:
  - `stl/038-wirbelringkanone-right.stl`
  - `stl/038-wirbelringkanone-left.stl`

## Teile & Montage
1. Bohrungshälften glätten (feines Schleifpapier um einen 10-mm-Stab). Die Kugel muss frei rollen.
2. Edelstahldraht Ø1,2 mm nach `wmain` biegen: Schnuröse an der Nase, zwei Bauchösen (x = 14 und x = −16), hinten ansteigend auslaufen lassen. Den Draht in die Nut einer Hälfte legen.
3. 2× Wolfram Ø5 in die Kopfsitze legen, die **Kolbenkugel Ø10** (Stahl oder Wolfram) in die Bohrung.
4. Vier Pins aus 1,75-mm-Filament setzen und die Hälften mit 2K-Epoxid verkleben. **Die Bohrung muss frei von Kleber bleiben**: Kleber nur außen an den Rand auftragen.
5. Grundieren und lackieren. Düse und Entlüftung oben am Kopf freihalten.
6. Haken über Sprengringe an beide Bauchösen. Für Hecht empfiehlt sich ein Einzelhaken hinten.
7. Test im Eimer oder Aquarium: Ein Tropfen Lebensmittelfarbe vor der Düse macht den Ring nach einem Ruck sichtbar.

## Parameter
| Parameter | Bedeutung |
|---|---|
| `ball_d`, `stroke` | Kolben und Hub: zusammen mit `noz_d` ergibt das L/D |
| `noz_d` | Düse: kleiner = längerer Stoß (L/D steigt, über ≈4 folgt ein Nachstrahl) |
| `incl` | Neigung der Bohrung: größer = schnellere Rückstellung |
| `vent`, `vent_d` | Entlüftung vor der Kugel |
| `balls`, `air`, `air_k` | Trimm |

**Geprüft:**
- Beide Hälften sind wasserdicht (watertight), gültige Volumenkörper und jeweils ein Körper.
- Wandstärke ≥1,2 mm an allen Kanälen und Sitzen, außer an den beabsichtigten Öffnungen (Düse, Schnuröse, Entlüftung, Bauchösen, Pins). Gemessen mit 16 000 Stichproben.
- Formationszahl: L/D = 6 · (10,4/5,5)² / 5,5 = 3,90.

## Offene Punkte
- Ringreichweite und -stärke sind geschätzt. Ein Farbtest im Aquarium soll die Reichweite in Körperlängen zeigen.
- Ob die Neigung allein die Kugel bei schneller Twitch-Folge rechtzeitig zurückbringt, ist ungeprüft. Sonst eine stärkere Neigung (`incl` 15°) wählen.
- Eine Fuge in der Bohrung (Teilungsebene) erhöht die Leckage, also sauber verkleben und glätten.
- Ein Wolframkolben ist kräftiger, aber der Köder sinkt dann schnell.

## Ideen für Varianten
- **Lockstoff-Ringe:** Ein Lockstoff-Gel vor der Düse wird bei jedem Stoß als Paket im Ring mitgenommen, mit Duft über Distanz.
- **Doppelkanone:** zwei kleinere Düsen schräg nach hinten-unten. Die Ringe laufen dann zum Grund, wo Zander stehen.
- **Topwater-Version:** Die Düse knapp unter der Oberfläche erzeugt einen sichtbaren Wirbelring-„Kuss“ an der Wasseroberfläche.

*Lizenz: CC BY-SA 4.0*
