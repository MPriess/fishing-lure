# 016 – Pulsfisch

![Vorschau](preview.png)

## Konzept
Ein **Pilker bzw. Vertikalköder aus TPU**, der beim Anjiggen **aufpumpt wie ein Kugelfisch**. Sein Mittelteil ist ein **auxetisches Gitter** aus „rotierenden Quadraten“, verbunden durch weiche Biegestege. Ein solches Gitter verhält sich unter Zug umgekehrt wie jedes gewöhnliche Material:
- Ein Gummifisch wird unter Zug **länger und dünner**.
- Das auxetische Gitter wird **länger und höher zugleich**. Die Quadrate drehen sich gegeneinander auf, und die rautenförmigen Lücken öffnen sich weit.

**Was passiert beim Pilken:**
1. **Anschlag nach oben:** Das Edelstahlgewicht im Schwanz ist träge und zieht das Gitter auseinander. Der Fisch wird **bis zu ~15 % größer**, und die offene Fläche springt von 29 % auf 46 %. Lichtblitze und ein Druckstoß gehen durch den Körper.
2. **Absinken:** Der Zug fällt weg, die Biegestege federn zurück, und der Fisch wird schlank. Beim nächsten Ruck geht es von vorn los.

Das ergibt ein **„atmendes“ Pulsieren** im Takt der Rute. Visuell und für das Seitenlinienorgan ist es ein neues Signal, ähnlich einem Beutefisch, der sich aufbläht oder abspreizt.

## Was ist neu?
- **Kernidee:** Ein Köder mit **negativer Querkontraktionszahl**, also einem auxetischen Metamaterial. Formänderung und Lichtfenster werden allein durch den Schnurzug gesteuert, ohne Mechanik, Feder oder Batterie.
- **Abgrenzung:**
  - Gummifische, gelenkige Swimbaits und Köder 007 „Jalousiefisch“ ändern ihre Form durch Biegen oder Rollen. Unter Zug werden sie nie höher.
  - Köder 009 „Fliehkraftblüte“ öffnet Blätter über die Drehzahl. Der Pulsfisch nutzt eine Gitter-Kinematik, die vom Schnurzug ausgelöst wird.
