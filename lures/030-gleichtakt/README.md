# 030 – Gleichtakt

![Vorschau](preview.png)
![Draufsicht: Koppelsteg mit vier Schwarm-Löffeln, dahinter der Außenseiter mit Haken](mechanik.png)

## Konzept
Ein Schwarm-Gespann, das gezielt den **Außenseiter-Effekt** ausnutzt. Raubfische greifen in einem Schwarm bevorzugt das Tier an, das *anders* aussieht oder sich *anders* bewegt. Gleichförmige Schwärme verwirren den Räuber (Verwirrungseffekt), ein einzelner Ausreißer wird zum Ziel.

- **Der Schwarm:** Vier hakenlose Mini-Löffel hängen mit Sprengringen an den Stielen eines gemeinsamen, frei hängenden **Koppelstegs**. Jeder Löffel taumelt selbsterregt. Über die Bewegung des leichten Stegs koppeln sie mechanisch, so wie Huygens' Pendeluhren an einer gemeinsamen Wand oder Metronome auf einem beweglichen Brett. Sie **laufen sich in einen gemeinsamen Takt ein**.
- **Der Außenseiter:** Der einzige Köder mit Haken hängt an einem Vorfach hinter der Stegmitte. Er ist **nicht gekoppelt**, stärker gekrümmt (R 36 statt 55 mm) und hat deshalb einen anderen Takt und einen weiteren Ausschlag. Er läuft also **zwangsläufig aus dem Takt**, und zwar genau so, wie Räuber es als Schwäche lesen.

Bei Umbrella- bzw. Alabama-Rigs zappeln die Teaser dagegen unabhängig voneinander, und der Schwarm wirkt ungeordnet. Hier ist die Ordnung das Werkzeug.

