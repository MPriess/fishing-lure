// 045 – Schuppenfahne
// Kleiner Wolfram-Kopf mit einem Schwanz aus DRUCKFERTIGEM KETTENHEMD (print-in-place):
// Rahmen-Schuppen (A) sind über senkrechte Ösen (B) verkettet – alles in einem Druck, ohne Montage.
// Die Schuppenfahne hat praktisch keine Biegesteifigkeit: Sie flattert wie eine Stofffahne schon
// bei kleinster Anströmung, jede Schuppe kippt einzeln (Blitzen), und die Glieder klicken leise.
// Ein Hakenvorfach (Geflecht) läuft durch die mittlere Schuppenreihe zum Einzelhaken am Ende.
// Lizenz: CC BY-SA 4.0
//
// Druck-Koordinaten des Kettenhemds: Bett = xy, z nach oben; x = Köderlängsachse (Schwanz bei -x),
// y = spätere Höhe im Wasser. Kopf: Wasserlage x vorn, z oben, Teilungsebene y = 0.

part = "all";   // "all" | "mail" | "head_right" | "head_left" | "cut"
$fn = 24;

// ---------- Kettenhemd ----------
s   = 8.0;    // Außenmaß Rahmen-Schuppe A
w   = 1.2;    // Stegbreite A
g   = 1.0;    // Spalt zwischen Schuppen
p   = s + g;  // Teilung 9 mm
c   = 0.45;   // Spiel
bw  = 1.0;    // Stärke der Ösen B
bt  = 1.2;    // Dicke der Ösen B (quer)
zA  = [1.2, 2.0];   // Höhe der A-Stege (Brücke)
zBb = [0, 0.8];     // unterer Steg der Öse
zBt = [2.4, 3.2];   // oberer Steg der Öse (Brücke)
leg = 1.2;          // Eckbeine der A-Rahmen (Druckstütze)
rows = [3,3,3,3,1,1];     // Schuppen je Reihe (Mitte ausgerichtet) – Fischschwanz-Umriss
plate_len = 16;     // Kopfplatte: x = 0 ... plate_len
plate_h   = 12;     // Höhe des eingesteckten Teils (±6,5)
plate_t   = 2.0;
gill_len  = 4;      // sichtbarer Kiemendeckel-Streifen (volle Breite)

function ax(i) = -(g + s/2) - i*p;
function ay(j,n) = (j-(n-1)/2)*p;

module A(i,j,n) translate([ax(i),ay(j,n),0]) {
  difference() { translate([-s/2,-s/2,zA[0]]) cube([s,s,zA[1]-zA[0]]); translate([-s/2+w,-s/2+w,zA[0]-1]) cube([s-2*w,s-2*w,3]); }
  for (sx=[-1,1], sy=[-1,1]) translate([sx*(s/2-leg/2)-leg/2, sy*(s/2-leg/2)-leg/2, 0]) cube([leg,leg,zA[1]]);
}
// Öse B: senkrechte Schlaufe; across = Richtung quer zur gemeinsamen Kante, centre = Mitte der Fuge
module Bloop(ctr, across) translate(ctr) rotate([0,0,across=="x"?0:90]) {
  inner = 2*w + g + 2*c; L = inner + 2*bw;
  translate([-L/2,-bt/2,zBb[0]]) cube([L,bt,zBb[1]-zBb[0]]);
  translate([-L/2,-bt/2,zBt[0]]) cube([L,bt,zBt[1]-zBt[0]]);
  for (sx=[-1,1]) translate([sx*(L/2-bw/2)-bw/2,-bt/2,0]) cube([bw,bt,zBt[1]]);
}
module head_plate() {
  n0 = rows[0]; W = n0*p - g;
  difference() {
    union() { translate([0,-W/2,0]) cube([gill_len,W,plate_t]); translate([0,-plate_h/2,0]) cube([plate_len,plate_h,plate_t]); }
    for (j=[0:n0-1]) translate([0,ay(j,n0),0]) {
      translate([-0.1,-bt/2-c,-0.1]) cube([w+0.2+c,bt+2*c,zA[0]+0.1]);                 // Durchgang unterer Ösensteg
      translate([w,-bt/2-c,-1]) cube([c+bw+c,bt+2*c,5]);                                 // Loch für den Ösenpfosten
    }
    for (y=[-3.2,3.2]) translate([9,y,-1]) cylinder(d=1.95,h=5,$fn=16);                 // Stiftlöcher
    translate([12.5,0,-1]) cylinder(d=2.2,h=5,$fn=16);                                   // Vorfach-Durchgang
  }
}
module mail() {
  head_plate();
  // Kopfplatte <-> Reihe 0
  for (j=[0:rows[0]-1]) Bloop([-g/2, ay(j,rows[0]), 0], "x");
  for (i=[0:len(rows)-1]) {
    n=rows[i];
    for (j=[0:n-1]) A(i,j,n);
    if (n>1) for (j=[0:n-2]) Bloop([ax(i),(ay(j,n)+ay(j+1,n))/2,0],"y");          // quer innerhalb einer Reihe
    if (i<len(rows)-1) { m=rows[i+1];
      for (j=[0:n-1]) { y=ay(j,n); if (abs(y) <= (m-1)/2*p+0.01) Bloop([ax(i)-p/2,y,0],"x"); } }  // längs zur nächsten Reihe
  }
}

