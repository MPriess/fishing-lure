// 013 – Kurzflügler
// Schwimmender Käferköder, der sich OHNE Einholen selbst über die Oberfläche schiebt:
// Ein Docht gibt aus einem kleinen Tank Alkohol (z. B. 40%iger Korn) am Heck ab, die
// Oberflächenspannung hinter dem Käfer sinkt, die stärkere Spannung vorn zieht ihn
// voran (Marangoni-Antrieb – wie es der Kurzflügler-Käfer Stenus in der Natur macht).
// Lizenz: CC BY-SA 4.0
//
// Koordinaten = Wasserlage: x nach vorn, z nach oben, Teilungsebene y = 0.

part = "all";      // "all" | "right" | "left" | "plug"
fn   = 48;
$fn  = fn;

s = 1.9;           // Gesamtskalierung (1.9 -> ca. 54 mm Körperlänge); alle Maße unten in Profileinheiten * s

// Profil: [x, halbe Breite, Tiefe unter Mitte, Höhe über Mitte, Mittelhöhe z]  (Einheiten * s)
// Der Hinterleib ist wie beim Kurzflügler (Stenus) nach oben gebogen -> Düsen liegen an der Wasserlinie.
prof = [
    [ 10.0, 3.0, 2.4, 2.8, 0.3],   // Kopf
    [  7.0, 2.3, 2.0, 2.2, 0.2],   // Hals
    [  4.5, 4.0, 3.5, 3.6, 0.2],   // Halsschild
    [  0.0, 5.4, 4.4, 4.4, 0.0],   // kurze Flügeldecken
    [ -6.0, 5.0, 4.2, 3.6, 0.3],   // Hinterleib (Tank)
    [-11.0, 3.2, 3.0, 2.2, 1.0],
    [-14.0, 1.8, 2.0, 1.4, 2.0]    // hochgebogene Hinterleibsspitze (Düsen)
];

// Hohlkammern = um 'wall' eingerücktes Körperprofil ∩ Giebeldach |y| + |z-zc| <= Breite
// (beim Liegenddruck mit Teilungsfläche unten sind alle Decken <= 45°, stützfrei).
wall   = 1.2;
tank   = [ -9.6*s, -7.3*s];   // x-Bereich Alkoholtank (Hinterleib), ca. 0,5 ml
floatA = [ -5.7*s,  8.7*s];   // große Luftkammer Hinterleib/Flügeldecken/Halsschild
float2 = [-14.7*s,-10.6*s];   // Luftkammer Hinterleibsspitze (Düsenband ausgespart)

// Einfüllloch (oben) und Düsen (Heck)
fill_d   = 2.6;   fill_x = -8.4*s;
noz_d    = 1.8;   // passt für Baumwolldocht ODER 1,75-mm-Filament als Stopfen
noz_z    = 2.3*s;  // knapp unter der Wasserlinie (siehe README, Hydrostatik)
noz_ang  = 32;    // Seitendüsen -> Kreisbahn links/rechts

// Kiel mit Drahtachse
keel_x0 = -8*s; keel_x1 = 8*s; keel_t = 2.2; keel_zb = -7.0*s;
wire_d  = 1.2; wire_z  = -6.2*s;

pin_d = 1.95;     // 1,75-mm-Filament als Passstift
ant_d = 0.8;      // Fühler aus 0,5-mm-Mono

