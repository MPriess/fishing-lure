// 039 – Wechseltaucher
// Ein Suspending-Jerkbait mit "Kugelschreiber-Mechanik": Ein schwerer Schlitten (2× Wolfram) gleitet in einem
// Kanal und wird von einer weichen Feder nach vorn gedrückt. Ein Twitch lässt ihn durch Trägheit nach hinten
// schießen. Ein Drahtfühler läuft dabei in einer HERZKURVE auf der Schlittenoberseite (Push-Push-Raste wie
// beim Kugelschreiber oder bei Schubladen-Tip-Öffnern): Beim 1. Twitch rastet der Schlitten hinten ein,
// beim 2. Twitch wird er freigegeben und läuft nach vorn – ein mechanisches T-Flipflop.
// Folge: Der Schwerpunkt springt bei JEDEM Twitch zwischen vorn und hinten – der Köder wechselt
// abwechselnd zwischen kopfunter (taucht, "frisst") und kopfhoch (steigt, "flieht") – ein Rhythmus,
// den kein starrer Jerkbait und keine Weitwurf-Kugel liefern kann.
// Lizenz: CC BY-SA 4.0
//
// Koordinaten = Wasserlage: x nach vorn, z nach oben, Teilungsebene y = 0.

part = "all";   // "all" | "right" | "left" | "slider" | "lip" | "cut" | "cam"
$fn = 40;

prof = [[44,3.5,4.5,0],[36,6,8,0],[22,6.8,10,0.5],[4,6.8,10.5,0.5],[-14,6.6,9.5,0.5],[-28,4.5,6.5,0.5],[-38,3,4,0.5],[-43,2,2.5,0.5]];

// ---------- Schlitten + Kanal ----------
sl_L = 20; sl_w = 7; sl_z = [-4, 3];        // Schlitten (lokal x: 0 = Front, -20 = Heck)
cl = 0.25;                                   // Spiel im Kanal
x_front = 14;                                // Schlitten-Front in Ruhelage (vorn)
stroke  = 10;                                // Hub bis zum hinteren Anschlag
x_stop  = x_front - stroke - sl_L - 0.5;      // hinterer Anschlag (0,5 mm Überweg)
spring_d = 5.0; x_spr = -24;                 // Federtasche (Druckfeder Ø4,5)
g_depth = 1.2;                               // Tiefe der Herzkurve
sl_balls = [-5, -15]; sl_ball_d = 5;         // 2× Wolfram Ø5 im Schlitten (von unten eingesetzt)

// ---------- Fühler (Draht Ø0,8) ----------
fw_d = 0.8;
x_tip = -2;  x_piv = 12;  z_arm = 4.0;  z_tipend = 2.3;
cav = [[-3.5, 13.5], 4.3, [sl_z[1]+cl-0.05, 4.9]];   // Fühlerraum: x, halbe Breite, z

// ---------- Herzkurve (Schlitten-Koordinaten s = x_Fühler - x_Schlittenfront, t = y) ----------
heart_outer = [[-16.6,0],[-14.5,3.4],[-7.6,3.4],[-4.8,1.7],[-4.8,0.9],[-7.4,0.7],[-5.0,-1.0],[-4.8,-1.0],[-4.8,-1.4],[-7.6,-3.4],[-14.5,-3.4]];
heart_island = [[-13.0,-1.0],[-11.0,2.0],[-8.5,2.0],[-10.0,0.0],[-8.5,-0.3],[-9.5,-2.0],[-12.0,-2.0]];

// ---------- Draht, Lippe, Ballast, Luft, Stifte ----------
wire_d = 1.3;
wmain = [[49,1.5],[26,1.5],[18,-6.6],[-12,-6.6],[-20,-5.6]];
eyes  = [[18,-6.6,-14.5],[-12,-6.6,-13.5]];
lip_at = [38.5,0,-4.2]; lip_ang = 35; lip_in = 5; lip_out = 15; lip_t = 1.6;
balls = [[27,-4.2,6]];                 // Stahl Ø6 im Kinn (Trimm)
airF = [[16,34], 3.5]; airR = [[-34,-4], 5.0]; air_k = 1.6;
pins = [[32,4.5],[21,-6],[-28,0],[6,7.5]]; pin_d = 1.95;

module ell(p,k=0) translate([p[0],0,p[3]]) scale([3.2,max(p[1]-k,0.1),max(p[2]-k,0.1)]) sphere(r=1);
module chain(k=0) for (i=[0:len(prof)-2]) hull() { ell(prof[i],k); ell(prof[i+1],k); }
module seg(p,q,d) hull() { translate([p[0],0,p[1]]) sphere(d=d,$fn=16); translate([q[0],0,q[1]]) sphere(d=d,$fn=16); }

