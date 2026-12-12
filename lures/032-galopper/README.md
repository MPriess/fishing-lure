# 032 – Galopper

![Vorschau](preview.png)
![Halbschnitt: Kopf mit Luftkammer, Wolframkiel und Drahtrille, gelb die TPU-Parallelfeder, hinten das Quadratprisma](mechanik.png)

## Konzept
Ein Swimbait, dessen Schwanz durch **Galoppieren** schlägt. Das ist dieselbe Strömungsinstabilität, die vereiste Hochspannungsseile und Verkehrsschilder im Wind aufschaukelt (Den Hartog, 1932).

- **Schwanz:** Ein scharfkantiges **Quadratprisma** (10 × 10 × 24 mm). Wird ein solcher stumpfer Körper quer zur Strömung bewegt, liefert die Strömung eine Querkraft *in* Bewegungsrichtung. Die Strömungsdämpfung wird also negativ, und der Ausschlag schaukelt sich selbst auf.
- **Aufhängung:** Das Prisma hängt an einer **Parallelfeder aus zwei TPU-Blättern**, wie im Wasserkanal-Versuch. Damit kann es nur **quer verschoben** werden und sich nicht wie eine Wetterfahne in die Strömung drehen. Das Drehen würde das Galoppieren sofort ersticken.
- **Verhalten:**
  - Unterhalb einer Schwellgeschwindigkeit (≈ 0,35 m/s) läuft der Köder ruhig.
  - Darüber schlägt der Schwanz, und **der Ausschlag wächst mit dem Tempo weiter**.
  - Der Kopf antwortet mit einem Gegen-Wackeln.

Das ist das Gegenteil der Wirbelablösung (VIV, Köder 003 Wirbelharfe). VIV rastet nur in einem schmalen Tempofenster ein und bleibt klein.

