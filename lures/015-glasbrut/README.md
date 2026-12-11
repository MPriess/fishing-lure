# 015 – Glasbrut

![Vorschau](preview.png)

## Konzept
Ein **Dropshot-Köder als glasklare Fischbrut**, gedruckt aus transparentem PETG. Er ist **nicht bemalt**. Seine „Farbe“ ist ein Muster aus **ausgerichteten, doppelbrechenden Rippen**.

**Hintergrund:**
- Echte Fischlarven und Glasaale (Leptocephali) sind fast durchsichtig.
- Ihre Muskelsegmente (Myomere) sind jedoch **doppelbrechend**: Sie drehen die Polarisation des Lichts.
- Viele Raubfische sehen Polarisation. Bei Sardellen verdoppelte polarisiertes Licht die Entfernung, auf die Beute entdeckt wurde.
- Durchsichtige Beute kann sich vor solchen Augen also nicht perfekt verstecken.

**Umsetzung:**
- Jede Myomer-Rippe ist **genau eine Extrusionsbahn** (0,5 mm). Beim Drucken richten sich die Polymerketten längs der Bahn aus, und das gedruckte PETG wird doppelbrechend.
- Die Rücken-Rippen stehen +60° zur Längsachse, die Bauch-Rippen −60°, also gegenläufig wie bei einem echten Fisch. Die Flossenstrahlen sind ebenfalls einzelne Bahnen.
- **Für Menschen** ist der Köder ein fast unsichtbares Glasgerippe.
- **Für einen Barsch mit Polarisationssehen** zeigt er ein Fischbrut-Muster. Es flimmert bei jedem Zittern am Dropshot-Vorfach, weil sich der Winkel der Rippen zur Polarisationsrichtung des Unterwasserlichts ständig ändert.

**Ehrlicher Vorbehalt:** Ob Fische Beute tatsächlich über ihre Doppelbrechung erkennen, ist in der Forschung umstritten. Eine In-situ-Studie fand den Beitrag gering (siehe Recherche). Der Köder ist deshalb auch ein **Feldversuch**. Als glasklarer Köder für klares Wasser fängt er aber in jedem Fall wie ein üblicher „Clear“-Köder.

