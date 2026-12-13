// 071 – Kurbler
// Winter-Barsch-Swimbait mit zwangsgetriebenem Zitterschwanz: Ein Nasenpropeller (freilaufende Turbine) dreht beim
// Einholen eine durchgehende gedruckte Welle. Hinten sitzt auf der Welle ein Exzenter (0,6 mm), der über eine
// Kurbelschleife die gelenkig gelagerte Schwanzflosse um ±13° hin und her treibt – mit der Propellerdrehzahl
// (≈ 5–12 Hz bei 0,1–0,25 m/s). Körper waagerecht geteilt: PETG oben, Kupfer-PLA unten – rollstabil gegen das
// Propeller-Gegenmoment. Nur gedruckte Teile (+ Haken, Sprengring). Lizenz: CC BY-SA 4.0
// x = Längsachse (Nase +x), z oben, y quer; Teilungsebene y = 0.

part = "all";    // all | upper_right | upper_left | lower_right | lower_left | spine | shaft | prop | tail_half | pin | eye | a_upper | a_lower | a_spine | a_shaft | a_prop | a_tail | a_pin | a_eye
ph   = 0;        // Darstellung: Kurbelwinkel [°] (0 = Exzenter oben)
$fn  = 40;
// ---------- Welle, Exzenter, Propeller ----------
zs   = 0.0;      // Wellenhöhe
rs   = 0.9;      // Wellenradius (Ø 1,8)
gb   = 0.2;      // Lagerspiel radial
ec   = 0.6;      // Exzentrizität
rc   = 0.75;     // Exzenterradius
xc0  = -20.2; xc1 = -18.8;  // Kurbelzapfen x-Bereich (in der Schleife)
xs1  = -20.2;    // hinteres Wellenende
xs0  = 32.0;     // vorderes Wellenende (in der Propellernabe)
xn   = 28.0;     // Nasenspitze
xp0  = 28.6; xp1 = 32.6;    // Propellernabe x-Bereich
Rp   = 8.5;      // Propellerradius
Pp   = 9.0;      // Steigung [mm/U]
nb   = 3;        // Flügelzahl
// ---------- Schwanzgelenk ----------
xt   = -22.4;    // Gelenkachse (senkrecht) x
rk   = 2.1;      // Gelenkauge Radius
rpn  = 0.8;      // Stiftbohrung Radius (Stift Ø 1,4)
zk   = 2.4;      // halbe Höhe des Schwanz-Gelenkauges
zl   = 4.6;      // Lagerlaschen bis z = ±zl
gk   = 0.25;     // Spiel
// ---------- Ösen ----------
sp   = 1.5;
xe   = 3.0;  ze = 13.6;     // Schnuröse oben (über dem Wirkpunkt)
xh   = 5.0;  zh = -12.6;    // Hakenöse am Bauch
// ---------- Hülle ----------
module outl() polygon([[28,0.3],[26.5,4.2],[21,8.4],[12,10.4],[0,10.6],[-10,9.0],[-17,6.2],[-21.2,4.8],[-21.2,-4.6],[-17,-5.8],[-8,-8.8],[4,-9.7],[16,-8.4],[23,-5.0],[27,-2.2]]);
prof = [[26,2.8,3.4],[20,5.2,8.4],[10,6.4,10.6],[0,6.6,10.6],[-10,5.8,9.2],[-17,4.4,6.4],[-20.6,3.7,5.0]];
module ell(q) translate([q[0],0,0]) scale([2.6,q[1],q[2]]) sphere(r=1,$fn=56);
module pillow() intersection(){ for (i=[0:len(prof)-2]) hull(){ ell(prof[i]); ell(prof[i+1]); }
                                rotate([90,0,0]) translate([0,0,-10]) linear_extrude(20) outl(); }
module lugs() for (s=[1,-1]) hull(){ translate([-20.0,-3.2,s>0?zk+gk:-zl]) cube([0.1,6.4,zl-zk-gk]);
                                     translate([xt,0,s>0?zk+gk:-zl]) cylinder(r=rk+0.3,h=zl-zk-gk,$fn=40); }
