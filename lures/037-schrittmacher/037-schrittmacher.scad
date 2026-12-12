// 037 – Schrittmacher
// Ein Propeller-Köder, dessen gleichmäßige Propellerdrehung über ein MALTESERKREUZGETRIEBE
// (Genfer Getriebe, 4 Schlitze) in eine ruckartige Schrittbewegung übersetzt wird:
// Die Schwanzflosse steht 3/4 der Zeit still und schnappt dann in 1/4 Umdrehung um 90° weiter –
// aufrecht, flach, aufrecht, flach ... Aus gleichmäßigem Einholen wird ein Stop-and-Go-Signal
// mit Blitz (Flosse breitseits) und Pause (Flosse flach) – ohne dass der Angler etwas tun muss.
// Takt ∝ Einholtempo (etwa 1–4 Schritte/s).
// Lizenz: CC BY-SA 4.0
//
// Koordinaten = Wasserlage: x nach vorn, z nach oben, Teilungsebene y = 0.

part = "all";   // "all" | "right" | "left" | "rotor1" | "rotor2" | "cut" | "mech"
$fn = 48;

// ---------- Körper ----------
// [x, halbe Breite, halbe Höhe, z-Mitte]
prof = [[40,3.5,5.5,-2.5],[32,7.5,11,-1],[18,9.5,14,1],[-2,10,14.5,1],[-16,8.5,12,1.5],[-30,5.5,8,3],[-38,3.5,5,4]];
x_nose = 43.2; x_tail = -41.2;

// ---------- Maltesergetriebe ----------
z_d = -3;            // Antriebsachse (= fester Schnurdraht)
z_w = 5;             // Abtriebsachse (Malteserrad + Flosse)
c   = z_w - z_d;     // Achsabstand 8
nsl = 4;             // Schlitzzahl
a   = c*sin(180/nsl);  // Kurbelradius 5,66
Rs  = c*cos(180/nsl);  // Radius Schlitzmündung 5,66
Ro  = Rs + 0.45;       // Außenradius Rad
pin_d = 1.8; w_s = pin_d + 0.4;
r_l = 3.4;           // Sperrscheibe
gap = 0.3;
t_w  = [-1.5, 1.5];  // Ebene Rad + Sperrscheibe (x)
t_bk = [-2.7, -1.5]; // Rückwand des Rades
t_cr = [ 2.1, 3.6];  // Kurbelarm
ch_x = [-3.3, 4.2];  // Getriebefenster im Körper
hub_d = 3.5; hub_cl = 0.5;
wire_d = 1.2; bore_d = 1.6;

// Propeller (vorn, auf dem Draht drehend) – hohe Steigung = langsame Drehung
bead_x = [43.4, 46.4]; bead_d = 3.2;
prop_x = [46.4, 54.4]; prop_R = 9.5; prop_n = 3; prop_twist = 24; // Steigung ≈ 360/24*8 = 120 mm
// Flosse (hinten, auf Rotor 2)
fin_x0 = x_tail - 0.4;

// ---------- Draht, Gewicht, Luft, Stifte ----------
wpath_pts = [[56,z_d],[-12,z_d],[-12,-15]];   // Schnuröse vorn -> Achse -> Bauchöse
wanchor   = [[-12,z_d],[-21,z_d]];
balls = [[10,-8.6,5],[18,-8.6,5],[25,-7.4,5]];   // Wolfram Ø5
air  = [[6.5,30],[0.6]]; air_k = 2.4;        // Luftkammer im Kopf oben: x-Bereich, Unterkante z; Wand
pins = [[34,2.5],[30.5,-7.5],[-22,9.3],[-26,-3.5],[-8,-9]]; pin_d2 = 1.95;

// ---------- Hilfsmodule ----------
module ell(p,k=0) translate([p[0],0,p[3]]) scale([3.2,max(p[1]-k,0.1),max(p[2]-k,0.1)]) sphere(r=1);
module chain(k=0) for (i=[0:len(prof)-2]) hull() { ell(prof[i],k); ell(prof[i+1],k); }
// 2D (u=y, v=z) entlang x extrudieren, von x0 bis x1
module ax(x0,x1,zc) multmatrix([[0,0,1,x0],[1,0,0,0],[0,1,0,zc],[0,0,0,1]]) linear_extrude(height=x1-x0) children();
module wseg(p,q,e) hull() { translate([p[0],0,p[1]]) sphere(d=wire_d+e,$fn=12); translate([q[0],0,q[1]]) sphere(d=wire_d+e,$fn=12); }
module wire(e=0) { for (i=[0:len(wpath_pts)-2]) wseg(wpath_pts[i],wpath_pts[i+1],e); wseg(wanchor[0],wanchor[1],e); }
module rbox(x,y,z,r=1.5) hull() for (p=[x[0]+r,x[1]-r], q=[-y+r,y-r], s=[z[0]+r,z[1]-r]) translate([p,q,s]) sphere(r=r,$fn=16);

