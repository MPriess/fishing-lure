# 007 – Jalousiefisch

![Vorschau](preview.png)

| Seitenansicht aufrecht (0°): durchsichtig | Seitenansicht gerollt (25°): geschlossen |
|---|---|
| ![0°](side_0deg.png) | ![25°](side_25deg.png) |

## Konzept
Ein sinkender Twitchbait für Hecht, Zander und Barsch. Sein Mittelteil ist **kein geschlossener Körper**, sondern ein Skelett: waagerechte Lamellen wie bei einer Jalousie, dazu dünne Querrippen. Steht der Köder aufrecht, schaut ein Raubfisch von der Seite **durch ihn hindurch**. Zu sehen sind dann nur Kopf, Schwanz und ein paar feine Linien. Beim Twitchen rollt der Köder um seine Längsachse. Ab etwa **18° Rollwinkel** schieben sich die Lamellen für den seitlichen Betrachter zu einer **geschlossenen, blitzenden Fläche** zusammen. Mit jedem Schlag *taucht der Fisch auf und verschwindet wieder*, wie bei einem Stroboskop. Das Wasser, das zwischen den Lamellen hindurchschießt, erzeugt zusätzlich Druckwellen und ein Rauschen.

## Was ist neu?
- **Kernidee:** Die Sichtbarkeit der Silhouette hängt vom Rollwinkel ab und entsteht allein durch die Geometrie. Das ist ein Jalousie- bzw. Lamellen-Effekt am Fischkörper. Das Skelett lässt sich nur additiv herstellen; spritzgegossen ginge es nicht.
- **Abgrenzung:**
  - *Transparente Köder*, z. B. Glas- oder Ghost-Dekore, sind immer gleich durchsichtig.
  - *Köder mit Hohlkammer* (US7716868) zeigen ein Objekt hinter einem Fenster.
  - *Lichtdurchlässige Körper* (US8042298) arbeiten mit Licht und nicht mit der Silhouette.
  - *Lamellen an Spinnerblättern* (US11930796) bewegen Wasser, ändern aber nicht die Sichtbarkeit eines Körpers.
- **Recherche (11.12.2026):**
  - Gesucht wurde nach „fishing lure open skeleton body louvers slats see-through silhouette changes when rolling“. Gefunden wurden die oben genannten Patente, aber kein Lamellenkörper mit winkelabhängiger Silhouette.
  - Verworfen wurde ein Gleitköder mit Schwappkammer. Flüssigkeitsgefüllte Köder mit Wirkung auf die Aktion gibt es bereits (US5044110, US4257182).

## Funktionsprinzip in Zahlen
- Lamellenabstand 3,5 mm, Lamellendicke 1,0 mm, die Sichtlücke beträgt also 2,5 mm. Die halbe Körperbreite im Lamellenbereich liegt bei 5,5–8 mm.
- Geschlossen wirkt die Fläche, sobald *halbe Breite · sin(Rollwinkel) ≥ Lücke* gilt. Das ist bei **≈ 18–27°** erreicht, ein typischer Rollwinkel für Twitchbaits. Die Renderbilder oben zeigen 0° und 25°.
- Von unten gesehen sind die Lamellen immer geschlossen. Für angreifende Fische von unten bleibt die Silhouette also stabil, und der Stroboskop-Effekt wirkt seitlich.

## Steckbrief
| | |
|---|---|
| Kategorie | Twitchbait / Jerkbait mit Tauchschaufel |
| Zielfisch | Hecht, Zander, Barsch (große) |
| Länge / Höhe / Breite | 122 mm (mit Flosse) / 31 mm / 17 mm |
| Gewicht (berechnet) | ≈ 22 g (Kopf und Schwanz mit 20 % Füllung, 1 Stahlkugel Ø 8) bis 29 g (100 % Füllung, 2 Kugeln) |
| Verhalten | **sinkend**; empfohlen +3,3 g netto (langsam sinkend). Lauftiefe über die Tauchschaufel 0,5–1,5 m |
| Gewässer / Technik | Twitchen und Jerken mit Pausen; im Freiwasser, über Krautbänken, an Kanten |

