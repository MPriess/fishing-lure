# 066 – Wendeblatt

![Wendeblatt](preview.png)

> **Claim:** „Er blinkt, wenn er sinkt.“

## Konzept

Ein kompakter Vertikalköder (Kupfer-PLA-Körper), dessen Schwanz ein **Rahmen mit einer frei drehbaren Platte** ist, dem Wendeblatt. Die Platte liegt auf einer Achse **längs des Köders**, also quer zur senkrechten Anströmung.

- **Autorotation:** Beim Absenken und Anheben strömt das Wasser von unten bzw. oben gegen die Platte. Eine flache Platte, die quer zur Strömung frei um ihre Spannweite drehen kann, dreht sich von selbst weiter. Das ist das Prinzip der fallenden Spielkarte und des Lanchester-Blatts. Fläche und Kante wechseln dabei zweimal pro Umdrehung: **Blitz – dunkel – Blitz.**
- **Kein Schnurdrall:** Die Drehachse steht senkrecht zur Schnur.
- **Pause:** Ohne Strömung steht das Blatt still. Bei schneller Führung (0,3 m/s) liefert es etwa 5 Blitze/s.

**Warum er im Winter beim Barsch funktioniert:**
- Winterbarsche schlagen oft auf den **absinkenden** Köder ein. Das Wendeblatt blinkt gerade dann, und zwar schon bei langsamem Absenken (ab ≈ 0,1 m/s, also 10 cm pro Sekunde Rutenweg). Das passt zum ruhigen Wintertempo.
- **Signal und Ruhe im Wechsel:** In der Pause steht der Köder still, beim Anheben und Absenken blinkt er. Der träge Barsch bekommt so Reiz zum Anschwimmen und eine ruhige Fressgelegenheit.
- Kompakter Kupferkörper (13,6 g) für 3–12 m Tiefe am Eisloch und vom Boot. Der Drilling sitzt unter dem Schwerpunkt, ein optionaler Einzelhaken am Heck nimmt Fehlbisse auf das Blatt mit.
- Bei 4 °C ist das Wasser zäher (ν 1,57 statt 1,0 mm²/s). Die Untergrenze der Autorotation liegt dann bei ≈ 0,1 m/s statt 0,07 m/s und damit noch unter typischen Winter-Absenktempos.

## Was ist neu?

- **Kernidee:** Ein **Autorotations-Blinkblatt quer zur Strömung** am Vertikalköder. Spinnerblätter, Tail-Spinner und Propeller drehen sich um die Strömungsachse, verdrallen die Schnur oder brauchen Wirbel und Zug. Das Wendeblatt dreht sich um eine Achse **quer** dazu, angetrieben von der Auf-und-ab-Bewegung selbst und in beide Richtungen.
- **Gedrucktes Lager:** Das Blatt wird stehend gedruckt, sodass die Nabenbohrung rund wird. Der gedruckte Achsstift ist eingeklebt. Die Lagerreibung beträgt nur ≈ 2 % des Strömungsmoments.
- **Zwei Modi:** Wird an gespannter Schnur abgesenkt, liegt der Köder waagerecht und das Blatt blinkt. Fällt er frei an lockerer Schnur, kippt er Kopf voran (≈ 1,3 m/s). Das Blatt steht dann längs zur Strömung und bleibt ruhig. So entsteht ein „Sturzflug“ ohne Blinken.
- **Abgrenzung:** Autorotierende Köder um die senkrechte Achse gibt es (bei uns 001 Ahornflieger). Blätter an Tail-Spinnern drehen sich um die Längsachse in der Zugrichtung. Ein Rahmenblatt, das bei **vertikaler** Bewegung um die **Längsachse** autorotiert, kenne ich nicht. Markt-Check ohne Online-Recherche (Nutzervorgabe), aus Fachwissen.

## Physik in Zahlen

Rechnung: [`wendeblatt.py`](wendeblatt.py) (Masse und Schwerpunkt aus den STLs, Autorotation mit empirischer Schnelllaufzahl)

![Mechanik](mechanik.png)

