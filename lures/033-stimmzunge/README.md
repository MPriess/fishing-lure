# 033 – Stimmzunge

![Vorschau](preview.png)
![Halbschnitt: Maul-Einlass → Vorkammer → Stimmplatte (grau) mit Zunge (gelb) → Unterkammer → Auslässe an den Flanken; blau die Wolframkugeln](mechanik.png)

## Konzept
Ein sinkender Stick-Bait, der beim Einholen **einen reinen Ton singt**, wie eine Mundharmonika unter Wasser.

1. Das Maul ist ein Einlass. Der Staudruck drückt Wasser in eine **Vorkammer**.
2. Deren Boden ist eine **Stimmplatte** mit einem Schlitz. Über dem Schlitz liegt eine dünne PETG-**Zunge** mit 0,4 mm Ruhespalt.
3. Das Wasser leckt durch den Spalt in die Unterkammer und tritt an den Flanken aus, wo der Druck niedrig ist.
4. Diese Leckströmung facht die Zunge zur Eigenschwingung an. Sie **schwingt durch den Schlitz hindurch** (Durchschlagzunge) und unterbricht dabei den Strom periodisch.

Es entsteht ein Ton bei der Eigenfrequenz der Zunge, **≈ 150–300 Hz**. Das ist genau der Bereich, in dem Barsch, Hecht und Karpfenartige am empfindlichsten hören. Die Tonhöhe wählt man über die Zungenlänge, so wie die Stimmzungen einer Harmonika.

Rasseln klicken zufällig und breitbandig. Die Stimmzunge gibt dagegen einen **gleichbleibenden, tonalen Lockruf**, der nicht von der Rutenarbeit abhängt. Gedacht ist er für trübes Wasser und für die Nacht.

