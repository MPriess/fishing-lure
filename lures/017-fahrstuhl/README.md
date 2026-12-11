# 017 – Fahrstuhl

![Vorschau](preview.png)

![Schnitt: Klemmzunge an der Schnur](mechanik.png)

## Konzept
Eine **Zuckmücken-Puppe, die an der Hauptschnur hochklettert**.

**Aufbau:**
- Die Schnur läuft längs durch den Körper.
- Im Brustteil sitzt eine kleine **Klemmzunge aus TPU**, eine Sperrklinke, deren Spitze nach unten zeigt.
- Nach **oben** gleitet die Puppe frei, nach **unten** verkeilt die Zunge die Schnur gegen die Kanalwand.

**So klettert sie:**
1. Man lässt die Rutenspitze **zittern** (3–5 Hz).
2. In jeder Abwärtsphase beschleunigt die Schnur schneller nach unten, als die Puppe sinken kann. Die Puppe bleibt zurück, also gleitet die Schnur nach unten durch sie hindurch.
3. In der Aufwärtsphase klemmt die Zunge, und die Puppe wird mitgenommen.

Netto **steigt die Puppe mit jedem Zittern ein paar Millimeter**: aufrecht, Kopf oben, genau wie eine schlüpfende Zuckmücken-Puppe, die zur Oberfläche aufsteigt. Das ist ein Massenereignis, auf das Forellen, Barsche und Weißfische gezielt jagen.

**So fischt man damit:**
- Unten hängt ein Dropshot-Blei, die Puppe startet direkt darüber.
- Nach dem Ablassen ein paar Sekunden zittern: Die Puppe **fährt die Wassersäule hoch**, bis zu einem Gummistopper in der gewünschten Höhe.
- Hört man auf zu zittern, steht sie still, denn sie kann nicht absinken.
- So sucht man die Tiefe, in der die Fische stehen. Die Höhe der Puppe ergibt sich aus der Zahl der Zitterbewegungen.

