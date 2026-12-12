// 027 – Heberpopper
// Ein Popper mit eingebautem Heber-Taktgeber (Glockenheber / Tantalusbecher): Beim
// gleichmäßigen Einholen drückt der Staudruck im Popper-Maul Wasser durch eine feine
// Düse in einen Tank im Kopf ÜBER der Wasserlinie. Der Kopf wird langsam schwer und
// taucht ein, der Becher gräbt sich tiefer -> lautere Plopps. Erreicht der Pegel den
// Scheitel des Hebers, springt der Heber an und leert den Tank schlagartig nach unten:
// der Kopf schnellt hoch. Dann füllt sich der Tank wieder. Ergebnis: ein Popper, der
// beim stumpfen Durchkurbeln von selbst im Takt nickt und Pause macht – ohne Rutenarbeit.
// Unterhalb einer Mindestgeschwindigkeit reicht der Staudruck nicht bis zum Scheitel:
// dann läuft er nur kopflastig (Geschwindigkeitsschalter).
// Lizenz: CC BY-SA 4.0
//
// Koordinaten = Wasserlage: x nach vorn, z nach oben, Teilungsebene y = 0.

part = "all";      // "all" | "right" | "left" | "flow"
fn = 48; $fn = fn;

prof = [[33,11,11],[28,14,14],[10,14,14],[-10,12,12],[-24,7.5,7.5],[-31,3.5,3.5]];
wall = 1.4;
cup_c = [45, 0]; cup_r = 12;                 // Popper-Becher (Kugelschnitt)

// Tank (über der Wasserlinie) und Heber
tank_x = [4, 28]; tank_z = [3, 12.5];
inlet_d = 1.2;   inlet = [[37,-5],[24,-5],[24,4]];          // Düse: Becher -> Tankboden
vent_d = 1.5;    vent_x = 18;                                  // Entlüftung oben
siph_d = 3.0;    crest_z = 10;                                 // Heber Ø und Scheitel (Mitte)
siphon = [[5.5,3.5],[-1,3.5],[-1,crest_z],[-4.5,crest_z],[-4.5,-17]];

// Draht: Nasenöse unter dem Becher -> Bauchöse; Schwanzöse eingeklebt
wire_d = 1.3; wire_z = -8; belly_x = 10;
balls = [[2,-8.7,6]];
pins = [[31,3],[14,-3.5],[-9,3],[-25,1.5]]; pin_d = 1.95;

module ell(p, k=0) translate([p[0],0,0]) scale([3.2,max(p[1]-k,0.1),max(p[2]-k,0.1)]) sphere(r=1);
module chain(k=0) for (i=[0:len(prof)-2]) hull() { ell(prof[i],k); ell(prof[i+1],k); }
module path(pts, d) for (i=[0:len(pts)-2]) hull() {
    translate([pts[i][0],0,pts[i][1]]) sphere(d=d, $fn=16);
    translate([pts[i+1][0],0,pts[i+1][1]]) sphere(d=d, $fn=16);
}

module body_solid() difference() { chain(); translate([cup_c[0],0,cup_c[1]]) sphere(r=cup_r, $fn=64); }

module flow() {   // alles, was Wasser führt
    intersection() { chain(wall); translate([tank_x[0], -20, tank_z[0]]) cube([tank_x[1]-tank_x[0], 40, tank_z[1]-tank_z[0]]); }
    path(inlet, inlet_d);
    translate([inlet[0][0]+4,0,inlet[0][1]]) rotate([0,90,0]) cylinder(d=inlet_d, h=1, center=true, $fn=16);
    hull() { translate([vent_x,0,tank_z[1]-1]) sphere(d=vent_d,$fn=12); translate([vent_x,0,19]) sphere(d=vent_d,$fn=12); }
    path(siphon, siph_d);
}
// Luftkammer = Innenraum minus Schutzzonen (1,6 mm) um alles Funktionale
k = 2*wall;
module keepout() {
    translate([tank_x[0]-wall, -20, tank_z[0]-wall]) cube([tank_x[1]-tank_x[0]+k, 40, tank_z[1]-tank_z[0]+k]);
    path(inlet, inlet_d+k); path(siphon, siph_d+k);
    hull() { translate([vent_x,0,tank_z[1]-1]) sphere(d=vent_d+k,$fn=12); translate([vent_x,0,19]) sphere(d=vent_d+k,$fn=12); }
    hull() { translate([40,0,wire_z]) sphere(d=wire_d+k,$fn=12); translate([belly_x,0,wire_z]) sphere(d=wire_d+k,$fn=12); }
    hull() { translate([belly_x,0,wire_z]) sphere(d=wire_d+k,$fn=12); translate([belly_x,0,-19]) sphere(d=wire_d+k,$fn=12); }
    translate([-40,0,0]) rotate([0,90,0]) cylinder(d=wire_d+0.2+k, h=12+wall, $fn=12);
    for (b=balls) translate([b[0],0,b[1]]) sphere(d=b[2]+0.2+k, $fn=32);
    for (p=pins) translate([p[0],0,p[1]]) rotate([90,0,0]) cylinder(d=pin_d+k, h=40, center=true, $fn=16);
    for (s=[-1,1]) translate([30, s*8, 5]) rotate([s*-90,0,0]) translate([0,0,-wall]) cylinder(r=2+wall, h=8);
    translate([cup_c[0],0,cup_c[1]]) sphere(r=cup_r+wall, $fn=64);
    translate([29,-30,-30]) cube([30,60,60]);      // Kopf massiv (Becherrand)
    translate([-60,-30,-30]) cube([32,60,60]);     // Schwanzspitze massiv
}
module air() difference() { chain(wall); keepout(); }
module holes() {
    flow(); air();
    hull() { translate([40,0,wire_z]) sphere(d=wire_d,$fn=12); translate([belly_x,0,wire_z]) sphere(d=wire_d,$fn=12); }
    hull() { translate([belly_x,0,wire_z]) sphere(d=wire_d,$fn=12); translate([belly_x,0,-19]) sphere(d=wire_d,$fn=12); }
    translate([-40,0,0]) rotate([0,90,0]) cylinder(d=wire_d+0.2, h=12, $fn=12);     // Schwanzöse (eingeklebt)
    for (b=balls) translate([b[0],0,b[1]]) sphere(d=b[2]+0.2, $fn=32);
    for (p=pins) translate([p[0],0,p[1]]) rotate([90,0,0]) cylinder(d=pin_d, h=6, center=true, $fn=16);
    for (s=[-1,1]) translate([30, s*8, 5]) rotate([s*-90,0,0]) cylinder(r=2, h=8);   // Augen
}
module body() difference() { body_solid(); holes(); }

module right_half() intersection() { body(); translate([-100,-50,-50]) cube([200,50,100]); }
module left_half()  intersection() { body(); translate([-100,0,-50])   cube([200,50,100]); }

if (part=="right") rotate([-90,0,0]) right_half();
if (part=="left")  rotate([90,0,0])  left_half();
if (part=="all")   color("Khaki") body();
if (part=="flow")  { color("Khaki") right_half(); color("DodgerBlue") intersection() { flow(); chain(); } color("WhiteSmoke") intersection() { air(); translate([-100,-0.3,-50]) cube([200,0.3,100]); } }
