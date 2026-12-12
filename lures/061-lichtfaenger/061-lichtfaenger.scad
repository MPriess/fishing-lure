// 061 – Lichtfänger
// Winter-Barsch-Dropshot-Fischchen mit „Lichtskelett“: eine 1,6-mm-Platte aus transparentem, orange
// fluoreszierendem PETG liegt in der Teilungsebene. Ihre Flossen (Rücken, Schwanz, After) sammeln das grüne
// Restlicht der Wintertiefe; der Farbstoff leuchtet orange, Totalreflexion im Wasserspalt führt das Licht zu
// Lichtleiter-Zapfen – Pupillen und Kiemenflecken leuchten 3–5× heller als normale Fluo-Farbe. Ohne Batterie,
// ohne Aufladen. Ausschließlich gedruckte Teile (außer Dropshot-Haken). Lizenz: CC BY-SA 4.0
// Koordinaten: x = Längsachse (Nase +x), z oben, Teilungsebene y = 0.

part = "all";     // "all" | "body_right" | "body_left" | "plate"
$fn = 40;
col_body = "#2e3b44"; col_belly = "#d9dee2"; col_plate = "#ff8a1f";

prof = [[26,4.2,5,0],[18,5.5,7,0.3],[0,5,6.5,0.5],[-14,3.2,4.2,0.8],[-22,2,2.6,1]];
module ell(q,dw=0) translate([q[0],0,q[3]]) scale([3.2,q[1]-dw,q[2]-dw]) sphere(r=1,$fn=56);
module chain(dw=0) for (i=[0:len(prof)-2]) hull() { ell(prof[i],dw); ell(prof[i+1],dw); }

// ---------- Lichtskelett (Platte in der Teilungsebene) ----------
pt = 1.6;                         // Plattendicke
module core2d() intersection() { projection(cut=true) rotate([-90,0,0]) chain(1.8); translate([-30,-20]) square([53,40]); }
module fins2d() {
  polygon([[-10,4.0],[6,5.0],[1,12.5],[-8,11]]);                       // Rückenflosse
  polygon([[-19,-1.5],[-19,3.8],[-37,11.5],[-32.5,2],[-37,-7.5]]);      // Schwanzflosse
  polygon([[-14,-1.2],[-5,-1.5],[-10.5,-9.5],[-15,-8.2]]);              // Afterflosse
}
module plate2d() union() { core2d(); fins2d(); }
module plate_flat() rotate([90,0,0]) linear_extrude(pt, center=true) plate2d();
// Lichtleiter-Zapfen: Pupillen (Ø3) und Kiemenflecken (Ø2,25), bündig mit der Körperhaut
bosses = [[20,2.2,3.0],[13.5,-1.0,2.25]];
module bosses() intersection() { chain(); for (b=bosses) translate([b[0],0,b[1]]) rotate([90,0,0]) cylinder(d=b[2],h=16,center=true,$fn=24); }
module plate() union() { plate_flat(); bosses(); }

// ---------- Körper ----------
gap = 0.3;                        // Wasserspalt beidseitig (Totalreflexion!)
eye_ri = 1.4; eye_ro = 3.4; eye_t = 3.2;
nose = [29.8,-0.6];
module ring() translate([nose[0],0,nose[1]]) rotate([90,0,0]) difference() {
  hull() { cylinder(r=eye_ro,h=eye_t,center=true); translate([-4.5,0,0]) cylinder(r=eye_ro,h=eye_t,center=true); }
  cylinder(r=eye_ri,h=eye_t+1,center=true,$fn=24); }
studs = [[0,-3],[10,3],[-12,0.5],[16,-3.5]];      // Anlagepunkte für die Platte (hier geklebt)
// geschlossene Luftkammern je Hälfte (Wand 1,4 mm) für Dropshot-Schwebe
module air() difference() { chain(1.4);
  translate([-100,-2.4,-50]) cube([200,4.8,100]);
  for (b=bosses) translate([b[0],0,b[1]]) rotate([90,0,0]) cylinder(d=b[2]+3.2,h=30,center=true);
  translate([22.5,-50,-50]) cube([100,100,100]); translate([-117,-50,-50]) cube([100,100,100]); }
module body() difference() {
  union() { chain(); ring(); }
  rotate([90,0,0]) linear_extrude(pt+2*gap, center=true) offset(r=gap) plate2d();
  for (b=bosses) translate([b[0],0,b[1]]) rotate([90,0,0]) cylinder(d=b[2]+0.3,h=16,center=true,$fn=24);
  translate([nose[0],0,nose[1]]) rotate([90,0,0]) cylinder(r=eye_ri,h=eye_t+1,center=true,$fn=24);
  air();
}
module body_studs() for (s=studs, sg=[-1,1]) translate([s[0],sg*(pt/2+gap/2+0.1),s[1]]) rotate([90,0,0]) cylinder(d=1.6,h=gap+0.2,center=true,$fn=16);
module body_full() union() { body(); body_studs(); }
module half(r) intersection() { children(); translate([-100, r ? -50 : 0, -50]) cube([200,50,100]); }
pins = [];   // keine Noppen: die Platte zentriert beide Hälften
module with_pins(r) { difference() { half(r) body_full(); if (!r) for (p=pins) translate([p[0],0,p[1]]) rotate([90,0,0]) cylinder(d=2.3,h=5.2,center=true,$fn=16); }
  if (r) for (p=pins) translate([p[0],0,p[1]]) rotate([-90,0,0]) cylinder(d=2.0,h=2.2,$fn=16); }

if (part=="body_right") rotate([-90,0,0]) with_pins(true);
if (part=="body_left")  rotate([90,0,0])  with_pins(false);
if (part=="plate")      rotate([-90,0,0]) plate();
if (part=="all") { color(col_body) body_full(); color(col_plate) plate(); }
// Rendering ohne innere Luftkammern (Vorschau-Artefakte vermeiden), Bauch hell abgesetzt
module vis() difference() { union() { chain(); ring(); }
  rotate([90,0,0]) linear_extrude(pt+2*gap, center=true) offset(r=gap) plate2d();
  for (b=bosses) translate([b[0],0,b[1]]) rotate([90,0,0]) cylinder(d=b[2]+0.3,h=16,center=true,$fn=24);
  translate([nose[0],0,nose[1]]) rotate([90,0,0]) cylinder(r=eye_ri,h=eye_t+1,center=true,$fn=24); }
if (part=="render") { color(col_body) vis(); color(col_plate) plate();
  color(col_belly) intersection() { scale([1.002,1.01,1.01]) chain(); translate([-100,-50,-50]) cube([200,100,48]); } }
