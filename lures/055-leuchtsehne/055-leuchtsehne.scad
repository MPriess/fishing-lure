// 055 – Leuchtsehne
// Zweiteiliger Swimbait, dessen Gelenk links und rechts von je einer "Sehne" aus Silikon mit mechanolumineszentem
// ZnS:Cu-Leuchtstoff überspannt wird. Jeder Schwanzschlag dehnt die Sehne auf der Außenseite der Biegung um 15–30 %;
// gedehntes ZnS:Cu-Silikon leuchtet grün auf (Mechanolumineszenz) – ohne Batterie, ohne UV-Aufladen.
// Der Köder blitzt also im Takt seines Schwimmens abwechselnd links und rechts.
// Lizenz: CC BY-SA 4.0
//
// Koordinaten: x = Längsachse (Nase +x), z oben, Teilungsebene y = 0, Gelenk bei x = 0.

part = "all";      // "all" | "top" | "front_right" | "front_left" | "tail_right" | "tail_left" | "mold"
turn = 0;          // Darstellung: Schwanzwinkel in °
$fn = 32;

gap = 2;  vang = 22;                  // halber Gelenkspalt in der Mitte, V-Winkel der Stirnflächen
xa = 9.5;  w = 8.5;                   // Sehnenanker (±xa, ±w)
eps0 = 0.08;                          // Vorspannung beim Einbau
bh = 4;  bt = 1.2;  blk = 3;          // Sehne: Höhe, Dicke, Ankerblock
L0 = 2*xa;  Lc = L0/(1+eps0);         // gegossene Ankerabstand

// ---------- Körper ----------
pf = [[46,4,5,-1],[38,8,9,-0.5],[22,10.5,12,0],[6,10,11,0]];
pt = [[-6,10,11,0.3],[-20,8,9,0.5],[-32,4.5,5.5,1]];
module ell(q) translate([q[0],0,q[3]]) scale([3.2,q[1],q[2]]) sphere(r=1,$fn=44);
module chain(p) for (i=[0:len(p)-2]) hull() { ell(p[i]); ell(p[i+1]); }
module lip() hull() { translate([38,-7,-8.6]) cube([5,14,2.2]);
  translate([54,0,-16]) rotate([0,35,0]) scale([1,1.8,1]) cylinder(r=5,h=2.2,center=true,$fn=40); }
module tailfin() hull() { translate([-34,-0.8,-3]) cube([2,1.6,7]);
  for (z=[-7,9]) translate([-45,0,z]) rotate([90,0,0]) cylinder(r=1.3,h=1.6,center=true); }
T = tan(vang);
module vcut_front() translate([0,0,-40]) linear_extrude(80) polygon([[gap,0],[gap+25*T,25],[-60,25],[-60,-25],[gap+25*T,-25]]);
module vcut_tail()  translate([0,0,-40]) linear_extrude(80) polygon([[-gap,0],[-gap-25*T,25],[60,25],[60,-25],[-gap-25*T,-25]]);
module front_outer() difference() { union() { chain(pf); lip(); } vcut_front(); }
module tail_outer()  difference() { union() { chain(pt); tailfin(); } vcut_tail(); }

// ---------- Draht ----------
wf = [[51,-3],[40,-3],[40,-7],[20,-7],[18.6,-12.4]];      // Schnuröse -> Bauchöse
wf2 = [[17.4,-12.4],[16,-7],[8,-7],[8,0],[2.1,0]];        // Bauchöse -> Gelenköse (senkrecht)
wt = [[-2.1,0],[-6,0],[-6,-6],[-20,-6],[-20,-8.8]];       // Gelenköse (waagrecht) -> Bauchöse Schwanz
module seg(a,b,d) hull() { translate([a[0],0,a[1]]) sphere(d=d,$fn=16); translate([b[0],0,b[1]]) sphere(d=d,$fn=16); }
module loop_xz(cc,ri) translate([cc[0],0,cc[1]]) rotate([90,0,0]) rotate_extrude($fn=24) translate([ri+0.4,0]) circle(d=0.8,$fn=10);
module loop_xy(cx,ri)  translate([cx,0,0]) rotate_extrude($fn=24) translate([ri+0.4,0]) circle(d=0.8,$fn=10);
module path(p,d) for (i=[0:len(p)-2]) seg(p[i],p[i+1],d);
module wire_front() { path(wf,0.8); path(wf2,0.8); loop_xz([18,-14],0.8); loop_xz([0.9,0],0.8); }
module wire_tail()  { path(wt,0.8); loop_xy(-0.9,0.8); loop_xz([-20,-10.3],0.8); }

