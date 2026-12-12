# 060 – Grundpaddler

![Grundpaddler – Grundel](preview.png)

> **„Je langsamer, desto mehr Staub.“**

## Konzept
Eine Grundel-Imitation für das **Winter-Barschangeln über Grund** (Texas-, Free- oder Carolina-Rig mit kurzem
Vorfach) mit einem **gedruckten Schaufelrad unter dem Bauch**. Beim langsamen Schleppen rollt das Rad am Grund
ab. Seine 8 Rippen nehmen Schlamm in den Taschen mit und werfen ihn hinter dem Köder hoch. So entsteht eine
kleine, fortlaufende Fresswolke, wie bei einer Grundel oder einem Krebs, der im Schlamm wühlt.

**Warum das im Winter beim Barsch funktioniert:** Im kalten Wasser stehen Barsche am Grund und nehmen vor allem
bodennahe, langsame Beute: Grundeln, Krebse, Zuckmückenlarven. Die übliche Winterführung ist Schleichen mit
1–5 cm/s. Köder, die Sediment über Staudruck oder Schaufeln aufwirbeln, brauchen dafür Tempo. Beim
Grundpaddler hängt die Wolke dagegen **nur am Weg und nicht an der Geschwindigkeit**. Er wirbelt auch bei
1 cm/s, und die Wolke bleibt im kalten, ruhigen Wasser lange stehen. Barsche orten so eine Spur über die
Seitenlinie und optisch.

![Mechanik](mechanik.png)

## Was ist neu?
- **Kernidee:** **Bodenkontakt als Antrieb**: Ein am Grund abrollendes, gedrucktes Schaufelrad erzeugt eine
  wegproportionale Sedimentspur (8 Taschen je Umdrehung, 2 Taschen je cm Weg), unabhängig vom Tempo, also
  gerade bei Wintertempo.
- **Abgrenzung (Markt-Check):** *Markt-Check ohne Online-Recherche (Nutzervorgabe), aus Fachwissen.*
  - Bekannt sind Grundbleie und Football-Jigs, die beim Schleifen Sediment aufwirbeln (Kontakt durch Gleiten,
    nicht abrollend) und Köder mit Schaufeln oder Lippen, die vom Tempo abhängen.
  - Ein vom Grund angetriebenes Schaufelrad am Köder ist mir nicht bekannt.
  - Im Repo arbeitet 005 Kinnschaufel mit Staudruck und braucht Tempo; 024 gräbt sich durch Vibration ein.
    Der Grundpaddler ist der erste Köder mit Bodenkontakt-Antrieb.

## Physik in Zahlen
Rechnung: [`rollen.py`](rollen.py). Masse und Volumen stammen aus den CAD-STLs, Körper aus Kupfer-Filament ρ ≈ 3,5.

| Zug | Drehzahl | Rippen/s | Sediment (30 % Taschenfüllung) |
|---|---|---|---|
| 1 cm/s | 0,24 U/s | 2,0 | ≈ 26 mm³/s |
| 2 cm/s | 0,49 U/s | 3,9 | ≈ 51 mm³/s |
| 3 cm/s | 0,73 U/s | 5,9 | ≈ 77 mm³/s |
| 5 cm/s | 1,22 U/s | 9,8 | ≈ 128 mm³/s |

- **Rollt statt rutscht:** 9,5 g des Gewichts liegen auf dem Rad. Das Haltemoment aus dem Bodengriff
  (μ_eff 0,5) beträgt 302 µN·m, der Widerstand aus Achsreibung (μ 0,3, Ø2,5) und Schlammpflügen 38 µN·m.
  Damit hat das Rad **8× Reserve**; auch bei μ_eff 0,3 und zähem Schlamm (150 Pa Fließgrenze) bleiben 3,9×.
- **Stand:** Der Köder steht auf Rad und Afterflossen-Kufe (Höhenunterschied 0,4 mm, praktisch waagrecht).
  Die Bauchflossen-Kufen enden 0,7–1,0 mm über Grund und fangen seitliches Kippen ab ≈ 20° ab.
- **Gewicht:** ≈ 18 g (Kupfer-Filament), im Wasser 12,6 g. In PETG wären es nur ≈ 7 g; das reicht nicht
  für sicheren Bodengriff.
