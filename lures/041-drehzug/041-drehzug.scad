// 041 – Drehzug
// Twitchbait aus Kopf und Schwanz, verbunden durch ein ZUG-DREH-GELENK aus TPU:
// sechs schräg gestellte Stäbe zwischen zwei Scheiben (ein Hyperboloid wie ein Korb aus Stäbchen).
// Wird das Gelenk auf Zug belastet, richten sich die Stäbe auf – das geht nur, wenn sich die Scheiben
// gegeneinander VERDREHEN. Jeder Ruck (Trägheit + Widerstand des Schwanzes) rollt den Schwanz um ≈30–50°
// und zeigt seine breite Flanke (Blitz), in der Pause federt er zurück. Beim gleichmäßigen Einholen
// (kleiner Zug) bleibt der Schwanz fast aufrecht. Eine Kopplung von Zug und Drehung statt eines Scharniers.
// Fischlast läuft NIE über das TPU: Der Durchgangsdraht endet in der Schwanzöse, der Schwanz gleitet
// höchstens stroke_max auf dem Draht und liegt dann an der Öse an.
// Lizenz: CC BY-SA 4.0
//
// Koordinaten = Wasserlage: x nach vorn, z nach oben, Teilungsebene y = 0.

part = "all";   // "all" | "head_right" | "head_left" | "tail_right" | "tail_left" | "joint" | "cut"
$fn = 40;

// ---------- Zug-Dreh-Gelenk (TPU 95A) ----------
n_rod   = 6;      // Stabzahl
rod_d   = 1.0;    // Stab-Ø (1,0 weich / 1,2 straff)
rod_R   = 4.5;    // Radius des Stabkreises
rod_H   = 12;     // freie Stablänge axial
twist0  = 60;     // Verdrehung der Stäbe im Ruhezustand (Grad)
hand    = 1;      // +1 = Schwanz rollt beim Zug im Uhrzeigersinn (von hinten), -1 = gegenläufig
disc_t  = 1.5;    // Scheibendicke
disc_R  = 5.2;    // Scheibenradius
peg_r   = 2.6;    // Radius der Steckzapfen
peg_l = 3.0;  peg_hole = 1.95;   // Haltestifte = 1,75-mm-Filament, 5 mm lang, durch Scheibe in die Stirnfläche
hub_d   = 2.4;    // Mittelloch für den Draht
gap     = disc_t*2 + rod_H;   // Lücke zwischen Kopf und Schwanz = 15 mm
x_head  = 8;                  // Rückfläche Kopf
x_tail  = x_head - gap;       // Stirnfläche Schwanz (-7)
stroke_max = 1.6;             // Anschlag: Schwanz gleitet höchstens so weit nach hinten (≈ 55° Drehung)

// ---------- Körper ----------
prof_head = [[39,3,4,0.5],[33,5.5,7,0],[22,6.6,9,0],[12,6.4,8.4,0],[9,6.2,8,0]];
prof_tail = [[-9,6.0,8,0],[-15,4.6,8.6,0],[-24,3.6,7.4,0],[-31,2.6,5,0.3],[-36,2.1,3.0,0.4]];
x_tip  = -38.5;               // Schwanzende (Draht tritt aus)

// ---------- Draht, Ballast, Stifte ----------
wire_d = 1.3;                 // Nut für Edelstahldraht Ø1,0–1,2
wire_hole = 2.0;              // Gleit-/Drehbohrung im Schwanz
wpath_head = [[46,0],[24.5,0],[22,-9.5],[19.5,0],[x_head+0.1,0]];
eye_belly = [22,-9.5,-14];
ball_head = [[29,-3.8,5],[16,-4.8,4]];      // Wolfram Ø5 + Ø4 (Kopf tief: Rollstabilität, Waagerechte)
ball_tail = [[-14,-4.6,4]];                 // Stahlkugel Ø4 tief im Schwanz: richtet den Schwanz auf (Wolfram wäre zu hecklastig)
pins_head = [[36,-2],[13,-4.3]];
pins_tail = [[-10.5,3.8],[-22,-2.6]];
pin_d = 1.95;
room_head = [[18.5,33],[1.6,7]];            // Luftkammer [x-Bereich],[z-Bereich] (oberhalb des Drahts)
room_tail = [[-24,-12.5],[1.6,6.5]];
room_k = 1.45;                               // Wandabstand zur Außenhaut

module ell(p,k=0) translate([p[0],0,p[3]]) scale([3.2,max(p[1]-k,0.1),max(p[2]-k,0.1)]) sphere(r=1);
module chain(prof,k=0) for (i=[0:len(prof)-2]) hull() { ell(prof[i],k); ell(prof[i+1],k); }
module seg(p,q,d) hull() { translate([p[0],0,p[1]]) sphere(d=d,$fn=16); translate([q[0],0,q[1]]) sphere(d=d,$fn=16); }

