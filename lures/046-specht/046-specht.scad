// 046 – Specht
// Ein kleiner Fisch "pickt" sich an der straffen Hauptschnur abwärts – nach dem Prinzip des
// Klopfspecht-Spielzeugs: Eine Hülse (Edelstahlröhrchen, Spiel zur Schnur) trägt über eine
// Federstahl-Spiralfeder den Körper. Schwingt der Körper, verkantet die Hülse abwechselnd
// (hält) und gibt frei (gleitet ein Stück). Beim Verkanten wird Fallenergie in neue Schwingung
// gepumpt – ein selbsterregter Grenzzyklus. Die Kinnöse aus Stahldraht schlägt dabei hörbar
// gegen die Hülse. Montage: Schnur durch die Hülse, darunter Stopperperle + Wirbel + Grundgewicht.
// Lizenz: CC BY-SA 4.0
//
// Koordinaten: x = Körperachse (vom Drehpunkt weg), z oben, Schnur = senkrechte Achse der Hülse.
// Teilungsebene des Körpers y = 0.

part = "all";   // "all" | "sleeve" | "body_right" | "body_left" | "cut"
$fn = 32;

// ---------- Auslegung (s. specht_sim.py) ----------
line_d   = 0.30;    // Hauptschnur (Mono 0,25–0,35)
tube_od  = 1.5;     // Edelstahl-/Messingröhrchen 1,5 x 0,25 -> innen 1,0
tube_id  = 1.0;
tube_len = 6.5;     // Führungslänge -> Kippspiel phi_c = atan((id-d)/len)
phi_c    = atan((tube_id-line_d)/tube_len);   // ≈ 6,1°
theta_s  = -8.7;    // Federvorwinkel (Körper unbelastet um 8,7° Schwanz-tief)
spring_d = 0.5;     // Federstahl
spring_D = 3.0;     // mittlerer Windungsdurchmesser
spring_n = 4;       // Windungen
coil_len = 2.5;
gap      = 0.5;     // Spalt Hülse–Feder bzw. Feder–Nase
leg_hole = 1.0;

// ---------- Hülse ----------
sl_x = [-2.5, 5.0];  sl_y = 2.8;  sl_z = [-9.0, 3.5];
tether = [2.9, -3.5];          // Loch für Sicherungsschlaufe (Geflecht), quer (y)
module sleeve() difference() {
  hull() for (x=[sl_x[0]+1,sl_x[1]-1], y=[-sl_y+1,sl_y-1], z=[sl_z[0]+1,sl_z[1]-1])
    translate([x,y,z]) sphere(r=1,$fn=16);
  translate([0,0,sl_z[1]-tube_len]) cylinder(d=tube_od+0.05,h=tube_len+1,$fn=24);         // Röhrchen
  translate([0,0,sl_z[0]-1]) cylinder(d=1.8,h=sl_z[1]-tube_len-sl_z[0]+1.01,$fn=24);     // Schnurkanal (frei)
  translate([sl_x[1],0,0]) rotate([0,-theta_s,0]) rotate([0,-90,0]) cylinder(d=leg_hole,h=3.2,$fn=16); // Federbein
  translate([tether[0],0,tether[1]]) rotate([90,0,0]) cylinder(d=1.6,h=10,center=true,$fn=20);
}

// Drehpunkt P = Federmitte (Hülsen-Koordinaten)
Lc  = gap + coil_len/2;
P   = [sl_x[1] + Lc*cos(theta_s), 0, Lc*sin(theta_s)];

