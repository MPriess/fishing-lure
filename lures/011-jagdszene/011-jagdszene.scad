// ============================================================================
// 011 – Jagdszene
// Ein Köder-Gespann, das eine Verfolgungsjagd spielt: vorn ein kleiner Beutefisch,
// dahinter ein junger Hecht, der auf einer Drahtschiene gleitet. Ein weicher
// Elastikzug (Stipp-Gummi oder TPU-Feder) zieht den Jäger zur Beute; seine große
// Tauchschaufel erzeugt Widerstand, der ihn nach hinten drückt. Der Abstand hängt
// so vom Tempo ab: Beim Twitch flieht die Beute (Abstand wächst), in der Pause
// schießt der Jäger nach vorn und „schnappt“ – bei jedem Zupfer eine Attacke.
// Zielt auf Futterneid: Ein großer Raubfisch sieht einen Konkurrenten jagen.
// Lizenz: CC BY-SA 4.0
// ============================================================================

part = "all";  // "prey_r" | "prey_l" | "pred_r" | "pred_l" | "lip_prey" | "lip_pred" | "spring" | "all"
fn   = 48;
$fn  = fn;
gap_show = 22;  // nur Vorschau: Abstand Beute-Schwanz -> Jäger-Nase

// ---------- Beutefisch (Rotauge, 55 mm) ----------------------------------------
prey = [[ 1.5, 3.5, 2.6], [ 8, 8.0, 4.0], [20, 10.0, 4.3], [34, 8.0, 3.6], [46, 4.5, 2.4], [53, 2.6, 1.5]];
prey_L = 53;  prey_fin = 11;
// ---------- Jäger (junger Hecht, 70 mm) ----------------------------------------
pred = [[ 1.0, 2.2, 3.0], [ 8, 4.2, 5.0], [20, 6.5, 5.6], [40, 7.5, 5.6], [56, 6.5, 4.8], [66, 3.5, 2.6], [70, 2.4, 1.6]];
pred_L = 70;  pred_fin = 12;

// ---------- Schiene & Bohrungen -------------------------------------------------
rail_bore = 1.8;   // Jäger gleitet auf 1,0-mm-Edelstahldraht (großzügiges Spiel, kein Klemmen)
rail_len  = 110;   // Länge der Schiene ab Beute-Schwanzöse (Gleitweg ≈ rail_len − pred_L − Stopper)
wire_d    = 1.2;   // Beute: Durchgangsdraht 0,8 mm
spring_peg_x = 4;  // Zapfen auf dem Jäger-Kopf (oben) für den Elastikzug

// ---------- Gewichte ------------------------------------------------------------
prey_ball = [4.5, 12, -3.2];   // [Ø, x, z]
pred_ball = [4.5, 22, -2.8];

// ---------- Tauchschaufeln ------------------------------------------------------
lip_t = 1.4; lip_in = 4.5; lip_ang = 28;
lip_prey = [9, 10];   // [Breite, Länge]  – kleine Schaufel, flinke Beute
lip_pred = [15, 16];  // große Schaufel: Bremse/Widerstand für den Jäger

pins_prey = [[6, 3.5], [40, 1.5]];
pins_pred = [[10, 2.5], [56, 2.5]];
pin_hole  = 1.95;

// ============================================================================
module ell(p) translate([p[0], 0, 0]) scale([max(p[1], p[2]) * 0.9, p[2], p[1]]) sphere(1);
module hullchain(pr) for (i=[0:len(pr)-2]) hull() { ell(pr[i]); ell(pr[i+1]); }
module tailfin(L, len, h) translate([0, 0.8, 0]) rotate([90, 0, 0]) linear_extrude(1.6)
    polygon([[L-4, 1.5], [L+len, h], [L+len-3, 0], [L+len, -h], [L-4, -1.5]]);
module lipslot(w) translate([2.0, 0, -2.0]) rotate([0, -lip_ang, 0]) translate([-0.1, -w/2 - 0.2, -lip_t/2 - 0.15]) cube([lip_in + 0.1, w + 0.4, lip_t + 0.3]);
module lip(w, len) hull() { translate([0, -w/2, 0]) cube([lip_in, w, lip_t]); translate([lip_in + len - w/2, 0, 0]) cylinder(d=w, h=lip_t); }

