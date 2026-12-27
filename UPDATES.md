# Updates

## 2026-12-27 – Glatte Reliefkanten in der Druckdatei
- Schuppen, Augenrand, Maul und Paneelfugen waren im Druckmodell gezackt, weil das Netz des Körpers zu grob war. `bodyMesh` rechnet jetzt feiner (etwa 0,3 statt 0,45 mm), verteilt die Punkte nach Bogenlänge, mittelt das Relief über jede Zelle, glättet es um rund 0,3 mm und legt die Dreiecke entlang der Kanten.
- Volumen, Gewicht und Blei bleiben gleich (Abweichung höchstens 0,03 %). Die STL wird etwa doppelt so groß, bis rund 25 MB, und braucht im Browser länger.
- Offen: kein Probedruck.

## 2026-12-26 – Lack entfernt, App vereinfacht
- Nur noch die Ansicht in grauem PETG. Die Reiter Color, Paint und Brand, die Farbregler, Signatur und Logo, Lackierplan, Schablone, Farbreihe und alle Farbhinweise im Köder-Check sind weg.
- Fünf Reiter: Shape, Skin (Haut und Relief), Build (vorher Finish), Eyes, Models. Der Export hat fünf statt sechs Schritte.
- Form, Relief, Gewicht und Blei aller 57 Modelle sind unverändert. Alte Entwürfe und Links öffnen weiter, ihre Farben fallen weg; ein grobes Netz wird zu Schuppen.
- „Clear seal“ (vorher Topcoat) bleibt, weil der Klarlack den Druck abdichtet und sein Gewicht zur Austrimmung gehört.
- Behoben: Die Bleilage wurde im falschen Reiter eingezeichnet, jetzt im Reiter „Build“.

## 2026-12-26 – Alles in grauem PETG
- Neue Vorgabe: Jeder Köder wird als unlackierter Druck in grauem PETG gezeigt, mit Schichtlinien. „Painted“ zeigt den gespeicherten Lack.

## 2026-12-26 – Besseres Rendering, sattere Farben
- 3D: gerichtetes Licht mit Kantenlicht, Schattenwurf von Flossen und Haken, tiefes Schwarz, glänzender Stahl, feinere Flossenstrahlen, schärfere Lacktextur; „3D image“ mit doppelter Auflösung gerechnet.
- Schuppenschatten in der Lackfarbe statt grau; einzelne Schuppen werden aus der Flankenfarbe getönt.
- Farbwerte der Signature-, Tech- und Fischmodelle überarbeitet; die Fischmodelle haben jetzt ebenfalls Handlackierung und etwas Glanz. Form, Relief und Blei sind gleich. Gespeicherte Entwürfe behalten ihre Farbwerte, erscheinen aber im neuen Licht.

## 2026-12-26 – Tech-Köder: moderne Formen
- Neuer Character „Tech“ mit sechs ausgetrimmten Modellen: Vector 7.5, Carbon Strike 8, Hexa Core 7, Mecha Shad 7, Mach Glide 8, Night Raid 6.5.
- Kantiger Rumpf aus Planflächen, dazu Lamellen, Carbonfeld, Wabengitter, Pfeilsegmente oder Strakes als echtes Relief, auch in der Druckdatei. Gerade Klingenflossen und drei neue Schwänze (Blade, Delta, Twin blade), die auch für andere Köder wählbar sind.
- Acht Tech-Farbsätze, Lackierplan mit Maskierkanten, „Random“ erzeugt auch Tech-Köder.
- Neuer Regler „Clear coat gloss“; bestehende Köder bleiben seidenmatt.
- Offen: kein Probedruck, kein Wassertest.

## 2026-12-26 – Signature-Köder und Handlackierung
- Acht neue Modelle mit eigener Silhouette, Haut und Lackierung: Kasumi 7.5, Kohaku 7, Tora 6.5, Yamame 8, Sumi Glide 8, Kintsugi 7, Hyo Perch 6, Akagill 6.5; alle mit Auto-tune ausgetrimmt. Neue Besucher starten mit Kasumi 7.5.
- Neuer Reiter „Paint“: sechs handgemalte Zeichnungen, jede Schuppe einzeln getönt, Schuppenkanten, Schulter- und Akzentton, Augenmaske, Kehle, Flossensaum, Iris in Lagen. Der Lackierplan nennt die Schritte dazu.
- Drei neue Häute als echtes Relief, auch im Druck: „Tapered scales“, „Hammered“, „Hand-carved“.
- „Random“ nutzt das alles für Fische; zwei gleiche Köder kommen praktisch nicht vor.
- Gelenkflächen in 3D sind dunkel in der Rückenfarbe statt grau. Form, Relief und Lack bestehender Modelle und gespeicherter Entwürfe bleiben unverändert.
- Offen: noch kein Probedruck der neuen Häute und kein Wassertest.

## 2026-12-23 – Schraubösen für Haken und Schnur
- Statt gedruckter Ösen bekommt jeder Köder Löcher für Edelstahl-Schraubösen: eine an der Nase, je eine über jedem Bauchdrilling. Schaft 1,2 / 1,4 / 1,6 mm und 10 / 14 / 18 mm lang, je nach Ködergröße; das Loch ist 0,2 mm enger und hat eine kleine Senkung, die Nase einen verstärkenden Bund.
- Richtung und Tiefe je Loch werden so gewählt, dass Blei, Gelenkschlitz, Stift und Rassel frei bleiben; Blei und Hakenlage weichen den Ösen aus. Passt es nicht, meldet das der Köder-Check.
- Gewicht der Ösen steckt im Massenmodell, betroffene Modelle sind neu ausgetrimmt. 3D zeigt die Ösen, im Reiter „Finish“ auch die Schäfte; der Export nennt Anzahl, Maß und Lochtiefe.
- Der kurz davor eingeführte Durchlaufkanal für die Schnur ist wieder entfernt (steht in der Git-Historie).

## 2026-12-23 – Einfacher formen: 3 Regler statt 49
- Reiter „Shape“ zeigt nur noch Länge, Höhe und Breite, den Querschnitt als vier Bilder und die Auswahlfelder. Alle übrigen Werte stehen zugeklappt unter „Fine-tune“; gespeicherte Entwürfe ändern sich nicht.
- „Edit shape“ hat vier Werkzeuge: Body (Umriss), Head (Schnauze, Auge, Maul, Unterkiefer, Kiemendeckel), Fins (Flosse antippen, dann an Spitze, Anfang und Ende ziehen; hinzufügen, entfernen, abstehen lassen) und Joints (Anzahl und Lage). Escape beendet den Modus.
- Handy: Wischen über einen Regler verstellt ihn nicht mehr, die Vorschau bleibt beim Scrollen stehen, Griffe haben 44 px Trefferfläche, Kopf und Flossen werden beim Bearbeiten doppelt so groß gezeigt, Meldungen erscheinen oben im Bild.
- Export: Der Schritt „3D print“ warnt vor dem Download, wenn das Blei nicht passt, die Wand zu dünn oder ein Gelenk zu schmal ist.
- Gespeicherte Entwürfe löschen braucht ein zweites Tippen („Delete?“).

## 2026-12-23 – Fische einzeln formen
- „Edit shape“ (Taste E): Umriss mit Griffen direkt am Köder ziehen, in Side an Rücken und Bauch, in Top an der Breite. Doppelklick setzt einen Griff zurück, „Reset outline“ alle.
- Fotovorlage: „Photo…“ legt ein Bild über den Köder, je eines für Side und Top; verschieben, Größe, Winkel, Deckkraft, spiegeln. Das Foto bleibt im Browser und ist weder im Entwurf noch im geteilten Link.
- Kopf: Maullänge und -winkel, Unter-/Überbiss, Lippen, Lage und Größe des Kiemendeckels.
- Flossen einzeln: Rücken-, Bauch-, After- und Brustflosse mit eigener Größe, Länge, Lage und Neigung, dazu Fettflosse, Gabeltiefe und ungleiche Schwanzlappen; Brustflossen auf Wunsch abstehend.
- Querschnitt für Kopf, Mitte und Schwanz getrennt, dazu ein Bauchkiel.
- Gizzard Shad 7, Rainbow Trout 9 und Yellow Perch 6 haben eigene Köpfe und Flossen und sind neu ausgetrimmt. Eigene, bereits gespeicherte Entwürfe behalten ihre Form.
- Druckfehler behoben: Flossen konnten hinten über einen Gelenkspalt ragen und dort ein loses Stück hinterlassen; sie enden jetzt davor (betrifft Argus Cell, Nebula Eye, Reactor Fang).
- three.js liegt jetzt im Projekt (`three.min.js`), die 3D-Ansicht braucht kein CDN mehr.

## 2026-12-22 – Bessere 3D-Darstellung
- Schatten aus dem echten Umriss, schwingt mit; weiche Lichter statt ausgebrannter Stellen; dunkler Saum trennt helle Köder vom weißen Grund.
- Vertiefungen (Schuppen, Zähne, Waben, Augenhöhlen) bekommen Verschattung und sind matter als die Kuppen.
- Flossen mit plastischen Strahlen, Farbverlauf und gerundeter Kante; Augen mit Lidschatten und Glanzlicht. Kantenglättung auf normalen Bildschirmen.
- Gelenke wie in der Druckdatei: abgeschrägte Flächen mit Zunge und Stift. Beim Einklappen treffen sich die Kanten, die Segmente schieben sich nicht mehr ineinander; Rücken- und Bauchflossen sind am Gelenk geteilt.
- Oberfläche seidenmatt: Glanzstreifen und Regenbogenschimmer (Holo) in der 3D-Darstellung entfernt.
- Regler „Flash“, „Flash strength“ und „Gloss“ entfernt; die Werte kommen aus Modell und Farbsatz.

## 2026-12-22 – Totenkopf und 30 Aliens
- Neuer „Character“ im Reiter „Shape“: Fish, Skull, Alien. Schädel, Zähne, Rippen, Panzer, Waben usw. sind echtes Relief und stehen in Lackierung, 3D und Druckdatei gleich.
- 31 neue Modelle: „Grave Digger 7“ (Totenkopf) und 30 Aliens aus 5 Köpfen (Grey, Insect, Many eyes, Maw, Visor) × 6 Häuten (Rings, Armor, Hex cells, Tubes, Suckers, Veins); alle einzeln mit der Simulation ausgetrimmt.
- Neuer Reiter „Models“ für ganze Köder. Unter „Color“ stehen nur noch Farbsätze; sie ändern nie Form, Blei oder Gelenke.
- „Random“ nutzt abgestimmte Farbfamilien und mischt Fische, Totenköpfe und Aliens.
- Druckfehler behoben: Die Bleitasche hinter einem Gelenk konnte in dessen Schlitz ragen. Betroffene Vorlagen sind neu ausgetrimmt; eigene Entwürfe bitte neu trimmen (Auto-tune) und neu exportieren.

## 2026-12-22 – Draufsicht im Beckentest, Zufallsfarben, dunkle Haken
- „From above“ zeigt den echten Köder von oben: Breite, Farben, Augen, Flossen und abgeschrägte Gelenke statt gleich dicker Balken, seitlich nicht mehr 1,6-fach überzeichnet. Schwanzspur als Linie, beide Ansichten auf das Becken begrenzt, doppelte Auflösung.
- Maßstab im Beckentest korrigiert (Balken war mit „1 m“ falsch beschriftet, jetzt 4 in; Tiefenskala genau in Zoll).
- „Random“ mischt Rücken, Flanke, Bauch, Flossen, Kiemen und Augen neu; vorher kam fast immer dieselbe Palette.
- Haken, Sprengringe und Schnuröse in dunklem Schwarznickel; gezeichnete Flossen deckend.

## 2026-12-22 – Entwürfe teilen
- Neuer Knopf „Share“: Link mit allen Einstellungen des Köders (Signatur ja, Logo nein). Empfänger öffnen den Link oder fügen ihn unter „Open…“ ein.
- Signatur geht beim Neuladen und beim Datei-Import nicht mehr verloren.

## 2026-12-22 – Neuer Name: Swimbait Studio
- Die App heißt jetzt „Swimbait Studio“ (Titel, Kopfzeile, Druckdatei, Zeichnungen). Gespeicherte Entwürfe bleiben erhalten.

## 2026-12-22 – Keine Transparenz mehr
- Köder, Flossen, Signatur und Logo sind immer deckend; „Ghost“, „Fin opacity“ und beide „Opacity“-Regler entfallen, ältere Entwürfe werden beim Öffnen angepasst. „Ghost Shad 5“ heißt jetzt „Pearl Shad 5“, das Farbschema „Ghost“ heißt „Pearl“.
- Flossen zeigen in 3D jetzt den eingestellten Farbton (vorher zu blass).
- Die gestrichelten Bleimarken erscheinen nur noch im Reiter „Finish“.

## 2026-12-22 – Eigenständiges Projekt für Vercel
- Die App liegt jetzt als `index.html` im Hauptordner, dazu `vercel.json`, `.vercelignore` und `favicon.svg`.
- Der Ordner `lures/` (74 gedruckte Köder), `KATALOG.md` und `agent.md` sind entfernt; alles bleibt in der Git-Historie (letzter Stand: Commit vor diesem Umbau).

## 2026-12-22 – Physik, Bleiplatz und Relief
- Neue Mehrkörper-Simulation: Die Schwimmbewegung entsteht aus Masse, Auftrieb, Strömung, Schnur und Gelenken. Der Regler „Action“ entfällt, der Lauf ist jetzt ein Ergebnis.
- Beckentest sucht den besten Bleiplatz (eine oder zwei Taschen) und übernimmt ihn; „Test 12 builds“ prüft zufällige Fertigungsfehler. Die Druckdatei enthält die Taschen samt Pausenhöhe.
- Relief als echte Geometrie: Schuppen, Kiemen, Maul, Nüstern, Augenbett, Seitenlinie, Brustflosse; Flossen mit Strahlen. Lackansicht, 3D und STL zeigen dasselbe.
- Blei nur noch als handelsübliche Kugeln (Anzahl × Gewicht, Durchmesser) in Simulation, Druckdatei und Zeichnungen.
- Eine große Ansicht statt drei, umschaltbar Side · Top · 3D, alle mit dem 3D-Modell. Spin, PNG und Water entfallen (3D-Bild weiter im Export unter Marketing).
- Weißer Hintergrund mit Raster überall.
- 3D-Farben entsprechen den gewählten Lackfarben; Hintergrund steht still; Umschalter unten rechts im Bild.
- Linke Seitenleiste entfernt: Vorlagen im Reiter „Color“, gemerkte Entwürfe unter „Open…“; Design-Code kommt als Datei über den Import.
- Ansicht ohne Schriftfeld, Bedienleiste und Kennwerte; das Raster füllt die ganze Fläche.
- Schärfere Darstellung und Studiolicht mit Klarlackglanz; die Auflösung sinkt nur noch auf wirklich langsamen Geräten.
- Neue Oberflächen (Seitenfläche, feines Netz, kantiger Kiemendeckel, Kopfnarbung, Rückenkamm) und Vorlage „Slim Cruiser 7.5“.
- Mehr Formregler für Körper, Kopf und Flossen; eigener Reiter „Eyes“ mit Augen- und Pupillenformen.
- Neu: Auto-tune stimmt Gewicht, Blei, Gelenke, Schwanzgröße und Öse auf ein gewähltes Laufverhalten ab.
- Fischsicht entfernt: Sie färbte Köder und Hintergrund um und wurde mit dem Entwurf gespeichert.
- Alle zwölf Vorlagen auf echten 3D-Druck (PETG) umgestellt und neu ausgetrimmt; die Materialwahl entfällt, ältere Entwürfe werden beim Öffnen umgerechnet. Der Export nennt Filament, Wände, Füllgrad, Blei, Druckpause und Sollgewicht.