module ell(p, w=0) {   // Ellipsoid aus Ober- und Unterhälfte, um w eingerückt
    translate([p[0]*s,0,p[4]*s]) {
        intersection() { scale([2.2*s-w, max(p[1]*s-w,0.3), max(p[3]*s-w,0.3)]) sphere(r=1, $fn=fn); translate([-50,-50,0])   cube(100); }
        intersection() { scale([2.2*s-w, max(p[1]*s-w,0.3), max(p[2]*s-w,0.3)]) sphere(r=1, $fn=fn); translate([-50,-50,-100]) cube(100); }
    }
}
module chain(w=0) { for (i=[0:len(prof)-2]) hull() { ell(prof[i],w); ell(prof[i+1],w); } }
module body_solid() {
    chain();
    // Kiel: unten abgerundet
    hull() {
        translate([keel_x0, -keel_t/2, -3.4*s]) cube([keel_x1-keel_x0, keel_t, 1]);
        translate([keel_x0+3, 0, keel_zb+1.2]) rotate([0,90,0]) cylinder(r=1.2, h=keel_x1-keel_x0-6, $fn=24);
    }
}
module inset_body() { chain(wall); }
// Giebel: Rhombus-Kette mit halber Breite = lokale innere Halbbreite (Diagonalen-Dach)
module diamond_chain() {
    for (i=[0:len(prof)-2]) hull() for (j=[i,i+1]) {
        p=prof[j]; A=p[1]*s-wall;
        translate([p[0]*s,0,p[4]*s]) rotate([0,90,0]) cylinder(r=A, h=0.01, center=true, $fn=4);
    }
}
module chamber(c) {
    intersection() { inset_body(); diamond_chain(); translate([c[0],-50,-50]) cube([c[1]-c[0],100,100]); }
}
module holes() {
    chamber(tank);
    chamber(floatA);
    difference() { chamber(float2); translate([-50,-50,noz_z-2.0]) cube([100,100,4.0]); }
    // Einfüllloch nach oben
    translate([fill_x,0,0]) cylinder(d=fill_d, h=20);
    // Düsen: Mitte + links + rechts, vom Tank zur Heckspitze
    translate([tank[0]+1.0,0,noz_z]) rotate([0,-90,0]) cylinder(d=noz_d, h=20, $fn=16);
    for (sg=[-1,1]) translate([tank[0]+1.0,0,noz_z]) rotate([0,0,180+sg*noz_ang]) rotate([0,90,0]) cylinder(d=noz_d, h=20, $fn=16);
    // Drahtachse im Kiel, vorn/hinten offen
    translate([-30,0,wire_z]) rotate([0,90,0]) cylinder(d=wire_d, h=60, $fn=16);
    // Passstifte (Kopf, Halsschild)
    for (p=[[10.8*s,0.2*s],[-6.5*s,0],[-11.5*s,1.4*s]]) translate([p[0],0,p[1]]) rotate([90,0,0]) cylinder(d=pin_d, h=8, center=true, $fn=16);
    // Fühlerlöcher im Kopf
    for (sg=[-1,1]) translate([13.0*s,0,1.0*s]) rotate([0,0,sg*25]) rotate([0,70,0]) translate([0,0,-4]) cylinder(d=ant_d, h=8, $fn=10);
    // Augen-Mulden
    for (sg=[-1,1]) translate([12.8*s, sg*2.4*s, 0.9*s]) sphere(r=1.4, $fn=20);
}
module voids() { chamber(tank); chamber(floatA); chamber(float2); }
module body() { difference() { body_solid(); holes(); } }

module right_half() { intersection() { body(); translate([-50,-50,-50]) cube([100,50,100]); } } // y <= 0
module left_half()  { intersection() { body(); translate([-50,0,-50])   cube([100,50,100]); } } // y >= 0

module plug() {   // Stopfen mit Belüftungsloch (Durchfluss-Drossel)
    difference() {
        union() {
            cylinder(d=5, h=1.2);
            translate([0,0,1.2]) cylinder(d1=fill_d+0.05, d2=fill_d-0.25, h=2.6);
        }
        translate([0,0,-1]) cylinder(d=0.6, h=10, $fn=12);
    }
}

if (part=="right") rotate([-90,0,0]) right_half();
if (part=="left")  rotate([90,0,0])  left_half();
if (part=="plug")  plug();
if (part=="all") {
    color("SaddleBrown") body();
    color("Gold") translate([fill_x,0,3.0*s+1.2]) mirror([0,0,1]) translate([0,0,-1.2]) plug();
}
