# 019 – Wallerherz

![Vorschau](preview.png)
![Teilungsfläche mit Tesla-Ventil](mechanik.png)

## Konzept
Ein Wels-Vertikaljig für die Durchlaufmontage. In der Teilungsebene des Körpers ist ein **Tesla-Ventil** eingebaut: ein ventilloses Rückschlagventil aus Kanalschleifen, ohne bewegliche Teile.

Beim Vertikalangeln wird der Köder rhythmisch angehoben und abgesenkt. So läuft ein Zyklus:

- **Beim Anheben** steht an der Nase Staudruck an. Wasser strömt vorn ein, durch das Ventil in Durchlassrichtung, durch die **Lockstoffkammer** und hinten durch den Stopfen wieder hinaus.
- **Beim Absinken** (Heck voran, an gespannter Schnur) kehrt sich der Druck um. Die Schleifen des Tesla-Ventils lenken den Rückstrom aber gegen sich selbst um. Es fließt deutlich weniger zurück.

Unterm Strich wird aus dem Schwappen ein **Netto-Durchfluss**, also eine Pumpe. Der Lockstoff (z. B. Leber, Blut, Fischöl auf einem Watte- oder Schaumstoffkern) wird **nur beim Jiggen** ausgespült. Liegt der Köder still, steht das Wasser in der Kammer und der Duft bleibt im Köder.

Welse jagen stark über Geruch und Seitenlinie. Ein Jig, der seine Duftfahne genau dann legt, wenn er arbeitet, verbindet beides.

## Was ist neu?
- **Kernidee:** Ein **Tesla-Ventil als Pumpe im Köder**. Es richtet die ohnehin vorhandene Auf-und-ab-Bewegung zu gerichtetem Durchfluss gleich, ohne Klappe, Kugel oder Membran. Der Lockstoff wird dadurch *bewegungsgesteuert* abgegeben.
- **Abgrenzung:**
  - Duftköder mit Durchflusskammer (z. B. US 5,155,947) spülen beim Schleppen einfach durch. Ihr Rückschlagventil ist ein bewegliches Teil und soll nur Verlust vor dem Einsatz verhindern.
  - Jigs mit Tropfventil (US 5,321,906) geben gleichmäßig ab und reagieren nicht auf die Führung.
  - Motor- bzw. Kolbenspender (US 9,538,736) brauchen Energie.
  - Ein Köder mit Tesla-Ventil war in der Recherche nicht zu finden.
