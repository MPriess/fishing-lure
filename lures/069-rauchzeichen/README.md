# 069 – Rauchzeichen

![Rauchzeichen](preview.png)

> **Claim:** „Jedes Absinken ein Rauchzeichen an den Barsch.“

## Konzept

Ein Vertikalköder, der **Wirbelringe** aus seiner Heckdüse schießt, ohne Motor und ohne Fremdteile. Er besteht aus zwei Hälften, die gegeneinander gleiten:

- **Kern:** schwerer Kupfer-PLA-Kopf, fest am PETG-Rückgrat mit Schnur- und Hakenöse. Hinten am Rückgrat sitzt ein Kolben (8 × 6 mm).
- **Rumpf:** leichter PETG-Rumpf (gern transluzent). Er gleitet senkrecht 4,5 mm am Kolben. Darin liegen die Kammer über dem Kolben und ein Kanal zur Heckdüse (Ø 4 mm). Die Kiemenfuge zwischen Kopf und Rumpf ist eine Gleitdichtung (0,15 mm).

Ablauf:
1. **Schnur locker** (Absinken): Der schwere Kopf fällt voraus, der leichte Rumpf bleibt zurück. Die Kammer saugt sich in ≈ 70 ms über die Heckdüse voll. An der Kiemenfuge steht der Rumpf jetzt 4,5 mm höher. Das ist die Ladeanzeige.
2. **Schnur fängt ihn auf** (oder Anheben): Der Kopf wird gebremst, der Rumpf drückt mit seinem Schwung nach. 0,22 ml Wasser schießen in 35–55 ms aus der Heckdüse. Das ist genau die Pfropfenlänge (L/D ≈ 4), bei der sich ein sauberer **Wirbelring** aufrollt. Am Ende klopft der Kolben hörbar an den Anschlag.
3. **Hängen:** Ruhe. Erst das nächste Lockerlassen lädt wieder.

Mit weicher Rutenspitze federt der Köder beim Auffangen einmal nach und lädt dabei neu. So entsteht oft ein **Doppelschlag** aus zwei Ringen.

**Warum er im Winter beim Barsch funktioniert:**
- **Seitenlinie statt Sicht:** Unter Eis und in 4–15 m Tiefe ist es dunkel und oft trüb. Ein Wirbelring ist die Strömungsspur eines Schwanzschlags. Er bleibt als kompaktes Paket zusammen und trägt den Reiz 10–20 cm weit (Schätzung), dorthin, wo ein normaler Köder nur Ruhe erzeugt.
- **Reiz ohne Tempo:** Der Köder selbst bleibt langsam und klein, wie es träge Winterbarsche wollen. Die Action steckt im Wasser hinter ihm, nicht in einer schnellen Köderbewegung.
- **Passt zur Winterführung:** Absinken lassen, auffangen, stehen lassen. Jeder Zyklus liefert 1–3 Ringe genau im Moment, in dem der Köder zur Ruhe kommt und Barsche zupacken.
- **Duftringe (optional):** Im Lockstoff-Depot an der Kammer liegt eine Paste. Jeder Ausstoß nimmt etwas davon mit. Ein Wirbelring transportiert sein eingeschlossenes Wasser als Paket, also eine **gezielte Duftportion statt diffuser Wolke**.
- 15,8 g, 7,9 gf unter Wasser: passend für 4–12 m.

## Was ist neu?

