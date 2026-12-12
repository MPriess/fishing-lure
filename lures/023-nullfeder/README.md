# 023 – Nullfeder

![Vorschau (Schwanz um 20° ausgelenkt)](preview.png)

## Konzept
Ein zweiteiliger Swimbait, dessen Gelenk eine **magnetische Negativfeder** enthält.

- **Aufbau:** Die Rückenflosse des Kopfteils ragt über das Gelenk nach hinten. In ihr sitzt ein kleiner Neodym-Magnet (Ø3 × 2) genau über einem zweiten Magnet im Rücken des Schwanzteils. Beide sind **abstoßend** gepolt.
- **Magnetwirkung:** Geradeaus stehen die Magnete direkt übereinander, das ist die energiereichste Lage. Jede Auslenkung des Schwanzes schiebt sie auseinander und senkt die Energie. Der Magnet *drückt* den Schwanz also zur Seite (negative Steifigkeit).
- **Strömungswirkung:** Die Strömung am Schwanz wirkt wie eine Windfahne und zieht ihn zurück in die Mitte (positive Steifigkeit, wächst mit U²).

Bei einem bestimmten Tempo heben sich beide auf. Das Gelenk ist dann **quasi federlos** (*quasi-zero stiffness*, ein Prinzip aus der Schwingungsisolation). Jede kleine Störung reicht für einen vollen Schwanzschlag.

Daraus ergeben sich drei Zustände:

| Tempo | Verhalten |
|---|---|
| **Pause / sehr langsam** | Die Magnete überwiegen. Der Schwanz kippt in eine Seitenlage (C-Pose, wie ein lauernder Fisch). |
| **Anzug** | Die Strömung baut Steifigkeit auf. Der Schwanz schnellt aus der C-Pose über die Mitte: ein *Kick-Start* wie ein Fluchtstart. |
| **Um das Nulltempo herum** | Maximal weiche Mitte, großer Ausschlag schon bei Schleichtempo. |
| **Schnell** | Die Strömung dominiert. Der Köder läuft wie ein normaler, straffer Zweiteiler. |

Das Nulltempo stellt man mit **Wechselflossen** ein, die die Magnete unterschiedlich weit auseinanderhalten.

