// 038 – Wirbelringkanone
// Ein Twitchbait, der bei jedem Rutenschlag einen WIRBELRING ("Rauchring" unter Wasser) nach hinten schießt.
// Im Körper liegt eine schwere Kugel als Trägheitskolben in einer leicht geneigten Bohrung.
// Ruck nach vorn -> die Kugel bleibt zurück, drückt das Wasser hinter sich durch eine scharfkantige
// Heckdüse -> ein kurzer Wasserstoß, dessen Hub/Düsen-Verhältnis L/D ≈ 4 genau der "Formationszahl"
// entspricht (Gharib et al. 1998): Bei L/D ≈ 4 entsteht ein einzelner, maximal kräftiger Wirbelring
// ohne nachlaufenden Strahl. Der Ring wandert mehrere Körperlängen weit und trifft einen Nachläufer
// als deutlicher Druckpuls im Seitenlinienorgan. In der Pause rollt die Kugel durch die Neigung
// zurück nach vorn und saugt die Kammer langsam (wirbelarm) über dieselbe Düse wieder voll.
// Lizenz: CC BY-SA 4.0
//
// Koordinaten = Wasserlage: x nach vorn, z nach oben, Teilungsebene y = 0.

part = "all";   // "all" | "right" | "left" | "cut"
$fn = 48;

// [x, halbe Breite, halbe Höhe, z-Mitte]
prof = [[41,3.5,5,-1],[34,6,9,-1],[22,7,11.5,-1],[6,7.3,12,-0.5],[-10,7,11,0],[-24,5.8,8,0.5],[-34,4.6,5.8,1],[-38,4.4,4.6,1]];

// ---------- Kanone ----------
ball_d  = 10;                  // Kolbenkugel (Stahl 4,1 g oder Wolfram 10,1 g)
bore_d  = ball_d + 0.4;        // Bohrung
stroke  = 6;                   // Kolbenhub
bore_x  = [4, 4 - ball_d - stroke];   // Bohrung von x=4 bis x=-12
incl    = 10;                  // Neigung: vorn tiefer -> Kugel rollt in der Pause nach vorn
z_bf    = -1;                  // Bohrungsachse vorn (z)
function bz(x) = z_bf + (bore_x[0]-x)*tan(incl);
cone_l  = 6;                   // Übergangskegel Bohrung -> Düse
noz_d   = 5.5;                 // Düsendurchmesser D
noz_z   = 1;
x_tail  = -41.2;
vent    = [[3.4, bz(3.4)+2.8], [9.5, 14]];   // Entlüftung vorn (Ansaugen/Ausstoßen hinter der Kugel)
vent_d  = 3;

// ---------- Draht, Ballast, Luft, Stifte ----------
wire_d = 1.3;
wmain  = [[47,-4],[34,-4],[28,-9],[-4,-9],[-16,-6.5],[-25,-4.8]];
eyes   = [14, -16];            // Bauchösen (x)
balls  = [[12,-4.5,5],[18,-4.5,5]];   // Wolfram Ø5
air    = [[11.5,32],0.5]; air_k = 2.4;
pins   = [[38,1],[25,-6],[-19,6],[-6,8.2]]; pin_d = 1.95;

module ell(p,k=0) translate([p[0],0,p[3]]) scale([3.2,max(p[1]-k,0.1),max(p[2]-k,0.1)]) sphere(r=1);
module chain(k=0) for (i=[0:len(prof)-2]) hull() { ell(prof[i],k); ell(prof[i+1],k); }
module seg(p,q,d) hull() { translate([p[0],0,p[1]]) sphere(d=d,$fn=16); translate([q[0],0,q[1]]) sphere(d=d,$fn=16); }
module disc(x,z,d) translate([x,0,z]) rotate([0,90,0]) cylinder(d=d,h=0.01,center=true);

module cannon() {
    // Bohrung (geneigt)
    hull() { disc(bore_x[0], bz(bore_x[0]), bore_d); disc(bore_x[1], bz(bore_x[1]), bore_d); }
    // Kegel zur Düse
    hull() { disc(bore_x[1]+0.01, bz(bore_x[1]), bore_d); disc(bore_x[1]-cone_l, noz_z, noz_d); }
    // Düsenrohr bis zum Heck (scharfkantiger Austritt)
    translate([x_tail-1, 0, noz_z]) rotate([0,90,0]) cylinder(d=noz_d, h=bore_x[1]-cone_l-x_tail+1.01);
    // Entlüftung vorn
    seg(vent[0], vent[1], vent_d);
}
module wire(e=0) {
    for (i=[0:len(wmain)-2]) seg(wmain[i], wmain[i+1], wire_d+e);
    seg([eyes[0],-9],[eyes[0],-16], wire_d+e); seg([eyes[1],-6.5],[eyes[1],-14], wire_d+e);
}
module ballholes() for (b=balls) translate([b[0],0,b[1]]) sphere(d=b[2]+0.3,$fn=32);
module airroom() intersection() { chain(air_k); translate([air[0][0],-30,air[1]]) cube([air[0][1]-air[0][0],60,40]); }
module pinholes() for (p=pins) translate([p[0],0,p[1]]) rotate([90,0,0]) cylinder(d=pin_d,h=40,center=true,$fn=16);
module body() difference() { chain(); cannon(); wire(); ballholes(); airroom(); pinholes(); }
module right_half() intersection() { body(); translate([-100,-50,-50]) cube([200,50,100]); }
module left_half()  intersection() { body(); translate([-100,0,-50])   cube([200,50,100]); }

if (part=="right") rotate([-90,0,0]) right_half();
if (part=="left")  rotate([90,0,0])  left_half();
if (part=="all")   { color("Khaki") body(); color("Silver") wire(); }
if (part=="cut")   { color("Khaki") left_half();
                     color("SteelBlue") translate([bore_x[0]-ball_d/2-0.2,0,bz(bore_x[0]-ball_d/2)-0.2+0.0]) sphere(d=ball_d);
                     color("SteelBlue",0.35) translate([bore_x[0]-ball_d/2-stroke,0,bz(bore_x[0]-ball_d/2-stroke)]) sphere(d=ball_d);
                     for (b=balls) color("DimGray") translate([b[0],0,b[1]]) sphere(d=b[2]);
                     color("Silver") wire(); }
