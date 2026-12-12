# 025 – Kipplippe

![Vorschau](preview.png)
![Mechanik: Laufstellung (rot) und gekippt (blau)](mechanik.png)

## Konzept
Ein schwimmender Crankbait, dessen **Tauchschaufel bei Hindernissen nach hinten wegklappt und von selbst zurückschnappt**. Die Lippe hängt auf einer Querachse unter dem Kinn und wird **nur von Magneten gehalten**:

1. **Laufstellung:** Ein kurzer Hebelarm an der Lippe liegt an einem **anziehenden Haltemagneten** an (Lippe −40°). Der Köder taucht und läuft wie ein normaler Crank.
2. **Hindernis:** Trifft die Lippe auf Holz, Stein oder Kraut und das Moment übersteigt die Magnethaltekraft (≈ 0,45 N an der Lippenspitze), **reißt der Hebel ab**. Die Lippe klappt bis zu 90° nach hinten an den Bauch.
3. **Auftauchen:** Ohne Lippe fehlt der Tauchauftrieb. Der schwimmende Körper **steigt über das Hindernis**, statt sich festzubeißen. Dabei taumelt er kurz, was als Fluchtreiz wirkt.
4. **Rückstellung:** Ein **abstoßender Rückstellmagnet** bei 50° drückt den Hebel aus der Klappstellung zurück. Der Haltemagnet fängt ihn wieder ein, und es klickt hörbar. Der Köder taucht erneut ab.

Das Ergebnis ist ein Crank, der durch Totholz und Steinpackungen gekurbelt werden kann und sich dabei selbst befreit. Jede Befreiung erzeugt einen Ausbruch nach oben mit Klick, also das Fehlverhalten, das beim Crankbait-Angeln oft die Bisse bringt (Deflection Bite).

