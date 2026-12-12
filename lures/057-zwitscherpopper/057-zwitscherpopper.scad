// 057 – Zwitscherpopper
// Popper mit eingebauter, gedruckter Vogelpfeife. Beim Ruck staut der Becher Wasser in eine Pumpkammer;
// die verdrängte Luft strömt durch einen Windkanal über eine Schneide im Rücken – der Köder „zwitschert“
// bei jedem Plopp (≈ 2,3 kHz, 0,1 s) wie ein ins Wasser gefallener Vogel oder ein großes Insekt.
// Ausschließlich gedruckte Teile (außer Haken/Sprengringe). Schnur- und Hakenösen am gedruckten Rückgrat.
// Lizenz: CC BY-SA 4.0
//
// Koordinaten: x = Längsachse (Nase +x), z oben, Teilungsebene y = 0 (Hälften liegend drucken -> Ösen in der Schichtebene).

part = "all";       // "all" | "cut" | "body_right" | "body_left" | "eye"
$fn = 40;
col_back = "#1d3b2a"; col_belly = "#e9eef0"; col_eye = "#ff6a13";   // Farbvariante (für Renderings)

// ---------- Körper ----------
prof = [[38,9.5,9.5,0.5],[30,11,11,0.5],[8,11,11.5,0.5],[-18,8.5,9,1],[-34,4.5,5,1.5]];
module ell(q) translate([q[0],0,q[3]]) scale([3.2,q[1],q[2]]) sphere(r=1,$fn=56);
module chain() for (i=[0:len(prof)-2]) hull() { ell(prof[i]); ell(prof[i+1]); }
cup_c = [50.7,0,0.5];  cup_r = 13.5;                       // Popper-Becher
module tailfin() hull() { translate([-36,-0.8,-2]) cube([3,1.6,7]);
  translate([-48,0,9]) rotate([90,0,0]) cylinder(r=1.2,h=1.6,center=true);
  translate([-47,0,-6]) rotate([90,0,0]) cylinder(r=1.2,h=1.6,center=true); }
module dorsal() hull() { translate([-14,-0.8,8]) cube([12,1.6,2]);
  translate([-12,0,13.5]) rotate([90,0,0]) cylinder(r=1,h=1.6,center=true); }
// gedruckte Ösen (Ring in der xz-Ebene), Innen-Ø 2,8, Steg 2
eye_ri = 1.4;  eye_ro = 3.4;  eye_t = 3.2;
eyes = [[8,-12.4,1],[-25,-7.4,1]];                          // Bauch, Heck (mit Steg nach oben)
line_eye = [38.4,3.6];                                     // Schnuröse im Becher
module ring(c) translate([c[0],0,c[1]]) rotate([90,0,0]) difference() {
  hull() { cylinder(r=eye_ro,h=eye_t,center=true); translate([0,4.5,0]) cylinder(r=eye_ro,h=eye_t,center=true); }
  cylinder(r=eye_ri,h=eye_t+1,center=true,$fn=24); }
module body_outer() difference() {
  union() { difference() { union() { chain(); tailfin(); dorsal(); for (e=eyes) ring(e); }
      translate(cup_c) sphere(r=cup_r,$fn=72); }
    translate([line_eye[0],0,line_eye[1]]) rotate([90,0,0]) cylinder(r=eye_ro,h=eye_t,center=true); }
  for (e=concat(eyes,[line_eye])) translate([e[0],0,e[1]]) rotate([90,0,0]) cylinder(r=eye_ri,h=eye_t+1,center=true,$fn=24);
}

// ---------- Pumpe und Pfeife ----------
port_a = [38.6,-4.0];  port_b = [29,-1.0];  port_d = 4;   // Maulkanal
module pump_chamber() { hull() for (p=[[29.5,3.4],[19,3.4],[29.5,6.6],[19,6.6]])
    translate([p[0],0,p[1]]) scale([1,1.75,1]) sphere(r=3.6, $fn=32);
  hull() { translate([20,0,7]) sphere(r=1.2,$fn=16); translate([16.6,0,8.75]) sphere(r=0.6,$fn=16); } }