- **Recherche:**
  - [US 5,155,947 – Scented fishing lure (Durchfluss + Rückschlagventil)](https://patents.google.com/patent/US5155947)
  - [US 5,321,906 – Fishing scent delivery system (Jig mit Tropfventil)](https://patents.google.com/patent/US5321906)
  - [US 4,888,907 – Controlled attractant-discharge mechanism](https://patents.google.com/patent/US4888907)
  - [US 9,538,736 – Automatic fish attractant dispensing lure](https://patents.justia.com/patent/9538736)
  - [US 7,448,159 – Fish scent dispenser (einstellbares Ventil)](https://patents.google.com/patent/US7448159)
  - Physik: [Nguyen, Abouezzi & Ristroph (2021), *Early turbulence and pulsatile flows enhance diodicity of Tesla's macrofluidic valve*, Nat. Commun. 12, 2884](https://pmc.ncbi.nlm.nih.gov/articles/PMC8128925)
  - Suchbegriffe: „Tesla valve fishing lure scent pump“ und „scent chamber one-way flow jigging“. Treffer gab es nur zu Ventilen mit beweglichen Teilen bzw. ohne Bewegungssteuerung.
- **Verworfen in dieser Runde:**
  - Kresling-Origami-Kalmar (Zug–Torsions-Kopplung): Die Federkräfte reichen bei den kleinen Zugkräften nicht.
  - Garnele mit Durchschlag-Schwanz: zu nah an US 5,456,039 (Klappen ab Grenzgeschwindigkeit).
  - Hornhecht-Fadenköder: Hakenlose Seidenköder gibt es schon.

## Physik in Zahlen
**Antrieb:** Beim Anheben mit U ≈ 0,6 m/s liegt zwischen Nase (Staupunkt, Cp ≈ +1) und Heck (Nachlauf, Cp ≈ −0,3) etwa Δp ≈ 1,3 · ½ρU² ≈ **230 Pa** an.

**Kanal:**

| | Wert |
|---|---|
| Querschnitt | 1,8 × 1,8 mm |
| Länge | ≈ 90 mm inkl. Schleifen |
| Laminarer Durchfluss (ohne Umlenkverluste) | ≈ 1 ml/s, also ≈ 0,3 m/s im Kanal |
| Realistisch mit Verlusten | ≈ 0,2 m/s |
| **Re** | ≈ 350–530 |

Nguyen et al. messen, dass die Sperrwirkung des Tesla-Ventils **ab Re ≈ 200 einsetzt** und bei pulsierender Strömung stärker wird. Deshalb wurden die Kanäle bewusst breit statt mikrofluidisch fein ausgelegt.

**Pumpleistung (Schätzung):**

- Bei einer Diodizität von Di ≈ 1,3–1,8 bleibt pro Hub ein Netto-Anteil von 1 − 1/Di ≈ 25–45 % übrig.
- Bei ≈ 0,8 s Hub ergibt das ≈ **0,05–0,15 ml netto pro Jig-Zyklus**.
- Die Kammer fasst ≈ 2,4 ml, abzüglich Lockstoffträger.
- Bei einem Zyklus alle 2 s wird sie in ≈ 1–2 min einmal durchgespült. Das gibt eine schwache, gleichmäßige Duftfahne über eine Angelsession.

**Gewicht und Auftrieb:**

| | Wert |
|---|---|
| Körper PLA | 49,9 cm³ → ≈ 62 g (bei 100 % Infill) |
| 4 Stahlkugeln Ø10 | 16,4 g |
| PETG-Stopfen | 0,7 g |
| Gesamt | ≈ 79 g |
| Verdrängung | ≈ 57 ml |
| Abtrieb | **≈ +22 g** |

Das reicht für 5–10 m Tiefe. Für mehr Tiefe oder Strömung über dem Köder ein Laufblei aufschieben.

## Steckbrief
| | |
|---|---|
| Kategorie | Wels-Vertikaljig (Durchlaufmontage) mit Lockstoffpumpe |
| Zielfisch | Wels (Waller), auch Aal und Quappe |
| Länge / Ø | 123 mm / 28 mm |
| Gewicht | ≈ 79 g, sinkend (+22 g) |
| Aktionsprinzip | ventillose Tesla-Pumpe: Jiggen erzeugt einen Netto-Durchfluss durch die Lockstoffkammer |
| Führung | Vertikal vom Boot: kurze, kräftige Hübe (0,3–0,5 m) und kontrolliertes Absinken an gespannter Schnur |

## Druckeinstellungen
- **Körperhälften (PLA oder PETG):**
  - 0,2 mm Schicht, **100 % Infill**, damit das Gewicht wie berechnet stimmt;
  - Teilungsfläche aufs Bett, ohne Stützen;
  - Elefantenfuß-Kompensation an, sonst werden die 1,8-mm-Kanäle in der ersten Lage schmaler.
- **Stopfen (PETG):** 0,15 mm Schicht, Flansch aufs Bett.

## Teile & Montage
| Datei | Material | Anzahl |
|---|---|---|
| `stl/019-wallerherz-right.stl` | PLA/PETG | 1 |
| `stl/019-wallerherz-left.stl` | PLA/PETG | 1 |
| `stl/019-wallerherz-plug.stl` | PETG | 1 (Ersatz drucken) |

Zusätzlich nötig:

- 4 Stahlkugeln Ø10 mm;
- 3 Stücke 1,75-mm-Filament als Passstifte;
- Epoxid;
- Vorfach aus Mono oder geflochtenem Material (≤ Ø2 mm), eine Perle und der Welshaken.

Montage:

1. Die Hälften verkleben. **Wichtig:** Epoxid nur dünn auf die Außenzone und rund um die Bohrungen geben, **nicht** auf die Ventilstege. Die Kanäle dürfen nicht zulaufen. Durchgang danach mit Wasser durch die Nasenöffnung prüfen.
2. Die Kugeln von außen in die Taschen drücken und die Öffnungen mit Epoxid bündig verspachteln.
3. **Durchlaufmontage:**
   - Das Vorfach von der Nase durch das Röhrchen (Ø2,6) fädeln.
   - Unter dem Heck eine Perle und den Haken anbringen.
   - Der Drill läuft komplett über das Vorfach, der Köder ist nie in der Kraftkette.
4. **Lockstoff:**
   - Den Stopfen herausziehen.
   - Einen Watte- oder Schaumstoffkern (Ø7 × 30 mm) getränkt einschieben, oder ein Stück Leber.
   - Den Stopfen wieder eindrücken. Die Quetschrippen halten ihn.

**Funktionstest:** In der Badewanne einen Tropfen Lebensmittelfarbe in die Kammer geben. Den Köder an der Schnur einige Male anheben und absenken. Die Farbe muss **am Heck** austreten.

## Parameter
| Parameter | Bedeutung | Standard |
|---|---|---|
| `ch_w`, `ch_t` | Kanalbreite/-tiefe (größer → höheres Re, mehr Sperrwirkung) | 1,8 / 1,8 mm |
| `stages`, `loop`, `loop_k` | Lage, Form und Maßstab der Tesla-Schleifen | 3 Stufen, ×1,4 |
| `valve_z` | Höhe des Ventilkanals | −4,5 mm |
| `cham_d`, `cham_z`, `ch_x0` | Lockstoffkammer | Ø8, z = −3, ab x = −5 |
| `plug_L`, `plug_fd`, `out_d` | Stopfen: Länge, Flansch, Auslasslöcher | 8 / 11 / 1,6 mm |
| `tube_d`, `tube_z` | Durchlaufröhrchen | Ø2,6, z = +4 |
| `ball_d`, `balls`, `ball_y` | Ballast | Ø10, x = 28/14, y = ±7,5 |
| `prof` | Körperprofil | – |

**Geprüft:**

- Alle STLs sind wasserdicht und bestehen aus je einem Körper.
- Minimale Wandstärken:
  - Ventil zum Röhrchen 1,5 mm;
  - Ventil zur Außenhaut 3,6 mm;
  - Kammer zur Außenhaut 2,8 mm;
  - Passstifte ≥ 1,0 mm;
  - Kugeltasche zum Kanal 1,45 mm;
  - Stege zwischen Schleife und Hauptkanal 0,8 mm (in der Teilungsebene, ausreichend gestützt).

## Ideen für Varianten
- Zwei gegenläufige Ventile mit getrennten Kammern: ein Duft beim Anheben, ein anderer beim Absinken.
- Ventil als Luftpumpe in einem Oberflächenköder (Blasenspur nur beim Twitchen).

*Lizenz: CC BY-SA 4.0*