## Was ist neu?
- **Kernidee:** Eine magnetisch verriegelte, scharnierte Tauchschaufel mit **bistabiler Magnetlogik**. Sie besteht aus einem anziehenden Halte- und einem abstoßenden Rückstellmagneten. Die Lippe gibt bei Überlast nach, klappt weg und stellt sich ohne Zutun des Anglers wieder ein.
- **Abgrenzung:**
  - [US 6,722,079](https://patents.google.com/patent/US6722079B1/en) und [US 7,735,256](https://patents.google.com/patent/US7735256B2/en) sind Snag-Release-Clips bzw. Abreißsysteme. Sie lösen die *Schnur* bzw. den Haken, nicht die Tauchschaufel, und stellen nichts zurück.
  - [US 6,041,539](https://patents.google.com/patent/US6041539A/en) hat eine auslenkbare Lippe, aber für das Wurfverhalten (Aerodynamik). Sie hat keine Überlastfunktion und keine Magnete.
  - [US 11,224,210](https://patents.google.com/patent/US11224210B2/en) verstellt die Lippe von Hand für verschiedene Tauchtiefen und ist im Betrieb fest.
  - Klappbare Crankbait-Lippen ohne Rückstellung oder federgetriebene Lippen habe ich nicht gefunden. Gängige „snagless“ Cranks setzen auf eine runde Lippe, die abprallt, nicht auf eine nachgebende.
- **Recherche:**
  - „magnetic breakaway diving lip crankbait“, „hinged diving lip returns spring snag“: keine nachgebende, magnetisch rückstellende Lippe gefunden.
- **Verworfen in dieser Runde:**
  - Ratschen-Zickzack-Ruder: [US 6,122,854](https://patents.google.com/patent/US6122854A/en).
  - Druckbalg-Tiefenregler: [US 9,738,361](https://patents.google.com/patent/US9738361B2/en), [US 3,973,350](https://patents.google.com/patent/US3973350A/en).
  - Porpoising-Köder: [US 2,758,409](https://patents.google.com/patent/US2758409A/en).
  - Brausetabletten-Köder: [US 2,910,800](https://patents.google.com/patent/US2910800A/en).

## Physik in Zahlen
**Magnete:** Paar Ø4 × 2 N52 mit Luftspalt 0,5 mm (PLA-Wand), Hebelarm 5 mm.

- Haltekraft im Kontakt ≈ 1–2 N, also Haltemoment ≈ 6–12 mN·m.
- Lippen-Strömungsmoment bei 1,5 m/s, Fläche ≈ 3,2 cm², Druckpunkt ≈ 12 mm vom Gelenk: ≈ 4,3 mN·m. **Die Lippe hält im Lauf**, mit etwa zweifacher Reserve.
- **Auslösung:** ≈ 0,45 N Zusatzkraft an der Lippenspitze. Das ist ein Ast- oder Steinkontakt, kein Wasserdruck. Der Abstand des Haltemagneten (`gap_m`) stellt die Schwelle ein.

**Rückstellung:** In Klappstellung liegt die Lippe fast parallel zur Strömung, das Restmoment ist ≈ 1 mN·m. Der abstoßende Magnet liefert ≈ 9 mN·m. **Die Lippe schnappt sicher zurück**, auch beim Weiterkurbeln.

**Gewicht und Auftrieb:**

| | Masse |
|---|---|
| PLA-Hälften (3 Wände, 20 % Infill, Luftkammer) | ≈ 10,9 g |
| PETG-Lippe | 0,7 g |
| 3 Magnete Ø4 × 2 | 0,6 g |
| Draht + 2 Drillinge Gr. 8 | 1,5 g |
| **Gesamt** | **≈ 14,5 g** |
| Verdrängung 16,8 ml | **+2,3 g Auftrieb** |

**Wichtig:** Mit 100 % Infill wiegt der Köder 18,7 g und *sinkt* (−1,9 g). Das Prinzip braucht Auftrieb. Infill ≤ 20 % ist Pflicht, und die Hülle muss mit Epoxid versiegelt werden.

## Steckbrief
| | |
|---|---|
| Kategorie | Crankbait (schwimmend, Mittelwasser) |
| Zielfisch | Barsch, Black Bass, Zander, Hecht im Totholz |
| Länge | 60 mm Körper, ≈ 66 mm mit Lippe |
| Gewicht | ≈ 14,5 g |
| Tauchtiefe (Schätzung) | 1,5–2,5 m |
| Aktionsprinzip | Bistabile Magnet-Kipplippe: anziehender Haltemagnet / abstoßender Rückstellmagnet; Überlast klappt die Lippe weg, der Köder steigt auf und taucht danach wieder ab |
| Führung | Gleichmäßig durch Hindernisse kurbeln. Nach jedem Kontakt kurz pausieren: Der Köder steigt mit Taumeln auf, der Klick lockt. |

## Druckeinstellungen
- **Hälften:** mit der Teilungsfläche aufs Bett, ohne Stützen. PLA, 0,15 mm Schicht, **3 Perimeter, 20 % Gyroid-Infill**.
- **Lippe:** PETG (zäh, bricht nicht am Gelenk), flach auf der Seite gedruckt, 100 % Infill.

## Teile & Montage
| Datei | Material | Anzahl |
|---|---|---|
| `stl/025-kipplippe-right.stl` | PLA | 1 |
| `stl/025-kipplippe-left.stl` | PLA | 1 |
| `stl/025-kipplippe-lip.stl` | PETG | 1 |

Zusätzlich nötig:

- 3 Neodym-Magnete Ø4 × 2 (N52);
- Edelstahl-Achse Ø1,5 × 18 mm (oder ein Nagel bzw. Stahlstift);
- Edelstahldraht Ø1,2 mm (≈ 90 mm);
- 3 Stücke 1,75-mm-Filament als Passstifte;
- 2 Drillinge Gr. 8 und Sprengringe;
- Epoxid.

Montage:

1. **Polarität prüfen:**
   - Ein Magnet kommt in den Lippenhebel.
   - Der Haltemagnet (Tasche bei 140°) muss ihn **anziehen**.
   - Der Rückstellmagnet (Tasche bei 50°) muss ihn **abstoßen**.
   - Markieren und einkleben.
2. Draht biegen: Nasenöse (Schnur), Bauchöse bei x = 4, Schwanzöse. Einlegen, Stifte stecken, die Hälften verkleben. Die ganze Hülle dünn mit Epoxid versiegeln.
3. Lippe zwischen die Ohren schieben und die Achse durchstecken. Die Enden mit einem Tropfen Epoxid sichern, nicht die Lippe festkleben.
4. **Test:** Die Lippe mit dem Finger nach hinten drücken und loslassen. Sie muss zurückschnappen und klicken. Im Wasser den Köder an einem Ast vorbeiziehen.

## Parameter
| Parameter | Bedeutung | Standard |
|---|---|---|
| `run_ang` | Lippenwinkel in Laufstellung (steiler = tiefer) | −40° |
| `fold` | Kippweg | 90° |
| `gap_m` | Wand vor den Magneten (größer = leichter auslösen) | 0,5 mm |
| `arm_L` | Hebelarm (länger = mehr Haltemoment) | 5 mm |
| `lip_L`, `lip_W`, `lip_t` | Lippengröße | 22 / 16 / 1,8 mm |
| `P` | Gelenkposition | (19, −11,2) |
| `prof`, `wall` | Körperprofil, Wandstärke | Ø20 × 24, 1,6 mm |

**Geprüft:**

- Alle drei STLs sind wasserdicht und bestehen aus je einem Körper.
- Wand um den Haltemagneten 2,4 mm, um den Rückstellmagneten 1,2 mm.
- Luftkammer zum Draht ≈ 1 mm.
- Engste Stelle 0,4 mm nur am gewollten Drahtaustritt der Schwanzöse.

## Ideen für Varianten
- Zwei Lippengrößen zum Wechseln (Achse ziehen): Flachläufer und Tieftaucher mit gleichem Körper.
- Weichere Auslösung für Krautfelder (`gap_m` = 0,9).
- Lippe mit Rassel-Kugel im Hebel, damit der Rückstell-Klick lauter wird.

*Lizenz: CC BY-SA 4.0*
