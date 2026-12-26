# Swimbait Studio

Design-Studio für Hardbait-Swimbaits auf Schwarzbarsch (Largemouth), ohne Build-Schritt: `index.html` und die Bibliothek `three.min.js` (three.js r128, MIT). Im Browser öffnen genügt; fehlt `three.min.js`, lädt die 3D-Ansicht sie von cdnjs. Oberfläche auf Englisch, Einheiten in, oz, ft/s, °F.

## Veröffentlichen mit Vercel

1. Auf vercel.com „Add New… → Project“ wählen und dieses Repository importieren.
2. Als Projektnamen `swimbait-studio` eintragen. Framework „Other“, Root Directory leer lassen, kein Build-Befehl. `vercel.json` gibt das bereits vor.
3. „Deploy“. Jeder weitere Push auf den Produktions-Branch veröffentlicht automatisch neu.

Es gibt keinen Server und keine Umgebungsvariablen. Entwürfe liegen im Browser (`localStorage`) und gehören zur jeweiligen Adresse; zum Umziehen „Open…“ → Export aller Entwürfe und am neuen Ort importieren. Lokal testen: `python3 -m http.server` im Projektordner.

## Entwerfen

- **Form:** Körper (Länge, Höhe, höchste Stelle, Rücken, Bauch, Breite, flache Flanken, Hinterkörper, Schwanzwurzel), Kopf (Rundung, Maulhöhe, Stirn, Kiefer, Breite, Länge, Maullänge und -winkel, Biss, Lippen, Kiemendeckel), Querschnitt (Flanken an Kopf, Mitte und Schwanz getrennt, Bauchkiel), Flossen (sechs Schwanzformen mit Gabeltiefe und Lappen, fünf Rückenflossen, Fettflosse; Rücken-, Bauch-, After- und Brustflosse einzeln in Größe, Länge, Lage und Neigung, Brustflosse auch abstehend), 0–4 Gelenke mit Verteilung und Anschlag. Alle Werte gelten für Ansicht, Simulation und Druckdatei.
- **Reiter „Shape“:** sichtbar sind Länge, Höhe, Breite, Querschnitt (vier Bilder, `SECS`) und Auswahlfelder; alle genauen Werte liegen unter „Fine-tune“.
- **„Edit shape“ (Taste E):** Werkzeuge Body, Head, Fins und Joints mit Griffen direkt am Köder. Jeder Griff nennt seine Lage und die Werte, die er verstellt (`add` im Editor-Block); `solve` sucht die Werte, bei denen er unter dem Zeiger liegt. Die Umrissgriffe sind Faktoren auf die Grundform (`ct0–5`, `cb0–5`, `cw0–5`, Funktion `ctr`), alle anderen verstellen dieselben Werte wie „Fine-tune“. Pfeiltasten bewegen einen Griff, mit Umschalt in fünffachen Schritten; Doppelklick oder Entf setzt zurück.
- **Fotovorlage:** im selben Modus über „Photo…“; verkleinert als JPEG nur in diesem Browser gespeichert, nicht im Entwurf und nicht im geteilten Link.
- **Augen:** acht Umrisse, Größe, Lage und Winkel; das Augenbett im Druck hat denselben Umriss.
- **Häute:** Reiter „Skin“: neben Schuppen, feinem Netz und glatt auch „Tapered scales“ (Reihen laufen zum Schwanz zusammen), „Hammered“ (Hammerschlag) und „Hand-carved“ (Schnittflächen). `skinFn` liefert die Zellen.
- **Signature-Modelle:** acht eigene Köder (`SGL`) in der ersten Gruppe im Reiter „Models“, einzeln mit Auto-tune ausgetrimmt.
- **Tech (Character „Tech“):** kantiger Rumpf aus Planflächen mit geraden Kantenlinien, Sichtband, Paneelfugen und Akzentlinien; fünf Körper (Stealth, Carbon panel, Hex grid, Segments, Aero), gerade Klingenflossen, Schwänze Blade, Delta, Twin blade. `techFn` liefert die Höhe für Zeichnung, 3D und Druck, Modelle in `TCL`.
- **Graues PETG:** jeder Köder erscheint als roher Druck in grauem PETG (`RAWC`) mit waagerechten Schichtlinien und leerer Augenmulde. Farben, Muster, Signatur und Logo gibt es nicht mehr; Entwürfe und Links aus früheren Versionen lassen sich weiter öffnen, ihre Lackwerte (`OLDK`) werden dabei verworfen.
- **Licht in 3D:** Hauptlicht schräg von oben, Kantenlicht von hinten, Schattenwurf (`keyLight`; auf langsamen Geräten aus). Vertiefungen werden abgedunkelt. „3D image“ wird in doppelter Auflösung gerechnet und verkleinert.
- **Bau:** 3D-Druck (PETG, PLA oder ASA), Wandstärke und Füllgrad, Ballast und Position, Rassel, Klarlack, Hakenmontage, Schnurösenhöhe.
- **Character:** Fish, Skull, Alien oder Tech (Reiter „Shape“). Alien hat 5 Köpfe und 6 Häute; „Scale size“ ändert die Größe der Struktur. Funktionen `skullFn` und `alienFn` liefern die Höhe für Zeichnung, 3D und Druck.
- Ganze Köder im Reiter „Models“ (Signature, Tech, Fish, Skull, Alien); Zufall, Rückgängig/Wiederholen. Gemerkte Entwürfe unter „Open…“ (Ctrl+O): Import aus Datei (JSON, Text mit Design-Code oder Produktionsblatt), Export des aktuellen Entwurfs oder aller. Die Zahl der Entwürfe ist nur durch den Browserspeicher begrenzt; importierte Werte werden wie bei geteilten Links geprüft und begrenzt.
- **Teilen:** „Share“ kopiert einen Link, der den ganzen Entwurf enthält (`#d=…`, komprimiert, kein Server); auf dem Handy öffnet sich das Teilen-Menü. Im Artifact und als lokale Datei wird stattdessen ein Code (`BSS2:…`) kopiert. Beides lässt sich unter „Open…“ einfügen. Geteilte Werte werden beim Öffnen geprüft und begrenzt; Undo holt den eigenen Entwurf zurück.

