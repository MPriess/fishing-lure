# Bass Swimbait Studio

Design-Studio für Hardbait-Swimbaits auf Schwarzbarsch (Largemouth), eine einzelne HTML-Datei ohne Build-Schritt: `bass-swimbait-studio.html`. Im Browser öffnen genügt; die 3D-Ansicht lädt three.js r128 von cdnjs. Oberfläche auf Englisch, Einheiten in, oz, ft/s, °F.

## Entwerfen

- **Form:** Länge, Körperhöhe, höchste Stelle, Rücken, Bauch, Kopf, Schwanzwurzel, Breite, 0–4 Gelenke mit Verteilung und Gelenkanschlag (±15–45°), Gabel- oder Keilschwanz (hart oder TPU).
- **Lackierung:** Rücken, Flanke, Bauch, Querbinden, Seitenstreifen, Tupfen, Schuppen (rund oder Netz), Seitenlinie, Flash (Holo, Chrom, Gold, Perlmutt), Ghost, Kiemen, Flossen, Auge, Glanz; sechs Lackschemata ändern nur die Farbe.
- **Marke:** Signatur (Text, vier Schriften, Farbe, Größe, Position, Winkel, Deckkraft) und Logo-Upload (PNG/SVG/JPG, verkleinert im Entwurf gespeichert); beides wird in die Lackierung eingebrannt, ist in 3D auf beiden Seiten lesbar und bleibt beim Vorlagenwechsel erhalten.
- **Bau:** Material (3D-Druck mit PETG/PLA/ASA, Hohlkörper, Harz, Holz), Wandstärke und Füllgrad, Ballast und Position, Rassel, Klarlack, Hakenmontage, Schnurösenhöhe.
- Vorlagen, Zufall, Rückgängig/Wiederholen, gemerkte Entwürfe (Export/Import als JSON), Design-Code zum Teilen, A/B-Vergleich.

## Simulation

- Ein Viewport mit drei beschrifteten Ansichten: Lackier-/Seitenansicht mit Unterwasserlicht, Draufsicht mit Laufspur und 3D-Ansicht mit Haken und Ösen; Echtzeit, ½× und ¼×.
- Einholstil: nur gleichmäßiger Einzug (Tempo per Regler).
- Fischsicht: klares und trübes Wasser, Dämmerung, von unten (Farbumrechnung je Pixel, Rotverlust mit der Tiefe).

## Rechenmodell (Näherungen)

- Volumen und Oberfläche aus Ellipsen-Stationen, Masse je Material, Klarlack als Schicht auf der Oberfläche.
- Sinkrate aus Netto-Gewicht und Draufsicht-Fläche (cw 1,1); Lage beim Absinken aus Schwer- und Auftriebspunkt.
- **Laufsimulation (echt, Draufsicht-Ebene):** Der Köder ist eine Kette starrer Segmente mit den Massen aus dem Volumenmodell; die Schnur zieht und führt die Nase. Auf jedes Segment wirken Querwiderstand (cw 1,1), Längsreibung und mitbewegtes Wasser; die Gelenke haben Anschlag (Regler) und Reibung, die Anströmung richtet sie leicht zurück. Angetrieben wird die Bewegung von der Wirbelablösung an der Schwanzwurzel, gerechnet als Nachlauf-Oszillator (Facchinetti/de Langre, St 0,2), der sich mit der Eigenbewegung des Köders synchronisiert. Ausschlag, Frequenz, Kopfbewegung und die Anlaufgeschwindigkeit ergeben sich daraus; mehr Gelenke, mehr Aktion oder eine TPU-Flosse ändern sie physikalisch. Alle drei Ansichten zeigen die laufende Simulation.
- Füllgrad bis schwebend inklusive Klarlack; „Austrimmen“ setzt Füllgrad oder Blei so, dass der Köder schwebt.
- Ösenfestigkeit: zwei Stege × etwa 20 MPa quer zu den Druckschichten (vorsichtige Annahme für PETG).
- Druckabschätzung: etwa 8 mm³/s effektiv bei 0,2 mm Schicht, +30 % Wege.
- Größte Beute etwa 34–45 % der Basslänge (Rachenweiten-Modelle), Gewicht über die Standard-Längen-Gewichts-Formel.

