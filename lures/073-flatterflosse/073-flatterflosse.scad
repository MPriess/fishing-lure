// 073 – Flatterflosse
// Winter-Barsch-Swimbait mit federlosem Zwei-Glied-Flatterschwanz: Stiel und Fächerflosse hängen als Kette an zwei
// senkrechten Gelenkstiften, ohne Federn. Die Anströmung ist eine Folgekraft auf beide Glieder – wie bei Zieglers
// Doppelpendel wird die Kette dadurch flatterinstabil. Ein Kupfersaum an der Flossenhinterkante, also Masse weit HINTER
// der Flossenachse (das Gegenteil des Massenausgleichs im Flugzeugbau), verstärkt die Anfachung ≈ 2,4-fach.
// Der Schwanz flattert bei jedem Tempo, f ∝ U.
// Nur gedruckte Teile (+ Haken, Sprengring). Lizenz: CC BY-SA 4.0
// x = Längsachse (Nase +x), z oben, y quer; Teilungsebene y = 0, Körper waagerecht geteilt bei z = 0.

part = "all";    // all | upper_right | upper_left | lower_right | lower_left | spine | stalk | fin_half | rim | pin1 | pin2 | eye | a_upper | a_lower | a_spine | a_stalk | a_fin | a_rim | a_eye
t1   = 0;        // Darstellung: Stielwinkel [°]
t2   = 0;        // Darstellung: Flossenwinkel relativ zum Stiel [°]
$fn  = 40;
// ---------- Gelenkkette ----------
x1   = -20.0;    // Gelenk 1 (Körper–Stiel)
L1   = 5.5;      // Gelenkabstand → Gelenk 2 bei x1 − L1
x2   = x1 - L1;
rk   = 1.7;      // Gelenkauge Radius
zi   = 1.3;      // halbe Höhe der inneren Augen
zo   = 2.9;      // Laschen bis z = ±zo
gk   = 0.2;      // Spiel
rpn  = 0.7;      // Stiftbohrung Radius (Stift Ø 1,2)
cf   = 6.0;      // Flossentiefe hinter Gelenk 2 (Spitzen)
st1  = 30;       // Anschlag Stiel gegen Körper [°]
st2  = 45;       // Anschlag Flosse gegen Stiel [°]
Hf   = 8.5;      // halbe Flossenhöhe an der Hinterkante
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
// ---------- Rückgrat (PETG): Rückenöse – Bauchöse ----------
module spine2d() difference(){
  union(){ hull(){ translate([xe,ze]) circle(r=2.5); translate([xe,4]) circle(r=1.6); }
           hull(){ translate([xe,4]) circle(r=1.6); translate([xh,zh]) circle(r=2.6); }
           translate([0,-4]) square([22,7]); }                                         // Ankerplatte
  translate([xe,ze]) circle(r=1.2); translate([xh,zh]) circle(r=1.2); }
module spine() translate([0,sp,0]) rotate([90,0,0]) linear_extrude(2*sp) spine2d();

module collar() for (s=[1,-1]) hull(){ translate([-17.5,-3.0,s>0?zi+gk:-zo]) cube([0.1,6.0,zo-zi-gk]);
                                       translate([x1,0,s>0?zi+gk:-zo]) cylinder(r=rk+0.3,h=zo-zi-gk,$fn=48); }
