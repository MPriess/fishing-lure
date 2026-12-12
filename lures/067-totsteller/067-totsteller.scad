// 067 – Totsteller
// Winter-Barsch-Vertikalköder, absichtlich „kopflastig“ gebaut: schwerer Kupfer-PLA-Rücken, leichter PETG-Bauch.
// Der Schwerpunkt liegt ÜBER dem Auftriebspunkt. An gespannter Schnur hält die Rückenöse ihn aufrecht;
// wird die Schnur locker, kentert er und sinkt bauchoben wie ein sterbender Fisch. Zug dreht ihn zurück (180°-Rolle).
// Nur gedruckte Teile (+ Haken, Sprengringe). Lizenz: CC BY-SA 4.0
// x = Längsachse (Nase +x), z oben, y quer; Teilungsebene y = 0 (PETG-Rückgrat), Trennhöhe Rücken/Bauch z = zs.

part = "all";    // all | back_right | back_left | belly_right | belly_left | spine | a_back | a_belly | a_spine
$fn  = 40;
sp   = 0.8;      // halbe Rückgratdicke
zs   = -2.0;     // Trennhöhe Kupferrücken / PETG-Bauch
xg   = 3.7;      // Schnuröse x (über dem Wirkpunkt)
ze   = 13.0;     // Schnuröse z

module outl() polygon([[28,0.5],[26.5,4],[21,8],[12,10.4],[2,10.6],[-10,8.6],[-19,5.2],[-24,3.4],[-24,-3.0],[-19,-4.8],[-8,-9.0],[4,-10.4],[15,-9],[23,-5.5],[27,-2.5]]);
prof = [[26,2.4,3.2],[20,4.0,8.0],[10,4.6,10.2],[0,4.6,10.2],[-10,4.0,8.4],[-18,2.9,5.0],[-22.5,2.0,3.3]];
module ell(q) translate([q[0],0,0]) scale([2.8,q[1],q[2]]) sphere(r=1,$fn=56);
module pillow() intersection(){ for (i=[0:len(prof)-2]) hull(){ ell(prof[i]); ell(prof[i+1]); }
                                rotate([90,0,0]) translate([0,0,-10]) linear_extrude(20) outl(); }

// ---------- Rückgrat (PETG): Kern, Rückenlasche, Bauch- und Schwanzöse, Schwanzflosse ----------
module tail2d() polygon([[-21,0],[-31,9.5],[-36,9.8],[-33,3],[-33,-3],[-36,-9.8],[-31,-9.5]]);
module spine2d() difference() {
  offset(r=-1) offset(r=1) union() {
    intersection(){ offset(r=-2.4) outl(); translate([-30,-20]) square([52,40]); }               // Kern (vorn kürzer: Nase massiv Kupfer)
    intersection(){ outl(); translate([-30,-20]) square([9.5,40]); }                            // Schwanzstiel bündig zur Kontur
    hull(){ translate([xg-4.5,8]) square([9,1]); translate([xg,ze]) circle(r=2.4); }           // Rückenlasche (Schnur)
    hull(){ translate([1,-8.5]) square([6,1]); translate([4,-12.6]) circle(r=2.5); }          // Bauchöse (optional Einzelhaken)
    offset(r=0.6) offset(delta=-0.6) tail2d();                                                 // Schwanzflosse
    hull(){ translate([-25,-1.5]) square([5,3]); translate([-24,-6.2]) circle(r=2.2); }        // Schwanzöse (Drilling)
  }
  translate([xg,ze]) circle(r=1.2); translate([4,-12.6]) circle(r=1.2); translate([-24,-6.2]) circle(r=1.1);
}
module spine() translate([0,sp,0]) rotate([90,0,0]) linear_extrude(2*sp) spine2d();
module pocket() translate([0,sp+0.12,0]) rotate([90,0,0]) linear_extrude(2*sp+0.24) offset(r=0.12) spine2d();

module half_r() difference(){ intersection(){ pillow(); translate([-20.5,0,-50]) cube([100,50,100]); } pocket(); }
module back_r() difference(){ intersection(){ half_r(); translate([-50,0,zs]) cube([100,50,50]); }
                              translate([22.5,3.2,2.2]) rotate([-90,0,0]) cylinder(r=1.9,h=5); }        // Augenmulde
module belly_r() difference(){ intersection(){ half_r(); translate([-50,0,-50]) cube([100,50,50+zs]); }
                               cavity(); }
// geschlossene Luftkammer im Bauch (Wand ≥ 1,0 mm): hebt den Auftriebspunkt nicht, senkt aber die Bauchmasse
module cavity() intersection(){ scale([0.9,0.78,0.86]) pillow(); translate([-18,sp+1.0,-50]) cube([40,10,50+zs-1.0]); }

if      (part=="back_right")  rotate([90,0,0]) back_r();
else if (part=="back_left")   rotate([-90,0,0]) mirror([0,1,0]) back_r();
else if (part=="belly_right") rotate([90,0,0]) belly_r();
else if (part=="belly_left")  rotate([-90,0,0]) mirror([0,1,0]) belly_r();
else if (part=="spine")       linear_extrude(2*sp) spine2d();
else if (part=="a_back")      back_r();
else if (part=="a_belly")     belly_r();
else if (part=="a_spine")     spine();
else { color("#5a3b26") { back_r(); mirror([0,1,0]) back_r(); } color("#f4f4f0") { belly_r(); mirror([0,1,0]) belly_r(); }
       color("#ff6a00") spine(); }