| Größe | Wert |
|---|---|
| Blatt | 16 × 15 mm (Spannweite × Sehne), 1,0 mm, Nabe Ø3,4, Bohrung Ø1,9 auf Stift Ø1,5 |
| Schnelllaufzahl Ω·c/(2U) | 0,4 angenommen (Literatur-Größenordnung 0,3–0,5, aus dem Gedächtnis) |
| Drehzahl / Blitze bei 0,1 m/s | 0,9 U/s / 1,7 Blitze/s |
| … bei 0,2 m/s | 1,7 U/s / 3,4 Blitze/s |
| … bei 0,3 m/s | 2,6 U/s / 5,1 Blitze/s |
| Untergrenze (Re ≥ 1000, Annahme) | 0,10 m/s bei 4 °C, 0,07 m/s bei 20 °C |
| Lagerreibung / Strömungsmoment (μ 0,3) | ≈ 2 % |
| Masse / Volumen / Unterwassergewicht | 13,6 g / 5,4 ml / 8,2 gf (ohne Haken) |
| Wirkpunkt des Gewichts / Schnurloch | x = 2,5 mm / x = 2,5 mm, 11,2 mm darüber → hängt waagerecht |
| Nicken an gespannter Schnur bei 0,1 / 0,2 / 0,3 m/s | 3° / 10° / 23° (Blattwiderstand gegen Pendel) |
| Freier Fall, Kopf voran | ≈ 1,3 m/s |

**Führungsfenster:** 0,1–0,3 m/s. Darüber stellt der Blattwiderstand den Köder deutlich schräg (> 30°), und das quasistatische Modell wird ungenau.

**Festigkeit:** Schnurloch, Bauchöse und Hecköse liegen im durchgehenden **PETG-Rückgrat** (3,2 mm). Schnurloch und Hecköse haben einen Rand von 1,1 mm, die Bauchöse 1,3 mm; geschätzt halten sie je ≈ 100 N. Der Rahmen (2,2 × 3,2 mm) trägt nur Blattlast (≈ 0,01 N) und die Kraft der Hecköse.

## Steckbrief

| | |
|---|---|
| Länge | 69 mm (Körper 42 mm, Rahmen 24 mm), Höhe 17 mm (Rahmen 21,6 mm) |
| Gewicht | 13,6 g ohne Haken |
| Tiefe | 3–12 m, vertikal (Eis, Boot) |
| Führung | 20–40 cm anheben (0,2–0,3 m/s), an gespannter Schnur langsam absenken (Rute mitführen), 2–5 s Pause. Abwechselnd lockere Schnur → Sturzflug |
| Teile | 5 gedruckte Teile: Körper rechts/links (Kupfer-PLA), Rückgrat mit Rahmen (PETG), Wendeblatt (PETG), Achsstift (PETG) + Drilling + Sprengring (optional Einzelhaken am Heck) |

## Druckeinstellungen

| Teil | Material | Einstellungen |
|---|---|---|
| `body_right`, `body_left` | Kupfer-PLA | Teilungsfläche aufs Bett, 0,12 mm, 100 % Füllung, gehärtete Düse |
| `spine` | PETG | flach (3,2 mm), 0,15 mm, 100 %, Stiftbohrung (waagerecht) mit Bohrer Ø1,5 nachziehen |
| `blade` | PETG weiß / glow / klar | **stehend wie exportiert** (Bohrung senkrecht → rund), 0,1 mm, 100 %, Brim 5 mm, langsam; Bohrung mit Ø1,9 nachbohren, Blatt muss frei auf dem Stift fallen |
| `pin` | PETG | stehend, 0,1 mm, 100 %, 1 Teil je Druckplatte zusammen mit dem Blatt (Kühlzeit) |

## Teile & Montage

1. Das Rückgrat in die Tasche der rechten Körperhälfte legen, die linke Hälfte aufsetzen und mit 2K-Epoxid verkleben. Kein Kleber in die Stiftbohrung.
2. Das Blatt ins Rahmenfenster halten und den Achsstift von hinten durch die Hecköffnung, die Blattnabe und bis ins Sackloch im vorderen Rahmen schieben.
3. Den Stift nur **hinten** am Kopf mit einem Tropfen Cyanacrylat sichern. Das Blatt muss sich frei drehen: Anpusten mit dem Mund dreht es durch.
4. Den Drilling (Gr. 10–12) mit Sprengring in die Bauchöse hängen. Optional einen Einzelhaken Gr. 10 in die Hecköse. Die Schnur mit Snap ins Schnurloch.
5. Funktionsprobe im Eimer: Köder an der Schnur 30 cm absenken, dabei muss das Blatt drehen. Läuft es nicht an, zum Start kurz anheben.

## Parameter

`066-wendeblatt.scad`:
- `bx`, `bc`, `bt`: Blatt-Spannweite, -Sehne, -Dicke (Drehzahl ∝ 1/Sehne)
- `hub`, `bore`, `pin_r`: Lager
- `xg`: Schnurloch (= Wirkpunkt)
- `prof`, `outl()`: Körperform
- `phi`: Darstellung