Physik-Check (trimesh):
- Alle Teile sind wasserdicht und bilden saubere Volumen. Jede Hälfte ist ein zusammenhängender Körper.
- Volumen: Kopf 6,4 cm³, Schwanz 1,1 cm³, Lamellenwerk 9,7 cm³.
- Das Lamellenwerk ist wegen der dünnen Wände zwangsläufig massiv. Deshalb über die Füllung von Kopf und Schwanz und die Kugelzahl trimmen:

| Füllung Kopf/Schwanz | Kugeln Ø 8 | Gesamt | Netto im Wasser |
|---|---|---|---|
| 20 % | 1 (vorn) | 21,9 g | +3,3 g (langsam sinkend, **empfohlen**) |
| 20 % | 2 | 24,0 g | +5,4 g |
| 100 % | 1 | 26,8 g | +8,2 g |
| 100 % | 2 | 28,9 g | +10,3 g |

## Druckeinstellungen
- PETG oder PLA, 0,2 mm Schichthöhe. Die Lamellen sind 1,0 mm dick, das sind 2 Linien mit der 0,5-mm-Breite einer 0,4-mm-Düse; alternativ `slat_t = 1.2` setzen.
- **Hälften** `007-jalousiefisch-right.stl` und `007-jalousiefisch-left.stl` mit der Teilungsfläche aufs Bett legen. **Alle Lamellen und Rippen stehen dann senkrecht**, es gibt keine Überhänge und keine Stützen.
  - Kopf und Schwanz: 3 Perimeter, 20 % Füllung.
- **Tauchschaufel** `007-jalousiefisch-lip.stl` flach drucken, 100 % Füllung, PETG. Klar-transparentes PETG passt optisch.

## Teile & Montage
**Stückliste:**
- 16 cm Edelstahldraht Ø 1,0 mm (Hecht!) oder Ø 0,8 mm
- 1–2 Stahlkugeln Ø 8 mm
- 3 Stücke 1,75-mm-Filament à 5 mm als Passstifte
- 2 Sprengringe Gr. 4
- 2 Drillinge Gr. 4, oder Einzelhaken Gr. 1/0; schonhakig und für Hecht ohne Widerhaken empfohlen
- 2K-Epoxid, Lack

**Montage:**
1. Den Draht biegen: eine Schnuröse vorn, eine Abzweigung zur Bauchöse an der verstärkten Rippe (x = 52 mm) und eine Schwanzöse. Am einfachsten als zwei Drahtstücke: das Hauptstück und ein Bauchstück mit Wickelöse um das Hauptstück.
2. Den Draht, die Kugel(n) und die Passstifte in die rechte Hälfte legen und die linke aufkleben. Kleber nur auf Kopf, Schwanz, Rippen und Leisten geben, **nicht auf die Lamellenkanten**, damit die Spalte frei bleiben.
3. Die Tauchschaufel in den Schlitz an der Kinnspitze kleben. Sie ist 25° nach unten geneigt.
4. Lackieren: Kopf und Schwanz naturfarben (Rotauge, Barsch). Die Lamellen **beidseitig hochglänzend silbern oder chromfarben**, damit sie im geschlossenen Zustand blitzen. Vorsicht beim Lackieren, die Spalte dürfen nicht zulaufen; am besten Airbrush verwenden.
5. Haken einhängen.

## Parameter zum Anpassen
| Variable | Wirkung |
|---|---|
| `pitch`, `slat_t` | Kleinere Lücke: Die Fläche schließt schon bei kleinerem Rollwinkel |
| `rib_dx` | Rippenabstand: weniger Rippen machen den Köder durchsichtiger, aber weniger steif |
| `rim` | Breite der Rücken- und Bauchleiste |
| `lip_ang`, `lip_len` | Lauftiefe und Rollfreudigkeit |
| `balls` | Gewicht und Trimm |
| `prof` | Körperform |

## Ideen für Varianten
- Schräge Lamellen (z. B. 15° vorgeneigt): Der Köder ist von der einen Seite offen und von der anderen geschlossen. Dadurch blitzt er in jedem Wobbelzyklus abwechselnd links und rechts.
- Lamellen aus fluoreszierendem PETG, die in trübem Wasser im geschlossenen Zustand aufleuchten.
- Eine Barsch-Version mit 60 mm Länge und `pitch = 2.5`.
