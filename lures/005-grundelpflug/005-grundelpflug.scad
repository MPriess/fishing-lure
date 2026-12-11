// ============================================================================
// 005 – Grundelpflug
// Ein Grundköder in Grundelform. Eine breite Kinnschaufel pflügt beim Schleifen
// durch Sand und Schlamm. Der Staudruck drückt das aufgewirbelte Sediment durch
// zwei Kanäle im Kopf nach oben, wo es hinter den Augen als Wolken austritt –
// wie eine fressende Grundel, die den Boden durchwühlt. Der Haken reitet
// mit der Spitze nach oben auf dem Rücken.
// Lizenz: CC BY-SA 4.0
// ============================================================================

part = "all";        // "all" | "body" (Bauch nach unten drucken) | "belly" (Bauchplatte)
fn   = 48;
$fn  = fn;

// ---------- Körper (Bauch flach bei z = 0) -----------------------------------
// [x, Höhe, halbe Breite]
prof = [[ 3,  8,  7.0],
        [12, 14,  9.5],
        [22, 13,  9.0],
        [34, 11,  7.5],
        [46,  9,  6.0],
        [58,  6,  4.0],
        [66,  4,  2.5]];
fin_x0 = 63; fin_len = 15; fin_h = 13; fin_t = 2.0;
eye_x  = 11; eye_y = 4.2; eye_z = 13; eye_d = 4.5;

// ---------- Pflug & Kanäle --------------------------------------------------
mouth_w    = 16;     // Gesamtbreite der Kinnschaufel
mouth_h    = 4.5;    // Höhe der Maulöffnung
scoop_drop = 1.5;    // Schaufelkante steht unter die Bauchebene (gräbt)
septum     = 3.2;    // Mittelsteg zwischen den Kanälen (Draht läuft hier)
duct_d     = 5;      // Kanalquerschnitt (Raute, Diagonale) – druckbar ohne Stützen
duct_y     = 5;      // seitliche Lage der Kanäle
duct_out   = [24, 15];   // [x, z] Austritt hinter den Augen (über der Oberfläche)

// ---------- Draht ------------------------------------------------------------
wire_d     = 1.2;
line_x     = 8;      // senkrechter Kanal zur Schnuröse auf dem Kopf
hook_x     = 50;     // senkrechter Kanal zur Hakenöse auf dem Rücken
groove_z   = 1.4;    // Tiefe der Drahtrinne im Bauch

// ---------- Gewicht ----------------------------------------------------------
ball_d     = 8;      // Stahlkugeln Ø 8 mm, von unten eingesetzt
balls_x    = [27, 39];

// ---------- Bauchplatte -----------------------------------------------------
belly_t    = 1.6;
pins       = [[18, 0], [56, 0]];    // Passstifte 1,75-mm-Filament (auf dem Septum/Mittellinie)
pin_hole   = 1.95;

// ============================================================================
module ell(p) translate([p[0], 0, 0]) scale([max(p[1], p[2]) * 0.95, p[2], p[1]]) sphere(1);

module shell_raw() {
    intersection() {
        union() {
            for (i=[0:len(prof)-2]) hull() { ell(prof[i]); ell(prof[i+1]); }
            // Schwanzflosse (Fächer) und zwei Rückenflossen, stehen senkrecht
            translate([0, fin_t/2, 0]) rotate([90,0,0]) linear_extrude(fin_t)
                hull() { translate([fin_x0, 0.5]) square([1, 6]); translate([fin_x0+fin_len, fin_h/2]) circle(d=fin_h); }
            for (f=[[24, 8, 6], [40, 12, 5]]) translate([0, 0.8, 0]) rotate([90,0,0]) linear_extrude(1.6)
                hull() { translate([f[0], 6]) square([f[1], 1]); translate([f[0] + f[1]*0.3, prof[2][1] + f[2] - 3]) circle(d=4); translate([f[0], 2]) square([f[1], 1]); }
            // Augen (Grundel: oben auf dem Kopf)
            for (s=[-1,1]) translate([eye_x, s*eye_y, eye_z - 1.5]) sphere(d=eye_d);
            // Kinnschaufel
            hull() {
                translate([-3, -mouth_w/2, 0]) cube([1.2, mouth_w, mouth_h + 1.6]);
                translate([6, -mouth_w/2 + 1, 0]) cube([1, mouth_w - 2, mouth_h + 3]);
            }
        }
        translate([-50, -50, 0]) cube([200, 100, 100]);
    }
}

module diamond(p, d) translate(p) rotate([45,0,0]) cube([0.01, d/sqrt(2), d/sqrt(2)], center=true);

module ducts() {
    for (s=[-1,1]) {
        // Trichter: Maulhälfte -> Raute
        hull() {
            translate([-4, s > 0 ? septum/2 : -mouth_w/2 + 1.6, -scoop_drop - 1]) cube([0.01, mouth_w/2 - 1.6 - septum/2, mouth_h + 1]);
            diamond([8, s*duct_y, mouth_h], duct_d);
        }
        // Steigkanal bis über die Kopfoberfläche
        hull() { diamond([8, s*duct_y, mouth_h], duct_d); diamond([duct_out[0], s*duct_y, duct_out[1]], duct_d); }
    }
}

module wire_path() {
    // Rinne im Bauch (unten offen, wird von der Bauchplatte geschlossen)
    translate([line_x - wire_d/2, -wire_d/2, -5]) cube([hook_x - line_x + wire_d, wire_d, groove_z + 5]);
    // senkrechte Kanäle zur Schnur- und Hakenöse
    for (x=[line_x, hook_x]) translate([x, 0, -1]) cylinder(d=wire_d, h=40, $fn=24);
}

module ball_pockets() {
    for (x=balls_x) translate([x, 0, -1]) cylinder(d=ball_d + 0.3, h=ball_d + 1.3);
}

module pin_holes(z0) {
    for (p=pins) translate([p[0], p[1], z0]) cylinder(d=pin_hole, h=6, center=true, $fn=16);
}

module body() {
    difference() {
        shell_raw();
        ducts();
        wire_path();
        ball_pockets();
        pin_holes(0);
    }
}

module footprint() projection(cut=true) translate([0,0,-0.01]) body();

module belly() {
    // Bauchplatte (z 0..belly_t) = ganzer Umriss inkl. Maulboden; darunter (z < 0) die Kufen:
    // vorn die Schaufelkante, die in den Grund greift, in der Mitte die Saugscheibe der Grundel.
    difference() {
        union() {
            linear_extrude(belly_t) offset(delta=-0.3) footprint();
            // Schaufelkante: Keil unter der Maulöffnung, vorne scharf
            hull() {
                translate([-3, -mouth_w/2 + 0.5, -scoop_drop]) cube([0.8, mouth_w - 1, scoop_drop]);
                translate([4, -mouth_w/2 + 1.5, -0.01]) cube([0.5, mouth_w - 3, 0.01]);
            }
            // Saugscheibe als ringförmige Kufe
            translate([24, 0, -scoop_drop]) difference() {
                scale([1.4, 1, 1]) cylinder(r=6, h=scoop_drop);
                translate([0,0,-1]) scale([1.4, 1, 1]) cylinder(r=4.6, h=5);
            }
        }
        for (p=pins) translate([p[0], p[1], -5]) cylinder(d=pin_hole, h=10, $fn=16);
    }
}

if (part == "body") body();
else if (part == "belly") translate([0,0,belly_t]) mirror([0,0,1]) belly();   // Druck: glatte Seite auf dem Bett
else {
    color("tan") body();
    color("sienna") translate([0,0,-belly_t]) belly();
}
