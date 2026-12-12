// 052 – Tiefenchamäleon
// Tieftauchender Crankbait, der seine Kopffarbe mit der Tiefe wechselt. Eine 5-ml-Spritze mit verschlossener Spitze
// ist eine Luftfeder: Der Wasserdruck schiebt den Stopfen hinein (Boyle), die Kolbenstange schiebt einen Farbschieber
// hinter den Kiemenfenstern nach hinten. Oben im Licht zeigen die Fenster die natürliche Zone A (z. B. Rot/Orange),
// ab der Umschlagtiefe die Signalzone B (Chartreuse/Weiß, fluoreszierend) – dort, wo Rot im Wasser längst verschwunden ist.
// Beim Aufsteigen wandert der Schieber zurück. Die Umschlagtiefe stellt man über die Luftsäule L0 ein.
// Lizenz: CC BY-SA 4.0
//
// Koordinaten: x = Längsachse (Nase +x), z oben, Teilungsebene y = 0.

part = "all";   // "all" | "cut" | "body_right" | "body_left" | "slider"
depth_shift = 0;   // Darstellung: Schieberweg (0 = Oberfläche, 8 = tief)
$fn = 32;

// ---------- Körper ----------
prof = [[50,4,5,-1],[42,9,10,-0.5],[25,11,12,0],[0,11,12,0],[-25,9.5,10,0.5],[-40,5,6,1]];
module ell(q) translate([q[0],0,q[3]]) scale([3.2,q[1],q[2]]) sphere(r=1,$fn=40);
module chain() for (i=[0:len(prof)-2]) hull() { ell(prof[i]); ell(prof[i+1]); }
module tailfin() hull() { translate([-42,-0.7,-3]) cube([2,1.4,6]);
  for (z=[-7,7]) translate([-52,0,z+1]) rotate([90,0,0]) cylinder(r=1.3,h=1.4,center=true); }
module lip() hull() { translate([44,-9,-7.2]) cube([4,18,2.2]);
  translate([60,0,-17]) rotate([0,35,0]) scale([1,1.9,1]) cylinder(r=5,h=2.2,center=true,$fn=40); }
module body_outer() union() { chain(); tailfin(); lip(); }

// ---------- Luftfeder (5-ml-Spritze) ----------
bar_od = 13.8;  bar_id = 12.06;
xb = [-28, 12];                  // Zylinder: geschlossenes Ende (Spitze) … offenes Ende
luer = [-37, -28];               // Luer-Spitze mit Verschlusskappe (Ø ≤ 7)
L0 = 24;                         // Luftsäule an der Oberfläche (Umschlag voll bei ≈ 2,8 m)
stop_l = 6;                      // Gummistopfen

// ---------- Farbschieber ----------
ch = [14, 40];  ch_y = 6.2;  ch_z = 5.4;     // Schieberkammer (geflutet)
sl_l = 15;  sl_y = 5.8;  sl_z = 5.0;         // Schieber: Zone A 5 mm (hinten), Zone B 11 mm (vorn)
zoneA = 5;
x_sl = ch[1]-sl_l;                            // Ruhelage (Hinterkante) = 25
win = [x_sl, x_sl+zoneA];  win_z = 4.0;       // Kiemenfenster beidseitig
module slider() difference() {
  translate([0,-sl_y,-sl_z]) cube([sl_l, 2*sl_y, 2*sl_z]);
  translate([zoneA, -sl_y-1, -sl_z-1]) cube([0.6, 0.6+1, 2*sl_z+2]);          // Kerbe = Farbgrenze (zum Bemalen)
  translate([zoneA, sl_y-0.6, -sl_z-1]) cube([0.6, 1, 2*sl_z+2]);
  translate([-0.01,0,0]) rotate([0,90,0]) cylinder(d=5.0, h=6, $fn=4);         // Sitz der Kreuz-Kolbenstange
  for (z=[-2.5,2.5]) translate([-1,0,z]) rotate([0,90,0]) cylinder(d=1.6, h=sl_l+2, $fn=12);   // Spülkanäle
}

// ---------- Draht, Stifte ----------
wires = [ [[55,-2],[44,-2],[44,-7],[16,-7],[16,-12]], [[-38.5,2.5],[-38.5,-5.3]] ];
eyes  = [ [56.5,-2], [16,-13.6], [-38.5,-6.8] ];
pins  = [[30,8.5],[-5,8.8]];  pin_d = 1.95;
module seg(a,b,d) hull() { translate([a[0],0,a[1]]) sphere(d=d,$fn=16); translate([b[0],0,b[1]]) sphere(d=d,$fn=16); }
module loop_xz(cc,ri) translate([cc[0],0,cc[1]]) rotate([90,0,0]) rotate_extrude($fn=24) translate([ri+0.4,0]) circle(d=0.8,$fn=10);
module wire_all() { for (w=wires) for (i=[0:len(w)-2]) seg(w[i],w[i+1],0.8); for (e=eyes) loop_xz(e,0.8); }

module body_holes() {
  translate([xb[0],0,0]) rotate([0,90,0]) cylinder(d=bar_od+0.3, h=xb[1]-xb[0]+0.5, $fn=48);
  translate([luer[0],0,0]) rotate([0,90,0]) cylinder(d=7.4, h=luer[1]-luer[0]+0.1, $fn=32);
  translate([ch[0]-2.5, -ch_y, -ch_z]) cube([ch[1]-ch[0]+2.5, 2*ch_y, 2*ch_z]);
  for (s=[-1,1]) translate([win[0], s>0 ? 0 : -30, -win_z]) cube([win[1]-win[0], 30, 2*win_z]);   // Fenster
  translate([33,0,0]) cylinder(d=3, h=20);                                                       // Entlüftung oben
  for (w=wires) for (i=[0:len(w)-2]) seg(w[i],w[i+1],1.0);
  for (q=pins) translate([q[0],0,q[1]]) rotate([90,0,0]) cylinder(d=pin_d,h=40,center=true,$fn=16);
}
module body() difference() { body_outer(); body_holes(); }
module half(r) intersection() { children(); translate([-100, r ? -50 : 0, -50]) cube([200,50,100]); }

module inner(cut=false) {
  d = depth_shift;
  color("WhiteSmoke", 0.5) translate([xb[0],0,0]) rotate([0,90,0]) difference() { cylinder(d=bar_od, h=xb[1]-xb[0]); translate([0,0,1]) cylinder(d=bar_id, h=60); }
  color("WhiteSmoke", 0.5) translate([luer[0],0,0]) rotate([0,90,0]) cylinder(d=6.5, h=luer[1]-luer[0]);
  let(xs = xb[0]+1+L0 - d) {
    color("DimGray") translate([xs,0,0]) rotate([0,90,0]) cylinder(d=bar_id, h=stop_l);
    color("LightGray") translate([xs+stop_l,0,0]) rotate([0,90,0]) cylinder(d=3.5, h=x_sl-d-xs-stop_l+3, $fn=4);
  }
  translate([x_sl-d,0,0]) { color("OrangeRed") intersection() { slider(); translate([-1,-10,-10]) cube([zoneA+1,20,20]); }
                            color("GreenYellow") intersection() { slider(); translate([zoneA,-10,-10]) cube([30,20,20]); } }
  color("DimGray") wire_all();
}
if (part=="body_right") rotate([-90,0,0]) half(true)  body();
if (part=="body_left")  rotate([90,0,0])  half(false) body();
if (part=="slider")     rotate([0,-90,0]) slider();
if (part=="all")  { color("SteelBlue") body(); inner(); }
if (part=="cut")  { color("SteelBlue") half(false) body(); inner(true); }