// ---------- Kopf (2 Hälften, klemmen die Kopfplatte) ----------
prof = [[32,3,3.5,0],[26,6,8,0],[16,7,9,0],[7,6.5,8.5,0],[3,6,8,0]];
x_cut = gill_len;           // Kopf endet am Kiemendeckel-Streifen
wire_d = 1.3;
wpath = [[36,1],[19,1],[19,-13]];        // Nasenöse – Bauchöse (vor der Platte)
ball = [25,-3.2,5];                      // Wolfram Ø5
pins = [[9,-3.2],[9,3.2]]; pin_d=1.95;
module ell(q,k=0) translate([q[0],0,q[3]]) scale([3.2,max(q[1]-k,0.1),max(q[2]-k,0.1)]) sphere(r=1,$fn=36);
module chain(k=0) for (i=[0:len(prof)-2]) hull() { ell(prof[i],k); ell(prof[i+1],k); }
module seg(a,b,d) hull() { translate([a[0],0,a[1]]) sphere(d=d,$fn=16); translate([b[0],0,b[1]]) sphere(d=d,$fn=16); }
module head_outer() intersection() { chain(); translate([x_cut,-50,-50]) cube([100,100,100]); }
// Platte in Wasserlage: Druck-y -> z, Druck-z -> y (Plattenmitte bei y=0)
module plate_in_head(e=0) translate([0,-(plate_t+e)/2,0]) rotate([90,0,0]) mirror([0,0,1])
  translate([0,0,0]) cube([plate_len+0.3, 0.01, 0.01]);   // Platzhalter (s. slot)
module slot() translate([x_cut-1,-(plate_t+0.15)/2,-plate_h/2-0.15]) cube([plate_len-x_cut+1+0.3,plate_t+0.15,plate_h+0.3]);
module head_holes() { slot(); for (i=[0:len(wpath)-2]) seg(wpath[i],wpath[i+1],wire_d);
  translate([ball[0],0,ball[1]]) sphere(d=ball[2]+0.3,$fn=32);
  for (q=pins) translate([q[0],0,q[1]]) rotate([90,0,0]) cylinder(d=pin_d,h=40,center=true,$fn=16);
  translate([12.5,0,-20]) cylinder(d=2.2,h=40,$fn=16); }   // nicht nötig, Vorfach läuft außen – entfernt unten
module head() difference() { head_outer(); slot(); for (i=[0:len(wpath)-2]) seg(wpath[i],wpath[i+1],wire_d);
  translate([ball[0],0,ball[1]]) sphere(d=ball[2]+0.3,$fn=32);
  for (q=pins) translate([q[0],0,q[1]]) rotate([90,0,0]) cylinder(d=pin_d,h=40,center=true,$fn=16); }
module half(r) intersection() { children(); translate([-100, r ? -50 : 0, -50]) cube([200,50,100]); }
module mail_placed() translate([0,plate_t/2,0]) rotate([90,0,0]) mail();   // Druck-y -> z, Druck-z -> -y (zentriert)
module loop_xz(cc,r) translate([cc[0],0,cc[1]]) rotate([90,0,0]) rotate_extrude($fn=24) translate([r,0]) circle(d=1.1,$fn=10);
module wire_all() { for (i=[0:len(wpath)-2]) seg(wpath[i],wpath[i+1],wire_d); loop_xz([36+2.4,1],2.4); loop_xz([19,-13-2.4],2.4); }

if (part=="mail")       mail();
if (part=="head_right") rotate([-90,0,0]) half(true)  head();
if (part=="head_left")  rotate([90,0,0])  half(false) head();
if (part=="all")  { color("Goldenrod") head(); color("Silver") mail_placed(); color("DimGray") wire_all(); }
if (part=="cut")  { color("Goldenrod") half(false) head(); color("Silver") mail_placed(); color("DimGray") wire_all(); }
