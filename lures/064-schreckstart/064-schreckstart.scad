// 064 – Schreckstart
// Winter-Barsch-Vertikalköder mit Sehnenantrieb: Die Hauptschnur läuft durch die Rückenführung über dem
// Schwerpunkt, biegt im Kopf nach hinten ab und läuft im Abstand e = 2,4 mm rechts neben dem TPU-Rückgrat
// durch die Wirbel bis zum Schwanzwirbel, wo sie angeknotet wird (dort hängt auch der Drilling).
// Schnurzug T erzeugt im Hinterleib das Moment T·e: Hängen = gerade, Ruck = C-Krümmung nach rechts
// (Fluchtstart wie beim echten Fisch), lockere Schnur (Absinken) = vorgekrümmt nach links.
// Ausschließlich gedruckte Teile (außer Drilling + Sprengring). Lizenz: CC BY-SA 4.0
// Koordinaten: x = Längsachse (Nase +x), z oben, y rechts = +y.

part = "all";   // all | head_right | head_left | seg1 | seg2 | seg3 | tailseg | spine | r_* (Darstellung)
$fn = 40;
bend = -30;     // Darstellung: Gesamtkrümmung Hinterleib in Grad (−30 locker, 0 hängend, +60 Ruck)
e = 2.4;        // Schnurabstand zum Rückgrat
t = 0.50;       // Rückgratdicke (TPU 95A)
th0 = -30;      // gedruckte Vorkrümmung (Summe über 4 Spalte)
xg = 7.9;       // Schnureintritt über dem Schwerpunkt

prof = [[27,4.2,5.2,0],[18,5.6,7.6,0],[5,5.6,7.4,0],[-8,4.6,5.8,0.2],[-20,4.5,4.0,0.3],[-25,3.9,3.4,0.3]];
module ell(q) translate([q[0],0,q[3]]) scale([3.2,q[1],q[2]]) sphere(r=1,$fn=56);
module chain() for (i=[0:len(prof)-2]) hull() { ell(prof[i]); ell(prof[i+1]); }

// Segmente [x_hinten, x_vorn]; Spalte dazwischen je 3 mm
segs = [[-3,1],[-10,-6],[-17,-13],[-25.5,-20]];     // seg1..seg3 Kupfer, Schwanzwirbel PETG
gaps = [2.5,-4.5,-11.5,-18.5];                       // Spaltmitten (Biegestellen)
module slab(a,b) translate([a,-20,-20]) cube([b-a,40,40]);

// Platzierung: Teil k (0 = Kopf, 1..4 Segmente) dreht um alle Spalte vor ihm, je bend/4
module place(k,b) {
  if (k<=0) children();
  else translate([gaps[0],0,0]) rotate([0,0,-b/4]) translate([-gaps[0],0,0])
       place_rest(k-1,1,b) children();
}
module place_rest(k,j,b) {
  if (k<=0) children();
  else translate([gaps[j],0,0]) rotate([0,0,-b/4]) translate([-gaps[j],0,0]) place_rest(k-1,j+1,b) children();
}
// (rotate um z mit −b: positive Krümmung = Schwanz nach +y = zur Schnurseite)