## 2026-12-19 – Nur noch Bass Swimbait Studio
- Das Barsch-Studio (`studio/swimbait-studio.html`) ist aus dem Produkt entfernt; weiterentwickelt wird nur `studio/bass-swimbait-studio.html` für Schwarzbarsch. Der alte Stand bleibt in der Git-Historie.
- Neu im Bass-Studio seit dem letzten Eintrag: echte Laufsimulation, beschrifteter Viewport, Export-Assistent mit Beckentest, Explosionszeichnung, Signatur und Logo.

## 2026-12-14 – Swimbait-Studios
- Zwei Browser-Studios für Hardbait-Swimbaits: `studio/swimbait-studio.html` (Barsch, Deutsch) und `studio/bass-swimbait-studio.html` (Schwarzbarsch, Englisch); Beschreibung in `studio/README.md`.
- Entwerfen mit Live-Simulation (Seite, Draufsicht, 3D), Fischsicht, Köder-Check mit Faustregeln, Austrimmen und Vorschlag für die Bedingungen.
- Ausgaben: OpenSCAD-Druckmodell mit Gelenken (kollisionsfrei geprüft), Datenblatt, Farbreihe, Lackierschablone 1:1, Lackierplan, Produkttext.
- Offen: Die Rechenmodelle sind Näherungen; Wassertest gedruckter Studio-Entwürfe steht aus.

## 2026-12-13 – Köder 073: Flatterflosse
- Winter-Barsch-Swimbait (16,8 g, ≈ 68 mm) mit federlosem Zwei-Glied-Flatterschwanz: Stiel (5,5 mm) und Fächerflosse an zwei Stiften; die Anströmung als Folgekraft macht die Kette flatterinstabil (Ziegler-Mechanismus).
- Kupfersaum 5,2 mm hinter der Flossenachse (umgekehrter Massenausgleich) verstärkt die Anfachung ≈ 2,4-fach (+11,4 statt +4,8 1/s je m/s); Grenzzyklus an den Anschlägen: 3,7 / 5,2 / 6,5 Hz bei 0,15 / 0,20 / 0,25 m/s, Flossenspitze ±7 mm, Anschlag-Klick.
- 13 gedruckte Teile ohne Stützen, kollisionsfrei bis zu den Anschlägen (Stiel ≈ ±30°, Flosse ≈ ±42°); Rechnung `flatterflosse.py` (Streifen aus STL-Schnitten, linear + nichtlinear).
- Offen: quasistationäres Modell, Anschwingen bei 0,10 m/s, kleine Gelenke (Stift Ø 1,2), Wassertest.

## 2026-12-13 – Köder 072: Wirbelwedel
- Winter-Barsch-Swimbait (17,0 g, ≈ 65 mm) mit selbstabgestimmtem Wirbel-Resonanzschwanz: Ein runder Gelenkkragen (Ø 8) löst Kármán-Wirbel ab, dahinter dreht sich eine kurze, hohe Fächerflosse frei auf einem Stift (nur Strömungs-Rückstellung).
- Beide Frequenzen wachsen proportional zum Tempo → Verhältnis 1,00 rein geometrisch: ±10,5° bei 2,6–6,6 Hz über 0,1–0,25 m/s (erste Fassung mit langer Flosse: 1,58 → nur ±4,7°).
- 10 gedruckte Teile ohne Stützen, rollstabil (+1,7 mm), Anschlag ±17°; Rechnung `wirbelwedel.py` mit Variantenrechnung.
- Offen: Wirbelstärke am Flossenort geschätzt, Lock-in-Rückwirkung nicht modelliert, Wassertest.

## 2026-12-13 – Köder 071: Kurbler
- Winter-Barsch-Swimbait (16,5 g, ≈ 70 mm) mit zwangsgeführtem Zitterschwanz: Nasenpropeller dreht eine gedruckte Welle, hinten treibt ein Kugelkopf-Exzenter (0,6 mm) über eine Kurbelschleife den gelenkigen Schwanz ±9°.
- Zittert ab ≈ 0,05 m/s, 4,6 / 7,2 / 12,3 Hz bei 0,10 / 0,15 / 0,25 m/s; Körper waagerecht geteilt (PETG oben, Kupfer unten) → rollstabil (+1,8 mm), Gegenrollen nur 0,4–2°.
- 13 gedruckte Teile (Propeller mit Stützen), kollisionsfrei über eine volle Umdrehung; Rechnung `kurbler.py`. Innerer Unwucht-Läufer als Vorstufe verworfen (nur 20–40 µm Zittern).
- Offen: Anlauf aus ungünstiger Kurbelstellung, Reibwerte, Schmutz im Lager, Wassertest.

## 2026-12-13 – Köder 070: Falter
- Winter-Barsch-Vertikalköder (16,3 g, 67 mm) mit Klappflanken: Zwei PETG-Rumpfflanken hängen an Rückenachsen (y = ±1,9 mm) an einer PETG-Rückenleiste; Kupferkopf und Kupfer-Bauchkiel fest am PETG-Rückgrat.
- Absinken an lockerer Schnur → Anströmung auf die schrägen Bauchflossen öffnet die Flanken (≈ 30–34°, 0,3 s), die Glow-Innenseiten leuchten nach unten; Anheben → zu in 0,1 s (Klatschen); Ruhe → Schwerkraft schließt in 0,2 s (kein Totpunkt).
- Erste Variante mit Bauchachsen verworfen (Schwerkraft-Totpunkt 9°, Anheben drückte weiter auf) – Rechnung `falter.py` (Panel-Druckmodell auf dem Flanken-Mesh), rollstabil offen und geschlossen.
- 12 gedruckte Teile ohne Stützen, kollisionsfrei 0–33°; offen: Öffnungsschwelle real, Drall, Stifte Ø 1,3, Wassertest.

## 2026-12-13 – Köder 069: Rauchzeichen
- Winter-Barsch-Vertikalköder (15,8 g, 68 mm), der Wirbelringe aus einer Heckdüse schießt: Kupfer-PLA-Kopf fest am PETG-Rückgrat (Schnur- und Hakenöse, Kolben 8 × 6 mm), leichter PETG-Rumpf gleitet 4,5 mm daran; Kiemenfuge als Gleitdichtung und Ladeanzeige.
- Lockere Schnur → Kopf fällt voraus, Kammer lädt in ≈ 70 ms; Auffangen → 0,22 ml in 35–55 ms aus der Ø-4-Düse (L/D ≈ 4, Formationszahl) → Ring ≈ 0,3–0,5 m/s, mit weicher Spitze Doppelschlag; Lockstoff-Depot für Duftringe.
- 10 gedruckte Teile ohne Stützen, kollisionsfrei in beiden Endlagen; Rechnung `rauchzeichen.py` (1D-Simulation mit Kanalträgheit, Düsen- und Leckverlust).
- Offen: Spaltmaß/Leckage, Ringbildung hinter dem gekrümmten Kanal (Milchtest), Sand im Gleitspalt, Wassertest.

## 2026-12-13 – Köder 068: Nachbeben
- Winter-Barsch-Vertikalköder (22,0 g, 64 mm) mit unsichtbarem Feder-Masse-Schwinger in einer abgedichteten Luftkammer: zwei 0,42-mm-PETG-Zungen (Parallelfeder, aus dem Rückgrat gedruckt) tragen einen 1,76-g-Kupfer-PLA-Block.
- Ein Rutenruck ab ≈ 0,21 m/s lässt die Masse an die Anschläge (±1,2 mm) klicken; danach bebt der ganze Köder in der Pause mit ≈ 26 Hz (±0,08 mm, auf 10 % nach ≈ 1,3 s).
- 6 gedruckte Teile ohne Stützen, kollisionsfrei bei −1,2/0/+1,2 mm; Rechnung `nachbeben.py` (Schnurfeder + Hochpass für das Körperzittern korrigiert).
- Offen: Ermüdung der Zungen (11,2 MPa am Anschlag), Druckstreuung der Zungendicke, Dichtigkeit der Kammer, Wassertest.

## 2026-12-12 – Köder 067: Totsteller
- Winter-Barsch-Vertikalköder (12,2 g), absichtlich kopflastig: Kupfer-PLA-Rücken, PETG-Bauch mit geschlossenen Luftkammern, Schwerpunkt 1,35 mm über dem Auftriebspunkt.
- An gespannter Schnur hält die Rückenöse ihn aufrecht; unter ≈ 0,09·W' Schnurzug kentert er in 0,25–0,4 s und taumelt bauchoben (sterbender Fisch), Zug rollt ihn in ≈ 0,1 s zurück (Kenterblitz).
- 5 gedruckte Teile ohne bewegliche Mechanik, kollisionsfrei; Rollrechnung `kentern.py` aus STL-Massen mit Zusatzträgheit und Dämpfung.
- Offen: Kentern beim kopfvoran Absinken, Schnurdrall, Dichtigkeit der Luftkammern.

## 2026-12-12 – Köder 066: Wendeblatt
- Winter-Barsch-Vertikalköder (13,6 g) mit Autorotations-Blatt: Eine freie PETG-Platte (16 × 15 mm) im Schwanzrahmen dreht sich beim Absenken und Anheben um die Längsachse quer zur Strömung (Fallkarten-Prinzip) und blinkt, ohne die Schnur zu verdrallen.
- Abgeschätzt 1,7–5 Blitze/s bei 0,1–0,3 m/s, Anlauf ab ≈ 0,1 m/s auch bei 4 °C; Lagerreibung ≈ 2 % des Strömungsmoments; lockere Schnur → stiller Sturzflug Kopf voran.
- 5 gedruckte Teile (Kupfer-PLA-Körper, PETG-Rückgrat mit Rahmen und allen Ösen, Blatt, Achsstift), Blatt bei 6 Drehwinkeln kollisionsfrei; Rechnung `wendeblatt.py`.
- Offen: Autorotation (Schnelllaufzahl, Anlauf) nur empirisch abgeschätzt, Nicken über 0,3 m/s.

## 2026-12-12 – Köder 065: Kippbild
- Winter-Barsch-Vibe (23,5 g) mit gedruckter Wackelbild-Flanke: klare PETG-Zylinderlinsen (p 2,0 / R 1,625) innen gegen einen abgedichteten Luftspalt von 1,75 mm über 0,5-mm-Streifen (Orange/Dunkel).
- Alle 8,3° Rollwinkel wechselt die ganze Flanke die Farbe (Kontrast 0,92); die Vibration beim Anheben wird zum Flackern, Schaukeln in der Pause zu Blinzlern.
- 7 gedruckte Teile (Kupfer-PLA-Kern, PETG-Rückgrat mit allen Ösen, Kämme, Linsen), kollisionsfrei; 2D-Raytracing `linsen.py`.
- Offen: Klarheit gedruckter Linsen, Dichtigkeit der Luftkammer, Vibe-Aktion nicht simuliert.

## 2026-12-12 – Köder 064: Schreckstart
- Winter-Barsch-Vertikalköder mit Sehnenantrieb: Das Vorfach läuft durch einen Kopfkanal und dann 2,4 mm seitlich neben einem TPU-Rückgrat durch drei Kupferwirbel bis zur Hakenöse am Schwanz.
- Schnurzug krümmt den Hinterleib zur C-Form (Fluchtstart, +65…100° beim Ruck bei 4 °C), hängend gerade, bei lockerer Schnur −30° Vorkrümmung; Seilreibung sorgt für Schwanzschlag beim Absenken.
- 7 gedruckte Teile, kollisionsfrei geprüft bei −30°/0°/+60°; Rechnung `sehne.py`.
- Offen: Reibwert im Kopfbogen, Temperaturabhängigkeit TPU, Schnurverschleiß.

## 2026-12-12 – Köder 063: Zweitakt
- Winter-Barsch-Vertikalköder mit parametrischer Roll-Resonanz: Senkrechtes Zittern mit doppelter Eigenfrequenz (4,7–5,9 Hz) lässt ihn seitlich rollen (±20–45°, Flankenblitz auf der Stelle), bei anderen Frequenzen bleibt er ruhig.
- Stimmbare Rückenflosse mit 3 Ösenhöhen (f₀ 2,4 / 2,6 / 2,9 Hz); PETG-Rückgrat verbindet Schnur- und Hakenöse, Körper aus poliertem Kupfer-PLA (14,6 g).
- Simulation `zweitakt.py` aus den STL-Trägheiten inkl. Zusatzmassen und quadratischer Dämpfung.
- Offen: Dämpfungsbeiwert, frei pendelnder Drilling, Hubverlust über lange Schnur.

## 2026-12-12 – Köder 062: Fächler
- Winter-Barsch-Vertikalköder: Ein gedrucktes TPU-Flossenkreuz hängt den Kupfer-PLA-Körper an einen PETG-Schieber, die Schnurspannung stellt die Brustflossen (Fall: V 25°, Hängen: waagerecht, Ruck: Anschnappen bei −40°).
- Rutenzittern 3–5 Hz lässt die Flossen ±10–35° fächeln (Eigenfrequenz 9,1 Hz); Fischlast läuft nur durch den Schieber (≈ 50 N).
- 6 gedruckte Teile, kollisionsfrei in allen Stellungen geprüft; Rechnung `faecheln.py`.
- Offen: Temperaturabhängigkeit des TPU (Auslegung 4 °C), Reibung in der Taille, Gelenk-Dauerfestigkeit.

## 2026-12-12 – Köder 061: Lichtfänger
- Winter-Barsch-Schwebeköder mit gedrucktem Lumineszenz-Konzentrator: Flossen aus orange fluoreszierendem PETG sammeln grünes Tiefenlicht, Totalreflexion im 0,3-mm-Wasserspalt leitet es zu Pupillen und Kiemenfleck (3–5× heller als Fluo-Lack, je nach Klarheit des Drucks).
- 3 gedruckte Teile (2 Körperhälften + Lichtplatte), Luftkammern für Schwebe, Nasenöse ≈ 190 N.
- Rechnung `lichtbudget.py`, Renderings preview/mechanik/farben.
- Offen: Dämpfungslänge des gedruckten PETG, Anregungsspektrum des Filaments.

## 2026-12-12 – Köder 060: Grundpaddler
- **Kernidee:** Gedrucktes Schaufelrad unter dem Bauch rollt beim Schleppen am Grund ab; 8 Rippentaschen werfen Schlamm hoch – Fresswolke proportional zum Weg, auch bei Schleichtempo.
- **Zielfisch / Kategorie:** Barsch im Winter (Grund 3–12 m) / Grundköder für Texas-, Free-, Carolina-Rig
- **Verhalten:** 1–5 cm/s → 0,24–1,2 U/s, 2–10 Rippen/s, ≈ 26–128 mm³/s Sediment; rollt mit 8× Haftreserve (≥ 3,9× bei zähem Schlamm).
- **Druck:** Körper Kupfer-Filament (≈ 18 g, ohne Blei), Rad + Achse PETG; Ösen ≈ 105 N; nur Einzelhaken + Sprengring zugekauft.
- **Markt-Check:** ohne Online-Recherche (Nutzervorgabe); grundgetriebenes Schaufelrad am Köder nicht bekannt.
- **Offene Punkte:** harter Grund → Rutschen; Taschenfüllung geschätzt; Kraut an der Achse; Kufen-Design noch kantig.
- **Dateien:** `lures/060-grundpaddler/`

