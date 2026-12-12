// 047 – Ringelwurm
// Ein Egel aus 8 Schnapp-Zellen, in einem Stück flach gedruckt (PETG). Jede Zelle ist ein Paar
// vorgekrümmter Biegebalken (Q = h/t = 1,8): monostabil, aber unter Kraft schnappt sie mit Klick
// durch (Strecken bei F_aus) und erst bei deutlich kleinerer Kraft (F_ein ≈ 0,4·F_aus) zurück.
// Die Balkenbreite steigt vom Kopf zum Schwanz (0,8 -> 1,2 mm), die Schnappkräfte steigen also.
// Ein Twitch löst eine Klick-Salve aus, die als Streckwelle vom Kopf zum Schwanz läuft.
// Je kräftiger der Twitch, desto mehr Ringe schnappen. Beim Stopp zieht sich der Wurm wieder zusammen.
// Am Ende sitzt ein Saugnapf als Bremsscheibe, der Kopf trägt Wolfram, Schnuröse und Hakenöse.
// Lizenz: CC BY-SA 4.0
//
// Koordinaten: x = Längsachse (Kopf bei -x, Schwanz bei +x), y = Breite, z = Dicke (Druckrichtung).
// Der Kopf ist waagrecht geteilt (z = 0), das Band liegt in der Teilungsebene.

part = "all";   // "all" | "band" | "head_top" | "head_bottom" | "paddle" | "cut" | "zelle"
$fn = 32;

// ---------- Schnapp-Zellen (s. ringelwurm_sim.py) ----------
n    = 8;          // Zellen
t    = 0.40;       // Balkendicke (in x) – 1 Extrusionsbahn, 0,4-mm-Düse
Q    = 1.8;        // h/t
h    = Q*t;        // Vorkrümmung 0,72
l    = 24;         // Balkenlänge (freie Spannweite, quer)
b0   = 0.8;  b1 = 1.2;    // Balkenbreite (Druckhöhe) Kopf -> Schwanz
function bw(i) = b0 + (b1-b0)*i/(n-1);
sb   = 3.0;        // Abstand der beiden Balken einer Zelle
wr   = 1.6;        // Schienenbreite
T    = 2.4;        // Banddicke (z)
cb   = 1.6;        // Querriegel vorne
c0   = 0.6;        // Luft Riegel -> Balkenscheitel
gapS = 2.4;        // Luft zwischen Segmenten (Hub ≈ 2,3·h = 1,7 + Spiel)
ws   = 2.0;        // Breite des Schiebers (y)
xb1  = cb + c0 + h + t/2;          // Balkenwurzel 1 (rel. Segmentanfang)
xb2  = xb1 + sb;
Lr   = xb2 + 1.0;                   // Schienenlänge
p    = Lr + gapS;                   // Teilung ≈ 9,3
zb   = -T/2;                         // Balken liegen unten (druckbar ohne Brücken)

module beam(x0, bb) {   // Kosinus-Balken, Scheitel zeigt zum Kopf (-x)
  N = 24;
  for (k=[0:N-1]) hull() for (kk=[k,k+1]) {
    y = -l/2 + l*kk/N;
    w = h/2*(1-cos(360*kk/N));
    translate([x0 - w - t/2, y-0.01, zb]) cube([t, 0.02, bb]);
  }
}
module segment(i, first=false, last=false) {   // Segment i: Riegel + Schienen + Balken der Zelle i+1
  x = i*p;
  translate([x,-ws/2-0.6,-T/2]) cube([cb, ws+1.2, T]);       // Querriegel (Schieber der Vorzelle endet hier)
  if (!last) {
    translate([x,-l/2-wr,-T/2]) cube([cb, l+2*wr, T]);        // Riegel volle Breite
    for (s=[-1,1]) translate([x, s>0 ? l/2 : -l/2-wr, -T/2]) cube([Lr, wr, T]);   // Schienen
    for (xb=[xb1,xb2]) beam(x+xb, bw(i));
    // Schieber: vom Scheitel Balken 1 durch Scheitel Balken 2 bis zum nächsten Riegel
    translate([x+xb1-h-t/2, -ws/2, zb]) cube([p-(xb1-h-t/2)+0.01, ws, T]);
  }
}
module band() {
  // Kopfplatte (steckt im Kopf) + Übergang zu Segment 0
  difference() {
    union() { translate([-8,-5,-T/2]) cube([8.01,10,T]);
              hull() { translate([-0.5,-5,-T/2]) cube([0.5,10,T]); translate([cb-0.5,-l/2-wr,-T/2]) cube([0.5,l+2*wr,T]); } }
    for (q=pins) translate([q[0],q[1],-5]) cylinder(d=pin_d,h=10,$fn=16);
  }
  for (i=[0:n]) segment(i, i==0, i==n);
  translate([n*p+cb-0.01,-tg[1]/2,-T/2]) cube([tg[0],tg[1],T]);   // Zunge für den Saugnapf
}
tg = [6, 4];   // Zunge (Länge, Breite)

