# 013 – Kurzflügler

![Vorschau](preview.png)

## Konzept
Ein schwimmender Käfer, der sich **ohne Einholen und ohne Batterie selbst über die Wasseroberfläche schiebt**. Vorbild ist der Kurzflügler-Käfer *Stenus*: Er gibt bei Gefahr aus der Hinterleibsspitze ein oberflächenaktives Sekret ab und „schießt“ dann übers Wasser. Die Ursache ist der **Marangoni-Effekt**. Hinter dem Käfer sinkt die Oberflächenspannung, vorn bleibt sie hoch, und die Oberfläche zieht ihn nach vorn. Bekannt ist das auch vom Kampfer- oder Seifenboot.

So funktioniert der Köder:
- Im Hinterleib sitzt ein **Tank (~0,35 ml)**, gefüllt mit **40%igem Trinkalkohol** (Korn, Wodka).
- Ein **Baumwolldocht** führt durch eine der drei Heckdüsen. Er gibt den Alkohol langsam **an der Wasserlinie** ab.
- Der Käfer ruckelt dann von selbst über die Oberfläche, und zwar schubweise, wie ein lebendiges, gestrandetes Insekt.

Fischen lässt er sich so: Auswerfen und die Schnur locker liegen lassen. Der Käfer **wandert und zuckt im Stillstand**. Gerade vorsichtige Döbel, Rotfedern und Forellen akzeptieren Oberflächenköder, die sich ohne Schnurzug bewegen, viel eher.

**Lenkung:** Es gibt drei Düsen (Mitte, links 32°, rechts 32°). Der Docht steckt in einer davon, die beiden anderen werden mit Stücken von 1,75-mm-Filament verschlossen.
- Mittlere Düse: geradeaus.
- Seitliche Düse: **Kreisbahn**. Damit „kreiselt“ der Käfer vor einer Krautkante.

