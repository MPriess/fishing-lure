// 066 – Wendeblatt
// Winter-Barsch-Vertikalköder. Im Schwanzrahmen dreht sich eine flache Platte frei um die Längsachse.
// Senkrechte Anströmung (Absinken, Anheben) lässt sie autorotieren (Lanchester-/Fallkarten-Prinzip):
// Sie dreht sich wie ein Paddelrad quer zur Strömung, Fläche und Kante wechseln 2× pro Umdrehung → Blinken.
// Drehachse ⟂ Schnur → kein Schnurdrall. Nur gedruckte Teile (+ Drilling, Sprengring). Lizenz: CC BY-SA 4.0
// x = Längsachse (Nase +x), z oben, y quer; Teilungsebene y = 0 (PETG-Rückgrat).

part = "all";    // all | body_right | body_left | spine | blade | pin | a_body | a_blade | a_pin
phi  = 0;        // Darstellung: Drehwinkel des Blatts
$fn  = 40;
sp   = 1.6;      // halbe Rückgratdicke (3,2 mm: Stiftbohrung Ø1,54 liegt mittig im Rahmen, Wand 0,83)
ax_z = 0;        // Drehachse z
bx   = [-38, -22];  // Blatt-Spannweite (x)
bc   = 15;       // Blatt-Sehne (z-Ausdehnung bei phi = 0)
bt   = 1.0;      // Blattdicke
hub  = 1.7;      // Nabenradius
pin_r= 0.75;     // Achsstift
bore = 0.95;     // Nabenbohrung
xg   = 2.5;      // Schnurloch (über dem Schwerpunkt)

module outl() polygon([[24,0],[22.5,3.5],[17,7],[8,8.8],[-4,8.2],[-14,6],[-20,4.2],[-20,-4.2],[-14,-6.2],[-2,-8.6],[10,-8.4],[19,-5.6],[23,-2.5]]);
prof = [[21.5,3.6,3.5],[14,5.4,7.6],[2,5.6,8.6],[-10,4.6,6.6],[-19.5,3.0,4.3]];
module ell(q) translate([q[0],0,0]) scale([3.5,q[1],q[2]]) sphere(r=1,$fn=56);
module pillow() for (i=[0:len(prof)-2]) hull(){ ell(prof[i]); ell(prof[i+1]); }

// ---------- Rückgrat / Schwanzrahmen (PETG) ----------
module win() offset(r=2.5) offset(delta=-2.5) translate([-39,-8.6]) square([17.5,17.2]);   // Fenster für das Blatt
module spine2d() difference() {
  offset(r=-1) offset(r=1) union() {
    offset(r=-2.6) outl();
    hull(){ translate([xg-4,6.5]) square([8,1]); translate([xg,11.2]) circle(r=2.3); }                // Rückenlasche
    hull(){ translate([0,-6.5]) square([6,1]); translate([3,-11.6]) circle(r=2.7); }                 // Bauchöse
    difference(){ offset(r=2.2) win(); win(); }                                                       // Schwanzrahmen, abgerundet
    translate([-21.3,-4.5]) square([3.9,9]);                                                             // Anbindung Rahmen → Rückgrat
    hull(){ translate([-40,-9.5]) circle(r=1.5); translate([-41.4,-13.6]) circle(r=2.2); }           // Hecköse (Einzelhaken)
  }
  translate([xg,11.2]) circle(r=1.2); translate([3,-11.6]) circle(r=1.4); translate([-41.4,-13.6]) circle(r=1.1);
}
module spine() difference() {
  translate([0,sp,0]) rotate([90,0,0]) linear_extrude(2*sp) spine2d();
  translate([-41.5,0,ax_z]) rotate([0,90,0]) cylinder(r=pin_r+0.02,h=24.5);   // Stiftbohrung (hinten durch, vorn Sackloch bis x = -17)
}
// ---------- Körperhälfte (Kupfer-PLA) ----------
module body_r() difference() {
  intersection(){ pillow(); translate([-17.4,0,-50]) cube([100,50,100]); }   // endet am Vorderpfosten
  translate([0,sp+0.12,0]) rotate([90,0,0]) linear_extrude(2*sp+0.24) offset(r=0.12) spine2d();
  translate([20.2,3.0,2.0]) rotate([-90,0,0]) cylinder(r=1.8,h=5);             // Augenmulde
}
// ---------- Wendeblatt (PETG), stehend gedruckt ----------
module blade() difference() {
  union() {
    translate([bx[0],0,0]) rotate([0,90,0]) cylinder(r=hub,h=bx[1]-bx[0]);       // Nabe
    // Blatt: Rechteck mit leicht ausgerundeten Ecken, Kanten verjüngt
    hull() for (x=[bx[0]+1.5,bx[1]-1.5], z=[-1,1]) translate([x,0,z*(bc/2-1.5)]) scale([1.5,bt/2,1.5]) sphere(r=1,$fn=24);
  }
  translate([bx[0]-1,0,0]) rotate([0,90,0]) cylinder(r=bore,h=bx[1]-bx[0]+2);
  for (s=[-1,1]) for (i=[0:3]) translate([bx[0]+2.8+i*3.5,s*bt/2,0]) rotate([0,0,0]) scale([1,0.15,1]) sphere(r=1.1,$fn=16);  // Schuppengrübchen (Glanzpunkte)
}
module pin() union(){ translate([-41.2,0,0]) rotate([0,90,0]) cylinder(r=pin_r,h=23.8); translate([-41.8,0,0]) rotate([0,90,0]) cylinder(r=1.6,h=0.6); }

module blade_at(a) translate([0,0,ax_z]) rotate([a,0,0]) translate([0,0,-ax_z]) blade();

if      (part=="body_right") rotate([90,0,0]) body_r();
else if (part=="body_left")  rotate([-90,0,0]) mirror([0,1,0]) body_r();
else if (part=="spine")      translate([0,0,sp]) rotate([-90,0,0]) spine();
else if (part=="blade")      rotate([0,-90,0]) translate([-bx[0],0,0]) blade();       // stehend: Nabenbohrung senkrecht
else if (part=="pin")        rotate([0,-90,0]) translate([41.8,0,0]) pin();          // stehend
else if (part=="a_body")     body_r();
else if (part=="a_spine")    spine();
else if (part=="a_blade")    blade_at(phi);
else if (part=="a_pin")      pin();
else { color("#b87333") { body_r(); mirror([0,1,0]) body_r(); } color("#ff6a00") spine();
       color("#e8e8e8") blade_at(phi); color("#888") pin(); }
