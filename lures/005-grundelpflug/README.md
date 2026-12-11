# 005 – Grundelpflug

![Vorschau](preview.png)

## Konzept
Ein Grundköder in Form einer **Schwarzmundgrundel**. Diese Grundel ist in Rhein, Elbe, Donau und Ostsee heute Hauptbeute von Zander und Barsch. Unter dem Kinn sitzt eine breite **Pflugschaufel**. Schleppt oder faulenzt man den Köder über Sand und Schlamm, greift die Schaufelkante in den Grund. Der Staudruck im Maul drückt das aufgewirbelte Sediment durch **zwei Kanäle im Kopf** nach oben und hinten. Die Wolken treten an den Kanalöffnungen hinter den Augen aus, ungefähr dort, wo Grundeln ihre Kiemenwolke ausstoßen. Unterstützt wird der Fluss vom Unterdruck über der gewölbten Kopfoberseite. Bei jedem Ruck entsteht so eine kleine Sedimentfahne, wie bei einer Grundel, die den Boden durchwühlt. Raubfische orten diese Fahnen über die Seitenlinie und mit den Augen. Der Haken reitet mit der Spitze nach oben auf dem Rücken und hängt deshalb seltener am Grund.

## Was ist neu?
- **Kernidee:** Ein Köder, der Sediment *gezielt einsammelt und durch innere Kanäle als Wolke ausstößt*. Die Kanäle führen vom Maul zu Austrittsöffnungen hinter den Augen und sind nur im 3D-Druck als Hohlkanäle im Kopf herstellbar.
- **Abgrenzung:**
  - *Football-Jigs* und *Bottom-Crawler* wirbeln Grund nur zufällig auf, über ihren Kopf oder Kufen.
  - *Tieftauchende „Plow“-Wobbler* haben nur den Namen gemeinsam. Sie graben mit der Tauchschaufel und leiten kein Sediment.
  - *Grundel-Gummiköder* imitieren die Form, haben aber keine Funktion für Sedimentwolken.
  - Patente für Grundköder (z. B. US12382940) beschreiben Kufen gegen Hänger und keine Wolkenbildung.
- **Recherche (11.12.2026):**
  - Gesucht wurde nach „fishing lure plow scoop kicks up sediment mud cloud bottom dragging design“. Gefunden wurden keine Köder mit Sedimentkanälen, nur Bottom-Crawler-Patente und Plow-Wobbler.
  - Verworfen wurde ein Köder, der auf einer Korkenzieherbahn läuft. Dafür gibt es eine Patentanmeldung (US 2022/0394962) und US5121567.

## Steckbrief
| | |
|---|---|
| Kategorie | Grundköder / Bottom-Crawler |
| Zielfisch | Zander, Barsch; in Flüssen auch Rapfen, Döbel, Aal und Quappe |
| Länge / Breite / Höhe | 89 mm (mit Schwanz) / 19 mm / 18 mm + 1,6 mm Bauchplatte |
| Gewicht (berechnet) | ≈ 16 g (PETG, 100 % Füllung, 2 Stahlkugeln Ø 8, Draht, Haken) |
| Verhalten | **sinkend**, netto ≈ +6,7 g im Wasser; steht stabil auf Kufe und Schaufelkante |
| Gewässer / Technik | Sand- und Schlammgrund, Hafenbecken, Buhnenfelder; Schleifen, Faulenzen, Zupfen |

Physik-Check (trimesh):
- Beide Teile sind wasserdicht und bilden saubere Volumen. Die Sedimentkanäle sind offen und zählen nicht zum Auftrieb.
- Die Stahlkugeln liegen ganz unten, z = 0–8 mm, die Schnuröse sitzt oben auf dem Kopf. Der Zug drückt deshalb die Schaufel nach vorn-unten in den Grund. Auf der Kufe liegt der Köder kippstabil.
- Für den Strömungsantrieb: Bei 0,2 m/s Schleppgeschwindigkeit beträgt der Staudruck am Maul ≈ 20 Pa. Weil der ganze Kanal unter Wasser liegt, muss dieser Druck nur die Reibung im Kanal und den kleinen Dichteüberschuss der Schwebstoffe überwinden. Für feinen Schlamm und Schluff reicht das; grober Sand bleibt eher in der Schaufel liegen.

## Druckeinstellungen
- **PETG** wegen der Schlagfestigkeit am Grund, 0,2 mm Schichthöhe.
- **Körper** `stl/005-grundelpflug-body.stl`:
  - Lage: Bauch auf dem Bett, ohne Stützen.
  - Die Kanäle haben einen **rautenförmigen Querschnitt**. Ihre Decke ist überall 45° geneigt, deshalb druckt der Kopf sauber ohne Stützen.
  - 3 Perimeter, 100 % Füllung für maximales Gewicht. Für langsameres Absinken 40 % Füllung.
- **Bauchplatte** `stl/005-grundelpflug-belly.stl`:
  - Lage: glatte Seite auf dem Bett, Kufen oben, ohne Stützen.
  - Füllung 100 %.

## Teile & Montage
**Stückliste:**
- 2 Stahlkugeln Ø 8 mm
- 12 cm Edelstahldraht Ø 0,8 mm
- 2 Stücke 1,75-mm-Filament à 4 mm als Passstifte
- 1 Sprengring Gr. 2
- 1 Einzelhaken Gr. 1–2 mit Silikon-Hakenstopper, schonhakig empfohlen
- 2K-Epoxidkleber, Lack (dunkel marmoriert mit schwarzem Fleck auf der ersten Rückenflosse wie die Schwarzmundgrundel)

**Montage:**
1. Den Draht U-förmig biegen: an der Schnuröse 8 mm vom Maul nach oben, 42 mm Bauchrinne, an der Hakenöse wieder nach oben. Abstand der Schenkel: 42 mm.
2. Den Draht von unten in die Rinne einlegen, sodass beide Schenkel oben herausstehen. Die Kugeln in die Taschen legen und die Passstifte setzen.
3. Die Bauchplatte aufkleben und die Nahtkante umlaufend versiegeln. Die Maulöffnung und die Kanäle müssen frei bleiben; mit einem 4-mm-Holzstäbchen prüfen.
4. Oben die Schnuröse (auf dem Kopf) und die Hakenöse biegen. Die Hakenöse tritt an der zweiten Rückenflosse aus.
5. Den Haken per Sprengring einhängen, mit der Spitze nach oben. Den Schenkel mit einem Silikonstopper am Rücken anlegen.
6. Lackieren. Kanäle und Maul nicht zulackieren.

## Parameter zum Anpassen
| Variable | Wirkung |
|---|---|
| `mouth_w`, `mouth_h` | Maulgröße: größer heißt mehr Sediment und mehr Widerstand |
| `scoop_drop` | Wie tief die Schaufelkante greift (1–2,5 mm) |
| `duct_d`, `duct_out` | Kanalquerschnitt und Lage der Austrittsöffnung |
| `ball_d`, `balls_x` | Gewicht und Trimm |
| `prof` | Körperform |

## Ideen für Varianten
- Austrittsöffnungen mit Lockstoff-Depot: Das Sediment reißt bei jedem Ruck etwas Lockstoff mit.
- Eine Krebs-Variante, die die Wolke nach vorne ausstößt, wie ein flüchtender Krebs.
- Eine Version für Kies: Schaufel mit Rechenzinken statt geschlossener Kante.
