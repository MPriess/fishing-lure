// 048 – Tiefenknacker
// Vertikaljig mit zwei hydrostatischen Knackkapseln. In jeder Kapsel liegt eine handelsübliche
// Metall-Schnappscheibe (Tastschalter-Dome, Ø12 mm) in einer Luftkammer. Über ihr sitzt ein
// Druckteller unter einer Gummimembran. Der Wasserdruck auf die Membran drückt den Teller auf den
// Scheitel der Scheibe, und bei p = F_Auslöse / A_Teller schnappt sie hörbar durch (Klick).
// Beim Aufsteigen schnappt sie bei etwa der halben Tiefe zurück (zweiter Klick).
// Die Tellerfläche legt also die Knacktiefe fest: Rücken-Kapsel groß -> flach, Bauch-Kapsel klein -> tief.
// Beide Kapseln teilen sich eine 1,6-ml-Luftkammer, damit die Luft kaum gegenhält.
// Lizenz: CC BY-SA 4.0
//
// Koordinaten: x = Längsachse (Nase +x), z oben, Teilungsebene y = 0.

part = "all";   // "all" | "body_right" | "body_left" | "piston_top" | "piston_bot" | "frame_top" | "frame_bot" | "cut"
$fn = 32;

// ---------- Körper (Pilker-Querschnitt: abgerundetes Rechteck) ----------
sec = [[34,2.2,3,1.5],[28,6.5,9,2.5],[16,8,11,2.5],[-6,8,11,2.5],[-20,6.5,9,2.5],[-31,3,4,1.5]];  // x, halbe Breite, halbe Höhe, Rundung
module rbox(s) translate([s[0],0,0]) rotate([0,90,0]) linear_extrude(height=0.01,center=true)
  offset(r=s[3]) square([2*(s[2]-s[3]),2*(s[1]-s[3])],center=true);   // (z,y) nach Drehung
module body_outer() for (i=[0:len(sec)-2]) hull() { rbox(sec[i]); rbox(sec[i+1]); }
zt = 11;   // Rücken- und Bauchfläche (Mittelteil)

// ---------- Knackkapseln ----------
dome_d = 12.0;  dome_h = 0.35;   // Schnappscheibe Ø12, Bauhöhe 0,35
pk_t   = 1.2;   fr_t = 1.2;      // Tellerdicke, Rahmendicke
nub    = [2.0, 0.6];              // Druckzapfen Ø, Höhe
// [x-Mitte, Länge, Breite, Seite(+1 Rücken / -1 Bauch)]
caps = [[5, 20, 8, +1], [2, 12, 6, -1]];
function A_eff(c) = (c[1]-1)*(c[2]-1);          // mm², Membran-Rollrand halb mitgerechnet
module capsule_holes(c) let(s=c[3], zm=s*(zt-fr_t), za=s*(zt-fr_t-0.2-pk_t-nub[1]))
  translate([c[0],0,0]) {
    // Rahmen-Tasche (Membran + Klemmrahmen)
    translate([-(c[1]+3)/2,-(c[2]+3)/2, s>0 ? zm : -zt-1]) cube([c[1]+3,c[2]+3,fr_t+1]);
    // Teller-Bohrung
    translate([-c[1]/2,-c[2]/2, s>0 ? za : zm-0.01]) cube([c[1],c[2],abs(zm-za)+0.02]);
    // Scheibensitz (Rand liegt bei za - s*dome_h) und Freiraum zum Durchschnappen
    translate([0,0, s>0 ? za-dome_h-0.05 : za-0.4+dome_h+0.05]) cylinder(d=dome_d+0.4,h=0.45,$fn=48);
    translate([0,0, s>0 ? za-dome_h-0.9 : za+dome_h]) cylinder(d=8,h=0.9,$fn=40);
    // Luftkanal zur Kammer (y = 2,5, neben dem Draht)
    translate([0,2.5, s>0 ? 5 : -7.5]) cylinder(d=1.6,h=s>0 ? 2.6 : 5.1,$fn=16);
  }
