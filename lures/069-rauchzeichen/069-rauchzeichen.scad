// 069 – Rauchzeichen
// Winter-Barsch-Vertikalköder mit Wirbelring-Heck. Schwerer Kupfer-PLA-Kopf + PETG-Rückgrat (Schnur- und Hakenöse) + Kolben
// bilden den Kern; der leichte PETG-Rumpf gleitet senkrecht 4,5 mm am Kolben (Kiemenfuge = Gleitdichtung).
// Lockere Schnur → der schwere Kopf fällt voraus, der Rumpf bleibt zurück, die Kammer füllt sich durch die Heckdüse.
// Anheben → Trägheit und Widerstand des Rumpfs drücken die Kammer aus, aus der Heckdüse schießt ein Wirbelring
// („Rauchring“) nach hinten – die Strömungsspur eines Schwanzschlags.
// Nur gedruckte Teile (+ Haken, Sprengring). Lizenz: CC BY-SA 4.0
// x = Längsachse (Nase +x), z oben, y quer; Teilungsebene y = 0. Kernlage: s = 0 geladen (unten), s = st gefeuert (oben).

part = "all";    // all | head_right | head_left | rumpf_right | rumpf_left | spine | cheek | eye | pin | a_head | a_rumpf | a_spine | a_cheeks | a_eye
s    = 4.5;      // Darstellung/Analyse: Hub 0 = geladen (Rumpf 4,5 mm hoch) … st = gefeuert (hängt an der Schnur, Fuge bündig)
$fn  = 40;
// ---------- Pumpe ----------
xg   = 11.5;     // x von Schnur- und Hakenöse (= Wirkpunkt)
xs   = 8.0;      // Kiemenfuge: Kopf x ≥ xs, Rumpf x ≤ xs − sg
sg   = 0.15;     // Fugenspalt (Gleitdichtung)
xp   = -1.0;     // Kolbenmitte x
st   = 4.5;      // Kolbenhub [mm]
px   = 4.0;      // halbe Kolbenlänge (x) → Kolben 8 mm
py   = 3.0;      // halbe Kolbenbreite (y) → 6 mm (Rückgrat 3 + 2 Wangen à 1,5)
pz0  = -2.0;     // Kolbenunterkante (gefeuert)
pz1  = 5.0;      // Kolbenoberkante (gefeuert) = Kammerdecke
g    = 0.15;     // Spalt Kolben/Zylinder (dichtet durch Zähigkeit, Leckrate ≈ 10 %)
sp   = 1.5;      // halbe Rückgratdicke (3,0 mm)
rb   = 1.5;      // halbe Stangenbreite (3 mm)
rc   = 2.0;      // Kanal-/Düsenradius (Ø 4 → Hubvolumen / Düsenfläche: L/D ≈ 4,3 ≈ Formationszahl)
zn   = 1.0;      // Düsenhöhe am Heck
xn   = -31;      // Düsenaustritt x
ze   = 13.6;     // Schnuröse z (gefeuert)
zb   = -12.4;    // Hakenöse z
// ---------- Hülle ----------
module outl() polygon([[30,1],[28.5,4.5],[23,8.6],[14,10.6],[2,10.9],[-10,9.6],[-18,7.4],[-24,5.8],[-24,-3.6],[-18,-5.8],[-8,-8.9],[4,-9.9],[16,-8.6],[24,-5.2],[29,-2]]);
prof = [[27.5,2.8,3.4],[22,5.0,8.4],[12,6.2,10.8],[0,6.4,10.8],[-10,6.0,9.6],[-18,4.4,7.4],[-23,4.0,5.8]];
module ell(q) translate([q[0],0,0]) scale([2.8,q[1],q[2]]) sphere(r=1,$fn=56);
module pillow() intersection(){ for (i=[0:len(prof)-2]) hull(){ ell(prof[i]); ell(prof[i+1]); }
                                rotate([90,0,0]) translate([0,0,-10]) linear_extrude(20) outl(); }
module collar() translate([xn,0,zn]) rotate([0,90,0]) union(){ cylinder(r1=3.6,r2=4.4,h=0.9,$fn=64); translate([0,0,0.9]) cylinder(r=4.4,h=9.4,$fn=64); }
module lobes2d() union(){
  hull(){ translate([-25,5.2]) circle(r=1.3); translate([-37.5,12]) circle(r=0.7); translate([-33,5.4]) circle(r=1.0); }
  hull(){ translate([-25,-3.3]) circle(r=1.3); translate([-36.5,-9.2]) circle(r=0.7); translate([-32.5,-3.4]) circle(r=1.0); } }
