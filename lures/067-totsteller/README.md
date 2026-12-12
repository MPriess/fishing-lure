# 067 – Totsteller

![Totsteller](preview.png)

> **Claim:** „Lass locker – und er stellt sich tot.“

## Konzept

Ein Vertikalköder, der **absichtlich kopflastig** gebaut ist: Der Rücken besteht aus schwerem Kupfer-PLA, der Bauch aus leichtem PETG mit eingeschlossenen Luftkammern. Der Schwerpunkt liegt deshalb 1,35 mm **über** dem Auftriebspunkt. Frei im Wasser kann der Köder so nicht aufrecht bleiben.

- **Schnur gespannt** (Hängen, Anheben, gebremstes Absenken): Die Rückenöse liegt 11,6 mm über dem Schwerpunkt und hält ihn aufrecht.
- **Schnur locker** (unter ≈ 9 % seines Unterwassergewichts, im Absinken ≈ 20 %): Er **kentert** in 0,25–0,4 s und taumelt mit weißem Bauch nach oben.
- **Wieder Zug:** In ≈ 0,1 s rollt er um 180° zurück. Dabei blitzt die ganze Flanke auf.

Jeder Wechsel zwischen gespannter und lockerer Schnur erzeugt so das Bild „gesunder Fisch, kippt, liegt sterbend bauchoben, schreckt hoch“. Gesteuert wird das allein über die Rute.

**Warum er im Winter beim Barsch funktioniert:**
- Im kalten Wasser sparen Barsche Energie und **bevorzugen geschwächte Beute**. Ein bauchoben taumelnder Fisch ist das stärkste Schwächesignal, und er kostet den Räuber keine Jagd.
- Die Aktion braucht **keine Strecke und kein Tempo**. Schnur kurz locker lassen und wieder spannen reicht, das passt zu kurzen, ruhigen Winterführungen am Eisloch.
- Der weiße Bauch blitzt beim Kentern und beim Zurückrollen über die volle Flanke auf, deutlich sichtbar auch im dunklen Winterwasser (Variante *Barschling* mit nachleuchtendem Bauch).
- 12 g, 6,9 gf unter Wasser: genug für 3–10 m. Gekentert liegt er am Grund **bauchoben mit Haken nach oben**, hängt also seltener an Steinen und Muscheln.

## Was ist neu?

- **Kernidee:** Eine **Stabilitäts-Umkehr als Aktion**. Normale Köder sind bauchlastig, damit sie aufrecht schwimmen. Der Totsteller ist hydrostatisch *instabil* und wird nur vom Schnurzug aufrecht gehalten. Zwischen beiden Zuständen liegt eine scharfe Schwelle (Verzweigung) bei T* = B·d_B/d_e ≈ 0,09·W'.
- **Keine bewegten Teile:** Die ganze Aktion entsteht aus der Lage von Schwerpunkt, Auftriebspunkt und Öse. Die Bauchhälften sind mit geschlossenen Luftkammern gedruckt (0,2 ml).
- **Gesteuert über die Schnur:** gespannt = lebendig, locker = tot. Der Angler entscheidet, wie lange der Köder „stirbt“.
- **Abgrenzung:** „Dying-Minnow“-Köder gibt es für die Oberfläche (sie liegen schräg und zucken). Vertikalköder sind durchweg bauchlastig. Einen absichtlich kopflastigen Vertikalköder, der bei lockerer Schnur kentert, kenne ich nicht. Markt-Check ohne Online-Recherche (Nutzervorgabe), aus Fachwissen. Im Katalog gibt es Roll-Aktionen über Resonanz (063), Silhouette (007) oder Linsen (065), aber keine Kenter-Verzweigung.

## Physik in Zahlen

Rechnung: [`kentern.py`](kentern.py) (Massen, Trägheit und Querschnitte aus den STLs, Rollgleichung mit Zusatzträgheit und quadratischer Dämpfung)

![Mechanik](mechanik.png)