module dfin2d() hull(){ translate([-2,9.8]) circle(r=0.8); translate([-12,8.0]) circle(r=0.8); translate([-9,11.8]) circle(r=0.6); }
module shell() union(){ pillow(); lugs(); rotate([90,0,0]) translate([0,0,-0.7]) linear_extrude(1.4) dfin2d(); }
// ---------- Rückgrat (PETG): Rückenöse – Bauchöse, Bohrung für die Welle ----------
ys0  = 1.6; tsp = 1.2;       // Rückgrat: zwei Platten bei y = ±(1,6 … 2,8) – links und rechts an der Welle vorbei
module spine2d() difference(){
  union(){ hull(){ translate([xe,ze]) circle(r=2.5); translate([xx,2]) circle(r=1.6); }
           hull(){ translate([xx,2]) circle(r=1.6); translate([xx,-2]) circle(r=1.6); }
           hull(){ translate([xx,-2]) circle(r=1.6); translate([xh,zh]) circle(r=2.6); }
           translate([1,-4.5]) square([20,9]); }                                      // Ankerplatte
  translate([xe,ze]) circle(r=1.2); translate([xh,zh]) circle(r=1.2); }
xx   = 4.0;
module spine_r() translate([0,ys0+tsp,0]) rotate([90,0,0]) linear_extrude(tsp) spine2d();
module spine() { spine_r(); mirror([0,1,0]) spine_r(); }
// ---------- Welle mit Exzenter ----------
xw   = -17.6;    // Kurbelwange (vor der Schleife) x-Ende vorn
rbk  = 0.8;      // Kugelkopf des Kurbelzapfens (kippunempfindlicher Kontakt in der Schleife)
xbk  = -19.4;    // Kugelkopf x (in der Kurbelschleife)
module cam(a, x0=xc0, x1=xc1) translate([0,0,zs]) rotate([a,0,0]) translate([x1,0,ec]) rotate([0,-90,0]) cylinder(r=rc,h=x1-x0,$fn=32);
module shaft(a=0) union(){ translate([xs0,0,zs]) rotate([0,-90,0]) cylinder(r=rs,h=xs0-xw,$fn=32);
                           hull(){ translate([xw,0,zs]) rotate([0,-90,0]) cylinder(r=rs,h=0.5,$fn=32); cam(a, xw-0.5, xw); }  // Kurbelwange
                           translate([0,0,zs]) rotate([a,0,0]) translate([0,0,ec]) { translate([xw-0.4,0,0]) rotate([0,-90,0]) cylinder(r=0.45,h=xw-0.4-xbk,$fn=24);
                                                                                     translate([xbk,0,0]) sphere(r=rbk,$fn=32); } }   // Hals + Kugelkopf
// ---------- Propeller (Turbine) an der Nase ----------
function bet(r) = atan(Pp/(2*PI*r));
function crd(r) = 6.0 - 2.4*(r-2.2)/(Rp-2.2);
module slab(r) translate([0,r,0]) rotate([0,-bet(r),0]) cube([0.75,0.02,crd(r)],center=true);
module blade(i) rotate([360/nb*i,0,0]) for (k=[0:7]) let(r1=2.2+k*(Rp-2.2)/8, r2=2.2+(k+1)*(Rp-2.2)/8) hull(){ slab(r1); slab(r2); }
module prop() translate([0,0,zs]) difference(){
  union(){ translate([xp1,0,0]) rotate([0,-90,0]) cylinder(r1=2.3,r2=2.7,h=xp1-xp0,$fn=48);
           translate([xp1,0,0]) rotate([0,90,0]) cylinder(r1=2.3,r2=0.5,h=2.4,$fn=48);
           translate([(xp0+xp1)/2,0,0]) for (i=[0:nb-1]) blade(i); }
  translate([xp0-0.1,0,0]) rotate([0,90,0]) cylinder(r=rs+0.08,h=xs0-xp0+0.3,$fn=32); }
// ---------- Schwanz (PETG, 2 Hälften): Gelenkauge, Kurbelschleife, Stiel, Gabelflosse ----------
module tail2d() polygon([[-23.6,-2.0],[-23.6,2.0],[-27,2.6],[-36.5,9.5],[-33.5,2.5],[-31.5,0],[-33.5,-2.5],[-36,-8.5],[-27,-2.6]]);
gy   = 0.12;     // Seitenspiel in der Kurbelschleife
module yoke() difference(){ translate([-20.85,-rbk-gy-0.9,-ec-rbk-gk-0.9]) cube([2.0,2*(rbk+gy+0.9),2*(ec+rbk+gk+0.9)]);
                            translate([-20.35,-rbk-gy,-ec-rbk-gk]) cube([3,2*(rbk+gy),2*(ec+rbk+gk)]); }     // Kurbelschleife (Tunnel)
module tail0() difference(){
  union(){ translate([xt,0,-zk]) cylinder(r=rk,h=2*zk,$fn=40);
           hull(){ translate([xt,0,-1.6]) cylinder(r=1.4,h=3.2); translate([-20.85,-1.2,-1.6]) cube([0.6,2.4,3.2]); }  // Arm zur Schleife
           yoke();
           rotate([90,0,0]) translate([0,0,-0.6]) linear_extrude(1.2) tail2d();
           hull(){ translate([xt,0,-1.8]) cylinder(r=1.2,h=3.6); translate([-25,0,-1.8]) cylinder(r=1.0,h=3.6); } }
  translate([xt,0,-10]) cylinder(r=rpn,h=20,$fn=24); }
