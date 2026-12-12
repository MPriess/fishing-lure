// 033 – Stimmzunge
// Ein sinkender Stick-Bait mit einer DURCHSCHLAGZUNGE wie in einer Mundharmonika.
// Staudruck am Maul drückt Wasser in eine Vorkammer; deren Boden ist eine Stimmplatte mit
// Schlitz, über dem eine dünne PETG-Zunge liegt. Die Leckströmung durch den Spalt facht die
// Zunge zur Eigenschwingung an (Durchschlagzungen-Instabilität) – sie schwingt durch den
// Schlitz und erzeugt einen REINEN TON bei ihrer Eigenfrequenz, ≈150–300 Hz: genau dort, wo
// Barsch, Hecht und Karpfenartige am besten hören. Ton wählbar über die Zungenlänge.
// Lizenz: CC BY-SA 4.0
//
// Koordinaten = Wasserlage: x nach vorn, z nach oben, Teilungsebene y = 0.

part = "all";   // "all" | "right" | "left" | "plate" | "reed" | "cut"
$fn = 40;

prof = [[33,4,5],[26,7.5,9],[12,8.5,11],[-4,8,10],[-18,5.5,7.5],[-30,2.5,3.5]];
wall = 1.4;

// ---------- Stimmplatte und Zunge ----------
reed_L = 14;            // freie Zungenlänge  (12 / 14 / 17 mm  ->  ≈ 295 / 217 / 142 Hz in PETG)
reed_w = 4;             // Zungenbreite
reed_t = 0.5;           // Zungendicke
set_h  = 0.4;           // "Aufbiegung": Ruhespalt Zunge über Platte
gap    = 0.15;          // Spiel Zunge-Schlitz je Seite
pl_t   = 1.2;           // Plattendicke
z_p    = -3;            // Oberkante Platte
root_x = 3.5;           // Einspannstelle der Zunge
pl_x   = [-1, 23];      // Plattenlänge
pl_y   = 5;             // halbe Plattenbreite
tab_L  = root_x - pl_x[0];      // Zungenfuß (eingespannt)
ppins  = [[0.9,2.6],[0.9,-2.6]]; // Stifte Fuß/Platte (x,y)

// ---------- Kanäle ----------
inlet_d = 3.5; inlet_z = 0.7;
plen_x = [1, 22]; plen_y = 3.2; plen_z = [z_p, 3];
dn_x = [3, 21]; dn_y = 2.6; dn_z = [-7.2, z_p - pl_t];
port_x = [8, 15]; port_d = 3; port_z = -5.8;

// ---------- Draht, Gewicht, Stifte ----------
wire_d = 1.3;
wpath = [[29,14],[26,6],[-10,6],[-34,0.5]];   // Stirnöse oben am Kopf (wie bei Lipless-Ködern)
eyes_x = [-10];         // Bauchöse
balls = [[-6.2,-5.1,6],[25.5,-5.0,5]];   // Wolfram Ø6 hinten, Ø5 vorn (x,z,d)
pins = [[30,-3.3],[-15,3.5],[-22,-1.5],[-15,-5]]; pin_d = 1.95;