- **Kernidee:** Ein **schnurgesteuerter Wasserkolben**, der aus dem Dichteunterschied von Kopf (Kupfer) und Rumpf (PETG) lädt und beim Auffangen einen Wirbelring nahe der Formationszahl ausstößt. Kopf und Rumpf sind über eine Gleitdichtung an der Kiemenfuge verbunden.
- **Last nicht durch den Mechanismus:** Schnuröse und Hakenöse liegen beide im Rückgrat des Kerns. Der gleitende Rumpf trägt keine Fischlast.
- **Abgrenzung:**
  - *Spuck-/Blasenköder* arbeiten an der Oberfläche beim Zug.
  - *Lockstoffkammern* geben Duft passiv und diffus ab.
  - *Rasseln* sind reine Geräuschquellen.
  - Im Katalog: 022 Spurleger erzeugt einen Dauerstrahl im Schlepp (Schwingdüse), 034 Knallkrebs einen Einzelschuss über eine magnetisch gesperrte Schnappschere, 040 Schluckreflex hat ein Lockstoff-Ventil für das Ansaugen, 060 Grundpaddler wirbelt Schlamm auf.
  - **Nächster Verwandter: 038 Wirbelringkanone.** Sie stößt ebenfalls einen Wirbelring aus einer Heckdüse (L/D ≈ 4). Angetrieben wird sie aber von einem Trägheitskolben (Kugel), der beim Ruck nach hinten läuft und über Neigung zurückkehrt. Rauchzeichen lädt dagegen über **lockere Schnur** (schwerer Kopf fällt voraus) und feuert beim **Auffangen**. Die Dichtung liegt an der Kiemenfuge, die zugleich Ladeanzeige ist, dazu kommt das Duftdepot. Gleiches Signal, anderes Aktionsprinzip und andere Führung (Faulenzen statt Twitchen).
  - Markt-Check ohne Online-Recherche (Nutzervorgabe), aus Fachwissen: Einen käuflichen Köder, der Wirbelringe erzeugt, kenne ich nicht.

## Physik in Zahlen

Rechnung: [`rauchzeichen.py`](rauchzeichen.py). Massen und Schwerpunkte stammen aus den STLs. Dazu kommt eine 1D-Simulation von Rutenspitze, Schnurfeder, Kern und Rumpf mit Kanalträgheit, Düsenverlust (K = 1,5), Leckverlust (10 %), mitbewegtem Wasser und Widerstand.

![Mechanik](mechanik.png)

| Größe | Wert |
|---|---|
| Masse | 15,8 g (Kern 10,1 g: Kopf 8,5, Rückgrat 0,9, Wangen 0,6; Rumpf 5,8 g) |
| Volumen / Unterwassergewicht | 7,9 ml (Kammer und Kanal geflutet) / 7,9 gf (Kern 6,7, Rumpf 1,2) |
| Wirkpunkt x / Schnuröse x | 11,45 / 11,5 mm → hängt waagerecht |
| Kolben / Düse / Hub | 48 mm² / Ø 4,0 mm (12,6 mm²) / 4,5 mm → 0,22 ml, Pfropfen L/D = 4,3 |
| Laden nach Lockerlassen | 69 ms |
| Ausstoß beim Auffangen (Fall 25 cm, weiche Spitze) | Strahl bis 0,61 m/s, 55 ms, L/D 3,9 → Ring ≈ 0,33 m/s, Γ ≈ 31 cm²/s |
| … mit harter Rute (30 N/m) | Strahl bis 0,94 m/s, 36 ms → Ring ≈ 0,5 m/s, danach 2 schwächere Nachringe |
| Fall 10 cm / 50 cm | ähnlich (0,61 / 0,70 m/s): Der Ausstoß hängt vom Auffangen ab, kaum von der Fallhöhe |
| Doppelschlag | mit weicher Spitze ein zweiter Ring ≈ 0,3 s später (0,4 m/s Strahl) |
| Reichweite des Rings | ≈ 20–50 Düsendurchmesser = 8–20 cm (Erfahrungswert für laminare Ringe, Re_Γ ≈ 2000, geschätzt) |

**Festigkeit:** Die Zuglinie Schnuröse → Mast → Hakensteg → Hakenöse ist durchgehend PETG (3 × 3 mm, flach gedruckt, Zug in der Schichtebene) → ≈ 400 N. Die Ösenränder sind 1,3 / 1,4 mm breit: 2 × 1,3 × 3 mm² × 45 MPa ≈ **350 N**. Kopf, Wangen und Rumpf liegen nicht im Kraftweg, Klebungen tragen keine Fischlast.