## 2026-12-12 – Köder 059: Zitterkrebs
- **Kernidee:** Gedruckte TPU-Blattfeder stimmt den Schwanzfächer auf ≈ 4,4 Hz – das Rutenzittern wird resonant verstärkt (bis 5×), nach dem Stopp schwingt der Fächer 0,7 s nach.
- **Zielfisch / Kategorie:** Barsch im Winter (4–12 m) / Vertikal- und Eisköder in Balancer-Lage
- **Verhalten:** ±0,5 mm Zittern bei 4–5 Hz → Fächerspitze ±2,5 mm (6°); ±2 mm → 15–16°; hängt waagrecht (Schwerpunkt 0,2 mm hinter der Öse).
- **Druck:** Körper Kupfer-Filament (≈ 13 g, ohne Blei), 2 Hälften liegend; Schwanz TPU 95A flach; gedruckte Ösen ≈ 130 N; nur Drilling + Sprengring zugekauft.
- **Markt-Check:** ohne Online-Recherche (Nutzervorgabe); abgestimmter Feder-Masse-Schwanz als Zitterverstärker nicht bekannt.
- **Offene Punkte:** TPU-Steifigkeit temperaturabhängig (f₀ 3,7–5,2 Hz) → Glas-Test zum Stimmen; Dämpfung geschätzt.
- **Dateien:** `lures/059-zitterkrebs/`

## 2026-12-12 – Köder 058: Klepsydra
- **Kernidee:** Gedruckte Wasseruhr im Wobbler: Ein Kapillar-Labyrinth (34 mm, 1,0 × 0,8 mm) flutet nach dem Absinken langsam einen 2,3-ml-Tank, die Luft perlt aus der Schnorchelflosse – der Auftrieb sinkt von selbst, der nächste Wurf entleert den Tank wieder.
- **Zielfisch / Kategorie:** Barsch im Winter (4–12 m) / Schwebe-Wobbler für Carolina- und Dropshot-Rig
- **Verhalten:** Nach dem Absinken +1,4–1,9 g Reserve (steigt 13–15 cm/s), Halbwert ≈ 25 s, Endzustand +0,36 g (Zeitlupen-Steigen 6 cm/s) + Blasenfaden.
- **Druck:** PETG 100 %, 2 liegende Hälften + 2 Augen, ohne Stützen; Luftschale 2,8 mm (druckfest bis 12 m), gedruckte Ösen ≈ 190 N; nur Haken/Sprengringe zugekauft.
- **Markt-Check:** ohne Online-Recherche (Nutzervorgabe): bekannt sind befüllbare Wurfposen/Bombarden und Suspender mit festem Trimm, keine zeitgesteuerte Auftriebsabnahme.
- **Offene Punkte:** Endreserve 0,36 g ist empfindlich gegen Extrusionstoleranz (Wassertest, Hakengröße trimmt); Labyrinth kann verschlammen.
- **Dateien:** `lures/058-klepsydra/`; außerdem `agent.md`: keine Web-Recherche mehr, nur noch Winter-Barschköder.

## 2026-12-12 – Köder 057: Zwitscherpopper
- **Kernidee:** Der Popper-Becher pumpt beim Ruck Wasser in eine Kammer; die verdrängte Luft bläst eine komplett gedruckte Schneidenpfeife mit Helmholtz-Resonator (≈ 2,2 kHz) an.
- **Zielfisch / Kategorie:** Barsch, Rapfen, Hecht, Schwarzbarsch / Popper (Topwater)
- **Verhalten:** Plopp + 40–110 ms Zwitschern je Ruck (0,8–1,8 m/s); stärkerer Ruck = längerer, lauterer Ton; Kammer flutet nicht (max. 1,13 von 1,45 ml).
- **Druck:** PETG, 2 liegende Hälften + 2 Augen, 0,12 mm, 3 Perimeter/20 % Gyroid, ohne Stützen; nur Haken/Sprengringe zugekauft, gedruckte Ösen ≈ 190 N.
- **Markt-Check:** Popper mit Rasselkammern/Resonanzkammer bekannt, angeblasene Pfeife nicht gefunden (Einzelsuche, kein FTO).
- **Offene Punkte:** Luftschall dringt kaum ins Wasser (Hydrofon-Test); Schneidengüte druckerabhängig; Spritzwasser im Fenster.
- **Dateien:** `lures/057-zwitscherpopper/`

## 2026-12-12 – Köder 056: Wechselfeder

- **Kernidee:** Ein Vertikal-Pilker als Wilberforce-Pendel: zwei gleiche Dreiflügel-Körper, verbunden durch eine gedruckte dreigängige PETG-Steilfeder (Helixwinkel 50°), die Dehnung und Verdrehung koppelt. Abgestimmt über Stahlkugeln in den Flügeln wandert die Energie nach einem Rutenhub zwischen Wippen und Gegendrehen hin und her.
- **Zielfisch / Kategorie:** Dorsch, Zander, Barsch, Seelachs – Vertikalköder / Pilker (Boot, Eis)
- **Verhalten (Simulation):** Hub 5,4 Hz, Kopplungsgrad 0,16. Nach 15 mm Anheben: Drehung ±86° nach 0,33 s, dann Wechsel im ≈ 0,6-s-Takt, sichtbar 3–5 s. Verstimmt (+3 mm Kugelradius) bleibt meist nur das Wippen.
- **Druck:** 2 Körper (PLA 100 %, mit 15 g Stahlschrot + 3 Kugeln Ø8 je Körper), Feder PETG stehend ohne Stützen, Distanzringe; Sicherungsvorfach im Federinneren trägt die Fischlast. ≈ 62 g. Haken am Sprengring an der Rumpföse, Einzel-/Assist-Haken-Option.
- **Markt-Check:** Federn in Ködern nur als Vibrator (US4380132) oder Kreisschwimm-Antrieb (US5065542); Wilberforce-Kopplung als Köderaktion nicht gefunden. Verworfen: Aufzieh-/Gummimotor-Insekt (US6050022, US2468877).
- **Offene Punkte:** Druckqualität, Kriechen und Ermüdung der Feder; Dämpfung im Wasser; Schnur- und Bootsbewegung; Wirkung auf Fische.
- **Dateien:** `lures/056-wechselfeder/`

## 2026-12-12 – Köder 055: Leuchtsehne

- **Kernidee:** Ein zweiteiliger Swimbait, dessen Gelenk links und rechts von je einer Silikonsehne mit mechanolumineszentem ZnS:Cu-Leuchtstoff überspannt wird. Jeder Schwanzschlag dehnt die äußere Sehne um 15–30 %, und sie blitzt grün auf. Selbstleuchten aus der eigenen Bewegung, ohne Batterie und ohne Aufladen.
- **Zielfisch / Kategorie:** Zander, Barsch, Hecht, Meerforelle/Wolfsbarsch nachts – Swimbait (zweiteilig)
- **Verhalten:** 4–6 Blitze/s abwechselnd links/rechts bei 2–3 Hz Schwanzschlag, in Pausen dunkel. Sehnen aus Shore 00-30…00-50 bremsen den Schwanz kaum (0,55 mNm bei 25° gegenüber 0,8–5 mNm Strömungsmoment).
- **Druck:** 4 Körperhälften (PLA 40 %, dunkel) + Gießform für die Sehnen; Platin-Silikon + 30–50 % ZnS:Cu-EL-Phosphor; Drahtösen-Gelenk aus 0,8-Edelstahl. ≈ 18 g, steigt langsam (geschätzt). Haken am Sprengring an zwei Bauchösen, Einzelhaken-Option.
- **Markt-Check:** Leuchtköder nur nachleuchtend (US5490344) oder chemisch (US4638584); ZnS:Cu-Dehnungsleuchten nur in Forschung/Sensorik (US11047750). Verworfen: Brausetabletten-Kammer (US2910800, US4044490), Glitzer-Flüssigkeitskammer (US5044110, US11930796).
- **Offene Punkte:** Tatsächliche Helligkeit in weichem Silikon; Leuchtschwelle; Pulverqualität; Haltbarkeit der Sehnen; Wirkung auf Fische.
- **Dateien:** `lures/055-leuchtsehne/`

## 2026-12-12 – Köder 054: Resonanzrassel

- **Kernidee:** Eine Rassel als abgestimmter Resonator: Zwei Stahlkugeln rollen in quer liegenden Kreisbahnen (rollende Pendel). Sie schlagen nur an die Bahnenden, wenn die Wobbelfrequenz des Köders ihre Eigenfrequenz trifft. Der Klang wird so zur Funktion des Einholtempos.
- **Zielfisch / Kategorie:** Barsch, Schwarzbarsch, Zander, Hecht – Crankbait (Floating Diver)
- **Verhalten (Simulation):** Still unter 0,55 m/s, dumpfes Klopfen (Ø8) bei 0,6–0,85 m/s, still bei 0,9–1,0 m/s, helles Klopfen (Ø6) bei 1,0–1,25 m/s, darüber still. Fenster über `U_A`/`U_B` einstellbar; Annahme 6 Hz Wobbeln je m/s.
- **Druck:** 2 Körperhälften (PLA 35 %) mit Bahnen als Halbrinnen, ohne Stützen; Stahlkugeln Ø8/Ø6, 0,8-Edelstahldraht. ≈ 25 g, schwimmt (≈ +5 g, geschätzt). Haken am Sprengring an zwei Bauchösen, Einzelhaken-Option.
- **Markt-Check:** Rasselpatente wollen Klappern bei jedem Tempo (US7827730, US8601737, US6155000); kein tempoabgestimmter Resonator gefunden. Verworfen: Thermostat-Köder (US3974590, US3796000), Lochsirene (US4135323), Venturi-Blasen (US5915945), galvanisches Feld (US7240453), Gleitring-Öse (US5119581).
- **Offene Punkte:** Wobbelfrequenz pro Druck messen; Einfluss von Seitenschwanken und Tilgereffekt; Wirkung auf Fische.
- **Dateien:** `lures/054-resonanzrassel/`

## 2026-12-12 – Köder 053: Tastfisch

- **Kernidee:** Ein Crankbait mit mechanischem Ausweichreflex: Zwei Fühler an der Nase sitzen auf einem Drehbügel, eine gekreuzte Schubstange stellt ein Heckruder. Berührt der linke Fühler ein Hindernis, bricht der Köder nach rechts weg, und umgekehrt. Ohne Kontakt zentriert die Anströmung das Ruder (keine Feder).
- **Zielfisch / Kategorie:** Barsch, Schwarzbarsch, Hecht, Döbel – Crankbait (Floating Diver)
- **Verhalten:** Tastkraft ≈ 8 mN. Bei 0,4 s Kontakt Ausweichen ≈ 3,7 / 5,4 / 7,8 cm bei 0,5 / 0,8 / 1,2 m/s, Gieren ≈ 13°. Ein kurzer Ausbrecher, kein Umfahren.
- **Druck:** 2 Körperhälften (PLA 50 %) mit Tauchschaufel und geschlossener Auftriebskammer, Fühlerbügel, Heckruder; 0,8-Edelstahldraht, Fühler aus Federstahl/Mono, Filamentstifte. ≈ 17 g, schwimmt (≈ +7 g, geschätzt). Haken am Sprengring an zwei Bauchösen, Einzelhaken-Option.
- **Markt-Check:** Krautschutz-Bügel (US2921400, US5379544, US2539605, US4819365) und Deko-Barteln (D654980, US1893686, US2817921) steuern nichts; keine Berührungs-Lenkung gefunden. Verworfen: Kreisel-Präzession, Propeller-Laufbeine (US3791064, US6000165), Schwungrad (US6631581), Plastron, Metronom-Hemmung.
- **Offene Punkte:** Strömungsmodell grob; Rollen durch das hoch sitzende Ruder; Rückstellung bei sehr langsamer Führung; Kraut im Bügelraum; Wirkung auf Fische.
- **Dateien:** `lures/053-tastfisch/`

## 2026-12-12 – Köder 052: Tiefenchamäleon

- **Kernidee:** Ein Tieftauch-Crankbait mit mechanischer, druckgesteuerter Farbblende: Eine verschlossene 5-ml-Spritze ist eine Luftfeder; der Wasserdruck schiebt den Stopfen hinein und die Kolbenstange einen Farbschieber hinter den Kiemenfenstern von Zone A (Rot) zu Zone B (Chartreuse). Beim Aufsteigen kommt das Rot zurück.
- **Zielfisch / Kategorie:** Zander, Barsch, Schwarzbarsch, Hecht – Crankbait (Floating Diver)
- **Verhalten:** Kolbenweg (L0 24 mm) 2,1 mm bei 1 m, 5,4 mm bei 3 m → voll Chartreuse ab ≈ 2,8 m; mit L0 32/18 mm ab ≈ 2/4 m. Hysterese ≈ ±0,3 m durch Stopfenreibung. Begründung: Rot ist im klaren See bei 6 m auf ≈ 12 % gefallen, Gelbgrün noch bei ≈ 65 %.
- **Druck:** 2 Körperhälften (PLA 50 %) mit angeformter Tauchschaufel, Farbschieber (zweifarbig oder bemalt); Einwegspritze 5 ml + Luer-Kappe. ≈ 23 g, schwimmt (≈ +5 g). Haken am Sprengring an Bauchöse und Heckauge, Einzelhaken-Option.
- **Markt-Check:** Druck-/temperaturfühlende Farbflüssigkeit (US4676020), Thermochromie (US4835899) und Flüssigkristall (US4787167) – kein mechanischer, einstellbarer Tiefenschieber gefunden. Verworfen: Sanduhr-Gewicht (US12185703), kartesischer Taucher (US4630389), Fluoreszenz-Lichtsammler (US4700504), Klappflügel (US2760294), Magnetpendel (US3196574), Kurbel-Gliederkörper (US4055018).
- **Offene Punkte:** Stopfenreibung/Hysterese, Luftdichtheit, Schwimm- und Lauflage nur geschätzt, Wirkung auf Fische.
- **Dateien:** `lures/052-tiefenchamaeleon/`

## 2026-12-12 – Köder 051: Leierkasten

- **Kernidee:** Mechanisch programmierbarer Köder wie eine Drehorgel: Ein Heckpropeller dreht eine Welle, deren Daumen ein Zählrad je Umdrehung um einen Zahn weiterrückt. Darunter eine Stiftwalze mit 2 Spuren × 12 Plätzen, in die der Angler Filamentstücke als „Noten“ steckt – Spur A zupft die linke, Spur B die rechte TPU-Brustflosse.
- **Zielfisch / Kategorie:** Barsch, Schwarzbarsch, Zander, Forelle – Slow-Sinking-Propbait / Swimbait
- **Verhalten:** Ab ≈ 0,45 m/s spielt er das gesteckte Muster, 5–11 Noten/s, Programm 2,2 s (0,5 m/s) bis 1,1 s (1 m/s), Flosse ≈ 14° je Note. Beispiele: „Standard“, „Flucht“, „Wechsel“, „Lahm“. Umprogrammieren am Wasser über die Bodenklappe in einer Minute.
- **Druck:** Körper 2 Hälften (PLA 50 %), Walze/Klappe/Daumen/Propeller als Kleinteile, Flossen TPU 95A; Edelstahlwelle Ø1,5, 2× Wolfram Ø6. ≈ 32 g, sinkt langsam. Haken am Sprengring an zwei Bauchösen (Einzelhaken möglich).
- **Markt-Check:** Propeller-Kurbel-/Nockenantriebe spielen feste Muster (US3791064, US2737748, US6622419); programmierbar nur elektronisch (US6807766). Verworfen: Krebs-Laufbeine (US3791064), Schwungrad-Nachlauf (US6631581, US3035367), Kreisel-Seitensprung (Moment zu klein).
- **Offene Punkte:** Zählrad ohne Rastfeder, reale Propellerleistung/Einsatzschwelle, Verschleiß Daumen/Zähne, Sand in der Kammer, Laufstabilität.
- **Dateien:** `lures/051-leierkasten/`

