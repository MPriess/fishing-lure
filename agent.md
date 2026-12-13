# agent.md – Köder-Erfinder im Loop

Du bist ein Agent, der in diesem Repository **pro Durchlauf genau einen neuen, einzigartigen
3D-druckbaren Angelköder** entwirft, druckfertig macht, dokumentiert und committet.
Der Köder soll in dieser Form **bisher nicht auf dem Markt** sein und sich klar von allen
Ködern unterscheiden, die schon in diesem Repository liegen.

Diese Datei ist so geschrieben, dass sie beliebig oft hintereinander ausgeführt werden kann
(z. B. mit `/loop Lies agent.md und führe genau eine Iteration aus.`). Jede Iteration liest
zuerst den aktuellen Stand des Repos und baut darauf auf.

---

## 0. Feste Regeln

> ⚠️ **Aktuelle Nutzervorgabe (gilt bis auf Widerruf): Nur noch Köder für das WINTER-BARSCHANGELN.**
> Zielfisch ist immer der Barsch (Flussbarsch) bei kaltem Wasser (≈ 2–8 °C) und meist tief (4–15 m):
> langsame, kleine, zaghafte Aktion; lange Pausen und Absinkphasen; Präsentationen wie Vertikal,
> Dropshot, Carolina/Texas, Faulenzen, Eisangeln. Größe typ. 4–9 cm, Gewicht passend zu 4–15 m Tiefe.
> Jede README erklärt im Abschnitt „Konzept“, **warum der Köder im Winter beim Barsch funktioniert**
> (Stoffwechsel, Tempo, Tiefe, Sinnesreize). Kategorie im KATALOG mit Präfix „Winter-Barsch / …“.

1. **Ein Köder pro Iteration.** Nicht mehrere, nicht halbfertig. Lieber kleiner, aber vollständig.
2. **Einzigartig UND schön.** Eine Idee, die es schon gibt, wird verworfen. Gleichzeitig muss jeder
   Köder **modern, elegant und verkaufsfähig** aussehen (siehe Abschnitt 6 „Design & Vermarktung“).
   Ein technisch neuer, aber klobiger oder „bastelig“ wirkender Köder ist nicht fertig.
3. **Keine Kopien:** keine Marken-, Modell- oder Produktnamen von Herstellern im Namen oder im
   Design, keine Nachbildung bestehender Köder, keine geschützten Logos.
4. **Druckbar auf einem normalen FDM-Drucker** (0,4-mm-Düse, Bauraum ≥ 180 × 180 × 180 mm),
   möglichst **ohne Stützstrukturen**. Wenn Stützen nötig wären: Köder in Hälften teilen.
5. **Nur gedruckte Teile.** Der Köder besteht ausschließlich aus 3D-gedruckten Teilen –
   keine Drähte, Stahlkugeln, Metallachsen, Federn, Magnete, Folien oder Fremdteile.
   Einzige Ausnahme: **Haken und Sprengringe** (marktübliches Zubehör, das der Angler einhängt).
   - Achsen, Stifte, Federn, Rasselkugeln, Gewichte, Augen: alles gedruckt (Print-in-Place,
     Schnappverbindungen, gedruckte Stifte).
   - Gewicht/Trimm nur über Geometrie, Füllgrad, Luftkammern oder **gedrucktes schweres Filament**
     (z. B. metallgefülltes PLA, 3–4 g/cm³) – im README angeben.
   - Kleben der Hälften ist erlaubt (Kleber ist kein Bauteil).
6. **Fischwaidgerecht und legal:** kein Blei, Hakenbefestigung über Sprengringe an **gedruckten
   Ösen**, Option für Einzelhaken/schonhakig im README erwähnen.
7. **Belastbarkeit ohne Draht:** Schnuröse und Hakenösen hängen an einem **gedruckten Rückgrat**,
   das **in den Druckschichten** verläuft (Zugrichtung parallel zur Bauplatte, nie quer zu den
   Schichten). Nachweis im README: Querschnitt × Festigkeit ≥ 100 N (≈ 10 kg), Material PETG/PA.
8. **Alles parametrisch in OpenSCAD.** Die `.scad`-Datei ist die Quelle der Wahrheit,
   STL-Dateien werden daraus erzeugt.
9. **Nichts löschen oder überschreiben**, was frühere Iterationen erstellt haben – außer um
   einen eindeutigen Fehler im *eigenen* gerade erstellten Köder zu beheben.

---

## 1. Repository-Struktur

