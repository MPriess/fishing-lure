# 070 – Falter

![Falter](preview.png)

> **Claim:** „Er öffnet sich im Fall – und leuchtet dem Barsch entgegen.“

## Konzept

Ein Vertikalköder mit **Klappflanken**. Die beiden Rumpfflanken (PETG, Innenseite Glow) hängen an je einer Längsachse knapp neben der Rückenmitte, wie zwei Buchdeckel am Buchrücken. Fest stehen der Kupferkopf, die Rückenleiste, das Rückgrat mit beiden Ösen und ein Kupfer-Bauchkiel.

- **Absinken an lockerer Schnur:** Die Anströmung von unten trifft die schräg hängenden Bauchflossen. Die Bäuche schwenken nach außen-oben auf, je Flanke 30–34°, in ≈ 0,3 s. Die **leuchtenden Innenseiten zeigen jetzt schräg nach unten**, genau dorthin, wo beim Vertikalangeln die Barsche stehen.
- **Anheben:** Die Strömung von oben klappt die Flanken in ≈ 0,1 s zu. Sie **klatschen** an den Bauchkiel, das Licht verschwindet.
- **Hängen in der Pause:** Die Schwerkraft schließt die Flanken in ≈ 0,2 s. Der Köder steht dann als normaler Barschling still.

Jeder Zupfer erzeugt so einen Wechsel aus geschlossenem Fisch, aufklappendem Leuchtfalter beim Fall und Klatschen beim Anheben.

**Warum er im Winter beim Barsch funktioniert:**
- **Der Fall ist die Bissphase:** Im kalten Wasser nehmen Barsche den Köder meist beim Absinken oder kurz danach. Genau dann öffnet der Falter und zeigt die größte, hellste Fläche.
- **Licht nach unten:** Unter Eis und in 4–15 m Tiefe ist es dunkel. Die Glow-Innenseiten werden vor dem Ablassen mit der Stirnlampe geladen und strahlen beim Öffnen zu den Fischen unter dem Köder. Geschlossen bleibt das Licht verborgen. Gerade dieser Wechsel macht den Blitz auffällig, ein dauerhaft leuchtender Köder bietet ihn nicht.
- **Wenig Tempo nötig:** Ab ≈ 0,25 m/s Sinkgeschwindigkeit öffnet er. Kurzes Anheben um 10–20 cm reicht, also genau die sparsame Winterführung.
- **Leises Klatschen:** Das Zuklappen erzeugt einen kurzen, tiefen Kontaktimpuls für die Seitenlinie, kein Dauergerassel.
- 16,3 g, 8,6 gf unter Wasser, rollstabil offen wie geschlossen: passend für 4–12 m.

## Was ist neu?

- **Kernidee:** **Strömungsgesteuerte Klappflanken mit Rückenachsen.** Die Flanken arbeiten wie Wetterfahnen. Sie öffnen bei Anströmung von unten, schließen bei Anströmung von oben, und die Schwerkraft schließt bei jedem Winkel (kein Totpunkt). Die Leuchtfläche ist nur im Fall sichtbar.
- **Verworfene Vorstufe:** Flanken mit Achsen an der Bauchkante hatten einen Schwerkraft-Totpunkt bei 9° und wurden beim Anheben weiter aufgedrückt. Die Rechnung hat das vor dem Druck gezeigt, deshalb sitzen die Achsen jetzt am Rücken.
- **Abgrenzung:**
  - Es gibt *Oberflächenköder mit seitlichen Klappflügeln aus Blech*, die an der Oberfläche paddeln.
  - *Gegliederte Köder* knicken seitlich.
  - Im Katalog: 062 Fächler stellt nur Brustflossen per Schnurspannung (V-Fall), 067 Totsteller kentert ganz.
  - Einen Unterwasserköder, dessen Rumpf sich beim Absinken der Länge nach aufklappt und eine verborgene Leuchtfläche nach unten zeigt, kenne ich nicht. Markt-Check ohne Online-Recherche (Nutzervorgabe), aus Fachwissen.

## Physik in Zahlen

Rechnung: [`falter.py`](falter.py). Massen, Schwerpunkte und Auftriebspunkte stammen aus den STLs. Die Kräfte auf die Flanke rechnet ein Panel-Druckmodell direkt auf dem Flanken-Mesh (Staudruck luvseitig C = 1,0, Sog leeseitig 0,3). Hinzu kommen Drehträgheit mit mitbewegtem Wasser und Schwerkraft/Auftrieb.

![Mechanik](mechanik.png)

