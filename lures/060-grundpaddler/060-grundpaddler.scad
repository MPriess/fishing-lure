// 060 – Grundpaddler
// Winter-Barsch-Grundköder (Grundel-Imitat) mit gedrucktem Schaufelrad unter dem Bauch: Beim Schleppen
// über Grund rollt das Rad ab, die 8 Rippen nehmen Schlamm mit und werfen ihn hinter dem Köder hoch –
// eine Fresswolke auch bei Schleichfahrt (1–5 cm/s), wo Staudruck-Köder nichts mehr bewegen.
// Ausschließlich gedruckte Teile (außer Einzelhaken + Sprengring). Lizenz: CC BY-SA 4.0
// Koordinaten: x = Längsachse (Nase +x), z oben, Teilungsebene y = 0.

part = "all";     // "all" | "body_right" | "body_left" | "wheel" | "axle" | "eye"
$fn = 40;
wheel_rot = 0;    // nur Rendering
col_body = "#6b5a3a"; col_belly = "#e9e2cf"; col_wheel = "#ff7a1a"; col_rib = "#1b1b1b"; col_eye = "#ffcc33";

prof = [[22,5.5,5,0.5],[14,8,6.5,1],[0,7.5,6,1],[-12,4.5,4.5,1.5],[-20,2.6,3,2]];
module ell(q) translate([q[0],0,q[3]]) scale([3.2,q[1],q[2]]) sphere(r=1,$fn=56);
module chain() for (i=[0:len(prof)-2]) hull() { ell(prof[i]); ell(prof[i+1]); }

// ---------- Schaufelrad ----------
ax = [4, -5.5]; r_h = 4.5; r_r = 6.5; nrib = 8; t_rib = 1.2; wb = 7.0; ax_d = 2.5; clr = 0.35;
module wheel() rotate([90,0,0]) difference() {
  union() { cylinder(r=r_h, h=wb, center=true, $fn=48);
    for (i=[0:nrib-1]) rotate([0,0,i*360/nrib]) hull() { translate([r_h-0.5,-t_rib/2,-wb/2]) cube([0.5,t_rib,wb]);
      translate([r_r-0.6,0,-wb/2]) cylinder(r=0.6,h=wb,$fn=16); }
    for (s=[-1,1]) translate([0,0,s*(wb/2+0.2)]) cylinder(r=2.6,h=0.4,center=true);   // Anlaufscheiben
  }
  cylinder(d=ax_d+2*clr, h=wb+4, center=true, $fn=24);
}
// Rad in Einbaulage
module wheel_placed() translate([ax[0],0,ax[1]]) rotate([0,wheel_rot,0]) rotate([-90,0,0]) rotate([90,0,0]) wheel();
// Achse (gedruckter Stift, in beide Kufen geklebt)
ax_len = 11.6;
module axle() rotate([90,0,0]) cylinder(d=ax_d, h=ax_len, center=true, $fn=24);

// ---------- Kufen (Bauchflossen) + Afterflossen-Kufe + Schwanz ----------
module skids() for (s=[-1,1]) hull() {
  translate([ax[0]-8.2, s*4.9, 0]) rotate([90,0,0]) cylinder(r=1.2,h=1.8,center=true);
  translate([ax[0]+8.2, s*4.9, 0]) rotate([90,0,0]) cylinder(r=1.2,h=1.8,center=true);
  translate([ax[0]-5.5, s*4.9, -9.8]) rotate([90,0,0]) cylinder(r=1.5,h=1.8,center=true);
  translate([ax[0]+5.5, s*4.9, -9.5]) rotate([90,0,0]) cylinder(r=1.5,h=1.8,center=true); }
