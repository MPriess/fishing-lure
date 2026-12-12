// 025 – Kipplippe
// Schwimmender Crankbait, dessen Tauchschaufel auf einer Achse unter dem Kinn sitzt und
// NUR durch Magnete gehalten wird: Ein Haltemagnet (anziehend) hält die Lippe in
// Tauchstellung, bis ein Hindernis (Ast, Stein, Hänger) sie mit mehr als dem
// Haltemoment trifft. Dann klappt sie schlagartig 90° nach hinten (Magnetkraft fällt
// mit dem Abstand steil ab – kein Zwischenzustand), der schwimmende Köder verliert
// seinen Tauchdruck und kommt frei. In der Endlage sitzt ein ABSTOSSENDER Magnet, der
// die Lippe sofort zurückdrückt, sobald die Last weg ist. Keine Feder, kein Gummi.
// Lizenz: CC BY-SA 4.0
//
// Koordinaten = Wasserlage: x nach vorn, z nach oben, Teilungsebene y = 0.

part = "all";      // "all" | "right" | "left" | "lip" | "mech"
fn = 48; $fn = fn;

prof = [[30,3,4],[26,7,9],[16,10,12],[0,10,12],[-16,8,9],[-26,4.5,5],[-30,2.5,3]];
wall = 1.6;

// Lippenachse und Kipp-Geometrie (Winkel in der x-z-Ebene, 0° = nach vorn)
P = [19, -11.2];         // Drehachse (x, z)
run_ang = -40;         // Tauchstellung der Lippe
fold = 90;             // Kippweg nach hinten
axle_d = 1.5;
knuckle_r = 2.5; knuckle_w = 5.0; slot_w = 5.6; ear_w = 2.2;
lip_L = 22; lip_W = 16; lip_t = 1.8;
arm_L = 5.0;           // Hebelarm hinter der Achse
mag_d = 4.0; mag_h = 2.0; gap_m = 0.5;   // Magnete Ø4 × 2

// Draht (Schnuröse am Kopf, nicht an der Lippe!)
wire_d = 1.3; wire_z = -2.4; belly_x = 4; tail_x = -34;
pins = [[12,-6.5],[-10,-6],[-18,-5.5]]; pin_d = 1.95;

module ell(p, k=0) translate([p[0],0,0]) scale([3.2,max(p[1]-k,0.1),max(p[2]-k,0.1)]) sphere(r=1);
module chain(k=0) for (i=[0:len(prof)-2]) hull() { ell(prof[i],k); ell(prof[i+1],k); }
function pol(a, r) = [P[0] + r*cos(a), P[1] + r*sin(a)];
module at(a, r) let(p = pol(a, r)) translate([p[0], 0, p[1]]) rotate([0, -a, 0]) children();   // lokale x = radial

module ears() for (s=[-1,1]) hull() {
    translate([P[0], s*(slot_w/2 + ear_w/2), P[1]]) rotate([90,0,0]) cylinder(r=knuckle_r+0.3, h=ear_w, center=true);
    translate([P[0]-4, s*(slot_w/2 + ear_w/2), P[1]+5]) cube([8, ear_w, 1], center=true);
}
module body_solid() union() { chain(); ears(); }
module holes() {
    // Luftkammer: über dem Draht, hinter der Mechanik; Querschnitt = Raute (45°)
    intersection() {
        chain(wall);
        translate([-4,0,8.3]) rotate([45,0,0]) cube([44, 12.73, 12.73], center=true);
    }
    // Schlitz für Lippengelenk + Schwenkraum des Hebelarms
    translate([0,0,0]) rotate([90,0,0]) linear_extrude(slot_w, center=true) {
        translate([P[0], P[1]]) circle(r=knuckle_r+0.4);
        polygon(concat([[P[0],P[1]]], [for (a=[run_ang+180+8 : -4 : run_ang+180-fold-8]) pol(a, arm_L+0.6)]));
        // Lippenblatt-Durchgang zwischen den Ohren nach unten
        polygon([[P[0]-6, P[1]-8], [P[0]+6, P[1]-8], [P[0]+3, P[1]], [P[0]-3, P[1]]]);
    }
    translate([P[0],0,P[1]]) rotate([90,0,0]) cylinder(d=axle_d, h=30, center=true, $fn=16);
    // Haltemagnet (anziehend) und Rückstellmagnet (abstoßend), radial vor dem Hebelende
    at(run_ang+180, arm_L+gap_m) rotate([0,90,0]) cylinder(d=mag_d+0.15, h=mag_h+0.2);
    at(run_ang+180-fold, arm_L+gap_m) rotate([0,90,0]) cylinder(d=mag_d+0.15, h=mag_h+0.2);
    // Draht: Kopföse -> Schwanzöse, Abzweig Bauchöse
    hull() { translate([40,0,wire_z]) sphere(d=wire_d,$fn=12); translate([-40,0,wire_z]) sphere(d=wire_d,$fn=12); }
    hull() { translate([belly_x,0,wire_z]) sphere(d=wire_d,$fn=12); translate([belly_x,0,-16]) sphere(d=wire_d,$fn=12); }
    for (p=pins) translate([p[0],0,p[1]]) rotate([90,0,0]) cylinder(d=pin_d, h=5, center=true, $fn=16);
    for (s=[-1,1]) translate([25, s*5.5, 2.5]) rotate([s*-90,0,0]) cylinder(r=1.6, h=8);   // Augen
}
module body() difference() { body_solid(); holes(); }

// Lippe im eigenen System: Achse im Ursprung, Blatt entlang +u (lokal x), Arm entlang -u
module lip_local() difference() {
    union() {
        rotate([90,0,0]) cylinder(r=knuckle_r, h=knuckle_w, center=true);
        // Blatt
        hull() {
            translate([1.5, -knuckle_w/2, -lip_t/2]) cube([1.8, knuckle_w, lip_t]);
            translate([lip_L-lip_W/2, 0, -lip_t/2]) cylinder(d=lip_W, h=lip_t);
        }
        // Hebelarm
        translate([-arm_L, -knuckle_w/2, -2.5]) cube([arm_L, knuckle_w, 5]);
    }
    rotate([90,0,0]) cylinder(d=axle_d+0.15, h=20, center=true, $fn=16);
    translate([-arm_L-0.1, 0, 0]) rotate([0,90,0]) cylinder(d=mag_d+0.15, h=mag_h+0.1);   // Armmagnet, radial
}
module lip_placed(a) translate([P[0],0,P[1]]) rotate([0,-a,0]) lip_local();

module right_half() intersection() { body(); translate([-100,-50,-50]) cube([200,50,100]); }
module left_half()  intersection() { body(); translate([-100,0,-50])   cube([200,50,100]); }

if (part=="right") rotate([-90,0,0]) right_half();
if (part=="left")  rotate([90,0,0])  left_half();
if (part=="lip")   translate([0,0,lip_W/2]) rotate([90,0,0]) lip_local();   // auf der Seite drucken
if (part=="all")   { color("Gold") body(); color("Firebrick") lip_placed(run_ang); }
if (part=="mech")  { color("Gold") right_half(); color("Firebrick") lip_placed(run_ang); color("SteelBlue", 0.6) lip_placed(run_ang - fold); }
