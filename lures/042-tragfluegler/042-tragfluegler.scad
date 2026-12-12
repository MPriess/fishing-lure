// 042 – Tragflügler
// Oberflächenköder mit oberflächendurchstoßendem V-Tragflügel (wie ein Tragflügelboot).
// Langsam: schwimmt, der Flügel liegt als Kiel unter dem Bauch -> ruhiger Wake-Bait.
// Ab ≈0,9 m/s: der Auftrieb des Flügels hebt den ganzen Körper aus dem Wasser, nur Steg und
// Flügel schneiden durch die Oberfläche – ein "rennender" Fischchen-Schatten über dem Kopf des Räubers.
// Die V-Form regelt die Flughöhe selbst: steigt der Köder, tauchen die Flügelspitzen aus, der Auftrieb sinkt.
// Lizenz: CC BY-SA 4.0
//
// Koordinaten = Ruhelage: x nach vorn, z nach oben, Teilungsebene y = 0.

part = "all";   // "all" | "right" | "left" | "cut"
$fn = 36;

prof = [[34,2.6,3.6,0],[29,5,6,0],[18,6.5,7.5,0],[0,6.2,7.5,0],[-17,4.6,6,0],[-29,2.8,4,0.3],[-34,1.9,2.6,0.5]];

// ---------- Hauptflügel (V, oberflächendurchstoßend) ----------
mf_x   = [0,12];     // Profiltiefe: Hinterkante, Vorderkante
mf_z   = -19;        // Höhe der Flügelwurzel (Hinterkante)
mf_span= 22;         // Länge je Flügel entlang der V-Schenkel
mf_dih = 30;         // V-Stellung (Grad über der Waagerechten)
mf_aoa = 6;          // Anstellwinkel (Grad)
mf_le  = 1.7; mf_te = 0.8;   // Kantenstärke vorne/hinten
strut_t = 2.4;       // Stegdicke

// ---------- Höhenflosse hinten (waagerecht, voll getaucht) ----------
rf_x   = [-23,-15]; rf_z = -19; rf_span = 8.5; rf_aoa = 3; rf_t = 1.4;
rstrut_t = 2.0;

// ---------- Draht, Stifte, Luftkammern ----------
wire_d = 1.3;
wpath = [[40,0],[-40,0]];          // gerader Durchgangsdraht: Nasenöse – Schwanzöse
pins = [[26,-3.6],[-21.5,1.8]]; pin_d = 1.95;
room_x = [-19,21]; room_gap = 1.25; room_k = 1.45;
steel = [[10,-4.6,5]];            // Stahlkugel Ø5 tief: Rollstabilität in Ruhe

module ell(p,k=0) translate([p[0],0,p[3]]) scale([3.2,max(p[1]-k,0.1),max(p[2]-k,0.1)]) sphere(r=1);
module chain(k=0) for (i=[0:len(prof)-2]) hull() { ell(prof[i],k); ell(prof[i+1],k); }
module seg(p,q,d) hull() { translate([p[0],0,p[1]]) sphere(d=d,$fn=16); translate([q[0],0,q[1]]) sphere(d=d,$fn=16); }
module ball(p,d) translate(p) sphere(d=d,$fn=12);

// Flügel als Keil zwischen dicker Vorderkante und dünner Hinterkante
module wing(root_te, root_le, dir, span, le, te) hull() {
  ball(root_le,le); ball(root_le+span*dir,le); ball(root_te,te); ball(root_te+span*dir,te); }
module main_foil() {
  te=[mf_x[0],0,mf_z]; le=[mf_x[1],0,mf_z+(mf_x[1]-mf_x[0])*tan(mf_aoa)];
  for (s=[-1,1]) wing(te,le,[0,s*cos(mf_dih),sin(mf_dih)],mf_span,mf_le,mf_te);
  // Steg: vom Bauch bis zur Wurzel, stromlinig (dicke Vorderkante)
  hull() { for (z=[mf_z, -3]) { translate([mf_x[1]-1.5,0,z]) rotate([0,0,0]) scale([1.5,strut_t/2,1]) sphere(r=1,$fn=16);
                                translate([mf_x[0]+0.5,0,z]) scale([0.5,0.4,1]) sphere(r=1,$fn=12); } }
}
module rear_foil() {
  te=[rf_x[0],0,rf_z]; le=[rf_x[1],0,rf_z+(rf_x[1]-rf_x[0])*tan(rf_aoa)];
  for (s=[-1,1]) wing(te,le,[0,s,0],rf_span,rf_t,0.7);
  hull() { for (z=[rf_z, -2]) { translate([rf_x[1]-1.2,0,z]) scale([1.2,rstrut_t/2,1]) sphere(r=1,$fn=16);
                                translate([rf_x[0]+0.5,0,z]) scale([0.5,0.35,1]) sphere(r=1,$fn=12); } }
}
module rooms() intersection() { chain(room_k);
  union() { translate([room_x[0],-50,room_gap]) cube([room_x[1]-room_x[0],100,50]);
            translate([room_x[0],-50,-50]) cube([room_x[1]-room_x[0],100,50-room_gap]); } }
module wire(e=0) for (i=[0:len(wpath)-2]) seg(wpath[i], wpath[i+1], wire_d+e);
module holes() { rooms(); wire(); pins_(); for (b=steel) translate([b[0],0,b[1]]) sphere(d=b[2]+0.3,$fn=32); }
module pins_() for (p=pins) translate([p[0],0,p[1]]) rotate([90,0,0]) cylinder(d=pin_d,h=60,center=true,$fn=16);
// Stahlkugel-Tasche darf nicht in die Luftkammer ragen -> Kugelsitz umschließen
module ballseat() for (b=steel) translate([b[0],0,b[1]]) sphere(d=b[2]+2.8,$fn=32);
module body() difference() { union() { chain(); main_foil(); rear_foil(); difference(){ ballseat(); } }
                             rooms_cut(); wire(); pins_(); for (b=steel) translate([b[0],0,b[1]]) sphere(d=b[2]+0.3,$fn=32); }
module rooms_cut() difference() { rooms(); ballseat(); }
module half(r) intersection() { body(); translate([-100, r ? -50 : 0, -50]) cube([200,50,100]); }
module loop_xz(c,r) translate([c[0],0,c[1]]) rotate([90,0,0]) rotate_extrude($fn=24) translate([r,0]) circle(d=1.1,$fn=10);
module wire_all() { wire(); loop_xz([40+2.4,0],2.4); loop_xz([-40-2.4,0],2.4); }

if (part=="right") rotate([-90,0,0]) half(true);
if (part=="left")  rotate([90,0,0])  half(false);
if (part=="all")  { color("SeaGreen") body(); color("Silver") wire_all(); }
if (part=="cut")  { color("SeaGreen") half(false); color("Silver") wire_all(); }
