// 070 – Falter
// Winter-Barsch-Vertikalköder mit Klappflanken. Fester Kern: Kupfer-PLA-Kopf, PETG-Rückenleiste, PETG-Rückgrat
// (Schnur- und Hakenöse) und Kupfer-PLA-Bauchkiel. Die beiden PETG-Rumpfflanken hängen an je einer Längsachse
// knapp neben der Rückenmitte. Absinken: Anströmung von unten trifft die Bauchflossen, die Bäuche schwenken nach
// außen-oben (bis 30°) – die leuchtenden Innenflächen zeigen nach unten zum Barsch. Anheben: Strömung von oben
// klappt die Flanken zu (Klatschen, Licht aus). Ruhe: Schwerkraft schließt (Schwerpunkt außen unter der Achse).
// Nur gedruckte Teile (+ Haken, Sprengring). Lizenz: CC BY-SA 4.0
// x = Längsachse (Nase +x), z oben, y quer; Teilungsebene y = 0.

part = "all";    // all | head_right | head_left | ridge_right | ridge_left | wing_right | wing_left | spine | chin | pin | eye | a_head | a_ridge | a_wing | a_spine | a_chin | a_eye
th   = 0;        // Darstellung/Analyse: Öffnung je Flanke [°] (0 … thmax)
$fn  = 40;
thmax= 30;       // Anschlag: abgeschrägte Unterseite der Rückenleiste (mit Spalt gz effektiv ≈ 34°)
xs   = 8.0;      // Kopf (fest) für x ≥ xs; Flanken für x ≤ xs − gs
gs   = 0.6;      // Spalt Flanke/Kopf
gz   = 0.3;      // Spalt Flanke/Rückenleiste
ya   = 1.9;      // Achsabstand von der Mitte
Q0   = [7.0, ya, 5.4];      // Gelenkachse rechts: vorn …
Q1   = [-20.0, ya, 2.6];    // … hinten (folgt dem Rücken)
ra   = 1.85;     // Gelenkauge Radius (Wand 1,1 mm um den Stift)
rp   = 0.75;     // Stiftbohrung Radius (Stift Ø 1,3)
nk   = 6;        // Gelenkaugen gesamt (abwechselnd Leiste/Flanke)
xg   = 10.6;      // x von Schnur- und Hakenöse (= Wirkpunkt)
sp   = 1.5;      // halbe Rückgratdicke
ze   = 14.2; zb = -12.6;
// ---------- Hülle ----------
module outl() polygon([[30,1],[28.5,4.5],[23,8.6],[14,10.6],[2,10.9],[-10,9.6],[-18,7.4],[-24,5.8],[-24,-3.6],[-18,-5.8],[-8,-8.9],[4,-9.9],[16,-8.6],[24,-5.2],[29,-2]]);
prof = [[27.5,2.8,3.4],[22,5.0,8.4],[12,6.2,10.8],[0,6.4,10.8],[-10,5.6,9.6],[-18,4.4,7.4],[-23,3.6,5.8]];
module ell(q) translate([q[0],0,0]) scale([2.8,q[1],q[2]]) sphere(r=1,$fn=56);
module pillow() intersection(){ for (i=[0:len(prof)-2]) hull(){ ell(prof[i]); ell(prof[i+1]); }
                                rotate([90,0,0]) translate([0,0,-10]) linear_extrude(20) outl(); }
module tail2d() polygon([[-23,0.5],[-23,5.0],[-27,6.0],[-36.5,12.5],[-34,4.5],[-32,0.5],[-34,-3.5],[-36,-9.5],[-27,-5],[-23,-3.4]]);
module shell() union(){ pillow(); rotate([90,0,0]) translate([0,0,-0.8]) linear_extrude(1.6) tail2d(); }
// ---------- Achse / Ebene ----------
ad = Q1 - Q0; al = norm(ad); ap = atan2(ad[2], -ad[0]);        // Neigung der Achse (fällt nach hinten)
module axf() translate(Q0) rotate([0,ap,0]) rotate([0,-90,0]) children();            // lokale z = Achsrichtung (nach hinten)
module seg(i, r, e=0) axf() translate([0,0,i*al/nk - e]) cylinder(r=r, h=al/nk + 2*e);
module pinhole() axf() translate([0,0,-4]) cylinder(r=rp, h=al+8, $fn=20);
module below(e=0) translate(Q0) rotate([0,ap,0]) translate([-60,-30,-60-e]) cube([120,60,60]);   // Halbraum unter der Achsebene
module openr(a) translate(Q0) rotate([0,ap,0]) rotate([a,0,0]) rotate([0,-ap,0]) translate(-Q0) children();  // rechte Flanke öffnen
// ---------- Rückgrat (PETG) ----------
module spine2d() difference(){
  union(){ translate([xg-1.5,zb]) square([3,ze-zb]);
           translate([3.0,5.6]) square([15,2.6]);                         // Rückenplatte (in Leiste und Kopf)
           translate([xs+1,-4]) square([21-xs-1,9.7]);                   // Kopfplatte
           translate([xg,ze]) circle(r=2.5); translate([xg,zb]) circle(r=2.6); }
  translate([xg,ze]) circle(r=1.2); translate([xg,zb]) circle(r=1.2); }
module spine() translate([0,sp,0]) rotate([90,0,0]) linear_extrude(2*sp) spine2d();
// ---------- Bauchkiel (Kupfer-PLA): formt den Bauch zwischen den Flanken, Schlitz von vorn auf den Hakensteg ----------
cx0 = -6; cx1 = 12; cz1 = -3.0; cw = 3.2;
module chin() difference(){ intersection(){ shell(); translate([cx0,-cw,-20]) cube([cx1-cx0,2*cw,20+cz1]); }
                            translate([xg-1.65,-sp-0.12,-30]) cube([40,2*sp+0.24,40]); }
