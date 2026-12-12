// 034 – Knallkrebs
// Ein Krebs-Jig mit einer Schnappschere nach dem Vorbild des Pistolenkrebses (Alpheidae).
// Die Schnur ist am oberen Hebelarm des beweglichen Scherenfingers (Dactylus) befestigt.
// Ein kleiner Magnet hält die Schere OFFEN. Beim Einholen reicht der Zug nicht, um die
// Haltekraft zu überwinden – die Schere bleibt offen. Ein kräftiger Rutenruck überwindet den
// Magneten schlagartig: Die Schere schnappt zu, ein Kolben am Finger fährt in eine Pfanne im
// Unterkiefer und schießt einen Wasserstrahl aus der Kinndüse – ein hörbarer „Plopp".
// In der Pause öffnet eine TPU-Feder die Schere wieder bis zum Magneten.
// Lizenz: CC BY-SA 4.0
//
// Koordinaten = Wasserlage: x nach vorn, z nach oben, Teilungsebene y = 0.

part = "all";   // "all" | "right" | "left" | "dactyl" | "opener" | "cut"
$fn = 40;

prof = [[30,5,6.5],[24,8,9.5],[12,8.5,10],[0,7,8],[-12,5,6],[-24,3.5,4],[-32,2,2.5]];
wall = 1.4;

// ---------- Schere ----------
P = [18, 3];            // Drehpunkt (x,z), Stift quer (y)
pivot_d = 1.55;         // für Stahlstift Ø1,5
dac_t = 5.0;            // Fingerdicke (y)
slot_w = 5.4;           // Schlitzbreite
slot_x0 = 9.5;          // Schlitz-Rückwand
a_open = -35;           // Öffnungswinkel
z_floor = P[1] - 3.15;  // Schlitzboden (Magnet-Anschlag offen)
plg = [9, 3.0];         // Kolben: Abstand vom Drehpunkt, Ø
mag_d = 3; mag_h = 2;   // Magnet Ø3×2 (N52), zwei Stück
spur = [-3.6, 1.36, 2.2]; // Sporn hinter dem Drehpunkt (lokal x,z,r): trägt den Haltemagneten

// ---------- Kinn, Draht, Gewicht ----------
jet_d = 1.6;
wire_d = 1.3;
wpath = [[14,-3.8],[-34,0]];
eyes_x = [2];
balls = [[6,-4.6,6],[-6,-3.0,5]];      // Wolfram (x,z,Ø)
pins = [[2,4.5],[-14,2.5],[-18,-1.2],[8,-7.2]]; pin_d = 1.95;

module ell(p,k=0) translate([p[0],0,0]) scale([3.2,max(p[1]-k,0.1),max(p[2]-k,0.1)]) sphere(r=1);
module chain(k=0) for (i=[0:len(prof)-2]) hull() { ell(prof[i],k); ell(prof[i+1],k); }
module c2(p,r) translate([p[0],0,p[1]]) rotate([90,0,0]) cylinder(r=r, h=dac_t, center=true);

// Dactylus in lokalen Koordinaten (Drehpunkt = Ursprung, geschlossene Stellung)
module dactyl_local() difference() {
    union() {
        hull() { c2([0,0],3); c2([0,7],2.6); }          // Hebelarm (Schnur oben)
        hull() { c2([0,0],3); c2([13,-1],1.8); }        // Finger
        hull() { c2([0,0],3); c2([spur[0],spur[1]],spur[2]); }   // Sporn mit Magnet
        translate([plg[0],0,-1]) mirror([0,0,1]) cylinder(d=plg[1], h=4.2);   // Kolben
    }
    rotate([90,0,0]) cylinder(d=pivot_d, h=10, center=true);
    translate([0,0,7]) rotate([90,0,0]) cylinder(d=2.0, h=10, center=true);   // Öse für Sprengring
    // Magnetsitz im Sporn: Achse zeigt in offener Stellung senkrecht nach unten
    translate([spur[0],0,spur[1]]) rotate([0,-a_open,0]) translate([0,0,-spur[2]-0.01]) cylinder(d=mag_d+0.15, h=mag_h+0.1);
}
module dactyl_at(a) translate([P[0],0,P[1]]) rotate([0,a,0]) dactyl_local();
function rot(p,a) = [p[0]*cos(a)+p[1]*sin(a), -p[0]*sin(a)+p[1]*cos(a)];
mag_open = rot([spur[0],spur[1]], a_open) + P;   // Spornmitte in offener Stellung

