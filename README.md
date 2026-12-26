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
- **Augen:** acht Umrisse, sechs Pupillen, Farben, Größe, Lage und Winkel; das Augenbett im Druck hat denselben Umriss.
- **Lackierung:** Rücken, Flanke, Bauch, Querbinden, Seitenstreifen, Tupfen, Schuppen (rund oder Netz), Seitenlinie, Kiemen, Flossen, Auge; Flash und Glanz kommen aus Modell und Farbsatz und erscheinen nur in den gezeichneten Bildern und im Lackierplan, die 3D-Ansicht ist ohne „Clear coat gloss“ seidenmatt; sechs Lackschemata ändern nur die Farbe.
- **Handlackierung (Reiter „Paint“):** sechs Zeichnungen (Wurmlinien, Marmor, Tiger, Rosetten, Parr-Flecken, Tuschepinsel), Farbe je Schuppe, Schuppenkanten, Schulter- und Akzentton, Augenmaske, Kehle, Flossensaum, Iris in Lagen. Vorgaben in `CFD`, gemalt in `craftPaint`. „Pattern seed“ (Reiter „Finish“) ergibt bei gleichen Reglern ein anderes Unikat. Alle Werte 0 = Lackierung wie früher. Der Lackierplan beschreibt jeden Schritt.
- **Häute:** neben Schuppen, Netz und glatt auch „Tapered scales“ (Reihen laufen zum Schwanz zusammen), „Hammered“ (Hammerschlag) und „Hand-carved“ (Schnittflächen). `skinFn` liefert die Zellen für Relief und Lack gemeinsam, deshalb sitzt die Farbe im Druck genau auf der Schuppe.
- **Signature-Modelle:** acht eigene Köder (`SGL`) in der ersten Gruppe im Reiter „Models“, einzeln mit Auto-tune ausgetrimmt.
- **Tech (Character „Tech“):** kantiger Rumpf aus Planflächen mit geraden Kantenlinien, Sichtband, Paneelfugen und Akzentlinien; fünf Körper (Stealth, Carbon panel, Hex grid, Segments, Aero), gerade Klingenflossen, Schwänze Blade, Delta, Twin blade. `techFn` liefert Höhe und Farbmaske für Lack, 3D und Druck, `techCol` die Farben, Modelle in `TCL`, Farbsätze in `TPAL`.
- **Klarlackglanz:** Regler „Clear coat gloss“ im Reiter „Paint“ (`shine`), Vorgabe 0 = seidenmatt, Tech-Modelle 60 %, Signature 35 %, Fischmodelle 25 %.
- **PETG print / Painted:** Umschalter über der Zeichnung, Vorgabe „PETG print“: alle Köder, Vorschaubilder und Bilder erscheinen als unlackierter Druck in grauem PETG (`RAWC`) mit waagerechten Schichtlinien und leerer Augenmulde. Nur Darstellung (`LOOK`, `rawD`); der Lack bleibt im Entwurf. Wer Farbe, Muster oder Logo ändert, landet automatisch in „Painted“. Farbvarianten-Übersicht und Lackschablone zeigen immer den Lack.
- **Licht und Farbe in 3D:** Hauptlicht schräg von oben, Kantenlicht von hinten, Schattenwurf (`keyLight`; auf langsamen Geräten aus). Vertiefungen werden mit der Lackfarbe abgedunkelt statt mit Grau. „3D image“ wird in doppelter Auflösung gerechnet und verkleinert.
- **Marke:** Signatur (Text, vier Schriften, Farbe, Größe, Position, Winkel) und Logo-Upload (PNG/SVG/JPG, verkleinert im Entwurf gespeichert); beides wird in die Lackierung eingebrannt, ist in 3D auf beiden Seiten lesbar und bleibt beim Vorlagenwechsel erhalten.
- **Bau:** 3D-Druck (PETG, PLA oder ASA), Wandstärke und Füllgrad, Ballast und Position, Rassel, Klarlack, Hakenmontage, Schnurösenhöhe.
- **Character:** Fish, Skull, Alien oder Tech (Reiter „Shape“). Alien hat 5 Köpfe und 6 Häute; „Scale size“ ändert die Größe der Struktur, „Glow“ die Leuchtfarbe. Funktionen `skullFn` und `alienFn` liefern Höhe und Farbmaske für Lack, 3D und Druck.
- Ganze Köder im Reiter „Models“ (Signature, Tech, Fish, Skull, Alien), Farbsätze im Reiter „Color“ (ändern nur Lackwerte); Zufall, Rückgängig/Wiederholen. Gemerkte Entwürfe unter „Open…“ (Ctrl+O): Import aus Datei (JSON, Text mit Design-Code oder Produktionsblatt), Export des aktuellen Entwurfs oder aller.
- **Teilen:** „Share“ kopiert einen Link, der den ganzen Entwurf enthält (`#d=…`, komprimiert, kein Server); auf dem Handy öffnet sich das Teilen-Menü. Im Artifact und als lokale Datei wird stattdessen ein Code (`BSS2:…`) kopiert. Beides lässt sich unter „Open…“ einfügen. Das Logo ist nicht enthalten. Geteilte Werte werden beim Öffnen geprüft und begrenzt; Undo holt den eigenen Entwurf zurück.

