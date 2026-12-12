// 058 – Klepsydra
// Wobbler mit gedruckter Wasseruhr: Nach dem Wurf schwimmt er auf (Topwater-Twitchen). Durch ein
// gedrucktes Kapillar-Labyrinth läuft langsam ein Tank voll – nach ≈ 25 s ist der Köder von selbst ein
// langsam steigender Suspender. Der nächste Wurf schleudert das Wasser durch die Heck-Entlüftung hinaus
// und stellt die Uhr zurück. Ausschließlich gedruckte Teile (außer Haken/Sprengringe).
// Lizenz: CC BY-SA 4.0
//
// Koordinaten: x = Längsachse (Nase +x), z oben, Teilungsebene y = 0 (Hälften liegend drucken).

part = "all";       // "all" | "body_right" | "body_left" | "eye"
$fn = 40;
col_back = "#203a5c"; col_belly = "#f2f2ea"; col_eye = "#ffcc33";

// ---------- Körper ----------
prof = [[40,6.5,7.5,0],[31,8.5,10,0],[8,9,11,0],[-14,7,8.5,0.5],[-30,3.8,5,1]];
module ell(q) translate([q[0],0,q[3]]) scale([3.2,q[1],q[2]]) sphere(r=1,$fn=56);
module chain() for (i=[0:len(prof)-2]) hull() { ell(prof[i]); ell(prof[i+1]); }
module tailfin() hull() { translate([-33,-0.8,-1.5]) cube([3,1.6,6]);
  translate([-43,0,7]) rotate([90,0,0]) cylinder(r=1.2,h=1.6,center=true);
  translate([-42,0,-4]) rotate([90,0,0]) cylinder(r=1.2,h=1.6,center=true); }
module lip() translate([37,0,-4]) rotate([0,24,0]) hull() for (s=[-1,1]) {
  translate([0,s*4.5,0]) cylinder(r=1.5,h=2.4,center=true); translate([16,s*5.5,0]) cylinder(r=2,h=2.4,center=true); }
// gedruckte Ösen (Ring in der xz-Ebene, Steg zum Körper), Innen-Ø 2,8, Ring 2 mm
eye_ri = 1.4; eye_ro = 3.4; eye_t = 3.2;
hooks = [[6,-12.6,90],[-27,-7.6,90],[45.4,-1.2,180]];      // Bauch, Heck, Schnur (Winkel = Stegrichtung)
module ring(c) translate([c[0],0,c[1]]) rotate([90,0,0]) difference() {
  hull() { cylinder(r=eye_ro,h=eye_t,center=true); rotate([0,0,c[2]]) translate([4.5,0,0]) cylinder(r=eye_ro,h=eye_t,center=true); }
  cylinder(r=eye_ri,h=eye_t+1,center=true,$fn=24); }
module body_outer() difference() { union() { chain(); tailfin(); lip(); snorkel(); for (h=hooks) ring(h); }
  for (h=hooks) translate([h[0],0,h[1]]) rotate([90,0,0]) cylinder(r=eye_ri,h=eye_t+1,center=true,$fn=24); }

// ---------- Wasseruhr ----------
// Tank: Decke steigt nach hinten zur Entlüftung an (höchster Punkt beim Schwimmen, tiefster beim Hängen/Wurf)
tank_r = 3.3; tank_sy = 1.7;
module tank() hull() for (p=[[16,-4.5],[4,-4.5],[16,0.5],[3.5,3.2]]) translate([p[0],0,p[1]]) scale([1,tank_sy,1]) sphere(r=tank_r,$fn=32);
vent = [2.5, 4.5]; vent_d = 3.5;
module vent() translate([vent[0],0,vent[1]]) cylinder(d=vent_d,h=14,$fn=24);   // Entlüftung durch die Schnorchelflosse
// Schnorchelflosse: hebt die Entlüftung auf z ≈ 15,5 – genug Höhe, damit unter Wasser die Luft gegen den Kapillardruck ausperlt
module snorkel() hull() { translate([-6,0,8.5]) scale([1,0.6,1]) sphere(r=2,$fn=24); translate([9,0,8.5]) scale([1,0.6,1]) sphere(r=2,$fn=24);
  translate([2.5,0,13]) sphere(r=3.1,$fn=40); translate([2.5,0,6]) cylinder(r=3.1,h=7,$fn=40); translate([-1.5,0,13.6]) scale([1,0.5,1]) sphere(r=1.5,$fn=20); }
// Kapillar-Labyrinth in der Teilungsebene: Kanal 1,0 (x bzw. z) × 0,8 (y)
kap_w = 1.0; kap_d = 0.8; pass_x = [29.0,26.8]; pass_z = [-7,3];
function kap_pts() = concat([[29.0,-11]],
  [for (i=[0:len(pass_x)-1]) each (i%2==0 ? [[pass_x[i],pass_z[0]],[pass_x[i],pass_z[1]]] : [[pass_x[i],pass_z[1]],[pass_x[i],pass_z[0]]])],
  [[19,-7]]);
