// 049 – Spieluhr
// Ein Köder, der vom WURF aufgezogen wird und danach im Stillliegen von selbst die Brustflossen fächelt.
// Die Beschleunigung beim Wurf drückt einen Wolfram-Schlitten (3× Ø6) nach hinten. Sein Kolben
// (gekürzte 1-ml-Spritze A) schiebt Silikonöl schnell über ein Entenschnabelventil in die Ausgleichsspritze B
// und spannt dabei die Feder. Zurück kann das Öl nur durch eine kurze Kanüle (25G) – so läuft der Schlitten
// über rund 50 s (25G, 100 cSt, 20 °C) wieder nach vorn. Ein Sägezahnkamm an beiden Seiten zupft dabei zwei Flossenhebel mit
// Festkörpergelenk, versetzt um eine halbe Teilung: links, rechts, links …
// Lizenz: CC BY-SA 4.0
//
// Koordinaten: x = Längsachse (Nase +x), z oben, Teilungsebene y = 0.

part = "all";   // "all" | "cut" | "body_right" | "body_left" | "carriage" | "valve" | "plug" | "fin_right" | "fin_left"
$fn = 32;

// ---------- Körper ----------
prof = [[63,3,3.5,-1],[55,7,9,-1.5],[42,9.2,11,-1.5],[22,9.6,11.6,-1],[2,9.2,11,0],[-16,8.4,10.2,0.3],[-30,7.2,9.6,0.3],[-40,3.6,5,0.3]];
module ell(q) translate([q[0],0,q[3]]) scale([3.2,q[1],q[2]]) sphere(r=1,$fn=40);
module chain() for (i=[0:len(prof)-2]) hull() { ell(prof[i]); ell(prof[i+1]); }
module tailfin() hull() { translate([-41,-0.6,-2.5]) cube([2,1.2,5]);
  for (z=[-6,6]) translate([-52,0,z]) rotate([90,0,0]) cylinder(r=1.2,h=1.2,center=true); }
module body_outer() union() { chain(); tailfin(); }

// ---------- Spritzen, Ventilblock ----------
zA = -3.6;  zB = 3.6;            // Achsen Arbeitsspritze A (unten) / Ausgleich B (oben)
bar_od = 6.6;                     // 1-ml-Spritze (Innen-Ø 4,78)
xA = [-18, 8.0];  xB = [-18, 4];  // gekürzte Zylinder, Luer-Spitze bei -18 (nach hinten)
flange = [8.0, 9.6];              // Griffplatte von A, auf 10 × 9 mm gekürzt
vb = [-31, -18];  vb_y = 4.0;  vb_z = 7.0;  vb_r = 3.0;   // Ventilblock (PETG)
luer_l = 5;                       // Luer-Konus, auf 5 mm gekürzt
xv = -26.0;  xk = -29.4;          // Ventilschacht, Kanülenbohrung
module vblock(o=0) hull() for (y=[-1,1], z=[-1,1]) translate([vb[0]-o, y*(vb_y-vb_r), z*(vb_z-vb_r)]) rotate([0,90,0]) cylinder(r=vb_r+o, h=vb[1]-vb[0]+2*o, $fn=24);
module valve() difference() {
  vblock();
  for (z=[zA,zB]) translate([vb[1]-luer_l, 0, z]) rotate([0,90,0]) cylinder(d1=3.85, d2=4.3, h=luer_l+0.01, $fn=40);   // Luer-Buchse (6 %)
  for (z=[zA,zB]) translate([xk-0.8, -0.8, z-0.8]) cube([vb[1]-luer_l-xk+1.0, 1.6, 1.6]);                             // Längskanal
  translate([xv,0,zA]) cylinder(d=2.0, h=-1.5-zA, $fn=20);                    // Ventilsitz unten
  translate([xv,0,-1.5]) cylinder(d=4.7, h=vb_z+2, $fn=40);                   // Schacht: Entenschnabel Ø≤4,5 × ≤4 mm, darüber Stopfen
  translate([xk,0,zA]) cylinder(d=0.7, h=vb_z-zA+1, $fn=12);                  // Kanüle 25G (AD 0,51), 7,2 mm: von Kanal zA bis Kanal zB, Bohrung darüber mit Epoxid verschlossen
}
plug_h = vb_z - (zB + 0.8);
module plug() cylinder(d=4.6, h=plug_h, $fn=40);

