# 003 – Wirbelharfe

![Vorschau](preview.png)

## Konzept
Ein lippenloser Schwimmköder mit **austauschbarem Wirbelkiel**. Unter dem Bauch steckt ein senkrechter Rundstab. Wird der Köder eingeholt, lösen sich hinter dem Stab abwechselnd links und rechts Wirbel ab. Dieses Muster heißt Kármánsche Wirbelstraße und ist dasselbe Muster, das ein Fisch hinter einem Stein in der Strömung erzeugt. Jeder abreißende Wirbel stößt den Köder seitlich an. Weil der Stab unter dem Schwerpunkt sitzt, **schaukelt der Körper im Takt der Wirbel**, und die Flanken blitzen. Die Frequenz folgt der Strouhal-Beziehung **f ≈ 0,2 · v / D**. Durch Tauschen des Stabs „stimmt“ der Angler den Köder wie eine Saite: Ein dünner Stab gibt ein hohes, feines Zittern, ein dicker Stab ein tiefes, schweres Pumpen.

## Was ist neu?
- **Kernidee:** Die Aktion des Köders kommt nicht aus einer Tauchschaufel, einem Blatt oder einer flachen Stirn, sondern aus einem gezielt dimensionierten Wirbelablöser. Seine Frequenz lässt sich vorhersagen und mit einem Steckteil wechseln.
- **Abgrenzung:**
  - *Lipless-Vibrationsköder* bekommen ihre Frequenz über die Stirnform. Sie ist fest eingebaut und nicht berechnet.
  - *Wobbler mit Wechselschaufeln* ändern Lauftiefe und Ausschlag, nutzen aber kein Wirbelstraßen-Prinzip.
  - *Rudderköder* mit Klickmechanik (US6122854) oder geschwindigkeitsabhängigem Ruder (US8099899) steuern die Laufrichtung und erzeugen keine Frequenz.
