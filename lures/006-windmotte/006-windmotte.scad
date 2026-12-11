// ============================================================================
// 006 – Windmotte
// Ein Oberflächenköder, der vom WIND angetrieben wird, während er stillliegt.
// Auf dem Rücken des schwimmenden Käfer-/Mottenkörpers dreht sich ein kleiner
// Savonius-Rotor (arbeitet bei jeder Windrichtung). Der gezahnte Rotorfuß zupft
// bei jeder Umdrehung zwei Monofil-„Fühlerbeine“, deren Spitzen auf der
// Wasseroberfläche liegen: Sie zucken und erzeugen feine Ringwellen wie ein
// zappelndes, ins Wasser gefallenes Insekt – ganz ohne Einholen, ohne Batterie.
// Lizenz: CC BY-SA 4.0
// ============================================================================

part = "all";      // "all" | "body" | "rotor"
fn   = 64;
$fn  = fn;

// ---------- Körper (schwimmend, Unterseite flach) -----------------------------
body_a  = 22;      // halbe Länge
body_b  = 19;      // halbe Breite
body_c  = 14;      // Höhe
wall_note = "Druck: 3 Perimeter, 4 Deckschichten, 8 % Füllung -> dicht und leicht";

// ---------- Rotor (Savonius) -------------------------------------------------
rot_h    = 16;     // Schaufelhöhe
blade_r  = 6;      // Radius einer Halbschale
overlap  = 2.4;    // Überlappung der Schalen (verbessert Anlauf)
blade_t  = 0.8;    // Schaufeldicke (2 Linien à 0,4)
base_r   = 10;     // Fußscheibe
base_t   = 1.0;
teeth    = 6;      // Zupfzähne am Fuß
tooth_l  = 2.2;    // Zahnüberstand
hub_d    = 3.2;
axle_d   = 1.2;    // Bohrung für 0,8-mm-Achsdraht
spacer   = 1.5;    // Abstand Rotorfuß – Körperoberseite (Perle)

// ---------- Zupfbeine ---------------------------------------------------------
pluck_r  = base_r + tooth_l*0.55;   // Lage der Zupfbeine: im Zahnweg, außerhalb der Scheibe
pluck_ang = [45, 225];              // zwei Beine diagonal
leg_hole = 1.0;                     // Löcher für Monofil 0,3–0,4 mm (eingeklebt)
legs     = [[-12, 12.5], [0, 15], [12, 12.5]];   // 3 Beinpaare an den Flanken [x, |y|]

// ---------- Draht & Gewicht ---------------------------------------------------
wire_d   = 1.2;
wire_z   = 2.5;
ball_d   = 6;      // Stahlkugel Ø 6 im Kiel
ball_x   = 3;

// ============================================================================
function surf_z(x, y) = body_c * sqrt(max(0, 1 - pow(x/body_a, 2) - pow(y/body_b, 2)));

module body() {
    difference() {
        intersection() {
            scale([body_a, body_b, body_c]) sphere(1);
            translate([-50, -50, 0]) cube([100, 100, 50]);
        }
        // Durchgangsdraht: Schnuröse vorn, Hakenöse hinten unten
        translate([-body_a - 2, 0, wire_z]) rotate([0, 90, 0]) cylinder(d=wire_d, h=2*body_a + 4, $fn=24);
        // Achsloch (Achsdraht wird eingeklebt), endet über dem Durchgangsdraht
        translate([0, 0, wire_z + 2]) cylinder(d=1.0, h=body_c, $fn=16);
        // Kugeltasche von unten (nach dem Einkleben mit Epoxid verschließen)
        translate([ball_x, 0, -1]) cylinder(d=ball_d + 0.3, h=ball_d + 1);
        // Zupfbein-Löcher (senkrecht)
        for (a=pluck_ang) translate([pluck_r*cos(a), pluck_r*sin(a), wire_z + 2]) cylinder(d=leg_hole, h=body_c, $fn=12);
        // Beinlöcher (senkrecht, an den Flanken)
        for (l=legs, s=[-1,1]) translate([l[0], s*l[1], 1.5]) cylinder(d=leg_hole, h=body_c, $fn=12);
        // Flügeldecken-Naht als Zierrille
        translate([-body_a, -0.4, body_c - 1]) cube([body_a*1.2, 0.8, 5]);
    }
}

module blade(s) {
    // Halbschale, Mittelpunkt um (blade_r - overlap/2) seitlich versetzt
    translate([0, s*(blade_r - overlap/2), 0]) rotate([0, 0, s > 0 ? 0 : 180])
        difference() {
            cylinder(r=blade_r, h=rot_h);
            translate([0, 0, -1]) cylinder(r=blade_r - blade_t, h=rot_h + 2);
            translate([-blade_r - 1, 0, -1]) cube([2*blade_r + 2, blade_r + 1, rot_h + 2]);
        }
}

module rotor() {   // Druck: Fußscheibe unten, ohne Stützen
    difference() {
        union() {
            cylinder(r=base_r, h=base_t);
            for (i=[0:teeth-1]) rotate([0, 0, i*360/teeth])
                hull() { translate([base_r - 1, -0.9, 0]) cube([0.1, 1.8, base_t]); translate([base_r + tooth_l - 0.4, -0.4, 0]) cube([0.4, 0.8, base_t]); }
            blade(1); blade(-1);
            cylinder(d=hub_d, h=rot_h);
        }
        translate([0, 0, -1]) cylinder(d=axle_d, h=rot_h + 2, $fn=24);
    }
}

if (part == "body") body();
else if (part == "rotor") rotor();
else {
    color("saddlebrown") body();
    color("khaki") translate([0, 0, body_c + spacer]) rotor();
    color("silver") translate([0, 0, wire_z + 2]) cylinder(d=0.8, h=body_c + spacer + rot_h + 3, $fn=12);
    // Zupfbeine (Monofil) angedeutet
    color("white") for (a=pluck_ang) translate([pluck_r*cos(a), pluck_r*sin(a), 0]) {
        z0 = surf_z(pluck_r*cos(a), pluck_r*sin(a));
        translate([0, 0, z0]) cylinder(d=0.4, h=body_c + spacer + base_t + 1 - z0, $fn=8);
        translate([0, 0, body_c + spacer + base_t + 1]) rotate([0, 0, a]) rotate([0, 120, 0]) cylinder(d=0.4, h=28, $fn=8);
    }
    color("white") for (l=legs, s=[-1,1]) translate([l[0], s*l[1], surf_z(l[0], l[1])])
        rotate([s*-60, 0, 0]) cylinder(d=0.4, h=14, $fn=8);
}
