// 030 – Gleichtakt
// Ein Schwarm-Gespann, das den AUSSENSEITER-EFFEKT ausnutzt: Räuber greifen in einem
// Schwarm bevorzugt das Tier an, das sich anders bewegt (Landeau & Terborgh 1986,
// Forellenbarsch und Silberelritzen). Vier hakenlose Mini-Löffel ("Schwarm") hängen an
// elastischen Stielen eines gemeinsamen Koppelstegs. Jeder Löffel ist ein selbsterregter
// Schwinger; über die Nachgiebigkeit des frei hängenden Stegs koppeln sie und laufen sich
// – wie Huygens' Pendeluhren an einer gemeinsamen Wand – in einen GEMEINSAMEN TAKT ein.
// Der einzige Köder mit Haken ("Außenseiter") hängt an einem Vorfach hinter der Mitte,
// ist NICHT gekoppelt und hat eine andere Krümmung, also eine andere Frequenz: er
// läuft immer aus dem Takt.
// Lizenz: CC BY-SA 4.0
//
// Löffel: Drucklage hochkant (x = Länge, y = Wölbrichtung, z = Höhe der Silhouette).
// Steg: flach gedruckt (x nach hinten, y quer, z Dicke).

part = "all";      // "all" | "teaser" | "odd" | "bar"
fn = 48; $fn = fn;

// Mini-Löffel
L = 42; H = 15; t = 1.2;
R_teaser = 55;     // Krümmung Schwarm-Löffel
R_odd = 36;        // Krümmung Außenseiter (tiefer -> langsamer, weiter, anderer Takt)
ring_d = 1.8;

function yc(x, R) = -x*x/(2*R);
function nrm(x, R) = let(d=-x/R, l=sqrt(1+d*d)) [-d/l, 1/l];
module band(R) linear_extrude(H+2, center=true) polygon(concat(
    [for (i=[0:60]) let(x=i*L/60) [x, yc(x,R)] + nrm(x,R)*t/2],
    [for (i=[60:-1:0]) let(x=i*L/60) [x, yc(x,R)] - nrm(x,R)*t/2]));
// Fischsilhouette in x-z (seitlich), als Prisma entlang y
module silhouette() rotate([90,0,0]) linear_extrude(60, center=true) union() {
    hull() { translate([4,0]) circle(r=4.5); translate([16,0]) scale([1.6,1]) circle(r=H/2); translate([33,0]) circle(r=2.2); }
    hull() { translate([33,0]) circle(r=1.8); translate([42,6.5]) circle(r=0.8); translate([39,0]) circle(r=0.6); }
    hull() { translate([33,0]) circle(r=1.8); translate([42,-6.5]) circle(r=0.8); translate([39,0]) circle(r=0.6); }
}
module spoon(R, tailhole=false) difference() {
    intersection() { band(R); silhouette(); }
    translate([2.2, yc(2.2,R), 0]) rotate([0,0,atan2(nrm(2.2,R)[1],nrm(2.2,R)[0])]) rotate([0,90,0]) cylinder(d=ring_d, h=6, center=true, $fn=16);
    if (tailhole) let(x=28) translate([x, yc(x,R), 0]) rotate([0,0,atan2(nrm(x,R)[1],nrm(x,R)[0])]) rotate([0,90,0]) cylinder(d=ring_d, h=6, center=true, $fn=16);
    for (z=[-1,1]) translate([12, yc(12,R), z*0]) rotate([0,0,atan2(nrm(12,R)[1],nrm(12,R)[0])]) translate([t/2-0.3,0,0]) rotate([0,90,0]) cylinder(d=3.2, h=1, $fn=24);   // Augenmulde (Klebeauge)
}

// Koppelsteg
bar_t = 2.5;                       // Dicke (z)
span = [-27, -9, 9, 27];           // Stiel-Positionen (y)
stem_L = 16; stem_w = 1.2;         // Stiel: Länge, Breite (y) – Kopplungsstärke
cross_w = 4;                       // Quersteg-Breite (x)
module eye(p, d_out=5.2, d_in=2.0) translate(p) difference() { cylinder(d=d_out, h=bar_t); translate([0,0,-1]) cylinder(d=d_in, h=bar_t+2, $fn=16); }
module bar() union() {
    // Quersteg
    hull() { translate([0, span[0], 0]) cylinder(d=cross_w, h=bar_t); translate([0, span[3], 0]) cylinder(d=cross_w, h=bar_t); }
    // Zugdreieck zur Schnuröse
    for (s=[-1,1]) hull() { translate([0, s*14, 0]) cylinder(d=2.4, h=bar_t); translate([-14, 0, 0]) cylinder(d=2.4, h=bar_t); }
    eye([-16.5, 0, 0]);
    // Stiele
    for (y=span) { translate([0, y-stem_w/2, 0]) cube([stem_L, stem_w, bar_t]); eye([stem_L+2.3, y, 0]); }
    // Vorfach-Öse in der Mitte hinten (kurzer steifer Stummel)
    hull() { translate([0,0,0]) cylinder(d=3, h=bar_t); translate([5,0,0]) cylinder(d=3, h=bar_t); }
    eye([7.3, 0, 0]);
}

if (part=="teaser") translate([0,0,H/2]) spoon(R_teaser);
if (part=="odd")    translate([0,0,H/2]) spoon(R_odd, true);
if (part=="bar")    bar();
if (part=="all") {
    color("DarkSlateGray") bar();
    for (y=span) color("Silver") translate([stem_L+5.5, y, bar_t/2]) rotate([90,0,0]) spoon(R_teaser);
    color("Gold") translate([95, 0, bar_t/2]) rotate([90,0,0]) spoon(R_odd, true);
}
