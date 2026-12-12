// 051 – Leierkasten
// Propellerköder mit programmierbarer Stiftwalze. Der Heckpropeller dreht eine Edelstahlwelle; ein Daumen auf der
// Welle rückt das Zählrad (12 Zähne) je Umdrehung um einen Zahn weiter. Unter dem Zählrad sitzt die Walze mit zwei
// Spuren zu je 12 Stiftlöchern. Der Angler steckt Filamentstücke (1,75 mm) als „Noten“: Spur A zupft die linke,
// Spur B die rechte Brustflosse (TPU, Festkörpergelenk). So spielt der Köder beim Einholen ein frei gewähltes,
// sich wiederholendes Flossenmuster – wie eine Drehorgel. Zum Umprogrammieren die Bodenklappe abziehen.
// Lizenz: CC BY-SA 4.0
//
// Koordinaten: x = Längsachse (Nase +x), z oben, Teilungsebene y = 0.

part = "all";   // "all" | "cut" | "mech" | "body_right" | "body_left" | "drum" | "cap" | "thumb" | "prop" | "fin_left" | "fin_right"
// Programm für die Darstellung (x = Stift); Standard aus der README
progA = "x.x...x.x...";   // links
progB = "..x.x.x.....";   // rechts
$fn = 32;

// ---------- Körper ----------
prof = [[58,3,4,-1],[50,8,8.5,-1],[36,11.5,11,-1],[10,12.5,11.5,-1],[-15,11,10.5,0],[-32,8,8.5,1.5],[-44,4,5,2.5]];
module ell(q) translate([q[0],0,q[3]]) scale([3.2,q[1],q[2]]) sphere(r=1,$fn=40);
module body_outer() for (i=[0:len(prof)-2]) hull() { ell(prof[i]); ell(prof[i+1]); }

// ---------- Walze, Zählrad, Welle ----------
xd = 8;                          // Walzenachse (senkrecht)
Z = 12;  Rw = 7.0;  Rr = 5.6;    // Zählrad: Zähne, Kopf-, Fußkreis
zw = [0, 2];                     // Zählrad z
Rd = 6.0;  zd = [-5.8, 0];         // Walze
zA = -4.2;  zB = -1.4;           // Spur A (links), Spur B (rechts)
pin_d = 1.75;  hole_d = 1.9;  pin_out = 2.0;   // Stift ragt 2 mm vor -> Spitzenkreis 8
zs = 4.5;  rod = 1.5;            // Welle (Edelstahl Ø1,5)
xr = [-56, 6.5];                 // Wellenlänge
xt = [0.6, 3.0];  rt = 3.7;      // Daumen: Nabe x, Reichweite
ch_R = 9.0;  ch_z = [-6.05, 2.6]; // Walzenkammer
cap_d = 16.6;                    // Bodenklappe

module wheel2d() difference() {
  circle(r=Rw, $fn=96);
  for (k=[0:Z-1]) rotate(k*360/Z) translate([Rw,0]) hull() { circle(d=1.4,$fn=16); translate([-(Rw-Rr),0]) circle(d=1.4,$fn=16); translate([0.8,0]) circle(d=2.6,$fn=16); }
}
module drum() difference() {
  union() { translate([0,0,zw[0]]) linear_extrude(zw[1]-zw[0]) wheel2d(); translate([0,0,zd[0]]) cylinder(r=Rd, h=zd[1]-zd[0]+0.01, $fn=64); }
  translate([0,0,zd[0]-1]) cylinder(d=2.1, h=20);                                    // Lager auf der Achse (Filament 1,75)
  for (k=[0:Z-1], z=[zA,zB]) rotate(k*360/Z + 180/Z) translate([Rd-3.2,0,z]) rotate([0,90,0]) cylinder(d=hole_d, h=3.3, $fn=16);   // Stiftlöcher
}
module pins_shown() for (k=[0:Z-1]) for (t=[[zA,progA],[zB,progB]]) if (t[1][k]=="x")
  rotate(k*360/Z + 180/Z) translate([Rd-3,0,t[0]]) rotate([0,90,0]) cylinder(d=pin_d, h=3+pin_out, $fn=12);