## Was ist neu?
- **Kernidee:** Ein Köder, der sich per **Vibrations-Ratsche** (anisotrope Reibung) selbst an der Schnur entlang bewegt. Die Rute liefert nur Zittern, die Richtung gibt die Sperrklinke im Körper vor.
- **Abgrenzung:**
  - Gleitende Schnur-Clips bewegen sich frei und ohne Ratsche, etwa [US7980022](https://patents.google.com/patent/US7980022).
  - Die Sperrklinke in [US2567340](https://patents.google.com/patent/US2567340) ist ein Anschlag-Auslöser für den Haken und bewegt nichts.
  - Federgetriebene Köder (z. B. [US4674223](https://patentimages.storage.googleapis.com/5d/db/e5/8a5df93e7f7a56/US4674223.pdf)) bewegen nur Körperteile.
  - Hänger- und Köderlöser, die die Schnur entlanglaufen, sind Bergewerkzeuge und keine Köder: [US2827730](https://patents.google.com/patent/US2827730), [US2895250](https://patents.google.com/patent/US2895250), [US4043072](https://patents.google.com/patent/US4043072A/en), [US3464138](https://patents.google.com/patent/US3464138A/en), [US12114650](https://patents.google.com/patent/US12114650), [Snagmaster](https://www.cabelas.ca/product/76626/cabelas-snagmaster), [Outdoor Life](https://www.outdoorlife.com/fishing/how-to-unsag-lures/).
- **Recherche (11.12.2026):**
  - Die Suche „lure climbs up the fishing line by itself one-way ratchet vibrating line“ fand keinen solchen Köder.
  - Weitere Treffer ohne Bezug zur Idee: [US8695271](https://patents.justia.com/patent/8695271), [US2230751](https://patents.google.com/patent/US2230751A/en), [US2183818](https://patents.google.com/patent/US2183818), [US4885863](https://patentimages.storage.googleapis.com/e0/a9/16/692e36d64e8252/US4885863.pdf), [US4756112](https://patentimages.storage.googleapis.com/8f/11/c6/97def8d7c47de6/US4756112.pdf), [US7743550](https://patents.justia.com/patent/7743550).
  - Verworfen in dieser Runde:
    - **Thermo-Wobbler**, dessen Tauchschaufel sich mit der Wassertemperatur verstellt. Bimetall-Steuerungen für Lauftiefe und Aktion gibt es mehrfach: [US3973349](https://patents.google.com/patent/US3973349A/en), [US3796000](https://patents.google.com/patent/US3796000), [US4079539](https://patents.google.com/patent/US4079539A/en), [US4161841](https://patents.justia.com/patent/4161841), [US4524539](https://patents.google.com/patent/US4524539), [US3235999](https://www.google.com.au/patents/US3235999).
    - **Luftfilm-Rückenschwimmer** mit eingeschlossenen Luftblasen: Das Prinzip ist aus der Fliegenbinderei bekannt (Sparkle Pupa).
    - **Wirbelring-Spurleger** für Welse: Er ähnelt zu stark den Squirt-Ködern.

## Physik in Zahlen
**Steigbedingung:** Die Abwärtsbeschleunigung der Schnur muss größer sein als die Sinkbeschleunigung der Puppe. Diese ist a = W_netto / (m + m_mitbewegt).

| | ohne Kugel | mit 2,5-mm-Kugel |
|---|---|---|
| Masse (PETG, Zunge, Haken Gr. 14) | 2,08 g | 2,15 g |
| Gewicht im Wasser | +0,49 g | +0,55 g |
| Sinkbeschleunigung | 2,0 m/s² | 2,2 m/s² |

| Rutenzittern | Schnurbeschleunigung | klettert? |
|---|---|---|
| 2 Hz, ±10 mm | 1,6 m/s² | nein (Puppe steht still) |
| 3 Hz, ±10 mm | 3,6 m/s² | ja |
| 4 Hz, ±8 mm | 5,1 m/s² | ja, zügig |
| 5 Hz, ±5 mm | 4,9 m/s² | ja |

- **Steiggeschwindigkeit (Schätzung):** ≈ 4–5 mm pro Zitterbewegung, also **≈ 1–2 cm/s**. Ein Meter Wassersäule dauert damit etwa eine Minute. Wasserwiderstand und Schnurdehnung dämpfen; bei langer, dehnbarer Mono-Schnur muss man kräftiger zittern, mit geflochtener Hauptschnur geht es leichter.
- **Ruhiges Halten oder langsames Heben** (unter 2 m/s²) lässt die Puppe stehen. Sie fährt also nur auf Befehl.
- **Klemmzunge:** Winkel 40° zur Schnur, Spitze mit ≈ 0,3 mm Vorspannung an der Kanalwand. Sie sperrt selbsthemmend, sobald die Schnur nach oben gezogen wird. Die Version „weich“ (0,7 mm) ist für Schnur bis 0,25 mm gedacht, „hart“ (1,0 mm) für 0,25–0,40 mm.

Physik-Check:
- Alle vier Teile sind wasserdicht, haben saubere Volumen und bestehen aus je einem zusammenhängenden Körper (trimesh).
- Minimale Wände: Zungentasche 1,33 mm, Kugel 1,22 mm, Passstifte 0,93 / 1,24 mm, Öhrtasche 1,0 mm.

## Steckbrief
| | |
|---|---|
| Kategorie | Dropshot-/Vertikal-Element (selbstkletternd) |
| Zielfisch | Forelle, Barsch, Rotauge, Saibling; Eisangeln |
| Länge | 35 mm, Ø 12 mm (Brust) |
| Gewicht | ≈ 2,1 g, langsam sinkend, aber an der Schnur gesperrt |
| Verhalten | Steigt beim Zittern aufrecht die Schnur hoch, steht in Pausen |
| Technik | Dropshot- oder Eisangel-Montage: Blei unten, Stopper oben; zittern, pausieren, zittern |

## Druckeinstellungen
- **Körperhälften** `right` und `left`:
  - Teilungsfläche aufs Bett, ohne Stützen.
  - PETG oder PLA, 0,12–0,16 mm Schichthöhe (feiner Schnurkanal), 100 % Füllung.
  - Farben: dunkelrot, schwarz, olivgrün oder transparent.
- **Klemmzunge** `tongue_soft` / `tongue_hard`:
  - TPU 95A, flach liegend.
  - Zwei Stück drucken und die bessere nehmen. Die Spitze muss sauber sein, eventuell mit dem Cutter entgraten.

## Teile & Montage
**Stückliste:**
- 1 × `stl/017-fahrstuhl-right.stl`
- 1 × `stl/017-fahrstuhl-left.stl`
- 1 × `stl/017-fahrstuhl-tongue_soft.stl` oder `tongue_hard.stl`
- 1 Einzelhaken Gr. 12–14 mit **Öhr**
- 2 Stück 1,75-mm-Filament (Passstifte)
- optional 1 Stahlkugel 2,5 mm
- weiße Wolle oder CDC (Kiemenbüschel)
- 2 Gummistopper, 1 Dropshot-Blei

**Montage:**
1. Den **Fuß der Zunge** in die Tasche der rechten Hälfte kleben, nur den Fuß. Der Arm muss frei federn.
2. Das **Hakenöhr** quer in die Öhrtasche am Schwanz legen, den Schenkel durch den Schlitz nach unten führen.
3. Optional die Kugel einlegen, die Passstifte stecken und die Hälften verkleben. Kanal, Zunge und Öhr bleiben dabei frei von Kleber.
4. **Einfädeln:** Die Hauptschnur **von unten (Schwanz) nach oben (Kopf)** durch den Kanal und dabei durch das Hakenöhr schieben. In Gegenrichtung sperrt die Zunge.
   - Das Hakenöhr umschließt die Hauptschnur. Bei einem Biss zieht der Fisch den Haken also an der Schnur selbst. Die Puppe rutscht dabei bis zum unteren Stopper, und der Drill läuft über Stopper und Schnur, nicht über den Kunststoff.
5. Unten zuerst einen Stopper, dann das Blei anbringen. Oben einen Stopper als „Obergeschoss“ setzen.
6. **Zurücksetzen:** Nach dem Einholen die Puppe mit Daumen und Zeigefinger von unten an die Zunge drücken, um sie zu lösen, und die Puppe nach unten schieben. Alternativ die Puppe abnehmen und neu auffädeln.
7. Wolle als Kiemenbüschel in die beiden Kopflöcher kleben.

## Parameter (Auszug aus der .scad)
| Parameter | Standard | Wirkung |
|---|---|---|
| `tg_ang` | 40° | Klinkenwinkel → Sperrkraft und Gleitreibung nach oben |
| `tg_t_soft` / `tg_t_hard` | 0,7 / 1,0 | Federkraft der Zunge |
| `tg_tip_z` | 0,6 | Vorspannung der Spitze an der Kanalwand |
| `line_d` | 1,2 | Schnurkanal |
| `prof` | 11 Stationen | Körperform der Puppe |
| `balls` | 1 Kugel | Tarierung → Steigschwelle |