- **Ösen:** Ringstege 2,2 × 3,6 mm je Seite, 15,8 mm². Kupfer-PLA mit ≈ 20 MPa und Biegeabschlag Faktor 3
  ergibt **≈ 105 N** (Ziel ≥ 100 N). Für mehr Reserve die Ösen in PETG drucken (siehe Varianten).

## Steckbrief
| | |
|---|---|
| Kategorie | Winter-Barsch / Grundköder (Texas-, Free-, Carolina-Rig) |
| Zielfisch | Barsch (Winter, Grund 3–12 m) |
| Länge / Gewicht | 62 mm inkl. Schwanz / ≈ 18 g |
| Teile | 2 Körperhälften (Kupfer-Filament), 1 Schaufelrad, 1 Achse (PETG), 2 Augen + 1 Einzelhaken #2–4, 1 Sprengring |
| Führung | Schleichen 1–5 cm/s, Pausen, gelegentlich anlupfen |

## Druckeinstellungen
- **Körper:** Kupfer-/Bronze-PLA, gehärtete Düse, 0,12 mm, 100 % Infill. Hälften liegend, ohne Stützen.
- **Rad und Achse:** PETG, 0,12 mm, Rad stehend (Achse senkrecht); die Rippen haben dann keine Überhänge.
  Laufspiel 0,35 mm.
- Augen in Kontrastfarbe.

## Teile & Montage
1. Achse durch die rechte Kufe, das Rad (mit Anlaufscheiben) und die linke Kufe stecken. Die Achse **nur in den
   Kufen** einkleben (Epoxid sparsam), das Rad muss frei laufen.
2. Beide Körperhälften mit den Passnoppen verkleben, dabei das Rad im Radkasten einschließen.
3. Prüfen: Das Rad dreht frei, und der Köder rollt auf dem Tisch beim Ziehen am Vorfach ab.
4. Einzelhaken mit Sprengring an die Rückenöse (Spitze nach oben), Vorfach an die Nasenöse.

## Parameter
`r_h`, `r_r`, `nrib`, `wb` (Rad: Größe, Rippenzahl, Breite, also Sediment je Weg), `ax` (Achslage und
Bodenfreiheit), `clr` (Laufspiel), `prof` (Körper), Farben `col_*`, `wheel_rot` (nur für Renderings).

**Geprüft:** Alle STLs dicht und je ein Körper. Keine Kollision zwischen Rad und Körper (4000 Stichproben).
Seitliche Wand am Radkasten mindestens 1,7 mm (Strahlverfolgung). Standpunkte: Rad z = −12,0, Kufe z = −11,6.

## Design & Vermarktung
![Farbvarianten](farben.png)
- **Claim:** „Je langsamer, desto mehr Staub.“
- **USPs:**
  1. Fresswolke auch bei Schleichtempo, weil das Rad vom Grund angetrieben wird.
  2. Sichtbares, kontrastfarbenes Paddelrad als Blickfang.
  3. Hängerarmer Einzelhaken nach oben, ohne Blei, 100 % gedruckt.
- **Farbvarianten:** *Grundel* (Braun, Rad Orange), *Nachtgrundel* (Anthrazit, Rad Chartreuse, Auge Rot),
  *Kupferkrebs* (Kupfer poliert, Rad Blau).
- **Zielgruppe:** Winter-Grundangler auf Barsch (Hafen, Kanal, Fluss), Finesse-Fans mit Texas- und Free-Rig.

## Offene Punkte
- Auf hartem, glattem Grund (Steinplatten) greift das Rad schlecht; dort rutscht der Köder und wirbelt nichts auf.
- Die Taschenfüllung (30 %) ist geschätzt und hängt stark von der Schlammkonsistenz ab.
- Kraut und Fäden können sich um die Achse wickeln, weil der Radkasten unten offen ist.
- **Design:** Die Kufen wirken noch kantig. Für ein schöneres Produkt sollten sie als geschwungene
  Bauchflossen mit Flossenstrahlen ausgeformt werden.
- Die Ösen liegen in Kupfer-PLA mit ≈ 105 N knapp über dem Ziel.

## Ideen für Varianten
- Ösen als PETG-Einlegeteil (Ösenspange zwischen den Hälften) für ≥ 190 N.
- Zwei schmale Räder nebeneinander mit Klickrippe als zusätzliches Geräusch.
- Krebs-Variante: Rad vorne, Scheren als Kufen.

*Lizenz: CC BY-SA 4.0*