module keel() hull() { translate([-10,-0.8,-3]) cube([4,1.6,1]); translate([-14.5,0,-10.2]) rotate([90,0,0]) cylinder(r=1.4,h=1.6,center=true); translate([-17,0,-2.5]) rotate([90,0,0]) cylinder(r=1,h=1.6,center=true); }
module tailfin() hull() { translate([-21,-0.8,-0.5]) cube([3,1.6,5]); translate([-31,0,8]) rotate([90,0,0]) cylinder(r=1.2,h=1.6,center=true); translate([-31,0,-3]) rotate([90,0,0]) cylinder(r=1.2,h=1.6,center=true); }
module dorsal() hull() { translate([-8,-0.8,5]) cube([10,1.6,1]); translate([-2,0,10.5]) rotate([90,0,0]) cylinder(r=1,h=1.6,center=true); }
// Grundel-Brustflossen (rund, seitlich, Design)
module pectorals() for (s=[-1,1]) translate([12, s*7.4, -2.5]) rotate([s*-70,0,0]) scale([1.2,1,0.15]) cylinder(r=5,h=1,center=true,$fn=40);

// ---------- Ösen ----------
eye_ri = 1.4; eye_ro = 3.6; eye_t = 3.6;
line_eye = [26.3, 0.5, 180]; hook_eye = [2, 8.6, -90];        // Nase; Rücken (Einzelhaken nach oben)
module ring(c) translate([c[0],0,c[1]]) rotate([90,0,0]) difference() {
  hull() { cylinder(r=eye_ro,h=eye_t,center=true); rotate([0,0,c[2]]) translate([4,0,0]) cylinder(r=eye_ro,h=eye_t,center=true); }
  cylinder(r=eye_ri,h=eye_t+1,center=true,$fn=24); }

// ---------- Augen ----------
eyep = [17, 3.2]; eye_d = 5.0; ey = 6.9;
module eye_sockets() for (s=[-1,1]) translate([eyep[0], s*(ey-2.2), eyep[1]]) rotate([s*-90,0,0]) cylinder(d=3.0,h=10,$fn=20);
module eye_recess() for (s=[-1,1]) translate([eyep[0], s*(ey-0.2), eyep[1]]) rotate([s*-90,0,0]) cylinder(d=eye_d+0.4,h=10,$fn=40);
module eye_part() { scale([1,1,0.45]) sphere(d=eye_d,$fn=48); translate([0,0,-2.2]) cylinder(d=2.75,h=2.3,$fn=20); }

// ---------- Körper ----------
slot_w = wb + 2*0.6;   // Radkasten
module wheel_well() { translate([ax[0]-r_r-1.2, -slot_w/2, -30]) cube([2*r_r+2.4, slot_w, 30+ax[1]+r_r+1.0]); }
pins = [[16,-1.5],[-6,1.5]];
module body() difference() {
  union() { chain(); skids(); keel(); tailfin(); dorsal(); ring(line_eye); ring(hook_eye); }
  wheel_well();
  translate([ax[0],0,ax[1]]) rotate([90,0,0]) cylinder(d=ax_d+0.1, h=30, center=true, $fn=24);
  for (c=[line_eye,hook_eye]) translate([c[0],0,c[1]]) rotate([90,0,0]) cylinder(r=eye_ri,h=eye_t+1,center=true,$fn=24);
  eye_sockets(); eye_recess();
}
module half(r) intersection() { children(); translate([-100, r ? -50 : 0, -50]) cube([200,50,100]); }
module with_pins(r) { difference() { half(r) body(); if (!r) for (p=pins) translate([p[0],0,p[1]]) rotate([90,0,0]) cylinder(d=2.3,h=5.2,center=true,$fn=16); }
  if (r) for (p=pins) translate([p[0],0,p[1]]) rotate([-90,0,0]) cylinder(d=2.0,h=2.2,$fn=16); }

if (part=="body_right") rotate([-90,0,0]) with_pins(true);
if (part=="body_left")  rotate([90,0,0])  with_pins(false);
if (part=="wheel")      rotate([-90,0,0]) wheel();
if (part=="axle")       rotate([-90,0,0]) axle();
if (part=="eye")        translate([0,0,2.2]) eye_part();
if (part=="all") {
  color(col_body) body();
  color(col_wheel) translate([ax[0],0,ax[1]]) rotate([0,wheel_rot,0]) wheel();
  color("#999") translate([ax[0],0,ax[1]]) axle();
  color(col_eye) for (s=[-1,1]) translate([eyep[0], s*(ey-0.1), eyep[1]]) rotate([s*-90,0,0]) eye_part();
}
