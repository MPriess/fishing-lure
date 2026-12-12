// 023 – Nullfeder
// Zweiteiliger Swimbait mit MAGNETISCHER NEGATIVFEDER im Gelenk: Ein Magnet in der
// Rückenflosse des Kopfteils sitzt genau über einem Magnet im Schwanzteil, beide
// abstoßend gepolt. Geradeaus ist für den Magnetteil die ungünstigste Lage – jede
// Auslenkung des Schwanzes senkt die Energie (negative Steifigkeit). Die Strömung
// liefert positive Steifigkeit (∝ U²). Bei einem einstellbaren Tempo heben sich
// beide auf: Das Gelenk wird "federlos" (quasi-null-steif) und der Schwanz schlägt
// schon bei Schleichtempo voll aus. Unterhalb dieses Tempos kippt er in eine
// Seitenlage (C-Pose) und startet beim Anzug mit einem Kick.
// Wechselflossen mit 6 / 6,5 / 7 mm Magnetabstand legen dieses Tempo fest.
// Lizenz: CC BY-SA 4.0
//
// Koordinaten = Wasserlage: x nach vorn, z nach oben, Gelenkpunkt im Ursprung.

part = "all";       // "all" | "head" | "tail" | "fin60" | "fin65" | "fin70"
fn = 48; $fn = fn;

prof = [[52,2.5,3],[46,5,7],[36,6.5,10],[20,7,11],[6,6.6,10],[-6,6.2,9],[-20,5.2,7.5],[-32,3.8,5.2],[-40,2.4,3.4]];
belly_head = -8;                     // flacher Bauch Kopfteil (Druckauflage)
tail_flat = 5.0;                     // Schwanzteil seitlich abgeflacht (Druck auf der Seite)
R_head = 7.0; R_tail = 6.2;          // konkave/konvexe Gelenkflächen um die Hochachse
swing = 40;                          // max. Ausschlag ±°

// Draht (Ösen ineinander = Gelenk)
wire_d = 1.4;
tail_exit = [-24, -9.5];               // Austritt Hakenöse unter dem Schwanz

// Magnete Ø3 × 2 (N52), abstoßend
mag_d = 3.0; mag_h = 2.0; r_mag = 8;  // Abstand Magnetachse hinter dem Gelenk
tail_mag_z = 8.0;                     // Mitte Schwanzmagnet
gap = 6.5;                            // Mittenabstand der Magnete (Wechselflosse)

// Rückenflosse (Wechselteil)
fin_x = [-12, 22]; fin_w = 5; fin_top = 19; fin_tongue = [8, 22]; tongue_t = 2.0; tongue_d = 4;
ball_d = 5; head_balls = [14, 28]; ball_z = -4.5;

module ell(p) translate([p[0],0,0]) scale([3.2,p[1],p[2]]) sphere(r=1);
module body_raw() for (i=[0:len(prof)-2]) hull() { ell(prof[i]); ell(prof[i+1]); }

module head() difference() {
    intersection() {
        body_raw();
        translate([0,-50,belly_head]) cube([100,100,60]);
    }
    translate([0,0,-30]) cylinder(r=R_head, h=60);                         // konkave Gelenkfläche
    // Drahtkanal: Gelenköse (x≈0..6) -> Nase
    translate([-1,0,0]) rotate([0,90,0]) cylinder(d=wire_d, h=60, $fn=16);
    // Flossenschlitz
    translate([fin_tongue[0], -tongue_t/2-0.1, 10.5-tongue_d]) cube([fin_tongue[1]-fin_tongue[0], tongue_t+0.2, 10]);
    // Ballastkugeln von unten
    for (x=head_balls) hull() { translate([x,0,ball_z]) sphere(d=ball_d+0.3); translate([x,0,ball_z-8]) sphere(d=ball_d+0.3); }
    for (s=[-1,1]) translate([40, s*4.2, 3]) rotate([s*-90,0,0]) cylinder(r=1.6, h=10);   // Augen
}
module tail() difference() {
    intersection() {
        body_raw();
        translate([-100,-tail_flat,-50]) cube([100,2*tail_flat,100]);
        union() { translate([-100,-50,-50]) cube([100,100,100]); cylinder(r=R_tail, h=100, center=true); }
    }
    // Keilschlitz für die Kopföse (Schwenkraum ±swing)
    translate([0,0,-3]) linear_extrude(6) polygon([[0,0], [R_tail+1, (R_tail+1)*tan(swing)], [R_tail+1, -(R_tail+1)*tan(swing)]]);
    translate([0,0,-3]) cylinder(r=2.2, h=6);
    // Drahtkanal schräg zur Hakenöse
    hull() { translate([-1,0,0]) sphere(d=wire_d,$fn=16); translate([tail_exit[0],0,tail_exit[1]]) sphere(d=wire_d,$fn=16); }
    // Schwanzmagnet (von oben eingeklebt)
    translate([-r_mag,0,tail_mag_z-mag_h/2]) cylinder(d=mag_d+0.15, h=10);
}
module caudal() translate([-36,0,0]) rotate([90,0,0]) linear_extrude(1.6, center=true)
    polygon([[2,-2.5],[2,2.5],[-14,11],[-18,10],[-13,0],[-18,-10],[-14,-11]]);
module tail_full() { tail(); intersection() { caudal(); translate([-100,-tail_flat,-50]) cube([100,2*tail_flat,100]); } }

module fin(g) {
    mz = tail_mag_z + g;                          // Mitte Flossenmagnet
    difference() {
        union() {
            hull() {                              // Flossenblatt
                translate([fin_x[0], -fin_w/2, mz-mag_h/2-1.2]) cube([6, fin_w, 0.1]);
                translate([fin_x[1]-6, -fin_w/2, 10.5]) cube([6, fin_w, 0.1]);
                translate([fin_x[0]+4, -1, fin_top]) cube([10, 2, 0.1]);
            }
            translate([fin_tongue[0]+0.2, -tongue_t/2, 10.5-tongue_d+0.2]) cube([fin_tongue[1]-fin_tongue[0]-0.4, tongue_t, tongue_d]);
        }
        translate([-r_mag,0,mz-mag_h/2-2]) cylinder(d=mag_d+0.15, h=mag_h+2);   // Tasche nach unten offen
        // Freigang über dem Schwanz
        translate([-40,-20,-20]) cube([40+fin_tongue[0]-1, 40, mz-mag_h/2-1.2+20]);
    }
}
if (part=="head") translate([0,0,-belly_head]) head();
if (part=="tail") rotate([90,0,0]) translate([0,tail_flat,0]) tail_full();
if (part=="fin60") rotate([90,0,0]) fin(6.0);
if (part=="fin65") rotate([90,0,0]) fin(6.5);
if (part=="fin70") rotate([90,0,0]) fin(7.0);
if (part=="all") { color("OliveDrab") head(); color("DarkKhaki") rotate(20) tail_full(); color("OliveDrab") fin(gap); }
