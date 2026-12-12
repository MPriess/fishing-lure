// 031 – Würfelwobbler
// Ein schwimmender Wobbler mit "Würfelkammer": Eine Kugel (Ø6, Stahl oder Wolfram)
// liegt in einer von VIER Taschen um einen kleinen Hügel – vorn, hinten, links, rechts.
// Beim Wurf fliegt der Köder unruhig, die Kugel verlässt ihre Tasche; nach dem Aufschlag
// richtet sich der Köder auf und die Kugel rollt vom Hügel in eine ZUFÄLLIGE Tasche.
// Jede Tasche verschiebt den Schwerpunkt anders:
//   vorn  -> kopflastig: taucht steiler, engere Aktion
//   hinten-> hecklastig: läuft flacher, weiter Ausschlag
//   links / rechts -> Schlagseite: zieht eine Kurve, läuft "lahm" auf einer Flanke
// Der Köder läuft also bei jedem Wurf anders – gegen das Lernen von Räubern, die einen
// Köder nach ein paar Begegnungen meiden (Beukema 1970, Hecht).
// Lizenz: CC BY-SA 4.0
//
// Koordinaten = Wasserlage: x nach vorn, z nach oben, Teilungsebene y = 0.

part = "all";      // "all" | "right" | "left" | "lip" | "cut"
fn = 48; $fn = fn;

prof = [[34,4,5],[28,8,9],[14,10,12],[-2,10,12],[-18,8,9],[-30,4.5,5],[-36,2.5,3]];
wall = 1.4;

// Würfelkammer
cx = 2; z0 = -1;              // Mitte der Kammer, Basishöhe
ball_d = 6; rho = ball_d/2 + 0.3;
pr = 4.5;                     // Taschenabstand von der Mitte
lip_h = 1.5;                  // Rand: Tasche liegt so viel tiefer als der Rampenanfang
hill = 3.5;                   // Hügel: Kugelmitte oben liegt so viel höher
pockets = [[cx+pr,0],[cx-pr,0],[cx,-pr],[cx,pr]];   // vorn, hinten, links, rechts

// Tauchschaufel (Einsteckteil) und Draht
lip_ang = 32; lip_L = 20; lip_W = 11; lip_t = 1.6; lip_in = 6;
lip_pos = [31, -4];
wire_d = 1.3; wire_z = -8; eyes_x = [6, -26];
pins = [[20,4],[-12,4.5],[-24,0.5],[16,-6]]; pin_d = 1.95;

module ell(p, k=0) translate([p[0],0,0]) scale([3.2,max(p[1]-k,0.1),max(p[2]-k,0.1)]) sphere(r=1);
module chain(k=0) for (i=[0:len(prof)-2]) hull() { ell(prof[i],k); ell(prof[i+1],k); }

module chamber(extra=0) for (p=pockets) {
    hull() { translate([p[0],p[1],z0-lip_h]) sphere(r=rho+extra, $fn=32); translate([p[0],p[1],z0]) sphere(r=rho+extra, $fn=32); }
    hull() { translate([p[0],p[1],z0]) sphere(r=rho+extra, $fn=32); translate([cx,0,z0+hill]) sphere(r=rho+extra, $fn=32); }
}
// Rand: Die Tasche ist eine Kugel um (z0-lip_h); Rampe beginnt bei z0 mit einer Einschnürung
module chamber_real() for (p=pockets) {
    translate([p[0],p[1],z0-lip_h]) sphere(r=rho, $fn=32);
    hull() { translate([p[0],p[1],z0+0.4]) sphere(r=rho-0.6, $fn=32); translate([cx,0,z0+hill]) sphere(r=rho, $fn=32); }
}
module lip_slot() translate([lip_pos[0],0,lip_pos[1]]) rotate([0,lip_ang,0]) translate([-lip_in,-(lip_W+0.4)/2,-(lip_t+0.2)/2]) cube([lip_in+2, lip_W+0.4, lip_t+0.2]);
module wire(extra=0) {
    hull() { translate([42,0,-1]) sphere(d=wire_d+extra,$fn=12); translate([26,0,wire_z]) sphere(d=wire_d+extra,$fn=12); }
    hull() { translate([26,0,wire_z]) sphere(d=wire_d+extra,$fn=12); translate([-26,0,wire_z+2.3]) sphere(d=wire_d+extra,$fn=12); }
    for (e=eyes_x) hull() { translate([e,0,wire_z+(e<0?2.3:0)]) sphere(d=wire_d+extra,$fn=12); translate([e,0,-20]) sphere(d=wire_d+extra,$fn=12); }
}
k = 2*wall;
module keepout() {
    chamber(wall); wire(k); lip_slot_k();
    for (p=pins) translate([p[0],0,p[1]]) rotate([90,0,0]) cylinder(d=pin_d+k, h=40, center=true, $fn=16);
    for (s=[-1,1]) translate([25, s*6, 3]) rotate([s*-90,0,0]) translate([0,0,-wall]) cylinder(r=2+wall, h=8);
    translate([24,-30,-30]) cube([40,60,60]);     // Kopf massiv (Schaufelschacht, Öse)
    translate([-90,-30,-30]) cube([62,60,60]);    // Schwanz massiv
    translate([-100,-30,-50]) cube([200,60,50-4.5]);   // Bauch massiv
}
module lip_slot_k() translate([lip_pos[0],0,lip_pos[1]]) rotate([0,lip_ang,0]) translate([-lip_in-wall,-(lip_W+0.4)/2-wall,-(lip_t+0.2)/2-wall]) cube([lip_in+2+2*wall, lip_W+0.4+2*wall, lip_t+0.2+2*wall]);
module air() difference() { chain(wall); keepout(); }

module holes() {
    chamber_real(); wire(); lip_slot(); air();
    for (p=pins) translate([p[0],0,p[1]]) rotate([90,0,0]) cylinder(d=pin_d, h=6, center=true, $fn=16);
    for (s=[-1,1]) translate([25, s*6, 3]) rotate([s*-90,0,0]) cylinder(r=2, h=8);
}
module body() difference() { chain(); holes(); }
module lip_part() hull() { cube([lip_in, lip_W, lip_t]); translate([lip_L - lip_W/2, lip_W/2, 0]) cylinder(d=lip_W, h=lip_t); }

module right_half() intersection() { body(); translate([-100,-50,-50]) cube([200,50,100]); }
module left_half()  intersection() { body(); translate([-100,0,-50])   cube([200,50,100]); }

if (part=="right") rotate([-90,0,0]) right_half();
if (part=="left")  rotate([90,0,0])  left_half();
if (part=="lip")   lip_part();
if (part=="all")   { color("Tomato") body(); color("WhiteSmoke",0.8) translate([lip_pos[0],0,lip_pos[1]]) rotate([0,lip_ang,0]) translate([-lip_in,-lip_W/2,-lip_t/2]) lip_part(); }
if (part=="cut")   { color("Tomato") intersection() { body(); translate([-100,-50,-50]) cube([200,100,50+z0+0.8]); }
                     for (p=pockets) color("SteelBlue") translate([p[0],p[1],z0-lip_h]) sphere(d=ball_d); }
