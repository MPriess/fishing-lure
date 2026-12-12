// 022 – Spurleger
// Schaufelloser Nachtköder mit eingebautem FLUIDISCHEM OSZILLATOR (Schwingdüse mit
// Rückkopplungskanälen, keine beweglichen Teile). Wasser tritt am Maul ein, der
// Strahl kippt in der Mischkammer periodisch von Wand zu Wand und verlässt das
// Heck als seitlich pendelnder Strahl – wie die Schubspur (inverse Kármán-Straße)
// eines schwimmenden Fischs. Frequenz ∝ Tempo (St ≈ konst.), so wie der Schwanzschlag.
// Lizenz: CC BY-SA 4.0
//
// Koordinaten = Wasserlage: x nach vorn, z nach oben. TEILUNGSEBENE z = 0 (waagerecht):
// Oszillator liegt in dieser Ebene, Oberteil und Unterteil werden flach gedruckt.

part = "all";      // "all" | "top" | "bottom" | "cutaway"
fn = 48; $fn = fn;

// Körper [x, halbe Breite (y), halbe Höhe (z)]
prof = [[42,3,3],[36,7,7],[26,10.5,9.5],[10,11.5,10.5],[-6,11,10],[-18,10,8.5],[-26,8.6,6.6]];
tail_x = -28;

// Oszillator (Maße in Vielfachen von w)
w = 1.6;           // Düsenbreite [mm] – Hauptstellschraube der Frequenz (f ∝ U/w)
ch_h = 2.0;        // Kanaltiefe (je 1,0 mm in Ober- und Unterteil)
x_noz = -10;       // x der Düsenmündung (u = 0)
feed_w = 3.0;      // Zulaufbreite in w
chamber = [[0,-1.5],[2,-2.5],[5.5,-2.5],[8,-0.75],[8.6,-0.75],[8.6,0.75],[8,0.75],[5.5,2.5],[2,2.5],[0,1.5]];
fb = [[6.3,2.0],[6.3,4.2],[0.6,4.2],[0.6,1.4]];   // Rückkopplungskanal (für v>0, gespiegelt)
fb_w = 1.4;        // Breite Rückkopplung in w
diff_ang = 40;     // halber Öffnungswinkel des Austrittsfächers

// Draht, Ballast, Stifte
wire_d = 1.3; wire_z = 3.0;
ball_d = 6; balls = [20, 0]; ball_z = -6.5;
pin_d = 1.95; pins = [[32,5.5],[32,-5.5],[4,8],[4,-8],[-24,5.2],[-24,-5.2]];

module ell(p) translate([p[0],0,0]) scale([3.2,p[1],p[2]]) sphere(r=1);
module body_solid() intersection() {
    for (i=[0:len(prof)-2]) hull() { ell(prof[i]); ell(prof[i+1]); }
    translate([tail_x,-50,-50]) cube([200,100,100]);
}
// (u,v) -> (x,y)
function P(p) = [x_noz - p[0]*w, p[1]*w];
module seg(a,b,d) hull() { translate(P(a)) circle(d=d,$fn=16); translate(P(b)) circle(d=d,$fn=16); }
module osc2d() {
    // Zulauf vom Maul bis zur Düse, verjüngt
    hull() { translate([50,-feed_w*w/2]) square([0.1, feed_w*w]); translate([x_noz+3*w, -feed_w*w/2]) square([0.1, feed_w*w]); }
    hull() { translate([x_noz+3*w, -feed_w*w/2]) square([0.1, feed_w*w]); translate([x_noz+0.8*w, -w/2]) square([0.1, w]); }
    translate([x_noz, -w/2]) square([0.8*w+0.01, w]);                 // Düsenhals
    polygon([for (p=chamber) P(p)]);                                   // Mischkammer
    for (s=[-1,1]) for (k=[0:len(fb)-2]) seg([fb[k][0], s*fb[k][1]], [fb[k+1][0], s*fb[k+1][1]], fb_w*w);
    // Austrittsfächer ab Kehle bis hinter das Heck
    hull() {
        translate(P([8.6,0])) translate([-0.01,-0.75*w]) square([0.02, 1.5*w]);
        translate([tail_x-2, -(0.75*w + (x_noz-8.6*w-tail_x+2)*tan(diff_ang))]) square([0.1, 2*(0.75*w + (x_noz-8.6*w-tail_x+2)*tan(diff_ang))]);
    }
}
module osc() linear_extrude(ch_h, center=true) osc2d();
module holes() {
    osc();
    translate([50,0,wire_z]) rotate([0,-90,0]) cylinder(d=wire_d, h=100, $fn=16);
    for (x=balls) hull() { translate([x,0,ball_z]) sphere(d=ball_d+0.3); translate([x,0,ball_z-8]) sphere(d=ball_d+0.3); }
    for (p=pins) translate([p[0],p[1],0]) cylinder(d=pin_d, h=5, center=true, $fn=16);
    for (s=[-1,1]) translate([33, s*5, 3]) rotate([s*-90,0,0]) cylinder(r=1.5, h=10);    // Augen
}
module body() difference() { body_solid(); holes(); }
module top_half()    intersection() { body(); translate([-100,-50,0])   cube([200,100,50]); }
module bottom_half() intersection() { body(); translate([-100,-50,-50]) cube([200,100,50]); }

if (part=="top")    rotate([180,0,0]) top_half();
if (part=="bottom") bottom_half();
if (part=="all")    color("SlateGray") body();
if (part=="cutaway") color("SlateGray") bottom_half();
