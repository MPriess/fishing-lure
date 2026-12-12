// 065 – Kippbild
// Winter-Barsch-Vibe / Klinge (vertikal). Beide Flanken tragen ein gedrucktes Linsenraster (Lentikular):
// klare PETG-Zylinderlinsen (p = 2,0 mm, R = 1,625 mm) über einem 1,75-mm-Luftspalt vor Farbstreifen
// (Orange/Schwarz, je 0,5 mm). Schon 8° Rollen wechselt die Flankenfarbe – die Vibration beim Anheben
// wird zum Farbflackern, leichtes Schwanken in der Pause zu einzelnen „Blinzlern“.
// Ausschließlich gedruckte Teile (außer Drillinge + Sprengringe). Lizenz: CC BY-SA 4.0
// Koordinaten: x = Längsachse (Nase +x), z oben, y quer; Teilungsebene y = 0 (PETG-Rückgrat).

part = "all";   // all | core_right | core_left | spine | comb | lens | r_core r_spine r_comb r_lens
$fn = 40;
p = 2.0; R = 1.625; t0 = 1.5; g = 1.75; M = 2;
smax = R - sqrt(R*R - p*p/4);
ys  = 3.3;                 // Streifenebene
yap = ys + g;              // Linsenscheitel
yb  = yap + smax;          // Rippenansatz / Auflage
yo  = yb + t0;             // Außenfläche
sp  = 0.8;                 // halbe Rückgratdicke
nlz = 5;                   // Linsen übereinander
wz0 = -nlz*p/2;            // Fenster z-Bereich
wx  = [-8, 16];           // Fenster x-Bereich

module outl() polygon([[27,-1.5],[25,2.5],[18,7.5],[8,10],[-6,8.5],[-16,5],[-21,3],[-21,-3],[-14,-6],[-2,-9],[10,-9],[20,-6.5],[25.5,-4]]);
prof = [[22,6.5,8],[12,9.5,13],[0,9.5,13],[-12,8.5,10],[-19,6.0,6]];   // bauchig, durch y = ±yo zur flachen Flanke gekappt
module ell(q) translate([q[0],0,0.3]) scale([4.5,q[1],q[2]]) sphere(r=1,$fn=64);
module pillow() for (i=[0:len(prof)-2]) hull(){ ell(prof[i]); ell(prof[i+1]); }
module win2d(o=0) offset(r=o) translate([wx[0],wz0]) square([wx[1]-wx[0], nlz*p]);

// ---------- Rückgrat (PETG): Kern + Rückenlasche mit 2 Schnurlöchern + 2 Bauchösen + Schwanz ----------
module spine2d() difference() {
  offset(r=-1.2) offset(r=1.2) union() {   // Schließen: Hohlkehlen an den Laschenwurzeln, keine Kernsplitter
    offset(r=-2.0) outl();
    hull(){ translate([1,7]) square([11,1]); translate([4,12.6]) circle(r=2.4); translate([9,12.2]) circle(r=2.4); }   // Rückenlasche
    for (x=[12,-6]) hull(){ translate([x-3,-7]) square([6,1]); translate([x,-12.3]) circle(r=2.9); }
    intersection(){ offset(r=0.01) outl(); translate([-30,-20]) square([13.5,40]); }   // Schwanzwurzel bündig zur Kontur
    hull(){ translate([-20,-2.5]) square([2,5]); translate([-31,8]) circle(r=1.1); translate([-31,-7]) circle(r=1.1); translate([-28,0.5]) circle(r=0.8); }
  }
  translate([4,12.6]) circle(r=1.2); translate([9,12.2]) circle(r=1.2);   // Schnurlöcher: vorne ruhig, hinten aggressiv
  for (x=[12,-6]) translate([x,-12.3]) circle(r=1.4);
}
module spine() translate([0,sp,0]) rotate([90,0,0]) linear_extrude(2*sp) spine2d();

// ---------- Kernhälfte (Kupfer-PLA) mit Streifennuten, Luftkammer, Linsenauflage ----------
module grooves() for (k=[0:nlz*M*2-1]) if (k%2==0) translate([wx[0]-0.01, ys-0.5, wz0 + k*p/(2*M)]) cube([wx[1]-wx[0]+0.02, 0.51, p/(2*M)]);
module core_half_r() difference() {
  intersection(){ pillow(); rotate([90,0,0]) translate([0,0,-yo]) linear_extrude(yo) outl(); }
  translate([0,sp+0.1,0]) rotate([90,0,0]) linear_extrude(2*sp+0.2) offset(r=0.15) spine2d();   // Rückgrattasche
  // Luftkammer (über den Streifen) bis zur Linsenauflage
  translate([0,yb+0.01,0]) rotate([90,0,0]) linear_extrude(yb-ys+0.01) win2d(0);
  // Linsenauflage (Flansch 0,8 mm rund ums Fenster)
  translate([0,yo+1,0]) rotate([90,0,0]) linear_extrude(yo+1-yb) win2d(0.8);
  grooves(); translate([wx[0]-0.1, ys-1.2, wz0-0.1]) cube([wx[1]-wx[0]+0.2, 0.72, nlz*p+0.2]);
  translate([21,yo-0.8,2.5]) rotate([-90,0,0]) cylinder(r=2.2,h=3);   // Augenmulde
}
// ---------- Streifenkamm (orange PETG): Zähne in die Nuten, Stege an den Fensterenden ----------
module comb() union() { grooves(); translate([wx[0], ys-1.1, wz0]) cube([wx[1]-wx[0], 0.61, nlz*p]); }   // Zähne + Rückenplatte 0,6 mm
// ---------- Linsenplatte (klares PETG) ----------
module lens() union() {
  translate([0,yo,0]) rotate([90,0,0]) linear_extrude(yo-yb) win2d(0.65);                       // Flansch
  intersection(){
    for (k=[0:nlz-1]) translate([wx[0],yap-0.0+R, wz0+p/2+k*p]) rotate([0,90,0]) cylinder(r=R,h=wx[1]-wx[0],$fn=72);
    translate([wx[0],yap,wz0]) cube([wx[1]-wx[0], smax+0.01, nlz*p]);
  }
}
module mir() mirror([0,1,0]) children();

if (part=="core_right") rotate([90,0,0]) core_half_r();
else if (part=="core_left") rotate([-90,0,0]) mirror([0,1,0]) core_half_r();   // Spiegelteil
else if (part=="spine") linear_extrude(2*sp) spine2d();
else if (part=="comb") rotate([90,0,0]) translate([0,-(ys-1.1),0]) comb();
else if (part=="lens") rotate([0,-90,0]) translate([-wx[0]+0.65,0,0]) lens();   // stehend: Rippenprofil liegt in der XY-Ebene
else if (part=="a_core") core_half_r();
else if (part=="a_comb") comb();
else if (part=="a_lens") lens();
else if (part=="r_core") { core_half_r(); mir() core_half_r(); }
else if (part=="r_spine") spine();
else if (part=="r_comb") { comb(); mir() comb(); }
else if (part=="r_lens") { lens(); mir() lens(); }
else { color("#2b2b2b") { core_half_r(); mir() core_half_r(); } color("#ff7a1a") spine();
       color("#ff7a1a") { comb(); mir() comb(); } color("#dfefff",0.5) { lens(); mir() lens(); } }
