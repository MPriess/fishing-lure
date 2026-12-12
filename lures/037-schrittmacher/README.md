# 037 – Schrittmacher

![Vorschau: Propeller vorn, Getriebefenster in der Körpermitte, Schwanzflosse hinten](preview.png)
![Getriebe von vorn: Malteserrad (orange) mit vier Schlitzen, darunter Kurbel mit Stift und Sperrscheibe (gelb) auf dem Schnurdraht](mechanik.png)

## Konzept
Ein Propeller-Köder, der aus **gleichmäßigem Einholen eine Stop-and-Go-Bewegung** macht.

Der Frontpropeller dreht gleichmäßig. Im Körper sitzt ein **Malteserkreuzgetriebe** (Genfer Getriebe, 4 Schlitze), das diese Drehung in eine Schrittbewegung umsetzt. Die Schwanzflosse steht **drei Viertel jeder Umdrehung still** und schnappt dann in einem Viertel um **90° weiter**: aufrecht → flach → aufrecht → flach.

Von der Seite sieht der Räuber einen Fisch, dessen Schwanz abwechselnd groß und dunkel (aufrecht) und fast unsichtbar (flach) ist. Der Wechsel kommt ruckartig, mit harter Pause dazwischen. Der Takt folgt dem Einholtempo, ohne dass der Angler die Rute bewegt.