// ---------- Körper (eigene Koordinaten: Ursprung in P, Achse +x) ----------
nose = coil_len/2 + gap;       // 1,75
prof = [[nose,2.4,3.2,0],[4,3.6,4.4,0],[9,4.5,5.2,0],[15,4.7,5.6,0],[22,4.3,5.3,0],[28,3.1,3.9,0],[33.5,1.3,1.8,0]];
balls = [[12,0.6,6],[18.5,0.6,6]];        // Wolfram Ø6
chin  = [1.67,-7.0];                       // Mitte Kinnöse (innen Ø1,6) – Vorderkante = Klopfpunkt (Spalt in Ruhe ≈0,4 mm, nachbiegbar)
belly = [21,-7.1];                         // Mitte Bauchöse (Sprengring + Einzelhaken)
wire_d = 1.0;                               // Kanal für 0,8 mm Edelstahldraht
wpath = [[chin[0]+1.6,chin[1]],[5,-7.0],[9,-3.4],[21,-3.4],[21,belly[1]+1.6]];
pins  = [[25.5,0.6],[6.5,1.2]]; pin_d = 1.95;
module ell(q,k=0) translate([q[0],0,q[3]]) scale([3.2,max(q[1]-k,0.1),max(q[2]-k,0.1)]) sphere(r=1,$fn=36);
module chain(k=0) for (i=[0:len(prof)-2]) hull() { ell(prof[i],k); ell(prof[i+1],k); }
module seg(a,b,d) hull() { translate([a[0],0,a[1]]) sphere(d=d,$fn=16); translate([b[0],0,b[1]]) sphere(d=d,$fn=16); }
module fin() hull() { translate([31,-0.5,-1.6]) cube([1,1,3.2]);
  translate([38.5,-0.5,3.6]) rotate([90,0,0]) cylinder(r=1,h=1,center=true);
  translate([38.5,-0.5,-3.6]) rotate([90,0,0]) cylinder(r=1,h=1,center=true); }
module body_outer() intersection() { union() { chain(); difference() { fin(); translate([40.3,-2,0]) scale([1,1,1.2]) rotate([90,0,0]) cylinder(r=2.4,h=4,center=true); } }
  translate([nose,-50,-50]) cube([100,100,100]); }
module body_holes() {
  translate([nose-1,0,0]) rotate([0,90,0]) cylinder(d=leg_hole,h=4.5,$fn=16);           // Federbein
  for (b=balls) translate([b[0],0,b[1]]) sphere(d=b[2]+0.3,$fn=32);
  for (i=[1:len(wpath)-2]) seg(wpath[i],wpath[i+1],wire_d);
  for (q=pins) translate([q[0],0,q[1]]) rotate([90,0,0]) cylinder(d=pin_d,h=40,center=true,$fn=16);
}
module body() difference() { body_outer(); body_holes(); }
module half(r) intersection() { children(); translate([-100, r ? -50 : 0, -50]) cube([200,50,100]); }

// ---------- Draht, Feder (nur Darstellung) ----------
module loop_xz(cc,ri) translate([cc[0],0,cc[1]]) rotate([90,0,0]) rotate_extrude($fn=24) translate([ri+0.4,0]) circle(d=0.8,$fn=10);
module wire_all() { for (i=[0:len(wpath)-2]) seg(wpath[i],wpath[i+1],0.8); loop_xz(chin,0.8); loop_xz(belly,0.8); }
module coil() for (i=[0:spring_n*12-1]) hull() for (k=[i,i+1])
  translate([-coil_len/2+k*coil_len/(spring_n*12), (spring_D/2)*cos(k*30), (spring_D/2)*sin(k*30)]) sphere(d=spring_d,$fn=8);

rel_draw = -11.3;   // Ruhelage oben (Hülse oben verkantet)
module body_placed() translate(P) rotate([0,-rel_draw,0]) children();
module assembly(cut=false) {
  color("LightSteelBlue") translate([0,0,-40]) cylinder(d=line_d,h=70,$fn=8);
  color("Silver") translate([0,0,sl_z[1]-tube_len]) difference() { cylinder(d=tube_od,h=tube_len); translate([0,0,-1]) cylinder(d=tube_id,h=tube_len+2); }
  color("Goldenrod") if (cut) half(false) sleeve(); else sleeve();
  color("DimGray") translate(P) rotate([0,-theta_s,0]) coil();
  body_placed() { color("SeaGreen") if (cut) half(false) body(); else body(); color("DimGray") wire_all();
    if (cut) for (b=balls) color("SlateGray") translate([b[0],0,b[1]]) sphere(d=b[2]); }
}

if (part=="sleeve")     sleeve();                                  // stehend drucken (z oben)
if (part=="body_right") rotate([-90,0,0]) half(true)  body();
if (part=="body_left")  rotate([90,0,0])  half(false) body();
if (part=="all")  assembly(false);
if (part=="cut")  assembly(true);