// Schlitten (Lage: Front bei x = xf)
module heart2d() difference() { offset(r=0.3) offset(delta=-0.3) polygon(heart_outer); polygon(heart_island); }
module slider(xf=x_front) translate([xf,0,0]) difference() {
    union() {
        translate([-sl_L,-sl_w/2,sl_z[0]]) cube([sl_L, sl_w, sl_z[1]-sl_z[0]]);
        translate([-sl_L+0.01,0,(sl_z[0]+sl_z[1])/2]) rotate([0,-90,0]) cylinder(d=2.6,h=3);   // Federzapfen
    }
    translate([0,0,sl_z[1]-g_depth]) linear_extrude(g_depth+1) heart2d();
    for (x=sl_balls) translate([x,0,-1.6]) { sphere(d=sl_ball_d+0.25,$fn=32); translate([0,0,-5]) cylinder(d=sl_ball_d+0.25,h=5,$fn=32); }
}
module channel() {
    translate([x_stop, -sl_w/2-cl, sl_z[0]-cl]) cube([x_front+cl-x_stop, sl_w+2*cl, sl_z[1]-sl_z[0]+2*cl]);
    translate([x_spr, 0, (sl_z[0]+sl_z[1])/2]) rotate([0,90,0]) cylinder(d=spring_d, h=x_stop-x_spr+0.1);
    translate([cav[0][0], -cav[1], cav[2][0]]) cube([cav[0][1]-cav[0][0], 2*cav[1], cav[2][1]-cav[2][0]]);
    translate([x_piv,0,z_arm]) cylinder(d=fw_d+0.3, h=4.5, $fn=12);                 // Drehpunkt des Fühlers
}
module feeler(t=0) {   // t = Auslenkung der Fühlerspitze (y)
    seg2([x_piv,0,z_arm],[x_piv,0,z_arm+4.3]);
    seg2([x_piv,0,z_arm],[x_tip,t,z_arm]);
    seg2([x_tip,t,z_arm],[x_tip,t,z_tipend]);
}
module seg2(p,q) hull() { translate(p) sphere(d=fw_d,$fn=12); translate(q) sphere(d=fw_d,$fn=12); }
module wire(e=0) {
    for (i=[0:len(wmain)-2]) seg(wmain[i], wmain[i+1], wire_d+e);
    for (q=eyes) seg([q[0],q[1]],[q[0],q[2]], wire_d+e);
}
module lip2d() hull() { translate([-lip_in,-3.2]) square([0.1,6.4]); translate([lip_out-6,0]) circle(r=6); }
module lip_part() linear_extrude(lip_t) lip2d();
module lip_placed(e=0) translate(lip_at) rotate([0,lip_ang,0]) translate([0,0,-lip_t/2-e/2]) linear_extrude(lip_t+e) offset(delta=e/2) lip2d();
module lip_slot() intersection() { lip_placed(0.3); translate([lip_at[0]-lip_in-1,-20,-20]) cube([lip_in+6,40,40]); }
module ballholes() for (b=balls) translate([b[0],0,b[1]]) sphere(d=b[2]+0.3,$fn=32);
module airroom() {
    intersection() { chain(air_k); translate([airF[0][0],-30,airF[1]]) cube([airF[0][1]-airF[0][0],60,40]); }
    intersection() { chain(air_k); translate([airR[0][0],-30,airR[1]]) cube([airR[0][1]-airR[0][0],60,40]); }
}
module pinholes() for (p=pins) translate([p[0],0,p[1]]) rotate([90,0,0]) cylinder(d=pin_d,h=40,center=true,$fn=16);
module body() difference() { chain(); channel(); wire(); lip_slot(); ballholes(); airroom(); pinholes(); }
module right_half() intersection() { body(); translate([-100,-50,-50]) cube([200,50,100]); }
module left_half()  intersection() { body(); translate([-100,0,-50])   cube([200,50,100]); }

if (part=="right")  rotate([-90,0,0]) right_half();
if (part=="left")   rotate([90,0,0])  left_half();
if (part=="slider") translate([0,0,-sl_z[0]]) slider(0);   // Herzkurve oben, Kugeltaschen unten (Bett)
if (part=="lip")    lip_part();
if (part=="all")    { color("LightSkyBlue") body(); color("WhiteSmoke") lip_placed(); color("Silver") wire(); }
if (part=="cut")    { color("LightSkyBlue") left_half(); color("Orange") slider(x_front - 6.7); color("Silver") { wire(); feeler(0.28); }
                      color("WhiteSmoke") lip_placed(); for (b=balls) color("DimGray") translate([b[0],0,b[1]]) sphere(d=b[2]); }
if (part=="cam")    { color("Orange") slider(0); color("Silver") translate([-x_front,0,0]) feeler(0); }
