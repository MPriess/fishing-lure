# 034 – Knallkrebs

![Vorschau](preview.png)
![Halbschnitt Kopf: Schnappfinger offen (kräftig) und geschlossen (blass), Kolben, Pfanne mit Kinndüse, gelb der Fuß der TPU-Öffnerfeder](mechanik.png)

## Konzept
Ein Krebs-Jig mit einer **Schnappschere nach dem Vorbild des Pistolenkrebses** (Alpheidae). Dieser Krebs schlägt seine Schere so schnell zu, dass ein Kolben am Finger einen Wasserstrahl aus einer Pfanne schießt: der lauteste „Knall“ im Meer.

**Aufbau:** Die Schnur sitzt am oberen Hebelarm des beweglichen Fingers (Dactylus). Hinter dem Drehpunkt hat der Finger einen **Sporn mit Magnet**. In offener Stellung liegt der Sporn auf einem Gegenmagneten im Schlitzboden und hält die Schere offen.

**Ablauf:**
1. **Einholen:** Der Schnurzug von 0,1–0,3 N reicht nicht, um den Magneten zu lösen. Die Schere bleibt offen, der Köder wird über den Magneten mitgezogen.
2. **Rutenruck:** Ab ≈ 0,7 N Schnurzug reißt der Magnet ab. Die Schere **schnappt zu**, und der Kolben fährt in die passgenaue Pfanne im Unterkiefer. Das verdrängte Wasser schießt als Strahl aus der Kinndüse. Dazu kommen der Schlag des Kolbens auf die Pfanne und ein **„Plopp“**.
3. **Pause:** Eine kleine TPU-Feder drückt den Finger wieder hoch, bis der Magnet ihn fängt. Die Schere ist erneut gespannt.

**Ergebnis:** Jeder Ruck ergibt genau einen Knall. Eingeholt bleibt der Köder still, und Sound und Bild passen zusammen: Ein Krebs droht mit der Schere.

Die Schwelle ist magnetisch, nicht über eine Feder gelöst: Der Finger klemmt bis zum Abreißen und schlägt dann mit der vollen Ruckkraft zu, statt langsam zuzugehen. Das entspricht dem Prinzip des Pistolenkrebses: erst sperren, dann laden, dann lösen.

