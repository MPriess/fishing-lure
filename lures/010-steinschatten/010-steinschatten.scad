// ============================================================================
// 010 – Steinschatten
// Ein Strömungsköder, der IM STAND schwimmt. Vorn sitzt ein beschwerter,
// senkrechter „Stein“ (Rundkörper), der in der Strömung eine Kármánsche
// Wirbelstraße ablöst. Dahinter hängt an einer frei drehenden Öse ein flacher,
// zum Schwanz hin immer dünnerer TPU-Fisch. Wie eine Forelle hinter einem Stein
// (und wie der berühmte tote Fisch im Strömungskanal) wird er von den Wirbeln
// passiv in einen Schlängellauf versetzt („Kármán-Gang“) – ohne Einholen.
// Lizenz: CC BY-SA 4.0
// ============================================================================

part = "all";     // "all" | "stone" | "fish"
fn   = 64;
$fn  = fn;

// ---------- Stein (Wirbelablöser + Gewicht) ------------------------------------
D        = 14;     // Durchmesser = bestimmt Wirbelfrequenz und Wellenlänge
stone_h  = 18;     // Höhe
edge_r   = 2.5;    // Kantenrundung
ball_d   = 8;      // 2 Stahlkugeln Ø 8 unten im Stein
wire_d   = 1.2;
wire_zr  = 0.68;   // Höhe der Drahtbohrung (Anteil der Steinhöhe) – Gewicht unten hält ihn senkrecht

// ---------- Fisch (TPU, flach, Biege-weich) -----------------------------------
fish_L   = 52;     // ≈ 0,75 × Wellenlänge λ = D/St (St ≈ 0,2 -> λ ≈ 70 mm)
fish_h   = 15;     // max. Höhe
t_head   = 4.5;    // Dicke am Kopf
t_tail   = 1.0;    // Dicke am Schwanzstiel (sehr weich)
gap      = 1.6;    // Abstand Steinmitte -> Fischnase in D (Fische „gaiten“ ~1,5–2 D hinter dem Hindernis)
eye_hole = 1.6;    // Öse im Fischkopf (frei drehend am Drahtring)
hook_tab_x = 0.62; // Lage der Haken-Lasche (Anteil der Länge)

// ============================================================================
module stone() {   // Druck: stehend, Kugeltasche von unten (danach mit Epoxid verschließen)
    difference() {
        hull() for (z=[edge_r, stone_h - edge_r]) translate([0, 0, z])
            rotate_extrude() translate([D/2 - edge_r, 0]) circle(r=edge_r);
        translate([0, 0, -1]) cylinder(d=ball_d + 0.3, h=2*ball_d + 1.4);       // 2 Kugeln übereinander
        translate([-D, 0, stone_h*wire_zr]) rotate([0, 90, 0]) cylinder(d=wire_d, h=2*D, $fn=24);
    }
}

function half_h(u) = fish_h/2 * (u < 0.25 ? sqrt(u/0.25)*0.85 + 0.15 : (1 - 0.75*pow((u - 0.25)/0.75, 1.3)));

module fish_outline() {
    N = 40;
    top = [for (i=[0:N]) let(u=i/N) [u*fish_L, half_h(u)]];
    bot = [for (i=[N:-1:0]) let(u=i/N) [u*fish_L, -half_h(u)]];
    union() {
        polygon(concat(top, bot));
        // Schwanzflosse
        polygon([[fish_L - 2, 1.2], [fish_L + 12, 8], [fish_L + 9, 0], [fish_L + 12, -8], [fish_L - 2, -1.2]]);
        // Haken-Lasche am Bauch
        translate([hook_tab_x*fish_L, -half_h(hook_tab_x) + 0.5]) circle(d=4.5);
    }
}

module fish() {    // Druck: flach liegend, Unterseite eben, Oberseite fällt von t_head auf t_tail ab
    difference() {
        intersection() {
            linear_extrude(t_head) fish_outline();
            // Dickenkeil
            hull() {
                translate([-1, -20, 0]) cube([1, 40, t_head]);
                translate([fish_L*0.35, -20, 0]) cube([1, 40, t_head*0.8]);
                translate([fish_L + 14, -20, 0]) cube([1, 40, t_tail]);
            }
        }
        translate([2.6, 0, -1]) cylinder(d=eye_hole, h=10, $fn=20);                               // Kopföse
        translate([hook_tab_x*fish_L, -half_h(hook_tab_x) + 0.5, -1]) cylinder(d=1.6, h=10, $fn=16); // Hakenlasche
        translate([8, 3.2, t_head - 0.6]) cylinder(d=3.2, h=2);                                     // Augenmulde
    }
}

if (part == "stone") stone();
else if (part == "fish") fish();
else {
    color("gray") stone();
    // Fisch steht senkrecht (Seiten nach links/rechts) hinter dem Stein
    color("olive") translate([gap*D, t_head/2, stone_h*wire_zr]) rotate([90, 0, 0]) fish();
    color("silver") translate([-D, 0, stone_h*wire_zr]) rotate([0, 90, 0]) cylinder(d=0.8, h=D + gap*D + 3, $fn=12);
}
