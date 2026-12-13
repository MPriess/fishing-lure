// 072 – Wirbelwedel
// Winter-Barsch-Swimbait mit selbstabgestimmtem Wirbel-Resonanzschwanz: Ein runder Gelenkkragen (Ø 8 mm) am Schwanzansatz
// löst Kármán-Wirbel ab (f_s = St·U/D). Dahinter sitzt die Schwanzflosse frei drehbar auf einem senkrechten Stift – ihre
// einzige Rückstellung ist die Anströmung (Wetterfahne), ihre Eigenfrequenz wächst daher wie f_s proportional zum Tempo.
// Kragen-Ø und Flosse sind so bemessen, dass beide gleich sind: Der Schwanz zittert bei jedem Einholtempo in Resonanz.
// Nur gedruckte Teile (+ Haken, Sprengring). Lizenz: CC BY-SA 4.0
// x = Längsachse (Nase +x), z oben, y quer; Teilungsebene y = 0, Körper waagerecht geteilt bei z = 0.

part = "all";    // all | upper_right | upper_left | lower_right | lower_left | spine | tail_half | pin | eye | a_upper | a_lower | a_spine | a_tail | a_pin | a_eye
th   = 0;        // Darstellung: Schwanzwinkel [°]
$fn  = 40;
// ---------- Kragen, Schwanzgelenk ----------
xt   = -21.0;    // Gelenkachse (senkrecht) x = Kragenmitte
Dk   = 8.0;      // Kragendurchmesser (Wirbelquelle)
zk   = 2.6;      // halbe Höhe des Schwanz-Gelenkauges (im Kragen)
zl   = 5.2;      // Kragen (Laschen) bis z = ±zl
gk   = 0.2;      // Spiel
rpn  = 0.8;      // Stiftbohrung Radius (Stift Ø 1,4)
thmax= 22;       // Bezugswert der Anschlaggeometrie (gemessener Kontaktbeginn ≈ ±18°)
// ---------- Ösen ----------
sp   = 1.5;      // halbe Rückgratdicke
xe   = 2.5;  ze = 13.6;     // Schnuröse oben (über dem Wirkpunkt)
xh   = 5.0;  zh = -12.6;    // Hakenöse am Bauch
// ---------- Hülle ----------
module outl() polygon([[29,0.0],[27.8,3.8],[22,8.2],[12,10.4],[0,10.6],[-9,9.2],[-15,6.6],[-19,5.2],[-19,-5.0],[-15,-6.2],[-7,-8.8],[4,-9.7],[16,-8.4],[23.5,-5.0],[28,-2.2]]);
prof = [[27,3.0,3.6],[21,5.3,8.2],[10,6.4,10.6],[0,6.6,10.6],[-9,5.8,9.2],[-15,4.6,6.6],[-18.4,4.1,5.4]];
module ell(q) translate([q[0],0,0]) scale([2.6,q[1],q[2]]) sphere(r=1,$fn=56);
module pillow() intersection(){ for (i=[0:len(prof)-2]) hull(){ ell(prof[i]); ell(prof[i+1]); }
                                rotate([90,0,0]) translate([0,0,-10]) linear_extrude(20) outl(); }
module collar() for (s=[1,-1]) hull(){ translate([-17.5,-3.6,s>0?zk+gk:-zl]) cube([0.1,7.2,zl-zk-gk]);
                                       translate([xt,0,s>0?zk+gk:-zl]) cylinder(r=Dk/2,h=zl-zk-gk,$fn=64); }   // Laschen = Kragen oben/unten
module dfin2d() hull(){ translate([-2,9.8]) circle(r=0.8); translate([-11,8.2]) circle(r=0.8); translate([-8,12.0]) circle(r=0.6); }
module shell() union(){ pillow(); collar(); rotate([90,0,0]) translate([0,0,-0.7]) linear_extrude(1.4) dfin2d(); }
// ---------- Rückgrat (PETG): Rückenöse – Bauchöse ----------
module spine2d() difference(){
  union(){ hull(){ translate([xe,ze]) circle(r=2.5); translate([xe,4]) circle(r=1.6); }
           hull(){ translate([xe,4]) circle(r=1.6); translate([xh,zh]) circle(r=2.6); }
           translate([0,-4]) square([22,7]); }                                         // Ankerplatte
  translate([xe,ze]) circle(r=1.2); translate([xh,zh]) circle(r=1.2); }