## Was ist neu?
- **Kernidee:** Der erste Köder mit **Marangoni-Eigenantrieb**. Die Bewegung kommt von einem Oberflächenspannungs-Gefälle, das der Köder selbst erzeugt. Über die Düsenwahl lässt sich die Richtung einstellen.
- **Abgrenzung:**
  - Köder 006 „Windmotte“ wird vom **Wind** angetrieben, über einen Rotor, der die Beine zupft.
  - [US6113895](https://patents.justia.com/patent/6113895) heißt zwar „surface active lure“, meint aber einen Gummiköder, der sich mit Emulgatoren auflöst und Lockstoffe freisetzt. Einen Antrieb hat er nicht.
  - Ein Marangoni-Antrieb ist nur für **Spielzeugboote** beschrieben: [US5213616](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/5213616).
  - Federgetriebene Köder (z. B. [US4674223](https://patentimages.storage.googleapis.com/5d/db/e5/8a5df93e7f7a56/US4674223.pdf)) arbeiten mechanisch.
- **Recherche (11.12.2026):**
  - „self-propelled fishing lure surfactant Marangoni camphor“ fand nur Physik-Literatur, zum Beispiel:
    - [Ender & Kierfeld, Marangoni-Boote](https://arxiv.org/pdf/2012.14433)
    - [EPJE 2021 zu Stenus/Velia](https://link.springer.com/10.1140/epje/s10189-021-00035-8)
    - [OIST Kampfer-Studie](https://oist.jp/sites/default/files/2024-03/nnp_2018-01.pdf)
  - Die Patentsuche „surface tension propelled lure“ ergab keinen Köder.
  - Verworfen in dieser Runde:
    - Galvanischer „Bioelektrik“-Köder für Welse, schon patentiert: [US4970808](https://patents.google.com/patent/US4970808), [US7240453](https://patents.google.com/patent/US7240453), [US 2016/0242398](https://patents.justia.com/patent/20160242398)
    - Gömböc-Stehauf-Jig: Ein homogener Gömböc bringt nichts, weil Stand-up-Jigs mit Gewicht dasselbe leisten.

## Physik in Zahlen
**Antrieb:** Die Kraft ist F ≈ Δγ · b. Dabei ist Δγ der Unterschied der Oberflächenspannung (Wasser 72 mN/m, Alkoholfilm am Heck ~35 mN/m, wirksam ≈ 10–20 mN/m) und b die Breite der Heckspitze, ≈ 6–7 mm.

| Größe | Wert |
|---|---|
| Schub | ≈ 60–130 µN |
| Unterwasser-Stirnfläche inkl. Kiel | ≈ 2,4 cm², c_w ≈ 0,5 |
| Endgeschwindigkeit frei | **≈ 3–5 cm/s**, schubweise (Film reißt ab und baut sich neu auf) |
| Laufzeit pro Füllung | Schätzung 2–6 min (Docht-Dicke und Belüftungsloch im Stopfen steuern den Fluss) |

Die liegende Schnur bremst zusätzlich. Realistisch sind **Wanderungen von einigen Dezimetern** und ein zuckendes „Krabbeln“. Bei Wellengang und auf Gewässern mit natürlichem Oberflächenfilm (Pollen, Algen) wird der Effekt schwächer, am besten wirkt er auf glattem Wasser.

**Schwimmlage** (hydrostatisch berechnet, PETG massiv, Haken Gr. 8 + 0,8-mm-Draht):

| Tankfüllung | Masse | Wasserlinie (über Teilungsmitte) | eingetaucht | GM (Kippstabilität) |
|---|---|---|---|---|
| leer | 7,0 g | +4,2 mm | 84 % | +2,3 mm |
| halb | 7,1 g | +4,5 mm | 86 % | +2,2 mm |
| voll | 7,3 g | +4,8 mm | 89 % | +2,0 mm |

- Die Düsen liegen bei z = +4,4 mm, also **genau an der Wasserlinie**. Deshalb ist der Hinterleib wie beim echten Kurzflügler hochgebogen.
- Der Käfer liegt tief im Wasser wie ein echter, durchnässter Käfer; der Rücken ragt ~4 mm heraus.
- Die Trimmung ist ausgeglichen: Schwerpunkt bei x = −2,9 bis −3,5 mm, Auftriebszentrum bei −2,9 mm.
- Der Auftrieb kommt aus **drei geschlossenen Luftkammern** (3,0 ml) mit Giebeldecken. Die sind beim Liegenddruck stützfrei. Die minimale Wand beträgt 1,17 mm (geprüft per Abstandsanalyse).

Physik-Check:
- Beide Hälften und der Stopfen sind wasserdicht, haben saubere Volumen und bestehen aus je einem zusammenhängenden Körper (trimesh).
- Düsen- und Einfüllkanal sind frei und erreichen den Tank (Strahltest).

## Steckbrief
| | |
|---|---|
| Kategorie | Oberflächenköder / Insekt, selbstfahrend |
| Zielfisch | Döbel, Rotfeder, Aland, Forelle, Rapfen (Sommer, Oberfläche) |
| Länge | 54 mm (Käfer), Breite 20 mm |
| Gewicht | ≈ 7,0 g leer, 7,3 g befüllt |
| Verhalten | schwimmend, tief im Film; wandert und kreiselt von selbst |
| Technik | Auswerfen, Schnur locker, den Käfer laufen lassen; ab und zu einen kurzen Zupfer geben. Mit Pose oder Bombarde auch auf Distanz. |

## Druckeinstellungen
- **Hälften** `right` und `left`:
  - Teilungsfläche aufs Bett, ohne Stützen.
  - **PETG**, weil es alkoholbeständig ist. PLA quillt mit der Zeit.
  - 3 Perimeter, 0,2 mm Schichthöhe, 100 % Füllung (die Wände sind ohnehin nur 1,2 mm dick).
- **Stopfen** `plug`: Kopf nach unten, PETG oder TPU 95A. Das Belüftungsloch Ø 0,6 mm drosselt den Fluss; für schnelleren Lauf auf 0,8 mm aufbohren.

## Teile & Montage
**Stückliste:**
- 1 × `stl/013-kurzfluegler-right.stl`
- 1 × `stl/013-kurzfluegler-left.stl`
- 1 × `stl/013-kurzfluegler-plug.stl`
- 90 mm Edelstahldraht 0,8 mm, 1 Einzelhaken Gr. 8 (schonhakig, Widerhaken angedrückt), 1 Sprengring
- 3 Stück 1,75-mm-Filament (Passstifte) + 2 Stück als Düsenstopfen
- Baumwollgarn (Häkelgarn, ~1,5 mm) als Docht
- 2 × 0,5-mm-Mono als Fühler
- 2-K-Epoxid (wasser- und alkoholfest)

**Montage:**
1. Passstifte einsetzen, den Draht in die Kielrinne legen, vorn eine Schnuröse und hinten eine Hakenöse biegen.
2. Die Hälften mit Epoxid **dicht** verkleben, denn Tank und Luftkammern müssen dicht sein. Nach dem Aushärten unter Wasser tauchen und prüfen, dass keine Bläschen aufsteigen.
3. Einen Docht von 15 mm Länge so in die gewünschte Düse ziehen, dass 5 mm im Tank und 3 mm außen hängen. Die anderen Düsen mit Filamentstücken verschließen.
4. Fühler einkleben (2 × 20 mm Mono).
5. **Befüllen am Wasser:** Mit einer Pipette oder Spritze 0,35 ml Korn ins Einfüllloch geben und den Stopfen eindrücken.

**Hinweise:**
- Nur **reinen Trinkalkohol** verwenden. Er ist in diesen Mengen (wenige Tropfen pro Stunde) biologisch abbaubar und verdunstet.
- **Keine Seife, kein Spülmittel, kein Kampfer.** Die wirken zwar stärker, belasten aber das Gewässer.
- Lokale Gewässerordnung beachten.

## Parameter (Auszug aus der .scad)
| Parameter | Standard | Wirkung |
|---|---|---|
| `s` | 1,9 | Gesamtgröße (alle Maße skalieren mit) |
| `prof` | 7 Stationen | Körperform inkl. hochgebogener Hinterleib (5. Spalte) |
| `wall` | 1,2 | Wandstärke der Hohlkammern |
| `tank` | −18,2 … −13,9 mm | Tankgröße → Laufzeit |
| `noz_z`, `noz_ang` | 4,4 mm / 32° | Düsenhöhe (Wasserlinie) und Kurvenradius |
| `noz_d` | 1,8 | Düsen-Ø für Docht/Filamentstopfen |
| `fill_d` | 2,6 | Einfüllloch / Stopfen |