// ---------- Rotor 1: Propeller + Nabe + Antriebsrad (Kurbel mit Stift, Sperrscheibe) ----------
function dir(t) = [cos(t), sin(t)];
module locking2d(phi) difference() { circle(r=r_l); translate(c*dir(phi)) circle(r=Ro+gap+0.1); }
module rotor1(phi=-90) difference() {
    union() {
        ax(t_w[0]+0.3, t_w[1], z_d) locking2d(phi);
        ax(t_w[1]-0.01, t_cr[0]+0.01, z_d) circle(d=hub_d);
        ax(t_cr[0], t_cr[1], z_d) hull() { circle(d=hub_d); translate(a*dir(phi)) circle(d=pin_d+1.6); }
        ax(t_w[0]+0.3, t_cr[1], z_d) translate(a*dir(phi)) circle(d=pin_d);
        ax(t_cr[1]-0.01, prop_x[1], z_d) circle(d=hub_d);
        // Propellerblätter: verdrillte Rechteckstreifen
        multmatrix([[0,0,1,prop_x[0]],[1,0,0,0],[0,1,0,z_d],[0,0,0,1]])
            linear_extrude(height=prop_x[1]-prop_x[0], twist=prop_twist, slices=16)
                for (k=[0:prop_n-1]) rotate(k*360/prop_n+phi) translate([hub_d/2-0.4,-0.6]) square([prop_R-hub_d/2+0.4,1.2]);
    }
    ax(-10, 70, z_d) circle(d=bore_d, $fn=16);
}

// ---------- Rotor 2: Malteserrad + Rückwand + Nabe + Flosse ----------
module wheel2d(psi) difference() {
    circle(r=Ro);
    for (k=[0:nsl-1]) rotate(psi+k*360/nsl) {
        translate([c-a-pin_d/2-0.4, -w_s/2]) square([Ro, w_s]);
    }
    for (k=[0:nsl-1]) rotate(psi+180/nsl+k*360/nsl) translate([c,0]) circle(r=r_l+gap);
}
module hull_fin() translate([0,0,z_w]) rotate([90,0,0]) linear_extrude(height=1.2, center=true)
    polygon([[fin_x0,1.75],[fin_x0-4,3],[fin_x0-14,8.5],[fin_x0-16.5,8.5],[fin_x0-12,0],[fin_x0-16.5,-8.5],[fin_x0-14,-8.5],[fin_x0-4,-3],[fin_x0,-1.75]]);
module rotor2(psi=45, finrot=0) {
    ax(t_w[0], t_w[1], z_w) wheel2d(psi);
    ax(t_bk[0], t_w[0]+0.01, z_w) circle(r=Ro);
    ax(fin_x0-3, t_bk[0]+0.01, z_w) circle(d=hub_d);
    translate([0,0,z_w]) rotate([finrot,0,0]) translate([0,0,-z_w]) hull_fin();
}

// ---------- Körper ----------
module window() translate([ch_x[0],-30,-10.4]) cube([ch_x[1]-ch_x[0], 60, 22.4]);
module grooves() {
    ax(ch_x[1]-0.1, 60, z_d) circle(d=hub_d+hub_cl, $fn=24);        // Nabe Rotor 1
    ax(-60, ch_x[0]+0.1, z_w) circle(d=hub_d+hub_cl, $fn=24);       // Nabe Rotor 2
}
module ballholes(e=0) for (b=balls) translate([b[0],0,b[1]]) sphere(d=b[2]+0.3+e, $fn=32);
module airroom() intersection() { chain(air_k); translate([air[0][0],-30,air[1][0]]) cube([air[0][1]-air[0][0],60,40]); }
module pinholes(e=0) for (p=pins) translate([p[0],0,p[1]]) rotate([90,0,0]) cylinder(d=pin_d2+e, h=40, center=true, $fn=16);
module body() difference() { chain(); window(); grooves(); wire(); ballholes(); airroom(); pinholes(); }
module right_half() intersection() { body(); translate([-100,-50,-50]) cube([200,50,100]); }
module left_half()  intersection() { body(); translate([-100,0,-50])   cube([200,50,100]); }

// Darstellung: Mitte der Rast (Kurbel zeigt vom Rad weg nach unten, Sperrscheibe liegt im Rad-Bogen).

if (part=="right")  rotate([-90,0,0]) right_half();
if (part=="left")   rotate([90,0,0])  left_half();
if (part=="rotor1") rotate([0,-90,0]) translate([-t_w[0]-0.3,0,-z_d]) rotor1();       // Sperrscheibe auf dem Bett
if (part=="rotor2") rotate([0,90,0]) translate([-t_w[1],0,-z_w]) rotor2();       // Rad auf dem Bett (Front nach unten)
if (part=="all")    { color("SeaGreen") body(); color("Gold") rotor1(); color("Orange") rotor2(); color("Silver") wire(); }
if (part=="cut")    { color("SeaGreen") right_half(); color("Gold") rotor1(); color("Orange") rotor2();
                      color("Silver") wire(); for (b=balls) color("SteelBlue") translate([b[0],0,b[1]]) sphere(d=b[2]); }
if (part=="mech")   { color("SeaGreen") intersection() { body(); translate([-100,-50,-50]) cube([100+ch_x[0]+0.5,100,100]); }
                      color("Gold") intersection() { rotor1(); translate([-50,-50,-50]) cube([50+t_cr[1]+0.1,100,100]); }
                      color("Orange") rotor2(); color("Silver") wire(); }
