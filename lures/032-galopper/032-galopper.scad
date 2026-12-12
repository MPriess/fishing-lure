// 032 – Galopper
// Ein Swimbait, dessen Schwanz durch GALOPPIEREN schlägt – dieselbe Instabilität, die vereiste
// Hochspannungsseile und Verkehrsschilder im Wind aufschaukelt (Den Hartog).
// Der Schwanz ist ein scharfkantiges Quadratprisma (10 × 10 mm), das an einer Parallelfeder aus
// zwei TPU-Blättern hängt: Es kann nur QUER verschoben werden, nicht drehen.
// Unterhalb einer Schwellgeschwindigkeit bleibt es ruhig; darüber wird die Strömungsdämpfung
// negativ und der Ausschlag wächst mit dem Tempo weiter (anders als Wirbelablösung/VIV, die
// nur in einem schmalen Fenster einrastet).
// Lizenz: CC BY-SA 4.0
//
// Koordinaten = Wasserlage: x nach vorn, z nach oben, Teilungsebene des Kopfes y = 0.

part = "all";   // "all" | "right" | "left" | "flex" | "tail" | "cut"
$fn = 48;

// ---------- Kopf ----------
prof = [[30,3,4],[24,7,8.5],[10,8.5,10],[-6,8,9.5],[-17,6.5,8]];
x_end = -17;          // Kopf hinten flach abgeschnitten
wall = 1.4;

// ---------- Parallelfeder (TPU) ----------
leaf_t = 0.5;         // Blattdicke: setzt Eigenfrequenz und Einsatztempo (0.45 / 0.5 / 0.6)
leaf_L = 24;          // freie Blattlänge
leaf_b = 10;          // Blatthöhe
leaf_s = 6;           // Mittenabstand der Blätter
tab_L  = 8;           // Einsteckzunge vorn/hinten
tab_y  = leaf_s + leaf_t;   // Zungenbreite
tab_z  = leaf_b;
clr    = 0.15;        // Spiel im Schlitz (je Seite)

// ---------- Schwanzprisma ----------
D  = 10;              // Kantenlänge (quer zur Strömung) = Länge in Strömungsrichtung
th = 24;              // Höhe
x_tail = x_end - leaf_L;     // Vorderkante des Prismas

// ---------- Draht, Gewicht, Stifte ----------
wire_d = 1.3; wire_z = -4; eye_x = 6;
ball = [12, -5.3]; ball_d = 6;          // Wolfram Ø6 (Kiel)
pins = [[20,4.5],[-2,5],[-8,-5.5]]; pin_d = 1.95;
tabpin_x = x_end + 4;                   // Querstift durch Kopf und Zunge
tailpin_x = x_tail - 4;

module ell(p,k=0) translate([p[0],0,0]) scale([3.2,max(p[1]-k,0.1),max(p[2]-k,0.1)]) sphere(r=1);
module chain(k=0) intersection() {
    for (i=[0:len(prof)-2]) hull() { ell(prof[i],k); ell(prof[i+1],k); }
    translate([x_end+k, -50, -50]) cube([100,100,100]);
}
module tab_slot() translate([x_end-1, -(tab_y/2+clr), -(tab_z/2+clr)]) cube([tab_L+1+0.3, tab_y+2*clr, tab_z+2*clr]);
module wire(e=0) {
    hull() { translate([34,0,-0.5]) sphere(d=wire_d+e,$fn=12); translate([22,0,wire_z]) sphere(d=wire_d+e,$fn=12); }
    hull() { translate([22,0,wire_z]) sphere(d=wire_d+e,$fn=12); translate([-6,0,wire_z]) sphere(d=wire_d+e,$fn=12); }
    hull() { translate([eye_x,0,wire_z]) sphere(d=wire_d+e,$fn=12); translate([eye_x,0,-20]) sphere(d=wire_d+e,$fn=12); }
}
module pinholes(e=0) {
    for (p=pins) translate([p[0],0,p[1]]) rotate([90,0,0]) cylinder(d=pin_d+e, h=12, center=true, $fn=16);
    translate([tabpin_x,0,0]) rotate([90,0,0]) cylinder(d=pin_d+e, h=30, center=true, $fn=16);
}
module ballhole(e=0) translate([ball[0],0,ball[1]]) sphere(d=ball_d+0.3+e, $fn=32);
module keepout() {
    wire(2*wall); pinholes(2*wall); ballhole(2*wall);
    translate([x_end-1,-(tab_y/2+clr+wall),-(tab_z/2+clr+wall)]) cube([tab_L+1.3+wall, tab_y+2*clr+2*wall, tab_z+2*clr+2*wall]);
    translate([20,-50,-50]) cube([100,100,100]);        // Nase massiv
}
module air() difference() { chain(wall); keepout(); }
module head() difference() { chain(); wire(); pinholes(); ballhole(); tab_slot(); air(); }
module right_half() intersection() { head(); translate([-100,-50,-50]) cube([200,50,100]); }
module left_half()  intersection() { head(); translate([-100,0,-50])   cube([200,50,100]); }

// TPU-Teil: vordere Zunge – zwei Blätter – hintere Zunge (in Wasserlage-Koordinaten)
module flex() difference() {
    union() {
        translate([x_end, -tab_y/2, -tab_z/2]) cube([tab_L, tab_y, tab_z]);
        for (s=[-1,1]) translate([x_tail, s*leaf_s/2 - leaf_t/2, -leaf_b/2]) cube([leaf_L, leaf_t, leaf_b]);
        translate([x_tail-tab_L, -tab_y/2, -tab_z/2]) cube([tab_L, tab_y, tab_z]);
    }
    for (x=[tabpin_x, tailpin_x]) translate([x,0,0]) rotate([90,0,0]) cylinder(d=pin_d, h=30, center=true, $fn=16);
}
module tail() difference() {
    translate([x_tail-D, -D/2, -th/2]) cube([D, D, th]);
    translate([x_tail-tab_L-0.3, -(tab_y/2+clr), -(tab_z/2+clr)]) cube([tab_L+1.3, tab_y+2*clr, tab_z+2*clr]);
    translate([tailpin_x,0,0]) rotate([90,0,0]) cylinder(d=pin_d, h=30, center=true, $fn=16);
    // Hinterkanten leicht gebrochen (Vorderkanten bleiben SCHARF – dort löst die Strömung ab)
    for (s=[-1,1]) translate([x_tail-D, s*D/2, 0]) rotate([0,0,45]) cube([1.4,1.4,th+2], center=true);
}

if (part=="right") rotate([-90,0,0]) right_half();
if (part=="left")  rotate([90,0,0])  left_half();
if (part=="flex")  translate([0,0,tab_z/2]) flex();                 // stehend drucken
if (part=="tail")  translate([0,0,th/2]) tail();                    // stehend drucken
if (part=="all")   { color("SeaGreen") head(); color("Gold") flex(); color("SeaGreen") tail(); }
if (part=="cut")   { color("SeaGreen") intersection() { head(); translate([-100,0,-50]) cube([200,50,100]); }
                     color("Gold") flex(); color("SeaGreen") tail();
                     color("SteelBlue") translate([ball[0],0,ball[1]]) sphere(d=ball_d); }