- **Recherche (11.12.2026):**
  - „auxetic fishing lure negative Poisson ratio“ ergab keinen Köder, nur Metamaterial-Forschung: [arXiv 1407.5679](https://arxiv.org/pdf/1407.5679), [PMC10684525](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC10684525/), [arXiv 1602.06105](https://arxiv.org/abs/1602.06105v1), [CORE](https://core.ac.uk/download/483700387.pdf), [RSC Advances](https://pubs.rsc.org/en/content/articlepdf/2017/ra/c6ra27333e), [IEEE](https://technav.ieee.org/topic/auxetic-materials/), [PMC8766266](https://pmc.ncbi.nlm.nih.gov/articles/PMC8766266/figure/fig0002), Patente zu allgemeinen Metamaterialien ([US12618331](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/12618331), [US12012868](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/12012868), [US12311644](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/12311644)).
  - Verworfen in dieser Runde:
    - Tiefenschreiber-Wobbler: Boyle-Tiefenmesser zum Anklemmen mit Maximalmarke gibt es schon ([US5191719](https://patents.google.com/patent/US5191719)), ebenso elektronische Varianten ([US5351538](https://patents.google.com/patent/US5351538), [US5469739](https://patents.google.com/patent/US5469739)) und einen Thermometer-Köder ([US3763588](https://insight.rpxcorp.com/pat/US3763588A)).
    - Wels-Köder mit Zungenpfeife im Durchflusskanal: Durchfluss-Summer gibt es schon ([US4453335](https://patents.google.com/patent/US4453335), [US4098017](https://patents.google.com/patent/US4098017), [US6523297](https://patents.google.com/patent/US6523297), [US5497581](https://patents.google.com/patent/US5497581)).

## Physik in Zahlen
**Gittergeometrie:**
- 5 × 2 Quadrate à 8 mm, Ruhewinkel 12°.
- 17 Biegestege von 0,5 × 2,0 mm bei 12,5 mm Tiefe.
- Gelenksteifigkeit k = E·T·b³/(12·L).

**Gleichgewicht** (virtuelle Arbeit): Zug F = 4·N·k·Δα / (n·a·(cos α − sin α)).

| Zug am Gitter | TPU 85A (empfohlen) | TPU 95A |
|---|---|---|
| 0,2 N (hängt still) | 18°, +6 %, 37 % offen | 15°, +3 % |
| 0,5 N (Ruck ≈ 1 g) | 23°, +11 %, 42 % offen | 18°, +7 % |
| 1,0 N (Ruck ≈ 3 g) | 29°, **+15 %**, **46 % offen** | 23°, +10 % |
| 1,5 N (harter Ruck) | 32°, +16 %, 47 % offen | 26°, +13 % |
| Ruhe / freier Fall | 12°, 0 %, 29 % offen | 12°, 0 % |

Hinter dem Gitter hängen 26,5 g (Schwanzblock, Muttern, Haken). Ein Ruck mit 3 g Beschleunigung erzeugt deshalb ≈ 1 N Zug. Der Wasserwiderstand des Schwanzblocks verstärkt den Effekt noch.

Die Biegestege werden bei 30° Drehung mit ≈ 11 % Randdehnung belastet. TPU verträgt mehrere 100 %, Dauerfestigkeit ist also gegeben.

**Gewicht:**
- TPU 85A massiv 24,3 g.
- 5 Edelstahlmuttern M6 12 g.
- Draht, Stahlvorfach und Haken 3,7 g.
- Gesamt **≈ 40 g**, im Wasser **≈ 18 g**.

Physik-Check: Das STL ist wasserdicht, hat ein sauberes Volumen und besteht aus einem zusammenhängenden Körper (trimesh). Alle Gitterglieder sind über Stege verbunden.

## Steckbrief
| | |
|---|---|
| Kategorie | Pilker / Vertikalköder (Meer, Bodden, tiefe Seen) |
| Zielfisch | Dorsch, Pollack, Zander, Barsch, Hecht (vertikal) |
| Länge | 106 mm, Höhe 21–31 mm (pulsierend), Breite 12,5 mm |
| Gewicht | ≈ 40 g (Muttern variabel: 3–6 Stück → 35–43 g) |
| Verhalten | sinkend, pumpt bei jedem Ruck um ~15 % auf, öffnet Lichtfenster |
| Technik | Klassisch pilken oder vertikal jiggen: kurzer harter Ruck, absinken lassen |

## Druckeinstellungen
- **TPU 85A** (am weichsten und am stärksten pulsierend) oder 95A (robuster, schwächer).
- Flach liegend drucken, ohne Stützen.
- Linienbreite **0,5 mm**, damit jeder Biegesteg genau eine Bahn ist. „Dünne Wände erkennen“ aktivieren.
- 100 % Füllung, langsam (20–25 mm/s), Retraction aus oder minimal.
- Gut eignen sich helle oder fluoreszierende TPU-Farben. Die Lichtfenster wirken vor allem gegen den hellen Himmel.

## Teile & Montage
**Stückliste:**
- 1 × `stl/016-pulsfisch-body.stl`
- 5 × Edelstahlmutter M6 (A2/A4)
- 2 × 60 mm Edelstahldraht 0,8 mm
- 140 mm ummanteltes Stahlvorfach 7×7 (Tragkraft ≥ 9 kg) mit 2 Quetschhülsen
- 1 Drilling oder Einzelhaken Gr. 1/0 am Schwanz, optional ein Assist-Haken an der Zugöse
- 2-K-Epoxid

**Montage:**
1. **Kopfdraht:** Den Draht gerade durch den schrägen Kanal schieben. Vorn eine **Zugöse** biegen, hinten unten eine **Vorfach-Öse**.
2. **Gewicht:** Die Muttern hochkant in den Schacht stellen (Gewinde in Längsrichtung). Den Schwanzdraht von vorn unten durch Kanal und Muttern bis zum Schwanzende schieben. Vorn eine Vorfach-Öse biegen, hinten eine **Hakenöse**. Den Schacht mit Epoxid vergießen.
3. **Sicherung:** Das Stahlvorfach zwischen der Vorfach-Öse am Kopf und der am Schwanz einhängen und vercrimpen. Es muss **≈ 20 % länger** sein als der Abstand in Ruhe, damit das Gitter frei arbeiten kann. Im Drill trägt dann das Vorfach und nicht das TPU.
4. **Funktionstest:** Den Köder an der Zugöse hängen lassen und kräftig rucken. Das Gitter sollte sichtbar aufspringen.

## Parameter (Auszug aus der .scad)
| Parameter | Standard | Wirkung |
|---|---|---|
| `a`, `nx`, `ny` | 8 / 5 / 2 | Quadratgröße und Anzahl |
| `alpha` | 12° | Ruhe-Öffnung des Gitters |
| `lig_b`, `lig_L` | 0,5 / 2,0 | Biegestege → Steifigkeit (k ∝ b³/L) |
| `T` | 12,5 | Körperbreite |
| `nut_n` | 5 | Anzahl M6-Muttern → Gewicht und Pulsstärke |