// ---------- Saugnapf (Bremsscheibe) ----------
pd = [20, 16]; pt = 1.2;
module paddle() difference() {
  union() { scale([pd[1]/2, pd[0]/2, 1]) cylinder(r=1, h=pt, $fn=48);           // 16 hoch (x->z), 20 breit (y)
            translate([-3.5,-4.5,0]) cube([7, 9, 4.5]); }                         // Nabe
  translate([-(T+0.2)/2, -(tg[1]+0.2)/2, pt-0.6]) cube([T+0.2, tg[1]+0.2, 10]);    // Schlitz (Sackloch)
}
module paddle_placed() translate([n*p+cb+tg[0]+0.6, 0, 0]) rotate([0,-90,0]) paddle();

// ---------- Kopf ----------
prof  = [[-27,2.4,2.4,0],[-21,5,4.4,0],[-13,6.5,5.2,0],[-5,7.6,4.6,0],[0.6,7.4,3.6,0]];
ball  = [-14, 0, 0, 6];                     // Wolfram Ø6
wpath = [[-28.2,0],[-19.5,0],[-19.5,-5.6]]; // Schnuröse vorn – Bauchöse
eye_n = [-29.8,0]; eye_b = [-19.5,-7.2];
pins  = [[-5,3],[-5,-3]]; pin_d = 1.95;
module ell(q) translate([q[0],0,q[3]]) scale([3.2,q[1],q[2]]) sphere(r=1,$fn=36);
module chain() for (i=[0:len(prof)-2]) hull() { ell(prof[i]); ell(prof[i+1]); }
module seg(a,b,d) hull() { translate([a[0],0,a[1]]) sphere(d=d,$fn=16); translate([b[0],0,b[1]]) sphere(d=d,$fn=16); }
module head_outer() intersection() { chain(); translate([-50,-50,-50]) cube([50.6,100,100]); }
module head_holes() {
  translate([-8.2,-5.15,-(T+0.15)/2]) cube([9,10.3,T+0.15]);                  // Schlitz Kopfplatte
  translate([ball[0],ball[1],ball[2]]) sphere(d=ball[3]+0.3,$fn=32);
  for (i=[0:len(wpath)-2]) seg(wpath[i],wpath[i+1],1.0);
  for (q=pins) translate([q[0],q[1],-10]) cylinder(d=pin_d,h=20,$fn=16);
}
module head() difference() { head_outer(); head_holes(); }
module top(r) intersection() { children(); translate([-100,-50, r ? 0 : -50]) cube([200,100,50]); }
module loop_xz(cc,ri) translate([cc[0],0,cc[1]]) rotate([90,0,0]) rotate_extrude($fn=24) translate([ri+0.4,0]) circle(d=0.8,$fn=10);
module wire_all() { for (i=[0:len(wpath)-2]) seg(wpath[i],wpath[i+1],0.8); loop_xz(eye_n,0.8); loop_xz(eye_b,0.8); }

module assembly(cut=false) {
  color("Peru") band();
  color("Peru") paddle_placed();
  if (cut) color("DarkOliveGreen") top(false) head(); else color("DarkOliveGreen") head();
  color("DimGray") wire_all();
  if (cut) color("SlateGray") translate([ball[0],0,0]) sphere(d=6);
}

if (part=="band")        translate([0,0,T/2]) band();             // flach drucken, PETG
if (part=="paddle")      paddle();
if (part=="head_top")    top(true) head();                        // Teilungsfläche liegt unten
if (part=="head_bottom") rotate([180,0,0]) top(false) head();
if (part=="all")  assembly(false);
if (part=="cut")  assembly(true);
if (part=="zelle") intersection() { band(); translate([p-1,-20,-5]) cube([2*p+2,40,10]); }
