// 074 – Ruderer
// Winter-Barsch-Swimbait mit zitternden Brustflossen: Ein Nasenpropeller (freilaufende Turbine) dreht beim Einholen eine
// gedruckte Welle. Ihr langer Kurbelzapfen (Exzentrizität 1,0 mm) greift in die Gabeln beider Brustflossen-Arme; die
// Flossen schwenken um Längsachsen und schlagen synchron ±17° auf und ab – mit der Propellerdrehzahl (≈ 5–14 Hz bei
// 0,1–0,25 m/s). Körper waagerecht geteilt (PETG oben, Kupfer-PLA unten), Doppel-Rückgrat an der Welle vorbei.
// Nur gedruckte Teile (+ Haken, Sprengring). Lizenz: CC BY-SA 4.0
// x = Längsachse (Nase +x), z oben, y quer; Teilungsebene y = 0 und z = 0.

part = "all";    // all | upper_right | upper_left | lower_right | lower_left | spine | shaft | prop | fin_right | fin_left | pin | eye | a_upper | a_lower | a_spine | a_shaft | a_prop | a_finr | a_finl | a_eye
ph   = 0;        // Darstellung: Kurbelwinkel [°] (0 = Zapfen oben)
$fn  = 40;
// ---------- Welle, Kurbel, Propeller ----------
zs   = 0.0;  rs = 0.9;  gb = 0.2;
ec   = 1.0;      // Exzentrizität
rc   = 0.6;      // Kurbelzapfen-Radius
xw   = -1.7;     // Kurbelwange (vorn)
xpe  = -9.8;     // Zapfenende hinten
xs0  = 32.0;  xn = 28.0;  xp0 = 28.6;  xp1 = 32.6;
Rp   = 9.0;  Pp = 9.0;  nb = 3;
// ---------- Brustflossen ----------
yp   = 3.0;      // Schwenkachsen bei y = ±yp, z = 0
rk   = 1.2;      // Gelenkauge Radius
rpn  = 0.6;      // Stiftbohrung (Stift Ø 1,0)
xf0  = -8.0; xf1 = -4.0;    // Flossenwurzel x-Bereich (beide Flossen gleich)
spn  = 7.0;      // Spannweite außerhalb des Körpers
xfr  = [-3.4,-2.2];         // Gabel rechte Flosse (vorn am Zapfen)
xfl  = [-9.8,-8.6];         // Gabel linke Flosse (hinten am Zapfen)
gk   = 0.12;     // Spiel in den Gabeln
// ---------- Ösen ----------
sp   = 1.5;  xe = 3.0; ze = 13.6; xh = 5.0; zh = -12.6;
// ---------- Hülle ----------
module outl() polygon([[28,0.3],[26.5,4.2],[21,8.4],[12,10.4],[0,10.6],[-9,9.2],[-15,6.6],[-19,5.2],[-19,-5.0],[-15,-6.2],[-7,-8.8],[4,-9.7],[16,-8.4],[23,-5.0],[27,-2.2]]);
prof = [[26,2.8,3.4],[20,5.2,8.4],[10,6.4,10.6],[0,6.6,10.6],[-9,6.2,9.2],[-15,4.6,6.6],[-18.4,4.1,5.4]];
module ell(q) translate([q[0],0,0]) scale([2.6,q[1],q[2]]) sphere(r=1,$fn=56);
module pillow() intersection(){ for (i=[0:len(prof)-2]) hull(){ ell(prof[i]); ell(prof[i+1]); }
                                rotate([90,0,0]) translate([0,0,-10]) linear_extrude(20) outl(); }
module tail2d() polygon([[-17,-2.6],[-17,2.6],[-22,3.2],[-31,9.5],[-28.5,0],[-31,-9.5],[-22,-3.2]]);
module dfin2d() hull(){ translate([-2,9.8]) circle(r=0.8); translate([-11,8.2]) circle(r=0.8); translate([-8,12.0]) circle(r=0.6); }
module shell() union(){ pillow(); rotate([90,0,0]) translate([0,0,-0.7]) linear_extrude(1.4) union(){ dfin2d(); tail2d(); } }
// ---------- Rückgrat: zwei Platten bei y = ±(1,6 … 2,8) ----------
ys0  = 1.6; tsp = 1.2; xx = 4.0;
module spine2d() difference(){
  union(){ hull(){ translate([xe,ze]) circle(r=2.5); translate([xx,2]) circle(r=1.6); }
           hull(){ translate([xx,2]) circle(r=1.6); translate([xx,-2]) circle(r=1.6); }
           hull(){ translate([xx,-2]) circle(r=1.6); translate([xh,zh]) circle(r=2.6); }
           translate([1,-4.5]) square([20,9]); }
  translate([xe,ze]) circle(r=1.2); translate([xh,zh]) circle(r=1.2); }