// ---------- Flanke (PETG, Innenfläche Glow) ----------
xf0 = -15; xf1 = 1;      // Bauchflosse x-Bereich
zf  = -5.2;              // Wurzelhöhe
Lf  = 5.0;               // Länge nach außen
df  = 35;                // Hängewinkel unter der Waagerechten
module bfin() hull(){                                                        // gerundete Bauchflosse (Trapez, 0,9 mm)
  for (x=[xf0+1,xf1-1]) translate([x,4.4,zf]) rotate([-df,0,0]) rotate([0,90,0]) cylinder(r=0.45,h=0.01,center=true);
  for (x=[xf0+1,xf1-1]) translate([x,4.4,zf]) rotate([-df,0,0]) translate([0,0,0]) sphere(r=0.45,$fn=12);
  for (x=[xf0+4,xf1-6]) translate([x,4.4+Lf*cos(df),zf-Lf*sin(df)]) sphere(r=0.45,$fn=12); }
module wing0() difference(){
  union(){
    intersection(){ shell(); below(gz); translate([-50,0,-50]) cube([50+xs-gs,50,100]); }
    bfin();
    for (i=[1:2:nk-1]) seg(i, ra, -0.15);                                     // Flanken-Augen
  }
  for (i=[0:2:nk-1]) seg(i, ra+0.35, 0.15);                                   // Platz für Leisten-Augen
  pinhole();
  translate([xg-2.1,-1,-20]) cube([4.2,sp+0.35+1,40]);                        // Schlitz Rückgrat
  translate([cx0-0.35,-1,-20]) cube([cx1-cx0+0.7,cw+0.35+1,20+cz1+0.35]);     // Platz Bauchkiel
}
// ---------- Kopf (Kupfer-PLA, fest) ----------
module head_r() difference(){
  intersection(){ shell(); translate([xs,0,-50]) cube([50,50,100]); }
  translate([0,sp+0.12,0]) rotate([90,0,0]) linear_extrude(2*sp+0.24) offset(r=0.12) spine2d();
  translate([cx0,-cw-0.15,-20]) cube([cx1-cx0+0.15,2*cw+0.3,20+cz1+0.15]);   // Tasche Bauchkiel
  translate([23.2,3.4,2.6]) rotate([-90,0,0]) cylinder(r=2.0,h=6);            // Augenmulde
  translate([16,0,-2]) rotate([90,0,0]) cylinder(r=1.15,h=4.4,center=true,$fn=24); // Passstift
}
// ---------- Rückenleiste (PETG, fest): trägt die Gelenkaugen, Anschlagschräge unten ----------
module ridge_r() difference(){
  union(){
    difference(){
      intersection(){ shell(); difference(){ translate([-50,0,-50]) cube([50+xs-0.15,50,100]); below(0); } }
      openr(thmax) below(0);                                                  // Anschlagschräge (Flanke liegt bei thmax flächig an)
      for (i=[1:2:nk-1]) seg(i, ra+0.35, 0.15);                               // Platz für Flanken-Augen
    }
    intersection(){ for (i=[0:2:nk-1]) seg(i, ra, -0.15); translate([-50,0,-50]) cube([50+xs-0.15,50,100]); }  // Leisten-Augen
  }
  pinhole();
  translate([0,sp+0.12,0]) rotate([90,0,0]) linear_extrude(2*sp+0.24) offset(r=0.12) spine2d();
}
// ---------- Auge, Stifte ----------
er = 1.85;
module eye() union(){ cylinder(r=er,h=0.5,$fn=48); intersection(){ translate([0,0,0.5]) scale([1,1,0.4]) sphere(r=er,$fn=48); translate([-er,-er,0.5]) cube([2*er,2*er,er]); } }
module eye_pl() translate([23.2,3.4,2.6]) rotate([-90,0,0]) eye();
module pin() cylinder(r=rp-0.1, h=al+3, $fn=20);

if      (part=="head_right")  rotate([90,0,0]) head_r();
else if (part=="head_left")   rotate([-90,0,0]) mirror([0,1,0]) head_r();
else if (part=="ridge_right") rotate([90,0,0]) ridge_r();
else if (part=="ridge_left")  rotate([-90,0,0]) mirror([0,1,0]) ridge_r();
else if (part=="wing_right")  rotate([90,0,0]) wing0();
else if (part=="wing_left")   rotate([-90,0,0]) mirror([0,1,0]) wing0();
else if (part=="spine")       linear_extrude(2*sp) spine2d();
else if (part=="chin")        translate([0,0,cz1]) mirror([0,0,1]) chin();       // flache Oberseite aufs Bett
else if (part=="pin")         translate([0,0,rp-0.1]) rotate([0,90,0]) pin();
else if (part=="eye")         eye();
else if (part=="a_head")      head_r();
else if (part=="a_ridge")     ridge_r();
else if (part=="a_wing")      openr(th) wing0();
else if (part=="a_spine")     spine();
else if (part=="a_chin")      chin();
else if (part=="a_eye")       eye_pl();
else { color("#b87333") { head_r(); mirror([0,1,0]) head_r(); } color("#5d7f6a") { ridge_r(); mirror([0,1,0]) ridge_r(); }
       color("#ff6a00") spine(); color("#8a5a33") chin();
       color("#cfe3d6") { openr(th) wing0(); mirror([0,1,0]) openr(th) wing0(); }
       color("#ff8a00") { eye_pl(); mirror([0,1,0]) eye_pl(); } }
