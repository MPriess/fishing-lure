// 026 – Wellengleiter
// Ein Schwimmer, der Auf-und-ab-Bewegung in Vortrieb umsetzt – nach dem Prinzip des
// Wave Gliders (wellengetriebenes Meeresdrohnen-Prinzip), hier erstmals als Köder.
// Ein Flügelpaar sitzt auf einer quer durch den Körper laufenden Welle und kann frei
// um ±stop kippen. Geht der Köder hoch (Welle hebt die Pose, Rute hebt an), stellt die
// Anströmung von oben die Flügel auf -stop; geht er runter, auf +stop. In BEIDEN Fällen
// lenken die schräg gestellten Flügel Wasser nach hinten -> Vortrieb nach vorn.
// Unter einer Pose zieht der Köder in Wellen von selbst vom Angler weg und hält die
// Schnur gespannt; an der Rute gezupft gleitet er bei jedem Hub UND jedem Fall vorwärts.
// Lizenz: CC BY-SA 4.0
//
// Koordinaten = Wasserlage: x nach vorn, z nach oben, Teilungsebene y = 0.

part = "all";      // "all" | "right" | "left" | "wing" | "mech"
fn = 48; $fn = fn;

// Körper: [x, halbe Breite, halbe Höhe]
prof = [[40,3,4],[32,7,10],[18,9,13.5],[2,9,13.5],[-14,7,10.5],[-28,4,6],[-35,2.2,3]];

// Flügelwelle
P = [4, 0];            // Drehachse (x, z)
shaft_d = 4.0; bore_d = 4.5;
stop = 22;             // Taschen-Sweep ±; mit Spiel wirksamer Anschlag ≈ ±25°
tab_L = 3.4; tab_w = 3.0;    // Anschlagnase auf der Welle (zeigt senkrecht zum Flügel)
// Flügel
c_front = 6; c_rear = 14;    // Sehne vor / hinter der Achse (Achse bei 30 % Sehne)
c_tip = 15;                  // Sehne an der Spitze
root_y = 9.8; tip_y = 40;    // Flügelwurzel / -spitze (halbe Spannweite)
wing_t = 2.0;

// Draht: Rückenöse (Vorfach/Pose) -> Bauchöse (Drilling), senkrecht knapp vor der Welle = über dem Schwerpunkt
wire_d = 1.3; wire_x = 10;
balls = [[26,-4.5,8],[16,-7.5,8],[33.5,-1,6]];   // [x, z, Ø] Stahlkugeln, Schwerpunkt unter der Rückenöse
pins = [[35.5,3.5],[-12,4],[-24,0.5],[0,-8.5]]; pin_d = 1.95;

module ell(p, k=0) translate([p[0],0,0]) scale([3.2,max(p[1]-k,0.1),max(p[2]-k,0.1)]) sphere(r=1);
module chain(k=0) for (i=[0:len(prof)-2]) hull() { ell(prof[i],k); ell(prof[i+1],k); }

module tail() for (s=[-1,1]) hull() {
    translate([-31,0,0]) rotate([90,0,0]) cylinder(r=2.2, h=2.4, center=true);
    translate([-47,0,s*10]) rotate([90,0,0]) cylinder(r=1.4, h=1.6, center=true);
    translate([-44,0,0]) rotate([90,0,0]) cylinder(r=1, h=1.6, center=true);
}
module body_solid() union() { chain(); tail(); }

module sector(a0, a1, r) polygon(concat([[0,0]], [for (a=[a0:2:a1]) [r*cos(a), r*sin(a)]]));

module holes() {
    // Wellenbohrung quer durch
    translate([P[0],0,P[1]]) rotate([90,0,0]) cylinder(d=bore_d, h=40, center=true, $fn=32);
    // Anschlagtasche für die Nase (Mitte, y=0): Nase steht senkrecht zum Flügel
    translate([P[0],0,P[1]]) for (a=[-stop:2.5:stop-2.5]) hull() for (b=[a, a+2.5]) rotate([0,-b,0])
        translate([-tab_w/2-0.35, -tab_w/2-0.4, 0]) cube([tab_w+0.7, tab_w+0.8, shaft_d/2+tab_L-0.3+0.5]);
    // Draht
    hull() { translate([wire_x,0,20]) sphere(d=wire_d,$fn=12); translate([wire_x,0,-20]) sphere(d=wire_d,$fn=12); }
    // Kugeln (zur Teilungsebene offen)
    for (b=balls) translate([b[0],0,b[1]]) sphere(d=b[2]+0.2, $fn=32);
    for (p=pins) translate([p[0],0,p[1]]) rotate([90,0,0]) cylinder(d=pin_d, h=6, center=true, $fn=16);
    for (s=[-1,1]) translate([31, s*4.2, 4.5]) rotate([s*-90,0,0]) cylinder(r=1.8, h=8);   // Augen
}
module body() difference() { body_solid(); holes(); }

// Flügel im eigenen System: Achse = y-Achse, Sehne entlang x (vorn +), Platte z 0..wing_t
// Welle: Ø shaft_d mit Unterkante bei z=0 (flach druckbar, Platte 1 mm aus der Achsmitte)
module wing_local() {
    zc = shaft_d/2;
    // Welle + Nase
    translate([0,0,zc]) rotate([90,0,0]) cylinder(d=shaft_d, h=2*root_y+0.4, center=true, $fn=32);
    translate([-tab_w/2, -tab_w/2, zc]) cube([tab_w, tab_w, shaft_d/2 + tab_L - 0.3]);
    for (s=[-1,1]) {
        hull() {
            translate([-c_rear, s*root_y - (s>0?0:2), 0]) cube([c_front+c_rear, 2, wing_t]);
            translate([c_front-3-0, s*tip_y, 0]) cylinder(r=3, h=wing_t);
            translate([c_front-c_tip+3, s*tip_y, 0]) cylinder(r=3, h=wing_t);
        }
        // Wurzel-Nabe: Platte -> Welle
        hull() {
            translate([0, s*(root_y+0.6), zc]) rotate([90,0,0]) cylinder(d=shaft_d, h=1.2, center=true, $fn=32);
            translate([-3, s*(root_y+1)-1, 0]) cube([6, 2, wing_t]);
        }
    }
}
module wing_placed(a) translate([P[0],0,P[1]]) rotate([0,-a,0]) translate([0,0,-shaft_d/2]) wing_local();

module right_half() intersection() { body(); translate([-100,-50,-50]) cube([200,50,100]); }
module left_half()  intersection() { body(); translate([-100,0,-50])   cube([200,50,100]); }

if (part=="right") rotate([-90,0,0]) right_half();
if (part=="left")  rotate([90,0,0])  left_half();
if (part=="wing")  wing_local();
if (part=="all")   { color("Silver") body(); color("DarkOrange") wing_placed(-stop); }
if (part=="mech")  { color("Silver") right_half(); color("DarkOrange") wing_placed(-stop); color("SteelBlue",0.6) wing_placed(stop); }