module seg(a,b) hull() { translate([a[0],0,a[1]]) cube([kap_w,kap_d,kap_w],center=true); translate([b[0],0,b[1]]) cube([kap_w,kap_d,kap_w],center=true); }
module labyrinth() { p=kap_pts(); for (i=[0:len(p)-2]) seg(p[i],p[i+1]); }
// geschlossene Auftriebskammern: Hohlschale (Wand 1,8 mm) je Hälfte, durch einen 0,8-mm-Mittelsteg
// an der Teilungsebene schon vor dem Kleben dicht. Aussparungen um Tank, Labyrinth, Entlüftung, Augen, Ösen, Noppen.
wall = 2.8;
module chain_in() for (i=[0:len(prof)-2]) hull() for (q=[prof[i],prof[i+1]])
  translate([q[0],0,q[3]]) scale([3.2,q[1]-wall,q[2]-wall]) sphere(r=1,$fn=48);
module air() difference() {
  chain_in();
  translate([-100,-0.8,-50]) cube([200,1.6,100]);                                        // Mittelsteg
  hull() for (p=[[16,-4.5],[4,-4.5],[16,0.5],[3.5,3.2]]) translate([p[0],0,p[1]]) scale([1,tank_sy,1]) sphere(r=tank_r+1.4,$fn=24);   // Tankwand
  translate([17.0,-2.5,-20]) cube([14.4,5,17.5]); translate([20.4,-2.5,-20]) cube([11,5,26]);                                            // Labyrinth-Block
  translate([vent[0],0,0]) cylinder(d=6.2,h=20,$fn=24);                                  // Entlüftung
  for (s=[-1,1]) translate([eye_pos[0],s*1,eye_pos[1]]) rotate([s*-90,0,0]) cylinder(d=6.4,h=12,$fn=24);   // Augenfassung
  for (h=hooks) translate([h[0],0,h[1]]) sphere(r=7.2,$fn=24);                          // Ösenfüße
  for (p=pins) translate([p[0],0,p[1]]) rotate([90,0,0]) cylinder(d=5.6,h=20,center=true,$fn=20);  // Passnoppen
  translate([35.5,-50,-50]) cube([100,100,100]);                                         // Nase/Lippe massiv
  translate([-127,-50,-50]) cube([100,100,100]);                                         // Schwanzwurzel massiv
}

// ---------- Augen & Design ----------
eye_pos = [31, 3]; eye_d = 7.0; sock_d = 3.2; ey = 8.0;
module eye_sockets() for (s=[-1,1]) translate([eye_pos[0], s*(ey-2.4), eye_pos[1]]) rotate([s*-90,0,0]) cylinder(d=sock_d,h=10,$fn=20);
module eye_recess() for (s=[-1,1]) translate([eye_pos[0], s*(ey-0.3), eye_pos[1]]) rotate([s*-90,0,0]) cylinder(d=eye_d+0.4,h=10,$fn=40);
module eye_part() { scale([1,1,0.45]) sphere(d=eye_d,$fn=48); translate([0,0,-2.4]) cylinder(d=sock_d-0.25,h=2.5,$fn=20); }
module gill() intersection() { translate([44,0,0]) difference() { sphere(r=17,$fn=72); sphere(r=16.4,$fn=72); }
  union() { translate([-100,6.2,-50]) cube([200,50,100]); translate([-100,-56.2,-50]) cube([200,50,100]); } }

pins = [[10,8.5],[-29,1.5],[33,-5.5]];
module body_holes() { tank(); vent(); labyrinth(); air(); eye_sockets(); eye_recess(); gill(); }
module body() difference() { body_outer(); body_holes(); }
module half(r) intersection() { children(); translate([-100, r ? -50 : 0, -50]) cube([200,50,100]); }
module with_pins(r) { difference() { half(r) body(); if (!r) for (p=pins) translate([p[0],0,p[1]]) rotate([90,0,0]) cylinder(d=2.3,h=5.2,center=true,$fn=16); }
  if (r) for (p=pins) translate([p[0],0,p[1]]) rotate([-90,0,0]) cylinder(d=2.0,h=2.2,$fn=16); }

if (part=="body_right") rotate([-90,0,0]) with_pins(true);
if (part=="body_left")  rotate([90,0,0])  with_pins(false);
if (part=="eye")        translate([0,0,2.4]) eye_part();
if (part=="all") {
  color(col_back) intersection() { body(); translate([-100,-50,1]) cube([200,100,50]); }
  color(col_belly) intersection() { body(); translate([-100,-50,-50]) cube([200,100,51]); }
  color(col_eye) for (s=[-1,1]) translate([eye_pos[0], s*(ey-0.1), eye_pos[1]]) rotate([s*-90,0,0]) eye_part();
}