## Simulation

- Eine Ansicht mit drei Blickrichtungen (Side, Top, 3D) auf dasselbe 3D-Modell; in 3D mit Ziehen drehen und Mausrad/zwei Fingern zoomen. Weißes Zeichenblatt mit Raster überall, auch in Beckentest, Explosionszeichnung und Datenblatt. Körper und Flossen sind immer deckend; die Bleilage wird nur im Reiter „Build“ eingezeichnet. Das Licht kommt von der Kamera. Gerendert wird nur die sichtbare Ansicht; auf langsamen Geräten sinken Bildrate und Auflösung, ohne WebGL bleibt die gezeichnete Ansicht. Echtzeit, ½× und ¼×.
- Nur gleichmäßiger Einzug; Tempo im Reiter „Build“, Pause mit Leertaste, Zeitlupe über das Menü „View“. Kennwerte stehen im Export unter „Package“ und im Produktionsblatt.
- Wasserklarheit (klar, trüb, wenig Licht) ist nur eine Angabe für den Köder-Check.

## Rechenmodell (Näherungen)

- Volumen und Oberfläche aus Ellipsen-Stationen, Masse je Material, Klarlack als Schicht auf der Oberfläche.
- Sinkrate aus Netto-Gewicht und Draufsicht-Fläche (cw 1,1); Lage beim Absinken aus Schwer- und Auftriebspunkt.
- **Laufsimulation (Mehrkörper, 3D):** Der Kopf hat sechs Freiheitsgrade, jedes Gelenk einen Winkel. Es wirken Schwerkraft und Auftrieb je Segment, mitbewegtes Wasser und Reaktionskräfte je Streifen (Lighthill), Ablösung bei großem Anstellwinkel und an der Gelenkkante, Querwiderstand, Wirbelablösung hinter jedem Segment (Facchinetti/de Langre, St 0,2), Gelenkreibung aus Schnurzug mal Stiftradius, Anschlag, eine 8 m lange federnde Schnur, Tempo-Schwankung beim Kurbeln, leichte Wasserunruhe und die Wasserdichte nach Temperatur. Die Bewegung ist nicht vorgegeben, sie entsteht.
- **Abgleich:** Die Strömungsbeiwerte (`HYD`) sind einmal so gewählt, dass ein zweiteiliger 190-mm-Köder ein weites, gleichmäßiges S schwimmt und ein Körper ohne Gelenk gerade läuft; danach gelten sie für alle Formen. Sie sind nicht an Messungen kalibriert. Rangfolgen und Fehler sind belastbarer als absolute Ausschläge in mm.
- **Massenmodell:** Hülle, Füllung, Klarlack, Relief, Gelenkspalte, Flossen, Blei und Drillinge mit Lage. Verdrängung gegen das OpenSCAD-Netz an zwei Vorlagen geprüft (Abweichung unter 1 %).
- **Blei:** nur Bleikugeln mit Loch in handelsüblichen Größen (0,4–20 g, Liste `BALLS`), je Tasche 1–5 gleiche Kugeln. Der Durchmesser ist aus Gewicht, Dichte 11,34 g/cm³ und 1,5-mm-Loch gerechnet, nicht vom Hersteller; die Tasche hat 0,3 mm Spiel. Vor dem Druck eine Kugel nachmessen.
- **Bleisuche:** gleiche Bleimenge, eine oder zwei Taschen entlang des Bauchs, so tief wie sie passen. Bewertet werden Ruhelage, Ausschlag, Gleichmäßigkeit, Rollen und Geradeauslauf bei zwei Tempi. Zwölf Baue mit zufälligen Fehlern (Öse, Flosse, Blei seitlich, Materialfluss, Reibung) zeigen, wie robust der Entwurf ist.
- Füllgrad bis schwebend inklusive Klarlack; „Austrimmen“ setzt Füllgrad oder Blei so, dass der Köder schwebt.
- Ösenfestigkeit: zwei Stege × etwa 20 MPa quer zu den Druckschichten (vorsichtige Annahme für PETG).
- Druckabschätzung: etwa 8 mm³/s effektiv bei 0,2 mm Schicht, +30 % Wege.
- Größte Beute etwa 34–45 % der Basslänge (Rachenweiten-Modelle), Gewicht über die Standard-Längen-Gewichts-Formel.