## Was ist neu?
- **Kernidee:** Eine magnetisch gesperrte Schnappschere mit Kolben und Pfanne nach dem Pistolenkrebs. Ausgelöst wird sie über den Schnurzug, sobald eine einstellbare Ruckschwelle überschritten ist. Die Schere erzeugt einen Wasserstrahl und einen Knall genau beim Ruck und spannt sich in der Pause selbst wieder.
- **Abgrenzung:**
  - Klick-Köder wie der Jitterbug *Clicker* oder Klopfkammern (z. B. „MagTap“) klicken über Flügel, Kugeln oder Rasseln.
  - [US 4,970,808](https://patents.google.com/patent/US4970808) lässt Kupferflügel gegen eine Zinkelektrode schlagen.
  - Krebs-Jigs haben bewegliche Gummischeren, aber keinen Schnappmechanismus.
  - Einen Köder, der den Plunger-Pfannen-Mechanismus des Pistolenkrebses nachbildet, habe ich nicht gefunden.
  - Im Repo arbeiten 025 Kipplippe (Magnet-Lippe, die bei Überlast wegklappt) und 029 Knackquappe (Durchschlagen) mit Bistabilität. Hier ist der Zweck ein anderer: Ein **schnurgetriggerter Schnappschlag** erzeugt einen Strahl und einen Knall.
- **Biologie und Physik:**
  - Versluis et al. (2000), *How snapping shrimp snap: through cavitating bubbles*, Science 289:2114–2117.
  - Koukouvinis et al. (2017), Sci. Rep. 7:13994: Der Strahl aus der Pfanne erzeugt die Kavitation.
  - Die Schnappgeräusche dienen den Krebsen als Revier- und Drohsignal.
- **Verworfen in dieser Runde:**
  - Kurvenwerfer (Köder mit Seitenflügel fliegt beim Wurf im Bogen um Hindernisse): Die Rolllage im Flug ist nicht stabil. Seitlich laufende Köder gibt es außerdem schon ([US 6,173,522](https://patents.google.com/patent/US6173522), [US 11,089,771](https://patents.google.com/patent/US11089771)).
  - Abgestimmter Feder-Masse-Resonator im Köder: [US 4,380,132](https://patents.google.com/patent/US4380132).
  - Klick-Kuppel (Knackfrosch): Clicker-Köder und [US 9,220,247](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/9220247) liegen zu nah.
  - Galvanisches Bioelektrik-Feld für Welse: [US 7,240,453](https://patents.google.com/patent/US7240453), [US 4,970,808](https://patents.google.com/patent/US4970808).
  - Speichenrad, das in der Strömung über den Grund rollt: zu nah an [US 2,341,234](https://patents.google.com/patent/US2341234), Fangreiz unklar.

## Physik in Zahlen
**Auslöseschwelle:**

- Magnetpaar Ø3 × 2 mm (N52) im Kontakt: ≈ 1–2 N Haltekraft, wirksam am Hebel 3,7 mm hinter dem Drehpunkt.
- Die Öffnerfeder (TPU, 0,23 N bei 1 mm) zieht davon ≈ 0,8 N·mm ab.
- Die Schnur greift 7 mm über dem Drehpunkt an. Damit löst der Finger ab **F ≈ (F_Magnet · 3,7 − 0,8) / 7 ≈ 0,4–0,95 N** aus, typisch ≈ 0,7 N.
- Zum Vergleich: Ein 14-g-Jig zieht beim Einholen mit ≈ 0,05–0,3 N, ein Rutenruck mit 1–5 N.

**Schlag:**

- Arbeit des Schnurzugs über 35° Schließweg: ≈ 0,7 N · 7 mm · 0,61 ≈ 3 mJ.
- Drehträgheit des Fingers samt mitbewegtem Wasser ≈ 1,1·10⁻⁷ kg·m². Daraus folgt eine Kolbengeschwindigkeit von **≈ 2 m/s**.
- Der Pfannenquerschnitt ist 4,5-mal größer als die Düse (Ø1,6). Der Strahl erreicht damit bis **≈ 9 m/s**.
- Für Kavitation wie beim echten Krebs (≈ 25 m/s) reicht das nicht. Hörbar sind der Kolbenschlag und ein Wasserstoß.

**Masse und Lage:**

- Körper (PLA) 8,4 g, Finger (PETG) 0,8 g, Wolfram Ø6 + Ø5 3,25 g, Magnete, Stift, Draht und Haken ≈ 1,9 g. Zusammen **≈ 14,3 g**.
- Verdrängung 9,2 ml: Der Jig **sinkt** mit −5,1 g.
- Er liegt fast waagerecht (Schwerpunkt x 6,8, Auftriebspunkt x 7,1) mit dem Schwerpunkt 1,8 mm unter dem Auftriebspunkt.

## Steckbrief
| | |
|---|---|
| Kategorie | Krebs-Jig mit Schnappschere, sinkend |
| Zielfisch | Barsch, Schwarzbarsch, Wolfsbarsch, Dorade, Zander |
| Abmessungen | 68 × 20 × 20 mm (+ Schere) |
| Gewicht | ≈ 14,3 g |
| Aktionsprinzip | Pistolenkrebs-Schnappschere: magnetisch gesperrter Kolbenfinger, durch Ruckzug über eine Schwelle (≈ 0,7 N) ausgelöst, schießt einen Strahl aus der Pfanne (Knall). Eine TPU-Feder spannt in der Pause neu. |
| Führung | Faulenzen oder Jiggen am Grund. Jeder Ruck ergibt einen Knall, in der Pause öffnet die Schere wieder. Gleichmäßig eingeholt bleibt der Köder still. |

## Druckeinstellungen
- **Körperhälften:** PLA, flach auf der Teilungsfläche, 0,2 mm Schicht, 100 % Infill.
- **Finger (Dactylus):** PETG, flach (Dicke 5 mm), 0,15 mm Schicht, 100 % Infill. Der Kolben steht in der Ebene und braucht keine Stützen.
- **Öffnerfeder:** TPU 95A, auf der Seite liegend wie exportiert.

## Teile & Montage
| Datei | Material | Anzahl |
|---|---|---|
| `stl/034-knallkrebs-right.stl`, `-left.stl` | PLA | je 1 |
| `stl/034-knallkrebs-dactyl.stl` | PETG | 1 |
| `stl/034-knallkrebs-opener.stl` | TPU 95A | 1 |

Zusätzlich nötig:

- **2 Neodym-Magnete Ø3 × 2 mm** (N52);
- 1 Stahlstift Ø1,5 × 16 mm als Drehachse (z. B. ein abgelängter Nagel oder Edelstahlstab);
- Wolframkugeln Ø6 und Ø5;
- Edelstahldraht Ø1,2 mm;
- 4 Stifte aus 1,75-mm-Filament;
- Sprengring Gr. 1 für die Schnur am Hebelarm;
- Einzelhaken (Jig- oder Offsethaken) bzw. Drilling Gr. 8 an der Bauchöse;
- Zweikomponentenkleber.

Montage:

1. Magnet in den Sporn des Fingers kleben und Magnet in den Schlitzboden kleben. **Polung prüfen:** Sie müssen sich anziehen!
2. Öffnerfeder mit dem Fuß in die Bodentasche kleben. Die Zunge zeigt schräg nach vorn oben.
3. Draht und Kugeln einlegen, Hälften verkleben. **Kein Kleber in Schlitz, Pfanne oder Düse.**
4. Finger in den Schlitz setzen, Achsstift quer durchschieben und an den Enden mit Kleber sichern.
5. Sprengring in die Hebelöse, Schnur daran.
6. **Test:**
   - Am Sprengring ziehen: Bis etwa 70 g Zug (≈ 0,7 N) bleibt die Schere offen, dann schnappt sie mit Klack zu.
   - Loslassen: Sie öffnet wieder und rastet am Magneten ein.
   - Im Wasserglas ist der Plopp deutlich zu hören.

## Parameter
| Parameter | Bedeutung | Standard |
|---|---|---|
| `spur` | Sporn (Magnetsitz): x, z, Radius. Der Abstand zum Drehpunkt setzt die Schwelle. | (−3,6/1,36/2,2) |
| `mag_d`, `mag_h` | Magnetgröße. Ø4 × 2 ergibt etwa die doppelte Schwelle. | 3 / 2 mm |
| `a_open` | Öffnungswinkel: Schlagweg und Energie | −35° |
| `plg` | Kolben: Abstand vom Drehpunkt, Ø | 9 / 3 mm |
| `jet_d` | Düse: kleiner bedeutet schnellerer, aber schwächerer Strahl | 1,6 mm |
| `op_L`, `op_ang`, `op_t` | Öffnerfeder | 3,6 mm, 60°, 0,7 mm |

**Geprüft:**

- Alle STLs sind wasserdicht, Volumenkörper, je ein Körper.
- **Freigang:** Der Finger wurde in 5°-Schritten von offen bis zu geschlossen durch den Körper geschwenkt. Er berührt ihn nur am Magnet-Anschlag.
- Die Öffnerfeder liegt geschlossen flach in ihrer Mulde und reicht offen bis an den Finger.
- Die Pfanne ist exakt die Bahn des Kolbens (+0,2 mm) und mit der Kinndüse verbunden.
- Wandstärken ≥ 1,1 mm außer an gewollten Öffnungen (Düsenmündung, Ösen, Stiftenden).

## Offene Punkte
- Wie laut der Knall unter Wasser ist, wurde nicht gemessen, nur grob abgeschätzt.
- Die Haltekraft kleiner Magnete schwankt je nach Hersteller. Eventuell andere Magnete wählen oder den Sporn kürzen.
- Fischzug läuft über Achsstift und Kleberverbindung. Der Köder ist für Barsch und Schwarzbarsch gedacht, nicht für Hecht.
- Ein schräger Zug (seitlicher Wind, Strömung) ändert die wirksame Schwelle leicht.

## Ideen für Varianten
- Zwei Scheren, links und rechts versetzt mit unterschiedlichem Magnet: erst ein Knall, bei stärkerem Ruck ein Doppelknall.
- Krebsschwanz aus TPU mit Schwanzschlag beim Schließen der Schere.
- Größere Pfanne mit Lockstoff-Depot: Jeder Knall stößt eine Duftwolke aus.

*Lizenz: CC BY-SA 4.0*
