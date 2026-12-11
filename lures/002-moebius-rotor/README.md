# 002 – Möbius-Rotor

![Vorschau](preview.png)

## Konzept
Ein Spinner-Hybrid für Forelle, Barsch und Rapfen. Statt eines Spinnerblatts dreht sich ein **geschlossenes Möbiusband** (ein Ring mit einer halben Verdrehung) frei auf einer Drahtachse, die quer durch den Ring läuft. Durch die halbe Verdrehung stehen die beiden Seitenbögen des Rings gegensinnig schräg zur Strömung, wie die zwei Blätter eines Propellers. Das erzeugt ein Drehmoment um die Zugachse, und der Ring rollt um einen Gewichtskern aus Messing in seiner Mitte. Wasser strömt durch das Ringinnere und wird verwirbelt. Weil ein Möbiusband nur *eine* Fläche hat, zeigt es bei jeder Umdrehung dieselbe Fläche in allen Winkeln. Ist das Band lackiert oder mit Folie beklebt, blitzt es dadurch gleichmäßig. Der Haken dreht nicht mit.

## Was ist neu?
- **Kernidee:** Das rotierende Element ist ein geschlossener, einseitiger Ring mit Halbtwist und kein Blatt, kein Propeller und kein gedrehter Streifen. Der Antrieb kommt allein aus der Topologie des Bands, und der Gewichtskern sitzt *im* Rotor statt dahinter.
- **Abgrenzung:**
  - *Spinner* haben ein einzelnes Blatt an einem Bügel neben der Achse.
  - *Propellerköder* tragen offene, mehrflüglige Propeller.
  - *Gedrehte Blinker* bestehen aus einem offenen Streifen, bei dem die Enden um 90° gegeneinander verdreht sind (US2017486).
  - Ein geschlossener Ring mit halber Verdrehung als Rotor wurde nicht gefunden.
- **Recherche (11.12.2026):**
  - Gesucht wurde nach „Möbius strip fishing lure spoon“: kein Treffer, nur gedrehte Streifenblinker (z. B. US2017486) und klassische Spoon-Patente.
  - Verworfen wurden drei Alternativen, für die es bereits Produkte oder Patente gibt:
    - Popper mit Resonanzkammer (US5497581, US5926995)
    - Oberflächenköder mit Tragflügel (US11751551)
    - Balgköder, der Wasser ausstößt (US4267658, US2183816)

## Steckbrief
| | |
|---|---|
| Kategorie | Spinner-Hybrid (Rotor statt Blatt) |
| Zielfisch | Forelle, Barsch, Rapfen, Döbel |
| Ring Ø / Höhe | 38 mm / 10 mm |
| Gewicht (berechnet) | Ring 2,1 g (PETG) + Messingkern Ø 8 mm 2,3 g + Draht ≈ 4,6 g, ohne Haken |
| Verhalten | **sinkend**, Nettogewicht im Wasser ≈ 2,7 g. Er dreht sich beim Einholen, beim Absinken flattert er. |
| Gewässer / Technik | Mittelschnelles gleichmäßiges Einholen, Spinnfischen in Bach und See, mit Stop-and-go |

Physik-Check (trimesh):
- Der Ring ist wasserdicht und ein sauberes Volumen, sein Plastikvolumen beträgt 1,66 cm³.
- Die Unterkante des Bandes liegt an jeder Stelle auf dem Bett (z_min = 0).
- Der Schwerpunkt liegt im Kern auf der Achse, deshalb dreht der Ring ohne starke Unwucht.

## Druckeinstellungen
- **PETG** empfohlen: Es ist zäher, und das Band muss Bisse aushalten.
- 0,2 mm Schichthöhe, 4 Perimeter, sodass das Band massiv wird.
- Teil `stl/002-moebius-rotor-ring.stl` **so liegend drucken, wie es exportiert ist**, ohne Stützen. Die Mittellinie des Bandes ist so geführt, dass seine Unterkante überall auf dem Bett aufliegt. Die schrägen Bandabschnitte steigen als dicke, schräge Wand vom Bett auf und brauchen keine Stützen. Ihre Unterseite wird nur etwas rauer: kurz anschleifen, danach lackieren.
- Mit `seg` (Segmente des Bandes) und `fn` lässt sich die Glätte einstellen.

## Teile & Montage
**Stückliste:**
- 10 cm Edelstahldraht Ø 0,8 mm
- 1 Messingperle Ø 8 mm mit Bohrung, alternativ eine Spinnerkörper-Perle
- 2 Glasperlen Ø 3 mm als Lager
- 1 Sprengring Gr. 1
- 1 Einzelhaken Gr. 8–10 oder ein kleiner Drilling, schonhakig empfohlen
- Lack oder Reflexfolie

**Montage:**
1. Beide Naben mit einem 1,2-mm-Bohrer von Hand nachdrehen.
2. Eine Öse an den Draht biegen.
3. Die Teile in dieser Reihenfolge auffädeln: Glasperle, Front-Nabe (die kurze Nabe am senkrechten Bandstück), im Ringinneren die Messingperle, dann Heck-Nabe (die lange Nabe auf dem flach liegenden Bandstück), zuletzt die zweite Glasperle.
4. Die Hakenöse biegen und den Sprengring mit dem Haken einhängen. Der Ring muss sich mit einem Anpusten drehen lassen.
5. Lackieren. Gut wirkt eine einzige Farbe mit Glitzer, weil das Band nur eine Seite hat.
6. Einen Wirbel vor den Köder schalten, so verdrallt die Schnur auch bei Hängern nicht.

## Parameter zum Anpassen
| Variable | Wirkung |
|---|---|
| `R` | Ringgröße: größer heißt mehr Druck, aber langsamere Drehung |
| `w` | Bandbreite: breiter heißt mehr Drehmoment und mehr Wasserwiderstand |
| `t` | Banddicke (mindestens 1,6 mm) |
| `hub_z0`, `hub_z1` | Lage der Achse; die Neigung von etwa 5 ° bringt etwas zusätzliches Taumeln |
| `seg`, `fn` | Auflösung |

## Ideen für Varianten
- Ein Band mit 3 halben Verdrehungen (Kleeblatt-Topologie) für schnellere, hellere Rotation.
- Zwei Möbius-Rotoren gegenläufig hintereinander, damit sich ihre Drehmomente aufheben und die Schnur nicht verdrallt.
- Ein großer Rotor mit 30 mm Radius als Teaser vor einem Gummifisch auf Hecht.