Alle Hinweise im Köder-Check sind Faustregeln aus Angelpraxis und Literatur, keine Messungen. Wassertest und Eimer-Trimmen ersetzen sie nicht.

## Auto-tune

Knopf „Auto-tune“ (Taste A): Ziel für Auftrieb (Floats, Suspends, Slow sink) und Ausschlag (Tight, Medium, Wide) wählen. Eine Suche mit der Schwimmsimulation variiert Gewicht bzw. Füllgrad, Bleikugeln und -lage, Gelenkverteilung, Gelenkanschlag, Schwanzgröße und Ösenhöhe (etwa 30 Varianten bei zwei Tempi); ein Köder ohne Gelenk bekommt eines. Die Körperform bleibt. Das Ergebnis zeigt Vorher/Nachher und zwölf Baue mit zufälligen Fehlern und wird erst auf „Apply“ übernommen. „Keep tuned while I design“ zieht nach Formänderungen nur Gewicht und Blei nach; von Hand gesetztes Blei bleibt bis zur nächsten Formänderung. Die Punktzahl vergleicht Entwürfe in der Simulation, sie ist kein Messwert.

## Relief

Schuppen, Kiemendeckel, Vordeckel, Maul, Nüstern, Augenbett (für Klebeaugen), Seitenlinie und Brustflosse kommen aus einer Funktion (`reliefFn`, mm) und erscheinen in Zeichnung, 3D und Druckdatei gleich. Tiefe per Regler „Relief depth“. Rücken-, Bauch-, After- und Schwanzflosse werden mit erhabenen Strahlen gedruckt. Dazu wählbar: Haut (Schuppen, feines Netz, glatt), abgesetzte Seitenfläche mit Kante, kantiger Kiemendeckel, genarbter Kopf. Das Reliefvolumen geht aus derselben Funktion in das Massenmodell ein.