module sector(r0,r1,a0,a1) difference(){ polygon(concat([[0,0]],[for (a=[a0:2:a1]) [r1*cos(a),r1*sin(a)]],[[r1*cos(a1),r1*sin(a1)]])); circle(r=r0,$fn=48); }
module claws1() for (zb=[[zi+gk,zo],[-zo,-zi-gk]]) translate([x1,0,zb[0]]) linear_extrude(zb[1]-zb[0]) sector(2.0,3.9,180-st1-atan(1.4/3.0)-14,180-st1-atan(1.4/3.0));   // Krallen am Kragen (rechte Hälfte)
module dfin2d() hull(){ translate([-2,9.8]) circle(r=0.8); translate([-11,8.2]) circle(r=0.8); translate([-8,12.0]) circle(r=0.6); }
module shell() union(){ pillow(); collar(); rotate([90,0,0]) translate([0,0,-0.7]) linear_extrude(1.4) dfin2d(); }
// ---------- Stiel (PETG): inneres Auge an Gelenk 1, Laschen an Gelenk 2 ----------
module stalk0() difference(){
  union(){ translate([x1,0,-zi]) cylinder(r=rk,h=2*zi,$fn=40);
           hull(){ translate([x1-rk+0.2,-1.4,-zi]) cube([0.1,2.8,2*zi]); translate([x2+rk+gk+0.2,-1.4,-zi]) cube([0.1,2.8,2*zi]); }  // Mittelsteg
           for (s=[1,-1]) hull(){ translate([x2+rk+gk+0.2,-1.4,s>0?-zi:-zo]) cube([0.8,2.8,zo+zi]);
                                  translate([x2,0,s>0?zi+gk:-zo]) cylinder(r=rk,h=zo-zi-gk,$fn=40); } }   // Laschen
  for (x=[x1,x2]) translate([x,0,-10]) cylinder(r=rpn,h=20,$fn=20);
  translate([x2,0,-zi-gk]) cylinder(r=rk+gk+0.05,h=2*(zi+gk),$fn=40); }                    // Platz für das Flossenauge
module stalk1() union(){ stalk0();                                                          // + Krallen gegen die Flosse
  for (m=[0,1]) mirror([0,m,0]) for (zb=[[zi+gk,zo],[-zo,-zi-gk]]) translate([x2,0,zb[0]]) linear_extrude(zb[1]-zb[0])
    sector(rk-0.2,3.4,180-st2-atan(0.6/2.6)-12,180-st2-atan(0.6/2.6)); }
// ---------- Flosse (PETG, 2 Hälften) mit Kupfer-Augenflecken ----------
module fin2d() polygon([[x2,-zi+0.1],[x2,zi-0.1],[x2-rk-0.45,zi-0.1],[x2-cf,Hf],[x2-cf-0.9,Hf*0.45],[x2-cf-1.1,0],[x2-cf-0.9,-Hf*0.45],[x2-cf,-Hf],[x2-rk-0.45,-zi+0.1]]);
xcut = 3.4;      // Trennlinie PETG-Flosse / Kupfersaum hinter Gelenk 2
module fin0() difference(){                                                               // PETG-Vorderteil der Flosse
  union(){ translate([x2,0,-zi]) cylinder(r=rk,h=2*zi,$fn=40);
           rotate([90,0,0]) translate([0,0,-0.6]) linear_extrude(1.2) intersection(){ fin2d(); translate([x2-xcut,-20]) square([xcut,40]); }
           hull(){ translate([x2,0,-zi]) cylinder(r=0.9,h=2*zi); translate([x2-2.2,0,-zi]) cylinder(r=0.6,h=2*zi); } }
  translate([x2,0,-10]) cylinder(r=rpn,h=20,$fn=20);
  rotate([90,0,0]) translate([0,0,-0.32]) linear_extrude(0.64) intersection(){ offset(delta=-0.4) fin2d(); translate([x2-xcut,-20]) square([1.0,40]); } }  // Nut für die Saumfeder
module rim0() union(){                                                                    // Kupfersaum (Kupfer-PLA)
  rotate([90,0,0]) translate([0,0,-0.6]) linear_extrude(1.2) intersection(){ fin2d(); translate([x2-30,-20]) square([30-xcut,40]); }
  rotate([90,0,0]) translate([0,0,-0.3]) linear_extrude(0.6) intersection(){ offset(delta=-0.45) fin2d(); translate([x2-xcut,-20]) square([0.95,40]); } }  // Feder
