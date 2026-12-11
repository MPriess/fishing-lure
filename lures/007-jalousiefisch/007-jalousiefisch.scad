// ============================================================================
// 007 – Jalousiefisch
// Ein Twitchbait, dessen Mittelteil kein geschlossener Körper ist, sondern ein
// Skelett aus waagerechten Lamellen (wie eine Jalousie) und dünnen Querrippen.
// Steht der Köder aufrecht, sieht ein Raubfisch von der Seite durch ihn
// hindurch: Er ist fast unsichtbar, nur Kopf und Schwanz sind zu sehen. Rollt
// der Köder beim Twitchen um mehr als ~18°, schieben sich die Lamellen für den
// seitlichen Betrachter zu einer geschlossenen, blitzenden Fläche zusammen.
// Jeder Schlag lässt den Fisch also „auftauchen und verschwinden“ –
// ein Silhouetten-Stroboskop. Das Wasser zwischen den Lamellen rauscht dabei hörbar.
// Lizenz: CC BY-SA 4.0
// ============================================================================

part = "all";      // "all" | "right" | "left" | "lip"
fn   = 48;
$fn  = fn;

// ---------- Hülle -------------------------------------------------------------
// [x, halbe Höhe, halbe Breite]
prof = [[  2,  6, 5.0],
        [ 10, 12, 8.0],
        [ 22, 15, 8.5],
        [ 40, 15.5, 8.0],
        [ 60, 13.5, 7.0],
        [ 80, 10, 5.5],
        [ 95,  6, 3.5],
        [104,  4, 2.5]];
head_end = 24;     // bis hier massiver Kopf
tail_beg = 94;     // ab hier massiver Schwanzstiel
fin_len  = 22;  fin_h = 15;  fin_t = 2.0;

// ---------- Jalousie ----------------------------------------------------------
pitch    = 3.5;    // Lamellenabstand [mm]
slat_t   = 1.0;    // Lamellendicke (Sicht-Lücke = pitch - slat_t)
spine_t  = 2.8;    // mittlere Lamelle = Rückgrat mit Drahtkanal
rib_dx   = 14;     // Abstand der Querrippen
rib_t    = 1.2;
rim      = 0.15;   // Rücken- und Bauchleiste (Anteil der Höhe)
hook_rib = 52;     // verstärkte Rippe für die Bauch-Hakenöse
hook_rib_t = 3.0;

// ---------- Draht, Gewicht, Tauchschaufel -------------------------------------
wire_d   = 1.2;
ball_d   = 8;      // Stahlkugeln Ø 8 im Kopf
balls    = [[13.5, -4.5], [20, -6.5]];
lip_ang  = 25;     // Tauchschaufel nach unten geneigt [°]
lip_len  = 16;  lip_w = 15;  lip_t = 1.8;  lip_in = 6;   // Einstecktiefe
pins     = [[6, 4], [20, 7], [100, 0]];
pin_hole = 1.95;

// ============================================================================
module ell(p) translate([p[0], 0, 0]) scale([max(p[1], p[2]) * 0.9, p[2], p[1]]) sphere(1);
module envelope() { for (i=[0:len(prof)-2]) hull() { ell(prof[i]); ell(prof[i+1]); } }

function hh(x) = lookup(x, [for (p=prof) [p[0], p[1]]]);

module lattice() {
    n = ceil(16/pitch);
    intersection() {
        envelope();
        union() {
            for (k=[-n:n]) if (k != 0) translate([head_end - 1, -20, k*pitch - slat_t/2]) cube([tail_beg - head_end + 2, 40, slat_t]);
            translate([head_end - 1, -20, -spine_t/2]) cube([tail_beg - head_end + 2, 40, spine_t]);
            for (x=[head_end + rib_dx : rib_dx : tail_beg - 4]) translate([x - rib_t/2, -20, -20]) cube([rib_t, 40, 40]);
            translate([hook_rib - hook_rib_t/2, -20, -20]) cube([hook_rib_t, 40, 40]);
            // Rücken- und Bauchleiste: obere/untere Kappe der Hülle
            difference() { envelope(); scale([1, 1.2, 1 - rim]) envelope(); }
        }
    }
}

module solid_parts() {
    intersection() { envelope(); translate([-10, -20, -20]) cube([head_end + 10, 40, 40]); }
    intersection() { envelope(); translate([tail_beg, -20, -20]) cube([30, 40, 40]); }
    // Schwanzflosse
    translate([0, fin_t/2, 0]) rotate([90, 0, 0]) linear_extrude(fin_t)
        polygon([[tail_beg + 6, 3], [tail_beg + 6 + fin_len, fin_h], [tail_beg + fin_len, 0], [tail_beg + 6 + fin_len, -fin_h], [tail_beg + 6, -3]]);
}

module cavities() {
    // Durchgangsdraht im Rückgrat: Schnuröse vorn, Hakenöse Schwanz
    translate([-3, 0, 0]) rotate([0, 90, 0]) cylinder(d=wire_d, h=tail_beg + 12, $fn=24);
    // Abzweig zur Bauch-Hakenöse in der verstärkten Rippe
    translate([hook_rib, 0, 0]) rotate([180, 0, 0]) cylinder(d=wire_d, h=20, $fn=24);
    // Kugeln quer zur Teilungsebene
    for (b=balls) translate([b[0], 0, b[1]]) rotate([90, 0, 0]) cylinder(d=ball_d + 0.3, h=ball_d + 0.3, center=true);
    // Schlitz für die Tauchschaufel
    translate([3, 0, -4]) rotate([0, -lip_ang, 0]) translate([-0.1, -lip_w/2 - 0.2, -lip_t/2 - 0.15]) cube([lip_in + 0.1, lip_w + 0.4, lip_t + 0.3]);
    for (p=pins) translate([p[0], 0, p[1]]) rotate([90, 0, 0]) cylinder(d=pin_hole, h=6, center=true, $fn=16);
}

module body() { difference() { union() { solid_parts(); lattice(); } cavities(); } }

module half(s) intersection() { body(); translate([-20, s > 0 ? 0 : -30, -30]) cube([160, 30, 60]); }

module lip() {   // flach drucken
    hull() {
        translate([0, -lip_w/2, 0]) cube([lip_in, lip_w, lip_t]);
        translate([lip_in + lip_len - lip_w/2, 0, 0]) scale([1, 1, 1]) cylinder(d=lip_w, h=lip_t);
    }
}

if (part == "right") rotate([90, 0, 0]) half(1);       // Teilungsfläche aufs Bett
else if (part == "left") rotate([-90, 0, 0]) half(-1);
else if (part == "lip") lip();
else {
    color("silver") body();
    color("lightblue", 0.8) translate([3, 0, -4]) rotate([0, -lip_ang, 0]) translate([lip_in, 0, -lip_t/2]) mirror([1, 0, 0]) lip();
}