## Was ist neu?
- **Kernidee:** Eine strömungsangeregte Durchschlagzunge (Prinzip Harmonika/Akkordeon), gespeist vom Staudruck am Maul, als Tongenerator im Köder. Die Tonhöhe ist über austauschbare Zungen abstimmbar.
- **Abgrenzung:**
  - [US 5,497,581](https://patents.google.com/patent/US5497581): Eine Stahlzunge *schlägt auf* die Riffelung eines drehenden Körpers, wie eine Ratsche. Das ist Anschlagen, keine strömungserregte Eigenschwingung.
  - [US 4,102,075](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/4102075): selbstresonierende Kammer, ohne Zunge.
  - US 2,624,146: elektromagnetisch angetriebene Zunge an der Rute.
  - Elektronische Klangköder ([US 5,177,891](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/5177891), [US 7,207,135](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/7207135)) brauchen Batterie und Lautsprecher.
  - Einen Köder mit Durchschlagzunge habe ich nicht gefunden.
  - Im Repo arbeiten Köder 003 (Wirbelablösung) und 022 (Schwingdüse) ebenfalls mit Strömungsoszillatoren. Sie erzeugen aber Bewegung bzw. eine Schubspur, keinen abgestimmten Ton.
- **Physik:** Fletcher & Rossing, *The Physics of Musical Instruments* (Springer), Kapitel über Zungeninstrumente. Die Durchschlagzunge ist ein Leckströmungs-Oszillator: Die Strömung durch den veränderlichen Spalt liefert pro Periode Energie an die Zunge.
- **Verworfen in dieser Runde:**
  - Sanduhr-Köder (Kugeln rieseln in der Pause nach vorn, der Kopf senkt sich langsam): Stahlschrot verstopft enge Öffnungen, und ein Kugelkolben hängt an der Drucktoleranz. Verwandt ist außerdem [US 4,630,389](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/4630389) (Luft-Zeitgeber, der die Lage ändert).
  - Tragflügel-Köder, der bei Tempo aus dem Wasser steigt: [US 5,956,889](https://patents.google.com/patent/US5956889) (Hydroplaning, wird „airborne“) und [US 11,751,551](https://patents.google.com/patent/US11751551) (Hydrofoil-Köder).
  - Stoßheber-Klopfer (Widder): Das Ventil bliebe durch den Staudruck geschlossen, der Rückschlag ist unsicher.

## Physik in Zahlen
**Zungenfrequenz** (Kragbalken, PETG E ≈ 2,1 GPa, 4 × 0,5 mm):

- Formel: f = (1,875²/2π) · √(EI / (m′·L⁴)).
- m′ = Zunge 2,5 g/m + mitbewegtes Wasser ρπ(b/2)² ≈ 12,6 g/m. Das Wasser dominiert.

| Zungenlänge | f (frei) | Erwartung im engen Schlitz |
|---|---|---|
| 12 mm | ≈ 295 Hz | ≈ 230–270 Hz |
| **14 mm** | ≈ 217 Hz | ≈ 170–200 Hz |
| 17 mm | ≈ 147 Hz | ≈ 115–135 Hz |

Der enge Schlitz erhöht die mitbewegte Wassermasse, deshalb liegt die Frequenz real etwa 10–20 % tiefer.

**Antriebsdruck:**

- Vorkammer ≈ Staudruck ½ρv², an den Flankenauslässen etwa −0,3·½ρv².
- Bei 0,5 m/s ergibt das Δp ≈ 160 Pa, bei 1 m/s ≈ 650 Pa. Eine Harmonika-Zunge spricht an Luft schon bei einigen zehn bis hundert Pa an.
- Wasser liefert bei gleichem Druck 800-fach mehr Masse und Impuls. Die Zunge ist aber auch viel stärker gedämpft. Wo die Schwelle unter Wasser genau liegt, ist offen.

**Masse und Lage:**

- Körper (PLA, mit Luftkammer) 9,0 g, Wolfram Ø6 hinten 2,06 g, Ø5 vorn 1,19 g, Platte und Zunge 0,34 g, Draht und Drilling ≈ 1,45 g. Zusammen **≈ 14,0 g**.
- Verdrängung 11,2 ml. Die Kammern sind geflutet und zählen nicht.
- Damit **sinkt** der Köder mit −2,8 g. Er liegt waagerecht (Schwerpunkt x 4,3, Auftriebspunkt x 4,4) und kippt nicht, denn der Schwerpunkt liegt 2,4 mm unter dem Auftriebspunkt.

## Steckbrief
| | |
|---|---|
| Kategorie | Stick-Bait / Klangköder, sinkend |
| Zielfisch | Barsch, Hecht, Zander, Döbel, Karpfenartige (Raubfisch nachts, trübes Wasser) |
| Abmessungen | 69 × 17 × 22 mm |
| Gewicht | ≈ 14 g |
| Aktionsprinzip | Strömungsangeregte Durchschlagzunge (Harmonika-Prinzip), gespeist vom Staudruck am Maul: reiner Ton 150–300 Hz, Tonhöhe über Zungenlänge wählbar |
| Führung | Gleichmäßig einholen (0,5–1,2 m/s) oder in der Strömung halten. Der Ton läuft, solange Wasser durch das Maul strömt. Absinken lassen und wieder anziehen ergibt Ton – Stille – Ton. |

## Druckeinstellungen
- **Körperhälften:** PLA, flach auf der Teilungsfläche, 0,2 mm Schicht, 3 Wände, 100 % Infill. Luftkammer, Kammern und Kanäle sind im Modell ausgespart.
- **Stimmplatte:** PETG, flach, 0,1 mm Schicht, damit der Schlitz maßhaltig wird.
- **Zunge:** PETG, flach, **die Zunge liegt auf dem Druckbett**, 0,1 mm Schicht (5 Lagen), Linien längs zur Zunge (0°). Dann ist sie steifer und gleichmäßiger.
- Keine Stützen nötig.

## Teile & Montage
| Datei | Material | Anzahl |
|---|---|---|
| `stl/033-stimmzunge-right.stl`, `-left.stl` | PLA | je 1 |
| `stl/033-stimmzunge-plate.stl` + `-reed.stl` (L 14, ≈ 190 Hz) | PETG | je 1 |
| `-plate-L12.stl` + `-reed-L12.stl` (höher) / `-plate-L17.stl` + `-reed-L17.stl` (tiefer) | PETG | optional |

Zusätzlich nötig:

- Wolframkugeln Ø6 und Ø5;
- Edelstahldraht Ø1,2 mm;
- 6 Stifte aus 1,75-mm-Filament (4 für die Hälften, 2 für Zunge und Platte);
- 1 Drilling Gr. 6 oder ein Einzelhaken;
- Zweikomponentenkleber.

Montage:

1. Die Zunge mit zwei Stiften auf die Platte stecken, mit einem Tropfen Sekundenkleber nur auf den Stiften sichern. **Prüfen:** Die Zunge muss frei und ohne Streifen durch den Schlitz schwingen. Gegenlicht zeigt einen gleichmäßigen Spalt.
2. **Trockentest:** In die Platte blasen, die Zunge soll summen. Unter dem Wasserhahn (Strahl auf das Maul) sollte ein Ton hörbar sein.
3. Draht biegen: Stirnöse oben am Kopf, Bauchöse bei x = −10, Schwanzöse am Heck. Draht und Kugeln in die rechte Hälfte legen, Stimmplatte in ihre Tasche.
4. Hälften verkleben. **Kein Kleber in Maul, Kammern oder Auslässe!**

## Parameter
| Parameter | Bedeutung | Standard |
|---|---|---|
| `reed_L` | Zungenlänge, Tonhöhe ∝ 1/L² | 14 mm |
| `reed_t` | Zungendicke, Tonhöhe ∝ t (und Ansprechschwelle) | 0,5 mm |
| `set_h` | Ruhespalt der Zunge über der Platte. Mehr: spricht später an, lauter. Weniger: spricht früher an. | 0,4 mm |
| `gap` | Spiel Zunge–Schlitz je Seite | 0,15 mm |
| `inlet_d` | Maul-Durchmesser | 3,5 mm |
| `balls` | Wolfram-Kiel (x, z, Ø) | (−6,2/−5,1/6), (25,5/−5,0/5) |

**Geprüft:**

- Alle STLs sind wasserdicht, Volumenkörper, je ein Körper.
- Kleinste Wandstärke ≥ 1,17 mm. Dünner wird es nur an gewollten Öffnungen: Maul, Ösen, Auslässe, Stiftenden.
- Im Ruhewasser liegt der Köder waagerecht.

## Offene Punkte
- **Wichtigster Punkt:** Ob und ab welchem Tempo die Zunge unter Wasser anspricht, ist nicht nachgewiesen. Durchschlagzungen sind als Leckströmungs-Oszillatoren bekannt, aber unter Wasser ist die Zunge stark gedämpft. Falls sie stumm bleibt: Zunge dünner (0,4 mm) und Ruhespalt kleiner (0,25 mm) wählen.
- Wie laut der Ton ist und wie weit er trägt, ist ungemessen. Mit einem Hydrofon oder dem Handy in einer Plastiktüte im Eimer lässt es sich prüfen.
- PETG ermüdet bei Dauerschwingung. Die Zunge ist ein Verschleißteil und leicht zu tauschen.

## Ideen für Varianten
- Zwei Zungen mit 5 % Verstimmung: Schwebung, „Akkordeon-Tremolo“.
- Messing-Zunge aus einer Ersatz-Stimmplatte einer Mundharmonika.
- Einlass mit Rückschlag: Ton nur beim Absinken, wenn die Strömung durch die Auslässe hereinkommt.

*Lizenz: CC BY-SA 4.0*
