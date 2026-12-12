# 049 – Spieluhr

![Vorschau](preview.png)

## Konzept

Ein sinkender Stickbait (≈ 12 cm, ≈ 32 g), den **der Wurf aufzieht wie eine Spieluhr**. Nach der Landung fächelt er **ohne Zutun des Anglers fast eine Minute lang** abwechselnd mit der linken und der rechten Brustflosse. So sieht ein ruhender Fisch aus, der am Grund steht und sich mit den Brustflossen in Position hält.

So funktioniert es:
- **Aufziehen:**
  - Beim Wurf wird der Köder über die Schnur zur Rutenspitze hin beschleunigt, 20–30 g Spitzenwert.
  - Ein Wolfram-Schlitten (3 × Ø 6, ≈ 7,6 g) läuft im Körper auf einer Gleitbahn. Er bleibt durch seine Trägheit zurück und schiebt dabei den Kolben einer gekürzten **1-ml-Spritze A**.
  - Das Silikonöl strömt über ein **Entenschnabelventil** schnell in die **Ausgleichsspritze B**. Deren Kolben ist frei, ihre Rückseite liegt im Wasser.
  - Eine Druckfeder um die Kolbenstange wird dabei gespannt (12 mm Hub).
- **Ablauf:**
  - Nach dem Wurf zieht die Feder Kolben A wieder heraus.
  - Das Öl kann jetzt nur durch eine **7,2 mm kurze Dosiernadel (25G)** zurück. Dieser Hagen-Poiseuille-Widerstand macht aus 12 mm Federweg eine Laufzeit von ≈ 50 s.
  - Der geschlossene Ölkreis läuft in Luft und Wasser gleich. Der Köder läuft also nicht schon im Flug ab, und Wasserdruck spielt keine Rolle, weil B den Druck ausgleicht.
- **Flossenschlag:**
  - Der Schlitten trägt an beiden Seiten einen **Sägezahnkamm** mit 1 mm Teilung, links und rechts um ½ Teilung versetzt.
  - Ein Finger jeder Brustflosse greift in den Kamm. Die Flosse ist ein PETG-Hebel mit Festkörpergelenk.
  - Während der Schlitten zurückläuft, lenkt jede Zahnrampe den Finger langsam aus, dann schnappt er über die steile Flanke zurück.
  - Ergebnis: **24 Flossenzucker** im Wechsel links und rechts, alle ≈ 2 s.
- **Gewichtsverlagerung:**
  - Weil der Schlitten 12 mm nach vorn wandert, verlagert sich der Schwerpunkt langsam. Der liegende Köder neigt sich während des Ablaufs kaum merklich auf die Nase.
  - Danach ist er abgelaufen und wartet auf den nächsten Wurf oder einen kräftigen Zupfer.

**Nachziehen ohne Wurf:** Ein scharfer Rutenschlag (> 16 g am Köder) zieht den Schlitten ebenfalls auf. Ein Schlag am Grund liefert so eine neue Minute Flossenspiel.

![Mechanik](mechanik.png)

*Längsschnitt im aufgezogenen Zustand. Hinten liegen der Ventilblock (Entenschnabel orange, Kanüle blau) und die Spritzen B (oben) und A (unten). Davor Griffplatte, Feder und Kolbenstange, dann der Wolfram-Schlitten im gefluteten Kanal mit der Lenzbohrung unten.*

## Was ist neu?

**Kernidee:** Ein **vom Wurf aufgezogenes, hydraulisch verzögertes Uhrwerk**, das nach der Landung eine **autonome, getaktete Flossenbewegung** abspielt. Es gibt keine Batterie und keine Schnurbewegung. Die Laufzeit stellt man über Nadel und Öl ein, von 10 s bis über 3 min.

