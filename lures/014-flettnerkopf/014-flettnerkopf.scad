// 014 – Flettnerkopf
// Seitenläufer mit Magnus-Antrieb: Vor dem Fischkörper dreht ein senkrechter
// Savonius-Rotor zwischen zwei Endscheiben ("Flettner-Rotor"). Die Strömung treibt
// ihn selbst an, die Drehung erzeugt eine Magnus-Querkraft – der Köder schert beim
// geraden Einholen seitlich aus (unter Stege, an Schilfkanten). Rotor "R" schert nach
// rechts, Rotor "L" (gespiegelt) nach links.
// Lizenz: CC BY-SA 4.0
//
// Koordinaten = Wasserlage: x nach vorn, z nach oben, Teilungsebene y = 0.

part = "all";        // "all" | "right" | "left" | "rotorR" | "rotorL"
fn   = 48;
$fn  = fn;

// --- Rotor ---
rot_H   = 14.0;      // Rotorhöhe inkl. Rotor-Endscheiben
rot_d   = 9.0;       // Durchmesser einer Schaufel (Halbzylinder)
rot_e   = 2.0;       // Überlappung der Schaufeln (Savonius-Spalt)
rot_t   = 1.2;       // Schaufelwand
rot_pt  = 1.0;       // Dicke Rotor-Endscheibe
rot_pr  = 8.6;       // Radius Rotor-Endscheibe
axle_d  = 1.0;       // Achse: Edelstahlstift 1,0 mm
hub_d   = 1.3;       // Lagerbohrung im Rotor

// --- Käfig (Endscheiben am Körper) ---
gap     = 0.4;       // Spiel oben/unten
cage_t  = 1.6;       // Dicke der Käfigscheiben
cage_r  = 10.5;      // Radius der Käfigscheiben (Flettner-Endscheiben)
z_in    = rot_H/2 + gap;   // Innenfläche der Käfigscheiben

// --- Körper ---  [x, halbe Höhe (z), halbe Breite (y)]
prof = [
    [ -9.0, 7.0, 5.0],
    [-16.0, 9.5, 6.5],
    [-30.0,10.0, 6.8],
    [-45.0, 8.5, 5.4],
    [-57.0, 5.0, 3.0],
    [-65.0, 2.6, 1.6]
];
tail_len = 13; tail_h = 9; tail_t = 1.6;

// --- Draht, Kugel, Stifte ---
wire_d  = 1.2;
ball_d  = 6.0;  ball_pos = [-26, -5.2];
pin_d   = 1.95;
// Geschlossene Luftkammer im Rücken (Giebel-/Rautenquerschnitt, stützfrei liegend druckbar):
// [x, halbe Diagonale A, Mittelhöhe zc] -> hebt den Auftriebspunkt, senkt das Gewicht
air = [[-18, 4.0, 4.0], [-30, 4.6, 4.2], [-44, 3.6, 3.5]];
// Drahtweg in der Teilungsebene: Zugöse vor dem Rotor auf Rotormitte -> untere
// Käfigscheibe -> Körper -> Schwanzöse
wire_path = [[18,0],[10.5,-z_in-cage_t/2],[-13,-z_in-cage_t/2],[-17,-2.5],[-63,-2.5],[-70,-1.5]];
belly_x = -33;  // Bauchöse (Drahtschlaufe nach unten)

module ell(p) translate([p[0],0,0]) scale([3.5,p[2],p[1]]) sphere(r=1);
module hull_chain() for (i=[0:len(prof)-2]) hull() { ell(prof[i]); ell(prof[i+1]); }

module cage_plate(zc) {
    translate([0,0,zc-cage_t/2]) linear_extrude(cage_t) hull() {
        circle(r=cage_r);
        translate([-16,-4.5]) square([1,9]);
    }
}

module tail() {
    translate([prof[len(prof)-1][0]+1,0,0]) rotate([90,0,0]) linear_extrude(tail_t, center=true)
        polygon([[0,-2],[0,2],[-tail_len,tail_h],[-tail_len+3,0],[-tail_len,-tail_h]]);
}

module body_solid() {
    difference() {
        union() { hull_chain(); tail(); }
        translate([0,0,-z_in]) cylinder(r=rot_pr+0.6, h=2*z_in);     // Rotor-Mulde
    }
    cage_plate( z_in+cage_t/2);
    cage_plate(-z_in-cage_t/2);
}

module channel(pts) for (i=[0:len(pts)-2]) hull() {
    translate([pts[i][0],0,pts[i][1]]) sphere(d=wire_d, $fn=12);
    translate([pts[i+1][0],0,pts[i+1][1]]) sphere(d=wire_d, $fn=12);
}

module holes() {
    channel(wire_path);
    channel([[belly_x,-2.5],[belly_x,-12]]);
    channel([[belly_x+3,-2.5],[belly_x+3,-12]]);
    translate([0,0,-20]) cylinder(d=axle_d+0.05, h=40, $fn=16);           // Achse
    translate([ball_pos[0],0,ball_pos[1]]) sphere(d=ball_d+0.2);           // Stahlkugel
    for (p=[[-20,-6.2],[-40,-5.8],[-54,0.5]]) translate([p[0],0,p[1]]) rotate([90,0,0]) cylinder(d=pin_d, h=6, center=true, $fn=16);
    for (sg=[-1,1]) translate([-15.5, sg*6.6, 3.2]) sphere(r=1.6, $fn=20);   // Augen
}

module air_chamber() for (i=[0:len(air)-2]) hull() for (j=[i,i+1])
    translate([air[j][0],0,air[j][2]]) rotate([0,90,0]) cylinder(r=air[j][1], h=0.01, center=true, $fn=4);

module body() difference() { body_solid(); holes(); air_chamber(); }

module rotor(lbl="R", m=0) {   // m=1: Schaufeln gespiegelt (Drehsinn umgekehrt)
    difference() {
        union() {
            cylinder(r=rot_pr, h=rot_pt);
            translate([0,0,rot_H-rot_pt]) cylinder(r=rot_pr, h=rot_pt);
            mirror([m,0,0]) for (k=[0,1]) rotate([0,0,180*k]) translate([0,rot_d/2-rot_e/2,0])
                intersection() {
                    difference() { cylinder(d=rot_d, h=rot_H); translate([0,0,-1]) cylinder(d=rot_d-2*rot_t, h=rot_H+2); }
                    translate([0,-rot_d,-1]) cube([rot_d, 2*rot_d, rot_H+2]);
                }
            cylinder(d=3.2, h=rot_pt+0.6);                                  // Naben
            translate([0,0,rot_H-rot_pt-0.6]) cylinder(d=3.2, h=rot_pt+0.6);
        }
        translate([0,0,-1]) cylinder(d=hub_d, h=rot_H+2, $fn=16);
        // Kennbuchstabe auf der OBEREN Scheibe (Einbaulage!): R = schert rechts, L = links
        translate([4.2,0,rot_H-0.4]) linear_extrude(1) text(lbl, size=4, halign="center", valign="center");
    }
}

module right_half() intersection() { body(); translate([-100,-50,-50]) cube([200,50,100]); }  // y <= 0
module left_half()  intersection() { body(); translate([-100,0,-50])   cube([200,50,100]); }  // y >= 0

if (part=="right")  rotate([-90,0,0]) right_half();
if (part=="left")   rotate([90,0,0])  left_half();
if (part=="rotorR") rotor("R");
if (part=="rotorL") rotor("L", 1);
if (part=="all") {
    color("SteelBlue") body();
    color("Gold") translate([0,0,-rot_H/2]) rotor();
}