| Größe | Wert |
|---|---|
| Masse | 16,3 g (Kopf 7,8 und Bauchkiel 2,4 Kupfer-PLA; Flanken 3,9, Leiste 1,4, Rückgrat 0,8 PETG) |
| Volumen / Unterwassergewicht | 7,7 ml / 8,6 gf (ohne Haken) |
| Wirkpunkt x / Ösen x | 10,62 / 10,6 mm → hängt waagerecht |
| Rollstabilität (Auftriebspunkt über Schwerpunkt) | +0,50 mm geschlossen, +0,68 mm offen |
| Moment je Flanke bei 0° / 10° / 30° | Absinken 0,4 m/s: +10 / +30 / +88 µN·m · Anheben 0,3 m/s: −23 / −34 / −65 · Ruhe: −4 / −7 / −14 (+ = öffnet) |
| Öffnen beim Absinken | ab ≈ 0,25 m/s; 90 % offen nach 0,29 s, Sinkgeschwindigkeit 0,45 m/s |
| Schließen | beim Anheben (0,3 m/s) 0,10 s, in Ruhe (Schwerkraft) 0,20 s |
| Anschlag | 30°-Schräge unter der Rückenleiste, mit 0,3 mm Spalt effektiv ≈ 34° (33° frei, 36° Anlage) |

**Festigkeit:** Die Zuglinie Schnuröse → Mast → Hakensteg → Hakenöse ist durchgehend PETG (3 × 3 mm, flach gedruckt, Zug in der Schichtebene) → ≈ 400 N. Ösenränder 1,3 / 1,4 mm breit: 2 × 1,3 × 3 mm² × 45 MPa ≈ **350 N**. Flanken, Leiste und Kopf liegen nicht im Kraftweg.

## Steckbrief

| | |
|---|---|
| Kategorie | Winter-Barsch / Vertikalköder (Eis, Boot) |
| Zielfisch | Barsch (Winter, 4–12 m) |
| Länge / Höhe / Breite | 67 mm (mit Schwanz) / 21 mm Körper (32 mm mit Ösen) / 12,8 mm Körper, 17 mm mit Bauchflossen |
| Gewicht (berechnet) | 16,3 g ohne Haken, sinkend (8,6 gf) |
| Lauftiefe / Verhalten | 4–12 m vertikal; Absinken → Flanken auf (Leuchten nach unten), Anheben → Klatschen, zu; Ruhe → zu |
| Gewässer / Technik | Eisloch, Vertikal vom Boot, Faulenzen mit lockerem Absinken |

## Druckeinstellungen

| Teil | Material | Einstellungen |
|---|---|---|
| `head_right`, `head_left` | Kupfer-PLA | Teilungsfläche aufs Bett, 0,12 mm, 100 % |
| `chin` | Kupfer-PLA | flache Oberseite aufs Bett, 0,12 mm, 100 % |
| `ridge_right`, `ridge_left` | PETG dunkel (oliv / schwarzgrün / flieder) | Teilungsfläche aufs Bett, 0,12 mm, 100 %. Gelenkaugen liegen waagerecht, keine Stützen |
| `wing_right`, `wing_left` | **Erste 3 Schichten Glow-PETG**, dann Farb-PETG (Farbwechsel bei 0,6 mm) | Innenfläche aufs Bett, 0,2 mm, 100 %. Bauchflossen 35° geneigt, keine Stützen |
| `spine` | PETG Orange / Chartreuse / Pink | flach, 0,2 mm, 100 % |
| `pin` (2×, besser 4× drucken) | PETG | liegend, 0,12 mm, langsam |
| `eye` (2×) | PETG | flach, 0,12 mm |

Stützen: keine.

## Teile & Montage

Stückliste: 12 gedruckte Teile (2 Kopfhälften, 2 Leistenhälften, 2 Flanken, Rückgrat, Bauchkiel, 2 Stifte, 2 Augen) · 1 Sprengring Gr. 3 · **Einzelhaken Gr. 6–8 empfohlen** (ein Drilling kann sich an den Bauchflossen verfangen) · 2K-Epoxid.