void = [[-10,12],[-4.5,4.5],[-2.5,5.5]];
module void() translate([void[0][0],void[1][0],void[2][0]]) cube([void[0][1]-void[0][0],void[1][1]-void[1][0],void[2][1]-void[2][0]]);

// ---------- Ballast, Draht, Stifte ----------
balls = [[22,0,0,6],[-18,0,0,6]];         // Wolfram Ø6 vorn/hinten
wpath = [[34,0],[27,-4.5],[-25,-4.5],[-30.4,0]];
eye_n = [36.0,0]; eye_t = [-32.4,0];
pins  = [[14,4.5],[-14,4.5],[14,-6.5],[-14,-6.5]]; pin_d = 1.95;
module seg(a,b,d) hull() { translate([a[0],0,a[1]]) sphere(d=d,$fn=16); translate([b[0],0,b[1]]) sphere(d=d,$fn=16); }
module body_holes() {
  for (c=caps) capsule_holes(c);
  void();
  for (b=balls) translate([b[0],b[1],b[2]]) sphere(d=b[3]+0.3,$fn=32);
  for (i=[0:len(wpath)-2]) seg(wpath[i],wpath[i+1],1.0);
  for (q=pins) translate([q[0],0,q[1]]) rotate([90,0,0]) cylinder(d=pin_d,h=40,center=true,$fn=16);
}
module body() difference() { body_outer(); body_holes(); }
module half(r) intersection() { children(); translate([-100, r ? -50 : 0, -50]) cube([200,50,100]); }

// ---------- Kleinteile ----------
module piston(c) union() {                                   // gedruckt: Teller unten, Zapfen oben
  translate([-(c[1]-2)/2,-(c[2]-2)/2,0]) cube([c[1]-2,c[2]-2,pk_t]);
  translate([0,0,pk_t-0.01]) cylinder(d=nub[0],h=nub[1]+0.01,$fn=24);
}
module frame(c) difference() {
  translate([-(c[1]+2.8)/2,-(c[2]+2.8)/2,0]) cube([c[1]+2.8,c[2]+2.8,fr_t]);
  translate([-c[1]/2,-c[2]/2,-1]) cube([c[1],c[2],fr_t+2]);
}
module loop_xz(cc,ri) translate([cc[0],0,cc[1]]) rotate([90,0,0]) rotate_extrude($fn=24) translate([ri+0.4,0]) circle(d=0.8,$fn=10);
module wire_all() { for (i=[0:len(wpath)-2]) seg(wpath[i],wpath[i+1],0.8); loop_xz(eye_n,0.8); loop_xz(eye_t,0.8); }
module dome_vis(c) let(s=c[3], za=s*(zt-fr_t-0.2-pk_t-nub[1]))
  translate([c[0],0,za]) scale([1,1,s]) translate([0,0,-dome_h]) scale([dome_d/2,dome_d/2,dome_h]) difference() { sphere(r=1,$fn=48); translate([0,0,-1]) cube(2,center=true); }
module pistons_placed() for (c=caps) let(s=c[3], zm=s*(zt-fr_t))
  translate([c[0],0,zm - s*0.2]) scale([1,1,-s]) piston(c);
module frames_placed() for (c=caps) let(s=c[3]) translate([c[0],0, s>0 ? zt-fr_t : -zt]) frame(c);

module assembly(cut=false) {
  color("SteelBlue") if (cut) half(false) body(); else body();
  color("Gold") pistons_placed();
  color("Black") frames_placed();
  color("Silver") for (c=caps) dome_vis(c);
  color("DimGray") wire_all();
  if (cut) color("SlateGray") for (b=balls) translate([b[0],b[1],b[2]]) sphere(d=b[3]);
}

if (part=="body_right") rotate([-90,0,0]) half(true)  body();
if (part=="body_left")  rotate([90,0,0])  half(false) body();
if (part=="piston_top") piston(caps[0]);
if (part=="piston_bot") piston(caps[1]);
if (part=="frame_top")  frame(caps[0]);
if (part=="frame_bot")  frame(caps[1]);
if (part=="all")  assembly(false);
if (part=="cut")  assembly(true);
echo(str("A_eff Rücken = ", A_eff(caps[0]), " mm², Bauch = ", A_eff(caps[1]), " mm²"));