## Ausgaben

- **Export-Assistent** (File → Export…, Ctrl+Shift+E): fünf Schritte – Prüfen (Köder-Check mit Austrimmen und Bedingungen), Beckentest, 3D-Druck (OpenSCAD-Code, .scad-Download), Vermarkten (Produkttext, Datenblatt, 3D-Bild, Explosionszeichnung) und Paket (Produktionsblatt als Markdown mit Beckentest, Daten, Produkttext und Design-Code, dazu das .scad-Modell).
- **Beckentest:** dieselbe Simulation in Seiten- und Draufsicht. Prüft Ruhelage, Sitz und Lage des Bleis, Rollstabilität, Ausschlag und Frequenz, Gleichmäßigkeit, Rollen, Lauftiefe, Geradeauslauf und Hakenabstand; dazu Tempo-Lauf, Bleisuche mit Übernehmen, zwölf Baue und Fertigungstoleranz. Ergebnis steht im Produktionsblatt.

- **Druckdatei (STL):** Im Export-Assistenten unter „3D print“ rechnet OpenSCAD (WebAssembly, Manifold-Backend, beim ersten Klick von jsDelivr geladen, etwa 14 MB) das Modell direkt im Browser zu einer binären STL in Druckanordnung: alle Segmente und Gelenkstifte in Reihen auf einem Bett von 220 × 220 mm, geschlossene Hülle. Segmente stehend auf dem Bauch mit Brim drucken, Stifte liegend.
- **Schraubösen:** `screwDim` legt Schaft, Länge und Ring nach Ködergröße fest (Richtwerte, gekaufte Öse vorher nachmessen), `eyePlan` sucht Richtung und Tiefe der Löcher. Einbau: Loch freibohren, falls zugelaufen, Öse mit 2-K-Epoxid eindrehen, aushärten lassen. Im Slicer rund um die Löcher einen Bereich mit 100 % Füllung setzen.
- **OpenSCAD-Modell:** braucht `body.stl` (Reliefkörper) im selben Ordner, beides liegt im ZIP; `detailed = false` nimmt den glatten Körper. Bleitaschen mit Pausenhöhe stehen im Code. Segmente mit Zunge-Gabel-Gelenken und Stiften, Schnur- und Bauchösen (mitwachsend), Ballastkammer, Rassel, TPU-Flosse; `layout = "print"` legt alle Teile in Reihen auf ein 220-mm-Bett. Geprüft: wasserdicht, Gelenke kollisionsfrei bis zum Anschlag. Für den Download als ZIP verpackt (das Artifact lässt die Endung .scad nicht direkt zu); das Produktionspaket (.zip) enthält STL, SCAD und Produktionsblatt.
- **Explosionszeichnung (PNG 1800×1000):** Blueprint-Blatt mit allen Teilen auseinandergezogen (Segmente, gedruckte Gelenkstifte, Flossen, 3D-Augen, Schnuröse, Blei, Rassel, Sprengringe, Drillinge), gepunkteten Einbaulinien und Beschriftung; rechts der montierte Köder, unten der Datenkasten. Im Export-Assistenten unter „Marketing“.
- **Datenblatt (PNG), Produkttext.**

## Prüfen

Die Studios wurden mit Playwright geprüft: alle Vorlagen in allen Laufstilen, Zufallsentwürfe auf NaN/undefined, jeder Knopf und Menüeintrag, Handy- und Tablet-Breite.

Automatische Tests liegen in `tests/` und laufen bei jedem Push über GitHub Actions (`.github/workflows/test.yml`): alle Modelle und Zufallsentwürfe ohne NaN, Speichern, Import und Export, geteilte Links, Rückgängig, 3D-Ansicht und eine geschlossene STL. Lokal (Node und Python 3 nötig):

```
cd tests
npm ci
npx playwright install chromium
npm test
```

Die App selbst braucht weiterhin keine Installation; Vercel lässt den Ordner weg.