| Größe | Wert |
|---|---|
| Masse / Volumen / Unterwassergewicht | 12,2 g / 5,27 ml (davon 0,20 ml Luftkammern) / 6,9 gf (ohne Haken) |
| Schwerpunkt z / Auftriebspunkt z | +1,37 / +0,02 mm → **d_B = 1,35 mm kopflastig** |
| Schnuröse über dem Schwerpunkt d_e | 11,6 mm (x = 3,7 mm = Wirkpunkt → hängt waagerecht) |
| Kenterschwelle T* | 0,09·W' (stehend), 0,20·W' (beim Absinken, Widerstand greift am Auftriebspunkt an – Annahme) |
| Trägheit Rollen: Körper / mitbewegtes Wasser | 274 / 182 g·mm² |
| Kentern 5° → 150° | 0,38 s (Pause), 0,25 s (Absinken an lockerer Schnur) |
| Zurückrollen 175° → 30° | 0,12 s (Zug = W'), 0,08 s (Ruck 2·W') |
| Nachpendeln | gekentert ±40–50°, klingt in ≈ 1 s ab (Taumeln) |

**Festigkeit:** Schnuröse, Bauchöse und Schwanzöse sitzen im durchgehenden **PETG-Rückgrat** (1,6 mm). Die Ösenränder sind 1,2/1,3/1,1 mm breit und halten je ≈ 50–60 N (geschätzt). Die Last läuft nicht über Klebung.

## Steckbrief

| | |
|---|---|
| Länge | 64 mm (mit Schwanzflosse), Höhe 21 mm, Dicke 9,2 mm |
| Gewicht | 12,2 g ohne Haken |
| Tiefe | 3–10 m, vertikal (Eis, Boot) |
| Führung | Anheben 20–30 cm, dann **Schnur locker** geben (Rutenspitze 10–20 cm vorschieben): Er kentert und taumelt bauchoben 1–3 s. Wieder spannen: Rolle zurück. Am Grund 2–5 s „tot“ liegen lassen |
| Teile | 5 gedruckte Teile: Rücken rechts/links (Kupfer-PLA), Bauch rechts/links (PETG mit Luftkammer), Rückgrat mit Flosse und Ösen (PETG) + Drilling Gr. 10 am Schwanz, optional Einzelhaken am Bauch |

## Druckeinstellungen

| Teil | Material | Einstellungen |
|---|---|---|
| `back_right`, `back_left` | Kupfer-PLA | Teilungsfläche aufs Bett, 0,12 mm, 100 % Füllung, gehärtete Düse |
| `belly_right`, `belly_left` | PETG weiß / glow / rosé | Teilungsfläche aufs Bett, 0,12 mm, **4 Wände, 5 Decken-/Bodenlagen**, sonst 100 % – die Luftkammer ist im Modell, Slicer erzeugt sie automatisch; **dicht drucken** (Fluss 1,05, nicht zu kalt) |
| `spine` | PETG Orange / Chartreuse / Pink | flach, 0,15 mm, 100 % |

## Teile & Montage

1. Das Rückgrat in die Tasche einer rechten Hälfte legen (Rücken oben, Bauch unten). Danach die zweite Rücken- und die zweite Bauchhälfte aufsetzen. Alle Fugen mit 2K-Epoxid verkleben, auch die waagerechte Fuge zwischen Rücken und Bauch.
2. **Dichtprobe** der Bauchkammern: Den Köder 2 min in warmes Wasser halten; es dürfen keine Bläschen aufsteigen. Undichte Bauchhälften mit dünnem Epoxid überziehen.
3. **Kenterprobe** in einem Glas Wasser: Den Köder an der Schnur hängen, dann die Schnur loslassen. Er muss kentern. Kentert er nicht, ist Wasser in der Kammer oder zu viel Kleber am Bauch. Mehr dazu unter Feintrimm.
4. Den Drilling Gr. 10 mit Sprengring an die Schwanzöse. Optional einen Einzelhaken Gr. 8 an die Bauchöse. Die Schnur mit Snap und kleinem Wirbel an die Rückenöse (Rollen vorbeugen).

## Parameter

`067-totsteller.scad`:
- `zs`: Trennhöhe Kupfer/PETG. Tiefer liegt mehr Kupfer, er wird stärker kopflastig und kentert schneller.
- `cavity()`: Luftkammer im Bauch
- `ze`: Ösenhöhe. Höher bedeutet eine kleinere Kenterschwelle.
- `xg`: Ösenposition x (= Wirkpunkt)
- `sp`: Rückgratdicke
- `prof`, `outl()`: Körperform