**Feintrimm:**
- Blatt läuft zäh an → Bohrung auf Ø2,0 aufweiten, Stift polieren.
- Köder nickt zu stark → Blatt-Sehne auf 13 mm, dann drehen mehr Blitze, aber das Blatt hat weniger Fläche.

**Geprüft:**
- Alle 5 STLs sind wasserdicht und bestehen aus je einem Körper.
- **Kollisionsfrei:** Blatt bei 0/30/60/90/120/150° gegen Rahmen, Körper und Stift 0 mm³; Körper, Rückgrat und Stift untereinander ebenfalls 0 mm³. Spiel des Blatts: 0,5 mm vorn, 1,0 mm hinten, ≥ 1,0 mm zum Rahmen (Drehradius 7,52 mm).
- Wandstärken: Rückgrat ≥ 0,82 mm (Stiftbohrung im 3,2-mm-Rahmen), Körper ≥ 0,57 mm (nur an den Laschendurchführungen oben und unten, sonst ≥ 1 mm), Blatt ≥ 0,51 mm (Schuppengrübchen).
- Masse, Unterwassergewicht und Wirkpunkt stammen aus den STL-Volumina.

## Design & Vermarktung

- **Claim:** „Er blinkt, wenn er sinkt.“
- **USPs:**
  1. **Blinkt im Fall:** Signal genau in der Phase, in der Winterbarsche zupacken, schon bei langsamstem Absenken.
  2. **Kein Drall, kein Wirbel:** Die Drehachse steht quer zur Schnur. Das Prinzip ist im Laden mit dem Mund vorzuführen (Anpusten).
  3. **Zwei Modi:** Blinken an gespannter Schnur, stiller Sturzflug an lockerer Schnur, gewählt mit der Rute.
- **Farbvarianten:** ![Farben](farben.png)
  - *Kupferflamme*: poliertes Kupfer, Orange, weißes Blatt
  - *Eisgeist*: patiniertes Kupfer (Anthrazit), UV-Chartreuse, Glow-Blatt
  - *Rotauge*: natürliches Kupfer, Pink, klar-weißes Blatt
- **Zielgruppe:** Eis- und Vertikalangler, Fans von Blade Baits und Tail-Spinnern. Das sichtbare Paddelrad im Rahmen ist ein Hingucker im Verkaufsregal und eignet sich für Zeitlupenvideos.

## Offene Punkte

- **Autorotation ist nicht simuliert.** Schnelllaufzahl (0,4), Widerstandsbeiwert (1,0) und Re-Untergrenze (1000) sind Erfahrungs- bzw. Literaturgrößenordnungen ohne Recherche. Ob das 16 × 15-mm-Blatt im Rahmen (Seitenverhältnis ≈ 1, die Rahmenpfosten wirken als Endscheiben) sicher anläuft, muss ein Eimertest zeigen. Bei Bedarf Blatt länger (Spannweite 20 mm, Rahmen verlängern) oder dünner.
- **Anlauf aus dem Stand:** Eine Platte quer zur Strömung kann zunächst breitseitig stehen bleiben (stabile Lage). Den Anstoß liefert in der Praxis die unruhige Bewegung beim Anheben. Eine leicht asymmetrische Blattkante (Schnitt `bt` einseitig verjüngt) würde den Anlauf in eine Richtung erzwingen. Das ist noch nicht umgesetzt.
- **Nicken:** Über 0,3 m/s stellt der Blattwiderstand den Köder deutlich schräg. Das Pendelmodell ist quasistatisch, Dynamik und Körperwiderstand sind nicht berücksichtigt.
- **Lager im Winter:** Eis und Sand können das Blatt blockieren. Spülen, Stift aus PETG ist leicht austauschbar.
- Der Bauchdrilling darf das Blatt nicht erreichen. Mit Gr. 10–12 am Sprengring ist das geometrisch ausgeschlossen (Hakenschwenkradius < 15 mm, Abstand zum Blatt > 20 mm). Größere Haken nicht verwenden.

## Ideen für Varianten

- **Zwei Wendeblätter** links und rechts im Querrahmen, gegenläufig gekoppelt: Das Nickmoment hebt sich auf, und es gibt doppelt so viele Blitze.
- **Gelochtes Blatt** mit kleinen Fenstern: erzeugt zusätzlich ein Brummen (Druckpulse) bei jeder Umdrehung.
- Ein **kleines 7-g-Modell** mit 12-mm-Blatt für flache Buchten (2–5 m), in denen Barsche im Spätwinter stehen.

*Lizenz: CC BY-SA 4.0*
