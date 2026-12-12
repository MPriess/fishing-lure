// 054 – Resonanzrassel
// Crankbait mit zwei abgestimmten Kugelbahnen statt einer gewöhnlichen Rassel. Jede Bahn ist ein quer liegender Kreisbogen:
// die Kugel ist ein rollendes Pendel mit eigener Frequenz f0 = √(5g/7l)/2π. Der Köder wobbelt mit f ≈ k_f·U.
// Nur wenn beide zusammenpassen, schaukelt sich die Kugel auf und schlägt an die Bahnenden. So klopft Bahn A (Ø8, dumpf)
// nur im Tempofenster um 0,7 m/s und Bahn B (Ø6, hell) nur um 1,1 m/s – langsamer, dazwischen und schneller ist der Köder still.
// Lizenz: CC BY-SA 4.0
//
// Koordinaten: x = Längsachse (Nase +x), z oben, Teilungsebene y = 0, Rollachse ≈ z = 0.

part = "all";       // "all" | "cut" | "sec" | "body_right" | "body_left"
$fn = 32;
g = 9810;           // mm/s²
k_f = 6.0;          // Wobbelfrequenz je m/s (Annahme: 6 Hz bei 1 m/s – per Zeitlupenvideo nachmessen!)
U_A = 0.70;  U_B = 1.10;          // Ziel-Tempo der beiden Fenster [m/s]
function l_of(U) = 5*g/(7*pow(2*PI*k_f*U,2));   // Pendellänge der rollenden Kugel [mm]
// Bahn: [x, Kugel-Ø, Pendellänge l, Bahnmitte zc, Anschlag ±°]
trA = [8,  8.0, l_of(U_A), 4.0, 28];
trB = [-6, 6.0, l_of(U_B), 0.5, 28];
clr = 0.3;

// ---------- Körper ----------
prof = [[48,5,6,-1],[40,9.5,10.5,-0.5],[22,11.5,13,0],[0,11.5,13,0],[-20,9,10,0.5],[-34,5,6,1]];
module ell(q) translate([q[0],0,q[3]]) scale([3.2,q[1],q[2]]) sphere(r=1,$fn=44);
module chain() for (i=[0:len(prof)-2]) hull() { ell(prof[i]); ell(prof[i+1]); }
module tailfin() hull() { translate([-36,-0.8,-3]) cube([2,1.6,7]);
  for (z=[-6,8]) translate([-46,0,z]) rotate([90,0,0]) cylinder(r=1.3,h=1.6,center=true); }
module lip() hull() { translate([40,-8,-9.5]) cube([5,16,2.2]);
  translate([56,0,-18]) rotate([0,35,0]) scale([1,1.8,1]) cylinder(r=5.5,h=2.2,center=true,$fn=40); }
module body_outer() union() { chain(); tailfin(); lip(); }

// ---------- Kugelbahnen (geschlossen, trocken) ----------
function bc(t,a) = [t[0], t[2]*sin(a), t[3]-t[2]*cos(a)];     // Kugelmitte bei Bahnwinkel a
module track(t) { rr = t[1]/2+clr;
  for (a=[-t[4]:4:t[4]-4]) hull() { translate(bc(t,a)-[0,0,0]) sphere(r=rr,$fn=24); translate(bc(t,a+4)) sphere(r=rr,$fn=24); } }
// Bahnradius: Kugel läuft auf der Außenwand -> Mittelpunktsbahn = l, Kanal liegt um clr nach innen versetzt
function trk(t) = [t[0], t[1], t[2]-clr, t[3], t[4]];

// ---------- Draht, Stifte ----------
wires = [ [[53,-3],[42,-3],[42,-8],[20,-8],[20,-14]], [[-22,2],[-22,-10.3]] ];
eyes  = [ [54.5,-3], [20,-15.6], [-22,-11.8] ];
pins  = [[30,7],[-16,6.5]];  pin_d = 1.95;
module seg(a,b,d) hull() { translate([a[0],0,a[1]]) sphere(d=d,$fn=16); translate([b[0],0,b[1]]) sphere(d=d,$fn=16); }
module loop_xz(cc,ri) translate([cc[0],0,cc[1]]) rotate([90,0,0]) rotate_extrude($fn=24) translate([ri+0.4,0]) circle(d=0.8,$fn=10);
module wire_all() { for (w=wires) for (i=[0:len(w)-2]) seg(w[i],w[i+1],0.8); for (e=eyes) loop_xz(e,0.8); }

module body_holes() {
  track(trk(trA)); track(trk(trB));
  for (w=wires) for (i=[0:len(w)-2]) seg(w[i],w[i+1],1.0);
  for (q=pins) translate([q[0],0,q[1]]) rotate([90,0,0]) cylinder(d=pin_d,h=40,center=true,$fn=16);
}
module body() difference() { body_outer(); body_holes(); }
module half(r) intersection() { children(); translate([-100, r ? -50 : 0, -50]) cube([200,50,100]); }
module balls() { color("Silver") translate(bc(trA,0)) sphere(d=trA[1]); color("Gold") translate(bc(trB,0)) sphere(d=trB[1]); }

echo(str("Bahn A: l = ", l_of(U_A), " mm, Bahnradius R = ", l_of(U_A)+trA[1]/2, " mm"));
echo(str("Bahn B: l = ", l_of(U_B), " mm, Bahnradius R = ", l_of(U_B)+trB[1]/2, " mm"));

if (part=="body_right") rotate([-90,0,0]) half(true)  body();
if (part=="body_left")  rotate([90,0,0])  half(false) body();
if (part=="all")   { color("Tomato") body(); balls(); color("DimGray") wire_all(); }
if (part=="cut")   { color("Tomato") half(true) body(); balls(); color("DimGray") wire_all(); }
// Querschnitte durch beide Bahnen (Blick von vorn), Kugel in Mittellage und am Anschlag (blass)
module sec(t, col) {
  color("Tomato") intersection() { body(); translate([t[0]-60,-50,-50]) cube([60,100,100]); }
  for (a=[-t[4],0,t[4]]) color(col, a==0 ? 1 : 0.35) translate(bc(t,a)) sphere(d=t[1]);
  color("Black") translate([t[0]+0.1,0,t[3]]) rotate([0,90,0]) cylinder(d=0.8,h=0.2);
}
if (part=="sec") { translate([0,-15,0]) sec(trA,"Silver"); translate([14,15,0]) sec(trB,"Gold"); }
