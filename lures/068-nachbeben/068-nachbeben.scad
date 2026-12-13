// 068 – Nachbeben
// Winter-Barsch-Vertikalköder mit eingebautem Feder-Masse-Schwinger in einer abgedichteten LUFTkammer.
// Ein Ruck mit der Rute lädt den Schwinger auf: erst klickert die Masse gegen die Anschläge,
// dann schwingt sie mit ≈ 26 Hz in Luft (kaum gedämpft) nach – der ganze Köder bebt in der Pause.
// Feder = zwei PETG-Zungen (Parallelfeder), Teil des Rückgrats; Masse = Kupfer-PLA-Block. Nur gedruckte Teile (+ Haken). Lizenz: CC BY-SA 4.0
// x = Längsachse (Nase +x), z oben, y quer; Teilungsebene y = 0.

part = "all";    // all | body_right | body_left | spine | mass | eye | a_body | a_spine | a_mass | a_spine_d
d    = 0;        // Darstellung: Auslenkung der Zungenspitze relativ zur Ruhelage [mm] (Anschläge ±s)
$fn  = 40;
sp   = 0.8;      // halbe Rückgratdicke
tw   = 1.0;      // Zungenbreite (Druckhöhe)
xr   = -14;      // Zungenwurzel x
Lz   = 19;       // freie Zungenlänge
xt   = xr+Lz;    // Zungenspitze = Rückseite Masseblock
tz   = 0.42;     // Zungendicke (eine Extrusionsbahn)
zt   = 1.6;      // Zungen bei z = zc ± zt (Parallelfeder)
zc   = 0.8;      // Mitte des Schwingers
sag  = 0.40;     // Durchhang unter Schwerkraft = gedruckte Vorbiegung nach oben
bl   = 10;       // Blocklänge
bh   = 4.2;      // halbe Blockhöhe
bw   = 3.2;      // halbe Blockbreite
s    = 1.2;      // Anschlagweg ±s
xg   = 4.0;      // Schnuröse x (Wirkpunkt)
ze   = 13.6;

module outl() polygon([[28.5,1],[27,4.5],[22,8.4],[13,10.6],[2,10.8],[-10,9.4],[-18,6.2],[-24,3.6],[-24,-3.2],[-18,-5.4],[-8,-8.8],[4,-9.8],[15,-8.6],[23,-5.2],[27.5,-2]]);
prof = [[26.5,2.8,3.4],[21,5.2,8.6],[12,6.2,10.8],[0,6.2,10.8],[-10,5.2,9.4],[-18,3.4,6.0],[-22.5,2.2,3.6]];
module ell(q) translate([q[0],0,0]) scale([2.8,q[1],q[2]]) sphere(r=1,$fn=56);
module pillow() intersection(){ for (i=[0:len(prof)-2]) hull(){ ell(prof[i]); ell(prof[i+1]); }
                                rotate([90,0,0]) translate([0,0,-10]) linear_extrude(20) outl(); }
// Parallelfeder (beidseitig eingespannt, Spitze geführt): w(ξ) = δ·(3ξ² − 2ξ³) – Block verschiebt sich ohne Kippen
function w(x,dd) = dd*(3*pow(x/Lz,2) - 2*pow(x/Lz,3));
module tongue2d(dd,z0) polygon(concat([for (i=[0:24]) [xr+i*Lz/24, z0+w(i*Lz/24,dd)+tz/2]],
                                      [for (i=[24:-1:0]) [xr+i*Lz/24, z0+w(i*Lz/24,dd)-tz/2]]));
module chamber2d() union(){ translate([xt-0.8, zc-bh-s]) square([bl+1.6, 2*(bh+s)]);
                             translate([xr-0.6, zc-zt-s-0.4]) square([Lz+1, 2*(zt+s+0.4)]); }
module anchor2d(dd) translate([xt-0.3, zc+dd-zt-0.6]) square([4.3, 2*zt+1.2]);

