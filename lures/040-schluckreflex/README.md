# 040 – Schluckreflex

![Vorschau: schlanker Twitchbait, Ventilöffnung am Kinn](preview.png)
![Längsschnitt: Druckglocke im Kopf (oben Luft, unten Lockstoff), Kapillare (gold) durch den Boden, schräger Kanal zum Entenschnabelventil am Kinn, 2× Wolfram, Durchgangsdraht über die Glocke](mechanik.png)

## Konzept
Ein Köder, der seinen Lockstoff **genau in dem Moment abgibt, in dem ein Fisch ihn einsaugt**, und sonst nie.

Viele Raubfische (Barsch, Schwarzbarsch, Döbel, Forelle, Zander) fressen durch **Saugschnappen**: Sie reißen das Maul auf und erzeugen in wenigen Millisekunden einen kräftigen Unterdruck. Im Kopf des Köders sitzt eine nach unten offene **Druckglocke**, oben mit ≈1 ml Luft, unten mit ≈0,9 ml flüssigem Lockstoff. Zwei Wege führen nach außen:

1. **Kapillare** (Dosiernadel 22G, 6 mm lang): Sie gleicht **langsame** Druckänderungen aus, mit einer Zeitkonstante von ≈80–95 ms. Dazu gehören Tiefenwechsel, Strömungsdruck beim Einholen und Absinken.
2. **Entenschnabelventil am Kinn**: Es öffnet erst ab ≈2 kPa Überdruck innen.

Beim normalen Führen bleibt der Druckunterschied klein, und das Ventil bleibt zu. Beim **Biss** fällt der Außendruck schneller, als die Kapillare nachkommt. Die Luft in der Glocke dehnt sich aus, das Ventil öffnet und spritzt einen Stoß Lockstoff direkt ins Maul des Fisches. Das ist ein **mechanischer Hochpass**, nach demselben Prinzip wie das Kapillar-Variometer im Segelflugzeug.

