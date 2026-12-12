// 053 – Tastfisch
// Crankbait mit Tasthaar-Reflex: Zwei Fühler an der Nase sitzen auf einem drehbaren Fühlerbügel. Berührt ein Fühler
// ein Hindernis (Ast, Stein, Krautkante), dreht der Bügel; eine Schubstange (0,8-Edelstahldraht) überträgt die Drehung
// gekreuzt auf ein Heckruder. Der Köder weicht zur Gegenseite aus – wie ein Fisch, der mit den Barteln tastet.
// Ohne Kontakt stellt die Anströmung das Ruder selbsttätig gerade (Windfahnen-Prinzip), es braucht keine Feder.
// Lizenz: CC BY-SA 4.0
//
// Koordinaten: x = Längsachse (Nase +x), z oben, Teilungsebene y = 0. Linke Körperseite = +y.

part = "all";      // "all" | "cut" | "mech" | "top" | "body_right" | "body_left" | "bar" | "rudder"
turn = 0;          // Darstellung: Fühlerbügel-Drehung in ° (+ = Kontakt am linken Fühler)
$fn = 32;

// ---------- Körper ----------
prof = [[50,4,5,-1],[42,8,9,-0.5],[25,9.5,11,0],[0,9.5,11,0],[-25,8,9,0.5],[-37,6.5,7,1]];
module ell(q) translate([q[0],0,q[3]]) scale([3.2,q[1],q[2]]) sphere(r=1,$fn=40);
module chain() for (i=[0:len(prof)-2]) hull() { ell(prof[i]); ell(prof[i+1]); }
module lip() hull() { translate([42,-7,-8.6]) cube([5,14,2.2]);
  translate([58,0,-17]) rotate([0,35,0]) scale([1,1.8,1]) cylinder(r=5,h=2.2,center=true,$fn=40); }
module body_outer() union() { chain(); lip(); }

// ---------- Fühlerbügel ----------
pv = [39,0];  z_b = 0;  h_b = 3;            // Drehpunkt (senkrechter Stift), Bügel z 0…3
arm = 3.8;  w_ang = 35;  boss = 1.6;          // Armlänge, Fühlerwinkel zur Längsachse, Ansatz
r_rod = 2.0;                                   // Anlenkpunkt der Schubstange (y = +2)
z_rod = 3.6;                                   // Schubstange läuft über dem Bügel
w_len = 30;                                    // Fühler: 0,4–0,5 mm Federstahl oder 0,6 mm Mono
module bar_shape(c=0) {
  hull() { translate([0,0,0]) cylinder(d=5+2*c,h=h_b+2*c);
           for (s=[-1,1]) translate([0,s*arm,0]) cylinder(d=3+2*c,h=h_b+2*c); }
  for (s=[-1,1]) hull() { translate([0,s*arm,0]) cylinder(d=3+2*c,h=h_b+2*c);
     translate([boss*cos(w_ang), s*(arm+boss*sin(w_ang)), 0]) cylinder(d=2.4+2*c,h=h_b+2*c); }
}
module bar() difference() {
  bar_shape();
  translate([0,0,-1]) cylinder(d=1.95,h=h_b+2,$fn=16);                      // Drehstift
  translate([0,r_rod,-1]) cylinder(d=1.0,h=h_b+2,$fn=12);                   // Schubstangen-Ende (90° abgewinkelt)
  for (s=[-1,1]) translate([0,s*arm,h_b]) rotate([0,0,s*w_ang]) rotate([0,90,0])
     translate([0,0,-3]) cylinder(d=0.7,h=10,$fn=8);                         // Rille oben für den Fühler
}
module bar_placed(a) translate([pv[0],pv[1],z_b]) rotate([0,0,a]) children();

// ---------- Heckruder ----------
hg = [-34,0];  z_h = [-2,3];                    // Scharnier (senkrechter Stift), Nabe z -2…3
horn = [2.0, 2.0];                              // Ruderhorn vor dem Scharnier, Loch für die Schubstange
r_t = 1.6;                                      // Ruderdicke
module rudder() difference() {
  union() {
    translate([0,0,z_h[0]]) cylinder(d=4,h=z_h[1]-z_h[0]);
    hull() { translate([0,0,z_h[1]-2]) cylinder(d=3,h=2); translate([horn[0],horn[1],z_h[1]-2]) cylinder(d=2.6,h=2); }
    rotate([90,0,0]) linear_extrude(r_t,center=true)
      polygon([[-1,z_h[0]],[-1,z_h[1]],[-7.5,z_h[1]],[-9.5,11],[-19,11],[-25,6],[-25,z_h[0]]]);
  }
  translate([0,0,-10]) cylinder(d=1.95,h=20,$fn=16);
  translate([horn[0],horn[1],-10]) cylinder(d=1.0,h=20,$fn=12);
}
module rudder_placed(a) translate([hg[0],hg[1],0]) rotate([0,0,a]) children();

