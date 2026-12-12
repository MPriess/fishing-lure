// 036 – Blasenglocke
// Ein sinkender Lipless-Vibe mit einer nach unten offenen Luftkammer ("umgedrehte Flasche"):
// Die Luft bleibt beim Führen in der Kammer, nur ein senkrechter Hals verbindet sie mit dem
// Wasser. Luftpolster + Wasserpfropfen im Hals bilden einen Unterwasser-Resonator (Blasen-/
// Helmholtz-Resonanz, wie eine Schwimmblase). Eine Stahlkugel IN der Luftkammer schlägt bei
// jedem Vibrationsausschlag gegen die Kammerwände und regt die Blase an. Luftblasen sind die
// wirksamsten Schallstrahler unter Wasser (Monopol) – die Rassel wird zum tiefen "Wummern".
// Bonus: Weil die Luft mit der Tiefe zusammengedrückt wird, steigt der Ton mit der Tiefe.
// Lizenz: CC BY-SA 4.0
//
// Koordinaten = Wasserlage: x nach vorn, z nach oben, Teilungsebene y = 0.

part = "all";   // "all" | "right" | "left" | "cut"
$fn = 40;

prof = [[34,2.5,5],[28,5.5,10],[14,7,13],[-4,7,12.5],[-20,5,9],[-30,3,5.5],[-36,2,3.5]];
wall = 1.4;

// Luftkammer (Glocke) und Hals
cav_x = [-14, 4]; cav_y = 3.2; cav_z = [-4, 7];
neck_x = -6; neck_d = 4.0;         // Halsdurchmesser: setzt die Tonhöhe
chim_h = 3;                         // Hals ragt 3 mm in die Kammer (Kugel kann ihn nicht verschließen)
chim_wall = 1.0;
rball_d = 6;                        // Rasselkugel Stahl Ø6 (in der Luftkammer)

// Draht, Gewicht, Stifte
wire_d = 1.3;
wfront = [[12,19],[12,-7],[7,-7]];  // Rückenöse (Schnur) -> Bauchöse
belly_x = 7;
wtail = [[-21,-2.5],[-39,-0.3]];    // Schwanzöse (verankert)
balls = [[18,-6.5,6],[24,-5.5,6]];   // 2× Wolfram Ø6 im Kinn
pins = [[26,4],[-26,2],[0,-9],[10,8],[-22,-6]]; pin_d = 1.95;

module ell(p,k=0) translate([p[0],0,0]) scale([3.2,max(p[1]-k,0.1),max(p[2]-k,0.1)]) sphere(r=1);
module chain(k=0) for (i=[0:len(prof)-2]) hull() { ell(prof[i],k); ell(prof[i+1],k); }
module rbox(x,y,z,r=1.5) hull() for (a=[x[0]+r,x[1]-r], b=[-y+r,y-r], c=[z[0]+r,z[1]-r]) translate([a,b,c]) sphere(r=r,$fn=16);
module wpath(p,e) for (i=[0:len(p)-2]) hull() { translate([p[i][0],0,p[i][1]]) sphere(d=wire_d+e,$fn=12); translate([p[i+1][0],0,p[i+1][1]]) sphere(d=wire_d+e,$fn=12); }
module wire(e=0) { wpath(wfront,e); wpath([[belly_x,-7],[belly_x,-20]],e); wpath(wtail,e); wpath([[-21,-2.5],[-21,-6.5]],e); }
module cavity(e=0) difference() {
    rbox([cav_x[0]-e/2, cav_x[1]+e/2], cav_y+e/2, [cav_z[0]-e/2, cav_z[1]+e/2]);
    if (e==0) translate([neck_x,0,cav_z[0]-1]) cylinder(d=neck_d+2*chim_wall, h=chim_h+1);   // Kamin
}
module neck(e=0) translate([neck_x,0,-30]) cylinder(d=neck_d+e, h=30+cav_z[0]+chim_h+0.01);
module pinholes(e=0) for (p=pins) translate([p[0],0,p[1]]) rotate([90,0,0]) cylinder(d=pin_d+e, h=30, center=true, $fn=16);
module ballholes(e=0) for (b=balls) translate([b[0],0,b[1]]) sphere(d=b[2]+0.3+e, $fn=32);

module body() difference() { chain(); cavity(); neck(); wire(); pinholes(); ballholes(); }
module right_half() intersection() { body(); translate([-100,-50,-50]) cube([200,50,100]); }
module left_half()  intersection() { body(); translate([-100,0,-50])   cube([200,50,100]); }

if (part=="right") rotate([-90,0,0]) right_half();
if (part=="left")  rotate([90,0,0])  left_half();
if (part=="all")   color("Gold") body();
if (part=="cut")   { color("Gold") intersection() { body(); translate([-100,0,-50]) cube([200,50,100]); }
                     color("LightCyan",0.6) translate([cav_x[0]+1,0.01,cav_z[0]+chim_h+0.5]) cube([cav_x[1]-cav_x[0]-2, 0.01, cav_z[1]-cav_z[0]-chim_h-1.5]);
                     color("SteelBlue") translate([-11,0,-0.5]) sphere(d=rball_d);
                     for (b=balls) color("SteelBlue") translate([b[0],0,b[1]]) sphere(d=b[2]); }