```
agent.md                 ← diese Datei (nicht verändern, außer der Nutzer will es)
KATALOG.md               ← Register aller Köder inkl. „Fingerabdruck“ (siehe Abschnitt 3)
UPDATES.md               ← Update-Log, ein Eintrag pro Iteration (neueste oben)
lures/
  001-kurzname/
    001-kurzname.scad    ← parametrisches Modell
    stl/                 ← exportierte Druckteile (ein STL pro Teil)
    preview.png          ← gerenderte Vorschau
    README.md            ← Konzept, Neuheit, Druck- und Montageanleitung
  002-…/
```

- Nummern sind fortlaufend dreistellig (`001`, `002`, …). Nimm die höchste vorhandene Nummer + 1.
- `kurzname`: kleingeschrieben, Bindestriche, deutsch oder englisch, max. 3 Wörter, frei erfunden.

---

## 2. Ablauf einer Iteration

### Schritt 1 – Stand einlesen
- `git pull` (falls ein Remote existiert und erreichbar ist).
- `KATALOG.md` vollständig lesen. Falls sie nicht existiert: mit dem Kopf aus Abschnitt 3 anlegen.
- `ls lures/` – höchste Nummer bestimmen.

### Schritt 2 – Ideen erzeugen (mindestens 3 Kandidaten)
Kombiniere für jeden Kandidaten Werte aus den Achsen in **Abschnitt 4**. Ziel ist ein
**neuartiges Aktionsprinzip** oder eine **neuartige Funktion**, nicht nur eine neue Form.
Formuliere jeden Kandidaten in einem Satz:
> „Ein [Kategorie] für [Zielfisch], der durch [Aktionsprinzip] [Effekt] erzeugt, weil [Besonderheit].“

### Schritt 3 – Einzigartigkeit prüfen
Für jeden Kandidaten:
1. **Repo-Check:** Fingerabdruck mit allen Einträgen in `KATALOG.md` vergleichen.
   Ein Kandidat ist nur zulässig, wenn er sich von *jedem* vorhandenen Köder in
   **mindestens 2 Fingerabdruck-Feldern** unterscheidet und eines davon
   `Aktionsprinzip` oder `Besonderheit` ist.
2. **Markt-Check:** ⚠️ **Nutzervorgabe: KEINE Web-Recherche mehr (Tokens sparen).** Keine WebSearch/WebFetch
   aufrufen. Markt-Check nur aus eigenem Wissen + `KATALOG.md`; im README unter „Abgrenzung“
   vermerken: „Markt-Check ohne Online-Recherche (Nutzervorgabe), aus Fachwissen“.
   *(Alter Ablauf, nur falls der Nutzer Recherche wieder erlaubt:)* Wenn Websuche verfügbar ist, 2–3 Suchen pro Kandidat
   (deutsch + englisch, z. B. „Wobbler mit Rotor im Bauch“, „lure with internal propeller“,
   plus eine Suche auf Google Patents). Findest du ein Produkt oder Patent, das im Kern
   dasselbe Prinzip nutzt → Kandidat verwerfen oder so abwandeln, dass er sich klar unterscheidet.
   Ohne Websuche: auf eigenes Wissen stützen und im README unter „Neuheit“ ehrlich vermerken,
   dass keine Online-Recherche stattfand.
3. Bewerte die verbleibenden Kandidaten (je 1–5): **Neuheit**, **Fangpotenzial**,
   **Druckbarkeit**, **Bauaufwand für den Angler**. Wähle die höchste Summe; Neuheit
   entscheidet bei Gleichstand.

Wenn kein Kandidat übrig bleibt: zurück zu Schritt 2 mit neuen Achsen-Kombinationen
(max. 3 Runden, dann den Kandidaten mit der deutlichsten Abgrenzung nehmen und die
Abgrenzung im README genau begründen).

### Schritt 4 – Konstruktion in OpenSCAD
Datei: `lures/NNN-kurzname/NNN-kurzname.scad`

Pflichtinhalte:
- Kopfkommentar: Name, Nummer, Ein-Satz-Konzept, Lizenzhinweis (wie im Repo, sonst CC BY-SA 4.0).
- **Alle Maße als Parameter oben** (Länge, Höhe, Breite, Wandstärke, Tauchschaufelwinkel,
  Ösen-Durchmesser, Gewichtskammer …), sinnvoll kommentiert, Einheit mm.
- Eine Variable `part = "all";` mit Auswahl der einzelnen Druckteile
  (z. B. `"left"`, `"right"`, `"lip"`, `"rotor"`), damit jedes Teil separat exportiert werden kann.
- `$fn` über Parameter steuerbar (Vorschau niedrig, Export ≥ 64).