// ---------- Kopf (Kupfer-PLA, zwei Hälften) ----------
module line_path() {   // Schnurkanal: Eintritt oben bei (xg, y=0), schräg auf y = e, Bogen R2,5 nach hinten, Längskanal
  hull(){ translate([xg,0,9]) sphere(d=1.3,$fn=16); translate([xg,0,6.5]) sphere(d=1.3,$fn=16); }
  hull(){ translate([xg,0,6.5]) sphere(d=1.3,$fn=16); translate([xg,e,2.5]) sphere(d=1.3,$fn=16); }
  translate([xg-2.5,e,2.5]) rotate([-90,0,0]) rotate_extrude(angle=90,$fn=32) translate([2.5,0]) circle(d=1.3,$fn=16);
  translate([xg-2.5,e,0]) rotate([0,-90,0]) cylinder(d=1.3,h=xg+30);
}
module head_solid() difference() {
  intersection(){ chain(); slab(4,40); }
  line_path();
  translate([3.5,-t/2-0.1,-3]) cube([11.5,t+0.2,6]);                // Rückgrat-Tasche (Anker)
  for (s=[-1,1]) translate([19,s*5.1,1.8]) sphere(r=1.5,$fn=30);     // Augenmulden
}
// ---------- Wirbel ----------
module seg_solid(i) difference() {
  intersection(){ chain(); slab(segs[i][0],segs[i][1]); }
  translate([segs[i][0]-1,-t/2-0.08,-2.1-10]) cube([segs[i][1]-segs[i][0]+2,t+0.16,2.1+10+2.1]);  // Schlitz, unten offen
  translate([segs[i][0]-1,e,0]) rotate([0,90,0]) cylinder(d=1.1,h=20);                           // Schnurführung
}
module tailseg_solid() difference() {
  union(){ intersection(){ chain(); slab(segs[3][0],segs[3][1]); }
           translate([-22.5,0,-6.3]) rotate([90,0,0]) cylinder(r=2.9,h=2.4,center=true);      // Hakenöse
           translate([-22.5,-1.2,-5]) cube([2.2,2.4,2]); }
  translate([segs[3][0]-1,-t/2-0.08,-2.1]) cube([10,t+0.16,4.2]);
  translate([-22.5,0,-6.3]) rotate([90,0,0]) cylinder(r=1.4,h=5,center=true);
  hull(){ translate([-19.5,e,0]) sphere(d=1.1,$fn=16); translate([-21.3,e,0]) sphere(d=1.1,$fn=16); }   // Schnur bis zur Öse
  hull(){ translate([-21.3,e,0]) sphere(d=1.1,$fn=16); translate([-22.5,0.9,-4.6]) sphere(d=1.1,$fn=16); }
}
// ---------- Rückgrat (TPU 95A, stehend gedruckt) ----------
fin = [[-25,-2],[-25,2],[-37,8.5],[-34,0],[-37,-7.5]];
module spine_flat() {   // in Einbaulage gerade (bend = 0)
  union() {
    translate([3.5,-t/2,-2.9]) cube([11.4,t,5.8]);           // Anker im Kopf
    translate([-25,-t/2,-2]) cube([28.6,t,4]);               // Band
    rotate([90,0,0]) translate([0,0,-t/2]) linear_extrude(t) polygon(fin);
  }
}
// Vorgekrümmte Druckform: Band zwischen den Wirbeln je th0/4 geknickt (stückweise)
module spine_printed() {
  intersection(){ spine_flat(); slab(gaps[0],20); }
  for (k=[1:4]) place(k,th0) intersection(){ spine_flat(); slab(k<4?gaps[k]:-40, gaps[k-1]); }
}

module head_half(r) intersection(){ head_solid(); translate([-50, r?0:-50,-50]) cube([100,50,100]); }

if (part=="head_right") rotate([-90,0,0]) head_half(true);
else if (part=="head_left") rotate([90,0,0]) head_half(false);
else if (part=="seg1") rotate([0,90,0]) seg_solid(0);
else if (part=="seg2") rotate([0,90,0]) seg_solid(1);
else if (part=="seg3") rotate([0,90,0]) seg_solid(2);
else if (part=="tailseg") rotate([90,0,0]) tailseg_solid();
else if (part=="spine") spine_printed();
else if (part=="r_head") head_solid();
else if (part=="outer") chain();
else if (part=="r_segs") { for (i=[0:2]) place(i+1,bend) seg_solid(i); }
else if (part=="r_tail") place(4,bend) tailseg_solid();
else if (part=="r_spine") { intersection(){ spine_flat(); slab(gaps[0],20); } for (k=[1:4]) place(k,bend) intersection(){ spine_flat(); slab(k<4?gaps[k]:-40, gaps[k-1]); } }
else { color("#b87333") head_solid(); color("#b87333") for (i=[0:2]) place(i+1,bend) seg_solid(i);
       color("#ff6b1a") place(4,bend) tailseg_solid(); color("#ffd23f") { intersection(){ spine_flat(); slab(gaps[0],20); } for (k=[1:4]) place(k,bend) intersection(){ spine_flat(); slab(k<4?gaps[k]:-40, gaps[k-1]); } } }