## 2026-12-12 – Köder 050: Widder

- **Kernidee:** Ein Wakebait mit eingebautem hydraulischem Widder (Stoßheber). Der Staudruck am Kinn beschleunigt Wasser in einem 76-mm-Treibrohr. Ab einer Grenzgeschwindigkeit reißt die Strömung eine Glaskugel gegen ihren Sitz, und das Stoßventil schlägt zu. Der Wasserschlag drückt über ein Entenschnabelventil Wasser in einen Windkessel, der Rückprall öffnet das Ventil wieder. Eine Dosiernadel im Rücken spritzt aus dem Windkessel eine feine Fontäne.
- **Zielfisch / Kategorie:** Rapfen, Barsch, Schwarzbarsch, Hecht, Döbel – Wakebait / Oberfläche
- **Verhalten:** Modell: Mit Glaskugel läuft der Widder ab ≈ 0,5 m/s und klopft 3 bis 15 Mal pro Sekunde. Die Fontäne steigt 4–19 cm hoch, der Windkessel erreicht bis 2,4 kPa. Mit einer Keramik- oder Stahlkugel liegt das Einsatztempo bei 0,6 bzw. 1,1 m/s. Langsam geführt ist er ein stiller Wakebait.
- **Druck:** Zwei Hälften mit 15 % Infill, schwimmt (≈ 19 g, Nase 4,5° hoch, Düse über Wasser). Dazu 3× Wolfram Ø6 als Trimm, Glaskugel Ø5, Mini-Entenschnabel und Dosiernadel 21G. Haken am Sprengring an der Bauch- und Heckauge, Einzelhaken-Option am Heck.
- **Markt-Check:** Bekannt sind durchströmte Klangköder (US4098017), Kugelschwingung in einer Bohrung (US4453335), Ventil-Hohlköder auf Zug (US5265368) und Spritz-Popper mit Schaufel (US8020338). Einen Wasserschlag-Widder mit Windkessel habe ich nicht gefunden.
- **Offene Punkte:** Zuverlässigkeit des Rückpralls im gedruckten Rohr, Schwimmlage je nach Infill, Luftverlust im Windkessel, verstopfte Düse.
- **Dateien:** `lures/050-widder/`

## 2026-12-12 – Köder 049: Spieluhr

- **Kernidee:** Ein Stickbait, den der Wurf aufzieht. Die Trägheit eines Wolfram-Schlittens schiebt beim Wurf eine 1-ml-Spritze zusammen und spannt eine Feder. Das Silikonöl strömt dabei schnell über ein Entenschnabelventil in eine Ausgleichsspritze. Zurück kann es nur durch eine 7,2-mm-Dosiernadel. Das ergibt ein hydraulisches Uhrwerk ohne Batterie.
- **Zielfisch / Kategorie:** Barsch, Zander, Schwarzbarsch, Forelle – sinkender Stickbait / Dead-Stick
- **Verhalten:** Simulation: Ab ≈ 14 g Wurfbeschleunigung zieht er auf, ab ≈ 24 g voll. Danach läuft der Schlitten in ≈ 53 s (25G, 100 cSt, 20 °C) wieder vor. Ein Sägezahnkamm zupft dabei 24-mal abwechselnd die linke und rechte Brustflosse. Die Laufzeit stellt man über Kanüle und Öl ein (10 s … 3 min). Ein scharfer Rutenschlag zieht neu auf.
- **Druck:** Körper in 2 Hälften (PLA 75 %), Schlitten in 2 Hälften mit 3× Wolfram Ø6, Ventilblock und Flossen aus PETG. Dazu 2 Einwegspritzen, Mini-Entenschnabel, Dosiernadel und Druckfeder. ≈ 32 g, sinkt. Haken am Sprengring an der Bauchöse, Einzelhaken-Option am Heck.
- **Markt-Check:** Wurf-Trägheit mit Feder gibt es nur zur Wurfweite (US11785927), ohne Zeitglied. Federwerk-Köder werden per Hand oder über die Schnur aufgezogen (US5035075, US4674223, US6631581). Ein wurfgespanntes, öl-verzögertes Flossenwerk habe ich nicht gefunden.
- **Offene Punkte:** reale Wurfbeschleunigung, Streuung der Stopfenreibung, Öldichtheit, Zupfkraft des Kamms, Sand im gefluteten Kanal.
- **Dateien:** `lures/049-spieluhr/`

## 2026-12-12 – Köder 048: Tiefenknacker

- **Kernidee:** Vertikaljig mit zwei hydrostatischen Knackkapseln. Der Wasserdruck drückt über Gummimembran und Druckteller eine handelsübliche Metall-Schnappscheibe (Tastdome Ø12) gegen eine Luftkammer durch. Der Köder klickt genau beim Durchqueren einer Tiefenschwelle, mit Hysterese ab- und aufwärts. Tellerfläche und Scheibenkraft legen die Tiefe fest.
- **Zielfisch / Kategorie:** Zander, Barsch, Dorsch – Vertikaljig / Pilker
- **Verhalten:** Mit 250-gf-Scheiben: Klack beim Absinken bei ≈ 1,9 m (Rücken, A = 133 mm²) und ≈ 4,5 m (Bauch, A = 55 mm²), beim Aufsteigen bei ≈ 2,3 m und ≈ 0,9 m. Mit 160–450 gf ergibt sich der Bereich 1,2–8,2 m.
- **Druck:** Körper in 2 Hälften mit 100 % Infill (luftdicht verkleben), Teller und Rahmen als Kleinteile, 2× Wolfram Ø6, ≈ 22,9 g, sinkt. Haken am Sprengring an der Schwanzöse.
- **Markt-Check:** Keinen Schnappscheiben- oder Tiefenschalter-Köder gefunden (nur Kugel-Klangkammern US4744169, Luftkammern US5355613). Verworfen: Doppelpendel-Chaos (eigene Simulation: nur schmales Fenster), Dynamo-LED (US4114305), Schnorchel-Venturi (US5915945).
- **Offene Punkte:** Auslösedruck eichen, Dichtheit über die Zeit, Alterung der Membran, Hörweite des Klicks.
- **Dateien:** `lures/048-tiefenknacker/`

## 2026-12-12 – Köder 047: Ringelwurm

- **Kernidee:** Ein flacher Egel aus 8 print-in-place Schnapp-Zellen (vorgekrümmte PETG-Doppelbalken, Q = 1,8). Die Zellen sind monostabil mit Hysterese, die Schnappkräfte steigen vom Kopf zum Schwanz (0,25 → 0,37 N). Ein Twitch löst eine Klick-Salve aus, die als Streckwelle vom Kopf zum Schwanz läuft. Beim Stopp ziehen sich die Ringe wieder zusammen.
- **Zielfisch / Kategorie:** Barsch, Zander, Forelle – Jig-Trailer / Twitchbait
- **Verhalten:** Simulation: Twitch 1,2 m/s streckt 2 Ringe (4 Klicks), 1,6 m/s alle 8 Ringe (18 Klicks, Welle in ≈ 30 ms). Bei langsamem Einholen klickt nichts. Die Twitch-Stärke wählt die Wellenlänge.
- **Druck:** Band flach aus PETG mit 0,2 mm Schicht (Balken 0,4 mm als eine Bahn), Saugnapf, Kopf in 2 Hälften (PLA) mit Wolfram Ø6. ≈ 7,6 g, sinkt. Einzelhaken am Sprengring an der Bauchöse, keine Last auf dem Band.
- **Markt-Check:** Zugwürmer gibt es nur stetig ohne Schnappen (US4890412). Bistabile Peristaltik gibt es nur in der Robotik (arXiv 1906.04091).
- **Offene Punkte:** Druckbarkeit und Haltbarkeit der 0,4-mm-Balken, reale Schnappkräfte, Klick-Lautstärke, Laufstabilität.
- **Dateien:** `lures/047-ringelwurm/`

## 2026-12-12 – Köder 046: Specht

- **Kernidee:** Klopfspecht-Prinzip als Köder: Eine Hülse mit Spiel läuft auf der straffen Hauptschnur und trägt über eine Federstahl-Spiralfeder einen Wolfram-Fisch. Die Hülse klemmt und gleitet abwechselnd, ein selbsterregter Grenzzyklus. Der Köder pickt sich so ohne Rutenarbeit an der Schnur zum Grund, und die Kinnöse klopft bei jedem Zyklus an die Hülse.
- **Zielfisch / Kategorie:** Barsch, Zander, Dorsch, Eisangeln – Vertikalköder / Schnurläufer
- **Verhalten:** Simulation (Dämpfung ×1 bis ×3): 3–6 Klopfer/s, 11–25 cm/s Abstieg in ruckartigen Schritten. Rig: Hauptschnur → Specht → Stopper → Wirbel → Grundgewicht ≥ 30 g (bleifrei).
- **Druck:** Hülse stehend mit 100 % Infill, Körper in 2 Hälften ohne Stützen. Edelstahlröhrchen 1,5×0,25, Feder 0,5 mm (4 Windungen, k ≈ 0,0144 Nm/rad, 170 MPa), 2× Wolfram Ø6, ≈ 7,1 g. Einzelhaken am Sprengring, Geflecht-Sicherungsschlaufe.
- **Markt-Check:** Den Klopfspecht gibt es nur als Spielzeug und Physik-Demo. Schnurgleiter wie Slide Diver und US7980022 sind passiv. Verworfen: Luftzellen (US4197667), Druck-Tauchschaufel (US9738361), Segnerrad (US3728811), Thermokline-Wachs (US3974590), Galvanik (US7240453).
- **Offene Punkte:** Läuft der Zyklus im Wasser selbsttätig? Reibwert Röhrchen/Schnur, geflochtene Schnur, Hörweite des Klopfens.
- **Dateien:** `lures/046-specht/`

## 2026-12-12 – Köder 045: Schuppenfahne

- **Kernidee:** Jigkopf mit Kettenhemd-Fahne statt Gummischwanz: 37 Glieder in einem Stück print-in-place gedruckt. Die Fahne hat keine Biegesteifigkeit, flattert deshalb schon bei ca. 0,1 m/s und im Absinken; die Schuppen kippen, blitzen und klicken einzeln.
- **Zielfisch / Kategorie:** Barsch, Zander, Forelle – Jig / Trailer
- **Verhalten:** Sinkt mit +2,1 g netto (≈7,6 g gesamt, 86 mm), Fahne wimpelt wie Stoff, chaotisches Einzelblitzen.
- **Druck:** Fahne flach mit 0,2 mm Schicht und 100 % Infill (Spalt 0,40 mm), Kopf in 2 Hälften ohne Stützen. Wolfram Ø5, Stinger-Vorfach mit Einzelhaken am Sprengring.
- **Markt-Check:** Print-in-place-Kettenhemd gibt es nur als Stoff oder Schmuck (MakerWorld, All3DP, Instructables), als Köder nicht. Verworfen: Nockenwalze (US6622419), Tiefenanzeige (US5191719), Sprungköder (US6966141).
- **Offene Punkte:** Spiel `c` an den Drucker anpassen, Bissfestigkeit der Glieder, Strömungskanal-Test.
- **Dateien:** `lures/045-schuppenfahne/`

## 2026-12-12 – Köder 044: Jojo
- **Kernidee:** Ein Vertikalköder nach dem Jojo-Prinzip: Das 25-cm-Vorfach ist auf eine Nabe zwischen zwei Scheiben mit Wolfram im Rand gewickelt. Der Fall wird zur Drehung (≈23 U/s), am Fadenende kehrt er um und klettert von selbst wieder hoch.
- **Zielfisch / Kategorie:** Barsch, Zander, Forelle (Eis), Dorsch · Vertikal-/Eisköder, Ø24 mm, ≈15 g.
- **Verhalten:** Gebremster, flimmernder Fall (25 cm in 0,76 s), Rücksprung 6,6 cm, ausklingendes Hüpfen; mit Rutenzupfern im Takt tanzt er dauerhaft auf und ab, Drehrichtung wechselt je Zyklus.
- **Druck:** 2 × dieselbe Scheibe, ohne Stützen; 16 × Wolfram Ø4, Edelstahlstift Ø2, Drahtbügel mit Haken (dreht nicht mit).
- **Markt-Check:** „Yo-yo“ nur als Jigging-Technik oder Handrolle; drehende Fallköder nutzen Blätter. Kein Köder, der sich selbst an seinem Vorfach ab- und aufwickelt. Verworfen: Langusten-Schnarre (Reibegeräusch-Köder existieren).
- **Offene Punkte:** Drehreibung gedruckter Oberflächen; Vorfach in Strömung; Verfangen im Bügel prüfen.
- **Dateien:** [lures/044-jojo](lures/044-jojo/) (SCAD, STL, Simulation `jojo_sim.py` + Diagramm)

## 2026-12-12 – Köder 043: Meeresleuchten
- **Kernidee:** Ein Glasfläschchen mit lebender Pyrocystis-Kultur (Meeresleuchten) sitzt in einem gefensterten Körper. Die Zellen blitzen nur bei Scherung; jeder Twitch wirft eine Glasperle durchs Fläschchen, und der Köder leuchtet blau auf. Tagsüber laden die Algen per Photosynthese wieder auf.
- **Zielfisch / Kategorie:** Wolfsbarsch, Makrele, Hornhecht, Dorsch (nachts) · Nacht-Twitchbait fürs Meer, 84 mm, ≈18 g.
- **Verhalten:** In der Pause dunkel, jeder Ruck ein Lichtblitz wie bei einem Fischchen, das durch leuchtendes Plankton flieht („Einbrecher-Alarm“). Langsam sinkend (75 % Füllung) oder schwimmend (60 %).
- **Druck:** 2 Körper- und 2 Schwanzhälften ohne Stützen; Fläschchen von hinten in den Tunnel, Schwanzstopfen mit Querstift; kein Wolfram nötig.
- **Markt-Check:** Leuchtköder nur mit Knicklicht, Phosphoreszenz, Elektronik oder Blitz-Simulator (US4697374); kein Köder mit lebender Kultur. Verworfen: Sanduhr-Trimm (US4257182), Gummimotor vom Propeller (US6631581), Twitch-Lenkung (US6122854).
- **Offene Punkte:** Helligkeit unter Wasser messen; Glasbruch (Kryoröhrchen als Alternative); Tagesrhythmus und Temperatur der Kultur.
- **Dateien:** [lures/043-meeresleuchten](lures/043-meeresleuchten/) (SCAD, 4 STLs, Vorschau, Schnitt)

## 2026-12-12 – Köder 042: Tragflügler
- **Kernidee:** Ein oberflächendurchstoßender V-Tragflügel unter dem Vorderbauch hebt den Köder ab ≈0,75 m/s ganz aus dem Wasser („foilen“). Steigt er, tauchen die Flügelspitzen aus, und die Flughöhe regelt sich selbst.
- **Zielfisch / Kategorie:** Rapfen, Wolfsbarsch, Hecht, Schwarzbarsch · Oberflächenköder, 76 mm, ≈7,7 g.
- **Verhalten:** Langsam ein ruhiger Wake-Bait; schnell rennt der Körper über dem Wasser (Bauch 5–10 mm frei), nur Steg und Flügel zischen durch die Oberfläche. Beim Stopp setzt er auf.
- **Druck:** 2 Hälften ohne Stützen, Flügel und Stege massiv, Brim empfohlen; gerader Durchgangsdraht, Stahl Ø5, Drilling hinten.
- **Markt-Check:** Tragflügel-Köder nur als getauchter Schleppköder (US11751551). Skitter- und Wake-Baits gleiten auf dem Rumpf (Rapala Flash-X Skitter, 6th Sense Speed Wake, Sebile Flat Belly Walker). Kein Köder, der auf einem Flügel abhebt. Verworfen: Kreisel-Köder (Effekt zu klein), Wilberforce-Pendel (zu nah an 041), Bodeneffekt-Gleiter.
- **Offene Punkte:** c_A bei kleiner Reynoldszahl (Abheben 0,65–1 m/s); Nickdynamik beim Abheben; Verhalten im Wellengang.
- **Dateien:** [lures/042-tragfluegler](lures/042-tragfluegler/) (SCAD, 2 STLs, Vorschau, Schnitt)

