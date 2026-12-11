// ============================================================================
// 001 – Ahornflieger
// Einflügliger Vertikalköder nach dem Vorbild des Ahornsamens: Er dreht sich frei
// auf einer Drahtachse. Fällt er durchs Wasser, kreiselt er wie ein Ahornsamen
// (Autorotation, langsames, blitzendes Absinken). Beim Anzug läuft er als
// einflügliger Propeller mit unwuchtigem Druckpuls um den Draht.
// Lizenz: CC BY-SA 4.0
// ============================================================================

// ---------- Auswahl ----------------------------------------------------------
part = "all";      // "all" (montiert, Vorschau) | "base" (Flügel + Unterschale) | "cap" (Deckel)
fn   = 48;         // Auflösung; Export mit -D fn=96
$fn  = fn;

// ---------- Nuss (Samenkapsel, enthält Gewicht und Achse) ---------------------
nut_rx    = 10;    // halbe Länge der Nuss in Flügelrichtung [mm]
nut_ry    = 7.5;   // halbe Breite [mm]
nut_rz    = 7;     // halbe Höhe des Ellipsoids (vor dem Abflachen) [mm]
nut_h     = 4.8;   // Höhe jeder Halbschale ab Teilungsebene (flache Pole) [mm]

// ---------- Gewicht ----------------------------------------------------------
ball_d    = 6;     // Stahlkugel-Ø [mm] (4.5 / 6); Tasche bekommt +0.2 mm Spiel
ball_x    = -3.5;  // Lage der Kugeltasche (negativ = vom Flügel weg)

// ---------- Drahtachse (integrierter Wirbel) ---------------------------------
bore_d    = 1.2;   // Bohrung für 0.8-mm-Edelstahldraht, Körper dreht frei
bore_x    = 5.0;   // Lage der Achse (nahe Gesamtschwerpunkt, siehe README)
bore_y    = -1.2;

// ---------- Flügel -----------------------------------------------------------
wing_L    = 50;    // Flügellänge ab Nussmitte [mm]
wing_root = 7;     // Breite an der Wurzel [mm]
wing_max  = 17;    // zusätzliche Breite im Bauch [mm]
wing_bulge= 0.55;  // Form des Bauchs (kleiner = Bauch weiter vorn)
le_y      = 5.0;   // y-Lage der geraden Vorderkante (Ader)
t_le      = 2.4;   // Dicke an der Vorderkante (Ader) [mm]
t_te      = 1.2;   // Dicke an der Hinterkante [mm]
tip_round = 2.5;   // Verrundung der Kontur [mm]

// ---------- Passstifte -------------------------------------------------------
pin_d     = 1.75;  // Stift = Stück 1.75-mm-Filament
pin_clear = 0.25;  // Spiel im Loch
pin_len   = 2.5;
pins      = [[6, 3]];   // ein Stift + Draht in der Achse richten die Schalen aus

// ============================================================================
function w(x) = wing_root*(1 - x/wing_L) + wing_max*sin(180*pow(x/wing_L, wing_bulge));

module outline() {
    N = 60;
    le = [for (i=[0:N]) [i*wing_L/N, le_y]];
    te = [for (i=[N:-1:0]) let(x=i*wing_L/N) [x, le_y - w(x)]];
    offset(r=tip_round) offset(delta=-tip_round) polygon(concat(le, te));
}

// Dickenverlauf: Ebene von t_le (Vorderkante) nach t_te (Hinterkante)
module thickness_wedge() {
    span = wing_root + wing_max;
    ang  = atan((t_le - t_te)/span);
    translate([0, le_y, t_le]) rotate([-ang, 0, 0])
        translate([-50, -200, -100]) cube([200, 200, 100]);
}

module wing() {
    intersection() {
        linear_extrude(t_le) outline();
        thickness_wedge();
    }
}

module nut_half() {   // Halbschale, Teilungsebene bei z=0
    intersection() {
        scale([nut_rx, nut_ry, nut_rz]) sphere(1);
        translate([-50, -50, 0]) cube([100, 100, nut_h]);
    }
}

module pocket() {     // halbe Kugeltasche
    translate([ball_x, 0, -1]) cylinder(d=ball_d+0.2, h=(ball_d+0.2)/2 + 1);
}

module bore() { translate([bore_x, bore_y, -1]) cylinder(d=bore_d, h=50, $fn=24); }

module base() {       // gedruckt mit Teilungsebene auf dem Bett
    difference() {
        union() { nut_half(); wing(); }
        pocket();
        bore();
        for (p=pins) translate([p[0], p[1], -1]) cylinder(d=pin_d+pin_clear, h=pin_len+1.4, $fn=24);
    }
}

module cap() {        // gedruckt mit Teilungsebene auf dem Bett
    difference() {
        nut_half();   // Passstifte = lose Filamentstücke, daher nur Löcher
        pocket();
        bore();
        for (p=pins) translate([p[0], p[1], -1]) cylinder(d=pin_d+pin_clear, h=pin_len+1.4, $fn=24);
    }
}

if (part == "base") base();
else if (part == "cap") cap();
else {
    color("peru") mirror([0,0,1]) base();
    color("sienna") cap();
    // Draht + Ösen (nur Vorschau)
    color("silver") translate([bore_x, bore_y, -14]) cylinder(d=0.8, h=28, $fn=12);
    color("silver") translate([bore_x, bore_y, 15]) rotate([90,0,0]) rotate_extrude($fn=24) translate([1.6,0]) circle(d=0.8, $fn=12);
    color("silver") translate([bore_x, bore_y, -15]) rotate([90,0,0]) rotate_extrude($fn=24) translate([1.6,0]) circle(d=0.8, $fn=12);
}