module spine() translate([0,sp,0]) rotate([90,0,0]) linear_extrude(2*sp) spine2d();
// ---------- Schwanz (PETG, 2 Hälften): Gelenkauge im Kragen, Stiel, Flosse ----------
Lf   = 9.0;      // Flossenlänge hinter dem Kragen (kurz + hoch: Eigenfrequenz = Wirbelfrequenz)
Hf   = 10.0;     // halbe Flossenhöhe an der Hinterkante
module fin2d() polygon([[xt-Dk/2+0.6,-2.2],[xt-Dk/2+0.6,2.2],[xt-Dk/2-4,3.0],[xt-Dk/2-Lf,Hf],[xt-Dk/2-Lf+3.2,0],[xt-Dk/2-Lf,-Hf],[xt-Dk/2-4,-3.0]]);
module tail0() difference(){
  union(){ translate([xt,0,-zk]) cylinder(r=Dk/2-0.05,h=2*zk,$fn=64);                  // Gelenkauge = Mittelteil des Kragens
           rotate([90,0,0]) translate([0,0,-0.6]) linear_extrude(1.2) fin2d(); }
  translate([xt,0,-10]) cylinder(r=rpn,h=20,$fn=24);
  translate([xt,0,-zk-1]) linear_extrude(2*zk+2) polygon(concat([[0,0]],[for (a=[-(90+thmax+3):5:(90+thmax+3)]) [(Dk/2+1)*cos(a),(Dk/2+1)*sin(a)]])); // vorderer Sektor frei (Schwenkraum)
}
module tail1() union(){ tail0();                                                       // + Anschlagnase nach vorn
  difference(){ hull(){ translate([xt,0,-1.4]) cylinder(r=1.5,h=2.8,$fn=32); translate([xt+2.2,-0.8,-1.4]) cube([1.6,1.6,2.8]); }
                translate([xt,0,-10]) cylinder(r=rpn,h=20,$fn=24); } }
module stops() for (sg=[1]) translate([xt,0,-1.6]) linear_extrude(3.2) difference(){      // Anschlag-Ringsektor (rechte Hälfte)
  polygon(concat([[0,0]],[for (a=[thmax+22.5:2:90]) [ (Dk/2+gk+0.1)*cos(a), (Dk/2+gk+0.1)*sin(a)]],[[0,Dk/2+gk+0.1]])); circle(r=2.4,$fn=48); }
module tail(a=0) translate([xt,0,0]) rotate([0,0,a]) translate([-xt,0,0]) tail1();
// ---------- Körper ----------
module body_r() union(){ body_r0(); stops(); }
module body_r0() difference(){
  intersection(){ shell(); translate([-50,0,-50]) cube([100,50,100]); }
  translate([xt,0,-zk-gk]) cylinder(r=Dk/2+gk,h=2*(zk+gk),$fn=64);                      // Raum für das Gelenkauge
  translate([xt,0,-10]) cylinder(r=rpn,h=20,$fn=24);
  translate([0,sp+0.12,0]) rotate([90,0,0]) linear_extrude(2*sp+0.24) offset(r=0.12) spine2d();
  translate([22.5,3.6,2.6]) rotate([-90,0,0]) cylinder(r=1.9,h=6);
  translate([16,0,-3]) rotate([90,0,0]) cylinder(r=1.15,h=4.4,center=true,$fn=24);
}
module upper_r() intersection(){ body_r(); translate([-50,0,0]) cube([100,50,50]); }      // PETG
module lower_r() intersection(){ body_r(); translate([-50,0,-50]) cube([100,50,50]); }    // Kupfer-PLA
er = 1.75;
module eye() union(){ cylinder(r=er,h=0.5,$fn=48); intersection(){ translate([0,0,0.5]) scale([1,1,0.4]) sphere(r=er,$fn=48); translate([-er,-er,0.5]) cube([2*er,2*er,er]); } }
module eye_pl() translate([22.5,3.6,2.6]) rotate([-90,0,0]) eye();
module pin() cylinder(r=rpn-0.1,h=2*zl,$fn=24);

if      (part=="upper_right") rotate([90,0,0]) upper_r();
else if (part=="upper_left")  rotate([-90,0,0]) mirror([0,1,0]) upper_r();
else if (part=="lower_right") rotate([90,0,0]) lower_r();
else if (part=="lower_left")  rotate([-90,0,0]) mirror([0,1,0]) lower_r();
else if (part=="spine")       linear_extrude(2*sp) spine2d();
else if (part=="tail_half")   rotate([90,0,0]) intersection(){ tail1(); translate([-50,0,-50]) cube(100); }   // 2× drucken
else if (part=="pin")         translate([0,0,rpn-0.1]) rotate([0,90,0]) pin();
else if (part=="eye")         eye();
else if (part=="a_upper")     upper_r();
else if (part=="a_lower")     lower_r();
else if (part=="a_spine")     spine();
else if (part=="a_tail")      tail(th);
else if (part=="a_pin")       translate([xt,0,-zl]) pin();
else if (part=="a_eye")       eye_pl();
else { color("#7d8f5a") { upper_r(); mirror([0,1,0]) upper_r(); } color("#b87333") { lower_r(); mirror([0,1,0]) lower_r(); }
       color("#ff6a00") spine(); color("#e8d9b0") tail(th); color("#ffcc00") { eye_pl(); mirror([0,1,0]) eye_pl(); } }