## Was ist neu?
- **Kernidee:** Ein abstoßendes Magnetpaar quer über einem Gelenk als **Negativfeder**, die die strömungsabhängige Steifigkeit bei einem wählbaren Tempo auslöscht. Dazu Wechselflossen als Tempo-Einstellung.
- **Abgrenzung:**
  - Gelenkköder mit Magnet halten den Körper in der Mitte, sind also eine positive, rückstellende Kraft. Beispiel ist ein Swimbait, bei dem der Magnet den Körper zum Wurf faltet und danach mittig einrastet ([Shimano ArmaJoint](https://www.in-fisherman.com/editorial/shimano-armajoint-1900ss/497731)).
  - Abstoßende Magnete gibt es als Rassel ([US 6,301,822](https://patents.google.com/patent/US6301822)) und als Puffer im Wirbel ([US 8,087,844](https://patents.google.com/patent/US8087844)).
  - Klackernde Gelenke gibt es auch ([US 11,589,565](https://patents.google.com/patent/US11589565)).
  - Ein Magnetpaar, das die Mitte gezielt *instabil* macht und so die Gelenksteifigkeit auf null abstimmt, war nicht zu finden.
- **Recherche:**
  - „articulated swimbait repelling magnets joint magnetic spring restoring tail kick patent“: nur die oben genannten Treffer.
- **Verworfen in dieser Runde:**
  - Brausetabletten-Köder: [US 2,910,800](https://patents.google.com/patent/US2910800), [US 4,044,490](https://patents.justia.com/patent/4044490).
  - Köder, der sich zeitverzögert flutet und dann sinkt: [US 2,871,609](https://patents.google.com/patent/US2871609A/en).
  - Oberflächendurchstoßendes Tragflügel-Laufwerk: Hydrofoil-Köder gibt es bereits ([US 11,751,551](https://patents.google.com/patent/US11751551)).

## Physik in Zahlen
**Magnetmodell:**

- N52, Ø3 × 2 mm, also m = Br·V/μ0 ≈ 0,016 A·m².
- Zwei antiparallele Dipole übereinander im Mittenabstand h. Der Schwanzmagnet sitzt 8 mm hinter dem Gelenk und bewegt sich seitlich um s = 8 mm · sin θ.
- Energie U(s) = μ0·m²/(4π)·(3h²/r⁵ − 1/r³) mit r² = h² + s². Daraus folgt die Drehsteifigkeit k_mag = d²U/dθ².

**Strömung:** Für den Schwanz (≈ 4 cm² Fläche, Hebel ≈ 3 cm, Auftriebsanstieg ≈ 3/rad) gilt k_hyd ≈ 0,018·U² N·m/rad.

| Flosse | Abstand h | k_mag | **Nulltempo** (k_mag + k_hyd = 0) | Abstoßkraft |
|---|---|---|---|---|
| `fin60` | 6,0 mm | −2,6·10⁻³ N·m/rad | **≈ 0,38 m/s** | 0,12 N |
| `fin65` | 6,5 mm | −1,7·10⁻³ N·m/rad | **≈ 0,31 m/s** | 0,09 N |
| `fin70` | 7,0 mm | −1,2·10⁻³ N·m/rad | **≈ 0,26 m/s** | 0,07 N |

Das Nulltempo liegt also im typischen Bereich für langsam geführte Swimbaits. Die Strömungssteifigkeit ist nur grob geschätzt. Welche Flosse passt, entscheidet der Test im Wasser.

**Gewicht und Auftrieb:**

| | Wert |
|---|---|
| PLA (100 % Infill) | 16,3 g |
| 2 Stahlkugeln Ø5 | 1,0 g |
| Magnete | 0,2 g |
| Gesamt | ≈ 17,5 g |
| Abtrieb | **≈ +4,3 g** (langsam sinkend) |

## Steckbrief
| | |
|---|---|
| Kategorie | Swimbait (zweiteilig, gegliedert) |
| Zielfisch | Hecht, Zander, Barsch, Black Bass |
| Länge | ≈ 107 mm |
| Gewicht | ≈ 17,5 g, langsam sinkend |
| Aktionsprinzip | Magnetische Negativfeder hebt die Strömungssteifigkeit des Gelenks bei einem einstellbaren Tempo auf (quasi null steif) |
| Führung | Sehr langsam einkurbeln (0,2–0,4 m/s), Stopps für die C-Pose, Anzug für den Kick-Start |

## Druckeinstellungen
- **Kopfteil:** auf dem flachen Bauch stehend, ohne Stützen. Der Drahtkanal ist ein waagerechtes Loch (Ø1,4), danach mit 1,2 mm aufbohren.
- **Schwanzteil:** auf der abgeflachten Seite liegend, Schwanzflosse in der Ebene, ohne Stützen.
- **Rückenflossen:** flach liegend. Alle drei drucken.
- **Material:** PLA/PETG, 0,2 mm Schicht, 100 % Infill.

## Teile & Montage
| Datei | Material | Anzahl |
|---|---|---|
| `stl/023-nullfeder-head.stl` | PLA/PETG | 1 |
| `stl/023-nullfeder-tail.stl` | PLA/PETG | 1 |
| `stl/023-nullfeder-fin60.stl` / `fin65` / `fin70` | PLA/PETG | je 1 (Wechselflossen) |

Zusätzlich nötig:

- 2 Neodym-Scheibenmagnete Ø3 × 2 mm, N52;
- Edelstahldraht Ø1,2 mm;
- 2 Stahlkugeln Ø5;
- Haken: Drilling Gr. 4–2 unter dem Schwanzteil, optional ein Stinger am Kopf.

Montage:

1. Zwei Drahtstücke mit je einer Öse **ineinander gehängt** biegen. Diese beiden Ösen bilden das Gelenk.
2. Den Kopfdraht von hinten durch den Kopfkanal schieben und vorn die Zugöse biegen. Den Schwanzdraht durch den Schrägkanal schieben, bis er unter dem Schwanzteil austritt (bei x ≈ −18), dort die Hakenöse biegen. Beide Drähte mit Epoxid fixieren.
3. Die Kugeln von unten in den Kopf drücken und die Öffnungen verspachteln.
4. **Magnete:**
   - Einen Magnet in die Schwanztasche kleben.
   - Den zweiten so in die Flossentasche kleben, dass er den ersten **abstößt**. Am besten vorher prüfen: Die Magnete sollen sich voneinander wegdrücken.
5. Die Flosse in den Rückenschlitz stecken. Für Wechselflossen nur klemmen oder mit einem Tropfen Silikon sichern.
6. **Kontrolle:** Den Köder trocken waagerecht halten. Der Schwanz soll aus der Mitte **von selbst** zu einer Seite kippen. Tut er das nicht, ist ein Magnet falsch gepolt.

## Parameter
| Parameter | Bedeutung | Standard |
|---|---|---|
| `gap` | Mittenabstand der Magnete (Flossenvariante) | 6,0 / 6,5 / 7,0 mm |
| `mag_d`, `mag_h` | Magnetgröße (k_mag ∝ m², also ∝ Volumen²) | Ø3 × 2 mm |
| `r_mag` | Abstand der Magnetachse hinter dem Gelenk (k_mag ∝ r²) | 8 mm |
| `R_head`, `R_tail`, `swing` | Gelenkflächen und Ausschlag | 7 / 6,2 mm, ±40° |
| `tail_flat` | Seitliche Abflachung des Schwanzteils | 5 mm |
| `ball_d`, `head_balls` | Ballast | Ø5, x = 14/28 |

**Geprüft:**

- Alle STLs sind wasserdicht und bestehen aus je einem Körper.
- Wandstärken:
  - Kopfdraht ≥ 2,6 mm;
  - Kugel–Draht 1,15 mm;
  - Schwanzmagnet-Tasche 1,3 mm.
- Spalt der Gelenkflächen 0,8 mm über den ganzen Ausschlag von ±40°.

## Ideen für Varianten
- Dreiteiler mit zwei Magnetgelenken: zwei Nulltempi hintereinander, eine wellenförmige Bewegung bei Schleichtempo.
- Ein Magnet im Kopf statt in der Flosse, mit Gegenmagnet im Schwanzunterteil: eine unsichtbare Variante.

*Lizenz: CC BY-SA 4.0*