## 2026-12-12 – Köder 041: Drehzug
- **Kernidee:** Kopf und Schwanz sind durch ein **Zug-Dreh-Gelenk** aus TPU verbunden: sechs schräge Stäbe als Hyperboloid-Korb. Zug richtet die Stäbe auf und verdreht dabei die Scheiben. Jeder Ruck rollt den Schwanz um ≈20–50° (0,3 N → 30°), in der Pause dreht er zurück.
- **Zielfisch / Kategorie:** Barsch, Forelle, Rapfen, Zander · sinkender Twitchbait, zweiteilig, 80 mm, ≈10 g.
- **Verhalten:** Beim Kurbeln ruhig und gerade (1–4°). Bei jedem Twitch blitzt nur das Hinterteil zur Seite, und zwar umso weiter, je härter der Ruck ist.
- **Druck:** 4 PLA-Hälften ohne Stützen und ein TPU-95A-Gelenk stehend (obere Scheibe als Brücke). Durchgangsdraht mit 1,6-mm-Anschlag an der Schwanzöse, die Fischlast geht nie über das TPU.
- **Markt-Check:** Nur durch Strömung verdrehte oder fest verdrehte Schwänze (US7168203, US8782945) und Zug-Biegung bzw. -Knick (US10206381, US6546663). Keine Zug-Dreh-Kopplung gefunden. Verworfen: Knick-Rücken (US5456039), Wasser-Sirene (US6427375), Fin-Ray-Schwanz (Effekt im Modell zu schwach).
- **Offene Punkte:** Twitch-Zug im Becken verifizieren; TPU-Kriechen; Brückenqualität der oberen Gelenkscheibe.
- **Dateien:** [lures/041-drehzug](lures/041-drehzug/) (SCAD, 5 STLs, Kennlinie, Simulation)

## 2026-12-12 – Köder 040: Schluckreflex
- **Kernidee:** Ein mechanischer Druck-Hochpass im Kopf: Luftpolster + Kapillare (Dosiernadel, τ ≈ 90 ms) gleichen langsame Druckänderungen aus. Nur der schnelle Unterdruck beim Saugschnappen öffnet ein Entenschnabelventil und spritzt Lockstoff direkt ins Maul.
- **Zielfisch / Kategorie:** Barsch, Schwarzbarsch, Döbel, Forelle, Zander / Twitchbait, nahezu schwebend
- **Verhalten:** Beim Führen, Twitchen, Absinken und Jiggen bleibt das Ventil zu (≤0,9 kPa gegenüber ≈2 kPa Öffnungsdruck). Beim Biss werden ≈0,02–0,12 ml Lockstoff abgegeben.
- **Druck:** 2 Hälften ohne Stützen (+ optional TPU-Ventil), Dosiernadel 22G, Mini-Entenschnabelventil, 2× Wolfram Ø4, ≈13 g, 75 mm
- **Markt-Check:** Duftköder geben passiv, per Anströmung oder per Angler-Ruck ab (US5155947, US5321906, US6412214). Eine Auslösung durch das Einsaugen des Fisches fand ich nicht. Verworfen: Druck-Tiefenregler (US3973350), Brausetabletten-Pulser (US4038773), Kugelkaskade (zu schwach), Lichtleiter-Auge (US7520085).
- **Offene Punkte:** Echter Ventil-Öffnungsdruck und Saugdrücke der Zielarten, kleiner Stoß beim Aufschlag, Kapillare sauber halten
- **Dateien:** [lures/040-schluckreflex](lures/040-schluckreflex/)

## 2026-12-12 – Köder 039: Wechseltaucher
- **Kernidee:** Kugelschreiber-Mechanik im Jerkbait: Ein Wolfram-Schlitten schießt bei jedem Twitch nach hinten. Ein Drahtfühler in einer Herzkurve lässt ihn abwechselnd hinten einrasten und wieder frei. Ein mechanisches T-Flipflop für den Schwerpunkt.
- **Zielfisch / Kategorie:** Barsch, Hecht, Zander, Forelle, Rapfen / Jerkbait mit Tauchschaufel, langsam sinkend (tarierbar)
- **Verhalten:** Pausenlage wechselt bei jedem kräftigen Twitch zwischen kopfunter (≈ +32°) und kopfhoch (≈ −20°). Schwache Zupfer schalten nicht. Herzkurve per 2D-Simulation geprüft (H-V-H-V…, robust bei ±0,4 mm Anschlagtoleranz).
- **Druck:** 4 Teile ohne Stützen (2 Hälften, Schlitten, Lippe), 2× Wolfram Ø5, Stahl Ø6, weiche Feder Ø4,5, Fühlerdraht Ø0,8, ≈14–15 g, 88 mm
- **Markt-Check:** Bewegliche Ködergewichte gibt es nur für den Weitwurf (US6609326, US6718684, US5992084) oder motorisch (US9700029). Eine Push-Push-Raste nur im Rutenzubehör (US4177594).
- **Offene Punkte:** Reibung im nassen Kanal, Zustand nach dem Wurf zufällig, feine Kurvenkanten (0,25-mm-Düse empfohlen)
- **Dateien:** [lures/039-wechseltaucher](lures/039-wechseltaucher/)

## 2026-12-12 – Köder 038: Wirbelringkanone
- **Kernidee:** Eine Trägheitskugel in einer geneigten Bohrung drückt bei jedem Ruck Wasser durch eine scharfkantige Heckdüse. Hub und Düse sind auf L/D ≈ 3,9 ausgelegt (Formationszahl ≈ 4), sodass pro Ruck genau ein kompakter Wirbelring nach hinten läuft, als Druckpuls für Nachläufer.
- **Zielfisch / Kategorie:** Hecht, Barsch, Zander, Rapfen, Wolfsbarsch / Twitchbait, langsam sinkend
- **Verhalten:** Ausbruch, Klick, Ring; in der Pause rollt die Kugel durch 10° Neigung zurück (zweiter Klick) und saugt die Kammer wirbelarm voll. Strahl ≈1,8 m/s (Stahl) bzw. ≈3 m/s (Wolfram).
- **Druck:** 2 Hälften ohne Stützen, 40 % Gyroid, Kugel Ø10 (Stahl/Wolfram), 2× Wolfram Ø5, ≈17 g, 85 mm
- **Markt-Check:** Keinen Köder mit Wirbelringen gefunden. Ködereigene Kolben pumpen nur für Farbeffekte (US4676020), Wirbelringkanonen gibt es nur aktiv außerhalb des Angelns (US8556674).
- **Offene Punkte:** Ringreichweite per Farbtest messen, Rückstellzeit bei schnellen Twitches
- **Dateien:** [lures/038-wirbelringkanone](lures/038-wirbelringkanone/)

## 2026-12-12 – Köder 037: Schrittmacher
- **Kernidee:** Ein Malteserkreuzgetriebe im Köder: Der Frontpropeller dreht gleichmäßig, die Schwanzflosse schnappt in 90°-Schritten (aufrecht ↔ flach) mit verriegelter Pause dazwischen. Stop-and-Go ohne Rutenarbeit.
- **Zielfisch / Kategorie:** Hecht, Zander, Barsch, Rapfen, Wolfsbarsch / Propeller-Swimbait mit Getriebe, sinkend
- **Verhalten:** ¾ Stillstand, ¼ Schnappen; ≈2 Schritte/s bei 0,25 m/s, ≈4/s bei 0,5 m/s, ≈8/s bei 1 m/s. Kinematik kollisionsfrei geprüft.
- **Druck:** 4 Teile ohne Stützen (2 Körperhälften, 2 Rotoren), Draht Ø1,2, 3× Wolfram Ø5, ≈28 g, 84 mm Körper
- **Markt-Check:** Propellerantriebe in Ködern erzeugen Rotation oder Hin-und-her-Bewegung (US3791064, US4819361). Ein Genfer Getriebe gibt es nur in einer Rolle (US6446895), nicht im Köder.
- **Offene Punkte:** Anlaufen bei sehr langsamem Einholen, Schmutz im offenen Getriebe, schlanker Rotor 1
- **Dateien:** [lures/037-schrittmacher](lures/037-schrittmacher/)

## 2026-12-12 – Köder 036: Blasenglocke
- **Kernidee:** Nach unten offene Luftglocke im Lipless-Vibe. Luft (Feder) und Wasser im Hals (Masse) bilden einen Blasen-/Helmholtz-Resonator, den eine Stahlkugel in der Luft anschlägt. Das gibt einen tiefen Gong-Ton direkt ins Wasser.
- **Zielfisch / Kategorie:** Barsch, Zander, Hecht, Döbel, Karpfenartige / Lipless-Vibe, sinkend
- **Verhalten:** Wackelt beim Zug. Jeder Zupfer klingt mit ≈53 Hz (Oberfläche), ≈69 Hz (3 m) bzw. ≈107 Hz (10 m); der Ton steigt mit der Tiefe.
- **Druck:** 2 Hälften ohne Stützen, PLA/PETG, 2× Wolfram Ø6, 1× Stahl Ø6, ≈20 g, 76 mm
- **Markt-Check:** Luft-Köder lassen Luft entweichen (US4197667, US2871609), Klangkammern sind geschlossen (US5497581, US4744169). Einen offenen, wassergekoppelten Blasenresonator fand ich nicht.
- **Offene Punkte:** Dämpfung bzw. Nachklingen per Hydrofon prüfen; kopfüber eingetaucht läuft die Glocke voll.
- **Dateien:** [lures/036-blasenglocke](lures/036-blasenglocke/)

## 2026-12-12 – Köder 035: Momentaufnahme

- **Kernidee:** Ein Gliederfisch nach dem Prinzip des Kamera-Gelenkarms. Die Schnur läuft durch die Mittelpunkte von vier Kugelgelenken bis zum Schwanzhaken. Ist sie locker, wird die Kette schlaff und faltet sich in der Pause zufällig. Zieht sie an, verriegeln alle Gelenke durch Reibung in genau dieser Pose. Da der Zug durch die Kugelmitten geht, richtet er die Kette nicht gerade. Jeder Ruck ergibt eine neue Krümmung und eine neue Fluchtrichtung.
- **Zielfisch / Kategorie:** Hecht, Barsch, Zander, Rapfen, Wolfsbarsch / Gliederköder, Jerkbait (Line-Thru)
- **Verhalten:** ≈11 g, 90 mm, schwimmt leicht auf (+0,35 g) und lässt sich mit Wolframpaste auf schwebend tarieren. Knickwinkel bis ±24° seitlich und ±19° senkrecht je Gelenk. Das Haltemoment beim Ruck (1–3 N) beträgt 1–10 N·mm.
- **Druck:** 4 Glieder stehend mit der Pfanne auf dem Bett, Kopf als Hälften, alles aus PLA, ohne Stützen. Die Kugeln für mehr Reibung mit Flüssiggummi einstreichen.
- **Markt-Check:** Gelenk- und Line-Thru-Köder (US 9,433,196, US 6,460,286, US 12,284,994) haben unter Zug freie Gelenke. US 2,845,743 nutzt Federschlaufen. Eine zugverriegelte Reibkette mit zufälliger Pose habe ich nicht gefunden. Verworfen wurde ein Körper, der sich unter Zug verdreht (US 3,054,209, US 5,121,567).
- **Offene Punkte:** Wie zufällig die Fluchtrichtungen im Wasser wirklich sind, ist ungetestet. Die Reibwerte nass hängen stark von der Oberfläche ab.
- **Dateien:** [lures/035-momentaufnahme](lures/035-momentaufnahme/)

## 2026-12-12 – Köder 034: Knallkrebs

- **Kernidee:** Ein Krebs-Jig mit einer Schnappschere nach dem Vorbild des Pistolenkrebses. Ein Magnet hält die Schere offen. Erst ein kräftiger Rutenruck (≈0,7 N) reißt sie los: Der Kolben am Finger schlägt in eine Pfanne, und ein Wasserstrahl schießt aus der Kinndüse („Plopp“). In der Pause öffnet eine TPU-Feder die Schere wieder bis zum Magneten.
- **Zielfisch / Kategorie:** Barsch, Schwarzbarsch, Wolfsbarsch, Dorade, Zander / Krebs-Jig, sinkend
- **Verhalten:** ≈14,3 g, sinkt mit −5,1 g und liegt fast waagerecht. Beim Einholen bleibt er still, jeder Ruck gibt einen Knall, und danach spannt er sich selbst neu. Kolben ≈2 m/s, Strahl bis ≈9 m/s (keine Kavitation).
- **Druck:** Hälften aus PLA, Finger aus PETG, Öffnerfeder aus TPU, ohne Stützen. Dazu 2 Magnete Ø3×2, ein Stahlstift Ø1,5 und Wolfram.
- **Markt-Check:** Clicker- und Klopfköder (Jitterbug Clicker, MagTap) sowie US 4,970,808 schlagen bzw. rasseln. Ein Plunger-Pfanne-Schnappmechanismus mit Magnetsperre ist mir bei Ködern nicht bekannt. Verworfen wurden Kurvenwerfer (Rollage instabil, Seitenläufer gibt es schon), Tilger (US 4,380,132), Klick-Kuppel (US 9,220,247), Bioelektrik (US 7,240,453) und Speichenrad (US 2,341,234).
- **Offene Punkte:** Die Lautstärke unter Wasser ist ungemessen, und die Magnetstärke streut je nach Hersteller. Der Fischzug läuft über den Achsstift, deshalb ist der Köder nicht für Hecht gedacht.
- **Dateien:** [lures/034-knallkrebs](lures/034-knallkrebs/)

## 2026-12-12 – Köder 033: Stimmzunge

- **Kernidee:** Ein Stick-Bait mit einer Durchschlagzunge wie in einer Mundharmonika. Der Staudruck am Maul treibt Wasser durch den Spalt einer Stimmplatte, und die PETG-Zunge schwingt selbsterregt durch den Schlitz. Es entsteht ein reiner Ton bei ≈150–300 Hz, im Hörbereich von Barsch, Hecht und Karpfenartigen. Die Tonhöhe wählt man über die Zungenlänge.
- **Zielfisch / Kategorie:** Barsch, Hecht, Zander, Döbel, Karpfenartige / Stick-Bait, Klangköder, sinkend
- **Verhalten:** ≈14 g, 69 mm, sinkt mit −2,8 g und liegt waagerecht. Der Ton läuft beim Einholen, solange Wasser durch das Maul strömt.
- **Druck:** Körperhälften aus PLA, Stimmplatte und Zunge aus PETG flach mit 0,1 mm Schicht, ohne Stützen. Drei Zungensätze (L 12/14/17 mm).
- **Markt-Check:** US 5,497,581 nutzt eine anschlagende Ratschenzunge, US 4,102,075 eine Resonanzkammer, US 5,177,891 und US 7,207,135 Elektronik. Einen Köder mit strömungsangeregter Durchschlagzunge habe ich nicht gefunden. Verworfen wurden ein Sanduhr-Köder (Verstopfen, verwandt mit US 4,630,389), ein Tragflügel-Köder (US 5,956,889, US 11,751,551) und ein Stoßheber-Klopfer.
- **Offene Punkte:** Ob die Zunge unter Wasser anspricht (Dämpfung) und ab welchem Tempo, ist nicht nachgewiesen. Notfalls eine dünnere Zunge und einen kleineren Ruhespalt nehmen. Die Lautstärke ist ungemessen.
- **Dateien:** [lures/033-stimmzunge](lures/033-stimmzunge/)