1. **Bauchkiel** von vorn auf den Hakensteg des Rückgrats schieben und verkleben.
2. **Rückenleiste:** Die beiden Leistenhälften um die Rückenplatte des Rückgrats legen und miteinander verkleben. Die Gelenkaugen müssen klebstofffrei bleiben.
3. **Kopf:** Die Kopfhälften um Rückgrat und Bauchkiel kleben (Passstift setzen). Die Stirnfläche der Leiste an den Kopf kleben.
4. **Flanken einhängen:** Die Flankenaugen zwischen die Leistenaugen setzen und den Stift von hinten durch alle Augen schieben. Vorn im ersten Leistenauge mit einem Tropfen Sekundenkleber sichern. Die zweite Seite genauso montieren.
5. **Funktionsprobe** im Waschbecken: Den Köder an der Schnur zügig absinken lassen, die Flanken öffnen sich. Anheben schließt sie mit leisem Klack, Stillhalten schließt sie ebenfalls. Klemmt eine Flanke, das Auge mit einem Bohrer Ø 1,5 nachreiben.
6. Vor dem Angeln die Innenflächen mit der Stirnlampe 10–20 s laden.
7. Einzelhaken mit Sprengring an die Bauchöse, Schnur mit Snap an die Rückenöse.

## Parameter zum Anpassen

`070-falter.scad`:
- `thmax`: Anschlagwinkel (Schräge unter der Leiste)
- `ya`, `Q0`, `Q1`: Lage der Gelenkachsen
- `ra`, `rp`: Gelenkauge und Stift
- `xf0`, `xf1`, `zf`, `Lf`, `df`: Bauchflosse. Größer oder steiler bedeutet: öffnet früher und weiter.
- `cx0`, `cx1`, `cw`: Bauchkiel. Mehr Kupfer heißt stabiler und schwerer.
- `xg`: Ösen x (= Wirkpunkt). `prof`, `outl()`: Körperform.

**Geprüft:**
- Alle 10 STLs sind wasserdicht, einteilig und liegen flach auf.
- **Kollisionsfrei** bei 0°, 15°, 30° und 33° Öffnung: Flanke–Kopf, Flanke–Leiste (beide Seiten), Flanke–Rückgrat, Flanke–Bauchkiel, Flanke–Flanke jeweils 0 mm³. Erst ab ≈ 34° liegt die Flanke an der Anschlagschräge an.
- Kopf–Rückgrat, Leiste–Rückgrat, Kopf–Bauchkiel, Bauchkiel–Rückgrat: 0 mm³.
- Aus der Hülle ragen nur Mast und Hakensteg des Rückgrats.

## Design & Vermarktung

- **Claim:** „Er öffnet sich im Fall – und leuchtet dem Barsch entgegen.“
- **USPs:**
  1. **Leuchtet nur, wenn er fällt:** Die verborgenen Glow-Innenseiten blitzen bei jedem Absinken nach unten auf.
  2. **Zwei Köder in einem:** geschlossen ein natürlicher Barschling, offen ein breiter, heller Falter. Dazu ein leises Klatschen beim Anheben.
  3. **Rein mechanisch:** keine Batterie, keine Feder. Strömung und Schwerkraft steuern die Flanken.
- **Farbvarianten:** ![Farben](farben.png)
  - *Barschling*: Kupferkopf, dunkelgrüne Leiste, oliv Flanken mit Glow-Grün innen, Orange
  - *Nachtfalter*: oliv patiniertes Kupfer, dunkelgrüne Flanken mit Glow-Weiß innen, Chartreuse
  - *Lilablitz*: helles Kupfer, fliederfarbene Flanken mit Glow-Rosé innen, Pink
- **Zielgruppe:** Eisangler und Vertikalangler, die nachts oder in großer Tiefe fischen. Im Aquarium oder Waschbecken ist der Effekt sofort sichtbar (Klapp-Video mit Stirnlampe).

## Offene Punkte

- **Panel-Druckmodell:** Die Momente sind eine Näherung (Newton-Platte, Sog geschätzt). Die Öffnungsschwelle (≈ 0,25 m/s) kann real höher liegen. Dann die Bauchflossen vergrößern (`Lf`, `df`).
- **Drall beim Absinken:** Öffnen die Flanken ungleich, kann der Köder leicht kreiseln. Einen Wirbel verwenden.
- **Gelenkstifte Ø 1,3 mm** sind die schwächste Stelle (nur Flankenlast). Ersatzstifte mitdrucken.
- **Eis im Gelenk:** An der Oberfläche bei Frost können die Gelenke festfrieren. Den Köder vor dem Ablassen kurz im Wasser bewegen.
- Wassertest und Fischreaktion ungetestet.

## Ideen für Varianten

- **Vier Klappflächen** (Flanken und Rückenflossen) für ein Kreuz-Leuchten.
- **Spiegel-PETG innen** statt Glow für Tageslicht-Blitze im Flachwasser.
- **Asymmetrische Bauchflossen:** Eine Flanke öffnet früher, der Köder taumelt im Fall.

*Lizenz: CC BY-SA 4.0*
