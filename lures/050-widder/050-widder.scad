// 050 – Widder
// Wakebait mit eingebautem hydraulischem Widder (Stoßheber). Der Staudruck am Kinneinlass beschleunigt die Wassersäule
// im Treibrohr. Ab einer Grenzgeschwindigkeit reißt die Strömung die Ventilkugel gegen ihren Sitz – das Stoßventil
// schlägt zu („tock“). Der Wasserschlag drückt einen Schluck Wasser über ein Entenschnabelventil in den Windkessel.
// Der Rückprall saugt die Kugel wieder vom Sitz, das Spiel beginnt neu: 3–15 Schläge pro Sekunde.
// Aus dem Windkessel spritzt eine Dosiernadel auf dem Rücken eine feine Fontäne in die Luft.
// Lizenz: CC BY-SA 4.0
//
// Koordinaten: x = Längsachse (Nase +x), z oben, Teilungsebene y = 0.

part = "all";   // "all" | "cut" | "body_right" | "body_left"
$fn = 32;

// ---------- Körper ----------
prof = [[58,3,4,-2],[50,7,8.5,-2],[35,9.5,10.5,-1],[10,10,11,0],[-15,9.5,10.5,0],[-32,7.5,9,0],[-44,3.5,5,0]];
module ell(q) translate([q[0],0,q[3]]) scale([3.2,q[1],q[2]]) sphere(r=1,$fn=40);
module chain() for (i=[0:len(prof)-2]) hull() { ell(prof[i]); ell(prof[i+1]); }
module tailfin() hull() { translate([-45,-0.6,-2.5]) cube([2,1.2,5]);
  for (z=[-7,7]) translate([-56,0,z]) rotate([90,0,0]) cylinder(r=1.2,h=1.2,center=true); }
module body_outer() union() { chain(); tailfin(); }

// ---------- Widder ----------
D = 5.0;                         // Treibrohr
tube = [[53,0,-5],[40,0,-5.5],[25,3.6,-5.5],[5,3.6,-5.5],[-10,3.0,-5.5],[-22,1.5,-5.5]];
xc = -24;  zr = -5.5;            // Ventilkammer: Achse, Ruhelage Kugelmitte
ball_d = 5.0;  lift = 1.2;  seat_d = 3.6;  ch_d = 8.0;
z_seat = zr + ball_d/2 + lift;   // Unterkante der Sitzbohrung
z_port = 0.5;                    // seitliche Abflussbohrungen (unter der Wasserlinie)
xd = -8;  yd = 3.6;              // Druckventil (Entenschnabel Ø≤4,5 × ≤4) über dem Rohr
wk = [[-16,6],[-4,4],[3,8]];     // Windkessel x, y(±), z
needle = [[-6,0,4.0],[-13,0,15]];// Dosiernadel 21G (AD 0,82): Steigrohr + Düse
module tseg(a,b,d) hull() { translate(a) sphere(d=d,$fn=24); translate(b) sphere(d=d,$fn=24); }
module widder_holes() {
  for (i=[0:len(tube)-2]) tseg(tube[i],tube[i+1],D);
  translate([53,0,-5]) rotate([0,90,0]) cylinder(d1=D, d2=D+2.6, h=7, $fn=32);                // Einlauftrichter
  // Ventilkammer mit Zentrierkegel unten, Kugel ruht auf dem Kegel
  translate([xc,0,zr-1.0]) cylinder(d=ch_d, h=z_seat-0.6-(zr-1.0), $fn=40);
  translate([xc,0,zr-ball_d/2-0.3]) cylinder(d1=2.0, d2=ch_d, h=1.9, $fn=40);
  translate([xc,0,z_seat-0.61]) cylinder(d1=ch_d, d2=seat_d, h=0.6, $fn=40);                 // Sitz (Kegel)
  translate([xc,0,z_seat-0.01]) cylinder(d=seat_d, h=z_port-z_seat+1.5, $fn=24);             // Abflussschacht
  translate([xc,0,z_port]) rotate([90,0,0]) cylinder(d=3.0, h=30, center=true, $fn=24);      // Abfluss beidseitig
  // Druckventil + Windkessel
  translate([xd,yd,zr]) cylinder(d=2.0, h=wk[2][0]-4-zr+0.01, $fn=20);
  translate([xd,yd,wk[2][0]-4]) cylinder(d=4.7, h=4.01, $fn=40);
  hull() for (x=wk[0], y=[-1,1], z=wk[2]) translate([x-sign(x)*1.5, y*(wk[1][1]-1.5), z-sign(z-5.5)*1.5]) sphere(r=1.5, $fn=16);
  tseg(needle[0], needle[1]+[-1,0,2], 0.9);
}

// ---------- Draht, Stifte, Ballast ----------
wires = [ [[63.5,-1.5],[12,-1.5],[12,-11.5]], [[-40,2.5],[-40,-5.5]] ];
eyes  = [ [64.8,-1.5], [12,-13.0], [-40,-7.0] ];
pins  = [[35,4],[-33,4],[22,6]];  pin_d = 1.95;
balls = [[0,-3,-4.5,6],[-35,0,-2,6],[38,4,0,6]];          // Wolfram (x, y, z, Ø) – Trimm
module seg(a,b,d) hull() { translate([a[0],0,a[1]]) sphere(d=d,$fn=16); translate([b[0],0,b[1]]) sphere(d=d,$fn=16); }
module loop_xz(cc,ri) translate([cc[0],0,cc[1]]) rotate([90,0,0]) rotate_extrude($fn=24) translate([ri+0.4,0]) circle(d=0.8,$fn=10);
module wire_all() { for (w=wires) for (i=[0:len(w)-2]) seg(w[i],w[i+1],0.8); for (e=eyes) loop_xz(e,0.8); }

module body_holes() {
  widder_holes();
  for (w=wires) for (i=[0:len(w)-2]) seg(w[i],w[i+1],1.0);
  for (q=pins) translate([q[0],0,q[1]]) rotate([90,0,0]) cylinder(d=pin_d,h=40,center=true,$fn=16);
  for (b=balls) hull() { translate([b[0],b[1],b[2]]) sphere(d=b[3]+0.2,$fn=32); translate([b[0],0,b[2]]) sphere(d=b[3]+0.2,$fn=32); }   // Tasche bis zur Teilungsebene
}
module body() difference() { body_outer(); body_holes(); }
module half(r) intersection() { children(); translate([-100, r ? -50 : 0, -50]) cube([200,50,100]); }

// ---------- Darstellung ----------
module parts(closed=false) {
  color("LightCyan") translate([xc,0,zr + (closed ? lift : 0)]) sphere(d=ball_d, $fn=32);        // Glaskugel
  color("Orange") translate([xd,yd,wk[2][0]-4]) cylinder(d=4.4,h=4);                              // Entenschnabel
  color("SteelBlue") tseg(needle[0], needle[1]+[-1,0,2], 0.82);                                    // Dosiernadel
  color("SlateGray") for (b=balls) translate([b[0],b[1],b[2]]) sphere(d=b[3]);
  color("DimGray") wire_all();
}
module water() color("DeepSkyBlue", 0.25) translate([-70,-30,-30]) cube([150,60,30+3.5]);   // Wasserlinie z = 3,5
if (part=="body_right") rotate([-90,0,0]) half(true)  body();
if (part=="body_left")  rotate([90,0,0])  half(false) body();
if (part=="all")  { color("Goldenrod") body(); parts(); }
if (part=="cut")  { color("Goldenrod") half(false) body(); parts(true); }