module thumb() difference() {   // Daumen: Nabe auf der Welle, ein Finger nach unten
  union() { rotate([0,90,0]) cylinder(r=2.0, h=xt[1]-xt[0], $fn=24);
            translate([0.3,-0.6,-rt]) cube([1.4,1.2,rt]); }
  rotate([0,90,0]) translate([0,0,-1]) cylinder(d=rod-0.05, h=10, $fn=16);
}
module prop() difference() {   // 3 Blätter, Ø24, Steigung 60 mm
  union() {
    rotate([0,90,0]) cylinder(r1=2.2, r2=1.6, h=6, $fn=24);
    for (i=[0:2]) rotate([i*120,0,0]) hull() for (q=[[1.8,4.5],[11.8,7]]) let(phi=atan(60/(2*PI*q[0])))
      translate([3,0,q[0]]) rotate([0,0,-phi]) cube([0.9, q[1], 0.3], center=true);
  }
  rotate([0,90,0]) translate([0,0,-1]) cylinder(d=rod-0.05, h=10, $fn=16);
}

// ---------- Flossen (TPU 95A) ----------
fin_t = 2.5;  yh = -10.2;  xa = [xd+6.2, xd+9];
module fin2d() union() {
  translate([xd,yh]) circle(d=2.2,$fn=20);                                          // Nabe
  hull() { translate([xd,yh]) circle(d=1.2,$fn=16); translate([xd,-7.0]) circle(d=1.0,$fn=16); }   // Finger (r_f 3,2)
  translate([xd+0.6, yh-0.2]) square([xa[0]-xd-0.5, 0.8]);                           // Festkörpergelenk 0,8
  translate([xa[0], yh+0.5]) square([xa[1]-xa[0], 2.2]);                             // Anker
  hull() { translate([xd,yh-0.6]) circle(d=1.6,$fn=16); translate([xd-4,-14.5]) circle(d=1.8,$fn=16); }   // Stiel
  hull() { translate([xd-4,-14.5]) circle(d=1.8,$fn=16); translate([xd-13,-18.5]) circle(d=4.5,$fn=24);
           translate([xd-8,-20.5]) circle(d=3,$fn=20); }                              // Flossenblatt
}
module fin_l() translate([0,0,zA-fin_t/2]) linear_extrude(fin_t) fin2d();
module fin_r() translate([0,0,zB-fin_t/2]) linear_extrude(fin_t) mirror([0,1]) fin2d();

// ---------- Bodenklappe ----------
zbot = -12.6;
cp_z = -9.6;                     // Querstift der Klappe
module cap() difference() {
  union() { translate([xd,0,zbot-0.5]) cylinder(d=cap_d, h=ch_z[0]-zbot+0.5, $fn=64);
            translate([xd,0,zbot-0.5]) cylinder(d=cap_d+3, h=0.8, $fn=64); }      // Kragen = Griff
  translate([xd,0,zbot-2]) cylinder(d=1.95, h=20, $fn=16);                          // Achse (Filament 1,75)
  translate([xd,0,cp_z]) rotate([90,0,0]) cylinder(d=1.95, h=30, center=true, $fn=16);   // Querstift
}

// ---------- Draht, Stifte, Ballast ----------
wires = [ [[64,-1],[30,-1],[30,-11.5]], [[-22,3],[-22,-9.5]] ];
eyes  = [ [65.3,-1], [30,-13.0], [-22,-11.0] ];
pins  = [[44,4],[-34,-2.5],[22,6.5],[-8,-5]];  pin_hole = 1.95;
balls = [[40,4,-4,6],[40,-4,-4,6]];      // Wolfram – Trimm (Nase)
module seg(a,b,d) hull() { translate([a[0],0,a[1]]) sphere(d=d,$fn=16); translate([b[0],0,b[1]]) sphere(d=d,$fn=16); }
module loop_xz(cc,ri) translate([cc[0],0,cc[1]]) rotate([90,0,0]) rotate_extrude($fn=24) translate([ri+0.4,0]) circle(d=0.8,$fn=10);
module wire_all() { for (w=wires) for (i=[0:len(w)-2]) seg(w[i],w[i+1],0.8); for (e=eyes) loop_xz(e,0.8); }