module shell() union(){ pillow(); collar(); rotate([90,0,0]) translate([0,0,-0.8]) linear_extrude(1.6) lobes2d(); }
// ---------- Kern: Rückgrat (PETG) ----------
module spine2d() difference(){
  union(){ translate([xg-rb,zb]) square([2*rb,ze-zb]);                          // Mast + Bauchsteg (Zuglinie Öse–Öse)
           translate([xs+1.2,-3.5]) square([22-xs-1.2,7]);                        // Ankerplatte im Kopf
           translate([xp+px-0.5,-2]) square([xs+1.2-(xp+px)+0.5+0.5,4]);         // Hals durch die Kiemenfuge
           translate([xp-px,pz0]) square([2*px,pz1-pz0]);                       // Kolbenplatte
           translate([xg,ze]) circle(r=2.5); translate([xg,zb]) circle(r=2.6); }
  translate([xg,ze]) circle(r=1.2); translate([xg,zb]) circle(r=1.2); }
module spine_flat() linear_extrude(2*sp) spine2d();
module spine() translate([0,sp,0]) rotate([90,0,0]) spine_flat();
module cheek_flat() cube([2*px,pz1-pz0,py-sp]);                                 // 8 × 7 × 1,5 mm, Kupfer-PLA
module cheeks() for (m=[0,1]) mirror([0,m,0]) translate([xp-px,sp,pz0]) cube([2*px,py-sp,pz1-pz0]);
// ---------- Kopf (Kupfer-PLA), fest am Rückgrat ----------
module head_r() difference(){
  intersection(){ shell(); translate([xs,0,-50]) cube([50,50,100]); }
  translate([0,sp+0.12,0]) rotate([90,0,0]) linear_extrude(2*sp+0.24) offset(r=0.12) spine2d();
  translate([23.2,3.4,2.6]) rotate([-90,0,0]) cylinder(r=2.0,h=6);                 // Augenmulde
  translate([16,0,-2]) rotate([90,0,0]) cylinder(r=1.15,h=4.4,center=true,$fn=24);   // Passstift
}
// ---------- Rumpf (PETG, leicht), gleitet senkrecht ----------
chan = [[xp+px-2.5,0,pz1],[xp-px+0.5,0,pz1],[-14,0,4.0],[-20,0,2.0],[xn-2,0,zn]];
module channel() for (i=[0:len(chan)-2]) hull(){ translate(chan[i]) sphere(r=rc,$fn=32); translate(chan[i+1]) sphere(r=rc,$fn=32); }
module rcav() union(){
  translate([xp-px-g,-(py+g),pz0-st]) cube([2*(px+g),2*(py+g),pz1-pz0+st]);        // Zylinder
  translate([xp+px-1,-(sp+g),-2-st-g]) cube([xs-(xp+px)+2,2*(sp+g),4+st+2*g]);       // Halsschlitz in der Stirnwand
  translate([xp-3,-(sp),-20]) cube([6,2*sp,20+pz0-st+0.1]);                          // Bauchschlitz = Entlüftung
  channel();
  translate([xp-px+2,0,pz1+1.0]) cylinder(r=1.5,h=2.0,$fn=24);                       // Lockstoff-Depot (Paste)
  translate([-13,0,-3]) rotate([90,0,0]) cylinder(r=1.15,h=4.4,center=true,$fn=24);   // Passstift
}
module rumpf_r() difference(){ intersection(){ shell(); translate([-50,0,-50]) cube([50+xs-sg,50,100]); } rcav(); }
module rumpf_at(ss=st) translate([0,0,st-ss]) children();
// ---------- Auge, Stift ----------
er = 1.85;
module eye() union(){ cylinder(r=er,h=0.5,$fn=48); intersection(){ translate([0,0,0.5]) scale([1,1,0.4]) sphere(r=er,$fn=48); translate([-er,-er,0.5]) cube([2*er,2*er,er]); } }
module eye_pl() translate([23.2,3.4,2.6]) rotate([-90,0,0]) eye();
module pin() cylinder(r=1.0,h=4.0,$fn=24);

if      (part=="head_right")  rotate([90,0,0]) head_r();
else if (part=="head_left")   rotate([-90,0,0]) mirror([0,1,0]) head_r();
else if (part=="rumpf_right") rotate([90,0,0]) rumpf_r();
else if (part=="rumpf_left")  rotate([-90,0,0]) mirror([0,1,0]) rumpf_r();
else if (part=="spine")       spine_flat();
else if (part=="cheek")       cheek_flat();
else if (part=="eye")         eye();
else if (part=="pin")         pin();
else if (part=="a_head")      head_r();
else if (part=="a_rumpf")     rumpf_at(s) rumpf_r();
else if (part=="a_spine")     spine();
else if (part=="a_cheeks")    cheeks();
else if (part=="a_eye")       eye_pl();
else { color("#b87333") { head_r(); mirror([0,1,0]) head_r(); } color("#ff6a00") spine(); color("#8a5a33") cheeks();
       color("#d9e6dc", 0.9) rumpf_at(s) { rumpf_r(); mirror([0,1,0]) rumpf_r(); }
       color("#ff8a00") { eye_pl(); mirror([0,1,0]) eye_pl(); } }