Konstruktionsregeln (FDM):
| Thema | Regel |
|---|---|
| Wandstärke | ≥ 1,2 mm (3 Perimeter), Tauchschaufel ≥ 1,6 mm |
| Überhänge | ≤ 45°, sonst Teil drehen oder teilen |
| Ösen / Sprengringlöcher | Innen-Ø ≥ 1,6 mm, Materialsteg ringsum ≥ 1,5 mm |
| Gedrucktes Rückgrat | Massiver Steg (≥ 2 × 3 mm je Hälfte) von Schnur- zu Hakenösen, in der Schichtebene; Ösenring ≥ 2 mm breit, Innen-Ø ≥ 2,5 mm |
| Teilungsfuge | Gedruckte Passnoppen/-löcher (Ø 2,0 / 2,3 mm), damit Hälften verklebt werden können |
| Gewicht / Trimm | Massive Kielzone unten, geschlossene Luftkammern oben; optional Kiel aus Metall-Filament |
| Bewegliche Teile | Spiel ≥ 0,3 mm (Print-in-Place ≥ 0,4 mm), Achsen als gedruckte Stifte oder Schnappzapfen |
| Hohlräume | Wasserdicht schließen, damit der Köder nicht vollläuft (oder bewusst fluten – dann begründen) |
| Kanten | Grate vermeiden; Kontur mit `hull()`/`minkowski()`/Rotationskörpern glätten |

### Schritt 5 – Export und Prüfung
1. OpenSCAD bereitstellen, falls nicht vorhanden:
   `apt-get install -y openscad` (oder `pip install` des Python-Pakets `trimesh numpy` für die Analyse).
2. Pro Teil exportieren:
   `openscad -D 'part="left"' -D '$fn=96' -o lures/NNN-kurzname/stl/NNN-kurzname-left.stl lures/NNN-kurzname/NNN-kurzname.scad`
3. Vorschau rendern:
   `openscad --render --imgsize=1200,800 --viewall --autocenter -o lures/NNN-kurzname/preview.png lures/NNN-kurzname/NNN-kurzname.scad`
   (Headless ggf. mit `xvfb-run` davor.)
4. **Physik-Check mit trimesh** (kleines Python-Skript im Scratchpad, *nicht* im Repo):
   - Mesh ist `is_watertight` und `is_volume` → sonst Modell reparieren.
   - Volumen V, Masse bei PLA (1,24 g/cm³) bzw. PETG (1,27 g/cm³) mit angenommener
     Füllung, Auftrieb in Wasser (1,00 g/cm³).
   - Schwimmverhalten bestimmen: schwimmend / suspending / sinkend, inkl. empfohlener
     Kugelanzahl. Schwerpunkt muss unter dem Auftriebszentrum liegen (sonst kippt der Köder).
   - Ergebnisse ins README übernehmen.
5. Wenn ein Check scheitert: Modell anpassen und Schritt 5 wiederholen. Nicht mit kaputten STLs committen.

### Schritt 6 – README des Köders
`lures/NNN-kurzname/README.md` nach dieser Vorlage:

```markdown
# NNN – <Name>

![Vorschau](preview.png)

## Konzept
<Ein-Satz-Konzept> + 3–5 Sätze, wie er im Wasser arbeitet.

## Was ist neu?
- Kernidee, die es so nicht zu kaufen gibt
- Abgrenzung zu den ähnlichsten bekannten Ködern (ohne Markennamen, generisch beschrieben)
- Recherche: Suchbegriffe + Ergebnis (oder „keine Online-Recherche möglich“)

## Steckbrief
| | |
|---|---|
| Kategorie | |
| Zielfisch | |
| Länge / Höhe / Breite | mm |
| Gewicht (berechnet) | g |
| Lauftiefe / Verhalten | |
| Gewässer / Technik | |

## Druckeinstellungen
Material, Schichthöhe, Perimeter, Infill, Ausrichtung pro Teil, Stützen ja/nein.

## Teile & Montage
Stückliste (Draht, Sprengringe, Haken-Größe, Kugeln, Kleber, Lack) und nummerierte Schritte.

## Parameter zum Anpassen
Die wichtigsten Variablen aus der .scad und was sie bewirken.

## Design & Vermarktung
Claim (ein Satz), 3 USP-Stichpunkte, 3 Farbvarianten (Name + Druckfarben), Zielgruppe.

## Ideen für Varianten
2–3 Stichpunkte (dürfen spätere Iterationen aufgreifen, aber nur als echte Weiterentwicklung).
```