## Was ist neu?
- **Kernidee:** Ein Köder, dessen Muster **ausschließlich in der Polarisation** steckt. Erzeugt wird es durch die Druckbahn-Orientierung, das Prinzip „Extrusionsbahn = optische Faser-Achse“. Die Anordnung bildet die doppelbrechenden Myomere echter durchsichtiger Fischlarven nach.
- **Abgrenzung:**
  - Durchsichtige Gummi- und Hardbaits („clear“, „ghost“) haben keine gezielte Polarisationsstruktur. Ihre Spannungsdoppelbrechung ist, wenn überhaupt, zufällig.
  - [US8240078](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/8240078) nennt einen Polarisationsfilter vor LEDs, also eine elektronische Lichtquelle und kein passives Muster.
  - Linsen- und Reflektor-Köder ([US3122853](https://patents.google.com/patent/US3122853), [US12239114](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/12239114), [US4888905](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/4888905)) arbeiten mit Farbe und Helligkeit.
  - Köder 007 „Jalousiefisch“ nutzt *geometrische* Durchsicht (Lamellen) und keine Polarisation.
- **Recherche (11.12.2026):**
  - „fishing lure polarized light pattern birefringent“ fand keinen Köder, nur Forschung:
    - [Sardellen: Beuteentdeckung unter polarisiertem Licht ×2,1](https://www.nature.com/articles/s41598-018-37632-1.pdf), [PMC6353921](https://pmc.ncbi.nlm.nih.gov/articles/PMC6353921), [PMC4169938](https://pmc.ncbi.nlm.nih.gov/articles/PMC4169938), [JEB](https://cob.silverchair.com/jeb/article-pdf/1249967/3619.pdf), [NSF](https://par.nsf.gov/servlets/purl/10122544), [NASA-Bericht](https://ntrs.nasa.gov:443/api/citations/19720017439/downloads/19720017439.pdf)
  - Zur Doppelbrechung durchsichtiger Tiere:
    - [Johnsen et al. 2011](https://pmc.ncbi.nlm.nih.gov/articles/PMC3049004)
    - [NOAA: Aal-Larve unter Polarisationsfilter](https://oceanexplorer.noaa.gov/explorations/05deepscope/background/polarization/media/eel.html) und [Expeditionslog](https://oceanexplorer.noaa.gov/explorations/04deepscope/logs/aug15/aug15.html)
    - [NOAA-Arbeitsblatt Polarisation](https://cdn.oceanservice.noaa.gov/oceanserviceprod/education/activity-book/pdf/NOAA_DYW_2017_12_Twisted_Vision.pdf)
    - [Zebrafisch-Polarimetrie](https://www.nature.com/articles/s41598-019-56610-9.pdf)
    - weitere Polarimetrie-Arbeiten: [PMC4345507](https://pmc.ncbi.nlm.nih.gov/articles/PMC4345507), [Abbildung](https://pmc.ncbi.nlm.nih.gov/articles/PMC4345507/figure/RSIF20141390F7), [PMC7449752](https://pmc.ncbi.nlm.nih.gov/articles/PMC7449752/figure/g003)
    - die Gegenposition: [SICB-Abstract](https://sicb.org/?p=25611)
  - Verworfen in dieser Runde: Ideen zu Seerosen-Frosch, „Nervöses-Wasser“-Teaser und Resonanz-Dropshot. Die Abgrenzung zu bestehenden Ködern (Frösche mit Unterlage, Teaser-Ketten, weiche Schwänze) war zu schwach; deshalb keine weitere Recherche.

## Physik in Zahlen
Gangunterschied durch eine Rippe: Γ = Δn · d, wobei das Licht die Rippe quer durchläuft (d = Körperbreite 4 mm).

| Orientierung im Druck | Δn (Schätzung) | Γ bei d = 4 mm | Wirkung zwischen Polarisatoren |
|---|---|---|---|
| schwach (heiß, langsam) | 0,0002 | 0,8 µm | deutlich hell/dunkel |
| mittel (Empfehlung) | 0,001 | 4 µm | hell, farbig schillernd |
| stark | 0,005 | 20 µm | hell, weißlich hohe Ordnung |

Zum Vergleich: Echte Fischmuskulatur erreicht nur einige 100 nm. Schon eine schwach orientierte Bahn reicht also aus.

**Gewicht:**
- PETG-Gerippe 1,36 cm³ = 1,73 g. Mit Draht und Haken Gr. 10 sind es ≈ 2,1 g, im Wasser **+0,7 g**.
- Der Köder sinkt langsam. Am Dropshot spielt das keine Rolle, er hängt waagerecht am Vorfach.
- Das offene Gerippe ist voll durchströmt, sodass schon minimales Zittern der Rutenspitze den Körper vibrieren lässt.

**Selbsttest:**
- Den Köder vor einen weißen **Handy- oder LCD-Bildschirm** halten (der sendet polarisiertes Licht) und durch eine **polarisierende Sonnenbrille** schauen.
- Beim Drehen leuchten erst die Rücken-, dann die Bauchrippen auf.
- Bleibt alles dunkel, wurde zu heiß oder zu langsam gedruckt.

Physik-Check: Das STL ist wasserdicht, hat ein sauberes Volumen und besteht aus einem zusammenhängenden Körper (trimesh). Die Chorda-Wand um den Drahtkanal ist 1,2 mm dick.

## Steckbrief
| | |
|---|---|
| Kategorie | Dropshot / Finesse (Fischbrut-Imitat) |
| Zielfisch | Barsch, Forelle, Saibling, Zander in klaren Seen |
| Länge | 68 mm inkl. Schwanzflosse, Höhe 12,5 mm, Breite 4 mm |
| Gewicht | ≈ 2,1 g mit Haken, langsam sinkend |
| Verhalten | Glasklar mit Polarisations-Muster; vibriert beim Zittern |
| Technik | Dropshot 20–50 cm über dem Blei, Rutenspitze zittern lassen, lange Pausen. Auch als Jig-Trailer oder am Spinner-Vorfach. |

## Druckeinstellungen
**Entscheidend für die Polarisation ist eine starke Ausrichtung der Polymerketten:**
- **Klares PETG**, kein Glitzer- oder Farbpigment.
- Linienbreite **0,5 mm** und „Dünne Wände erkennen“ aktivieren, damit jede Rippe als *eine* Bahn gedruckt wird.
- 0,2 mm Schichthöhe.
- Düse **225–230 °C** (eher kühl), Geschwindigkeit **60–100 mm/s**, Lüfter 100 % ab Schicht 2. Schnell abgekühlte, gestreckte Bahnen frieren die Orientierung ein.
- 0 % Füllung ist hier egal, weil alles aus Wänden besteht. Nahtposition ans Kopfende legen.
- Flach liegend drucken, ohne Stützen. Brim nur bei Haftungsproblemen.

## Teile & Montage
**Stückliste:**
- 1 × `stl/015-glasbrut-body.stl`
- 70 mm Edelstahldraht 0,6–0,8 mm
- 1 Einzelhaken Gr. 10–12 mit kleinem Sprengring (schonhakig, Widerhaken angedrückt)
- Wasserfester schwarzer Lackstift (Pupille) oder eine 2-mm-Glasperle

**Montage:**
1. Den Draht von vorn durch die Chorda schieben und vorn eine **Nasenöse** biegen.
2. Hinten vor der Schwanzflosse eine **Hakenöse** biegen und den Haken mit dem Sprengring einhängen.
3. **Nur die Pupille schwarz färben.** Bei echter Glasbrut sind die Augen das Einzige, was man sieht.
4. **Dropshot-Montage:** Die Hauptschnur per Palomarknoten durch die Nasenöse binden. Das lange Ende läuft wie gewohnt nach unten zum Blei, so steht der Köder waagerecht ab.

## Parameter (Auszug aus der .scad)
| Parameter | Standard | Wirkung |
|---|---|---|
| `rib_w` | 0,5 | Rippenbreite = 1 Druckbahn (an Düse/Linienbreite anpassen) |
| `rib_ang` | 60° | Winkel der Myomere → Polarisationskontrast Rücken/Bauch |
| `rib_pitch` | 3,2 | Abstand der Myomere |
| `T` | 4,0 | Körperbreite = optische Weglänge |
| `L`, `H` | 55 / 12,5 | Größe |
| `chord_h` | 3,6 | Rückgrat-Steg mit Drahtkanal |