// ---------- Rückgrat (PETG) ----------
module spine2d() difference(){
  offset(r=-0.8) offset(r=0.8) union(){
    intersection(){ translate([-40,-20]) square([40+xt+bl-1.5,40]); offset(r=0.45) offset(r=-0.45) difference(){ union(){ intersection(){ offset(r=-2.4) outl(); translate([-30,-20]) square([52,40]); }
                           intersection(){ outl(); translate([-30,-20]) square([9.5,40]); } }
                  offset(r=0.3) chamber2d(); } }
    translate([xr-0.9, zc-zt-0.6]) square([1.4, 2*zt+1.2]);                                   // Zungenwurzel
    hull(){ translate([xg-4.5,7.6]) square([9,1]); translate([xg,ze]) circle(r=2.4); }          // Rückenlasche
    offset(r=0.6) offset(delta=-0.6) polygon([[-21,0],[-30.5,9.5],[-35,9.6],[-32.5,3],[-32.5,-3],[-35,-9.6],[-30.5,-9.5]]);
    hull(){ translate([1,-7.6]) square([6,1]); translate([4,-12.4]) circle(r=2.5); }           // Bauchöse
    hull(){ translate([-25,-1.5]) square([5,3]); translate([-24,-6.0]) circle(r=2.2); }        // Schwanzöse
  }
  translate([xg,ze]) circle(r=1.2); translate([4,-12.4]) circle(r=1.2); translate([-24,-6.0]) circle(r=1.1);
}
module spine_flat(dd) union(){ linear_extrude(2*sp) union(){ spine2d(); anchor2d(dd); }
                               linear_extrude(tw) union(){ tongue2d(dd,zc-zt); tongue2d(dd,zc+zt); } }
module spine(dd=0) translate([0,sp,0]) rotate([90,0,0]) spine_flat(dd);
// ---------- Masseblock (Kupfer-PLA), Tasche für den Ankerkopf ----------
module mass(dd=0) translate([0,0,dd]) difference(){
  translate([xt,-bw,zc-bh]) cube([bl,2*bw,2*bh]);
  translate([xt-1,-sp-0.1,zc-zt-0.7]) cube([4.1+1,2*sp+0.2,2*zt+1.4]);
}
// ---------- Auge (2×, PETG Kontrastfarbe), klemmt in der Augenmulde Ø 4,0 ----------
er = 1.85;       // Augenradius (Mulde r = 2,0 → 0,15 mm Spiel für Kleber)
module eye() union(){ cylinder(r=er, h=0.5, $fn=48); intersection(){ translate([0,0,0.5]) scale([1,1,0.4]) sphere(r=er, $fn=48); translate([-er,-er,0.5]) cube([2*er,2*er,er]); } }
module eye_pl() translate([23.2,3.6,2.6]) rotate([-90,0,0]) eye();   // Einbaulage rechts: auf dem Muldenboden, Kuppel steht 3D vor
// ---------- Körperhälften (Kupfer-PLA) mit Kammer ----------
module body_r() difference(){
  intersection(){ pillow(); translate([-20.5,0,-50]) cube([100,50,100]); }
  translate([0,sp+0.12,0]) rotate([90,0,0]) linear_extrude(2*sp+0.24) offset(r=-0.6) offset(r=0.6) union(){ offset(r=0.12) spine2d(); chamber2d(); }
  translate([xt-0.8,0,zc-bh-s]) cube([bl+1.6, bw+0.6, 2*(bh+s)]);
  translate([23.2,3.6,2.6]) rotate([-90,0,0]) cylinder(r=2.0,h=5);
}
if      (part=="body_right") rotate([90,0,0]) body_r();
else if (part=="body_left")  rotate([-90,0,0]) mirror([0,1,0]) body_r();
else if (part=="eye")        eye();
else if (part=="spine")      spine_flat(sag);                                  // gedruckt mit Vorbiegung
else if (part=="mass")       translate([0,0,xt+bl]) rotate([0,90,0]) mass();  // Taschenöffnung oben
else if (part=="a_spine_s")  spine(sag);
else if (part=="a_outer")    union(){ intersection(){ pillow(); translate([-20.5,-50,-50]) cube([100,100,100]); } spine(0); }
else if (part=="a_body")     body_r();
else if (part=="a_spine")    spine(0);
else if (part=="a_spine_d")  spine(d);
else if (part=="a_mass")     mass(d);
else { color("#5a3b26") { body_r(); mirror([0,1,0]) body_r(); } color("#ff6a00") spine(d); color("#b87333") mass(d); color("#ff8a00") { eye_pl(); mirror([0,1,0]) eye_pl(); } }