// ---------- Sehnen-Anker ----------
module anchor_hole(x,s) {
  translate([x-(blk+0.4)/2, s*w-(blk+0.4)/2, -bh/2-0.3]) cube([blk+0.4, blk+0.4, 30]);   // Schacht, oben offen
}
module recess(x0,x1,s) translate([min(x0,x1), s>0 ? w+0.1 : -30, -bh/2-0.3]) cube([abs(x1-x0), 30-w-0.1+ (s>0?0:0), bh+0.6]);
pins_f = [[30,7],[14,6]];  pins_t = [[-14,4],[-26,2.5]];  pin_d = 1.95;
module pinholes(P) for (q=P) translate([q[0],0,q[1]]) rotate([90,0,0]) cylinder(d=pin_d,h=40,center=true,$fn=16);

module front_holes() { path(wf,1.0); path(wf2,1.0); translate([1.5,0,0]) rotate([90,0,0]) cylinder(d=4.2,h=1.4,center=true);
  for (s=[-1,1]) { anchor_hole(xa,s); recess(0,xa,s); } pinholes(pins_f); }
module tail_holes()  { path(wt,1.0); translate([-0.9,0,0]) cylinder(r=2.4,h=1.4,center=true);
  for (s=[-1,1]) { anchor_hole(-xa,s); recess(-xa,0,s); } pinholes(pins_t); }
module front() difference() { front_outer(); front_holes(); }
module tail()  difference() { tail_outer();  tail_holes(); }
module half(r) intersection() { children(); translate([-100, r ? -50 : 0, -50]) cube([200,50,100]); }

// ---------- Sehne (Silikon gießen) ----------
module tendon(len=Lc) {     // Mittelpunkte der Ankerblöcke im Abstand len, Band an der Außenseite (y = +)
  for (x=[-len/2,len/2]) translate([x-blk/2,-blk/2,-bh/2]) cube([blk,blk,bh]);
  translate([-len/2,blk/2-bt,-bh/2]) cube([len,bt,bh]);
}
module tendon_placed(th,s) {  // gedehnt zwischen vorderem Anker und gedrehtem hinterem Anker
  A=[xa,s*w];  B=[-xa*cos(th)-s*w*sin(th), -xa*sin(th)+s*w*cos(th)];
  L=norm(A-B); ang=atan2(A[1]-B[1],A[0]-B[0]);
  translate([(A[0]+B[0])/2,(A[1]+B[1])/2,0]) rotate([0,0,ang]) mirror([0,s>0?0:1,0]) tendon(L);
}
// Gießform: zwei Sehnen nebeneinander, liegend (Bandseite unten), oben offen
module mold() difference() {
  translate([-Lc/2-5,-9,0]) cube([Lc+10,18,blk+1.2]);
  for (y=[-4,4]) translate([0,y,blk+1.2+0.01]) rotate([180,0,0]) translate([0,0,0])
    for (x=[-Lc/2,Lc/2]) { translate([x-blk/2,-bh/2,0]) cube([blk,bh,blk]); }
  for (y=[-4,4]) translate([-Lc/2,y-bh/2,blk+1.2-bt]) cube([Lc,bh,bt+0.1]);
}

module tail_placed(th) rotate([0,0,th]) children();
if (part=="front_right") rotate([-90,0,0]) half(true)  front();
if (part=="front_left")  rotate([90,0,0])  half(false) front();
if (part=="tail_right")  rotate([-90,0,0]) half(true)  tail();
if (part=="tail_left")   rotate([90,0,0])  half(false) tail();
if (part=="mold")        mold();
if (part=="all" || part=="top") {
  color("SlateGray") front(); color("SlateGray") tail_placed(turn) tail();
  color("DimGray") { wire_front(); tail_placed(turn) wire_tail(); }
  for (s=[-1,1]) { e = (norm([xa,s*w]-[-xa*cos(turn)-s*w*sin(turn), -xa*sin(turn)+s*w*cos(turn)])/Lc - 1);
    color(e > 0.10 ? "Lime" : "DarkSeaGreen") tendon_placed(turn,s); }
}