module slot() {
    translate([slot_x0, -slot_w/2, z_floor]) cube([40, slot_w, 30]);
}
module sweep() for (a=[a_open:5:0]) dactyl_at(a);      // Freigang prüfen
// Pfanne = vom Kolben überstrichener Raum (+0,2 mm), nur unterhalb des Bodens
module socket() intersection() {
    union() for (a=[-14:2:0]) translate([P[0],0,P[1]]) rotate([0,a,0]) translate([plg[0],0,-1]) mirror([0,0,1]) cylinder(d=plg[1]+0.4, h=4.4);
    translate([0,-10,z_floor-10]) cube([60,20,10.05]);
}
module jet(e=0) hull() { translate([P[0]+plg[0]+0.3,0,z_floor-2.3]) sphere(d=jet_d+e,$fn=12); translate([38,0,-4.6]) sphere(d=jet_d+e,$fn=12); }
module pivot(e=0) translate([P[0],0,P[1]]) rotate([90,0,0]) cylinder(d=pivot_d+e, h=40, center=true, $fn=16);
module bodymag(e=0) translate([mag_open[0],0,z_floor-mag_h-0.1]) cylinder(d=mag_d+0.15+e, h=mag_h+0.11);
// Öffnerfeder (TPU): Fuß in Bodentasche hinter dem Kolben, Zunge schräg nach vorn-oben
op_foot = [18.7, 2.8, 3.0];   // x-Start, Länge, Tiefe
op_L = 3.6; op_ang = 60; op_t = 0.7;
module opener_pocket(e=0) {
    translate([op_foot[0]-e/2, -(slot_w-0.6)/2-0.1-e/2, z_floor-op_foot[2]-e/2]) cube([op_foot[1]+0.2+e, slot_w-0.4+e, op_foot[2]+0.1+e]);
    // Mulde, in die sich die Zunge beim Schließen flach legt
    translate([op_foot[0], -(slot_w-0.4)/2-e/2, z_floor-0.9-e/2]) cube([op_foot[1]+op_L+e, slot_w-0.4+e, 1+e]);
}
module opener() {
    translate([op_foot[0]+0.1, -(slot_w-0.6)/2, z_floor-op_foot[2]]) cube([op_foot[1], slot_w-0.6, op_foot[2]]);
    translate([op_foot[0]+op_foot[1]+0.1-op_t*sin(op_ang), -(slot_w-0.6)/2, z_floor-0.01]) rotate([0,-op_ang,0]) cube([op_L, slot_w-0.6, op_t]);
}
module wire(e=0) {
    for (i=[0:len(wpath)-2]) hull() { translate([wpath[i][0],0,wpath[i][1]]) sphere(d=wire_d+e,$fn=12); translate([wpath[i+1][0],0,wpath[i+1][1]]) sphere(d=wire_d+e,$fn=12); }
    for (x=eyes_x) hull() { translate([x,0,-3.8+(x-14)*0]) sphere(d=wire_d+e,$fn=12); translate([x,0,-20]) sphere(d=wire_d+e,$fn=12); }
}
module pinholes(e=0) for (p=pins) translate([p[0],0,p[1]]) rotate([90,0,0]) cylinder(d=pin_d+e, h=30, center=true, $fn=16);
module ballholes(e=0) for (b=balls) translate([b[0],0,b[1]]) sphere(d=b[2]+0.3+e, $fn=32);

module holes() { slot(); socket(); jet(); pivot(); bodymag(); opener_pocket(); wire(); pinholes(); ballholes(); }
module keepout() {
    translate([slot_x0-wall-3, -50, -50]) cube([100,100,100]);   // Kopf massiv
    wire(2*wall); pinholes(2*wall); ballholes(2*wall);
}
module air() difference() { chain(wall); keepout(); }
module body() difference() { chain(); holes(); air(); }
module right_half() intersection() { body(); translate([-100,-50,-50]) cube([200,50,100]); }
module left_half()  intersection() { body(); translate([-100,0,-50])   cube([200,50,100]); }

if (part=="right")  rotate([-90,0,0]) right_half();
if (part=="left")   rotate([90,0,0])  left_half();
if (part=="dactyl") translate([0,0,dac_t/2]) rotate([-90,0,0]) dactyl_local();
if (part=="opener") translate([0,0,(slot_w-0.6)/2]) rotate([90,0,0]) opener();   // auf der Seite liegend
if (part=="all")    { color("Coral") body(); color("OrangeRed") dactyl_at(a_open); }
if (part=="closed") { color("Coral") body(); color("OrangeRed") dactyl_at(0); }
if (part=="cut")    { color("Coral") intersection() { body(); translate([-100,0,-50]) cube([200,50,100]); }
                      color("OrangeRed") dactyl_at(a_open); color("OrangeRed",0.35) dactyl_at(0);
                      color("Gold") opener();
                      for (b=balls) color("SteelBlue") translate([b[0],0,b[1]]) sphere(d=b[2]); }
if (part=="clash")  { intersection() { body(); sweep(); } }
if (part=="clash2") { intersection() { opener(); dactyl_at(-6); } }