## Was ist neu?
- **Kernidee:** Die Lockstoffabgabe wird durch die **Druckänderungsrate** ausgelöst, also durch die Saugschnapp-Signatur des Bisses: Luftpolster (Nachgiebigkeit) + Kapillare (Widerstand) bilden einen RC-Hochpass, dahinter sitzt ein Schwellventil.
- **Abgrenzung (Markt-Check):**
  - Duftköder geben Lockstoff passiv ab ([US4602453](https://patents.google.com/patent/US4602453), [US5155947](https://patents.google.com/patent/US5155947): Spülung durch Anströmung beim Schleppen mit Rückschlagventil gegen Verlust, [US6115956](https://patents.google.com/patent/US6115956)).
  - Andere geben ihn über Innendruck mit einstellbarem Ventil ab ([US5321906](https://patents.google.com/patent/US5321906), [US7448159](https://patents.google.com/patent/US7448159)).
  - [US6412214](https://patents.google.com/patent/US6412214) löst die Abgabe durch einen **Ruck des Anglers** aus.
  - Weitere Lockstoff-Köder ohne Bisserkennung: [US6393756](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/6393756), [US12495779](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/12495779).
  - Eine Auslösung durch das **Einsaugen des Fisches**, mit Unterscheidung schneller von langsamen Druckänderungen, fand ich nicht.
- **Verworfen** (in dieser Runde):
  - Druckgesteuerter Tiefenregler: gibt es ([US3973350](https://patents.google.com/patent/US3973350A/en), [US9738361](https://patentimages.storage.googleapis.com/f4/25/2e/eae5d6233efc72/US9738361.pdf)).
  - Brausetabletten-Pulser: gibt es ([US4038773](https://patents.justia.com/patent/4038773), [US2910800](https://patents.google.com/patent/US2910800)).
  - Kugelkaskade (Galilei-Kanone) als Rassel: nur ≈2,5-fache Geschwindigkeit, kaum lauter.
  - Lichtleiter-Auge: gibt es ([US7520085](https://patents.google.com/patent/US7520085)).

## Physik in Zahlen
| Größe | Wert |
|---|---|
| Glocke gesamt / Luft / Lockstoff | 1,97 ml / ≈1,0 ml / ≈0,9 ml |
| Kapillare (Dosiernadel 22G, Innen-Ø 0,41 mm, 6 mm) | R = 8μL/(πr⁴) ≈ 8,6·10⁹ Pa·s/m³ |
| Nachgiebigkeit Luft C = V/p | ≈0,9–1,1·10⁻¹¹ m³/Pa → **τ = R·C ≈ 80–95 ms** |
| Ventil-Öffnungsdruck | ≈2 kPa (Mini-Entenschnabelventil aus Silikon, oder TPU-Schlitzventil) |
| Langsame Störungen: Rate × τ | Absinken/Anheben 0,3 m/s → 3 kPa/s → ≈0,3 kPa; harter Jig-Hub 1 m/s → ≈0,9 kPa → **Ventil bleibt zu** |
| Staudruck beim Einholen 1 m/s | ≈0,5 kPa, langsam veränderlich → wird ausgeglichen |
| Twitch 50 m/s², Flüssigkeitssäule ≈7 mm | ≈0,35 kPa → bleibt zu |
| Biss: Unterdruck beim Saugschnappen | Je nach Art und Größe einige bis einige zehn kPa in ≈10–40 ms (Größenordnung aus der Literatur zur Saugschnapp-Ernährung; artabhängig, nicht selbst gemessen). |
| Abgabe pro Biss ΔV ≈ V_Luft·(Δp − p_öffnen)/(κ·p) | 5 kPa → ≈0,02 ml; 20 kPa → ≈0,12 ml. Ein Vorrat reicht für etwa 10–40 Bisse. |
| Masse / Auftrieb (3 Perimeter + 30–40 % Gyroid ≈ 75 % Material) | ≈13,3 g / 13,1 g → **nahezu schwebend, −0,1 g** |
| Lage in Ruhe | ≈ +3° (fast waagerecht); Auftriebsmitte ≈1 mm über dem Schwerpunkt |

Nach einer Abgabe strömt durch die Kapillare langsam Wasser nach. Das Luftvolumen und damit Auftrieb und Empfindlichkeit stellen sich wieder ein, nur der Lockstoff wird mit jedem Biss etwas verdünnt.

## Steckbrief
| | |
|---|---|
| Kategorie | Twitchbait / Suspender mit Lockstoff-Ventil |
| Zielfisch | Barsch, Schwarzbarsch, Döbel, Forelle, Zander (Saugschnapper) |
| Länge / Gewicht | 75 mm / ≈13 g (befüllt) |
| Laufverhalten | Neutraler, fast schwebender Twitchbait. In der Pause steht er still. Beim Biss bekommt der Fisch einen Geschmacksstoß ins Maul und hält länger fest. |

## Druckeinstellungen
- PLA oder PETG, 0,2 mm Schichthöhe, **3 Perimeter, 30–40 % Gyroid**, 4 Boden- und Deckschichten.
- Teile:
  - `stl/040-schluckreflex-right.stl`, `stl/040-schluckreflex-left.stl`: flach auf der Teilungsfläche, **ohne Stützen**. Glocke, Kanäle und Sitze sind Halbkanäle.
  - `stl/040-schluckreflex-valve.stl`: optionales Ersatzventil aus TPU 95A, stehend, 0,12 mm Schichthöhe. Nach dem Druck die Kuppel mit einer Klinge **kreuzweise 2 mm** einschlitzen. Ein gekauftes Silikon-Entenschnabelventil ist reproduzierbarer.

## Teile & Montage
1. **Dichtigkeit ist entscheidend:** Die Glocke muss bis auf Kapillare und Ventil luftdicht sein. Beide Hälften entlang der Glocke dünn mit 2K-Epoxid verkleben und nach dem Aushärten den Glockenbereich innen nicht berühren.
2. Durchgangsdraht Ø1,2 mm nach `wpath` biegen: Schnuröse an der Nase, über die Glocke, Bauchöse (x = −6), Schwanzöse. Zusammen mit 2× Wolfram Ø4 in eine Hälfte legen, fünf Pins setzen und verkleben.
3. **Kapillare:** Eine Dosiernadel 22G (stumpf, Außen-Ø 0,72 mm) auf 6 mm kürzen, entgraten und von unten in die Bohrung bei x = 10 kleben, bündig mit Glockenboden und Bauch. Die Nadel nicht verkleben (vorher durchblasen).
4. **Befüllen:** Den Köder auf den Rücken legen und mit einer Spritze ≈0,9 ml Lockstoff durch den Ventilsitz einfüllen. Wasserlöslich und dünnflüssig, z. B. Salz-/Aminosäure-Lösung, Krill- oder Fischextrakt; kein zähes Gel, das verstopft die Kapillare. Dann das Ventil einsetzen (Silikon: einkleben mit Silikonkleber; TPU: eindrücken und mit Sekundenkleber sichern) und den Köder umdrehen. Die Luft steigt in die Glocke.
5. **Test im Glas:** Den Köder unter Wasser halten und eine Spritze am Kinn schnell ziehen (Unterdruck). Ein Wölkchen muss austreten. Ein langsames Ab- und Auftauchen darf nichts abgeben.
6. Haken über Sprengringe an Bauch- und Schwanzöse. Ein **Einzelhaken** an der Bauchöse empfiehlt sich: Der Fisch saugt den Kopf ein, der Haken sitzt kurz dahinter.

## Parameter
| Parameter | Bedeutung |
|---|---|
| `bell_x`, `bell_y`, `bell_z` | Glockengröße (Luft- und Lockstoffvorrat) |
| `cap_x`, `cap_d` + Nadelwahl | Zeitkonstante τ: 21G ≈35–40 ms (empfindlicher gegen Jig-Hübe), 22G ≈80–95 ms (empfohlen), 23G ≈170–200 ms |
| `v_from`, `v_to`, `v_d`, `v_seat_l` | Lage und Sitz des Ventils |
| `balls` | Trimm (Wolfram unter der Glocke) |

**Geprüft:**
- Alle STLs sind wasserdicht (watertight), gültige Volumenkörper und jeweils ein Körper.
- Wandstärke ≥1,2 mm überall, außer an den beabsichtigten Öffnungen (Ventilsitz, Ösen, Pins, Kapillarbohrung) und an der Bauchöse (1,18 mm). Gemessen mit 16 000 Stichproben.
- Trimm berechnet: fast waagerecht, nahezu schwebend.

## Offene Punkte
- Der reale Öffnungsdruck des Ventils und die Saugdrücke der Zielfische bestimmen, ob der Köder bei *jedem* Biss abgibt. Bei Hecht (eher Schnapp- als Saugbeißer) wirkt er schwächer.
- Beim Aufschlag nach dem Wurf (kurz sehr hohe Verzögerung) kann ein kleiner Stoß austreten.
- Verdünnung und Haltbarkeit des Lockstoffs: Nach einigen Bissen nachfüllen.
- Die Kapillare kann durch Algen oder Sand verstopfen. Ab und zu mit Wasser durchspülen.
- Lokale Fischereivorschriften zu Lockstoffen beachten.

## Ideen für Varianten
- **Farbstoff statt Lockstoff:** Eine rote Wolke („Blut“) beim Biss als Test und Show-Effekt im Aquarium.
- **Zwei Kammern:** eine Glocke für Saugbisse und eine zweite, langsamere (τ ≈ 1 s) für eine schwache Duftspur nur beim Aufsteigen.
- **Gummifisch-Version:** Die Glocke als Kopfinsert für Softbaits, das Ventil im Maul.

*Lizenz: CC BY-SA 4.0*
