// 056 – Wechselfeder
// Vertikal-Pilker als Wilberforce-Pendel: zwei gleiche Dreiflügel-Körper (Kopf und Rumpf), verbunden durch eine gedruckte
// PETG-Schraubenfeder mit steiler Steigung (dreigängig, Helixwinkel 50°). Steile Federn koppeln Dehnung und Verdrehung.
// Sind Hub- und Drehfrequenz gleich abgestimmt, wandert die Energie nach EINEM Rutenhub mehrmals hin und her:
// erst wippt der Rumpf auf und ab, dann ruht er fast und Kopf und Rumpf drehen gegeneinander, dann wippt er wieder …
// Abgestimmt wird mit drei Stahlkugeln Ø8, deren Radius in den Flügeln über Distanzringe verstellt wird.
// Lizenz: CC BY-SA 4.0
//
// Koordinaten: z = senkrechte Achse (oben = Schnur). Körpermitte bei z = 0.

part = "all";       // "all" | "body" | "spring" | "spacers" | "section"
spacer = 1.25;      // Darstellung: Distanz vor der Trimmkugel (0 … 5 mm) -> Kugelmitte r = 8,4 + spacer
twist = 0;          // Darstellung: Gegendrehung in °
$fn = 40;

// ---------- Körper ----------
rc = 7;  hc = 23;            // Kern: Radius, halbe Höhe
hub_h = 2;  hub_r = 6.5;     // Nabe an beiden Enden
arm_r = 21;  arm_cr = 5.6; fin_h = 9;   // Flügel: Länge, Kanal-Wulst, halbe Flossenhöhe
ch_d = 8.4;  ch_in = 4.2;    // Kugelkanal Ø, innerer Anschlag (Kugelmitte min. 8,4)
ball = 8;
pin_r = ch_in + 5 + ball + 1.0 + 0.4;   // Haltestift außerhalb der Kugel bei max. Distanz 5 mm
shot_r = [1.2, 5.4];  shot_z = [6.6, 21];  // Stahlschrot-Kammern (oben/unten)
dowel_r = 3.6;
module arm(a) rotate([0,0,a]) hull() {
  translate([3,0,0]) rotate([0,90,0]) cylinder(r=arm_cr, h=arm_r-3, $fn=32);
  translate([5,-0.6,-fin_h]) cube([arm_r-5, 1.2, 2*fin_h]);
}
module body_outer() {
  hull() for (z=[-hc+2, hc-2]) translate([0,0,z]) { cylinder(r=rc, h=4, center=true); }
  for (s=[-1,1]) translate([0,0,s>0 ? hc : -hc-hub_h]) cylinder(r=hub_r, h=hub_h);
  for (a=[0,120,240]) arm(a);
}
module teardrop_x(d,l) rotate([0,90,0]) hull() { cylinder(d=d,h=l,$fn=32); translate([-d/2*1.25,0,0]) cylinder(d=0.6,h=l,$fn=8); }
module body_holes() {
  translate([0,0,-50]) cylinder(d=1.3, h=100, $fn=12);                       // Draht-Achse
  for (a=[0,120,240]) rotate([0,0,a]) {
    translate([ch_in,0,0]) teardrop_x(ch_d, 40);                             // Kugelkanal, außen offen
    translate([pin_r,0,-20]) cylinder(d=1.95, h=40, $fn=16);                  // Haltestift (Filament)
  }
  for (s=[-1,1]) translate([0,0, s>0 ? shot_z[0] : -shot_z[1]]) difference() {   // Schrotkammern
    cylinder(r=shot_r[1], h=shot_z[1]-shot_z[0]); translate([0,0,-1]) cylinder(r=shot_r[0], h=50); }
  for (s=[-1,1]) for (a=[90,210,330]) rotate([0,0,a]) translate([dowel_r,0, s>0 ? hc+hub_h-4 : -hc-hub_h-1]) cylinder(d=1.95,h=5,$fn=16);
  for (s=[-1,1]) rotate([0,0, s>0 ? 30 : 150]) translate([3.3,0, s>0 ? shot_z[1]-0.5 : -hc-hub_h-1]) cylinder(d=2.6, h=hc+hub_h-shot_z[1]+1.5, $fn=16);  // Fülllöcher
}
module body() difference() { body_outer(); body_holes(); }

// ---------- Feder ----------
R = 4.5;  alpha = 50;  turns = 2.5;  t = 0.7;  nst = 3;
H = turns*2*PI*R*tan(alpha);
ring_h = 2;  ring_r = 6.5;
module spring_ring() difference() {
  cylinder(r=ring_r, h=ring_h);
  translate([0,0,-1]) cylinder(d=3.2, h=5);
  for (a=[90,210,330]) rotate([0,0,a]) translate([dowel_r,0,-1]) cylinder(d=1.95,h=5,$fn=16);
}
module spring() {
  spring_ring();
  translate([0,0,ring_h-0.01]) for (k=[0:nst-1]) rotate([0,0,k*360/nst])
    linear_extrude(height=H+0.02, twist=-360*turns, slices=ceil(turns*72), convexity=6)
      translate([R,0]) square([t, t/sin(alpha)], center=true);
  translate([0,0,ring_h+H]) spring_ring();
}
spring_len = H + 2*ring_h;

// ---------- Distanzringe ----------
sp_list = [1.25, 2.5, 3.75, 5];
module spacers() for (i=[0:len(sp_list)-1]) for (j=[0:2]) translate([i*10, j*10, 0])
  difference() { cylinder(d=ch_d-0.4, h=sp_list[i]); translate([0,0,-1]) cylinder(d=2, h=10); }

// ---------- Draht (Darstellung) ----------
module eye_xz(z,ri=1.0) translate([0,0,z]) rotate([90,0,0]) rotate_extrude($fn=24) translate([ri+0.4,0]) circle(d=0.8,$fn=10);
module wire(top_eye=true) color("DimGray") {
  translate([0,0,-hc-hub_h-1]) cylinder(d=0.8, h=2*(hc+hub_h+1), $fn=10);
  eye_xz(hc+hub_h+2.4); eye_xz(-hc-hub_h-2.4);
}
module balls(sp) color("Silver") for (a=[0,120,240]) rotate([0,0,a]) translate([ch_in+ball/2+sp,0,0]) sphere(d=ball);
module assembly(tw) {
  zb = 0;  zs = hc+hub_h;  zh = zs + spring_len + hc + hub_h;
  rotate([0,0,-tw/2]) { color("OrangeRed") body(); balls(spacer); wire(); }
  color("Gold") translate([0,0,zs]) spring();
  color("DarkSlateGray",0.6) translate([0,0,zs]) cylinder(d=0.4, h=spring_len, $fn=6);    // Sicherungsvorfach (lose)
  translate([0,0,zh]) rotate([0,0,tw/2]) { color("OrangeRed") body(); balls(spacer); wire(); }
}
if (part=="body")    body();
if (part=="spring")  spring();
if (part=="spacers") spacers();
if (part=="all")     assembly(twist);
if (part=="section") { color("OrangeRed") difference() { body(); translate([-50,-100,-50]) cube([100,100,100]); }
                       balls(spacer); wire(); }
echo(str("Federlänge ", spring_len, " mm, Haltestift bei r = ", pin_r));
