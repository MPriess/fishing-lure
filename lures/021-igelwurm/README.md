# 021 – Igelwurm

![Vorschau](preview.png)

## Konzept
Ein Egel bzw. Wurm aus TPU. Sein Mittelteil ist ein **Kirigami-Band**: ein flaches Band mit 27 Reihen versetzter Querschnitte.

- **Im Ruhezustand** (lockere Schnur, Absinken, Pause) liegt das Band glatt und schlank wie ein Egel.
- **Beim Ruck** zieht die Schwanzschaufel am Band. Ab etwa 3 % Dehnung knicken die Stege zwischen den Schnitten **aus der Ebene aus** und stellen sich als schräge Schuppen auf (*buckling-induced kirigami*).

Mit den aufgestellten Schuppen wird der Wurm breit und stachelig wie ein Igel. Er glitzert an jeder Schuppenkante und bremst sich selbst stark ab. Lässt der Zug nach, legen sich die Schuppen wieder an.

So entsteht im Takt der Rucke ein Wechsel aus **glatt–gesträubt–glatt**. Diese Bewegung kommt nicht aus einem Gelenk oder Paddelschlag, sondern aus einer Formänderung der Haut.

## Was ist neu?
- **Kernidee:** Eine Kirigami-Haut mit Ausknick-Schnitten als Köderkörper. Zugspannung schaltet die Oberfläche von glatt auf geschuppt bzw. stachelig um, reversibel und ohne Gelenk. Ein flach gedrucktes Band wird erst unter Last dreidimensional.
- **Abgrenzung:**
  - Weichplastikköder bewegen sich über Schwanz oder Paddel und behalten ihre Oberfläche.
  - „Haarige“ Köder (Fransen, Silikonröcke) sind immer gleich buschig.
  - Der Pulsfisch (016) nutzt ein auxetisches Gitter, das sich **in der Ebene** aufweitet. Beim Igelwurm klappen die Stege **aus der Ebene heraus**: ein anderer Mechanismus mit anderem Effekt (Textur, Reflexe, Bremswirkung).
  - Kirigami-Häute kennt man aus der Soft-Robotik (Schlangenroboter, rutschfeste Sohlen), nicht aus der Köderwelt.