**Feintrimm:**
- Kentert er zu träge → `zs` −2,5 (mehr Kupfer oben).
- Kentert er schon bei leichter Spannung → `ze` 14 (Schwelle sinkt).
- Hängt er schräg → `xg` um ±0,5 mm.

**Geprüft:**
- Alle 5 STLs sind wasserdicht. Rücken und Rückgrat bestehen aus je einem Körper, die Bauchhälften aus je einem Körper mit einer geschlossenen Luftkammer (0,10 ml).
- **Kollisionsfrei:** Das Schnittvolumen zwischen Rücken, Bauch und Rückgrat ist 0 mm³.
- Wandstärken: Kupferrücken und Bauch ≥ 0,57 mm (nur an den Laschendurchführungen oben und unten, sonst ≥ 1 mm). Luftkammerwand ≥ 1,0 mm zum Rückgrat, ≥ 1,0 mm nach außen. Rückgrat ≥ 1,05 mm.
- Masse, Schwerpunkt, Auftriebspunkt, Trägheit und Querschnitte stammen aus den STL-Volumina.

## Design & Vermarktung

- **Claim:** „Lass locker – und er stellt sich tot.“
- **USPs:**
  1. **Sterbender Fisch auf Kommando:** Schnur locker heißt bauchoben, Schnur gespannt heißt lebendig. Das ist das stärkste Winter-Signal, ohne Tempo.
  2. **Kenterblitz:** Bei jeder Rolle blitzt die ganze weiße Bauchseite auf.
  3. **Keine Mechanik:** nur Schwerpunkt-Physik, robust, nichts kann klemmen oder einfrieren.
- **Farbvarianten:** ![Farben](farben.png)
  - *Gründling*: braun patiniertes Kupfer, weißer Bauch, orange Flosse
  - *Barschling*: oliv patiniertes Kupfer, nachleuchtender Bauch, Chartreuse
  - *Rotfeder*: poliertes Kupfer, rosé Bauch, pinke Flosse
- **Zielgruppe:** Eis- und Vertikalangler und alle, die „Totstell-Rigs“ mit Gummifisch kennen. Der Effekt lässt sich am Glas sofort zeigen (Schnur loslassen → kentert) und eignet sich gut für Kurzvideos.

## Offene Punkte

- **Kenterschwelle beim Absinken:** Dass der Widerstand am Auftriebspunkt angreift, ist eine Annahme. Fällt er an lockerer Schnur kopfvoran, kann das Kentern später einsetzen. Das muss im Becken geprüft werden.
- **Schnurdrall:** Kentert er immer zur selben Seite, legt die Schnur pro Zyklus eine halbe Wicklung um den Köder. Diese wickelt sich beim Zurückrollen meist wieder ab. Trotzdem einen Wirbel verwenden. Ob er bevorzugt zu einer Seite kippt, hängt von kleinen Druckasymmetrien ab.
- **Dichte Luftkammern:** Dringt Wasser ein, wird er weniger kopflastig, bleibt aber kopflastig (d_B ≈ 1,0 mm ohne Luft, geschätzt). Die Aktion wird dann nur langsamer.
- **Die Dämpfung** (Plattenansatz, Cd 1,5) und damit Nachpendeln und Kenterzeit sind geschätzt.
- **Haken:** Gekentert zeigt der Schwanzdrilling nach oben. Ob Barsche im Rückenlage-Zustand gut haken, ist offen. Die Bauchöse erlaubt einen zweiten Einzelhaken.

## Ideen für Varianten

- **Zeitzünder-Kentern:** eine kleine Wasserkammer, die beim Absinken langsam vollläuft. Dann kentert er erst nach 2–3 s am Grund.
- **Flacher „Plattfisch“-Totsteller**, der gekentert wie ein Blatt zum Grund taumelt (größere Seitenfläche, mehr Drift).
- **Schwerer 20-g-Totsteller** für 10–20 m mit Wolfram-PLA-Rücken.

*Lizenz: CC BY-SA 4.0*
