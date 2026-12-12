// 024 – Sandgräber
// Sandaal-Köder, der sich selbst in den Sand gräbt. Die Schnur greift am SCHWANZ an,
// der Kopf ist schwer: Bei leichtem Zug hängt der Köder schräg mit der Nase auf dem
// Grund. Feines Zittern der Rute lässt ihn auf- und abwippen; eine Sägezahn-Haut
// (flache Rampen nach hinten, steile Stufen nach vorn) gleitet nasenvoran leicht
// durch den aufgelockerten Sand, rückwärts verhakt sie – das Wippen wird zu einem
// Vortrieb in den Sand (Ratschen-Prinzip, Vibration lockert den Sand lokal).
// Ein kräftiger Zug reißt ihn mit einer Sandwolke heraus – wie ein auffliegender Sandaal.
// Lizenz: CC BY-SA 4.0
//
// Koordinaten: x = Körperachse (Nase +x), Teilungsebene y = 0.

part = "all";      // "all" | "right" | "left"
fn = 48; $fn = fn;

// Grundprofil [x, Radius] (Talradius der Sägezähne)
prof = [[52,0.4],[46,2.6],[38,4.3],[28,5.3],[10,5.6],[-10,5.3],[-28,4.4],[-42,3.2],[-50,2.6],[-54,2.4]];
tooth_p = 3.0; tooth_h = 0.7; teeth_x = [-36, 40];

// Ballast: Kugelreihe in der Kopfhälfte (Stahl Ø6 oder Wolfram Ø6)
ball_d = 6; balls = [30, 23, 16, 9, 2];
// Draht: Schwanzöse (Schnur) -> Anker im Körper, mit Hakenschlaufe auf dem Rücken
wire_d = 1.3; anchor_x = -6; hook_x = -38;
// Schwanzflosse (Gabel, senkrecht)
fin_t = 1.2;
pins = [[37,-1.0],[-20,2.6],[-20,-2.6]]; pin_d = 1.95;

function r_at(x) = lookup(x, [for (p=prof) [p[0], p[1]]]);
function saw(x) = (x < teeth_x[0] || x > teeth_x[1]) ? 0 :
    let(ph = (teeth_x[1] - x) / tooth_p - floor((teeth_x[1] - x) / tooth_p)) tooth_h * ph;
// steigt von der Nase zum Schwanz innerhalb eines Zahns, dann steile Stufe
xs = [for (i=[0:0.25:106]) 52 - i];
module body_solid() {
    // rotate_extrude erzeugt um z; wir drehen z -> x
    rotate([0,90,0]) mirror([0,0,1]) rotate_extrude($fn=fn) polygon(concat([[0,-52]], [for (x=xs) [r_at(x) + saw(x), -x]], [[0,54]]));
    // Gabelflosse
    translate([-50,0,0]) rotate([90,0,0]) linear_extrude(fin_t, center=true)
        polygon([[2,-1.8],[2,1.8],[-8,7.5],[-11,6.5],[-6,0.9],[-6,-0.9],[-11,-6.5],[-8,-7.5]]);
}
module holes() {
    for (x=balls) translate([x,0,0]) sphere(d=ball_d+0.2);
    // Draht: Schwanzspitze -> Anker (Z-Haken-Tasche)
    hull() { translate([-62,0,0]) sphere(d=wire_d,$fn=12); translate([anchor_x,0,0]) sphere(d=wire_d,$fn=12); }
    hull() { translate([anchor_x,0,0]) sphere(d=wire_d,$fn=12); translate([anchor_x+3,0,2.2]) sphere(d=wire_d,$fn=12); }
    // Hakenschlaufe nach oben (Doppeldraht -> Schlitz 2,8 breit in x)
    hull() { translate([hook_x-0.7,0,0]) sphere(d=wire_d,$fn=12); translate([hook_x+0.7,0,0]) sphere(d=wire_d,$fn=12);
             translate([hook_x-0.7,0,8]) sphere(d=wire_d,$fn=12); translate([hook_x+0.7,0,8]) sphere(d=wire_d,$fn=12); }
    for (p=pins) translate([p[0],0,p[1]]) rotate([90,0,0]) cylinder(d=pin_d, h=5, center=true, $fn=16);
    for (s=[-1,1]) translate([43, s*2.6, 1.6]) rotate([s*-90,0,0]) cylinder(r=1.0, h=6);   // Augen
}
module body() difference() { body_solid(); holes(); }
module right_half() intersection() { body(); translate([-100,-50,-50]) cube([200,50,100]); }
module left_half()  intersection() { body(); translate([-100,0,-50])   cube([200,50,100]); }

if (part=="right") rotate([-90,0,0]) right_half();
if (part=="left")  rotate([90,0,0])  left_half();
if (part=="all")   color("Khaki") body();