// ---------- Schlitten mit Kamm ----------
car_l = 23;  car_w = 8.0;  car_h = 9.0;   stroke = 12;
x_car = 27.6;                      // Hinterkante in Ruhe (abgelaufen); aufgezogen: 15,6
pitch = 1.0;  th = 0.8;  nt = 12; // Zahnteilung, Zahnhöhe, Zähne je Seite
module teeth(s) linear_extrude(height=car_h, center=true) for (i=[0:nt-1]) let(x0 = 0.4 + i*pitch + (s>0 ? pitch/2 : 0))
  polygon([[x0, s*(car_w/2-0.1)], [x0+0.15, s*(car_w/2+th)], [x0+0.95, s*(car_w/2-0.1)]]);   // hinten steil, vorn Rampe
// Querschnitt (y,z) relativ zur Achse zA: unten große Radien (der Körper wird dort schmal)
module cprof(w, z0, z1, rb, rt) hull() { for (s=[-1,1]) { translate([s*(w-rb), z0+rb]) circle(r=rb,$fn=24); translate([s*(w-rt), z1-rt]) circle(r=rt,$fn=16); } }
module carriage() difference() {
  intersection() {
    union() { translate([0,-car_w/2,-car_h/2]) cube([car_l, car_w, car_h]); teeth(-1); teeth(1); }
    rotate([90,0,90]) linear_extrude(car_l) cprof(car_w/2+th+0.01, -car_h/2, car_h/2, 2.2, 0.8);
  }
  for (i=[0:2]) translate([7 + i*6.3, 0, 0]) sphere(d=6.25, $fn=40);         // Wolfram 3× Ø6 (eingeklebt)
  translate([-0.01,0,0]) rotate([0,90,0]) cylinder(d=4.9, h=3.5, $fn=24);    // Sitz der gekürzten Kolbenstange (verklebt)
}
module carriage_half(r) intersection() { carriage(); translate([-1, r ? -10 : 0, -10]) cube([30,10,20]); }

// ---------- Flossen (Festkörpergelenk, PETG) ----------
fin_t = 3.0;  xf = 27.0;          // Fingerspitze knapp hinter dem Schlitten in Ruhe
module fin2d() union() {
  translate([36,-7.35]) square([4,1.3]);                        // Anker (in Tasche geklebt)
  translate([34.2,-7.4]) square([2.0,0.6]);                    // Festkörpergelenk 0,6 × 3
  translate([32.4,-8.0]) square([2.0,1.8]);                    // Nabe
  hull() { translate([33,-6.7]) circle(d=1.2,$fn=16); translate([xf,-4.4]) circle(d=0.9,$fn=16); }   // Finger in den Kamm
  hull() { translate([33,-7.6]) circle(d=1.4,$fn=16); translate([27,-12.5]) circle(d=1.6,$fn=16); }   // Stiel durch den Schlitz
  hull() { translate([27,-12.5]) circle(d=1.6,$fn=16); translate([19.5,-15.5]) circle(d=3.5,$fn=20);
           translate([23.5,-17]) circle(d=2.5,$fn=20); }                                               // Flossenblatt
}
module fin_r() translate([0,0,zA-fin_t/2]) linear_extrude(height=fin_t) fin2d();
module fin_l() mirror([0,1,0]) fin_r();

// ---------- Draht (Edelstahl 0,8) ----------
wires = [ [[67.5,-1],[57,-1],[57,-10.6]],  [[-36,-1.5],[-36,-6.6]] ];
eyes  = [ [69,-1], [57,-12.0], [-36,-8.0] ];   // Schnuröse, Bauchöse, Heckauge
pins  = [[14,5],[44,4.8],[-34,2.0]];  pin_d = 1.95;
module seg(a,b,d) hull() { translate([a[0],0,a[1]]) sphere(d=d,$fn=16); translate([b[0],0,b[1]]) sphere(d=d,$fn=16); }
module loop_xz(cc,ri) translate([cc[0],0,cc[1]]) rotate([90,0,0]) rotate_extrude($fn=24) translate([ri+0.4,0]) circle(d=0.8,$fn=10);
module wire_all() { for (w=wires) for (i=[0:len(w)-2]) seg(w[i],w[i+1],0.8); for (e=eyes) loop_xz(e,0.8); }