## Simulation

- Eine Ansicht mit drei Blickrichtungen (Side, Top, 3D) auf dasselbe 3D-Modell; in 3D mit Ziehen drehen und Mausrad/zwei Fingern zoomen. Weißes Zeichenblatt mit Raster überall, auch in Beckentest, Explosionszeichnung, Datenblatt und Farbreihe. Körper, Flossen, Signatur und Logo sind immer deckend; die Bleilage wird nur im Reiter „Finish“ eingezeichnet. Das 3D-Modell trägt die reine Lackfarbe ohne gemalten Glanz und ohne Filmtonung; Licht kommt von der Kamera. Gerendert wird nur die sichtbare Ansicht; auf langsamen Geräten sinken Bildrate und Auflösung, ohne WebGL bleibt die gezeichnete Ansicht. Echtzeit, ½× und ¼×.
- Nur gleichmäßiger Einzug; Tempo im Reiter „Finish“, Pause mit Leertaste, Zeitlupe über das Menü „View“. Kennwerte stehen im Export unter „Package“ und im Produktionsblatt.
- Farben werden immer unverfälscht gezeigt; Wasserklarheit (klar, trüb, wenig Licht) ist nur eine Angabe für den Köder-Check.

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

Knopf „Auto-tune“ (Taste A): Ziel für Auftrieb (Floats, Suspends, Slow sink) und Ausschlag (Tight, Medium, Wide) wählen. Eine Suche mit der Schwimmsimulation variiert Gewicht bzw. Füllgrad, Bleikugeln und -lage, Gelenkverteilung, Gelenkanschlag, Schwanzgröße und Ösenhöhe (etwa 30 Varianten bei zwei Tempi); ein Köder ohne Gelenk bekommt eines. Körperform und Lack bleiben. Das Ergebnis zeigt Vorher/Nachher und zwölf Baue mit zufälligen Fehlern und wird erst auf „Apply“ übernommen. „Keep tuned while I design“ zieht nach Formänderungen nur Gewicht und Blei nach; von Hand gesetztes Blei bleibt bis zur nächsten Formänderung. Die Punktzahl vergleicht Entwürfe in der Simulation, sie ist kein Messwert.

## Relief

Schuppen, Kiemendeckel, Vordeckel, Maul, Nüstern, Augenbett (für Klebeaugen), Seitenlinie und Brustflosse kommen aus einer Funktion (`reliefFn`, mm) und erscheinen in Lackansicht, 3D und Druckdatei gleich. Tiefe per Regler „Relief depth“. Rücken-, Bauch-, After- und Schwanzflosse werden mit erhabenen Strahlen gedruckt. Dazu wählbar: Haut (Schuppen, feines Netz, glatt), abgesetzte Seitenfläche mit Kante, kantiger Kiemendeckel, genarbter Kopf. Das Reliefvolumen geht aus derselben Funktion in das Massenmodell ein.