## Was ist neu?
- **Kernidee:** Ein **Schrittgetriebe mit Rast** (Genfer Getriebe) im Köder. Bisherige propellergetriebene Köder setzen Drehung in kontinuierliche Rotation oder Hin-und-her-Bewegung um. Hier entsteht dagegen eine *intermittierende* Bewegung mit echter, formschlüssig verriegelter Pause (Sperrscheibe im Bogen des Rades).
- **Abgrenzung (Markt-Check):**
  - [US3791064](https://patents.google.com/patent/US3791064A) treibt per Propeller eine Kurbelwelle für Beinbewegungen.
  - [US4819361](https://patents.google.com/patent/US4819361) setzt Propellerdrehung in Hin-und-her-Bewegung bzw. Strom um.
  - [US1740521](https://patents.google.com/patent/US1740521) ist ein Propellerantrieb über eine Welle.
  - [US3035367](https://patents.google.com/patent/US3035367A/en) nutzt ein Schwungrad.
  - Ein Genfer Getriebe fand ich im Angelbereich nur in einer *Rolle*: [US6446895](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/6446895), eine Schnurverlegung, die den Köder ruckweise einholt. Dort sitzt das Getriebe nicht im Köder.
  - Weder ein Köder mit Malteserkreuz noch einer mit propellergetriebener Rast-Schritt-Flosse ist mir bekannt.
- **Verworfen:**
  - Eine Klinken-/Ratschenschaltung: laut, verschleißt, keine definierte Rast.
  - Ein unrunder Nockenantrieb: Er gibt keinen echten Stillstand, nur langsames Weiterdrehen.

## Physik in Zahlen
| Größe | Wert |
|---|---|
| Achsabstand c / Kurbelradius a / Schlitzmündung R | 8 / 5,66 / 5,66 mm (a = R = c·sin 45°) |
| Bewegung pro Propellerumdrehung | 90° Schritt in ¼ Umdrehung, ¾ Umdrehung Rast |
| Propeller | 3 Blätter, Ø19, Steigung ≈120 mm (24° Verdrillung auf 8 mm), bewusst „langsam“ |
| Drehzahl ≈ v / Steigung | 0,25 m/s → ≈2 Schritte/s · 0,5 m/s → ≈4/s · 1 m/s → ≈8/s |
| Schrittdauer bei 0,5 m/s | ≈60 ms Schnappen, ≈190 ms Pause |
| Kinematik geprüft (2D, 0,5°-Schritte, volle Umdrehung) | keine Überschneidung Rad/Stift/Sperrscheibe, kleinste Luft 0,30 mm |
| Druckteile PLA (100 %) | Körper 17,1 cm³ + Rotoren 1,6 cm³ ≈ 23,2 g |
| 3× Wolfram Ø5, Draht, Perle | 3,8 g + 1,0 g + 0,2 g |
| Gesamt / Verdrängung | **≈28 g / ≈23 g → sinkend, ≈−5,3 g** |
| Schwerpunkt / Auftriebsmitte (z) | −0,8 / +1,0 mm → aufrecht stabil (Luftkammer im Kopf oben, Wolfram im Bauch) |

Die Flosse ist eine ebene, symmetrische Platte ohne Anstellung. Die Strömung erzeugt also kein Drehmoment an ihr. Die Rast hält sie formschlüssig, und das Getriebe muss beim Schritt nur die Wasser-Zusatzmasse der Flosse beschleunigen.

## Steckbrief
| | |
|---|---|
| Kategorie | Propeller-Köder / Swimbait mit Getriebe, sinkend |
| Zielfisch | Hecht, Zander, Barsch, Rapfen, Wolfsbarsch |
| Länge / Gewicht | Körper 84 mm, mit Propeller und Flosse ≈115 mm / ≈28 g |
| Laufverhalten | Gerader Lauf, Propeller summt. Die Schwanzflosse schaltet ruckartig zwischen aufrecht und flach um, mit 2–8 Schritten/s je nach Tempo. In der Absinkphase dreht sich der Propeller langsam rückwärts, die Flosse zuckt vereinzelt. |

## Druckeinstellungen
- Material und Einstellungen:
  - Körper: PLA oder PETG, 0,2 mm Schichthöhe, 4 Perimeter, 100 % Infill (oder 40 % Gyroid, dann leichter und langsamer sinkend). Beide Hälften flach auf der Teilungsfläche, **ohne Stützen**.
  - Rotoren: 0,12 mm Schichthöhe, PETG empfohlen (zäher), 100 % Infill.
- Teile:
  - `stl/037-schrittmacher-right.stl`
  - `stl/037-schrittmacher-left.stl`
  - `stl/037-schrittmacher-rotor1.stl`: Propeller + Nabe + Kurbel mit Stift + Sperrscheibe. Steht senkrecht auf der Sperrscheibe; die steilen Blätter (≈25° zur Achse) drucken ohne Stützen.
  - `stl/037-schrittmacher-rotor2.stl`: Malteserrad + Rückwand + Nabe + Flosse. Steht senkrecht auf der Radfront.
- Nach dem Druck die Bohrung von Rotor 1 mit einem 1,6-mm-Bohrer nachziehen und die Schlitze des Rades entgraten. Das Getriebe muss leicht laufen.

## Teile & Montage
1. Edelstahldraht Ø1,2 mm: hinten das Ende rechtwinklig als Bauchöse abbiegen (x = −12) und den kurzen Ankerschenkel nach hinten formen.
2. Den Draht von hinten durch die Bohrung von **Rotor 1** schieben (Sperrscheibe zeigt nach hinten). Dann eine **Perle Ø3** aufziehen und vorn die **Schnuröse** biegen.
3. Den Draht mit Rotor 1 in die rechte Hälfte legen. Die Nabe läuft im Nabenkanal, die Kurbel sitzt im Fenster.
4. **Rotor 2** einlegen. Die Sperrscheibe muss in einem Bogen des Rades liegen, der Stift außer Eingriff sein (Lage wie im Schnittbild).
5. Drei Wolframkugeln Ø5 in die Bauchsitze legen. Sechs Pins (1,75-mm-Filament) setzen. Die Hälften mit 2K-Epoxid verkleben; **kein Kleber in Nabenkanäle oder Fenster**.
6. Probelauf: Am Propeller drehen → die Flosse muss alle ¾ Umdrehung um 90° schnappen und dazwischen fest stehen.
7. Haken über Sprengring an die Bauchöse. Ein Einzelhaken empfiehlt sich (weniger Kontakt zu Flosse und Propeller).

## Parameter
| Parameter | Bedeutung |
|---|---|
| `nsl` | Schlitzzahl: 4 = 90°-Schritte mit ¾ Rast; 6 = 60°-Schritte mit ⅔ Rast (dann `r_l`, `c` anpassen) |
| `c`, `pin_d`, `r_l`, `gap` | Getriebegeometrie (Achsabstand, Stift, Sperrscheibe, Spiel) |
| `prop_twist`, `prop_x`, `prop_R` | Propellersteigung (Takt pro Tempo) und Größe |
| `fin_x0` + Flossenpolygon | Form und Größe der Flosse |
| `balls`, `air`, `air_k` | Ballast und Kopf-Luftkammer (Trimm, Sinkrate) |

**Geprüft:**
- Alle vier STLs sind wasserdicht (watertight), gültige Volumenkörper und jeweils ein Körper.
- Wandstärke ≥1,2 mm überall, außer an den beabsichtigten Mündungen (Nabenkanäle ins Fenster bzw. nach außen, Ösen, Pins) und an einem Pin hinten (≥1,1 mm). Gemessen mit 16 000 Stichproben.
- Getriebekinematik in 2D über eine volle Umdrehung kollisionsfrei, kleinste Luft 0,3 mm. Sperrwirkung: Ab etwa 3–4° Verdrehung des Rades in der Rast greift die Sperrscheibe.

## Offene Punkte
- Ob die Wirbelreibung im nassen Getriebe den langsamen Propeller bei sehr langsamem Einholen stoppt, muss ein Test zeigen. Abhilfe: steilere Blätter (`prop_twist` größer) oder größerer `prop_R`.
- Sand und Algen im offenen Fenster können das Getriebe blockieren. Nach dem Angeln ausspülen.
- Rotor 1 ist ein schlankes, 56 mm hohes Druckteil. Alternativ Propeller und Antriebsrad einzeln drucken und auf ein Messingrohr 3×2 mm kleben.
- Zum Rolldrehmoment des Propellers fehlen Messwerte. Der Trimm ist stabil (Auftriebsmitte 1,8 mm über dem Schwerpunkt), aber bei hohem Tempo ist eine leichte Schräglage möglich.

## Ideen für Varianten
- **Blitzwechsler:** eine zweiseitige Flosse oder ein Seitenschild mit hell/dunkler Vorder-/Rückseite. Jeder Schritt wechselt dann die Farbe.
- **Klick-Rast:** Ein kleiner Anschlag am Rad schlägt bei jedem Schritt an. Dann gibt es zum optischen Takt auch einen Klick.
- **6-Schlitz-Version** für feinere 60°-Schritte, oder ein **inneres Malteserrad** (umgekehrte Drehrichtung, kürzere Rast).

*Lizenz: CC BY-SA 4.0*
