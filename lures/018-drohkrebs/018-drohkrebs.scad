// 018 – Drohkrebs
// Grund-Krebs mit Scheren als "umgekehrte Fahne" (inverted flag): Die biegeweichen
// TPU-Scheren sind hinten eingespannt, ihr freies Ende zeigt GEGEN die Strömung.
// Unterhalb einer Schwellgeschwindigkeit bleiben sie gerade, in einem Tempo-Fenster
// schlagen sie mit großer Amplitude auf und ab (Drohgebärde), darüber klappen sie weg.
// Die Plattendicke legt das Fenster fest – Scheren sind steckbar und tauschbar.
// Lizenz: CC BY-SA 4.0
//
// Koordinaten = Wasserlage: x nach vorn, z nach oben, Teilungsebene y = 0.

part = "all";       // "all" | "right" | "left" | "claw04" | "claw05" | "claw06"
fn = 48; $fn = fn;

// Körper [x, halbe Höhe, halbe Breite]
prof = [[7,2.2,2.6],[2,5.0,7.0],[-8,6.5,8.5],[-16,6.0,7.6],[-22,5.0,6.6],[-30,4.5,5.6],[-38,4.0,4.6],[-45,3.2,3.7],[-50,2.5,3.0]];
belly_z = -4.0;     // flacher Bauch (liegt stabil am Grund)
seg_x = [-18,-24,-30,-36,-42]; seg_d = 0.5;
fan_len = 13; fan_w = 17; fan_t = 1.8;

// Scherenarme + Steckschlitz
arm_y = 8.8; arm_z = 1.6;
slot_w = 6.2; slot_t = 2.6; slot_d = 5.2;
blk = [6, 9.4, 5.4];      // Armblock vorn (x, y, z)

// Schere (Platte = umgekehrte Fahne)
claw_L = 18;  claw_W = 14;   // freie Länge, Breite
tab_L = 5;  tab_W = 6;  tab_T = 2.4;

// Draht, Kugeln, Stifte
wire_d = 1.2; wire_z = -1.0; wire_bend = -38;   // Knick: ab hier schräg nach unten zur Hakenöse
ball_d = 4.5; balls = [-5.5, -14];  ball_z = 2.2;
pin_d = 1.95;

module ell(p) translate([p[0],0,0]) scale([3.2,p[2],p[1]]) sphere(r=1);
module body_core() intersection() {
    for (i=[0:len(prof)-2]) hull() { ell(prof[i]); ell(prof[i+1]); }
    translate([-100,-50,belly_z]) cube([200,100,50]);
}
module fan() translate([-49,0,0]) linear_extrude(fan_t, center=true)
    polygon([[2,-3],[2,3],[-fan_len+2,fan_w/2],[-fan_len,fan_w/2-3],[-fan_len-1,0],[-fan_len,-fan_w/2+3],[-fan_len+2,-fan_w/2]]);
module arms() for (s=[-1,1]) hull() {
    translate([-3, s*3.5, arm_z]) sphere(r=2.8);
    translate([3.5-blk[0]/2, s*arm_y-blk[1]/2, arm_z-blk[2]/2]) cube(blk);
}
module body_solid() { body_core(); fan(); arms(); }

module holes() {
    // Steckschlitze für die Scheren (offen nach vorn)
    for (s=[-1,1]) translate([3.5+blk[0]/2-slot_d, s*arm_y-slot_w/2, arm_z-slot_t/2]) cube([slot_d+1, slot_w, slot_t]);
    // Drahtachse: Zugöse vorn unten -> Hakenöse am Schwanzansatz (unter dem Fächer)
    // (liegt in der Teilungsebene -> Draht wird vor dem Verkleben eingelegt)
    hull() { translate([12,0,wire_z]) sphere(d=wire_d,$fn=16); translate([wire_bend,0,wire_z]) sphere(d=wire_d,$fn=16); }
    hull() { translate([wire_bend,0,wire_z]) sphere(d=wire_d,$fn=16); translate([wire_bend-5,0,-8]) sphere(d=wire_d,$fn=16); }
    for (b=balls) translate([b,0,ball_z]) sphere(d=ball_d+0.2);
    for (p=[[-10,3.6],[-26,2.2],[2,2.0]]) translate([p[0],0,p[1]]) rotate([90,0,0]) cylinder(d=pin_d, h=4, center=true, $fn=16);
    // Fühler (0,6-mm-Mono) und Augen
    for (s=[-1,1]) translate([6.5, s*1.2, 0.8]) rotate([0, 70, s*25]) translate([0,0,-4]) cylinder(d=0.8, h=8, $fn=10);
    for (s=[-1,1]) translate([3.0, s*4.0, 3.2]) rotate([s*-90,0,0]) cylinder(r=1.0, h=8, $fn=16);   // Augengruben (von außen gebohrt)
    // Segmentrillen am Hinterleib
    for (x=seg_x) translate([x,0,0]) rotate([0,90,0]) difference() { cylinder(r=12, h=0.8, center=true); cylinder(r=lookup(x,[for(p=prof)[p[0],min(p[1],p[2])]])-seg_d, h=1, center=true); }
}
module body() difference() { body_solid(); holes(); }

module claw2d() {
    translate([-tab_L, -tab_W/2]) square([tab_L+0.5, tab_W]);
    difference() {
        hull() {
            translate([0,-4]) square([0.1,8]);
            translate([8,0]) scale([1,1]) circle(d=claw_W);
            translate([claw_L-1.5, 2.6]) circle(r=1.5);
            translate([claw_L-1.5,-2.6]) circle(r=1.5);
        }
        // Scherenspalt (Finger)
        polygon([[claw_L+1,-0.6],[claw_L+1,0.6],[claw_L-6,0.3],[claw_L-7,0],[claw_L-6,-0.3]]);
        translate([claw_L+0.3,0]) scale([1.8,1.6]) circle(r=1);
    }
}
module claw(h) {
    linear_extrude(h) claw2d();
    translate([-tab_L,-tab_W/2,0]) cube([tab_L, tab_W, tab_T]);    // Steckfuß (dick)
}

module right_half() intersection() { body(); translate([-100,-50,-50]) cube([200,50,100]); }
module left_half()  intersection() { body(); translate([-100,0,-50])   cube([200,50,100]); }

if (part=="right")  rotate([-90,0,0]) right_half();
if (part=="left")   rotate([90,0,0])  left_half();
if (part=="claw04") claw(0.4);
if (part=="claw05") claw(0.5);
if (part=="claw06") claw(0.6);
if (part=="all") {
    color("Sienna") body();
    for (s=[-1,1]) color("OrangeRed") translate([3.5+blk[0]/2-slot_d+tab_L, s*arm_y, arm_z-slot_t/2+0.1]) claw(0.6);
}