module prey_body() difference() {
    union() { hullchain(prey); tailfin(prey_L, prey_fin, 7); }
    translate([-3, 0, 0]) rotate([0, 90, 0]) cylinder(d=wire_d, h=prey_L + 4, $fn=24);
    translate([30, 0, 0]) rotate([180, 0, 0]) cylinder(d=wire_d, h=12, $fn=24);       // Bauch-Hakenöse
    translate([prey_ball[1], 0, prey_ball[2]]) rotate([90, 0, 0]) cylinder(d=prey_ball[0] + 0.3, h=prey_ball[0] + 0.3, center=true);
    lipslot(lip_prey[0]);
    for (p=pins_prey) translate([p[0], 0, p[1]]) rotate([90, 0, 0]) cylinder(d=pin_hole, h=4, center=true, $fn=16);
}

module pred_body() difference() {
    union() {
        hullchain(pred); tailfin(pred_L, pred_fin, 8);
        // Rücken- und Afterflosse weit hinten (Hecht-typisch)
        for (s=[1,-1]) translate([0, 0.7, 0]) rotate([90, 0, 0]) linear_extrude(1.4)
            polygon([[50, s*5], [60, s*9.5], [64, s*4]]);
    }
    // durchgehende Gleitbohrung
    translate([-3, 0, 0]) rotate([0, 90, 0]) cylinder(d=rail_bore, h=pred_L + 20, $fn=24);
    // Zapfenloch für den Elastikzug
    translate([spring_peg_x, 0, 1.2]) cylinder(d=1.2, h=10, $fn=16);
    translate([pred_ball[1], 0, pred_ball[2]]) rotate([90, 0, 0]) cylinder(d=pred_ball[0] + 0.3, h=pred_ball[0] + 0.3, center=true);
    lipslot(lip_pred[0]);
    for (p=pins_pred) translate([p[0], 0, p[1]]) rotate([90, 0, 0]) cylinder(d=pin_hole, h=4, center=true, $fn=16);
    // Augen
    for (s=[-1,1]) translate([9, s*4.6, 2.2]) sphere(d=2.6);
}

module half(s) intersection() { children(); translate([-10, s > 0 ? 0 : -20, -20]) cube([110, 20, 40]); }

module spring() {   // TPU-Mäander-Zugfeder (Alternative zu Stipp-Gummi), flach drucken
    n = 80; span = 26; amp = 2.6; turns = 6; t = 0.8; h = 2.0;
    pts = [for (i=[0:n]) let(u=i/n) [amp*sin(360*turns*u), span*u]];
    difference() {
        union() {
            for (i=[0:n-1]) hull() { translate(pts[i]) cylinder(d=t, h=h, $fn=10); translate(pts[i+1]) cylinder(d=t, h=h, $fn=10); }
            translate([0, -2.2]) cylinder(d=4, h=h); translate([0, span + 2.2]) cylinder(d=4, h=h);
        }
        translate([0, -2.2, -1]) cylinder(d=1.5, h=h + 2, $fn=16);
        translate([0, span + 2.2, -1]) cylinder(d=1.5, h=h + 2, $fn=16);
    }
}

if      (part == "prey_r") rotate([90, 0, 0])  half(1)  prey_body();
else if (part == "prey_l") rotate([-90, 0, 0]) half(-1) prey_body();
else if (part == "pred_r") rotate([90, 0, 0])  half(1)  pred_body();
else if (part == "pred_l") rotate([-90, 0, 0]) half(-1) pred_body();
else if (part == "lip_prey") lip(lip_prey[0], lip_prey[1]);
else if (part == "lip_pred") lip(lip_pred[0], lip_pred[1]);
else if (part == "spring") spring();
else {
    color("silver") prey_body();
    color("lightblue", 0.8) translate([2.0, 0, -2.0]) rotate([0, -lip_ang, 0]) translate([lip_in, 0, -lip_t/2]) mirror([1, 0, 0]) lip(lip_prey[0], lip_prey[1]);
    translate([prey_L + prey_fin + gap_show, 0, 0]) {
        color("olivedrab") pred_body();
        color("lightblue", 0.8) translate([2.0, 0, -2.0]) rotate([0, -lip_ang, 0]) translate([lip_in, 0, -lip_t/2]) mirror([1, 0, 0]) lip(lip_pred[0], lip_pred[1]);
    }
    color("gray") translate([prey_L + 2, 0, 0]) rotate([0, 90, 0]) cylinder(d=1.0, h=rail_len, $fn=12);   // Schiene
}