module spots0() rim0();
module chain(a1=0,a2=0) translate([x1,0,0]) rotate([0,0,a1]) translate([-x1,0,0]) { stalk0(); translate([x2,0,0]) rotate([0,0,a2]) translate([-x2,0,0]) { fin0(); spots0(); } }
module body_r() difference(){
  intersection(){ shell(); translate([-50,0,-50]) cube([100,50,100]); }
  translate([x1,0,-zi-gk]) cylinder(r=rk+gk,h=2*(zi+gk),$fn=48);                         // Raum für das Stielauge
  translate([x1-15,-10,-zi-gk]) cube([15,20,2*(zi+gk)]);                                   // Schwenkraum hinter Gelenk 1
  translate([x1,0,-10]) cylinder(r=rpn,h=20,$fn=24);
  translate([0,sp+0.12,0]) rotate([90,0,0]) linear_extrude(2*sp+0.24) offset(r=0.12) spine2d();
  translate([22.5,3.6,2.6]) rotate([-90,0,0]) cylinder(r=1.9,h=6);
  translate([16,0,-3]) rotate([90,0,0]) cylinder(r=1.15,h=4.4,center=true,$fn=24);
}
module body_r1() union(){ body_r(); intersection(){ claws1(); translate([-50,0,-50]) cube(100); } }
module upper_r() intersection(){ body_r1(); translate([-50,0,0]) cube([100,50,50]); }      // PETG
module lower_r() intersection(){ body_r1(); translate([-50,0,-50]) cube([100,50,50]); }    // Kupfer-PLA
er = 1.75;
module eye() union(){ cylinder(r=er,h=0.5,$fn=48); intersection(){ translate([0,0,0.5]) scale([1,1,0.4]) sphere(r=er,$fn=48); translate([-er,-er,0.5]) cube([2*er,2*er,er]); } }
module eye_pl() translate([22.5,3.6,2.6]) rotate([-90,0,0]) eye();
module pin(h) cylinder(r=rpn-0.1,h=h,$fn=20);

if      (part=="upper_right") rotate([90,0,0]) upper_r();
else if (part=="upper_left")  rotate([-90,0,0]) mirror([0,1,0]) upper_r();
else if (part=="lower_right") rotate([90,0,0]) lower_r();
else if (part=="lower_left")  rotate([-90,0,0]) mirror([0,1,0]) lower_r();
else if (part=="spine")       linear_extrude(2*sp) spine2d();
else if (part=="stalk")       translate([0,0,zo]) stalk1();                                   // stehend
else if (part=="fin_half")    rotate([90,0,0]) intersection(){ fin0(); translate([-50,0,-50]) cube(100); }   // 2× drucken
else if (part=="rim")         translate([0,0,0.6]) rotate([90,0,0]) rim0();                    // Kupfer-PLA, flach
else if (part=="pin1")        translate([0,0,rpn-0.1]) rotate([0,90,0]) pin(2*zo);
else if (part=="pin2")        translate([0,0,rpn-0.1]) rotate([0,90,0]) pin(2*zo);
else if (part=="eye")         eye();
else if (part=="a_upper")     upper_r();
else if (part=="a_lower")     lower_r();
else if (part=="a_spine")     spine();
else if (part=="a_stalk")     translate([x1,0,0]) rotate([0,0,t1]) translate([-x1,0,0]) stalk1();
else if (part=="a_fin")       translate([x1,0,0]) rotate([0,0,t1]) translate([-x1,0,0]) translate([x2,0,0]) rotate([0,0,t2]) translate([-x2,0,0]) fin0();
else if (part=="a_rim")      translate([x1,0,0]) rotate([0,0,t1]) translate([-x1,0,0]) translate([x2,0,0]) rotate([0,0,t2]) translate([-x2,0,0]) spots0();
else if (part=="a_eye")       eye_pl();
else { color("#7d8f5a") { upper_r(); mirror([0,1,0]) upper_r(); } color("#b87333") { lower_r(); mirror([0,1,0]) lower_r(); }
       color("#ff6a00") spine(); color("#e8d9b0") translate([x1,0,0]) rotate([0,0,t1]) translate([-x1,0,0]) { stalk1(); translate([x2,0,0]) rotate([0,0,t2]) translate([-x2,0,0]) { fin0(); color("#b87333") spots0(); } }
       color("#ffcc00") { eye_pl(); mirror([0,1,0]) eye_pl(); } }
