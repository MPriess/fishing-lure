# 063 – Zweitakt

![Zweitakt](preview.png)

> **Claim:** „Du zitterst rauf und runter – er rollt links und rechts.“

## Konzept

Beim Eisangeln und beim Vertikalangeln vom Boot auf Winterbarsch wird der Köder oft nur **senkrecht gezittert** („Pounding“, 4–8 Hz, wenige Millimeter). Ein normaler Balancer oder Zocker hüpft dabei nur auf und ab.

Der Zweitakt hängt als **Roll-Pendel** an einer Öse seiner Rückenflosse. Seine Roll-Eigenfrequenz f₀ liegt bei ≈ 2,4–2,9 Hz. Wird der Aufhängepunkt senkrecht mit **2·f₀** bewegt, schwankt die wirksame Schwerkraft im Takt. Der Köder gerät dann in **parametrische Resonanz** (Mathieu-Instabilität) und schaukelt sich seitlich auf: Er **rollt mit f₀ um ±20–45°** und blitzt mit den Flanken. Dabei bewegt er sich nicht von der Stelle, und die Schnur zieht nur senkrecht. Bei jeder anderen Frequenz passiert nichts, auch nicht bei f₀ selbst. Der Köder antwortet also nur auf den richtigen Takt.

**Warum er im Winter beim Barsch funktioniert:**
- Flankenblitzen auf der Stelle zeigt einen **taumelnden, geschwächten Beutefisch**. Im kalten Wasser ist das die bevorzugte Beute des Barschs, weil die Jagd keinen Sprint kostet.
- Der Köder bleibt exakt über dem Schwarm stehen, ideal für Eisloch und Echolot-Vertikalangeln in 4–15 m.
- Der Takt kommt aus der Handbewegung, die Winter-Vertikalangler ohnehin machen. Drei **Stimmlöcher** passen den Köder an das eigene Zittertempo an.
- Kompakt und schwer (14,6 g auf 60 mm Länge) bringt ihn schnell auf Tiefe, auch bei Wind am Eisloch.

## Was ist neu?

- **Kernidee:** Parametrische Resonanz als Köderaktion. Die senkrechte Anregung mit doppelter Frequenz wird zu einer seitlichen Rollbewegung mit einfacher Frequenz. Weil die Anregung frequenzselektiv ist, „rastet“ die Aktion beim richtigen Takt ein, und der Angler spürt das in der Rute.
- **Stimmbare Rückenflosse:** Drei Ösenhöhen (10,5 / 14 / 17,5 mm über dem Schwerpunkt) ergeben 2,9 / 2,6 / 2,4 Hz Eigenfrequenz. Angeregt wird also bei 5,9 / 5,2 / 4,7 Hz.
- **Gedrucktes Rückgrat:** Eine PETG-Platte verbindet Schnuröse und Hakenöse direkt (Prinzip Drahtsystem) und bildet zugleich Rücken- und Schwanzflosse. Der Kupfer-PLA-Körper ist nur Masse.
- **Abgrenzung:** Balancer, Zocker, Jigging-Raps und Eisblinker hüpfen, gleiten oder kreisen. Ein gezielt auf Parametrik ausgelegter Vertikalköder mit Stimmlöchern ist mir nicht bekannt. Markt-Check ohne Online-Recherche (Nutzervorgabe), aus Fachwissen. Im Repo nutzen 054 (Kugel-Pendelbahnen) und 059 (TPU-Feder) die **direkte** Resonanz, also Anregung und Antwort mit gleicher Frequenz. Der Zweitakt nutzt erstmals die **parametrische** Resonanz (2:1).

## Physik in Zahlen

Rechnung: [`zweitakt.py`](zweitakt.py). Sie liest die Massen und Trägheiten aus den STLs, die Zusatzmassen des Wassers und die quadratische Querdämpfung kommen aus einem Streifenmodell. Das Ergebnis ist eine Zeitsimulation der Rollgleichung mit modulierter Rückstellung:

I·θ̈ + ½ρC_d·J₃·θ̇|θ̇| + [m·g·d_g − ρ·V·g·d_b + (m·d_g + m_az·d_b)·a_z(t)]·sin θ = 0

![Resonanzkurven](zweitakt.png)

| Größe | Wert |
|---|---|
| Masse / Unterwassergewicht | 14,6 g (12,3 Kupfer-PLA, 1,9 PETG, 0,4 Drilling) / 9,5 gf |
| Roll-Trägheit um die Öse (davon Wasser) | 3,1 / 5,1 / 7,7 g·cm² (30–35 %) |
| Eigenfrequenz f₀ (Loch 10,5 / 14 / 17,5 mm) | 2,94 / 2,62 / 2,36 Hz |
| Anregung bei 2·f₀ | 5,9 / 5,2 / 4,7 Hz |
| Rollwinkel bei 2·f₀, 2,5 mm Hub (C_d = 2) | ±43° / ±29° / ±20° |
| Spannweite für C_d 1,2 … 3 | ±59…30° / ±44…20° / ±31…13° |
| Rollwinkel bei Anregung mit f₀ | 0° (keine Aktion) |
| Fangbereich (Rollen > 10°) | ≈ ±10 % um 2·f₀ |
| Schnur bleibt straff bis | 5,4 m/s² (bei 5,2 Hz bis ≈ 5 mm Hub) |

