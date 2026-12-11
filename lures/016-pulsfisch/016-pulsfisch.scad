// 016 – Pulsfisch
// Vertikal-/Pilkköder aus TPU mit AUXETISCHEM Mittelteil (Gitter aus "rotierenden
// Quadraten"). Unter Zug wird er nicht dünner wie ein Gummifisch, sondern HÖHER und
// LÄNGER zugleich – die Quadrate drehen sich auf, die Lücken öffnen sich. Beim Anjiggen
// zieht die Trägheit des Edelstahl-Gewichts im Schwanz das Gitter auf (Fisch "pumpt
// sich auf", Lichtlücken blitzen), im freien Fall schnappt es zurück. Ein lockeres
// Stahlvorfach unter dem Bauch überbrückt das Gitter und sichert den Haken.
// Lizenz: CC BY-SA 4.0
//
// Druckausrichtung = Modell: Fisch liegt flach auf der Seite (z = Körperbreite).

part = "all";           // "all" | "body"
fn = 32; $fn = fn;

T     = 12.5;            // Körperbreite (Druckhöhe)
a     = 8.0;            // Kantenlänge der Quadrate
alpha = 12;             // Anfangs-Drehwinkel (Grad) – Lücken im Ruhezustand
lig_b = 0.5;            // Biegesteg (Gelenk) Breite = 1 Druckbahn
lig_L = 2.0;            // Biegesteg Länge -> weiche Gelenke
nx = 5; ny = 2;         // Quadrate in Länge / Höhe
p  = a*(cos(alpha)+sin(alpha));   // Rasterabstand

head_len = 17; head_h = 22;      // Kopfblock
tail_blk = 30;                   // Gewichtsblock (5 Edelstahlmuttern M6)
nut_af = 10.2; nut_ac = 11.8; nut_n = 5; nut_s = 5.1;   // Schlüsselweite, Eckmaß (+Spiel), Anzahl, Dicke
fin_len  = 12; fin_h = 18;       // Schwanzflosse
wire_d   = 1.2;  wire_y = -12.8; // Drahtkanäle unter dem Gitter (Bauchlinie)
eye_r    = 2.3;

x0 = -head_len - p/2;            // Mitte der ersten Quadratspalte
y0 = -(ny-1)*p/2;

function ctr(i,j) = [x0 - i*p, y0 + j*p];
function rot(v,ang) = [v[0]*cos(ang)-v[1]*sin(ang), v[0]*sin(ang)+v[1]*cos(ang)];
function sgn(i,j) = ((i+j)%2==0) ? 1 : -1;
function corner(i,j,k) = ctr(i,j) + rot([[ a/2, a/2],[-a/2, a/2],[-a/2,-a/2],[ a/2,-a/2]][k], sgn(i,j)*alpha);

// Quadrat um die halbe Steglänge entlang der Diagonalen verkleinert
function icorner(i,j,k) = let(c=ctr(i,j), q=corner(i,j,k), d=q-c) c + d*(1 - (lig_L/2)/norm(d));
module lig(p1,p2) hull() { translate(p1) circle(d=lig_b, $fn=12); translate(p2) circle(d=lig_b, $fn=12); }

module lattice2d() {
    for (i=[0:nx-1], j=[0:ny-1]) polygon([for (k=[0:3]) icorner(i,j,k)]);
    // Biegestege zwischen Nachbarn (gemeinsame Ecken)
    for (i=[0:nx-1], j=[0:ny-1], n=[[1,0],[0,1]]) {
        i2=i+n[0]; j2=j+n[1];
        if (i2<nx && j2<ny) for (k=[0:3], l=[0:3])
            if (norm(corner(i,j,k)-corner(i2,j2,l)) < 0.01) lig(icorner(i,j,k), icorner(i2,j2,l));
    }
    // Anbindung an Kopf- und Schwanzblock
    for (j=[0:ny-1], k=[0:3]) {
        q=corner(0,j,k);    if (q[0] > x_head_edge-0.5) lig(icorner(0,j,k), q+[1.0,0]);
        r=corner(nx-1,j,k); if (r[0] < x_tail_edge+0.5) lig(icorner(nx-1,j,k), r-[1.0,0]);
    }
}
// äußerste Ecken der ersten/letzten Spalte (Anbindung Kopf/Schwanz über Gelenke)
function xmax_corner(i,j) = max([for (k=[0:3]) corner(i,j,k)[0]]);
x_head_edge = min([for (j=[0:ny-1]) xmax_corner(0,j)]) ;
function xmin_corner(i,j) = min([for (k=[0:3]) corner(i,j,k)[0]]);
x_tail_edge = max([for (j=[0:ny-1]) xmin_corner(nx-1,j)]);

module head2d() {
    difference() {
        intersection() {
            hull() {
                translate([-4,0]) scale([4,head_h*0.35]) circle(r=1);
                translate([x_head_edge+0.8, -0.5]) square([2, head_h], center=true);
                translate([x_head_edge+2, wire_y+0.2]) circle(r=2.2);
            }
            translate([x_head_edge-0.2,-50]) square([100,100]);
        }
        translate([-8,3.2]) circle(r=eye_r*0.45);         // Pupille (durchgehend, Lichtpunkt)
    }
}
module tail2d() {
    xs = x_tail_edge + 0.2;
    hull() {
        translate([xs-0.1,-(ny*p)/2]) square([0.1, ny*p]);
        translate([xs-tail_blk, -(ny*p)/2+2.5]) square([0.1, ny*p-5]);
        translate([xs-2, wire_y+0.2]) circle(r=2.2);
        translate([xs-3-nut_s*nut_n, wire_y]) circle(r=nut_ac/2+1.6);
        translate([xs-3, wire_y]) circle(r=nut_ac/2+1.6);
    }
    // Schwanzflosse
    polygon([[xs-tail_blk+1,-3],[xs-tail_blk+1,3],[xs-tail_blk-fin_len,fin_h/2],[xs-tail_blk-fin_len+4,0],[xs-tail_blk-fin_len,-fin_h/2]]);
}
xs_t = x_tail_edge + 0.2;
module body() {
    difference() {
        union() {
            linear_extrude(T) { lattice2d(); head2d(); tail2d(); }
        }
        // Kopfdraht: EIN gerader Kanal von der Zugöse vorn zur Vorfach-Öse hinten unten
        hull() {
            translate([4,0.8,T/2]) sphere(d=wire_d, $fn=12);
            translate([x_head_edge-1.5, wire_y, T/2]) sphere(d=wire_d, $fn=12);
        }
        // Schwanzdraht: gerade auf der Bauchlinie, durch die Muttern -> Hakenöse hinten
        translate([x_tail_edge+3, wire_y, T/2]) rotate([0,-90,0]) cylinder(d=wire_d, h=tail_blk+8, $fn=16);
        // Gewichtsschacht: Muttern (Achse x, Flächen oben/unten) von oben einlegen, mit Epoxid vergießen
        translate([xs_t-3-nut_n*nut_s, wire_y-nut_ac/2, T/2-nut_af/2]) cube([nut_n*nut_s, nut_ac, T]);
        // Augenmulde beidseitig
        for (z=[-0.01, T-0.6]) translate([-8,3.2,z]) cylinder(r=eye_r, h=0.61);
    }
}

body();