- **Recherche:**
  - „kirigami fishing lure soft bait scales pop out when stretched“: kein Köder gefunden. Treffer gab es nur zu [Harvard/Wyss: Snake-inspired robot uses kirigami](https://wyss.harvard.edu/snake-inspired-robot-uses-kirigami-to-move), [Kirigami-Schuhsohlen](https://www.snexplores.org/article/shape-shifting-cuts-give-shoes-a-better-grip), [EPFL: Stretchable Kirigami](https://infoscience.epfl.ch/record/277287/files/Stretchable%20Kirigami.pdf) und [arXiv 1604.06876](https://pdf.arxiv.org/pdf/1604.06876).
  - Laut Literatur sorgen Trägerschichten, Krümmung oder Zusatzrillen für eine bevorzugte Aufklapprichtung. Beim Igelwurm ist die Richtung bewusst nicht vorgegeben, die Schuppen kippen abwechselnd.
- **Verworfen in dieser Runde:**
  - Wobbler mit Druckdose, die die Tauchschaufel verstellt (selbstregelnde Lauftiefe): [US 9,738,361](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/9738361) (Balg + Tauchruder) und [US 3,973,350](https://patents.google.com/patent/US3973350).
  - Delfinsprung-Köder (Porpoising): [US 2,758,409](https://patents.google.com/patent/US2758409A) und [US 4,141,171](https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/4141171).

## Physik in Zahlen
Grobe Steifigkeitsabschätzung für TPU 85A mit E ≈ 10 MPa:

- **Geometrie:**
  - Steg (in Zugrichtung) δ = 1,2 mm;
  - Schnittlänge 6 mm, Gelenk 1 mm;
  - 27 Reihen auf 50 mm.
- **Einzelsteg:** beidseitig eingespannter Biegebalken mit k = 192·E·I/L³.
- **Band:** Reihen in Serie, je 2 Stege parallel.

| Band | Steifigkeit | Kraft für ≈ 3 % (1,5 mm) | Schaufel (14 × 16 mm, cw ≈ 1,2) zieht so viel ab |
|---|---|---|---|
| `soft` t = 0,5 mm | ≈ 0,047 N/mm | ≈ 0,07 N | **≈ 0,7 m/s** |
| `hard` t = 0,7 mm | ≈ 0,066 N/mm | ≈ 0,10 N | **≈ 0,9 m/s** |

Gleichmäßiges Einkurbeln mit 0,3–0,5 m/s lässt das Band also glatt. Ein kräftiger Rutenruck (Spitze kurz 1–2 m/s) stellt die Schuppen auf.

Ausknicken statt Verbiegen in der Ebene setzt dünne Stege voraus (t/δ ≈ 0,4–0,6). Beide Varianten liegen in diesem Bereich.

Die Werte sind Abschätzungen. Je nach TPU-Härte und Druckbild verschiebt sich die Schwelle. Deshalb gibt es zwei Bänder.

**Gewicht und Auftrieb:**

| | Wert |
|---|---|
| TPU | 3,1–3,2 cm³ → ≈ 3,8 g |
| Stahlkugel Ø5 im Kopf | 0,5 g |
| Gesamt | ≈ 4,3 g |
| Abtrieb | ≈ +1,1 g (+ Haken) |

Der Wurm sinkt langsam. Für mehr Tiefe ein Bullet-Blei (Texas) davor setzen.

## Steckbrief
| | |
|---|---|
| Kategorie | Wurm/Egel (Softbait aus TPU) |
| Zielfisch | Barsch, Zander, Forelle, Döbel |
| Länge | 75 mm (Kopf 20, Kirigami-Band 50, Schaufel) |
| Gewicht | ≈ 4,3 g, langsam sinkend |
| Aktionsprinzip | Kirigami: Zug stellt Schuppen auf (Ausknicken der Stege), Durchhang legt sie wieder flach |
| Führung | Jiggen/Faulenzen mit kräftigen Rucken, Twitchen; bei Dauerzug ab ≈ 0,7 m/s dauerhaft gesträubt |

## Druckeinstellungen
- **Material:** TPU 85A–95A. Weich (85A) senkt die Schaltschwelle.
- **Lage:** flach aufs Bett, ohne Stützen. Die Schaufel steht senkrecht.
- **Schicht:** 0,1 mm. `soft` hat 5 Lagen, `hard` 7 Lagen.
- **Kerben und Wände:**
  - Schnittbreite 0,6 mm: Düse 0,4 mm, langsam (≤ 20 mm/s), Retract klein halten.
  - Fädchen in den Schnitten nach dem Druck mit dem Cutter entfernen. Jeder geschlossene Schnitt blockiert seine Schuppen.
  - Kopf mit 2–3 Wänden und 30 % Infill.

## Teile & Montage
| Datei | Material | Anzahl |
|---|---|---|
| `stl/021-igelwurm-soft.stl` | TPU | 1 (Band 0,5 mm) |
| `stl/021-igelwurm-hard.stl` | TPU | 1 (Band 0,7 mm) |

Zusätzlich nötig:

- Edelstahldraht Ø1,0–1,2 mm;
- Stahlkugel Ø5 mm;
- Haken: Einzelhaken Gr. 4–1 als Bauchhaken. Optional ein kleiner Drilling am Schwanz, an weichem Stahlvorfach mit **Durchhang** vom Kopf aus. Das Vorfach darf nie straff sein, sonst sperrt es das Band.

Montage:

1. Die Kugel von unten durch die Ø3,5-Öffnung in die Kopftasche drücken. Das TPU gibt nach.
2. Den Draht von vorn einschieben, bis er unten aus dem Kopf kommt. Vorn eine Zugöse biegen, unten einen Haken-Hänger.
3. Am Kopf einen Tropfen Sekundenkleber für TPU an den Draht geben.

## Parameter
| Parameter | Bedeutung | Standard |
|---|---|---|
| `t` | Banddicke (Schaltschwelle ∝ t) | 0,5 / 0,7 mm |
| `W`, `K` | Bandbreite/-länge | 16 / 50 mm |
| `Lc`, `hinge`, `delta`, `kerf` | Schnittlänge, Gelenk, Steg, Schnittbreite (Schwelle ∝ δ³/Lc³) | 6 / 1 / 1,2 / 0,6 mm |
| `pad_W`, `pad_H`, `pad_t` | Schwanzschaufel (größer → schaltet früher) | 18 / 16 / 1,4 mm |
| `ball_d`, `wire_z` | Ballast, Drahthöhe | 5 / 7 mm |

**Geprüft:**

- Beide STLs sind wasserdicht und bestehen aus je einem Körper.
- Wandstärken:
  - Kugeltasche ≥ 2,0 mm;
  - Drahtkanal ≥ 1,0 mm;
  - Abstand Kugel–Draht 1,0 mm.

## Ideen für Varianten
- Schnitte mit einseitiger Kerbrille, damit alle Schuppen nach oben klappen: Rückenkamm statt Igel.
- Das Kirigami-Band um einen Rundkörper gewickelt: Röhren-Kirigami, ein Schlauch, der sich bei Zug aufbläht.

*Lizenz: CC BY-SA 4.0*
