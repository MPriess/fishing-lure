// 044 – Jojo
// Vertikalköder nach dem Jojo-Prinzip: Zwei Scheiben mit Wolfram im Rand, dazwischen eine Nabe,
// auf die das 25-cm-Vorfach gewickelt ist (fest am Achsstift angeknotet).
// Fallen lassen: Der Köder wickelt sich ab, setzt Lage- in Drehenergie um (≈24 U/s, Blitzen),
// kehrt am Fadenende um und klettert wieder hoch (Rücksprung ≈8 cm), fällt, dreht andersherum ...
// Mit einem Rutenzupfer im Takt (wie beim Jojo-Spielen) läuft er beliebig weiter.
// Der Haken hängt an einem Drahtbügel, der frei auf den Stiftenden pendelt und nicht mitdreht.
// Lizenz: CC BY-SA 4.0
//
// Koordinaten: Drehachse = z, Scheibe in der xy-Ebene; Teil "disc" liegt mit der Außenseite auf dem Bett.

part = "all";   // "all" | "disc" | "cut"
$fn = 72;

R      = 12;     // Scheibenradius (Ø24)
t      = 5.5;    // Dicke je Scheibe
gap    = 1.0;    // Fadenspalt zwischen den Scheiben
hub_d  = 7.0;    // Nabe (Wickeldurchmesser leer)
pin_d  = 2.1;    // Bohrung für Edelstahlstift Ø2
edge_r = 1.0;    // Kantenrundung außen
w_n    = 8;      // Wolframkugeln Ø4 je Scheibe
w_d    = 4.1;  w_r = 7.5;  w_depth = 4.2;
slot_w = 0.7;    // Fadenschlitz in der Nabe (Faden um den Stift geknotet)

// Eine Scheibe: Außenseite bei z=0, Innenseite bei z=t, Nabenhälfte bis z=t+gap/2
module disc() difference() {
  union() {
    hull() { translate([0,0,edge_r]) rotate_extrude() translate([R-edge_r,0]) circle(r=edge_r,$fn=32);
             translate([0,0,t-0.6]) cylinder(r=R-0.3,h=0.6); }
    translate([0,0,t-0.01]) cylinder(d=hub_d,h=gap/2+0.01);
  }
  translate([0,0,-1]) cylinder(d=pin_d,h=t+gap+2,$fn=24);
  for (i=[0:w_n-1]) rotate([0,0,i*360/w_n+22.5]) translate([w_r,0,-0.01]) cylinder(d=w_d,h=w_depth+0.01,$fn=24);
  // Fadenschlitz: radial von der Nabenmitte nach außen (nur in der Nabenhälfte)
  translate([0,-slot_w/2,t]) cube([hub_d,slot_w,gap]);
}
module assembly() { disc(); translate([0,0,2*t+gap]) mirror([0,0,1]) disc(); }
module pin() translate([0,0,-2.5]) cylinder(d=2,h=2*t+gap+5,$fn=16);
// Drahtbügel (Edelstahl Ø1,2): Ösen um die Stiftenden, U unter der Scheibe, Hakenöse unten
module wire_seg(p,q,d=1.2) hull() { translate(p) sphere(d=d,$fn=12); translate(q) sphere(d=d,$fn=12); }
module stirrup() {
  zt=-1.6; zb=2*t+gap+1.6; yb=-(R+3);
  for (z=[zt,zb]) { translate([0,0,z]) rotate_extrude($fn=24) translate([1.8,0]) circle(d=1.2,$fn=10);
                    wire_seg([0,-1.8,z],[0,yb,z]); }
  wire_seg([0,yb,zt],[0,yb-2,(zt+zb)/2]); wire_seg([0,yb,zb],[0,yb-2,(zt+zb)/2]);
  translate([0,yb-2-2.4,(zt+zb)/2]) rotate([0,90,0]) rotate_extrude($fn=24) translate([2.4,0]) circle(d=1.2,$fn=10);
}
module string() color("Gold") { translate([0,hub_d/2+0.3,t+gap/2]) rotate([-90,0,0]) cylinder(d=0.4,h=30,$fn=8);
                                translate([0,0,t+gap/2]) rotate_extrude() translate([hub_d/2+0.15,0]) circle(d=0.4,$fn=8); }

if (part=="disc") disc();
if (part=="all")  { color("Silver") assembly(); color("DimGray") pin(); color("SlateGray") stirrup(); string(); }
if (part=="cut")  { color("Silver") difference() { assembly(); translate([-50,0,-50]) cube(100); } color("DimGray") pin(); color("SlateGray") stirrup(); string(); }