## Ausgaben

- **Export-Assistent** (File → Export…, Ctrl+Shift+E): sechs Schritte – Prüfen (Köder-Check mit Austrimmen und Bedingungen), Beckentest, 3D-Druck (OpenSCAD-Code, .scad-Download), Lackieren (Lackierplan, Schablone), Vermarkten (Produkttext, Datenblatt, Farbreihe, 3D-Bild, Explosionszeichnung) und Paket (Produktionsblatt als Markdown mit Beckentest, Daten, Lackierplan, Produkttext und Design-Code, dazu das .scad-Modell).
- **Beckentest:** dieselbe Simulation in Seiten- und Draufsicht. Prüft Ruhelage, Sitz und Lage des Bleis, Rollstabilität, Ausschlag und Frequenz, Gleichmäßigkeit, Rollen, Lauftiefe, Geradeauslauf und Hakenabstand; dazu Tempo-Lauf, Bleisuche mit Übernehmen, zwölf Baue und Fertigungstoleranz. Ergebnis steht im Produktionsblatt.

- **Druckdatei (STL):** Im Export-Assistenten unter „3D print“ rechnet OpenSCAD (WebAssembly, Manifold-Backend, beim ersten Klick von jsDelivr geladen, etwa 14 MB) das Modell direkt im Browser zu einer binären STL in Druckanordnung: alle Segmente und Gelenkstifte in Reihen auf einem Bett von 220 × 220 mm, geschlossene Hülle. Segmente stehend auf dem Bauch mit Brim drucken, Stifte liegend.
- **Schraubösen:** `screwDim` legt Schaft, Länge und Ring nach Ködergröße fest (Richtwerte, gekaufte Öse vorher nachmessen), `eyePlan` sucht Richtung und Tiefe der Löcher. Einbau: Loch freibohren, falls zugelaufen, Öse mit 2-K-Epoxid eindrehen, aushärten lassen. Im Slicer rund um die Löcher einen Bereich mit 100 % Füllung setzen.
- **OpenSCAD-Modell:** braucht `body.stl` (Reliefkörper) im selben Ordner, beides liegt im ZIP; `detailed = false` nimmt den glatten Körper. Bleitaschen mit Pausenhöhe stehen im Code. Segmente mit Zunge-Gabel-Gelenken und Stiften, Schnur- und Bauchösen (mitwachsend), Ballastkammer, Rassel, TPU-Flosse; `layout = "print"` legt alle Teile in Reihen auf ein 220-mm-Bett. Geprüft: wasserdicht, Gelenke kollisionsfrei bis zum Anschlag. Für den Download als ZIP verpackt (das Artifact lässt die Endung .scad nicht direkt zu); das Produktionspaket (.zip) enthält STL, SCAD und Produktionsblatt.
- **Explosionszeichnung (PNG 1800×1000):** Blueprint-Blatt mit allen Teilen auseinandergezogen (Segmente, gedruckte Gelenkstifte, Flossen, 3D-Augen, Schnuröse, Blei, Rassel, Sprengringe, Drillinge), gepunkteten Einbaulinien und Beschriftung; rechts der lackierte Köder, unten der Datenkasten. Im Export-Assistenten unter „Marketing“.
- **Datenblatt (PNG), Farbreihe (PNG), Lackierschablone 1:1 (SVG), Lackierplan, Produkttext.**

## Prüfen

Die Studios wurden mit Playwright geprüft: alle Vorlagen in allen Laufstilen, Zufallsentwürfe auf NaN/undefined, jeder Knopf und Menüeintrag, Handy- und Tablet-Breite. Die Testskripte liegen nicht im Repository.