module spine_r() translate([0,ys0+tsp,0]) rotate([90,0,0]) linear_extrude(tsp) spine2d();
module spine() { spine_r(); mirror([0,1,0]) spine_r(); }
// ---------- Welle mit langem Kurbelzapfen ----------
module shaft(a=0) union(){ translate([xs0,0,zs]) rotate([0,-90,0]) cylinder(r=rs,h=xs0-xw,$fn=32);
  translate([0,0,zs]) rotate([a,0,0]) { hull(){ translate([xw,0,0]) rotate([0,-90,0]) cylinder(r=rs,h=0.5,$fn=32);
                                                 translate([xw,0,ec]) rotate([0,-90,0]) cylinder(r=rc,h=0.5,$fn=32); }
                                         translate([xw-0.4,0,ec]) rotate([0,-90,0]) cylinder(r=rc,h=xw-0.4-xpe,$fn=32); } }
// ---------- Propeller ----------
function bet(r) = atan(Pp/(2*PI*r));
function crd(r) = 6.0 - 2.4*(r-2.2)/(Rp-2.2);
module slab(r) translate([0,r,0]) rotate([0,-bet(r),0]) cube([0.75,0.02,crd(r)],center=true);
module blade(i) rotate([360/nb*i,0,0]) for (k=[0:7]) let(r1=2.2+k*(Rp-2.2)/8, r2=2.2+(k+1)*(Rp-2.2)/8) hull(){ slab(r1); slab(r2); }
module prop() translate([0,0,zs]) difference(){
  union(){ translate([xp1,0,0]) rotate([0,-90,0]) cylinder(r1=2.3,r2=2.7,h=xp1-xp0,$fn=48);
           translate([xp1,0,0]) rotate([0,90,0]) cylinder(r1=2.3,r2=0.5,h=2.4,$fn=48);
           translate([(xp0+xp1)/2,0,0]) for (i=[0:nb-1]) blade(i); }
  translate([xp0-0.1,0,0]) rotate([0,90,0]) cylinder(r=rs+0.08,h=xs0-xp0+0.3,$fn=32); }
// ---------- Brustflosse (rechte; linke = Spiegelbild mit Gabel hinten) ----------
module fin2d(xa,xb) polygon([[xa,yp],[xb,yp],[xb,6.6],[xb-0.9,6.6+spn*0.7],[xb-1.8,6.6+spn],[xa-1.6,6.6+spn*0.9],[xa-2.6,6.6+spn*0.55],[xa-1.2,7.0],[xa,6.6]]);   // Draufsicht: gepfeilte Ruderflosse
module fin0(xg) difference(){
  union(){ translate([max(xg[1],xf1),yp,0]) rotate([0,-90,0]) cylinder(r=rk,h=max(xg[1],xf1)-min(xg[0],xf0),$fn=32);   // Gelenkauge (bis über die Gabel)
           translate([0,0,-0.45]) linear_extrude(0.9) fin2d(xf0,xf1);                                         // Flossenplatte
           translate([xg[0],-ec-rc-gk-0.6,-rc-gk-0.7]) cube([xg[1]-xg[0],2*(ec+rc+gk+0.6),2*(rc+gk+0.7)]); }     // Gabel
  translate([xf1+2,yp,0]) rotate([0,-90,0]) cylinder(r=rpn,h=20,$fn=20);
  translate([xg[0]-1,-ec-rc-gk,-rc-gk]) cube([xg[1]-xg[0]+2,2*(ec+rc+gk),2*(rc+gk)]); }                   // Schlitz (y-Gleitweg)