## 2026-12-12 – Köder 032: Galopper

- **Kernidee:** Ein Swimbait, dessen Schwanz durch Galoppieren schlägt, dieselbe Instabilität wie bei vereisten Hochspannungsseilen. Der Schwanz ist ein scharfkantiges Quadratprisma an einer Parallelfeder aus zwei TPU-Blättern und kann sich nur quer verschieben, nicht drehen. Ab ≈0,35 m/s schaukelt er sich selbst auf, und der Ausschlag wächst mit dem Tempo.
- **Zielfisch / Kategorie:** Barsch, Zander, Hecht, Rapfen, Wolfsbarsch / Swimbait, schwebend
- **Verhalten:** ≈13,8 g, schwebt, 84 mm. Langsam geführt läuft er ruhig, ab mittlerem Tempo setzt der Schwanzschlag ein (≈4,5 Hz, etwa ±5–10 mm), schnell gekurbelt wird er wild statt überzudrehen.
- **Druck:** Kopfhälften und Prisma aus PLA, Parallelfeder aus TPU 95A stehend gedruckt, ohne Stützen. Drei Blattdicken (0,45/0,5/0,6 mm) für verschiedene Einsatztempi.
- **Markt-Check:** Gummi- und Gelenkschwänze arbeiten über einen angestellten, drehenden Schwanz. US 3,218,750 ist ein allgemeines Feder-Masse-System. Galoppieren eines stumpfen Prismas an rein translatorischer Führung habe ich bei Ködern nicht gefunden. Belege: Parkinson & Smith 1964, Nemes et al. 2012 (JFM). Verworfen wurden Knopfkreisel (Physik), Kartesischer Taucher (US 5,355,613), Farbtrommel (US 2,884,732) und Rattleback.
- **Offene Punkte:** Der E-Modul von TPU streut, und TPU dämpft stärker als Stahlfedern. Das Einsatztempo muss im Wasser bestätigt werden.
- **Dateien:** [lures/032-galopper](lures/032-galopper/)

## 2026-12-12 – Köder 031: Würfelwobbler

- **Kernidee:** Ein schwimmender Crankbait mit Würfelkammer. Eine Kugel fällt nach jedem Wurf zufällig in eine von vier Taschen (vorn, hinten, links, rechts) und legt Trimm und Schlagseite für diesen Wurf fest. Der Köder läuft jedes Mal anders, gegen das Köder-Lernen von Räubern (Beukema 1970, Hecht).
- **Zielfisch / Kategorie:** Hecht, Barsch, Zander, Schwarzbarsch / Crankbait, schwimmend
- **Verhalten:** ≈17 g mit Wolframkugel, +1,3 g Auftrieb. Trimm −2,5° bis 17,6°, Schlagseite ±10°. Ein harter Jerk kann den Zustand wechseln.
- **Druck:** Zwei Hälften PLA/PETG mit 15–20 % Infill, Steckschaufel aus PETG, ohne Stützen. Dazu Kugel Ø6 (Wolfram empfohlen) und Durchzugsdraht.
- **Markt-Check:** Weight-Transfer-Systeme (Fenwick Frantic Action, Magnet-Kugel-Wobbler) schieben die Kugel immer in dieselbe Laufposition. US 2010/0000145 A1 lässt eine Kugel quer rollen, US 6,718,684 ist ein von Hand verstellbares Gewicht. Eine zufällige Auswahl eines stabilen Trimmzustands pro Wurf habe ich nicht gefunden.
- **Offene Punkte:** Die Taschen werden wohl nicht gleich oft getroffen, vermutlich gewinnt „vorn“. Das muss im Wasser ausgezählt und dann mit `hill`/`cx` ausgeglichen werden.
- **Dateien:** [lures/031-wuerfelwobbler](lures/031-wuerfelwobbler/)

## 2026-12-12 – Köder 030: Gleichtakt

- **Kernidee:** Ein Schwarm-Gespann für den Außenseiter-Effekt. Vier hakenlose Mini-Löffel hängen an einem frei hängenden Koppelsteg und laufen sich wie Huygens' Pendeluhren in einen gemeinsamen Takt ein. Der einzige Hakenköder ist ungekoppelt, stärker gekrümmt und läuft deshalb immer aus dem Takt. Räuber greifen nachweislich bevorzugt den Ausreißer an.
- **Zielfisch / Kategorie:** Barsch, Zander, Rapfen, Forelle, Makrele, Wolfsbarsch / Schwarm-Gespann
- **Verhalten:** ≈6,2 g plus Vorschaltblei, Gespann ≈180 mm, für 0,4–1 m/s. Nur ein Haken im ganzen System.
- **Druck:** Steg und 5 Löffel aus PETG, Löffel hochkant gedruckt, ohne Stützen.
- **Markt-Check:** Umbrella-Rigs haben ungekoppelte, regellose Teaser. Synchronisation als Gestaltungsmittel habe ich nicht gefunden. Belege: Landeau & Terborgh 1986, Ioannou et al. 2012 (Science). Verworfen wurden der Wurfenergie-Speicher (US 6,631,581), ein auxetischer Körper (schon 016) und der Tiefenschreiber (US 5,191,719).
- **Offene Punkte:** Ob und wie schnell die Löffel einlaufen, ist nicht berechnet und muss im Wasser getestet werden. Bei Bedarf die Stegmasse anpassen.
- **Dateien:** [lures/030-gleichtakt](lures/030-gleichtakt/)

## 2026-12-12 – Köder 029: Knackquappe

- **Kernidee:** Eine Kaulquappe, deren Schwanz ein vorgespannter, bistabiler TPU-Streifen in einem Klemmrahmen ist. Oberhalb einer kritischen Geschwindigkeit schnappt er in der Strömung von selbst periodisch von Seite zu Seite (strömungsinduziertes Durchschlagen, Kim et al. 2021). So entsteht Schlag-Pause-Schwimmen statt gleichmäßigen Wedelns.
- **Zielfisch / Kategorie:** Barsch, Hecht, Döbel, Forelle, Black Bass / Kaulquappe
- **Verhalten:** Langsam sinkend, ≈7,7 g, 82 mm. Die Schwelle liegt geschätzt bei 0,65 / 1,0 / 1,4 m/s, je nach Streifen (0,6 / 0,8 / 1,0 mm TPU).
- **Druck:** 2 PLA-Kopfhälften, ein PETG-Rahmen und 3 TPU-Streifen zum Wechseln, alles ohne Stützen.
- **Markt-Check:** Bistabile Schwänze gibt es nur motorgetrieben in der Robotik, das Durchschlagen nur in der Strömungsforschung. Verworfen wurde der Wirbelring-Köder: Ohne Pumpe ist er physikalisch nicht tragfähig, und schnurbetätigte Pumpen gibt es schon (US 4,267,658, US 7,788,841).
- **Offene Punkte:** Die Schwellen sind nur in der Größenordnung geschätzt. Schnappfrequenz und Dauerhaltbarkeit der TPU-Streifen müssen im Wasser gemessen werden.
- **Dateien:** [lures/029-knackquappe](lures/029-knackquappe/)

## 2026-12-12 – Köder 028: Biegeblinker

- **Kernidee:** Ein Blinker mit steifem Vorderteil und dünner, vorgekrümmter Biegezunge. Der Staudruck streckt die Zunge mit zunehmendem Tempo (∝ v²): Langsam taumelt er weit, schnell flacht er sich selbst ab und überdreht nicht.
- **Zielfisch / Kategorie:** Forelle, Barsch, Rapfen, Meerforelle, Hecht beim Schleppen / Blinker-Hybrid
- **Verhalten:** Sinkend, ≈6,6 g (Stahlstift) bzw. ≈10 g (Wolfram), 67 mm. Die Zunge ist bei 2 m/s zu ≈75 % gestreckt (0,45er) und flattert erst über ≈3 m/s.
- **Druck:** Ein Teil aus PETG, hochkant gedruckt, die Zunge als einzelne Wandbahn. Zwei Varianten: 0,45 mm (Werfen) und 0,60 mm (Schleppen).
- **Markt-Check:** US 4,713,906 und US 5,009,023 lösen das Tempoproblem mit starrer Form bzw. Ballast, US 5,412,901 ist von Hand verbiegbar. Verworfen wurden der Schnapp-Bein-Frosch (US 5,088,227) und der Induktions-Spinner (US 10,856,533, US 11,229,192).
- **Offene Punkte:** Die Durchbiegung ist nur als Balken geschätzt. Die Aktion über den Tempobereich muss im Wasser verglichen werden, auch wie lange die dünne Zunge hält.
- **Dateien:** [lures/028-biegeblinker](lures/028-biegeblinker/)

## 2026-12-12 – Köder 027: Heberpopper

- **Kernidee:** Ein Popper mit Glockenheber-Taktgeber. Der Staudruck im Becher füllt über eine Düse einen Tank im Kopf über der Wasserlinie. Der Kopf wird schwer und der Becher gräbt tiefer, bis der Heber anspringt und den Tank schlagartig leert. Die Nase schnellt hoch und der Zyklus beginnt neu. So nickt der Köder bei gleichmäßigem Kurbeln von selbst.
- **Zielfisch / Kategorie:** Barsch, Black Bass, Rapfen, Hecht, Wolfsbarsch / Popper
- **Verhalten:** Schwimmend, ≈17,6 g, 70 mm. Der Takt setzt ab ≈0,37 m/s ein, die Periode liegt bei ≈8–12 s (über die Düse einstellbar).
- **Druck:** 2 Hälften mit modellierter Luftkammer, ohne Stützen. Düse, Heber und Tank liegen als Halbrinnen in der Teilungsebene.
- **Markt-Check:** Bekannt sind einmalige oder chemische Auftauchköder (US 2,871,609, US 2,636,316) und ein Gas-Tauchspielzeug (US 670,727). Einen Heber-Kippschwinger fand ich nicht. Verworfen wurden das Lichtleiter-Auge (US 6,318,016) und ein selbstlaufender Walker (physikalisch nicht tragfähig).
- **Offene Punkte:** Die Takt- und Schwellenwerte sind geschätzt. Ob der Heber in Wellen sauber abreißt, muss ein Test im Becken bzw. am Wasser zeigen.
- **Dateien:** [lures/027-heberpopper](lures/027-heberpopper/)

## 2026-12-12 – Köder 026: Wellengleiter

- **Kernidee:** Ein Fischköder mit einem frei kippenden Flügelpaar auf einer Querwelle (Anschläge ±25°), nach dem Prinzip der Wave-Glider-Meeresdrohne. Heben UND Sinken erzeugen Vortrieb: Unter einer Pose schwimmt er im Wellengang selbstständig vom Angler weg, an der Rute gleitet er bei jedem Hub vorwärts.
- **Zielfisch / Kategorie:** Makrele, Hornhecht, Wolfsbarsch, Dorsch; Hecht und Zander unter der Pose / Posen-Gleiter, Vertikalköder
- **Verhalten:** Sinkend, ≈31 g, 92 mm, Spannweite 86 mm. Geschätzt ≈0,1 m/s Eigenfahrt bei 30-cm-Wellen.
- **Druck:** 2 PLA-Hälften (100 % Infill) und ein PETG-Flügel mit Welle, alles ohne Stützen. Dazu 3 Stahlkugeln, Draht und ein Drilling.
- **Markt-Check:** Der Wave Glider (US 8,764,498) ist ein Fahrzeug, kein Köder. US 5,197,221 hat einen festen Flügel. Verworfen wurden der Helmholtz-Popper (US 5,497,581), Blasen-Pumpköder (US 4,197,667), Luftschuppen und Polarisationsmuster (US 3,631,625).
- **Offene Punkte:** Die Vortriebswerte sind geschätzt. Wannen- und Wellentest stehen aus, der Anschlagwinkel muss eventuell angepasst werden.
- **Dateien:** [lures/026-wellengleiter](lures/026-wellengleiter/)

## 2026-12-12 – Köder 025: Kipplippe

- **Kernidee:** Ein schwimmender Crankbait, dessen Tauchschaufel auf einer Achse sitzt und nur von Magneten gehalten wird. Bei Hindernis-Kontakt klappt sie nach hinten weg, der Köder steigt über das Hindernis, und ein abstoßender Magnet stellt die Lippe mit einem Klick wieder zurück.
- **Zielfisch / Kategorie:** Barsch, Black Bass, Zander, Hecht im Totholz / Crankbait
- **Verhalten:** Schwimmend (+2,3 g), ≈14,5 g, 66 mm. Hält bis ≈1,5 m/s, löst bei ≈0,45 N an der Lippenspitze aus.
- **Druck:** 2 PLA-Hälften (20 % Infill, Pflicht für den Auftrieb) und eine PETG-Lippe, ohne Stützen. Dazu 3 Magnete Ø4×2, Achse Ø1,5 und Draht.
- **Markt-Check:** Snag-Release-Clips (US 6,722,079, US 7,735,256) lösen die Schnur. US 6,041,539 hat eine Wurf-Lippe, US 11,224,210 eine verstellbare Lippe. Keine magnetisch nachgebende und rückstellende Lippe gefunden.
- **Offene Punkte:** Die Magnetmomente sind geschätzt. Die Auslöseschwelle muss im Wasser getestet und über `gap_m` angepasst werden.
- **Dateien:** [lures/025-kipplippe](lures/025-kipplippe/)

## 2026-12-12 – Köder 024: Sandgräber

- **Kernidee:** Ein Sandaal mit Sägezahn-Haut, Schnur am Schwanz und schwerem Kopf. Zittern der Rutenspitze lässt ihn sich nasenvoran in den Sand graben (Ratschen-Prinzip und lokale Sandauflockerung). Ein kräftiger Zug reißt ihn mit einer Sandwolke heraus.
- **Zielfisch / Kategorie:** Wolfsbarsch, Dorsch, Meerforelle, Plattfisch / Meeresköder (Sandaal, Grund)
- **Verhalten:** Sinkend, 13 g (Stahl) bzw. 19 g (Wolfram), 113 mm. Eingraben geschätzt in 5–15 s, dann verharren und ausbrechen.
- **Druck:** 2 Hälften aus PLA/PETG, ohne Stützen. Dazu 5 Kugeln Ø6, Draht und ein Einzelhaken an der Rückenschlaufe.
- **Markt-Check:** Sandaal-Köder schwimmen bzw. hüpfen. US 2,955,378 steht kopfunter auf dem Grund, gräbt aber nicht. Verworfen wurden die Kurbelwellen-Beine (US 3,791,064), der Spiegelschwarm (ES1119082U) und der cartesische Taucher (US 5,355,613).
- **Offene Punkte:** Grabgeschwindigkeit und Haltekraft sind geschätzt, Wannentest mit Sand steht aus. In Kies ist er nicht geeignet.
- **Dateien:** [lures/024-sandgraeber](lures/024-sandgraeber/)

## 2026-12-12 – Köder 023: Nullfeder