- **Recherche (11.12.2026):**
  - Gesucht wurde nach „Kármán vortex street fishing lure Strouhal tuned frequency lateral line“. Gefunden wurde nur Fachliteratur zur Seitenlinie: Fische erkennen Wirbelstraßen und passen sogar ihren Schwanzschlag an deren Frequenz an ([Liao & Akanyeti 2017](https://pure.aber.ac.uk/ws/files/22458263/MTS_2017_4Pure.pdf)). Einen Köder, der dieses Prinzip abstimmbar nutzt, gab es nicht.
  - Verworfen wurden zwei Alternativen:
    - ein bistabiles Klick-Ruder, das es als Patent schon gibt (US6122854)
    - ein Köder, der sich über eine Querachse überschlägt (US1698151, US6820365)

## Frequenztabelle (Strouhal-Zahl ≈ 0,2)
| Stab-Ø | 0,3 m/s (langsam) | 0,5 m/s (normal) | 0,8 m/s (zügig) | Einsatz |
|---|---|---|---|---|
| 6 mm  | 10 Hz | 17 Hz | 27 Hz | Forelle, Barsch, klares Wasser |
| 8 mm  | 7,5 Hz | 12,5 Hz | 20 Hz | Allround, Barsch und Zander |
| 10 mm | 6 Hz | 10 Hz | 16 Hz | Zander, trübes Wasser |
| 12 mm | 5 Hz | 8 Hz | 13 Hz | Hecht, Wels, maximaler Druck |

Diese Frequenzen liegen im Empfindlichkeitsbereich der Seitenlinie von Raubfischen, etwa 1–100 Hz. Der *Stopfen* verschließt die Buchse, dann läuft der Köder als ruhiger Gleiter.

## Steckbrief
| | |
|---|---|
| Kategorie | Lipless-Swimbait / Vibrationsköder |
| Zielfisch | Barsch, Zander, Hecht (je nach Kiel) |
| Länge / Höhe / Breite | 88 mm (mit Flosse) / 22 mm / 14 mm, Kiel 16 mm |
| Gewicht (berechnet) | **Variante „sinkend“** (100 % Füllung, 2 Kugeln, Kiel 8): ≈ 17 g, netto +4,7 g im Wasser. **Variante „schwimmend“** (3 Perimeter, 15 % Füllung, 2 Kugeln): ≈ 9,3 g, Auftrieb −2,7 g. |
| Verhalten | Je nach Füllung **sinkend** (Mittelwasser, Grund) oder **schwimmend** (Wake-Bait direkt unter der Oberfläche) |
| Gewässer / Technik | Gleichmäßiges Einholen; das Tempo bestimmt die Frequenz |

Physik-Check (trimesh):
- Alle sieben Teile sind wasserdicht und bilden saubere Volumen.
- Das Körpervolumen beträgt 10,8 cm³. Das Auftriebszentrum liegt auf der Längsachse (z ≈ 0).
- Kugeln (z −4 bis −5) und Kiel liegen darunter. Der Köder richtet sich deshalb selbst auf, und der Kiel hängt nach unten.

## Druckeinstellungen
- PLA oder PETG, 0,2 mm Schichthöhe.
- **Körperhälften** `003-wirbelharfe-right.stl` und `003-wirbelharfe-left.stl` mit der Teilungsfläche aufs Bett legen, ohne Stützen. Die Füllung bestimmt das Verhalten (siehe Steckbrief):
  - 100 % für die sinkende Variante
  - 3 Perimeter mit 15 % Gyroid für die schwimmende Variante
- **Kiele** `kiel-d6/-d8/-d10/-d12` und den **Stopfen** stehend drucken, Zapfen nach oben, ohne Stützen.
  - Material: PETG, damit der geschlitzte Rastzapfen federt.
  - 100 % Füllung, damit die Kiele formstabil bleiben.

## Teile & Montage
**Stückliste:**
- 12 cm Edelstahldraht Ø 0,8 mm
- 2 Stahlkugeln Ø 6 mm
- 2 Stücke 1,75-mm-Filament à 5 mm als Passstifte
- 1 Sprengring Gr. 2
- 1 Einzelhaken Gr. 2–4, schonhakig empfohlen
- 2 Klebeaugen Ø 4,5 mm
- 2K-Epoxidkleber, Lack

**Montage:**
1. Den Draht L-förmig biegen: vorne eine Schnuröse, dann 61 mm gerade, dann ein 90°-Knick nach unten. Die Hakenöse erst nach dem Einlegen biegen.
2. Kugeln, Passstifte und Draht in die rechte Hälfte legen, dabei die Buchse frei lassen. Mit Epoxid verkleben und die Nahtkante umlaufend versiegeln.
3. Die Hakenöse unter dem Bauch biegen und den Sprengring mit dem Einzelhaken einhängen.
4. Lackieren und die Augen setzen.
5. Den gewünschten Kiel in die Bauchbuchse drücken, bis der Rastwulst einschnappt. Zum Wechseln mit einer Zange gerade herausziehen.

Beim Schaukeln schwingt der Kiel seitlich, der Haken sitzt hinten. Kiel und Haken behindern sich deshalb nicht. Der Kiel wirkt außerdem als Krautschutz für den Bauch.

## Parameter zum Anpassen
| Variable | Wirkung |
|---|---|
| `keel_d` | Stab-Ø und damit die Frequenz (siehe Tabelle) |
| `keel_h` | Stablänge: länger heißt stärkerer Ausschlag |
| `keel_x` | Kiel weiter vorne: mehr Kopfschütteln; weiter hinten: Schwanzschlag |
| `balls` | Lage der Gewichtstaschen, bestimmt Trimm und Sinkrate |
| `prof` | Rumpfform (Stützstellen) |

## Ideen für Varianten
- Ein Doppelkiel mit zwei verschieden dicken Stäben hintereinander erzeugt eine Schwebung aus zwei Frequenzen.
- Ein Stab mit spiraliger Wendel unterdrückt die Wirbelstraße. Er dient als „Stumm-Kiel“ für den direkten Vergleich am Wasser.
- Ein Kiel aus TPU schwingt selbst mit. Trifft die Wirbelfrequenz seine Eigenfrequenz, entsteht Resonanz (lock-in).
