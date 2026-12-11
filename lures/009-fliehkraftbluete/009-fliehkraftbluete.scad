// ============================================================================
// 009 – Fliehkraftblüte
// Ein Spinner-Rotor aus TPU, der seine Größe mit dem Einholtempo ändert.
// Vier Blütenblätter hängen an weichen Biegegelenken an der Nabe; in ihren
// Spitzen sitzen kleine Stahlkugeln. Langsam eingeholt bleiben die Blätter an
// der Achse angelegt (schlanke Silhouette, kleiner Druck). Je schneller der
// Rotor dreht, desto weiter schleudert die Fliehkraft die beschwerten Spitzen
// nach außen – die Blüte öffnet sich zu einer großen, blitzenden Scheibe.
// Ein Fliehkraftregler als Köder: Tempo = Profilgröße, stufenlos.
// Lizenz: CC BY-SA 4.0
// ============================================================================

part = "all";     // "all" (geschlossen + offen) | "rotor" (TPU, Druckteil)
fn   = 48;
$fn  = fn;
open_deg = 0;     // nur Vorschau: Öffnungswinkel der Blätter

// ---------- Nabe & Antrieb -----------------------------------------------------
hub_d    = 5.0;
hub_h    = 8;
bore_d   = 1.3;    // läuft frei auf 0,8-mm-Draht (TPU quillt nicht, Spiel großzügig)
vanes    = 4;      // kleine Antriebsflügel an der Nabe (geben die Drehung vor)
vane_len = 5.5;  vane_h = 6;  vane_t = 1.2;  vane_pitch = 35;   // Anstellwinkel [°]

// ---------- Blütenblätter -------------------------------------------------------
petals     = 4;
hinge_t    = 0.6;  // Dicke des Biegegelenks (weicher = öffnet früher), 1 Linie à 0,6 mm
hinge_len  = 4.0;
hinge_w    = 3.0;
petal_len  = 15;
petal_w    = 7.5;
petal_t    = 1.2;
rest_ang   = 12;   // Ruhewinkel zur Achse [°] (so wird gedruckt)
tip_d      = 6.0;  // Spitzen-Nabe für die Kugel
ball_d     = 4.0;  // Stahlkugel Ø 4 mm (≈ 0,26 g) in jeder Spitze

// ============================================================================
module vane(i) rotate([0, 0, i*360/vanes]) translate([hub_d/2 - 0.3, 0, 0])
    rotate([0, 0, 0]) rotate([vane_pitch, 0, 0]) translate([0, -vane_t/2, 0]) cube([vane_len, vane_t, vane_h / cos(vane_pitch)]);

module petal_shape() {   // in lokaler Ebene x = radial, z = entlang Blatt
    // Gelenk
    translate([-hinge_t/2, -hinge_w/2, 0]) cube([hinge_t, hinge_w, hinge_len]);
    // Blatt (tropfenförmig)
    translate([0, 0, hinge_len]) hull() {
        translate([-petal_t/2, -hinge_w/2, 0]) cube([petal_t, hinge_w, 0.1]);
        translate([-petal_t/2, 0, petal_len*0.6]) rotate([0, 90, 0]) cylinder(d=petal_w, h=petal_t);
        translate([-petal_t/2, 0, petal_len]) rotate([0, 90, 0]) cylinder(d=petal_w*0.6, h=petal_t);
    }
    // Spitzen-Nabe mit Kugelbohrung
    translate([tip_d/2 - petal_t/2, 0, hinge_len + petal_len - 1]) difference() {
        cylinder(d=tip_d, h=4.5);
        translate([0, 0, 1]) cylinder(d=ball_d + 0.15, h=5);
    }
}

module petal(i, ang) rotate([0, 0, i*360/petals + 45]) translate([hub_d/2 - hinge_t/2, 0, hub_h])
    rotate([0, ang, 0]) petal_shape();

module rotor(ang=rest_ang) {
    difference() {
        union() {
            cylinder(d=hub_d, h=hub_h);
            intersection() {
                union() for (i=[0:vanes-1]) vane(i);
                cylinder(r=hub_d/2 + vane_len, h=vane_h);
            }
            for (i=[0:petals-1]) petal(i, ang);
        }
        translate([0, 0, -1]) cylinder(d=bore_d, h=hub_h + 2, $fn=24);
    }
}

if (part == "rotor") rotor();
else {
    // links: langsam (geschlossen), rechts: schnell (offen, ~70°)
    color("orange") rotor(rest_ang);
    color("gold") translate([45, 0, 0]) rotor(70);
    for (dx=[0, 45]) color("silver") translate([dx, 0, -12]) cylinder(d=0.8, h=hub_h + 40, $fn=12);
    for (dx=[0, 45]) color("goldenrod") translate([dx, 0, -9]) sphere(d=7);   // Messing-Spinnerkörper (Zukaufteil)
}