## Was ist neu?
- **Kernidee:** Synchronisation selbsterregter Löffel über einen gemeinsamen, beweglichen Koppelsteg (Huygens-Kopplung) zu einem phasengleichen Schwarm. Dazu kommt ein bewusst ungekoppelter Hakenköder mit anderer Eigenfrequenz als Ausreißer.
- **Abgrenzung:**
  - Umbrella-Rigs ([Übersicht](https://www.in-fisherman.com/editorial/umbrella-rigs/154044), z. B. Yumbrella, Booyah Boo Rig) setzen den Hakenköder länger in die Mitte. Ihre Teaser schwingen aber ungekoppelt und regellos.
  - Die Jagdszene (011) zeigt eine Verfolgung, kein synchrones Kollektiv.
  - Einen Köder, der die Synchronisation als Gestaltungsmittel nutzt, habe ich nicht gefunden.
- **Verhaltensbiologie:**
  - Landeau & Terborgh (1986), *Oddity and the 'confusion effect' in predation*, Animal Behaviour 34:1372–1380: Forellenbarsche fingen in gleichförmigen Elritzenschwärmen schlecht und Ausreißer sofort.
  - Ioannou, Guttal & Couzin (2012), *Predatory fish select for coordinated collective motion in virtual prey*, Science 337:1212–1215: Räuber attackieren bevorzugt Beute, die sich nicht koordiniert mit der Gruppe bewegt.
- **Verworfen in dieser Runde:**
  - Wurfenergie-Speicher (Propeller zieht im Flug eine Feder auf): zu nah an [US 6,631,581](https://patents.google.com/patent/US6631581), wo der Propeller beim Einholen eine Feder spannt und sie in der Pause entlädt.
  - Auxetischer Körper: schon als Köder 016 Pulsfisch im Katalog.
  - Köder mit eingebautem Maximaltiefen-Schreiber: Das Prinzip gibt es als Schnurgerät ([US 5,191,719](https://patents.google.com/patent/US5191719)).

## Physik in Zahlen
**Löffel:**

- 42 × 15 mm Fischsilhouette, 1,2 mm PETG, hochkant gedruckt mit Längskrümmung.
- Schwarm-Löffel R = 55 mm, Außenseiter R = 36 mm.
- Die tiefere Krümmung bringt mehr Ausschlag und, nach Erfahrung mit Löffeln, einen um etwa 20–30 % langsameren Takt. Der Außenseiter läuft also nicht nur phasen-, sondern auch frequenzverschoben.

**Kopplung:**

- Die Stiele sind steif (Querfedersteifigkeit ≈ 0,55 N/mm gegenüber ≈ 0,03 N Seitenkraft eines Löffels bei 0,6 m/s). Die Kopplung läuft daher über die **Bewegung des frei hängenden Stegs**.
- Steg ≈ 1,6 g gegen 4 × 0,7 g Löffel. Die Massen sind ähnlich, das entspricht bei Huygens-Systemen einer kräftigen Kopplung.
- **Abstimmung:**
  - Laufen die Löffel nicht im Takt, den Steg dünner und leichter drucken (`bar_t`), dann ist die Kopplung stärker.
  - Erstarren sie gemeinsam, den Steg schwerer machen.

**Gewicht:** 4 Löffel 2,9 g, Außenseiter 0,8 g, Steg 1,6 g, Sprengringe und Haken ≈ 0,9 g. Zusammen **≈ 6,2 g**. Zum Werfen ein Vorschaltblei von 5–15 g vor die Stegöse setzen.

## Steckbrief
| | |
|---|---|
| Kategorie | Schwarm-Gespann / Teaser-Rig (Löffel) |
| Zielfisch | Barsch, Zander, Rapfen, Forelle; im Meer Makrele, Wolfsbarsch |
| Abmessungen | Steg 59 mm breit, Gespann ≈ 180 mm lang |
| Gewicht | ≈ 6,2 g (+ Vorschaltblei) |
| Aktionsprinzip | Huygens-Synchronisation: vier hakenlose Löffel takten über einen frei hängenden Koppelsteg ein; ein ungekoppelter Hakenlöffel mit anderer Krümmung läuft als Ausreißer aus dem Takt (Außenseiter-Effekt) |
| Führung | Gleichmäßig einholen oder schleppen (0,4–1 m/s), damit der Schwarm einlaufen kann. Kurze Spurts bringen den Takt durcheinander, und er findet sich danach wieder. |

## Druckeinstellungen
- **Löffel:** PETG, **hochkant** wie exportiert (Krümmung in der Druckebene), 0,2 mm Schicht, 100 % Infill, Brim.
- **Steg:** PETG, flach, 100 % Infill.
- **Hinweis:** In manchen Gewässern sind Mehrköder-Systeme nur mit *einem* Haken erlaubt. Genau so ist dieses Gespann gebaut. Die Regeln vor Ort trotzdem prüfen.

## Teile & Montage
| Datei | Material | Anzahl |
|---|---|---|
| `stl/030-gleichtakt-bar.stl` | PETG | 1 |
| `stl/030-gleichtakt-teaser.stl` | PETG (silber/weiß) | 4 |
| `stl/030-gleichtakt-odd.stl` | PETG (Kontrastfarbe, z. B. gold/rot) | 1 |

Zusätzlich nötig:

- 6 Sprengringe Gr. 1;
- Vorfach 10–15 cm (Fluorocarbon 0,30 mm);
- 1 Drilling Gr. 10 oder Einzelhaken;
- Klebeaugen Ø3;
- Wirbel und Vorschaltblei.

Montage:

1. Die Schwarm-Löffel mit Sprengringen an die vier Stielösen hängen.
2. Vorfach an die mittlere hintere Öse knoten und den Außenseiter mit Haken an der Schwanzöse daran hängen. Länge so wählen, dass er etwa 5 cm hinter den Schwarm-Löffeln läuft.
3. **Test:** Im klaren Wasser ziehen. Nach ein paar Schwingungen sollten die vier Löffel im Gleichtakt blitzen.

## Parameter
| Parameter | Bedeutung | Standard |
|---|---|---|
| `R_teaser`, `R_odd` | Krümmung Schwarm / Außenseiter (Takt und Ausschlag) | 55 / 36 mm |
| `bar_t` | Stegdicke: Stegmasse und Kopplungsstärke | 2,5 mm |
| `span` | Stiel-Positionen | ±9 / ±27 mm |
| `L`, `H`, `t` | Löffelmaße | 42 / 15 / 1,2 mm |

**Geprüft:** Alle drei STLs sind wasserdicht und bestehen aus je einem Körper.

## Ideen für Varianten
- Außenseiter mit „verletzter“ Asymmetrie (einseitig gekrümmt), der zusätzlich kippt.
- Fünfer-Steg in V-Formation wie ein echter Jagdschwarm.

*Lizenz: CC BY-SA 4.0*
