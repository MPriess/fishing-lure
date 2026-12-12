// 059 – Zitterkrebs
// Winter-Barsch-Vertikalköder (Balancer-Lage) mit resonantem Schwanzfächer: Ein gedrucktes TPU-Biegegelenk
// stimmt den Fächer auf ≈ 5 Hz ab – genau die Frequenz, mit der man die Rutenspitze zittern lässt.
// Winzige Rutenbewegungen (±0,5 mm) werden an der Fächerspitze bis 6× verstärkt; nach dem Stopp zittert
// der Fächer noch ≈ 0,5 s nach (Flohkrebs/Mysis-Fluchtschlag). Körper aus Kupfer-Filament (ohne Blei).
// Ausschließlich gedruckte Teile (außer Haken/Sprengring). Lizenz: CC BY-SA 4.0
// Koordinaten: x = Längsachse (Nase +x), z oben, Teilungsebene y = 0.

part = "all";      // "all" | "body_right" | "body_left" | "tail" | "eye"
$fn = 40;
tail_ang = 0;   // nur für Renderings: Fächerausschlag [°]
col_body = "#b8733a"; col_seg = "#6e3f1c"; col_tail = "#ff7a1a"; col_eye = "#111111"; col_iris = "#ffd23f";

prof = [[20,3.6,4.6,0],[12,5.2,7,0],[-4,4.6,6,0.3],[-14,3.2,3.8,0.6],[-20,2.8,3.0,0.6]];
module ell(q) translate([q[0],0,q[3]]) scale([3.2,q[1],q[2]]) sphere(r=1,$fn=56);
module chain() for (i=[0:len(prof)-2]) hull() { ell(prof[i]); ell(prof[i+1]); }
// Rücken-Kamm (Krebs-Segmente) als Designlinien
module segs() for (x=[-15,-10,-5,0,5,10]) translate([x,0,0]) rotate([0,8,0]) translate([0,0,-1.5]) cube([0.9,30,30],center=true);
// gedruckte Ösen: Ring 2,5 mm breit, 4 mm dick (Kupfer-PLA ist spröder als PETG)
eye_ri = 1.4; eye_ro = 3.9; eye_t = 4.0;
line_eye = [3.3, 9.6];        // über dem Schwerpunkt (Balancer-Lage)
hook_eye = [3.3,-9.4];        // Drilling am Bauch
module ring(c,up) translate([c[0],0,c[1]]) rotate([90,0,0]) difference() {
  hull() { cylinder(r=eye_ro,h=eye_t,center=true); translate([0,up*3.5,0]) cylinder(r=eye_ro,h=eye_t,center=true); }
  cylinder(r=eye_ri,h=eye_t+1,center=true,$fn=24); }
// Aufnahme für den TPU-Schwanz (Schwalbenschwanz-Tasche am Heck)
slot = [-21,-13];  slot_w = 2.4; slot_h = 1.6;
module slot() translate([slot[0]-5,-slot_w/2,-slot_h/2+0.6]) cube([slot[1]-slot[0]+5, slot_w, slot_h]);
// Augen: gedruckte Halbkugel-Augen (Kontrastfarbe), stehen vor wie Krebs-Stielaugen
eyep = [17.5, 2.2];
module eyecap() { color(col_iris) sphere(d=3.6,$fn=32); color(col_eye) translate([0.9,0,0]) sphere(d=2.2,$fn=24); }
module eye_sockets() for (s=[-1,1]) translate([eyep[0],s*3.2,eyep[1]]) sphere(d=3.7,$fn=32);
// Fühler (Antennen) als kurze, steife Stummel – Design, nicht beweglich
module antennae() for (s=[-1,1]) hull() { translate([21,s*1.2,2.5]) sphere(r=0.8,$fn=16); translate([29,s*4,6]) sphere(r=0.5,$fn=12); }
pins = [[10,-2.5],[-4,2.5]];
module body() difference() {
  union() { chain(); ring(line_eye,-1); ring(hook_eye,1); antennae(); }
  slot(); eye_sockets();
  for (c=[line_eye,hook_eye]) translate([c[0],0,c[1]]) rotate([90,0,0]) cylinder(r=eye_ri,h=eye_t+1,center=true,$fn=24);
  intersection() { segs(); difference() { chain(); scale([1,0.93,0.93]) chain(); } translate([-100,-50,1]) cube([200,100,50]); }  // Segmentrillen 0,3 mm
}
module half(r) intersection() { children(); translate([-100, r ? -50 : 0, -50]) cube([200,50,100]); }
module with_pins(r) { difference() { half(r) body(); if (!r) for (p=pins) translate([p[0],0,p[1]]) rotate([90,0,0]) cylinder(d=2.3,h=5.2,center=true,$fn=16); }
  if (r) for (p=pins) translate([p[0],0,p[1]]) rotate([-90,0,0]) cylinder(d=2.0,h=2.2,$fn=16); }

// ---------- TPU-Schwanz: Steckzunge + Blattfeder + Fächer (flach gedruckt) ----------
leaf_L = 8; leaf_t = 0.6; leaf_w = 5; fan_L = 16; fan_t = 1.0;
x0 = -21;                                     // Heckkante = Gelenkbeginn
module tail() {
  translate([x0, -(slot_w-0.3)/2, 0.6-(slot_h-0.25)/2]) cube([7, slot_w-0.3, slot_h-0.25]);          // Steckzunge (in die Tasche geklebt)
  translate([x0-leaf_L, -leaf_w/2, 0.6-leaf_t/2]) cube([leaf_L+0.5, leaf_w, leaf_t]);                 // Blattfeder
  translate([0,0,0.6-fan_t/2]) linear_extrude(fan_t) difference() {                                    // Fächer (Uropoden-Form)
    hull() { translate([x0-leaf_L,-3]) square([0.5,6]); translate([x0-leaf_L-fan_L+2,-7]) circle(r=2); translate([x0-leaf_L-fan_L+2,7]) circle(r=2); }
    translate([x0-leaf_L-fan_L-1,0]) scale([1.6,1]) circle(r=2.5);                                   // Kerbe in der Mitte
  }
  for (yy=[-4,0,4]) translate([0,0,0.6+fan_t/2]) hull() { translate([x0-leaf_L-1,yy*0.4,0]) cylinder(r=0.45,h=0.5); translate([x0-leaf_L-fan_L+3,yy*1.4,0]) cylinder(r=0.45,h=0.5); }  // Rippen (Design)
}

if (part=="body_right") rotate([-90,0,0]) with_pins(true);
if (part=="body_left")  rotate([90,0,0])  with_pins(false);
if (part=="tail")       translate([0,0,-0.6+fan_t/2+0.5]) tail();
if (part=="eye")        sphere(d=3.6,$fn=32);
if (part=="all") { color(col_body) body(); color(col_tail) translate([x0,0,0.6]) rotate([0,tail_ang,0]) translate([-x0,0,-0.6]) tail(); for (s=[-1,1]) translate([eyep[0],s*3.4,eyep[1]]) eyecap(); }