## Steckbrief

| | |
|---|---|
| Kategorie | Winter-Barsch / Vertikalköder (Eis, Boot) |
| Zielfisch | Barsch (Winter, 4–12 m) |
| Länge / Höhe / Breite | 68 mm (mit Schwanz) / 21 mm Körper (31 mm mit Ösen) / 12,8 mm |
| Gewicht (berechnet) | 15,8 g ohne Haken, sinkend (7,9 gf) |
| Lauftiefe / Verhalten | 4–12 m vertikal; Absinken an lockerer Schnur lädt, Auffangen feuert 1–3 Ringe, Hängen still |
| Gewässer / Technik | Eisloch, Vertikal vom Boot, Faulenzen mit lockerem Absinken |

## Druckeinstellungen

| Teil | Material | Einstellungen |
|---|---|---|
| `head_right`, `head_left` | Kupfer-PLA (≈ 3,5 g/cm³) | Teilungsfläche aufs Bett, 0,12 mm, 100 %, gehärtete Düse |
| `rumpf_right`, `rumpf_left` | PETG transluzent (klar-grün / glow / rosé) | Teilungsfläche aufs Bett, 0,12 mm, 100 %. Zylinder, Kanal und Depot liegen offen nach oben, keine Stützen. **Maßhaltig drucken** (Zylinder 8,3 × 6,3 mm): Fluss kalibrieren, Elefantenfuß-Kompensation an |
| `spine` | PETG Orange / Chartreuse / Pink | flach, 0,2 mm, 100 % |
| `cheek` (2×) | Kupfer-PLA | flach, 0,12 mm, 100 % |
| `eye` (2×), `pin` (2×) | PETG | flach bzw. stehend, 0,12 mm |

Stützen: keine.

## Teile & Montage

Stückliste: 10 gedruckte Teile (2 Kopfhälften, 2 Rumpfhälften, Rückgrat, 2 Wangen, 2 Augen, 2 Passstifte) · 1 Sprengring Gr. 3 · Drilling Gr. 10–12 oder Einzelhaken Gr. 6–8 · 2K-Epoxid · Snap mit kleinem Wirbel · optional Lockstoffpaste.

1. **Kolben bauen:** Die beiden Kupferwangen bündig auf die Kolbenplatte des Rückgrats kleben. Nach dem Aushärten die Kanten mit 400er-Papier entgraten.
2. **Probelauf:** Den Kolben in eine Rumpfhälfte legen. Er muss sich über 4,5 mm ohne Klemmen bewegen, mit möglichst wenig Spiel (Ziel 0,15 mm).
3. **Rumpf schließen:** Passstift setzen. Epoxid nur auf den Außenrand der Rumpfhälften auftragen, **1 mm Abstand zu Zylinder und Kanal**. Kolben einlegen, Hälften schließen. Nach dem Aushärten muss der Rumpf frei gleiten.
4. **Kopf aufsetzen:** Einen Papierstreifen (0,1 mm) als Abstandshalter vor die Rumpf-Stirn legen. Die Kopfhälften mit Passstift um die Ankerplatte des Rückgrats kleben. Den Streifen nach dem Aushärten herausziehen. So bleibt die Gleitfuge frei.
5. Augen in die Mulden kleben.
6. **Funktionsprobe** im Wasserglas: Einen Tropfen Milch oder Lebensmittelfarbe ins Depot geben, den Köder an lockerer Schnur 10–20 cm fallen lassen und auffangen. Ein weißer Ring rollt aus dem Heck. Das ist das Rauchzeichen.
7. Drilling Gr. 10–12 (oder schonender: Einzelhaken Gr. 6–8 mit angedrücktem Widerhaken) per Sprengring an die Bauchöse. Schnur mit Snap an die Rückenöse.

Pflege: Nach dem Angeln in Süßwasser spülen. Sand oder Eis im Spalt bremsen den Rumpf.

