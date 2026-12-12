// 062 – Fächler
// Winter-Barsch-Vertikalköder (Eis, Boot, Faulenzen auf der Stelle). Ein gedrucktes TPU-Flossenkreuz
// hängt den Körper an den Schnur-Haken-Schieber: Die Schnurspannung stellt die Brustflossen.
//   Absinken (Schnur locker)  -> Flossen 25° hoch (V-Stellung)
//   Hängen (Eigengewicht)     -> Flossen waagerecht
//   Ruck                      -> Flossen schnappen an (Anschlag -40°)
//   Rutenzittern 3–5 Hz       -> Flossen fächeln ±10–40°
// Fischlast läuft nur durch den PETG-Schieber (Schnuröse -> Hakenöse), nie durch TPU oder Klebung.
// Ausschließlich gedruckte Teile (außer Drilling + Sprengring). Lizenz: CC BY-SA 4.0
// Koordinaten: x = Längsachse (Nase +x), z oben, Teilungsebene y = 0.

part = "all";   // all | body_right | body_left | slider | wing | fin | render-Teile: r_body r_slider r_fins
$fn = 40;
psi = 25;       // Darstellung: Flossenwinkel (25 Ruhe … -40 Anschlag)
c_body="#7a6a3a"; c_fin="#ff5a2a"; c_sl="#1c1c1c";

sc = 1.05;
prof = [[25,4.0,4.8,0.3],[17,6.0,7.4,0.3],[4,6.2,7.2,0],[-10,4.0,5.0,0.4],[-19,2.3,2.8,0.6]];
module ell(q) translate([q[0],0,q[3]]) scale([3.2,q[1]*sc,q[2]*sc]) sphere(r=1,$fn=56);
module chain() for (i=[0:len(prof)-2]) hull() { ell(prof[i]); ell(prof[i+1]); }

xs = 4.8;          // Schieber-/Flossenachse = Schwerpunkt x
zp = -0.5;         // Taillenhöhe
La = 4.5;          // Taille y
ts = 2.4;          // Schieberdicke (y)
Le = La - ts/2;    // wirksamer Hebel
wt = 0.60; ww = 2.0; lc = 1.5; at = 1.0;   // Gelenkdicke, Sehne, Gelenklänge, Strebendicke
p0 = 25; ps = -40;
function zc(p) = zp - Le*tan(p);
travel = zc(ps) - zc(p0);
nl = zc(p0) - wt/2;                  // Unterkante Kerbe (Ruhelage)
cb = [nl-1.6, nl+0.9+1.6];           // Kragen
ztop = 7.6; zbot = -7.6;
ey_top = ztop + 3.6; ey_bot = zbot - 3.6 - travel;
sb = 7.6;                            // Abstand Flossennabe ab Gelenkende (Strebe)
send = sb + 2.3;                     // Strebenende

// ---------- Schieber (PETG, flach liegend gedruckt) ----------
module eye2d(c) translate(c) difference(){ circle(r=3.2); circle(r=1.45); }
module slider2d() difference() {
  union() {
    translate([xs-1.5, ey_bot]) square([3, ey_top-ey_bot]);
    translate([xs-4, cb[0]]) square([8, cb[1]-cb[0]]);
    eye2d([xs,ey_top]); eye2d([xs,ey_bot]);
  }
  translate([xs-1.3, nl]) square([10, 0.9]);          // Kerbe, offen nach vorn
  translate([xs,ey_top]) circle(r=1.45); translate([xs,ey_bot]) circle(r=1.45);
}
module slider(p=p0) translate([0,ts/2,zc(p)-zc(p0)]) rotate([90,0,0]) linear_extrude(ts) slider2d();

// ---------- Flossenkreuz (TPU 85A) ----------
module wing(p=p0) {
  translate([xs-ww/2, -ts/2-0.01, zc(p)-wt/2]) cube([ww, ts+0.02, wt]);               // Mittelstück (in der Kerbe)
  for (s=[-1,1]) translate([xs, s*ts/2, zc(p)]) rotate([s*p,0,0]) {
     translate([-ww/2, s>0?0:-lc, -wt/2]) cube([ww, lc, wt]);                         // Biegegelenk
     translate([-ww/2, s>0?lc-0.2:-send, -at/2]) cube([ww, send-lc+0.2, at]);       // Strebe
  }
}
// ---------- Brustflosse (TPU 85A, flach gedruckt) ----------
fin_pts = [[0,1.0],[0,-1.0],[2.2,-1.3],[9.5,-8.8],[11.8,-6.4],[12.2,-2.6],[10.8,0.9],[5,1.5]];
module fin_body() difference() {
  union() { linear_extrude(0.9) polygon(fin_pts); translate([-0.2,-1.8,0]) cube([3.6,3.6,2.2]); }
  translate([-0.3,-ww/2-0.15,(2.2-at-0.15)/2]) cube([2.6,ww+0.3,at+0.15]);        // Tasche für Strebenende
}
module fin_placed(s,p=p0) translate([xs, s*ts/2, zc(p)]) rotate([s*p,0,0])
   translate([0,s*(lc+sb),0]) rotate([0,0,-90]) mirror([s>0?1:0,0,0]) translate([0,0,-1.1]) fin_body();