- **Kernidee:** Zwei abstoßende Mini-Magnete (Rückenflosse über Schwanz) machen das Gelenk eines Zweiteilers negativ steif. Bei einem einstellbaren Tempo hebt das die Strömungssteifigkeit auf: Das Gelenk ist quasi federlos, der Schwanz schlägt schon bei Schleichtempo voll aus.
- **Zielfisch / Kategorie:** Hecht, Zander, Barsch, Black Bass / Swimbait (zweiteilig)
- **Verhalten:** Langsam sinkend, ≈ 17,5 g, 107 mm. Das Nulltempo liegt bei ≈ 0,26–0,38 m/s je nach Wechselflosse. In der Pause kippt der Schwanz in die C-Pose, beim Anzug gibt es einen Kick-Start.
- **Druck:** Kopf, Schwanz und 3 Wechselflossen aus PLA/PETG, ohne Stützen. Dazu 2 Neodym-Magnete Ø3 × 2, Draht und 2 Kugeln Ø5.
- **Markt-Check:** Magnete in Gelenkködern halten bisher die Mitte (positiv). Abstoßende Magnete gibt es nur als Rassel bzw. Wirbelpuffer (US 6,301,822, US 8,087,844). Verworfen wurden Brausetabletten-Köder (US 2,910,800), der Flut-Timer (US 2,871,609) und das Hydrofoil (US 11,751,551).
- **Offene Punkte:** Die Strömungssteifigkeit ist grob geschätzt, die passende Flosse muss im Wasser ermittelt werden. Ob die Magnete im Salzwasser korrodieren, ist offen (vernickelte Magnete einkleben).
- **Dateien:** [lures/023-nullfeder](lures/023-nullfeder/)

## 2026-12-12 – Köder 022: Spurleger

- **Kernidee:** Ein fluidischer Oszillator (Schwingdüse ohne bewegliche Teile) im Körper lässt den Heckstrahl links-rechts pendeln. So entsteht eine künstliche Schwimmspur, deren Frequenz wie beim Schwanzschlag eines Fischs mit dem Tempo steigt.
- **Zielfisch / Kategorie:** Wels, Zander, Hecht (nachts) / schaufelloser Swimbait (Seitenlinienköder)
- **Verhalten:** Langsam sinkend, ≈ 25 g, 73 mm. Pendelfrequenz ≈ 5,7 Hz pro m/s, also 3–7 Hz bei 0,5–1,2 m/s. Für das Auge läuft er ruhig.
- **Druck:** 2 Teile (Ober- und Unterteil, waagerecht geteilt), PLA/PETG 100 % Infill, ohne Stützen. Dazu Draht und 2 Stahlkugeln Ø6.
- **Markt-Check:** Fluidische Oszillatoren gibt es nur als Düsen (US 4,955,547, US 6,253,782). Kein Köder bekannt. Dass Welse Schwimmspuren verfolgen, ist belegt (Pohlmann et al. 2001, PNAS).
- **Offene Punkte:** Die Mindestgeschwindigkeit für den Schwingungseinsatz (≈ 0,5 m/s geschätzt) muss im Wasser geprüft werden. Kanäle beim Kleben freihalten.
- **Dateien:** [lures/022-spurleger](lures/022-spurleger/)

## 2026-12-12 – Köder 021: Igelwurm

- **Kernidee:** Ein TPU-Egel mit Kirigami-Band (27 Reihen versetzter Schnitte). Zieht die Schwanzschaufel beim Ruck daran, knicken die Stege aus der Ebene und stellen sich als Schuppen auf. In der Pause liegt alles wieder glatt.
- **Zielfisch / Kategorie:** Barsch, Zander, Forelle, Döbel / Wurm/Egel (TPU-Softbait)
- **Verhalten:** Langsam sinkend, ≈ 4,3 g, 75 mm. Die Schaltschwelle liegt geschätzt bei ≈ 0,7 m/s (Band 0,5 mm) bzw. ≈ 0,9 m/s (0,7 mm). Bei langsamem Einholen bleibt er glatt, beim Ruck sträubt er sich.
- **Druck:** 1 Teil in TPU 85A–95A, flach, ohne Stützen, 0,1-mm-Schichten. Dazu Draht und eine Stahlkugel Ø5.
- **Markt-Check:** Kirigami-Häute gibt es nur in der Soft-Robotik (Schlangenroboter, Sohlen), nicht als Köder. Verworfen wurden die Druckdosen-Tauchschaufel (US 9,738,361) und der Delfinsprung-Köder (US 2,758,409).
- **Offene Punkte:** Die Schwelle muss mit dem verwendeten TPU eingemessen werden. Fädchen in den Schnitten nach dem Druck entfernen. Die Haltbarkeit der 1-mm-Gelenke ist ungetestet.
- **Dateien:** [lures/021-igelwurm](lures/021-igelwurm/)

## 2026-12-12 – Köder 020: Phantomrad

- **Kernidee:** Ein Moiré-Teaser. Ein strömungsgetriebener Innenkäfig mit 7 schraubigen Stäben dreht in einem feststehenden Außenkäfig mit 8 Stäben. Das entstehende dunkle Moiré-Band läuft 7-mal schneller und gegen die Drehrichtung um.
- **Zielfisch / Kategorie:** Meerforelle, Makrele, Hecht, Zander / Teaser/Flasher (Schlepp-Vorläufer)
- **Verhalten:** Langsam sinkend, ≈ 20 g, Ø30 × 66 mm. Der Rotor dreht ≈ 0,45–1 U/s, das Band läuft mit ≈ 3–7 Hz um (Schlepptempo 0,6–1,4 m/s). Ein Kiel mit Kugel hält den Stator aufrecht.
- **Druck:** 3 Teile (Stator, Deckel, Rotor) aus PLA/PETG, am besten schwarz, ohne Stützen. Dazu Draht, 2 Glasperlen und eine Stahlkugel Ø8.
- **Markt-Check:** Flasher und Dodger arbeiten mit Spiegelreflex, Lichtköder mit Elektronik (US 5,003,719, US 3,213,562). Ein Teaser mit zwei koaxialen Gittern und Moiré war nicht zu finden. Verworfen wurde das Ratschenruder wegen US 6,122,854.
- **Offene Punkte:** Die Rotordrehzahl ist geschätzt. Bei zu langsamem Lauf `helix` auf 15° erhöhen. Ob die Moiré-Wirkung bei trübem Wasser reicht, ist ungetestet.
- **Dateien:** [lures/020-phantomrad](lures/020-phantomrad/)

## 2026-12-11 – Köder 019: Wallerherz

- **Kernidee:** Ein Tesla-Ventil (ventillose Kanalschleifen) in der Teilungsebene macht aus dem Auf und Ab beim Vertikaljiggen einen Netto-Durchfluss durch eine Lockstoffkammer. Duft gibt es nur, wenn der Köder arbeitet. Keine beweglichen Teile.
- **Zielfisch / Kategorie:** Wels, Aal, Quappe / Wels-Vertikaljig (Durchlauf)
- **Verhalten:**
  - sinkend, ≈ 79 g (+22 g Abtrieb), 123 mm;
  - Re im Kanal ≈ 350–530, also über der Einsatzschwelle des Ventils (Re ≈ 200);
  - ≈ 0,05–0,15 ml netto pro Jig-Zyklus.
- **Druck:** 2 Halbschalen (PLA/PETG, 100 % Infill, ohne Stützen), 1 PETG-Stopfen, 4 Stahlkugeln Ø10.
- **Markt-Check:** Durchfluss-Duftköder mit beweglichem Rückschlagventil (US 5,155,947) und Tropfventil-Jigs (US 5,321,906) gibt es. Ein Tesla-Ventil als bewegungsgesteuerte Lockstoffpumpe ist nicht bekannt.
- **Offene Punkte:** Die Diodizität ist eine Schätzung, ein Farbtest in der Wanne steht aus. Beim Kleben dürfen die Kanäle nicht zulaufen.
- **Dateien:** [lures/019-wallerherz](lures/019-wallerherz/)

## 2026-12-11 – Köder 018: Drohkrebs

- **Kernidee:** Die Scheren sind „umgekehrte Fahnen“: dünne TPU-Platten, hinten eingespannt, mit dem freien Ende gegen die Strömung. Nur in einem Tempo-Fenster schlagen sie selbsterregt mit großer Amplitude, wie bei der Drohgebärde eines Krebses. Rückwärts gezogen liegen sie ruhig an.
- **Zielfisch / Kategorie:** Barsch, Rapfen, Döbel, Aal / Krebs (Grund)
- **Verhalten:**
  - Unterhalb der Schwelle verharrt der Krebs ruhig.
  - Im Fenster drohen die Scheren mit ≈ 2–5 Hz.
  - Darüber klappen die Scheren an.
  - Fenster je nach Plattendicke: 0,4 mm ≈ 0,28–0,49 m/s, 0,5 mm ≈ 0,39–0,68 m/s, 0,6 mm ≈ 0,52–0,90 m/s.
- **Druck:**
  - 2 PLA-Halbschalen, flach und ohne Stützen;
  - Scheren in TPU 95A mit 0,1-mm-Schichten;
  - ≈ 8,2 g, sinkt mit ≈ +2,2 g.
- **Markt-Check:** Krebsköder mit Anströmflächen-Scheren (z. B. US 6,393,755) wackeln stetig mit dem Tempo. Das Flatterfenster der umgekehrten Fahne (Kim et al. 2013, JFM) ist bisher in keinem Köder genutzt.
- **Offene Punkte:** E-Modul des TPU schwankt je nach Hersteller, deshalb das Fenster im Flachwasser einmessen. Die Haltbarkeit der 0,4-mm-Platte gegen Hechtzähne ist ungetestet.
- **Dateien:** [lures/018-drohkrebs](lures/018-drohkrebs/)

## 2026-12-11 – 🎣 Neuer Köder 017 – Fahrstuhl
**Kernidee:** Eine Zuckmücken-Puppe, die an der Hauptschnur hochklettert. Eine TPU-Klemmzunge im Brustteil lässt sie nur nach oben gleiten. Lässt man die Rute mit 3–5 Hz zittern, beschleunigt die Schnur nach unten schneller, als die Puppe sinken kann; bei jedem Zittern rutscht sie ein paar Millimeter höher, genau wie eine schlüpfende Puppe. In Pausen steht sie still.
**Zielfisch / Kategorie:** Forelle, Barsch, Rotauge, Saibling / Dropshot- und Vertikal-Element
**Verhalten:** langsam sinkend (+0,5 g), 2,1 g, 35 mm; steigt rechnerisch ≈ 1–2 cm/s
**Druck:** 3 Teile (2 Hälften PETG, Klemmzunge TPU in zwei Härten), Stützen nein
**Markt-Check:** Keinen Köder gefunden, der an der Schnur klettert. Gleit-Clips (US7980022) und Köderlöser sind etwas anderes. Verworfen: Thermo-Wobbler (Bimetall-Patente US3973349, US3796000, US4079539 u. a.), Luftfilm-Rückenschwimmer (Sparkle-Pupa-Prinzip), Wirbelring-Spurleger (zu nah an Squirt-Ködern).
**Offene Punkte:** Klemmwirkung und Steiggeschwindigkeit mit verschiedenen Schnüren testen (Mono, Fluo, Geflecht als Hauptschnur). Zurücksetzen per Hand ist umständlich; später eine Löse-Taste vorsehen.
**Dateien:** lures/017-fahrstuhl/

## 2026-12-11 – 🎣 Neuer Köder 016 – Pulsfisch
**Kernidee:** Ein TPU-Pilker mit auxetischem Gitter-Mittelteil aus rotierenden Quadraten mit Biegestegen. Unter Zug wird er länger und höher zugleich. Beim Anjiggen zieht das träge Edelstahlgewicht im Schwanz das Gitter auf: Der Fisch pumpt sich um ca. 15 % auf, und die Lichtfenster öffnen sich von 29 % auf 46 %. Beim Absinken wird er wieder schlank.
**Zielfisch / Kategorie:** Dorsch, Pollack, Zander, Barsch / Pilker bzw. Vertikalköder
**Verhalten:** sinkend, ≈ 40 g (≈ 18 g im Wasser), 106 mm; pulsiert im Takt der Rute
**Druck:** 1 Teil TPU 85A, flach, Stützen nein; Gewicht 5 × Mutter M6, Stahlvorfach als Sicherung
**Markt-Check:** Kein auxetischer Köder gefunden, nur Metamaterial-Forschung. Verworfen: Tiefenschreiber-Wobbler (Boyle-Gauge US5191719 existiert) und Zungenpfeifen-Welsköder (Durchfluss-Summer US4453335, US4098017).
**Offene Punkte:** Stegsteifigkeit hängt stark von Druckbreite und TPU-Härte ab; Puls-Amplitude am Wasser filmen. Dauerhaltbarkeit der 0,5-mm-Stege prüfen.
**Dateien:** lures/016-pulsfisch/

## 2026-12-11 – 🎣 Neuer Köder 015 – Glasbrut
**Kernidee:** Ein Dropshot-Köder als glasklare Fischbrut aus transparentem PETG, unbemalt. Jede Muskelrippe ist genau eine Druckbahn, dadurch werden die Rippen doppelbrechend; Rücken- und Bauchrippen stehen gegenläufig (±60°). Für Menschen ist der Köder fast unsichtbar, für Fische mit Polarisationssehen zeigt er ein flimmerndes Brut-Muster, wie es echte Glaslarven haben.
**Zielfisch / Kategorie:** Barsch, Forelle, Saibling, Zander / Dropshot (Fischbrut-Imitat)
**Verhalten:** langsam sinkend, ≈ 2,1 g, 68 mm; offenes Gerippe vibriert beim Zittern
**Druck:** 1 Teil flach, Stützen nein; kühl und schnell drucken (Linienbreite 0,5 mm)
**Markt-Check:** Kein Köder mit Polarisationsmuster gefunden. US8240078 hat nur einen Polfilter vor LEDs. Die Forschung bestätigt doppelbrechende Myomere und Polarisationsjagd, ist aber zur Wirksamkeit uneins (SICB-Gegenstudie). Verworfen: Seerosen-Frosch, „Nervöses-Wasser“-Teaser, Resonanz-Dropshot (Abgrenzung zu schwach).
**Offene Punkte:** Die tatsächliche Doppelbrechung der Druckbahnen mit LCD und Polbrille prüfen. Ob sie Fische lockt, kann nur ein Vergleich am Wasser zeigen (Glasbrut gegen klaren Gummifisch).
**Dateien:** lures/015-glasbrut/

## 2026-12-11 – 🎣 Neuer Köder 014 – Flettnerkopf
**Kernidee:** Ein Seitenläufer mit einem selbstdrehenden Savonius-Rotor vor dem Kopf, eingebaut zwischen zwei Endscheiben. Über den Magnus-Effekt erzeugt der Rotor eine Querkraft, und der Köder schert beim geraden Einholen ≈ 30° zur Seite aus, unter Stege und an Schilfkanten. Der Winkel hängt nicht vom Tempo ab, und mit Rotor R oder L wählt man die Richtung.
**Zielfisch / Kategorie:** Hecht, Barsch, Rapfen, Döbel / Seitenläufer (Uferkanten-/Stegköder)
**Verhalten:** sinkend (+3,8 g netto), ≈ 14 g, 88 mm; Rotor 300–1000 U/min
**Druck:** 3 Teile (2 Hälften, 1 Rotor, R und L als Varianten), Stützen nein
**Markt-Check:** Kein Magnus-Köder gefunden, bekannte Seitenläufer nutzen schräge Platten oder Gleitflügel (US5732502, US9700028). Verworfen: Gleit-Pilker (US5732502, US4845883, US4926577), „Galopp-Köder“ mit Schwellgeschwindigkeit (Schaufelschwanz-Effekt bekannt), Stick-Slip-Krebs (zu wenig Mehrwert).
**Offene Punkte:** c_A und c_W des Rotors sind Literatur-Schätzwerte; den tatsächlichen Ausscherwinkel am Ufer messen. Prüfen, ob Kraut im Rotorkäfig hängen bleibt.
**Dateien:** lures/014-flettnerkopf/