module body_holes() {
  translate([xd,0,ch_z[0]]) cylinder(r=ch_R, h=ch_z[1]-ch_z[0], $fn=72);                         // Walzenkammer (geflutet)
  translate([xd,0,zbot-1]) cylinder(d=cap_d+0.2, h=ch_z[0]-zbot+1.01, $fn=64);                   // Klappenöffnung
  translate([xd,0,cp_z]) rotate([90,0,0]) cylinder(d=1.95, h=40, center=true, $fn=16);           // Querstift
  translate([xd,0,ch_z[1]-0.01]) cylinder(d=1.95, h=1.6, $fn=16);                               // Achse oben
  translate([xt[0]-0.6,0,zs]) rotate([0,90,0]) cylinder(r=rt+0.6, h=xt[1]-xt[0]+1.2, $fn=40);    // Daumenraum
  translate([xr[0],0,zs]) rotate([0,90,0]) cylinder(d=rod+0.3, h=xr[1]-xr[0]+0.3, $fn=16);       // Wellenlager
  for (s=[-1,1]) let(z0 = (s<0 ? zA : zB)) {
    translate([xd-9, s<0 ? -25 : 6.5, z0-fin_t/2-0.35]) cube([15.5, 18.5, fin_t+0.7]);          // Bucht + Schlitz
    translate([xa[0]-0.2, s<0 ? yh+0.3 : -yh-2.9, z0-fin_t/2-0.1]) cube([xa[1]-xa[0]+0.4, 2.6, fin_t+0.2]);  // Ankertasche
  }
  for (w=wires) for (i=[0:len(w)-2]) seg(w[i],w[i+1],1.0);
  for (q=pins) translate([q[0],0,q[1]]) rotate([90,0,0]) cylinder(d=pin_hole,h=40,center=true,$fn=16);
  for (b=balls) hull() { translate([b[0],b[1],b[2]]) sphere(d=b[3]+0.2,$fn=32); translate([b[0],0,b[2]]) sphere(d=b[3]+0.2,$fn=32); }
}
module body() difference() { body_outer(); body_holes(); }
module half(r) intersection() { children(); translate([-100, r ? -50 : 0, -50]) cube([200,50,100]); }

module inner(cut=false) {
  color("Gold") translate([xd,0,0]) { drum(); color("Crimson") pins_shown(); }
  color("Silver") translate([xr[0],0,zs]) rotate([0,90,0]) cylinder(d=rod, h=xr[1]-xr[0]);
  color("Silver") translate([xd,0,-10]) cylinder(d=1.75, h=13.5);
  color("Orange") translate([xt[0],0,zs]) thumb();
  color("Orange") translate([xr[0]+0.5,0,zs]) prop();
  color("MediumSeaGreen") { if (!cut) fin_l(); fin_r(); }
  color("SlateGray") cap();
  color("SlateGray") for (b=balls) translate([b[0],b[1],b[2]]) sphere(d=b[3]);
  color("DimGray") wire_all();
}
if (part=="body_right") rotate([-90,0,0]) half(true)  body();
if (part=="body_left")  rotate([90,0,0])  half(false) body();
if (part=="drum")   rotate([180,0,0]) translate([0,0,-zw[1]]) drum();      // Zählrad unten
if (part=="cap")    translate([0,0,-(zbot-0.5)]) translate([-xd,0,0]) cap();
if (part=="thumb")  rotate([0,-90,0]) thumb();
if (part=="prop")   rotate([0,-90,0]) prop();
if (part=="fin_left")  linear_extrude(fin_t) fin2d();
if (part=="fin_right") linear_extrude(fin_t) mirror([0,1]) fin2d();
if (part=="all")  { color("SteelBlue") body(); inner(); }
if (part=="cut")  { color("SteelBlue") half(false) body(); inner(true); }
if (part=="mech") { color("SteelBlue",0.18) half(false) body(); inner(false); }