function fangr(a) = -atan(ec*cos(a)/(yp+ec*sin(a)));                 // Flossenwinkel rechts (Zapfen liegt stets auf der Schlitzachse)
function fangl(a) = -atan(ec*cos(a)/(yp-ec*sin(a)));                 // links (gespiegelt)
module fin_r(a=0) translate([0,yp,0]) rotate([fangr(a),0,0]) translate([0,-yp,0]) fin0(xfr);
module fin_l(a=0) mirror([0,1,0]) translate([0,yp,0]) rotate([fangl(a),0,0]) translate([0,-yp,0]) fin0(xfl);
// ---------- Körper ----------
module body_r() difference(){
  intersection(){ shell(); translate([-50,0,-50]) cube([100,50,100]); }
  translate([xn+1,0,zs]) rotate([0,-90,0]) cylinder(r=rs+gb, h=xn+1+1.3, $fn=32);                         // Lagerbohrung
  translate([-10.5,0,-3.3]) cube([9.4,4.5,6.6]);                                                              // Kurbel- und Flossenraum (geflutet)
  translate([xf0-0.3,0,-2.1]) cube([xf1-xf0+0.6,10,4.2]);                                                     // Flankenschlitz
  translate([-11.6,yp,0]) rotate([0,90,0]) cylinder(r=rpn,h=11.6,$fn=20);                                     // Stiftbohrung rechts
  translate([-11.6,-yp,0]) rotate([0,90,0]) cylinder(r=rpn,h=11.6,$fn=20);                                    // Stiftbohrung links (Ende in dieser Hälfte)
  translate([0,ys0+tsp+0.12,0]) rotate([90,0,0]) linear_extrude(tsp+0.24) offset(r=0.12) spine2d();
  translate([21.5,3.6,2.4]) rotate([-90,0,0]) cylinder(r=1.9,h=6);
}
module upper_r() intersection(){ body_r(); translate([-50,0,0]) cube([100,50,50]); }      // PETG
module lower_r() intersection(){ body_r(); translate([-50,0,-50]) cube([100,50,50]); }    // Kupfer-PLA
er = 1.75;
module eye() union(){ cylinder(r=er,h=0.5,$fn=48); intersection(){ translate([0,0,0.5]) scale([1,1,0.4]) sphere(r=er,$fn=48); translate([-er,-er,0.5]) cube([2*er,2*er,er]); } }
module eye_pl() translate([21.5,3.6,2.4]) rotate([-90,0,0]) eye();
module pin() cylinder(r=rpn-0.08,h=10.8,$fn=20);
module spin(a) translate([0,0,zs]) rotate([a,0,0]) translate([0,0,-zs]) children();

if      (part=="upper_right") rotate([90,0,0]) upper_r();
else if (part=="upper_left")  rotate([-90,0,0]) mirror([0,1,0]) upper_r();
else if (part=="lower_right") rotate([90,0,0]) lower_r();
else if (part=="lower_left")  rotate([-90,0,0]) mirror([0,1,0]) lower_r();
else if (part=="spine")       linear_extrude(tsp) spine2d();                                      // 2× drucken
else if (part=="shaft")       translate([0,0,rs-zs]) shaft(0);
else if (part=="prop")        rotate([0,-90,0]) translate([-xp0,0,-zs]) prop();
else if (part=="fin_right")   rotate([-90,0,0]) translate([0,ec+rc+gk+0.6,0]) fin0(xfr);         // stehend (Platte senkrecht)
else if (part=="fin_left")    rotate([-90,0,0]) translate([0,ec+rc+gk+0.6,0]) fin0(xfl);
else if (part=="pin")         translate([0,0,rpn-0.08]) rotate([0,90,0]) pin();                 // 2×
else if (part=="eye")         eye();
else if (part=="a_upper")     upper_r();
else if (part=="a_lower")     lower_r();
else if (part=="a_spine")     spine();
else if (part=="a_shaft")     shaft(ph);
else if (part=="a_prop")      spin(ph) prop();
else if (part=="a_finr")      fin_r(ph);
else if (part=="a_finl")      fin_l(ph);
else if (part=="a_eye")       eye_pl();
else { color("#7d8f5a") { upper_r(); mirror([0,1,0]) upper_r(); } color("#b87333") { lower_r(); mirror([0,1,0]) lower_r(); }
       color("#ff6a00") spine(); color("#dddddd") shaft(ph); color("#ff8a00") spin(ph) prop();
       color("#ffb000") { fin_r(ph); fin_l(ph); } color("#ffcc00") { eye_pl(); mirror([0,1,0]) eye_pl(); } }
