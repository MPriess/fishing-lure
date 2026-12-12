// 040 – Schluckreflex
// Ein Köder, der seinen Lockstoff GENAU in dem Moment abgibt, in dem ein Raubfisch ihn einsaugt.
// Saugschnapper (Barsch, Schwarzbarsch, Döbel, Brassen ...) erzeugen beim Zuschnappen in Millisekunden
// einen starken Unterdruck. Im Kopf liegt eine nach unten offene Luftglocke, halb gefüllt mit flüssigem
// Lockstoff. Eine feine Kapillare (Dosiernadel) gleicht LANGSAME Druckänderungen aus (Tiefe, Strömung,
// Einholen: Zeitkonstante ≈ 50 ms) – ein mechanischer Hochpass wie beim Segelflug-Variometer.
// Nur ein SCHNELLER Druckabfall (Biss) lässt die Luft sich ausdehnen, bevor die Kapillare nachkommt:
// Das Entenschnabelventil am Kinn öffnet und spritzt einen Stoß Lockstoff ins Maul des Fisches.
// Beim normalen Führen bleibt das Ventil zu – der Lockstoff wird nicht verschwendet.
// Lizenz: CC BY-SA 4.0
//
// Koordinaten = Wasserlage: x nach vorn, z nach oben, Teilungsebene y = 0.

part = "all";   // "all" | "right" | "left" | "valve" | "cut"
$fn = 40;

prof = [[35,3.5,5,-1],[28,6.5,10,-0.5],[16,7.5,11.5,0],[0,7.5,11.5,0],[-14,6,9,0.5],[-26,4,6,1],[-34,2.5,3.5,1.5]];

// ---------- Druckglocke mit Lockstoff ----------
bell_x = [2, 23]; bell_y = 4.8; bell_z = [-4.5, 6.0]; bell_r = 2;
// Ventilsitz am Kinn (Entenschnabelventil Ø4, Länge ≈4 mm)
v_from = [19.5, -5.0]; v_to = [29.5, -11.5];  // Achse vom Glockenboden schräg nach vorn-unten durch das Kinn
v_d = 4.1; v_seat_l = 5;                       // Sitz für das Ventil (außen), innen Kanal Ø2
// Kapillare (Dosiernadel 21G, Außen-Ø 0,82 mm) senkrecht durch den Boden
cap_x = 10; cap_d = 0.85;

// ---------- Draht, Ballast, Stifte ----------
wire_d = 1.3;
wpath = [[40,-0.5],[31,-0.5],[24.5,8.0],[-3,8.0],[-6,-8.5],[-40,1.8]];
eye_belly = [-6,-8.5,-14];
balls = [[6,-8.0,4],[16,-8.0,4]];   // 2× Wolfram Ø4 unter der Glocke (tief und vorn: hält den Köder waagerecht)
pins = [[33,-3.5],[30,4.5],[-12,5],[-19,4.8],[0,-8]]; pin_d = 1.95;

module ell(p,k=0) translate([p[0],0,p[3]]) scale([3.2,max(p[1]-k,0.1),max(p[2]-k,0.1)]) sphere(r=1);
module chain(k=0) for (i=[0:len(prof)-2]) hull() { ell(prof[i],k); ell(prof[i+1],k); }
module seg(p,q,d) hull() { translate([p[0],0,p[1]]) sphere(d=d,$fn=16); translate([q[0],0,q[1]]) sphere(d=d,$fn=16); }
module rbox(x,y,z,r) hull() for (a=[x[0]+r,x[1]-r], b=[-y+r,y-r], c=[z[0]+r,z[1]-r]) translate([a,b,c]) sphere(r=r,$fn=20);

function vdir() = let(d=[v_to[0]-v_from[0], v_to[1]-v_from[1]], L=norm(d)) [d[0]/L, d[1]/L];
function vang() = atan2(v_to[1]-v_from[1], v_to[0]-v_from[0]);
module vchan(d, s0, s1) translate([v_from[0]+vdir()[0]*s0,0,v_from[1]+vdir()[1]*s0]) rotate([0,90-vang(),0]) cylinder(d=d, h=s1-s0);
module bell() rbox(bell_x, bell_y, bell_z, bell_r);
module valve_path() {
    L = norm([v_to[0]-v_from[0], v_to[1]-v_from[1]]);
    vchan(2.0, -1, L);                    // Zulauf
    vchan(v_d, L - v_seat_l, L + 3);      // Ventilsitz bis außen
}
module capillary() translate([cap_x,0,-20]) cylinder(d=cap_d, h=20+bell_z[0]+0.5, $fn=12);
module wire(e=0) { for (i=[0:len(wpath)-2]) seg(wpath[i], wpath[i+1], wire_d+e); seg([eye_belly[0],eye_belly[1]],[eye_belly[0],eye_belly[2]], wire_d+e); }
module ballholes() for (b=balls) translate([b[0],0,b[1]]) sphere(d=b[2]+0.3,$fn=32);
module pinholes() for (p=pins) translate([p[0],0,p[1]]) rotate([90,0,0]) cylinder(d=pin_d,h=40,center=true,$fn=16);
module body() difference() { chain(); bell(); valve_path(); capillary(); wire(); ballholes(); pinholes(); }
module right_half() intersection() { body(); translate([-100,-50,-50]) cube([200,50,100]); }
module left_half()  intersection() { body(); translate([-100,0,-50])   cube([200,50,100]); }

// Druckbares Ersatzventil (TPU 95A): Hülse mit 0,6-mm-Kuppel; nach dem Druck mit einer Klinge kreuzweise schlitzen.
module valve_tpu() difference() {
    union() { cylinder(d=v_d-0.1, h=v_seat_l); translate([0,0,v_seat_l]) sphere(d=v_d-0.1); }
    translate([0,0,-0.01]) cylinder(d=2.2, h=v_seat_l); translate([0,0,v_seat_l]) sphere(d=v_d-0.1-1.2);
}

if (part=="right") rotate([-90,0,0]) right_half();
if (part=="left")  rotate([90,0,0])  left_half();
if (part=="valve") valve_tpu();
if (part=="all")   { color("Peru") body(); color("Silver") wire(); }
if (part=="cut")   { color("Peru") left_half(); color("Silver") wire();
                     // Lockstoff (unten) und Luft (oben) in der Glocke
                     color("OrangeRed",0.7) intersection() { translate([0,0.01,0]) bell(); translate([bell_x[0],0,bell_z[0]]) cube([bell_x[1]-bell_x[0], 0.02, 5.0]); }
                     color("LightCyan",0.8) intersection() { translate([0,0.01,0]) bell(); translate([bell_x[0],0,bell_z[0]+5.0]) cube([bell_x[1]-bell_x[0], 0.02, 10]); }
                     for (b=balls) color("DimGray") translate([b[0],0,b[1]]) sphere(d=b[2]);
                     color("Gold") translate([cap_x,0,-11]) cylinder(d=0.82,h=5.6,$fn=12); }