Alle Hinweise im Köder-Check sind Faustregeln aus Angelpraxis und Literatur, keine Messungen. Wassertest und Eimer-Trimmen ersetzen sie nicht.

## Ausgaben

- **Export-Assistent** (File → Export…, Ctrl+Shift+E): sechs Schritte – Prüfen (Köder-Check mit Austrimmen und Bedingungen), Beckentest, 3D-Druck (OpenSCAD-Code, .scad-Download), Lackieren (Lackierplan, Schablone), Vermarkten (Produkttext, Datenblatt, Farbreihe, 3D-Bild, Explosionszeichnung) und Paket (Produktionsblatt als Markdown mit Checkliste, Beckentest, Daten, Lackierplan, Produkttext und Design-Code, dazu das .scad-Modell).
- **Beckentest (Prüfstand gegen Produktionsfehler):** Der Köder wird mit gleichmäßigem Tempo durch 1 m stehendes Wasser geleiert (Schnur über eine Umlenkrolle auf Starttiefe), Seite und Draufsicht. Gerechnet wird die Schwimmkette (Draufsicht) zusammen mit einem Starrkörper in der Senkrechten und um die Längsachse: Netto-Gewicht und Auftrieb, Schwerpunkt aus Körper, Blei (unten im Bauch) und Drillingen (hängen darunter), Auftriebspunkt aus den Querschnitten, Schnurzug an der Öse, Auftrieb durch Anstellwinkel, Munk-Moment (schmaler Körper), Dämpfung; Rollen aus der Kielhöhe gegen die Seitenkräfte beim Schwimmen. Fertigungstoleranz (Öse seitlich, Schwanzflosse schief, Blei außermittig) zuschaltbar, Tempo-Lauf über zehn Geschwindigkeiten. Prüfliste je Durchgang: Verhalten in der Pause, Lage in der Pause, Rollstabilität (Kiel) und Schlagseite, Aktion, Rollen beim Schwimmen, Laufhöhe und Winkel unter der Schnur (ebener Lauf ab welchem Tempo), Spurtreue, Gelenkanschläge, Hakenfreiheit (Drillinge untereinander und zur Schwanzflosse), sicherer Tempobereich, Gesamturteil „Ready for production“ oder „Fix before production“. Das Ergebnis steht im Produktionsblatt.

- **Druckdatei (STL):** Im Export-Assistenten unter „3D print“ rechnet OpenSCAD (WebAssembly, Manifold-Backend, beim ersten Klick von jsDelivr geladen, etwa 14 MB) das Modell direkt im Browser zu einer binären STL in Druckanordnung: alle Segmente und Gelenkstifte in Reihen auf einem Bett von 220 × 220 mm, geschlossene Hülle. Segmente stehend auf dem Bauch mit Brim drucken, Stifte liegend.
- **OpenSCAD-Modell:** Segmente mit Zunge-Gabel-Gelenken und Stiften, Schnur- und Bauchösen (mitwachsend), Ballastkammer, Rassel, TPU-Flosse; `layout = "print"` legt alle Teile in Reihen auf ein 220-mm-Bett. Geprüft: wasserdicht, Gelenke kollisionsfrei bis zum Anschlag. Für den Download als ZIP verpackt (das Artifact lässt die Endung .scad nicht direkt zu); das Produktionspaket (.zip) enthält STL, SCAD und Produktionsblatt.
- **Explosionszeichnung (PNG 1800×1000):** Blueprint-Blatt mit allen Teilen auseinandergezogen (Segmente, gedruckte Gelenkstifte, Flossen, 3D-Augen, Schnuröse, Blei, Rassel, Sprengringe, Drillinge), gepunkteten Einbaulinien und Beschriftung; rechts der lackierte Köder, unten der Datenkasten. Im Export-Assistenten unter „Marketing“.
- **Datenblatt (PNG), Farbreihe (PNG), Lackierschablone 1:1 (SVG), Lackierplan, Produkttext.**

## Prüfen

Die Studios wurden mit Playwright geprüft: alle Vorlagen in allen Laufstilen, Zufallsentwürfe auf NaN/undefined, jeder Knopf und Menüeintrag, Handy- und Tablet-Breite. Die Testskripte liegen nicht im Repository.