## Parameter zum Anpassen

`069-rauchzeichen.scad`:
- `px`, `py`, `st`: Kolbengröße und Hub. Kleinerer Kolben = schnellerer Strahl, weniger Volumen.
- `rc`: Kanal- und Düsenradius. L/D = (Kolbenfläche · Hub) / (Düsenfläche · Ø) nahe 4 halten.
- `g`, `sg`: Spalt Kolben/Zylinder und Kiemenfuge (Dichtung durch Zähigkeit). Größer = leichter gängig, aber mehr Leckverlust.
- `xg`: Ösen x (= Wirkpunkt). `xs`: Lage der Kiemenfuge (mehr Kopf = mehr Kupfer, mehr Ladekraft).
- `chan`: Kanalverlauf (Kugelkette). `prof`, `outl()`: Körperform.

**Geprüft:**
- Alle 8 STLs sind wasserdicht, einteilig und liegen flach auf.
- **Kollisionsfrei** in beiden Endlagen (geladen 0 mm / gefeuert 4,5 mm): Rumpf–Rückgrat, Rumpf–Wangen, Rumpf–Kopf, Kopf–Rückgrat jeweils 0 mm³.
- Wände: Rumpf um Zylinder ≥ 1,25 mm, um den Kanal ≥ 1,46 mm (Düsenlippe 1,0 mm, gewollt scharf), Depot 1,6 mm, Kopf um das Rückgrat ≥ 2,2 mm.

## Design & Vermarktung

- **Claim:** „Jedes Absinken ein Rauchzeichen an den Barsch.“
- **USPs:**
  1. **Lockt über die Seitenlinie:** Bei jedem Absinken rollt ein Wirbelring aus dem Heck, der Fußabdruck eines Schwanzschlags im Wasser.
  2. **Duftringe:** Lockstoff ins Depot, und jeder Ring trägt eine Duftportion zum Fisch.
  3. **Sichtbare Technik:** Kupferkopf, gläserner Rumpf, Jet-Heck. Die Kiemenfuge zeigt, ob er geladen ist. Der Effekt lässt sich mit einem Tropfen Milch im Glas vorführen.
- **Farbvarianten:** ![Farben](farben.png)
  - *Glasbarsch*: Kupfer poliert, PETG klar-grün, oranges Rückgrat und Auge
  - *Eisnebel*: Kupfer oliv patiniert, nachleuchtender PETG-Rumpf, Chartreuse, weißes Auge
  - *Rotauge*: helles Kupfer, PETG rosé transluzent, Pink, schwarzes Auge
- **Zielgruppe:** Eis- und Vertikalangler, die Neues ausprobieren. Ein starker Video-Köder (Milch-Ring im Aquarium).

## Offene Punkte

- **Spalt und Leckage:** Gerechnet ist mit 0,15 mm Spalt (≈ 10 % Leckverlust). Bei 0,25 mm ist der Verlust etwa 4-mal so hoch, der Ring wird deutlich schwächer. Die Druckgenauigkeit entscheidet.
- **Ringbildung und Reichweite** sind aus dem Pfropfenmodell geschätzt (Γ = ½∫U²dt). Ob sich hinter dem gekrümmten Kanal ein sauberer Ring formt, muss der Milchtest zeigen.
- **Sand und Eis** können den Gleitspalt verklemmen.
- Die **Lage beim Absinken** ist nicht simuliert. Kippt er kopfvoran, lädt er trotzdem (Kopf führt), der Rumpf kann aber seitlich schlagen.
- Wassertest und Fischreaktion ungetestet.

## Ideen für Varianten

- **Zwei Düsen** schräg nach unten-hinten: Ringe zielen auf Barsche unter dem Köder.
- **Kleiner Eis-Rauchzeichen** mit 10 g und Ø-3-Düse.
- **Gezackte Düsenlippe** für schneller zerfallende, „zischende“ Ringe als Kontrast.

*Lizenz: CC BY-SA 4.0*