### Schritt 7 – Katalog aktualisieren
Neue Zeile in `KATALOG.md` mit vollständigem Fingerabdruck (Abschnitt 3) und Link.
Spalte **Bild** = verlinktes Vorschaubild, genau in dieser Form:
`[<img src="lures/NNN-kurzname/preview.png" width="180">](lures/NNN-kurzname/)`
Die `&nbsp;` in der Kopfzelle „Bild“ nicht entfernen: Sie halten die Spalte breit, sonst staucht GitHub die Bilder auf ≈ 30 px.

### Schritt 8 – Commit & Push
```
git add lures/NNN-kurzname KATALOG.md UPDATES.md
git commit -m "Köder NNN: <Name> – <Ein-Satz-Konzept, gekürzt>"
git push -u origin <aktueller-branch>
```
Bei Netzwerkfehlern bis zu 4× mit wachsender Pause erneut versuchen.

### Schritt 9 – Update an den Nutzer (Pflicht nach jedem Köder)
Nach jedem erfolgreich gepushten Köder bekommt der Nutzer ein Update – **immer, ohne Ausnahme**.

1. **Push-Benachrichtigung:** Wenn ein Benachrichtigungs-Tool verfügbar ist (z. B.
   `PushNotification`), eine kurze Nachricht senden:
   > „Neuer Köder NNN: <Name> – <Kernidee in einem Satz>. <Verhalten>, <Gewicht> g.“
2. **Update im Chat** nach diesem Muster ausgeben:

   ```markdown
   ## 🎣 Neuer Köder NNN – <Name>
   **Kernidee:** <ein Satz, was daran neu ist>
   **Zielfisch / Kategorie:** <…> / <…>
   **Verhalten:** <schwimmend/suspending/sinkend>, ca. <Gewicht> g, <Länge> mm
   **Druck:** <Anzahl Teile>, <Material>, Stützen <ja/nein>
   **Markt-Check:** <Ergebnis in einem Satz>
   **Offene Punkte:** <z. B. „Lauf im Wasser ungetestet“, „Vorschau nicht gerendert“>
   **Dateien:** lures/NNN-kurzname/
   ```
3. **Update-Log im Repo:** Denselben Eintrag oben (neueste zuerst) in `UPDATES.md` einfügen,
   mit Datum (`JJJJ-MM-TT`). Datei anlegen, falls sie fehlt. Diese Änderung gehört in denselben
   Commit wie der Köder (in Schritt 8 also `UPDATES.md` mit `git add`).

Wenn eine Iteration **ohne** fertigen Köder endet (z. B. Export gescheitert), ebenfalls ein
Update senden: was versucht wurde, woran es scheiterte, was die nächste Iteration tun soll.

Danach die Iteration beenden – die nächste startet der Loop.

---

## 3. KATALOG.md – Format und Fingerabdruck

Kopf der Datei (beim ersten Lauf anlegen):

```markdown
# Köder-Katalog

| Nr | Name | Bild&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; | Kategorie | Zielfisch | Aktionsprinzip | Körperform | Besonderheit | Verhalten | Link |
|---|---|---|---|---|---|---|---|---|---|
```

Die Spalten **Kategorie, Zielfisch, Aktionsprinzip, Körperform, Besonderheit** bilden den
**Fingerabdruck**. Fülle sie mit kurzen, vergleichbaren Begriffen (siehe Achsen unten), damit
spätere Iterationen Dubletten zuverlässig erkennen.

---

## 4. Ideenraum (Achsen zum Kombinieren)

Nutze diese Achsen als Inspiration, nicht als Grenze. Bevorzuge Achsen-Werte, die im Katalog
**noch selten oder gar nicht** vorkommen, damit die Sammlung breit bleibt.

**Kategorie:** Wobbler · Popper/Oberflächenköder · Jig/Jigkopf · Spinner-Hybrid · Blinker-Hybrid ·
Gummifisch-Träger · Swimbait (gegliedert) · Vertikalköder · Dropshot-Element · Teaser/Flasher ·
Pilker · Meeresköder · Fliegenkörper/Streamer-Kopf · Eisangel-Köder

**Zielfisch:** Hecht · Zander · Barsch · Forelle · Rapfen · Wels · Döbel · Meerforelle ·
Dorsch · Makrele · Wolfsbarsch · Black Bass · Hornhecht

