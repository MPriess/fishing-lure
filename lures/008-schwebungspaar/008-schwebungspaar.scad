// ============================================================================
// 008 – Schwebungspaar
// Zwei schlanke Wobbler-Körper schwimmen nebeneinander an einem Joch. Jeder
// hängt mit einer Drahtöse gelenkig am Joch und wobbelt mit eigener Tauchschaufel.
// Die Schaufeln sind absichtlich VERSTIMMT (unterschiedlich lang), die Körper sind
// in der Mitte durch eine weiche TPU-Mäanderfeder gekoppelt. Zwei leicht
// verstimmte, gekoppelte Schwinger erzeugen eine Schwebung: Im Takt von etwa
// 1 Hz wechselt das Paar von „gleichphasig nebeneinander“ zu „gegenphasig
// auseinander/zusammen“ – zwei Beutefische, die sich mal synchron bewegen und
// mal zerstreiten. Auch die Druckwelle schwillt rhythmisch an und ab.
// Lizenz: CC BY-SA 4.0
// ============================================================================

part = "all";   // "all" | "right" | "left" (Körperhälften, 2× drucken) | "lipA" | "lipB" | "yoke" | "spring"
fn   = 48;
$fn  = fn;

// ---------- Körper (beide gleich) ---------------------------------------------
prof = [[ 1.5, 3.0, 2.5],
        [ 8,   6.0, 3.6],
        [20,   7.0, 3.8],
        [34,   6.0, 3.3],
        [46,   4.0, 2.4],
        [53,   2.5, 1.6]];
fin_len = 10; fin_h = 7; fin_t = 1.6;
L       = 53;
spacing = 18;     // Abstand der Körpermittellinien

// ---------- Draht, Gewicht, Kopplung -------------------------------------------
wire_d  = 1.2;
ball_d  = 4.5;  ball_x = 12; ball_z = -2.6;
peg_x   = 27;     // Federzapfen oben auf dem Rücken
peg_d   = 1.2;

// ---------- Tauchschaufeln (Verstimmung!) ---------------------------------------
lip_ang = 30;   lip_w = 9;  lip_t = 1.4; lip_in = 4.5;
lipA_len = 11;  // Körper A: kürzere Schaufel -> höhere Frequenz
lipB_len = 13;  // Körper B: längere Schaufel -> tiefere Frequenz
pins = [[6, 3.2], [40, 1.5]];  pin_hole = 1.95;

// ---------- Joch & Feder -------------------------------------------------------
yoke_t  = 3.2;  yoke_d = 7;
spring_t = 1.0; spring_h = 3.0; spring_turns = 3; spring_amp = 3.5;

// ============================================================================
module ell(p) translate([p[0], 0, 0]) scale([max(p[1], p[2]) * 0.9, p[2], p[1]]) sphere(1);
module body() {
    difference() {
        union() {
            for (i=[0:len(prof)-2]) hull() { ell(prof[i]); ell(prof[i+1]); }
            translate([0, fin_t/2, 0]) rotate([90, 0, 0]) linear_extrude(fin_t)
                polygon([[L-4, 1.5], [L+fin_len, fin_h], [L+fin_len-3, 0], [L+fin_len, -fin_h], [L-4, -1.5]]);
        }
        // Durchgangsdraht (Bugöse -> Schwanzöse)
        translate([-3, 0, 0]) rotate([0, 90, 0]) cylinder(d=wire_d, h=L + 4, $fn=24);
        // Bauch-Hakenöse
        translate([34, 0, 0]) rotate([180, 0, 0]) cylinder(d=wire_d, h=10, $fn=24);
        // Kugeltasche
        translate([ball_x, 0, ball_z]) rotate([90, 0, 0]) cylinder(d=ball_d + 0.3, h=ball_d + 0.3, center=true);
        // Federzapfen-Loch
        translate([peg_x, 0, 1.5]) cylinder(d=peg_d, h=10, $fn=16);
        // Schaufelschlitz
        translate([2.5, 0, -2.2]) rotate([0, -lip_ang, 0]) translate([-0.1, -lip_w/2 - 0.2, -lip_t/2 - 0.15]) cube([lip_in + 0.1, lip_w + 0.4, lip_t + 0.3]);
        for (p=pins) translate([p[0], 0, p[1]]) rotate([90, 0, 0]) cylinder(d=pin_hole, h=4, center=true, $fn=16);
    }
}
module half(s) intersection() { body(); translate([-10, s > 0 ? 0 : -20, -20]) cube([90, 20, 40]); }

module lip(len) hull() {
    translate([0, -lip_w/2, 0]) cube([lip_in, lip_w, lip_t]);
    translate([lip_in + len - lip_w/2, 0, 0]) cylinder(d=lip_w, h=lip_t);
}

module yoke() {   // flach drucken; Rinne oben für den T-Draht, danach mit Epoxid füllen
    difference() {
        hull() {
            for (s=[-1,1]) translate([0, s*spacing/2, 0]) cylinder(d=yoke_d, h=yoke_t);
            translate([-5, 0, 0]) cylinder(d=yoke_d, h=yoke_t);
        }
        // T-förmige Drahtrinne
        translate([-12, -0.7, yoke_t - 1.6]) cube([12, 1.4, 2]);
        translate([-0.7, -spacing/2 - 6, yoke_t - 1.6]) cube([1.4, spacing + 12, 2]);
    }
}

module spring() {   // TPU-Mäander mit zwei Ösen, flach drucken
    n = 60;
    span = spacing - 3.5;
    pts = [for (i=[0:n]) let(t=i/n) [spring_amp*sin(360*spring_turns*t), -span/2 + span*t]];
    difference() {
        union() {
            for (i=[0:n-1]) hull() { translate(pts[i]) cylinder(d=spring_t, h=spring_h, $fn=12); translate(pts[i+1]) cylinder(d=spring_t, h=spring_h, $fn=12); }
            for (s=[-1,1]) translate([0, s*spacing/2, 0]) cylinder(d=4, h=spring_h);
        }
        for (s=[-1,1]) translate([0, s*spacing/2, -1]) cylinder(d=peg_d + 0.3, h=spring_h + 2, $fn=16);
    }
}

module lure_body(lenlip) {
    body();
    color("lightblue", 0.8) translate([2.5, 0, -2.2]) rotate([0, -lip_ang, 0]) translate([lip_in, 0, -lip_t/2]) mirror([1, 0, 0]) lip(lenlip);
}

if (part == "right") rotate([90, 0, 0]) half(1);
else if (part == "left") rotate([-90, 0, 0]) half(-1);
else if (part == "lipA") lip(lipA_len);
else if (part == "lipB") lip(lipB_len);
else if (part == "yoke") yoke();
else if (part == "spring") spring();
else {
    color("silver") translate([0,  spacing/2, 0]) lure_body(lipA_len);
    color("gold")   translate([0, -spacing/2, 0]) lure_body(lipB_len);
    color("dimgray") translate([-6, 0, 3]) yoke();
    color("orange") translate([peg_x, 0, 8.5]) rotate([0, 0, 0]) spring();
}
