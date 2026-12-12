// 028 – Biegeblinker
// Ein Löffelblinker mit "eingebauter Geschwindigkeitsregelung": Der vordere Teil ist
// steif, die hintere Hälfte ist eine dünne, stark vorgekrümmte Biegezunge. Der
// Staudruck biegt die Zunge mit zunehmendem Tempo flacher (∝ v²). Langsam geführt
// hat der Blinker eine tiefe Krümmung und taumelt weit, schnell geführt flacht er sich
// selbst ab und überdreht nicht (kein Rotieren, kein Schnurdrall).
// Gedruckt wird er HOCHKANT: Die Krümmung liegt in der Druckebene, die Zunge ist eine
// einzelne Wand (0,45 mm) – die Biegespannungen laufen entlang der Bahnen, nicht über
// die Schichtgrenzen.
// Lizenz: CC BY-SA 4.0
//
// Koordinaten = Drucklage: x = Längsachse (Nase -> Schwanz), y = Wölbrichtung,
// z = Breite (Druckhöhe).

part = "all";        // "all" | "flap045" | "flap060" | "mech"
fn = 48; $fn = fn;
flap_t = 0.45;       // Zungendicke (0,45 = langsame Führung, 0,60 = Schleppen)

W = 20;              // Breite
t_rigid = 1.8;
x_hinge = 28;        // Beginn der Zunge
x_end = 56;          // Spitze
R1 = 150; R2 = 60;   // Krümmungsradien: steifer Teil / Zunge (Ruhelage)
bulb_r = 4.8; rod_d = 6.2;     // Kopfwulst mit Bohrung für Stahlstift Ø6 × 18
pad_L = 6; pad_W = 8;          // Schwanzpolster für Sprengring
ring_d = 2.0;

function yc(x) = x <= x_hinge ? -x*x/(2*R1)
                              : -x_hinge*x_hinge/(2*R1) - x_hinge/R1*(x-x_hinge) - (x-x_hinge)*(x-x_hinge)/(2*R2);
function dyc(x) = x <= x_hinge ? -x/R1 : -x_hinge/R1 - (x-x_hinge)/R2;
function nrm(x) = let(d=dyc(x), l=sqrt(1+d*d)) [-d/l, 1/l];
function th(x, tf) = x < x_hinge-3 ? t_rigid
                   : x < x_hinge+1 ? t_rigid + (tf-t_rigid)*(x-(x_hinge-3))/4
                   : tf;
xs = [for (i=[0:120]) i*x_end/120];
function band(tf) = concat(
    [for (x=xs) [x, yc(x)] + nrm(x)*th(x,tf)/2],
    [for (i=[len(xs)-1:-1:0]) let(x=xs[i]) [x, yc(x)] - nrm(x)*th(x,tf)/2]);

module blade(tf) linear_extrude(W) polygon(band(tf));
module bulb() linear_extrude(W) circle(r=bulb_r);
module nose_tab() translate([0,0,W/2-3]) linear_extrude(6) hull() {
    translate([-bulb_r+1,-t_rigid/2]) square([1, t_rigid]);
    translate([-10.5,-t_rigid/2]) square([1, t_rigid]);
}
module tail_pad(tf) let(x0=x_end-pad_L) translate([0,0,W/2-pad_W/2]) linear_extrude(pad_W)
    polygon(concat([for (i=[0:12]) let(x=x0+i*pad_L/12) [x, yc(x)] + nrm(x)*t_rigid/2],
                   [for (i=[12:-1:0]) let(x=x0+i*pad_L/12) [x, yc(x)] - nrm(x)*t_rigid/2]));

module spoon(tf) difference() {
    union() { blade(tf); bulb(); nose_tab(); tail_pad(tf); }
    translate([0,0,-1]) cylinder(d=rod_d, h=W+2);                       // Stahlstift
    translate([-8,0,W/2]) rotate([90,0,0]) cylinder(d=ring_d, h=10, center=true, $fn=16);   // Schnuröse
    let(x=x_end-pad_L/2, n=nrm(x)) translate([x, yc(x), W/2])
        rotate([0,0,atan2(n[1],n[0])]) rotate([0,90,0]) cylinder(d=ring_d, h=10, center=true, $fn=16);   // Hakenöse
}

if (part=="all")     color("Silver") spoon(flap_t);
if (part=="flap045") spoon(0.45);
if (part=="flap060") spoon(0.60);
if (part=="mech")    { color("Silver") spoon(0.45);
                       // abgeflachte Zunge bei schneller Führung (Schätzung: Pfeilhöhe halbiert)
                       color("SteelBlue",0.6) translate([0,0,-0.01]) linear_extrude(W+0.02) polygon(band_fast()); }
function yf(x) = x <= x_hinge ? yc(x) : yc(x_hinge) + dyc(x_hinge)*(x-x_hinge) - (x-x_hinge)*(x-x_hinge)/(2*2*R2);
function band_fast() = let(xx=[for (i=[0:60]) x_hinge + i*(x_end-x_hinge)/60]) concat(
    [for (x=xx) [x, yf(x)+0.25]], [for (i=[60:-1:0]) [xx[i], yf(xx[i])-0.25]]);