// ---------- Draht, Stifte ----------
wires = [ [[55,-3.5],[44,-3.5],[44,-7],[16,-7],[16,-12]], [[-29,1.5],[-29,-8.3]] ];
eyes  = [ [56.5,-3.5], [16,-13.6], [-29,-9.8] ];
pins  = [[30,6.5],[-10,6.5]];  pin_d = 1.95;
module seg(a,b,d) hull() { translate([a[0],0,a[1]]) sphere(d=d,$fn=16); translate([b[0],0,b[1]]) sphere(d=d,$fn=16); }
module loop_xz(cc,ri) translate([cc[0],0,cc[1]]) rotate([90,0,0]) rotate_extrude($fn=24) translate([ri+0.4,0]) circle(d=0.8,$fn=10);
module wire_all() { for (w=wires) for (i=[0:len(w)-2]) seg(w[i],w[i+1],0.8); for (e=eyes) loop_xz(e,0.8); }

// ---------- Auftriebskammer (geschlossen, Hälften verkleben) ----------
module air() intersection() {
  for (i=[1:len(prof)-3]) hull() for (q=[prof[i],prof[i+1]])
    translate([q[0],0,q[3]]) scale([3.2,q[1]-1.8,q[2]-1.8]) sphere(r=1,$fn=40);
  translate([-25,-20,-20]) cube([37,40,21.6]);
}

module body_holes() {
  // Bügelraum: Bügel über ±24° geschwenkt, 0,5 mm Luft
  for (a=[-24:12:12]) hull() { bar_placed(a) translate([0,0,-0.5]) bar_shape(0.5); bar_placed(a+12) translate([0,0,-0.5]) bar_shape(0.5); }
  translate([pv[0],0,-1.8]) cylinder(d=1.95,h=8,$fn=16);                                   // Drehstift
  // Fühlerschlitze in den Flanken
  for (s=[-1,1]) hull() for (a=[-24,24]) bar_placed(a)
     translate([0,s*arm,h_b-1]) rotate([0,0,s*w_ang]) translate([0,-0.9,0]) cube([14,1.8,2]);
  // Schubstangen-Kanal (zur Teilungsebene offen, Stange wird eingelegt)
  hull() for (x=[hg[0]+horn[0], pv[0]], y=[0, r_rod+0.6]) translate([x,y,z_rod]) rotate([0,0,0]) sphere(d=1.4,$fn=12);
  // Ruderraum + Heckschlitz
  translate([hg[0],0,z_h[0]-0.3]) cylinder(r=3.6,h=z_h[1]-z_h[0]+0.6,$fn=40);
  hull() for (a=[-24,24]) rudder_placed(a) translate([-12,-(r_t/2+0.4),z_h[0]-0.3]) cube([12,r_t+0.8,z_h[1]-z_h[0]+0.6]);
  translate([hg[0],0,-4.6]) cylinder(d=1.95,h=11,$fn=16);                                  // Ruderstift
  for (w=wires) for (i=[0:len(w)-2]) seg(w[i],w[i+1],1.0);
  for (q=pins) translate([q[0],0,q[1]]) rotate([90,0,0]) cylinder(d=pin_d,h=40,center=true,$fn=16);
  air();
}
module body() difference() { body_outer(); body_holes(); }
module half(r) intersection() { children(); translate([-100, r ? -50 : 0, -50]) cube([200,50,100]); }

// Schubstange: Drehung a des Bügels -> Stange verschiebt sich um -r_rod*sin(a) -> Ruderwinkel gleich groß
module rod(a) let(dx = -r_rod*sin(a), x1 = pv[0]-r_rod*sin(a), x0 = hg[0]+horn[0]+dx) color("Silver") {
  hull() { translate([x0,r_rod,z_rod]) sphere(d=0.8,$fn=10); translate([x1,r_rod,z_rod]) sphere(d=0.8,$fn=10); }
  for (x=[x0,x1]) translate([x,r_rod,z_h[1]-2.5]) cylinder(d=0.8,h=z_rod-z_h[1]+2.5,$fn=10);
}
module whiskers(a) color("Black") for (s=[-1,1]) bar_placed(a) translate([0,s*arm,h_b]) rotate([0,0,s*w_ang]) rotate([0,90,0]) cylinder(d=0.5,h=w_len+boss,$fn=8);
module inner(a) {
  color("Gold") bar_placed(a) bar();
  whiskers(a);
  color("OrangeRed") rudder_placed(a) rudder();
  rod(a);
  color("DimGray") wire_all();
}
if (part=="body_right") rotate([-90,0,0]) half(true)  body();
if (part=="body_left")  rotate([90,0,0])  half(false) body();
if (part=="bar")        bar();
if (part=="rudder")     translate([0,0,-z_h[0]]) rudder();   // stehend drucken, Nabe senkrecht
if (part=="all")  { color("OliveDrab") body(); inner(turn); }
if (part=="cut")  { color("OliveDrab") half(true) body(); inner(turn); }
if (part=="mech") { color("OliveDrab",0.25) body(); inner(turn); }
if (part=="top")  { color("OliveDrab",0.6) intersection() { body(); translate([-100,-50,-50]) cube([200,100,50+z_b+1.5]); } inner(turn);
                    color("Red") bar_placed(turn) translate([0,arm,h_b]) rotate([0,0,w_ang]) translate([w_len*0.85,2.2,0]) sphere(d=4); }   // Hindernis am linken Fühler
