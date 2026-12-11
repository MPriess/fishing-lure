// 019 – Wallerherz
// Wels-Vertikaljig (Durchlaufmontage) mit eingebautem TESLA-VENTIL:
// Beim Anheben strömt Wasser vorn ein (Staudruck an der Nase), beim Absinken
// würde es zurückströmen – das ventillose Tesla-Ventil lässt diese Richtung
// schlechter durch. Aus dem Hin-und-her-Schwappen wird ein Netto-Durchfluss
// durch die Lockstoffkammer: Duftfahne nur beim Jiggen, in Ruhe bleibt der
// Lockstoff in der Kammer. Keine beweglichen Teile.
// Lizenz: CC BY-SA 4.0
//
// Koordinaten: x = Körperachse (Nase +x, hängt beim Fischen nach oben),
// Teilungsebene y = 0 (Ventilkanal liegt in dieser Ebene).

part = "all";      // "all" | "right" | "left" | "plug" | "cutaway"
fn = 48; $fn = fn;

// Körper [x, Radius]
prof = [[60,3],[54,8],[46,11.5],[36,13.6],[24,14],[0,14],[-20,13],[-40,11],[-55,9.5],[-60,9.0]];
tail_x = -60;

// Durchlaufröhrchen für Vorfach (Last geht nie über den Körper)
tube_d = 2.6; tube_z = 4.0;

// Tesla-Ventil
ch_w = 1.8;  ch_t = 1.8;        // Kanalbreite (in z) und -tiefe (in y, je 0,9 pro Hälfte) -> Re > 200
valve_z = -4.5;
stages = [6, 21, 36];           // Abzweig-x jeder Stufe (Rückfluss läuft nach +x)
loop_k = 1.4;                   // Maßstab der Schleife
loop = [[0,0],[3,2.2],[6.5,3.4],[9,3.2],[10,2.2],[9.3,1.2],[5,0]];

// Lockstoffkammer + Heckstopfen
ch_x0 = -5; cham_d = 8; cham_z = -3;
plug_L = 8; plug_fl = 2; plug_fd = 11; out_d = 1.6;

// Ballast: 4 Stahlkugeln Ø10 seitlich, je in einer Hälfte
ball_d = 10; balls = [28, 14]; ball_y = 7.5; ball_z = -1;
pin_d = 1.95; pins = [[2,-11],[-30,-9],[-30,7.5]];

module ell(p) translate([p[0],0,0]) scale([3.2,p[1],p[1]]) sphere(r=1);
module body_solid() intersection() {
    for (i=[0:len(prof)-2]) hull() { ell(prof[i]); ell(prof[i+1]); }
    translate([tail_x,-50,-50]) cube([200,100,100]);
}
module seg2(a,b) hull() { translate(a) circle(d=ch_w,$fn=16); translate(b) circle(d=ch_w,$fn=16); }
module valve2d() {     // in (x, z)
    seg2([70,valve_z],[ch_x0-3,valve_z]);
    for (i=[0:len(stages)-1]) let(s = i%2==0 ? 1 : -1)
        for (k=[0:len(loop)-2]) seg2([stages[i]+loop_k*loop[k][0], valve_z+s*loop_k*loop[k][1]], [stages[i]+loop_k*loop[k+1][0], valve_z+s*loop_k*loop[k+1][1]]);
}
module valve() rotate([90,0,0]) linear_extrude(ch_t, center=true) valve2d();
module chamber() translate([ch_x0,0,cham_z]) rotate([0,-90,0]) cylinder(d=cham_d, h=70);
module holes() {
    valve(); chamber();
    translate([80,0,tube_z]) rotate([0,-90,0]) cylinder(d=tube_d, h=160, $fn=20);
    for (x=balls, s=[-1,1]) hull() {     // von außen eingepresst, Öffnung mit Epoxid verspachteln
        translate([x, s*ball_y, ball_z]) sphere(d=ball_d+0.3);
        translate([x, s*(ball_y+8), ball_z]) sphere(d=ball_d+0.3); }
    for (p=pins) translate([p[0],0,p[1]]) rotate([90,0,0]) cylinder(d=pin_d, h=6, center=true, $fn=16);
    // Augen
    for (s=[-1,1]) translate([50, s*6, 3]) rotate([s*-90,0,0]) cylinder(r=1.6, h=10);
}
module body() difference() { body_solid(); holes(); }

module plug() difference() {
    union() {
        cylinder(d=plug_fd, h=plug_fl);
        cylinder(d=cham_d-0.25, h=plug_fl+plug_L);
        for (a=[0:90:270]) rotate(a) translate([cham_d/2-0.3,-0.6,plug_fl]) cube([0.5,1.2,plug_L]);   // Quetschrippen
    }
    for (a=[30:120:359]) rotate(a) translate([2.2,0,-1]) cylinder(d=out_d, h=20, $fn=12);
    translate([0,0,plug_fl+plug_L-0.6]) cylinder(d1=2, d2=4, h=0.61, $fn=16);
}

module right_half() intersection() { body(); translate([-100,-50,-50]) cube([200,50,100]); }
module left_half()  intersection() { body(); translate([-100,0,-50])   cube([200,50,100]); }

if (part=="right") rotate([-90,0,0]) right_half();
if (part=="left")  rotate([90,0,0])  left_half();
if (part=="plug")  plug();
if (part=="all") {
    color("DarkOliveGreen") body();
    color("Peru") translate([tail_x,0,cham_z]) rotate([0,90,0]) plug();
}
if (part=="cutaway") {       // Blick auf die Teilungsfläche der rechten Hälfte
    color("DarkOliveGreen") right_half();
    color("Peru") translate([tail_x,0,cham_z]) rotate([0,90,0]) plug();
}