**Festigkeit (PETG-Rückgrat, 2 mm):**
- Oberes Stimmloch (Rand 1,4 mm) ≈ 80 N, untere Löcher (Steg 1,1 mm zum Nachbarloch) konservativ ≈ 35 N, Bauchöse ≈ 90 N. Alle Werte mit Sicherheitsfaktor 3.
- Für Barsch reicht das. Reißt der Steg eines unteren Lochs doch einmal, fängt das nächste Loch die Schnur auf.

## Steckbrief

| | |
|---|---|
| Länge | 60 mm (Körper 50 mm) |
| Gewicht | 14,6 g mit Drilling Gr. 10 |
| Tiefe | 3–15 m, vertikal |
| Führung | senkrechtes Zittern 4,7–5,9 Hz mit 1,5–3 mm Hub; dazwischen absinken lassen, kurz anheben |
| Teile | 3 gedruckte Teile (2 Körperhälften, Rückgrat) + Sprengring + Drilling |

## Druckeinstellungen

| Teil | Material | Einstellungen |
|---|---|---|
| `body_right`, `body_left` | **Kupfer-PLA** (ρ ≈ 3,5) | Teilungsfläche aufs Bett, 0,16 mm, **100 % Füllung**, gehärtete Düse. Danach schleifen (400 → 2000) und polieren für echten Kupferglanz. |
| `spine` | PETG, Signalfarbe | flach, 0,2 mm, 100 %, 4 Perimeter. Löcher nicht aufbohren (Sprengring-Sitz). |

## Teile & Montage

1. Das Rückgrat in die Tasche der rechten Hälfte legen. Rückenflosse, Bauchöse und Schwanzflosse ragen durch die Flossenwurzeln.
2. Die linke Hälfte aufsetzen und alles mit 2K-Epoxid verkleben. Das Rückgrat wird dabei mitverklebt, trägt aber auch ohne Kleber alle Lasten.
3. Den Sprengring mit dem Drilling an die Bauchöse hängen.
4. **Einstimmen:** Den Sprengring für die Schnur in das mittlere Stimmloch setzen. In 1–2 m Tiefe senkrecht zittern und das Tempo langsam steigern, bis der Köder sichtbar zu rollen beginnt. Wer schneller zittert, nimmt das untere Loch, wer langsamer zittert, das obere.

## Parameter

`063-zweitakt.scad`:
- `holes`: Stimmlochhöhen über dem Schwerpunkt
- `xg`: Lochachse = Schwerpunkt x
- `prof`: Körperprofil, bestimmt Masse und Trägheit
- `pt`: Rückgratdicke
- `roll`: Darstellung

**Geprüft:**
- Alle 3 STLs sind wasserdicht und bestehen aus je einem Körper. Hälften je 1,75 ml, Rückgrat 1,50 ml.
- Schwerpunkt x = 4,1 mm bei Lochachse x = 4,2 mm, die Längsneigung liegt also unter 1°.
- Wandstärke an den Rückgrat-Taschen ≥ 1,26 mm. Geprüft wurde per Strahlverfolgung von 12 400 Flankenpunkten, ausgenommen die Austrittskanten.
- Die Resonanzkurven stammen aus den exportierten STLs.

![Mechanik](mechanik.png)

## Design & Vermarktung

- **Claim:** „Du zitterst rauf und runter – er rollt links und rechts.“
- **USPs:**
  1. **Rastet ein:** Nur im richtigen Takt rollt er, und das spürt man in der Rute. Ein echtes „Instrument“.
  2. **Flankenblitz auf der Stelle:** Der Köder bleibt im Eisloch über dem Fisch.
  3. **Stimmbar:** Drei Löcher für drei Handschriften, dazu gedrucktes Rückgrat mit durchgehendem Kraftweg.
- **Farbvarianten:** ![Farben](farben.png)
  - *Kupfer pur*: poliert, Rückgrat Orange
  - *Patina*: Grünspan, Gelb
  - *Mitternacht*: Anthrazit/Silber, Pink
- **Zielgruppe:** Eisangler, Vertikalangler mit Echolot, Technik-Fans. Die Physik lässt sich im Aquarium oder Eimer vorführen und eignet sich gut für Kurzvideos.

## Offene Punkte

- **Dämpfung:** Der Querwiderstandsbeiwert C_d ist geschätzt (1,2–3). Er bestimmt den Rollwinkel, nicht aber, ob das Rollen einsetzt. Im Eimer messen.
- **Drilling:** Er ist als starr gerechnet. Ein frei pendelnder Drilling ist ein zweites Pendel und kann Energie abzweigen. Testen, notfalls einen Einzelhaken an der Bauchöse verwenden.
- **Rutenseite:** Eine lange, weiche Schnur und Strömung dämpfen den Hub am Köder. Bei Eisangelruten mit kurzer Schnur ist das unkritisch, vom Boot in 15 m Tiefe mit Geflecht vermutlich auch.
- **Kupfer-PLA-Dichte** je nach Hersteller 3,0–4,0. Davon verschieben sich f₀ und die Masse um einige Prozent; die Stimmlöcher fangen das ab.
- Die Flossenwurzel-Leisten wirken im Rendering eckig. Für eine Serie eine organischere Verrundung modellieren.

## Ideen für Varianten

- Wolfram- oder Bismut-Filament für mehr Gewicht bei gleicher Größe (Tiefsee-Barsch, Zander).
- Stimmloch-Schieber mit Rastung statt drei Löchern.
- Zweitakt-Krebs: gleiche Physik mit Nickbewegung statt Rollen.

*Lizenz: CC BY-SA 4.0*