**Abgrenzung (Markt-Check):**
- **Wurf-Trägheit mit Feder:**
  - Es gibt Hohlköder, in denen ein Gewicht beim Wurf nach hinten läuft und eine Feder es zurückholt. Ziel ist dort nur die Wurfweite: [US11785927](https://patents.google.com/patent/US11785927B2/en) „Hollow lure with a weight housing space and a spring“, [US12501888](https://patents.google.com/patent/US12501888).
  - Dort ist die Rückkehr sofort. Es gibt keine Dämpfung, kein Zeitglied und keine Aktion.
- **Federwerke in Ködern:**
  - Aufziehbare Uhrwerk-Köder werden per Hand oder über die Schnur aufgezogen und laufen beim Einholen: [US5035075](https://patents.google.com/patent/US5035075A/en), [US4831767](https://patents.google.com/patent/US4831767A/en), [US4674223](https://patents.google.com/patent/US4674223A/en).
  - Daneben gibt es propellergetriebene Federwerke: [US6631581](https://patents.google.com/patent/US6631581B2/en).
  - Keiner wird durch den Wurf gespannt und läuft im Stillliegen über eine Öl-Drossel ab.
- **Im Katalog:**
  - 046 Specht schwingt selbst an der straffen Schnur, braucht also Zug.
  - Die Schnappköder 047 und 048 brauchen einen Zupfer oder Tiefe.
  - Bei der Spieluhr ist die Energiequelle der Wurf. Der Ablauf ist zeitgesteuert und läuft auf schlaffer Schnur.

**Verworfen in dieser Runde:**
- **Schnorchel-Venturi:** [US5915945](https://patents.google.com/patent/US5915945)
- **Faltbares Schirm-Rig:** [US20050050790](https://patents.google.com/patent/US20050050790A1/en)
- **Offene Wasser-Luft-Dämpfung:** Sie würde schon im Flug ablaufen. Darum der geschlossene Ölkreis.

## Physik in Zahlen

Simulation in `spieluhr_sim.py`, Diagramm `spieluhr-sim.png`:
- Aufziehen: Wurf als Halbsinus 0,25 s, danach 1,5 s Flug, mit Ventil-Öffnungsdruck, Stopfenreibung und Rücklauf durch die Kanüle schon im Flug.
- Ablauf: quasistatisch, Feder gegen Poiseuille-Widerstand, mit Zahnlast.

| Größe | Wert |
|---|---|
| Spritze A / B | 1 ml, Innen-Ø 4,78 mm, A = 17,9 mm² |
| Feder | Vorspannung 0,55 N, Rate 60 N/m, Hub 12 mm |
| Stopfenreibung (nass) | 0,3 N |
| Schlitten | ≈ 7,6 g |
| Aufzug ab | ≈ 14 g Spitze. 16 g → 3,4 mm, 20 g → 7,8 mm, ≥ 24 g → voll (11,3 mm bei Landung) |
| Kanüle | 7,2 mm lang: 23G (Innen-Ø 0,33), 25G (0,26), 27G (0,20) |

Laufzeit ab vollem Aufzug (12 mm), immer 24 Flossenzucker:

| Öl | 23G | 25G | 27G |
|---|---|---|---|
| Silikon 50 cSt, 20 °C | 10 s | 26 s | 74 s |
| Silikon 100 cSt, 20 °C | 20 s | **53 s** | 150 s |
| Silikon 100 cSt, 5 °C | 29 s | 76 s | 218 s |

| Allgemein | Wert |
|---|---|
| Masse | Körper PLA 75 % 18,4 g + Schlitten 7,6 g + Spritzen, Öl, Ventilblock, Feder, Draht, Haken ≈ 6 g → **≈ 32 g** |
| Verdrängung | ≈ 24,5 ml (Schlittenkanal geflutet) → **sinkt mit ≈ +7,6 g** |
| Maße | 119 × 19 × 24 mm (mit Schwanz) |

![Simulation](spieluhr-sim.png)

## Steckbrief

- **Kategorie:** Sinkender Stickbait / Dead-Stick-Köder
- **Zielfisch:**
  - Barsch, Zander, Schwarzbarsch: vorsichtige Fische, die einen liegenden Köder lange beäugen.
  - Forelle im Stillwasser.
- **Führung:**
  1. Weit werfen, absinken lassen und liegen lassen. Die Schnur bleibt locker.
  2. Nach etwa einer Minute ein scharfer Rutenschlag (zieht neu auf) oder einholen und neu werfen.
  3. Für Kalt- und Winterwasser 27G-Kanüle mit 50 cSt (≈ 75 s, langsamer Takt).
- **Gewicht:** ≈ 32 g

## Druckeinstellungen

| Teil | Lage | Schicht | Infill | Material | Hinweis |
|---|---|---|---|---|---|
| `049-spieluhr-body_right.stl` / `-body_left.stl` | Schnittfläche unten | 0,16 mm | 75 % | PLA | ohne Stützen. Die Flossenschlitze überbrücken 3,8 mm. |
| `049-spieluhr-carriage.stl` | 2 Hälften, Schnittfläche unten | 0,12 mm | 100 % | PLA | Zähne 0,8 mm hoch |
| `049-spieluhr-valve.stl` | stehend (Luer-Buchsen oben) | 0,12 mm | 100 % | **PETG** | öldicht, 4 Perimeter |
| `049-spieluhr-plug.stl` | flach | 0,12 mm | 100 % | PETG | |
| `049-spieluhr-fin_right.stl` / `-fin_left.stl` | flach | 0,12 mm | 100 % | **PETG** | Festkörpergelenk 0,6 × 3 mm |

## Teile & Montage

| Teil | Material |
|---|---|
| Spritzen | 2× 1-ml-Einwegspritze (Luer, Innen-Ø ≈ 4,8). A auf 26 mm Zylinder + Griffplatte kürzen, B auf 22 mm. Luer-Konus auf 5 mm. |
| Ventil | Mini-Entenschnabelventil (Silikon, Ø ≤ 4,5 × ≤ 4 mm, z. B. aus Trinkflaschen- oder Medizin-Sortiment) |
| Kanüle | stumpfe Dosiernadel 25G (Edelstahl), Röhrchen auf 7,2 mm gekürzt, Grat entfernt |
| Öl | Silikonöl 100 cSt (RC-Stoßdämpferöl), ≈ 0,4 ml |
| Feder | Druckfeder Edelstahl, Außen-Ø ≈ 6,3, Draht 0,3–0,35, Länge ≈ 20 mm, ≈ 60 N/m (Kugelschreiber-Sortiment) |
| Ballast | 3× Wolframkugel Ø 6 im Schlitten |
| Draht | Edelstahl 0,8 mm: Schnuröse + Bauchöse in einem Stück, Heckauge separat, Ösen innen Ø 1,6 |
| Stifte | 3 Stück Filament 1,75 mm |
| Klebstoff | 2K-Epoxid |

1. **Ventilblock:**
   - Entenschnabel mit der Spitze nach oben (Fluss von A nach B) in den Schacht setzen.
   - Stopfen darüber einkleben, er endet über dem oberen Kanal.
   - Kanüle von oben bis in den unteren Kanal schieben, die Bohrung darüber mit Epoxid verschließen. Das Röhrchen muss beide Kanäle verbinden.
2. **Spritzen:**
   - Kolben A herausnehmen und die Stange 3 mm hinter der Griffplattenebene abschneiden.
   - Kolben B ohne Stange (nur den Gummistopfen) in B setzen.
   - Beide Luer-Spitzen mit Epoxid in die Buchsen kleben.
3. **Befüllen:**
   - B-Stopfen ganz nach vorn ziehen und A mit Öl füllen, mit einer Spritze über die offene Rückseite von A.
   - Stopfen A einsetzen, Luft über die Kanüle austreiben und mehrmals pumpen.
   - Zum Schluss steht B-Stopfen hinten an der Spitze und A-Stopfen vorn.
4. **Schlitten:** Wolfram in die Schlittenhälften legen, Kolbenstange in den Sitz stecken, beide Hälften verkleben. Feder über die Stange schieben.
5. **Flossen:** Anker in die Taschen kleben, sodass der Finger hinter dem Schlitten in den Kanal ragt. Mit einem Zahnstocher prüfen, ob er über den Kamm schnappt.
6. **Gehäuse:**
   - Draht, Ventilblock mit Spritzen und Schlitten in eine Hälfte legen.
   - Hälften mit Stiften verkleben. Nicht die Flossenschlitze und nicht die Lenzbohrung verkleben: Der Kanal ist geflutet.
7. **Haken:**
   - Drilling oder **Einzelhaken** am **Sprengring** an der Bauchöse.
   - Optional ein Einzelhaken am Heckauge.
   - Für reine Grundpräsentation reicht der Einzelhaken am Heck (weniger Hänger).
8. **Test:** Köder in der Hand kräftig nach vorn schleudern, er muss danach etwa eine Minute leise ticken und fächeln.

## Parameter

| Parameter | Bedeutung |
|---|---|
| `stroke`, `x_car`, `car_l` | Hub und Lage des Schlittens |
| `pitch`, `th`, `nt` | Kammteilung, Zahnhöhe, Zähne je Seite → Zahl und Stärke der Flossenschläge |
| `xf`, `fin2d()` | Fingerlage und Flossenform |
| `zA`, `zB`, `bar_od`, `xA`, `xB` | Spritzenlage |
| `vb`, `xv`, `xk`, `luer_l` | Ventilblock, Ventilschacht, Kanüle |
| `prof` | Körperquerschnitte |

`part` = `body_right` | `body_left` | `carriage` | `valve` | `plug` | `fin_right` | `fin_left` | `all` | `cut`

Die Laufzeit stellt man **nicht** im CAD ein, sondern über Kanüle und Öl (Tabelle oben, `spieluhr_sim.py`).

**Geprüft:**
- Alle STLs wasserdicht. Je 1 Körper, beim Schlitten 2 Hälften.
- Wände um Spritzen, Ventilblock, Kanal, Ankertaschen, Draht und Stifte ≥ 1,2 mm, an einer Stelle der Ankertasche 1,18 mm. Ausnahmen sind nur die beabsichtigten Öffnungen: Flossenschlitze, Lenzbohrung, Draht- und Stiftaustritte.
- Ventilblock: Kanülenbohrung ≥ 1,25 mm Wand, Luer-Buchsen ≥ 1,2 mm.
- Ösen innen Ø 1,6.

## Offene Punkte

- **Wurfbeschleunigung** real messen, z. B. mit einem Beschleunigungs-Logger im Dummy. Liegt sie unter ≈ 16 g (sanfter Unterhandwurf), zieht der Köder kaum auf. Dann helfen eine weichere Feder oder ein zusätzlicher Schlitten-Wolfram.
- Die **Stopfenreibung** der Spritzen streut stark (0,1–0,5 N) und bestimmt die Aufzugsschwelle mit.
- Öldichtheit des PETG-Blocks und der Luer-Klebung über viele Würfe.
- Ob der Kamm die Flosse kräftig genug zupft (Zahnhöhe 0,8 mm, Finger 1 mm), ist zu testen. Ebenso, ob die steile Zahnflanke beim schnellen Aufziehen hakt; ggf. Finger dünner.
- Sand im gefluteten Kanal: nach Grundeinsatz ausspülen.

## Ideen für Varianten

- Statt Flossen ein **Rassel-Kamm**, der eine Edelstahlzunge anschlägt (Ticken wie ein Uhrwerk).
- Zweite Kanüle mit Rückschlagventil für **zwei Ablauf-Phasen**: erst schnell, dann langsam.
- Der Schlitten öffnet am Ende des Ablaufs eine Klappe und lässt eine Duftkapsel frei.
- Schwimmende Version: Der Köder kippt nach dem Ablauf durch die Schwerpunktverlagerung in die Senkrechte.

*Lizenz: CC BY-SA 4.0*
