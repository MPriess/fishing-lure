// 035 – Momentaufnahme
// Ein Gliederfisch nach dem Prinzip des Kamera-Gelenkarms (Kugelkette mit Seilzug):
// Fünf Glieder sitzen mit Kugelgelenken aufeinander, die Schnur läuft durch die
// Kugelmittelpunkte bis zum Haken am Schwanz. Schnur straff -> die Gelenke werden
// zusammengepresst und durch Reibung VERRIEGELT, und zwar in genau der Haltung, die der Fisch
// in diesem Moment hatte. Weil die Schnur durch die Kugelmitten läuft, erzeugt der Zug kein
// Rückstellmoment: Der Fisch "erstarrt" krumm und schießt in eine zufällige Richtung.
// Schnur locker -> die Kette wird schlaff und faltet sich neu.
// Jeder Ruck = eine neue Momentaufnahme, eine neue Fluchtrichtung.
// Lizenz: CC BY-SA 4.0
//
// Koordinaten: x nach vorn (Nase), z nach oben, gestreckte Lage.

part = "all";    // "all" | "head_r" | "head_l" | "seg1".."seg4" | "bent" | "cut"
$fn = 48;

prof = [[44,3.5,4.5],[38,7,9.5],[24,8,10],[6,7.5,9.5],[-12,6,7.5],[-28,4,5],[-40,1.5,5.5]];
J  = [30, 15, 0, -15];    // Gelenkmittelpunkte (x)  -> 5 Glieder
rb = 4;                   // Kugelradius
rn = 2.6;                 // Halsradius
clr = 0.2;                // Spiel Kugel/Pfanne
gf = 3.3;                 // Spalt vor dem Gelenk (Rückseite vorderes Glied)
gb = 0.5;                 // Spalt hinter dem Gelenk (Vorderseite hinteres Glied)
th_max = 25;              // Knickwinkel, den der Spalt erlaubt
ch_d = 1.4;               // Schnurkanal (Fluorocarbon 0,35–0,45 mm)
wall = 1.2;
balls = [[37,-5,5]];            // Wolfram im Kopf (x,z,Ø)
hpins = [[42,2.5],[35.5,4.8]]; pin_d = 1.95;

module ell(p,k=0) translate([p[0],0,0]) scale([3.2,max(p[1]-k,0.1),max(p[2]-k,0.1)]) sphere(r=1);
module chain(k=0) for (i=[0:len(prof)-2]) hull() { ell(prof[i],k); ell(prof[i+1],k); }
module xcyl(x0,x1,d) translate([min(x0,x1),0,0]) rotate([0,90,0]) cylinder(d=d, h=abs(x1-x0), $fn=24);

function xf(i) = (i==0) ? 80 : J[i-1] - gb;     // Vorderfläche
function xr(i) = (i==len(J)) ? -80 : J[i] + gf; // Rückfläche

module seg_raw(i) difference() {
    union() {
        intersection() { chain(); translate([xr(i), -30, -30]) cube([xf(i)-xr(i), 60, 60]); }
        if (i < len(J)) { translate([J[i],0,0]) sphere(r=rb); xcyl(J[i]+2, xr(i)+0.5, 2*rn); }
    }
    if (i > 0) translate([J[i-1],0,0]) sphere(r=rb+clr);                  // Pfanne
    xcyl(-80, 80, ch_d);                                                   // Schnurkanal
    if (i < len(J)) translate([J[i],0,0]) rotate([0,-90,0])                // Aufweitung in der Kugel
        cylinder(r1=ch_d/2, r2=ch_d/2+(rb+0.5)*tan(th_max)+0.2, h=rb+0.5, $fn=24);
}
module seg_air(i) difference() {
    intersection() { chain(wall+0.4); translate([xr(i)+wall, -30, -30]) cube([max(0.1, xf(i)-xr(i)-2*wall), 60, 60]); }
    xcyl(-80, 80, ch_d+2*wall+0.6);
    if (i > 0) translate([J[i-1],0,0]) sphere(r=rb+clr+wall+0.3);
    if (i == 0) { for (b=balls) translate([b[0],0,b[1]]) sphere(d=b[2]+0.3+2*wall);
                  for (p=hpins) translate([p[0],0,p[1]]) rotate([90,0,0]) cylinder(d=pin_d+2*wall, h=30, center=true);
                  translate([40,-50,-50]) cube([100,100,100]); }
    translate([-100,-50,-50]) cube([100-26,100,100]);   // Schwanz (x < -26) massiv
}
module seg(i) difference() {
    seg_raw(i); seg_air(i);
    if (i == 0) { for (b=balls) translate([b[0],0,b[1]]) sphere(d=b[2]+0.3);
                  for (p=hpins) translate([p[0],0,p[1]]) rotate([90,0,0]) cylinder(d=pin_d, h=30, center=true, $fn=16); }
}

colors = ["Silver","LightSteelBlue","Silver","LightSteelBlue","Silver"];
bend = [14, -18, 22, -12];       // Beispielhaltung (Grad) für die Darstellung
function Rz(a,x) = [[cos(a),-sin(a),0, x - x*cos(a)],[sin(a),cos(a),0,-x*sin(a)],[0,0,1,0],[0,0,0,1]];
function chainM(i) = (i==0) ? [[1,0,0,0],[0,1,0,0],[0,0,1,0],[0,0,0,1]] : chainM(i-1) * Rz(bend[i-1], J[i-1]);

if (part=="all")    for (i=[0:len(J)]) color(colors[i]) seg(i);
if (part=="bent")   for (i=[0:len(J)]) color(colors[i]) multmatrix(chainM(i)) seg(i);
if (part=="cut")    intersection() { union() for (i=[0:len(J)]) color(colors[i]) seg(i); translate([-100,0,-50]) cube([200,50,100]); }
if (part=="clash")  for (i=[1:len(J)]) intersection() { multmatrix(chainM(i-1)) seg(i-1); multmatrix(chainM(i)) seg(i); }
if (part=="head_r") rotate([-90,0,0]) intersection() { seg(0); translate([-100,-50,-50]) cube([200,50,100]); }
if (part=="head_l") rotate([90,0,0])  intersection() { seg(0); translate([-100,0,-50])   cube([200,50,100]); }
// Glieder 1–4 stehend drucken: Pfannenseite (Vorderfläche) unten auf dem Bett
for (i=[1:len(J)]) if (part==str("seg",i)) rotate([0,90,0]) translate([-xf(i),0,0]) seg(i);