## Was ist neu?
- **Kernidee:** Querschwingungs-Galoppieren eines stumpfen Prismas als Antrieb für die Schwanzaktion, mit einer Parallelfeder, die nur Querverschiebung zulässt. Daraus folgen ein Schwellverhalten und ein mit dem Tempo wachsender, niederfrequenter Ausschlag. Der Köder überdreht nicht, sondern läuft schneller geführt immer wilder.
- **Abgrenzung:**
  - Gummi-Schaufelschwänze (Paddle-, Block-Tail, z. B. [US 6,857,220](https://patents.google.com/patent/US6857220)) und gelenkige Swimbaits erzeugen ihre Aktion über einen *angestellten* Schwanz, der sich dreht und dabei wie ein Flügel wirkt.
  - [US 3,218,750](https://patents.google.com/patent/US3218750A/en) (1965) beschreibt den Schwanz als Feder-Masse-System mit einem „abhängigen Element“, das Instabilität erzeugt. Ich konnte nur die Zusammenfassung lesen. Von Galoppieren, stumpfem Prisma oder rein translatorischer Führung ist dort keine Rede.
  - Köder 003 nutzt Wirbelablösung (VIV), Köder 018 die umgekehrte Fahne (Flattern), Köder 029 das Durchschlagen. Galoppieren ist ein eigener Mechanismus: quasistationär, ohne Frequenz-Einrasten.
- **Physik-Belege:**
  - Parkinson & Smith (1964), *The square prism as an aeroelastic non-linear oscillator*, Q. J. Mech. Appl. Math. 17:225–239.
  - Nemes, Zhao, Lo Jacono & Sheridan (2012), J. Fluid Mech. 710:102–130: Quadratprisma im Wasserkanal, Galoppieren bei geringem Massenverhältnis mit wachsendem Ausschlag.
- **Verworfen in dieser Runde:**
  - Köder mit Knopfkreisel/Schnurrer (Scheibe auf zwei verdrillten Strängen): Ohne Vorverdrillung startet die Schwingung aus der Ruhe nicht, die Physik trägt nicht.
  - Kartesischer Taucher als Tiefenschwelle: Variabler Auftrieb über komprimierte Luft ist bekannt ([US 5,355,613](https://patents.google.com/patent/US5355613), [US 3,973,350](https://patents.google.com/patent/US3973350)).
  - Farbwechsel-Trommel per Ratsche: zu nah an [US 2,884,732](https://patents.google.com/patent/US2884732) (Farbrotor hinter Fenster) und [US 4,676,020](https://patents.google.com/patent/US4676020).
  - Rattleback-Köder: braucht festen, ebenen Grund, und die Wasserdämpfung schluckt die Spin-Umkehr.

## Physik in Zahlen
**Parallelfeder:**

- Zwei TPU-Blätter (95A, E ≈ 26 MPa), freie Länge 24 mm, Höhe 10 mm, Dicke 0,5 mm.
- Geführte Biegesteifigkeit: k = 2 · E·b·t³/L³ ≈ **4,7 N/m**.
- Die Höhe 10 mm ist 20-mal größer als die Dicke. Damit ist die Feder in der Hochachse rund 400-mal steifer als quer, und der Schwanz hängt nicht durch.

**Schwingendes Teil:**

- Masse: Prisma mit Zunge 2,8 g + mitbewegtes Wasser ≈ 2,9 g + Blattanteil, zusammen ≈ **5,8 g**.
- Massenverhältnis m\* ≈ 1,2. Wie beim Wasserkanal-Versuch begünstigt das das Galoppieren.

**Eigenfrequenz und Einsatz:** f ≈ 4,5 Hz. Galoppieren setzt bei einer reduzierten Geschwindigkeit U/(f·D) ≈ 8 ein, also ab **≈ 0,35 m/s**. Bei 0,8 m/s liegt U/(f·D) ≈ 18, dort zeigten Kanal-Messungen Ausschläge in der Größe der Prismenbreite: **etwa ±5–10 mm** am Schwanz.

| Blattdicke | f | Einsatz ab |
|---|---|---|
| 0,45 mm | ≈ 3,8 Hz | ≈ 0,31 m/s |
| **0,50 mm** | ≈ 4,5 Hz | ≈ 0,36 m/s |
| 0,60 mm | ≈ 5,9 Hz | ≈ 0,47 m/s |

**Biegung bei vollem Ausschlag:** Dehnung im Blatt ≈ 3·t·y/L² ≈ 2,6 % bei 10 mm. Für TPU ist das unkritisch.

**Masse und Auftrieb:**

- Kopf (PLA, mit Luftkammer) 6,6 g, Feder (TPU) 1,5 g, Prisma 2,2 g, Wolframkugel Ø6 2,06 g, Draht und Drilling ≈ 1,4 g.
- Zusammen **≈ 13,8 g** bei 13,9 ml Verdrängung: Der Köder **schwebt**.
- Mit einer Stahlkugel statt Wolfram schwimmt er auf (+1,3 g).
- Die Kugel sitzt tief unter der Luftkammer. Der Schwerpunkt liegt deutlich unter dem Auftriebspunkt, deshalb kippt der Köder nicht.

## Steckbrief
| | |
|---|---|
| Kategorie | Swimbait, schwebend |
| Zielfisch | Barsch, Zander, Hecht, Rapfen, Wolfsbarsch |
| Abmessungen | 84 mm lang (Kopf 50 mm, Feder 24 mm, Prisma 10 mm), Prisma 24 mm hoch |
| Gewicht | ≈ 13,8 g |
| Aktionsprinzip | Querschwingungs-Galoppieren eines scharfkantigen Quadratprismas an einer TPU-Parallelfeder: ab einer Schwellgeschwindigkeit selbsterregt, Ausschlag wächst mit dem Tempo |
| Führung | Gleichmäßig einholen. Langsam (< 0,3 m/s) läuft er ruhig als „Gleiter“, ab mittlerem Tempo setzt der Schwanzschlag ein, schnell gekurbelt wird er wild. Spinstopps: Der Köder schwebt auf der Stelle. |

## Druckeinstellungen
- **Kopfhälften:** PLA, flach auf der Teilungsfläche, 0,2 mm Schicht, 3 Wände, 100 % Infill. Die Luftkammer ist im Modell ausgespart.
- **Parallelfeder:** TPU 95A, **stehend** wie exportiert, 0,15 mm Schicht, langsam (20 mm/s). Die 0,5-mm-Blätter werden als eine einzelne Linie gedruckt: Linienbreite 0,5 mm einstellen, damit der Slicer sie nicht weglässt. Ohne Stützen.
- **Prisma:** PLA, stehend, 100 % Infill. Die Schlitzdecke (6,8 mm) wird überbrückt, Stützen sind nicht nötig. **Die Vorderkanten scharf lassen**, nicht schleifen: Dort reißt die Strömung ab, und das treibt das Galoppieren an.

## Teile & Montage
| Datei | Material | Anzahl |
|---|---|---|
| `stl/032-galopper-right.stl` | PLA | 1 |
| `stl/032-galopper-left.stl` | PLA | 1 |
| `stl/032-galopper-flex.stl` (Blatt 0,5 mm) | TPU 95A | 1 |
| `stl/032-galopper-flex045.stl`, `-flex060.stl` | TPU 95A | optional |
| `stl/032-galopper-tail.stl` | PLA | 1 |

Zusätzlich nötig:

- 1 Wolframkugel Ø6 mm (für eine schwimmende Version: Stahl);
- Edelstahldraht Ø1,2 mm;
- 5 Stifte aus 1,75-mm-Filament (3 für die Kopfhälften, je einer quer durch Kopf und Prisma);
- 1 Drilling Gr. 6 oder ein Einzelhaken mit Sprengring;
- Zweikomponentenkleber, Klebeaugen.

Montage:

1. Draht biegen: Leinenöse an der Nase, Bauchöse bei x = 6. Den Draht in die Rille der rechten Hälfte legen und die Kugel einsetzen.
2. Die vordere TPU-Zunge in den Heckschlitz der rechten Hälfte legen. Die Hälften mit Stiften verkleben, dabei den Querstift durch Kopf und Zunge stecken.
3. Die hintere Zunge in das Prisma schieben, Querstift durch, einen Tropfen Kleber auf den Stift. TPU hält schlecht mit Kleber, deshalb tragen die Stifte die Last.
4. **Die Blätter müssen gerade und parallel stehen.** Ein verzogenes Blatt erzeugt einen Schiefstand, und dann zieht der Köder zur Seite.
5. Haken an die Bauchöse. Am Prisma kommt kein Haken an, denn jede Zusatzmasse senkt die Frequenz und verschiebt die Schwelle.

## Parameter
| Parameter | Bedeutung | Standard |
|---|---|---|
| `leaf_t` | Blattdicke: Eigenfrequenz und Einsatztempo (∝ t^1,5) | 0,5 mm |
| `leaf_L` | freie Blattlänge (f ∝ L^−1,5) | 24 mm |
| `leaf_s` | Blattabstand: Verdrehsteifigkeit | 6 mm |
| `D`, `th` | Prismenbreite und -höhe | 10 / 24 mm |
| `ball_d`, `ball` | Kielkugel | Ø6 bei (12, −5,3) |

**Geprüft:**

- Alle STLs sind wasserdicht, Volumenkörper, je ein Körper.
- Kleinste Wandstärke am Kopf (Draht, Kugel, Stifte, Zungenschlitz, Luftkammer) ≥ 1,3 mm. Dünnere Stellen gibt es nur an gewollten Öffnungen: Drahtaustritt, Stiftenden, Schlitzmündung.

## Offene Punkte
- Die Einsatzgeschwindigkeit hängt an E(TPU), das je nach Filament um ±30 % streut. Notfalls ein anderes Blatt wählen.
- TPU dämpft stärker als die Stahlfedern im Wasserkanal. Knapp über der Schwelle kann das Galoppieren deshalb träge anspringen.
- Der Nachlauf des Kopfs trifft das Prisma. Ob das den Einsatz verschiebt, muss im Wasser geprüft werden.

## Ideen für Varianten
- Prisma mit Seitenverhältnis 1:2 (tiefer als breit) für härteres Galoppieren.
- D-Profil statt Quadrat.
- Zwei Prismen hintereinander an zwei Parallelfedern: eine „Galopp-Kette“ wie ein schwimmender Aal.

*Lizenz: CC BY-SA 4.0*
