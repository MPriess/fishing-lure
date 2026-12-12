// 029 – Knackquappe
// Eine Kaulquappe, deren Schwanz ein VORGESPANNTER (geknickter) Dünnstreifen ist:
// Er ist zwischen zwei Klemmen eingespannt, deren Abstand d kürzer ist als seine freie
// Länge L (d/L ≈ 0,9) – er wölbt sich also zur einen oder anderen Seite (bistabil).
// In der Anströmung schnappt so ein Streifen oberhalb einer kritischen Geschwindigkeit
// VON SELBST periodisch hin und her (strömungsinduziertes Durchschlagen, Kim et al.,
// J. Fluid Mech. 913, A52, 2021). Jeder Schnapp ist ein schneller Schwanzschlag mit
// Druckstoß und Lichtblitz, dazwischen hängt der Streifen kurz in seiner Lage –
// "Schlag–Gleiten" wie bei schwimmenden Kaulquappen und Brutfischen.
// Lizenz: CC BY-SA 4.0
//
// Koordinaten = Wasserlage: x nach vorn, z nach oben, Teilungsebene des Kopfes y = 0.

part = "all";      // "all" | "right" | "left" | "frame" | "strip060" | "strip080" | "strip100" | "mech"
fn = 48; $fn = fn;

// Kopf
prof = [[14,4,4],[8,8,7],[-4,8,7],[-12,5,5.5],[-14,3.5,4.5]];
wire_d = 1.3; wire_z = -3.6; belly_x = 2;
ball = [7, 2.0, 6];                 // [x, z, Ø] Stahlkugel
pins = [[-3,3.8],[12,-1.5]]; pin_d = 1.95;
// Schwanzrahmen
tg = [-17.5, -8.5]; tg_h = 6.2; fr_t = 3.0;      // Zunge (steckt im Kopf)
blk = 4;                                        // vordere Klemme (Länge)
d = 30;                                         // Klemmabstand
h = 9;                                          // Streifenhöhe
rail = 2;                                       // Holmhöhe
xr0 = tg[0] - blk;                              // Vorderfläche Klemme hinten... (x der vorderen Klemmfläche)
// Streifen
ratio = 0.90;                                   // d / L
L_free = d / ratio; emb = 3;                    // freie Länge, Einstecktiefe je Ende
strip_t = 0.80;                                 // TPU 95A (Satz: 0,6 / 0,8 / 1,0)
slot_w = 1.15;                                  // Schlitz passt für alle Streifen (dünnere mit Kleber füllen)

module ell(p) translate([p[0],0,0]) scale([3.2,p[1],p[2]]) sphere(r=1);
module chain() for (i=[0:len(prof)-2]) hull() { ell(prof[i]); ell(prof[i+1]); }
module head() difference() {
    chain();
    translate([tg[0]-5, -fr_t/2-0.1, -tg_h/2-0.1]) cube([tg[1]-tg[0]+5+0.3, fr_t+0.2, tg_h+0.2]);     // Zungenschacht
    hull() { translate([20,0,-1.5]) sphere(d=wire_d,$fn=12); translate([belly_x,0,wire_z]) sphere(d=wire_d,$fn=12); }
    hull() { translate([belly_x,0,wire_z]) sphere(d=wire_d,$fn=12); translate([belly_x,0,-12]) sphere(d=wire_d,$fn=12); }
    translate([ball[0],0,ball[1]]) sphere(d=ball[2]+0.2, $fn=32);
    for (p=pins) translate([p[0],0,p[1]]) rotate([90,0,0]) cylinder(d=pin_d, h=7, center=true, $fn=16);
    for (s=[-1,1]) translate([10, s*5.2, 3]) rotate([s*-90,0,0]) cylinder(r=2.2, h=8);   // Augen
}
// Rahmen: im Rahmen-System x wie oben, Dicke in y (±fr_t/2)
xf = tg[0];              // Vorderkante der Klemme hinten am Kopf
xa = xf - blk;           // vordere Klemmfläche
xb = xa - d;             // hintere Klemmfläche
module slot(x0, dir) translate([dir>0 ? x0 : x0-emb-0.3, -slot_w/2, -(h+0.3)/2]) cube([emb+0.3, slot_w, h+0.3]);
module frame() difference() {
    union() {
        translate([tg[0], -fr_t/2, -tg_h/2]) cube([tg[1]-tg[0], fr_t, tg_h]);                   // Zunge
        translate([xa, -fr_t/2, -(h/2+rail)]) cube([blk, fr_t, h+2*rail]);                       // vordere Klemme
        translate([xb-blk, -fr_t/2, -(h/2+rail)]) cube([blk, fr_t, h+2*rail]);                   // hintere Klemme
        for (s=[-1,1]) translate([xb-blk, -fr_t/2, s>0 ? h/2 : -h/2-rail]) cube([d+2*blk, fr_t, rail]);   // Holme
        // Schwanzsaum hinten (Flossenspitze)
        hull() { translate([xb-blk, -fr_t/2+0.5, -(h/2+rail)]) cube([0.1, fr_t-1, h+2*rail]); translate([xb-blk-9, -0.6, -1]) cube([0.1, 1.2, 2]); }
    }
    slot(xa, -1);   // Schlitz in der vorderen Klemme (öffnet nach hinten)
    slot(xb, +1);   // Schlitz in der hinteren Klemme (öffnet nach vorn)
}
module strip(t) cube([L_free + 2*emb, h, t]);
// Streifen in Lage (Schaubild): Knickform w = a/2 (1 - cos 2πs/L)
a_buckle = 2/PI * sqrt(L_free * (L_free - d));
module strip_placed(side=1) for (i=[0:39]) hull() for (j=[i,i+1]) let(s=j/40*d) translate([xa - s, side*a_buckle/2*(1-cos(360*j/40)), 0]) cube([0.01, strip_t, h], center=true);

module right_half() intersection() { head(); translate([-100,-50,-50]) cube([200,50,100]); }
module left_half()  intersection() { head(); translate([-100,0,-50])   cube([200,50,100]); }

if (part=="right")    rotate([-90,0,0]) right_half();
if (part=="left")     rotate([90,0,0])  left_half();
if (part=="frame")    translate([0,0,fr_t/2]) rotate([-90,0,0]) frame();
if (part=="strip060") strip(0.60);
if (part=="strip080") strip(0.80);
if (part=="strip100") strip(1.00);
if (part=="all")      { color("DarkOliveGreen") head(); color("Olive") frame(); color("Gold") strip_placed(1); }
if (part=="mech")     { color("Olive") frame(); color("Gold") strip_placed(1); color("SteelBlue",0.6) strip_placed(-1); }
echo(a_buckle=a_buckle, L_free=L_free, strip_len=L_free+2*emb);