function tha(a) = asin(ec*sin(a) / (xbk - xt));                                        // Schwanzwinkel aus Kurbelwinkel
module tail(a=0) translate([xt,0,0]) rotate([0,0,-tha(a)]) translate([-xt,0,0]) translate([0,0,ec*cos(a)-ec*cos(a)]) tail0();
// ---------- Körper (Kupfer-PLA) ----------
module body_r() difference(){   // ganze rechte Hälfte (wird bei z = 0 waagerecht geteilt)
  intersection(){ shell(); translate([-50,0,-50]) cube([100,50,100]); }
  translate([xn+1,0,zs]) rotate([0,-90,0]) cylinder(r=rs+gb, h=xn+1+18.0, $fn=32);              // Lagerbohrung (Nase bis Kurbelraum)
  translate([-21.25,0,-ec-rc-gk-1.5]) cube([4.45,4.2,2*(ec+rc+gk+1.5)]);                       // Kurbelraum (geflutet)
  translate([-26,0,-zk-gk]) cube([6,5,2*(zk+gk)]);                                              // Spalt Schwanzgelenk
  translate([xt,0,-10]) cylinder(r=rpn,h=20,$fn=24);                                            // Stiftbohrung
  translate([0,ys0+tsp+0.12,0]) rotate([90,0,0]) linear_extrude(tsp+0.24) offset(r=0.12) spine2d();
  translate([21.5,3.6,2.4]) rotate([-90,0,0]) cylinder(r=1.9,h=6);                             // Augenmulde
  for (q=[[18,-3]]) translate([q[0],0,q[1]]) rotate([90,0,0]) cylinder(r=1.15,h=4.4,center=true,$fn=24);
}
module upper_r() intersection(){ body_r(); translate([-50,0,0]) cube([100,50,50]); }      // PETG
module lower_r() intersection(){ body_r(); translate([-50,0,-50]) cube([100,50,50]); }    // Kupfer-PLA
er = 1.75;
module eye() union(){ cylinder(r=er,h=0.5,$fn=48); intersection(){ translate([0,0,0.5]) scale([1,1,0.4]) sphere(r=er,$fn=48); translate([-er,-er,0.5]) cube([2*er,2*er,er]); } }
module eye_pl() translate([21.5,3.6,2.4]) rotate([-90,0,0]) eye();
module pin() cylinder(r=rpn-0.1,h=2*zl,$fn=24);
module spin(a) translate([0,0,zs]) rotate([a,0,0]) translate([0,0,-zs]) children();

if      (part=="upper_right") rotate([90,0,0]) upper_r();
else if (part=="upper_left")  rotate([-90,0,0]) mirror([0,1,0]) upper_r();
else if (part=="lower_right") rotate([90,0,0]) lower_r();
else if (part=="lower_left")  rotate([-90,0,0]) mirror([0,1,0]) lower_r();
else if (part=="spine")      linear_extrude(tsp) spine2d();       // 2× drucken
else if (part=="shaft")      translate([0,0,rs-zs]) shaft(0);                       // liegend, Kugelkopf oben
else if (part=="prop")       rotate([0,-90,0]) translate([-xp0,0,-zs]) prop();       // Nabe stehend, Stützen unter den Blättern
else if (part=="tail_half")  rotate([90,0,0]) intersection(){ tail0(); translate([-50,0,-50]) cube(100); }   // 2× drucken
else if (part=="pin")        translate([0,0,rpn-0.1]) rotate([0,90,0]) pin();
else if (part=="eye")        eye();
else if (part=="a_upper")    upper_r();
else if (part=="a_lower")    lower_r();
else if (part=="a_spine")    spine();
else if (part=="a_shaft")    shaft(ph);
else if (part=="a_prop")     spin(ph) prop();
else if (part=="a_tail")     tail(ph);
else if (part=="a_pin")      translate([xt,0,-zl]) pin();
else if (part=="a_eye")      eye_pl();
else { color("#7d8f5a") { upper_r(); mirror([0,1,0]) upper_r(); } color("#b87333") { lower_r(); mirror([0,1,0]) lower_r(); } color("#ff6a00") spine();
       color("#dddddd") shaft(ph); color("#ff8a00") spin(ph) prop(); color("#e8d9b0") tail(ph);
       color("#ffcc00") { eye_pl(); mirror([0,1,0]) eye_pl(); } }