module ell(p,k=0) translate([p[0],0,0]) scale([3.2,max(p[1]-k,0.1),max(p[2]-k,0.1)]) sphere(r=1);
module chain(k=0) for (i=[0:len(prof)-2]) hull() { ell(prof[i],k); ell(prof[i+1],k); }
module rbox(x,y,z,r=1) hull() for (a=x, b=[-y+r,y-r], c=[z[0]+r,z[1]-r]) translate([a,b,c]) sphere(r=r,$fn=16);
module wseg(a,b,e) hull() { translate([a[0],0,a[1]]) sphere(d=wire_d+e,$fn=12); translate([b[0],0,b[1]]) sphere(d=wire_d+e,$fn=12); }
module wire(e=0) {
    for (i=[0:len(wpath)-2]) wseg(wpath[i], wpath[i+1], e);
    for (x=eyes_x) wseg([x,6],[x,-20],e);
}
module inlet(e=0) translate([plen_x[1]-1,0,inlet_z]) rotate([0,90,0]) cylinder(d=inlet_d+e, h=25);
module plenum(e=0) rbox([plen_x[0]-e/2, plen_x[1]+e/2], plen_y+e/2, [plen_z[0]-e/2, plen_z[1]+e/2], 1);
module downstream(e=0) union() {
    rbox([dn_x[0]-e/2, dn_x[1]+e/2], dn_y+e/2, [dn_z[0]-e/2, dn_z[1]+e/2+0.01], 0.8);
    for (x=port_x) translate([x,0,port_z]) rotate([90,0,0]) cylinder(d=port_d+e, h=30, center=true);
}
module plate_pocket(e=0) translate([pl_x[0]-0.15-e/2, -pl_y-0.15-e/2, z_p-pl_t-0.15-e/2]) cube([pl_x[1]-pl_x[0]+0.3+e, 2*pl_y+0.3+e, pl_t+0.3+e]);
module pinholes(e=0) for (p=pins) translate([p[0],0,p[1]]) rotate([90,0,0]) cylinder(d=pin_d+e, h=30, center=true, $fn=16);
module ballholes(e=0) for (b=balls) translate([b[0],0,b[1]]) sphere(d=b[2]+0.3+e, $fn=32);

module holes() { wire(); inlet(); plenum(); downstream(); plate_pocket(); pinholes(); ballholes(); }
module keepout() {
    wire(2*wall); inlet(2*wall); plenum(2*wall); downstream(2*wall); plate_pocket(2*wall);
    pinholes(2*wall); ballholes(2*wall);
    translate([30,-50,-50]) cube([100,100,100]);      // Nase massiv
    translate([-100,-50,-50]) cube([77,100,100]);     // Schwanz massiv (x < -23)
    translate([5,-50,-50]) cube([13,100,46]);          // um die Auslässe kein Luftsplitter
}
module air() difference() { chain(wall); keepout(); }
module body() difference() { chain(); holes(); air(); }
module right_half() intersection() { body(); translate([-100,-50,-50]) cube([200,50,100]); }
module left_half()  intersection() { body(); translate([-100,0,-50])   cube([200,50,100]); }

// Stimmplatte (Wasserlage): Oberkante bei z_p
module plate() difference() {
    translate([pl_x[0], -pl_y, z_p-pl_t]) cube([pl_x[1]-pl_x[0], 2*pl_y, pl_t]);
    translate([root_x, -(reed_w/2+gap), z_p-pl_t-1]) cube([reed_L+0.3, reed_w+2*gap, pl_t+2]);
    for (p=ppins) translate([p[0],p[1],z_p-5]) cylinder(d=pin_d, h=10, $fn=16);
}
// Zunge (Wasserlage): Fuß liegt auf der Platte, Zunge schwebt set_h darüber
module reed() difference() {
    union() {
        translate([pl_x[0], -pl_y, z_p]) cube([tab_L, 2*pl_y, reed_t+set_h]);
        translate([root_x-0.01, -reed_w/2, z_p+set_h]) hull() {
            cube([0.01, reed_w, reed_t]);
            translate([reed_L-reed_w/2, reed_w/2, 0]) cylinder(d=reed_w, h=reed_t);
        }
    }
    for (p=ppins) translate([p[0],p[1],z_p-5]) cylinder(d=pin_d, h=10, $fn=16);
}

if (part=="right") rotate([-90,0,0]) right_half();
if (part=="left")  rotate([90,0,0])  left_half();
if (part=="plate") translate([0,0,-(z_p-pl_t)]) plate();
if (part=="reed")  translate([0,0,z_p+reed_t+set_h]) rotate([180,0,0]) reed();   // Zunge liegt auf dem Druckbett
if (part=="all")   { color("Khaki") body(); }
if (part=="cut")   { color("Khaki") intersection() { body(); translate([-100,0,-50]) cube([200,50,100]); }
                     color("SlateGray") plate(); color("Gold") reed();
                     for (b=balls) color("SteelBlue") translate([b[0],0,b[1]]) sphere(d=b[2]); }
