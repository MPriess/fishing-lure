// 063 – Zweitakt
// Winter-Barsch-Vertikalköder (Eis/Boot) mit parametrischer Roll-Resonanz: Der Köder hängt als Roll-Pendel
// an einer Öse der Rückenflosse (Eigenfrequenz ≈ 3 Hz). Zittert man senkrecht mit der DOPPELTEN Frequenz
// (≈ 6 Hz, „Pounding“ beim Eisangeln), schaukelt er sich seitlich auf (Mathieu-Instabilität) und blitzt mit
// den Flanken – ohne sich von der Stelle zu bewegen. Drei Stimmlöcher in der Rückenflosse wählen die Frequenz.
// Ausschließlich gedruckte Teile (außer Drilling + Sprengring). Lizenz: CC BY-SA 4.0
// Koordinaten: x = Längsachse (Nase +x), z oben, Teilungsebene y = 0 (PETG-Rückgrat liegt in der Mitte).

part = "all";   // all | body_right | body_left | spine | body | r_top | r_bot | r_spine
$fn = 40;
roll = 0;       // nur Darstellung
pt = 2.0;       // Rückgratdicke
xg = 4.2;       // Schwerpunkt x (Stimmlöcher darüber)
holes = [10.5, 14.0, 17.5];   // Lochmitten über dem Schwerpunkt z=zg
zg = 0.0;

prof = [[24,3.7,4.8,0.2],[16,5.4,7.8,0],[2,5.4,7.8,-0.3],[-10,3.9,5.4,0],[-19,2.6,3.0,0.4]];
module ell(q) translate([q[0],0,q[3]]) scale([3.2,q[1],q[2]]) sphere(r=1,$fn=56);
module chain() for (i=[0:len(prof)-2]) hull() { ell(prof[i]); ell(prof[i+1]); }
module sil() projection() rotate([90,0,0]) chain();      // Silhouette in x-z (als x-y)

// ---------- Rückgrat (PETG): Kern + Rückenflosse mit Stimmlöchern + Bauchöse + Schwanzflosse ----------
module spine2d() difference() { spine2d_solid();
  for (h=holes) translate([xg,zg+h]) circle(r=1.2);
  translate([xg,-11.2]) circle(r=1.45);
}
module spine2d_solid() {
  union() {
    offset(r=-2.2) sil();
    // Rückenflosse (Kamm) mit drei Stimmlöchern
    hull() { translate([xg-6,4]) square([12,1]); for (h=holes) translate([xg,zg+h]) circle(r=2.6); translate([xg-9,8.5]) circle(r=1); }
    // Bauchöse
    hull() { translate([xg-3,-5]) square([6,1]); translate([xg,-11.2]) circle(r=3.0); }
    // Schwanzflosse
    hull() { translate([-21,-1.8]) square([5,4]); translate([-33,9]) circle(r=1.1); translate([-33,-7.5]) circle(r=1.1); translate([-30,0.5]) circle(r=0.8); }
  }
}
module spine() translate([0,pt/2,0]) rotate([90,0,0]) linear_extrude(pt) spine2d();

// Flossenwurzel-Leisten: wo das Rückgrat austritt, bleibt die Taschenwand ≥ 1,2 mm
module roots() rotate([90,0,0]) translate([0,0,-2.35]) linear_extrude(4.7) intersection(){ offset(r=0.45) spine2d_solid(); offset(r=1.0) sil(); }
module body_solid() difference() {
  union(){ chain(); roots(); }
  translate([0,pt/2+0.1,0]) rotate([90,0,0]) linear_extrude(pt+0.2) offset(r=0.15) spine2d();
  for (s=[-1,1]) translate([18.5,s*4.5,1.8]) sphere(r=1.6,$fn=30);     // Augenmulden
}
module half(r) intersection(){ body_solid(); translate([-50, r? 0:-50, -50]) cube([100,50,100]); }
module belly() translate([-50,-50,-53.2]) cube(100-0.01);

if (part=="body_right") rotate([-90,0,0]) half(true);
else if (part=="body_left") rotate([90,0,0]) half(false);
else if (part=="spine") linear_extrude(pt) spine2d();
else if (part=="body") body_solid();
else if (part=="outer") union(){ chain(); roots(); }
else if (part=="r_top") difference(){ body_solid(); translate([-50,-50,-100-3.2]) cube(100); }
else if (part=="r_bot") intersection(){ body_solid(); translate([-50,-50,-100-3.2]) cube(100); }
else if (part=="r_spine") spine();
else { color("#b87333") body_solid(); color("#ff6b1a") spine(); }