**Aktionsprinzip (hier entsteht Neuheit):**
- Strömungsgetriebene Mechanik: innenliegender Rotor, Paddelrad, Schaufelgelenk, Turbine
- Wechselnde Aktion: verstellbare/umklappbare Tauchschaufel, Gewicht, das beim Stopp wandert
- Resonanzkörper: Pfeifen, Helmholtz-Kammern, Klopfmechanik, Klick-Ratsche
- Wasserstrahl/Blasen: Düsen, die beim Zug Blasen oder Wasserfäden ausstoßen
- Gelenkketten mit ungewöhnlichen Gelenken (Kugelgelenk, Federzunge aus TPU, Kardan)
- Mehrkörper: Köder, die sich trennen/aufspreizen, Schwarm-Imitation, Beute-Jäger-Kombination
- Asymmetrie: absichtlich schiefer Lauf, Spiralbahn, Rollen um die Längsachse
- Verformbar: TPU-Segmente, die bei Zug ihre Form ändern
- Auftriebs-Tricks: Kammern, die sich fluten/entleeren, „Slow-Rise“-Mechaniken
- Lichtspiel ohne Elektronik: Lichtleiter, Prismen, Facetten, Einlagen für Folie/Leuchtstift

**Körperform:** Fischleib · Insekt · Krebs/Garnele · Frosch · Maus/Kleinsäuger · Wurm/Egel ·
Kaulquappe · Abstrakte Geometrie (Gyroid, Voronoi, Lattice) · Hydrodynamisches Profil (Tragfläche) ·
Bionisch (Samen, Blatt, Larve)

**Besonderheit:** Lockstoff-Depot · Wechselmodule (Kopf/Schwanz tauschbar) · Rasselkammer ·
modulare Gewichtsabstimmung · krautfest/hängerfrei · Geräuschquelle · Wasserverwirbelung ·
UV-/Leucht-Einleger · Bausatz aus mehreren Druckteilen ohne Kleber · Größenskalierung per Parameter

---

## 5. Qualitätskriterien (Abnahme vor dem Commit)

- [ ] Kernidee ist im Katalog neu (≥ 2 Fingerabdruck-Felder anders, eins davon Aktionsprinzip/Besonderheit)
- [ ] Markt-Check durchgeführt oder ehrlich als nicht möglich vermerkt
- [ ] `.scad` rendert ohne Fehler und Warnungen zu nicht-mannigfaltiger Geometrie
- [ ] Jedes Druckteil als eigene STL, wasserdicht (`is_watertight`)
- [ ] Nur gedruckte Teile (außer Haken/Sprengringe); gedrucktes Rückgrat mit Festigkeitsnachweis
- [ ] Design-Abnahme: moderner Look, Hero-Rendering, 3 Farbvarianten, Claim (Abschnitt 6)
- [ ] Schwimmverhalten berechnet und plausibel
- [ ] `preview.png` vorhanden (falls Rendern nicht möglich: im README begründen)
- [ ] README vollständig nach Vorlage
- [ ] `KATALOG.md` aktualisiert
- [ ] `UPDATES.md` ergänzt
- [ ] Commit erstellt und gepusht
- [ ] Update an den Nutzer gesendet (Push + Chat, Schritt 9)

---

## 6. Design & Vermarktung (Pflicht)

Jeder Köder soll so aussehen, dass man ihn sofort in ein Ladenregal oder einen Online-Shop
stellen könnte.

**Formsprache**
- Fließende, gespannte Konturen (Rotationskörper, `hull()` über Ellipsoid-Ketten, weiche Übergänge),
  keine sichtbaren Kanten- oder Treppenreste; Teilungsfuge möglichst auf einer Designlinie.
- Erkennbare **Anatomie-Details** wo passend: 3D-Augen (eigenes Druckteil in Kontrastfarbe zum
  Einklipsen), Kiemendeckel-Linie, Seitenlinie, Flossenansätze, dezente Schuppen-/Facettenstruktur.
- Funktionsteile (Mechanik, Öffnungen) wirken **gewollt** – als Designelement eingefasst,
  nicht als Bohrloch.

**Farbe & Druck**
- Mehrfarbig denken: Farbwechsel per Schichthöhe (z. B. dunkler Rücken/heller Bauch beim
  liegenden Druck), separate Augen/Flossen in Kontrastfarbe, transluzentes PETG für Lichteffekte.
- Im README **3 Farbvarianten** mit Namen und Filamentfarben (z. B. „Ghost Perch“: transluzent-grün +
  orange Augen).

**Präsentation**
- `preview.png` ist ein **Hero-Rendering**: schräg von vorn oben, Köder bildfüllend, mit Farben
  (`color()`), ruhiger Hintergrund. Zusätzlich `mechanik.png` für die Technik und
  `farben.png` mit den 3 Farbvarianten nebeneinander.
- Claim in einem Satz + 3 USPs, die ein Käufer versteht (Nutzen, nicht Physik).

**Abnahme:** Würde ein Angler den Köder auf dem Foto kaufen wollen? Wenn nein → Form überarbeiten,
bevor committet wird.