module head_outer() intersection() { chain(prof_head); translate([x_head,-50,-50]) cube([100,100,100]); }
module tail_outer() intersection() { chain(prof_tail); translate([x_tip,-50,-50]) cube([x_tail-x_tip,100,100]); }
module room(prof,r,k) intersection() { chain(prof,k); translate([r[0][0],-50,r[1][0]]) cube([r[0][1]-r[0][0],100,r[1][1]-r[1][0]]); }

module wire_head(e=0) { for (i=[0:len(wpath_head)-2]) seg(wpath_head[i], wpath_head[i+1], wire_d+e);
                        seg([eye_belly[0],eye_belly[1]],[eye_belly[0],eye_belly[2]], wire_d+e); }
// Steckzapfen-Löcher aus der Gelenkgeometrie abgeleitet (Schwanzseite um hand*twist0 gedreht)
module peg_holes(end) translate([x_head,0,0]) rotate([0,-90,0]) for (a=[30:120:359])
  if (end==0) translate([peg_r*cos(a),peg_r*sin(a),-peg_l-0.4]) cylinder(d=peg_hole,h=peg_l+0.41,$fn=16);
  else translate([peg_r*cos(a+hand*twist0),peg_r*sin(a+hand*twist0),gap-0.01]) cylinder(d=peg_hole,h=peg_l+0.41,$fn=16);
module balls(bs) for (b=bs) translate([b[0],0,b[1]]) sphere(d=b[2]+0.3,$fn=32);
module pins(ps)  for (p=ps) translate([p[0],0,p[1]]) rotate([90,0,0]) cylinder(d=pin_d,h=40,center=true,$fn=16);

module head_holes() { room(prof_head,room_head,room_k); wire_head(); balls(ball_head); pins(pins_head); peg_holes(0); }
module tail_holes() { room(prof_tail,room_tail,room_k);
                      translate([x_tip-1,0,0]) rotate([0,90,0]) cylinder(d=wire_hole,h=x_tail-x_tip+2,$fn=16);
                      balls(ball_tail); pins(pins_tail); peg_holes(1); }
module head() difference() { head_outer(); head_holes(); }
module tail() difference() { tail_outer(); tail_holes(); }
module room_h() room(prof_head,room_head,room_k);
module room_t() room(prof_tail,room_tail,room_k);

// Gelenk in eigenen Koordinaten (stehend gedruckt; die obere Scheibe wird als Brücke über die Stabköpfe gedruckt): Achse z, Kopfscheibe unten (z=0), Schwanzscheibe oben.
module rod(a) {
  p=[rod_R*cos(a),rod_R*sin(a),disc_t-0.3]; q=[rod_R*cos(a+hand*twist0),rod_R*sin(a+hand*twist0),disc_t+rod_H+0.3];
  hull() { translate(p) sphere(d=rod_d,$fn=12); translate(q) sphere(d=rod_d,$fn=12); } }
module disc(rot=0) difference() { cylinder(r=disc_R,h=disc_t,$fn=48); translate([0,0,-1]) cylinder(d=hub_d,h=disc_t+2,$fn=16);
  for (a=[30:120:359]) translate([peg_r*cos(a+rot),peg_r*sin(a+rot),-1]) cylinder(d=peg_hole,h=disc_t+2,$fn=16); }
module joint() {
  disc(); translate([0,0,disc_t+rod_H]) disc(hand*twist0);
  for (i=[0:n_rod-1]) rod(i*360/n_rod);
}
// Lage im Köder: lokale z-Achse zeigt nach hinten (-x), Kopfscheibe an x_head.
// Die Schwanzscheibe ist um hand*twist0 verdreht – die Steckzapfen-Löcher im Schwanz sind entsprechend gedreht.
module joint_placed() translate([x_head,0,0]) rotate([0,-90,0]) joint();

module loop_xz(c,r) translate([c[0],0,c[1]]) rotate([90,0,0]) rotate_extrude($fn=24) translate([r,0]) circle(d=1.1,$fn=10);
module wire_all() { wire_head(); seg([x_head,0],[x_tip-1.6,0],wire_d);
  loop_xz([48.6,0],2.6); loop_xz([eye_belly[0],eye_belly[2]-2.6],2.6);
  translate([x_tip-1.6-3.2,0,0]) rotate([90,0,0]) rotate_extrude($fn=24) translate([2.6,0]) circle(d=1.1,$fn=10); }

module half(r) intersection() { children(); translate([-100, r ? -50 : 0, -50]) cube([200,50,100]); }

if (part=="head_right") rotate([-90,0,0]) half(true)  head();
if (part=="head_left")  rotate([90,0,0])  half(false) head();
if (part=="tail_right") rotate([-90,0,0]) half(true)  tail();
if (part=="tail_left")  rotate([90,0,0])  half(false) tail();
if (part=="joint")      joint();
if (part=="all")  { color("SteelBlue") head(); color("SteelBlue") tail(); color("Orange") joint_placed(); color("Silver") wire_all(); }
if (part=="cut")  { color("SteelBlue") half(false) head(); color("SteelBlue") half(false) tail(); color("Orange") joint_placed(); color("Silver") wire_all(); }