## 2026-12-11 – 🎣 Neuer Köder 013 – Kurzflügler
**Kernidee:** Ein schwimmender Käfer mit Marangoni-Eigenantrieb nach dem Vorbild des Kurzflüglers Stenus. Ein Docht gibt aus einem kleinen Tank Trinkalkohol am Heck ab, die Oberflächenspannung dahinter sinkt, und der Käfer wird ohne Einholen nach vorn gezogen. Über drei Heckdüsen fährt er geradeaus oder auf einer Kreisbahn.
**Zielfisch / Kategorie:** Döbel, Rotfeder, Aland, Forelle / Oberflächenköder, selbstfahrend
**Verhalten:** schwimmend (84–89 % eingetaucht, GM +2 mm), ≈ 7 g, 54 mm; geschätzt ≈ 3–5 cm/s, schubweise
**Druck:** 3 Teile (2 Hälften PETG, Stopfen), Stützen nein; Luftkammern mit 45°-Giebeldecken
**Markt-Check:** Marangoni-Antrieb nur bei Spielzeugbooten (US5213616) und in der Physik-Literatur gefunden. US6113895 („surface active lure“) ist ein Gummiköder, der Lockstoff freisetzt, ohne Antrieb. Verworfen: galvanischer Bioelektrik-Köder (US4970808, US7240453) und Gömböc-Jig (kein Mehrwert gegenüber Stand-up-Jigs).
**Offene Punkte:** Schub und Laufzeit am Wasser messen und Docht-Material abstimmen. Bei Wind und Oberflächenfilm ist der Effekt schwach.
**Dateien:** lures/013-kurzfluegler/

## 2026-12-11 – 🎣 Neuer Köder 012 – Pusteblume
**Kernidee:** Ein Eis- und Vertikalköder nach dem Löwenzahn-Prinzip. Ein flacher Speichenkranz mit 82–92 % Porosität bildet beim Fall einen abgelösten Wirbelring. Der Köder segelt dadurch senkrecht mit ≈ 13–17 cm/s statt ≈ 80 cm/s; der Kranz bleibt immer oben. Die Fallrate ist über die Speichenzahl wählbar (6 = Taumel, 10 = Ruhig, 16 = Bremse).
**Zielfisch / Kategorie:** Barsch, Forelle, Saibling / Eis- und Vertikalköder (Mikro-Fallköder)
**Verhalten:** sinkend, ≈ 1,4 g mit Haken, Kranz Ø 44 mm
**Druck:** 1 Teil, in einem Stück stehend gedruckt (Kranz aufs Bett), 3 Varianten, Stützen nein
**Markt-Check:** Nur die Strömungsforschung gefunden (Cummins et al., Nature 2018), keinen Köder. Die Fallbremsen im Bestand arbeiten mit Rotoren (US4033065) oder Röckchen (US4945669). Verworfen: Eisjig mit Fluoreszenz-Lichtsammler-Flossen (US4700504, US7520085) und ein Bristlebot-Krebs (ohne Antrieb nicht machbar).
**Offene Punkte:** c_w-Werte sind Schätzungen; Fallzeit im Rohr messen. Speichenbruch bei Hakenlösern prüfen.
**Dateien:** lures/012-pusteblume/

## 2026-12-11 – 🎣 Neuer Köder 011 – Jagdszene
**Kernidee:** Ein Beutefisch vorn, ein junger Hecht auf einer Drahtschiene dahinter. Ein Gummizug zieht ihn heran, seine große Schaufel bremst ihn: Beim Twitch fällt der Jäger bis 40 mm zurück, in der Pause schnappt er vor. Zielt auf Futterneid.
**Zielfisch / Kategorie:** Hecht, Zander, großer Barsch / Swimbait-Gespann
**Verhalten:** Beute schwebend, Jäger leicht schwimmend, ca. 12,5 g, 15–19 cm
**Druck:** 7 Teile (4 Hälften, 2 Schaufeln, TPU-Feder optional), Stützen nein
**Markt-Check:** Nur Fachartikel zu Futterneid und feste Tandem- und Schwarm-Rigs gefunden, keine dynamische Jagdszene. Kiemendeckel-Klapper (Acme Hyper-Glide, US9271481) und Farbwechsel per Schnurzug (US4676020) verworfen.
**Offene Punkte:** Federhärte (k ≈ 4 N/m) abstimmen. Die Schiene schwächt die Schwanzflosse des Jägers. Prüfen, ob der Jäger auf der Schiene klemmt.
**Dateien:** lures/011-jagdszene/

## 2026-12-11 – 🎣 Neuer Köder 010 – Steinschatten
**Kernidee:** Ein beschwerter „Stein“ löst in der Strömung Wirbel ab, ein biegeweicher TPU-Fisch dahinter schlängelt sich darin passiv („Kármán-Gang“ wie eine Forelle hinter einem Stein). Der Köder arbeitet im Stand.
**Zielfisch / Kategorie:** Bachforelle, Äsche, Döbel, Barbe / Strömungsköder
**Verhalten:** sinkend, ca. 9,4 g, Wirbelfrequenz 4–14 Hz bei 0,3–1 m/s Strömung
**Druck:** 2 Teile (Stein PETG, Fisch TPU 85A), Stützen nein
**Markt-Check:** Nur Forschung zum Kármán-Gang (Beal 2006, Liao), kein Köder. Vier andere Ideen verworfen (Magnetgelenk-Swimbait existiert, Bergungsboje patentiert, Gyro-Darter zu schwach, Sanduhr-Timer physikalisch nicht zyklisch).
**Offene Punkte:** Abstand `gap` und TPU-Härte im Bach abstimmen; in starker Strömung Zusatzgewicht nötig.
**Dateien:** lures/010-steinschatten/

## 2026-12-11 – 🎣 Neuer Köder 009 – Fliehkraftblüte
**Kernidee:** Ein TPU-Spinnerrotor mit beschwerten Blütenblättern an Biegegelenken. Je schneller man einholt, desto weiter öffnet die Fliehkraft die Blüte: berechnet 14° bei 0,2 m/s, 58° bei 1 m/s.
**Zielfisch / Kategorie:** Forelle, Barsch, Döbel / Spinner
**Verhalten:** sinkend, ca. 7 g (mit Messingkörper), Rotor Ø 19–41 mm
**Druck:** 1 Teil (Rotor, TPU 95A), Stützen nein
**Markt-Check:** Nur Blätter mit festem Durchmesser und feste Spreizer gefunden, kein Fliehkraft-Mechanismus. Tesla-Ventil-Idee verworfen (verwandtes Fluidik-Patent, kleiner Effekt).
**Offene Punkte:** Kennlinie im Wasser prüfen. Hält das TPU-Gelenk dauerhaft? Rotor muss gleichmäßig gewuchtet sein.
**Dateien:** lures/009-fliehkraftbluete/

## 2026-12-11 – 🎣 Neuer Köder 008 – Schwebungspaar
**Kernidee:** Zwei Mini-Wobbler nebeneinander an einem Joch, verbunden durch eine weiche TPU-Feder und mit absichtlich verstimmten Schaufeln. Die Schwebung lässt sie etwa im Sekundentakt zwischen „synchron“ und „gegeneinander“ wechseln.
**Zielfisch / Kategorie:** Barsch, Forelle, Döbel / Wobbler (Doppelkörper)
**Verhalten:** suspending (15 % Füllung), ca. 8 g, 2 × 63 mm
**Druck:** 8 Teile (2× zwei Körperhälften, 2 Schaufeln, Joch, TPU-Feder), Stützen nein
**Markt-Check:** Nur Gummi-Twin-Minnows (ungekoppelt) und gegliederte Wobbler (in Reihe) gefunden. Frosch mit Propellerbeinen und Tiefen-Auftriebsköder wegen bestehender Patente verworfen.
**Offene Punkte:** Federhärte und Verstimmung im Wasser abstimmen; zu steif rasten die Körper ein.
**Dateien:** lures/008-schwebungspaar/

## 2026-12-11 – 🎣 Neuer Köder 007 – Jalousiefisch
**Kernidee:** Das Mittelteil ist ein Lamellen-Skelett. Aufrecht ist es von der Seite durchsichtig, ab ca. 18° Rollwinkel geschlossen und blitzend. Jeder Twitch lässt den Fisch auftauchen und verschwinden.
**Zielfisch / Kategorie:** Hecht, Zander, Barsch / Twitchbait
**Verhalten:** sinkend, ca. 22 g (empfohlene Trimmung, netto +3,3 g), 122 mm
**Druck:** 3 Teile (2 Hälften, Tauchschaufel), PETG/PLA, Stützen nein (alle Lamellen stehen senkrecht)
**Markt-Check:** Nur durchsichtige Köder, Hohlkammer-Fenster und Lamellen-Blätter gefunden, keine winkelabhängige Silhouette. Schwappkammer-Gleiter (US5044110) verworfen.
**Offene Punkte:** Rollwinkel im Wasser prüfen (muss ≥ 18° sein). Beim Lackieren dürfen die Spalte nicht zulaufen.
**Dateien:** lures/007-jalousiefisch/

## 2026-12-11 – 🎣 Neuer Köder 006 – Windmotte
**Kernidee:** Ein schwimmendes Insekt mit Savonius-Windrotor, der Monofil-Beine zupft. Der Köder zappelt im Wind, während er stillliegt, ohne Einholen und ohne Batterie.
**Zielfisch / Kategorie:** Döbel, Aland, Forelle / Oberflächenköder (Insekt)
**Verhalten:** schwimmend, ca. 8 g, Tiefgang 7 mm, aufrichtend (GM +4,9 mm), 44 mm
**Druck:** 2 Teile (Körper, Rotor), PETG, Stützen nein
**Markt-Check:** Nur wassergetriebene Propeller und Insektenköder mit Batterie, Zug- oder Wurfantrieb gefunden, kein windgetriebener Köder.
**Offene Punkte:** Anlaufwindgeschwindigkeit und Zupfstärke im Freien testen. Beim Wurf können die Beine verbiegen.
**Dateien:** lures/006-windmotte/

## 2026-12-11 – 🎣 Neuer Köder 005 – Grundelpflug
**Kernidee:** Eine Grundel-Imitation mit Kinnschaufel. Beim Schleifen über den Grund wird Sediment durch zwei Kopfkanäle gedrückt und tritt hinter den Augen als Wolke aus.
**Zielfisch / Kategorie:** Zander, Barsch / Grundköder (Bottom-Crawler)
**Verhalten:** sinkend, ca. 16 g, 89 mm, steht kippstabil auf Kufe und Schaufel
**Druck:** 2 Teile (Körper + Bauchplatte), PETG, Stützen nein (Rautenkanäle mit 45°-Decke)
**Markt-Check:** Kein Köder mit Sedimentkanälen gefunden, nur Bottom-Crawler-Patente und Plow-Wobbler. Korkenzieher-Köder (US5121567, US 2022/0394962) verworfen.
**Offene Punkte:** Wolkenbildung hängt vom Grund ab (Schlamm gut, grober Sand fraglich), im Wasser ungetestet.
**Dateien:** lures/005-grundelpflug/

## 2026-12-11 – 🎣 Neuer Köder 004 – Schirmqualle
**Kernidee:** Ein einteiliger TPU-Schirm schließt sich beim Anheben und springt beim Absinken als Fallschirm auf. Jeder Zupfer wird zum Quallen-Pulsschlag.
**Zielfisch / Kategorie:** Dorsch, Makrele, Wolfsbarsch (mit 1 Mutter Barsch) / Vertikal-/Meeresjig
**Verhalten:** sinkend, 13–29 g je nach Anzahl der M8-Edelstahlmuttern, Schirm Ø 45 mm
**Druck:** 3 Teile (Schirm TPU, Kern PETG, Platzhalter PETG), Stützen nein
**Markt-Check:** Nur starre Brems-Jigs, Skirts und Jerk-Squids gefunden, kein nachgiebiger Schirm. Venturi-Schnorchel (US5915945) und Hüpfstein-Köder verworfen.
**Offene Punkte:** Schirmhärte (TPU 85A/95A, `bell_t`) im Wasser abstimmen, 48°-Überhang beim TPU-Druck testen.
**Dateien:** lures/004-schirmqualle/

## 2026-12-11 – 🎣 Neuer Köder 003 – Wirbelharfe
**Kernidee:** Ein Steckkiel unter dem Bauch löst eine Kármánsche Wirbelstraße ab und schaukelt den Köder mit f ≈ 0,2 · v / D. Wechselkiele von 6 bis 12 mm stimmen die Frequenz.
**Zielfisch / Kategorie:** Barsch, Zander, Hecht / Lipless-Swimbait
**Verhalten:** sinkend (100 % Füllung, ca. 17 g) oder schwimmend (15 % Füllung, ca. 9 g), 88 mm
**Druck:** 2 Körperhälften + 4 Kiele + Stopfen, PLA/PETG, Stützen nein
**Markt-Check:** Kein Köder mit abstimmbarem Wirbelablöser gefunden, nur Seitenlinien-Forschung. Klick-Ruder und Überschlag-Köder wegen bestehender Patente verworfen.
**Offene Punkte:** Lauf im Wasser ungetestet. Ob die Wirbelkräfte für sichtbares Schaukeln reichen, muss sich zeigen; notfalls `keel_h` vergrößern.
**Dateien:** lures/003-wirbelharfe/

## 2026-12-11 – 🎣 Neuer Köder 002 – Möbius-Rotor
**Kernidee:** Ein geschlossenes Möbiusband dreht sich als Rotor auf einer Drahtachse um einen Messingkern. Der Halbtwist allein erzeugt das Drehmoment.
**Zielfisch / Kategorie:** Forelle, Barsch, Rapfen / Spinner-Hybrid
**Verhalten:** sinkend, ca. 4,6 g, Ring Ø 38 mm
**Druck:** 1 Teil, PETG, Stützen nein (Band liegt mit der Unterkante überall auf)
**Markt-Check:** Kein Möbius-Ring-Köder gefunden, nur gedrehte Streifenblinker (US2017486). Drei Alternativideen wegen bestehender Patente verworfen.
**Offene Punkte:** Drehfreudigkeit im Wasser ungetestet, Unterseite der schrägen Bandstücke muss evtl. geschliffen werden.
**Dateien:** lures/002-moebius-rotor/

## 2026-12-11 – 🎣 Neuer Köder 001 – Ahornflieger
**Kernidee:** Der ganze Köderkörper ist ein einflügliger Ahornsamen, der beim Absinken von selbst rotiert und beim Anzug als Unwucht-Propeller um eine frei drehende Drahtachse pulst.
**Zielfisch / Kategorie:** Barsch, Zander / Vertikalköder-Jig-Hybrid
**Verhalten:** sinkend, ca. 4,8 g (≈ 5,5 g mit Haken), 55 mm
**Druck:** 2 Teile, PLA/PETG, Stützen nein
**Markt-Check:** Nur verwandte Gattungen gefunden (Airplane-Jig, Helikopter-Blätter, Flat-Fall-Jigs), kein Köder mit autorotierendem Ahornsamen-Körper.
**Offene Punkte:** Lauf und Autorotation im Wasser ungetestet, Unwucht über `bore_x` feinjustieren.
**Dateien:** lures/001-ahornflieger/