// ---------- Hohlräume ----------
chan_w = 5.1;  chan_z = [zA-car_h/2-0.4, zA+car_h/2+0.4];
module body_holes() {
  translate([flange[0]-0.05,0,zA]) rotate([90,0,90]) linear_extrude(50.9-flange[0]) cprof(chan_w, chan_z[0]-zA, chan_z[1]-zA, 2.6, 1.0);   // Griffplatte A + Schlittenkanal (geflutet)
  translate([xB[1]-0.1, -3.4, zB-3.4]) cube([flange[0]-xB[1]+0.2, 6.8, 6.8]);                             // Mündung B -> Wasser
  translate([xA[0],0,zA]) rotate([0,90,0]) cylinder(d=bar_od+0.2, h=xA[1]-xA[0]+0.01, $fn=40);
  translate([xB[0],0,zB]) rotate([0,90,0]) cylinder(d=bar_od+0.2, h=xB[1]-xB[0]+0.01, $fn=40);
  vblock(0.1);                                                                                           // Ventilblock
  for (s=[-1,1]) {
    translate([25, s>0 ? 4.9 : -20, zA-fin_t/2-0.4]) cube([10.9, 15.1, fin_t+0.8]);                      // Flossenschlitz + Bucht
    translate([35.8, s>0 ? 5.95 : -7.45, zA-fin_t/2-0.1]) cube([4.4, 1.5, fin_t+0.2]);                    // Ankertasche
  }
  translate([46,0,chan_z[0]-5]) cylinder(d=2.5, h=5.2);                                                   // Lenzbohrung unten
  for (w=wires) for (i=[0:len(w)-2]) seg(w[i],w[i+1],1.0);
  for (q=pins) translate([q[0],0,q[1]]) rotate([90,0,0]) cylinder(d=pin_d,h=40,center=true,$fn=16);
}
module body() difference() { body_outer(); body_holes(); }
module half(r) intersection() { children(); translate([-100, r ? -50 : 0, -50]) cube([200,50,100]); }

// ---------- Darstellung ----------
module syringes(wound=false) {
  d = wound ? -stroke : 0;
  color("WhiteSmoke", 0.55) {
    translate([xA[0],0,zA]) rotate([0,90,0]) difference() { cylinder(d=bar_od,h=xA[1]-xA[0]); translate([0,0,-1]) cylinder(d=4.78,h=40); }
    translate([flange[0],0,zA]) rotate([90,0,90]) linear_extrude(1.6) cprof(4.9, -4.4, 4.4, 2.4, 0.8);
    translate([xB[0],0,zB]) rotate([0,90,0]) difference() { cylinder(d=bar_od,h=xB[1]-xB[0]); translate([0,0,-1]) cylinder(d=4.78,h=40); }
    for (z=[zA,zB]) translate([-18-luer_l,0,z]) rotate([0,90,0]) cylinder(d1=3.85,d2=4.25,h=luer_l); }
  color("DimGray") { translate([2+d,0,zA]) rotate([0,90,0]) cylinder(d=4.78,h=4.5);          // Stopfen A
                     translate([-16.5-d,0,zB]) rotate([0,90,0]) cylinder(d=4.78,h=4.5); }   // freier Stopfen B
  color("LightGray") translate([6.5+d,0,zA]) rotate([0,90,0]) cylinder(d=3.2,h=x_car-6.5+3);  // Kolbenstange
  color("Silver") let(L = x_car+d-flange[1], n=12) for (i=[0:n-1]) translate([flange[1]+L*(i+0.5)/n,0,zA]) rotate([0,90,0])
    rotate_extrude($fn=16) translate([3.0,0]) circle(d=0.35,$fn=6);                              // Druckfeder
  color("Orange") translate([xv,0,-1.4]) cylinder(d=4.4,h=3.6);                                  // Entenschnabel
  color("SteelBlue") translate([xk,0,zA]) cylinder(d=0.5,h=vb_z-zA);                             // Kanüle
}
module assembly(cut=false, wound=false) {
  color("OliveDrab") if (cut) half(false) body(); else body();
  syringes(wound);
  color("Peru") if (cut) half(false) valve(); else valve();
  translate([x_car + (wound ? -stroke : 0),0,zA]) { color("Gold") if (cut) carriage_half(false); else carriage();
    if (cut) color("SlateGray") for (i=[0:2]) translate([7+i*6.3,0,0]) sphere(d=6); }
  color("Tan") { if (!cut) fin_r(); fin_l(); }
  color("DimGray") wire_all();
}

if (part=="body_right") rotate([-90,0,0]) half(true)  body();
if (part=="body_left")  rotate([90,0,0])  half(false) body();
if (part=="carriage")   { rotate([-90,0,0]) carriage_half(true); translate([0,14,0]) rotate([90,0,0]) carriage_half(false); }
if (part=="valve")      valve();
if (part=="plug")       plug();
if (part=="fin_right")  linear_extrude(height=fin_t) fin2d();
if (part=="fin_left")   linear_extrude(height=fin_t) mirror([0,1]) fin2d();
if (part=="all")  assembly(false);
if (part=="cut")  assembly(true, true);