// ---------- Körper ----------
module fins_static() {
  hull(){ translate([-19,-0.8,-1.2]) cube([3,1.6,4.2]); translate([-31,0,8.5]) rotate([90,0,0]) cylinder(r=1.1,h=1.6,center=true);
          translate([-31,0,-6]) rotate([90,0,0]) cylinder(r=1.1,h=1.6,center=true); translate([-28,0,1]) rotate([90,0,0]) cylinder(r=0.8,h=1.6,center=true);}
  hull(){ translate([-9,-0.8,4]) cube([7,1.6,1]); translate([-6,0,10]) rotate([90,0,0]) cylinder(r=0.9,h=1.6,center=true);
          translate([-12.5,0,8]) rotate([90,0,0]) cylinder(r=0.9,h=1.6,center=true);}
}
module cavities() {
  translate([xs-1.8,-ts/2-0.3,cb[1]-1]) cube([3.6,ts+0.6,20]);                         // Bahn oben
  translate([xs-1.8,-ts/2-0.3,-25]) cube([3.6,ts+0.6,25+cb[0]+1]);                    // Bahn unten
  translate([xs-4.4,-ts/2-0.3,cb[0]-0.3]) cube([8.8,ts+0.6,cb[1]-cb[0]+0.3+travel]); // Kragenkammer = Anschläge
  hull() for (p=[p0,ps]) for (s=[-1,1])                                                // Gelenk-/Strebenraum innen
     translate([xs-ww/2-0.4, s*(ts/2+0.3), zc(p)]) rotate([s*p,0,0]) translate([0,s>0?0:-(Le-ts/2-1.1),-1.0]) cube([ww+0.8,Le-ts/2-1.1+0.01,2.0]);
  for (s=[-1,1]) {
    // Doppelkeil-Taille bei y = ±La: Strebe kippt um die Taille und gleitet durch
    for (p=[p0,0,-20,ps]) translate([xs, s*La, zp]) rotate([s*p,0,0]) translate([-ww/2-0.25,-3.5,-at/2-0.15]) cube([ww+0.5,7,at+0.3]);
    // Fenster außen (Flossennabe schwenkt)
    hull() for (p=[p0+3,ps-3]) translate([xs, s*La, zp]) rotate([s*p,0,0]) translate([-2.4, s>0?1.3:-12, -1.6]) cube([4.8,10.7,3.2]);
  }
}
module body_solid() difference() { union(){ chain(); fins_static(); } cavities(); for(s=[-1,1]) translate([19,s*6.2,2.0]) sphere(r=1.3,$fn=30); }
module belly() translate([-18.5,-50,-53.0]) cube([100,100,50]);
module stripes() for (x=[15,9.5,-1,-7.5,-13.5]) translate([x,0,1.5]) rotate([0,-8,0]) cube([2.4,30,14],center=true);
module half(r) intersection(){ body_solid(); translate([-50, r? 0:-50, -50]) cube([100,50,100]); }

if (part=="body_right") rotate([-90,0,0]) half(true);
else if (part=="body_left") rotate([90,0,0]) half(false);
else if (part=="slider") linear_extrude(ts) slider2d();
else if (part=="wing") rotate([0,90,0]) translate([-xs,0,0]) wing();
else if (part=="fin") fin_body();
else if (part=="body") body_solid();
else if (part=="r_top") difference(){ body_solid(); belly(); intersection(){ stripes(); chain(); } }
else if (part=="r_bot") intersection(){ body_solid(); belly(); }
else if (part=="r_str") intersection(){ difference(){ body_solid(); belly(); } stripes(); chain(); }
else if (part=="outer") union(){ chain(); fins_static(); }
else if (part=="r_slider") slider(psi);
else if (part=="r_fins") { wing(psi); for (s=[-1,1]) fin_placed(s,psi); }
else { color(c_body) body_solid(); color(c_sl) slider(psi); color(c_fin) { wing(psi); for (s=[-1,1]) fin_placed(s,psi); } }
