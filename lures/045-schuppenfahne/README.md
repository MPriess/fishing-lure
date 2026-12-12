# 045 – Schuppenfahne

![Vorschau](preview.png)

## Konzept

Ein Jigkopf aus PLA mit Wolframkugel trägt statt eines Gummischwanzes eine **Kettenhemd-Fahne**: 37 Glieder, die **in einem Stück fertig ineinandergehängt gedruckt** werden (print-in-place). Die Fahne hat **keine Biegesteifigkeit**. Sie flattert schon bei sehr langsamer Führung wie ein Stoffwimpel im Wind, jede Schuppe kippt einzeln und blitzt in einem eigenen Winkel, und die Glieder klicken leise aneinander. Ein Weichplastik-Schwanz braucht Mindestgeschwindigkeit, um zu arbeiten, und biegt sich immer als Ganzes. Die Schuppenfahne bewegt sich dagegen auch im Absinken, und zwar chaotisch und in vielen Teilen.

![Mechanik](mechanik.png)

## Was ist neu?

**Kernidee:** Ein Köderschwanz als gelenkiges Flächengewebe aus starren Einzelgliedern, gedruckt als Kettenhemd in einem Durchgang. Starre Schuppen (Blitz, Klick) und biegeschlaffe Fläche (Flattern ohne Mindestzug) kommen damit in einem Teil zusammen.

**Abgrenzung (Markt-Check):**
- Print-in-place-Kettenhemd gibt es als Stoff und als Schmuck, z. B. [MakerWorld Chainmail 155688](https://makerworld.com/en/models/155688), [MakerWorld 522832](https://makerworld.com/en/models/522832), [All3DP: 3D-printed chainmail](https://all3dp.com/2/3d-printed-chainmail-fabric/) und [Instructables: Print-in-Place Chainmail Jewelry](https://www.instructables.com/Print-in-Place-Chainmail-Jewelry/). Als Köderschwanz habe ich es nirgends gefunden.
- Gelenkige Köder (Swimbaits, Glide-Baits) haben 2–6 Segmente in **einer** Reihe, also eine Kette und keine Fläche. Pailletten- und Flitterköder tragen Einzelplättchen an Fäden, aber kein in sich verkettetes Gewebe.
- Bei mehrteiligen Beinen mit Wellenbewegung kommt [US4709501](https://patents.google.com/patent/US4709501) am nächsten. Dort sind es Einzelanhänge und kein Flächengewebe.

**Verworfen in dieser Runde (Stand der Technik):**
- Programmierbare Nockenwalze mit Propellerantrieb: [US6622419](https://patents.google.com/patent/US6622419).
- Maximaltiefen-Anzeige im Köder: [US5191719](https://patents.google.com/patent/US5191719).
- Auftriebs-Sprungköder: [US6966141](https://patents.google.com/patent/US6966141).

## Physik in Zahlen

| Größe | Wert |
|---|---|
| Glieder | 1 Kopfplatte + 14 Schuppen (A, 8×8 mm) + 22 Verbindungsringe (B) |
| Kleinster Spalt zwischen Gliedern | 0,40 mm (2 Lagen à 0,2 mm) |
| Volumen Fahne | 0,50 ml → 1,56 g bei 100 % (die Glieder sind massiv) |
| Kopf (2 Hälften) | 4,04 ml → ca. 4,0 g bei 75 % |
| Ballast | Wolfram Ø5 = 1,26 g |
| Gesamtmasse inkl. Draht und Haken | ≈ 7,6 g |
| Verdrängung | 5,50 ml |
| Netto im Süßwasser | **+2,1 g → sinkt** (ca. 0,3 m/s, Fahne flattert beim Absinken) |
| Länge | ≈ 86 mm (Kopf 33 mm + Fahne 53 mm) |
| Kleinster Biegeradius der Fahne | praktisch 0, da jedes Gelenk ±25° Spiel hat |

## Steckbrief

- **Kategorie:** Jig / Trailer-Köder
- **Zielfisch:** Barsch, Zander, Forelle, Rapfen (Faulenzer, Jiggen, langsames Einleiern)
- **Führung:** Absinken lassen, Faulenzen, langsam einkurbeln. Die Fahne arbeitet ab ca. 0,1 m/s.
- **Gewicht:** ≈ 7,6 g

## Druckeinstellungen

| Teil | Lage | Schicht | Infill | Hinweis |
|---|---|---|---|---|
| `045-schuppenfahne-mail.stl` | flach, wie exportiert | **0,2 mm (Pflicht)** | 100 % | keine Stützen, kein Brim zwischen den Gliedern. Erste Lage sauber kalibrieren, damit nichts verschmilzt. |
| `045-schuppenfahne-head_right.stl` / `-head_left.stl` | Schnittfläche unten | 0,16–0,2 mm | 75 % | ohne Stützen |

Nach dem Druck die Fahne in alle Richtungen biegen und rollen, bis jedes Glied frei läuft. PETG geht auch, ist aber etwas zäher zu lösen.

## Teile & Montage

1. Edelstahldraht 0,8 mm nach `wpath` biegen: Öse an der Nase, Bauchöse vor der Fahne.
2. Wolframkugel Ø5 in die Tasche legen.
3. Kopfplatte der Fahne in den Schlitz einer Hälfte legen, beide Filamentstifte (1,75 mm) durch die Platte stecken.
4. Hälften verkleben (CA oder 2K).
5. Hakenmontage: ein geflochtenes Stinger-Vorfach (ca. 10 kg) an der Bauchöse anknoten, durch die mittlere Schuppenreihe fädeln und am Ende einen Einzelhaken Gr. 4–1 über **Sprengring** anhängen. Das Vorfach hält die Last, die Fahne nicht.
6. Variante: ein Drilling Gr. 8 am Sprengring an der Bauchöse. Mit Einzelhaken hängt der Köder aber weniger.

## Parameter

`s` Schuppengröße (8), `w` Stegbreite (1,2), `g` Spalt (1,0), `c` Spiel (0,45), `rows` Glieder je Reihe ([3,3,3,3,1,1]), `plate_h` Kopfplattenbreite (12), `x_cut` Kopfende, `prof` Kopfprofil.

`part` = `mail` | `head_right` | `head_left` | `all` | `cut`

**Geprüft:**
- Fahne: wasserdicht, 37 getrennte Körper (beabsichtigt), kleinster Spalt 0,40 mm.
- Kopfhälften: wasserdicht, je 1 Körper.
- Wände um Ballast, Draht und Stifte ≥ 1,2 mm. Die einzige Ausnahme ist die Schlitzmündung an der Rückseite, und die ist gewollt.
- Ösen: Draht 0,8 mm, Augen innen Ø ≥ 1,6 mm.

## Offene Punkte

- Die Spaltmaße sind für 0,4-mm-Düse und 0,2-mm-Schicht ausgelegt. Je nach Drucker kann `c = 0,5` nötig sein.
- Wie lange die Fahne Hechtzähne übersteht, ist nicht getestet. PLA-Glieder können brechen, deshalb trägt das Stinger-Vorfach die Last.
- Das Flatterverhalten im Strömungskanal ist noch nicht vermessen.

## Ideen für Varianten

- Längere Fahne (rows 8–10) als Hechtschwanz.
- Mehrfarbdruck mit Farbwechsel je Reihe für einen Barsch-Streifen.
- Glieder aus Glow-Filament.
- Fahne als Trailer an Spinnerbaits.

*Lizenz: CC BY-SA 4.0*