duct = [[17,8.75],[5.6,8.75]];  duct_h = 0.5;  duct_w = 1.6;   // Windkanal
win = [2.0,6.0];  labium_x = 3.5;                             // Fenster, Schneide
module whistle() {
  hull() for (p=duct) translate([p[0],0,p[1]]) cube([0.01,duct_w,duct_h],center=true);       // Windkanal
  translate([labium_x, -duct_w/2, 8.5]) cube([win[1]-labium_x, duct_w, duct_h]);               // Strahlspalt bis Schneide
  translate([win[0], -duct_w/2, 9.0]) cube([win[1]-win[0], duct_w, 10]);                       // Fenster nach oben
  translate([-6, -3.8, 2.5]) cube([11.6, 7.6, 6.0]);                                               // Resonator (unter der Schneide)
}
// Schneide = der 0,5-mm-Steg bei z 8,5…9 zwischen x = win[0] und labium_x (bleibt stehen)

// ---------- Auftriebskammer (geschlossen) ----------
module air() hull() { translate([-14,0,1]) sphere(r=5,$fn=32); translate([-26,0,1.5]) sphere(r=2.8,$fn=32); }

// ---------- Augen ----------
eye_pos = [30.5, 3.2];  eye_d = 7.4;  sock_d = 3.2;
function surf_y(x,z) = 10.6;   // Flankenabstand am Auge (aus Körperprofil)
module eye_sockets() for (s=[-1,1]) translate([eye_pos[0], s*(surf_y()-2.6), eye_pos[1]]) rotate([s*-90,0,0]) cylinder(d=sock_d,h=10,$fn=20);
module eye_recess() for (s=[-1,1]) translate([eye_pos[0], s*(surf_y()-0.4), eye_pos[1]]) rotate([s*-90,0,0]) cylinder(d=eye_d+0.4,h=10,$fn=40);
module eye_part() { scale([1,1,0.45]) sphere(d=eye_d,$fn=48); translate([0,0,-2.4]) cylinder(d=sock_d-0.25,h=2.5,$fn=20); }
// Kiemenlinie (Designlinie)
module gill() intersection() { translate([41,0,-1]) difference() { sphere(r=17.5,$fn=72); sphere(r=16.9,$fn=72); }
  union() { translate([-100,8.6,-50]) cube([200,50,100]); translate([-100,-58.6,-50]) cube([200,50,100]); } }

pins = [[14,-6],[-6,-5.5],[10,5]];   // gedruckte Passnoppen (Ø2,0 in Ø2,3)
module body_holes() {
  hull() for (p=[port_a,port_b]) translate([p[0],0,p[1]]) sphere(d=port_d,$fn=24);
  pump_chamber(); whistle(); air();
  eye_sockets(); eye_recess(); gill();
}
module body() difference() { body_outer(); body_holes(); }
module half(r) intersection() { children(); translate([-100, r ? -50 : 0, -50]) cube([200,50,100]); }
module with_pins(r) { difference() { half(r) body(); if (!r) for (p=pins) translate([p[0],0,p[1]]) rotate([90,0,0]) cylinder(d=2.3,h=5.2,center=true,$fn=16); }
  if (r) for (p=pins) translate([p[0],0,p[1]]) rotate([-90,0,0]) cylinder(d=2.0,h=2.2,$fn=16); }

module colored() {
  color(col_back) intersection() { body(); translate([-100,-50,2]) cube([200,100,50]); }       // Rücken dunkel
  color(col_belly) intersection() { body(); translate([-100,-50,-50]) cube([200,100,52]); }     // Bauch hell
  color(col_eye) for (s=[-1,1]) translate([eye_pos[0], s*(surf_y()-0.2), eye_pos[1]]) rotate([s*-90,0,0]) eye_part();
}
if (part=="body_right") rotate([-90,0,0]) with_pins(true);
if (part=="body_left")  rotate([90,0,0])  with_pins(false);
if (part=="eye")        translate([0,0,2.4]) eye_part();
if (part=="all")        colored();
if (part=="cut")        { color("#2d5a40") half(true) body(); color("#ff6a13") translate([eye_pos[0], -(surf_y()-0.2), eye_pos[1]]) rotate([90,0,0]) eye_part(); }
