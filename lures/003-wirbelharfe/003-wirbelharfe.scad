// ============================================================================
// 003 – Wirbelharfe
// Ein sinkender Schwimmköder mit austauschbarem Wirbelkiel: Ein senkrechter
// Rundstab unter dem Bauch löst beim Einholen eine Kármánsche Wirbelstraße ab.
// Die wechselseitig abreißenden Wirbel schaukeln den Köder mit einer Frequenz
// f ≈ 0,2 · v / D. Über den Stab-Ø D wählt der Angler die Vibrationsfrequenz
// passend zu Einholtempo und Zielfisch, wie das Stimmen einer Saite.
// Lizenz: CC BY-SA 4.0
// ============================================================================

part   = "all";    // "all" | "right" | "left" | "keel" | "plug"
fn     = 48;
$fn    = fn;

// ---------- Körper ----------------------------------------------------------
// Stützstellen des Fischprofils: [x, halbe Höhe, halbe Breite, z-Mitte]
prof = [[ 1.5, 3.5, 3.0, 0.5],
        [ 7,   7.5, 5.5, 0.5],
        [16,  10.0, 6.8, 0.0],
        [28,  11.0, 7.0,-0.5],
        [40,  10.2, 6.4,-0.5],
        [52,   7.8, 4.8, 0.0],
        [62,   5.2, 3.2, 0.5],
        [69,   3.2, 2.0, 0.5]];
L        = 70;       // Körperlänge ohne Schwanzflosse
fin_len  = 18;       // Länge Schwanzflosse
fin_h    = 13;       // halbe Höhe der Schwanzflosse am Ende
fin_t    = 2.4;      // Dicke Schwanzflosse (je Hälfte 1,2)
eye_x    = 9;  eye_z = 3.2; eye_d = 4.5;   // Augenmulde (für Klebeaugen)

// ---------- Draht ------------------------------------------------------------
wire_d   = 1.2;      // Kanal für 0,8-mm-Edelstahldraht
wire_z   = 0;
hook_x   = 61;       // hier knickt der Draht nach unten zur Hakenöse

// ---------- Gewicht ----------------------------------------------------------
ball_d   = 6;        // Stahlkugeln Ø 6 mm
balls    = [[20,-5.0],[44,-4.2]];   // [x, z] der Kugeltaschen

// ---------- Kiel -------------------------------------------------------------
keel_x   = 33;       // Lage des Kiels (unter dem Schwerpunkt)
sock_d   = 4.3;      // Buchse im Bauch
sock_h   = 6;
keel_d   = 8;        // Ø des Wirbelstabs [mm]: 6 / 8 / 10 / 12
keel_h   = 16;       // Länge des Wirbelstabs unter dem Bauch
peg_d    = 4.0;      // Zapfen
peg_h    = 5.6;

// ---------- Passstifte -------------------------------------------------------
pins = [[12, 3.5], [52, 3.0]];     // [x, z], Loch für 1,75-mm-Filament
pin_hole = 1.95;  pin_depth = 3;

// ============================================================================
module ell(p) translate([p[0], 0, p[3]]) scale([max(p[2],p[1])*0.9, p[2], p[1]]) sphere(1);

module hull_body() {
    for (i=[0:len(prof)-2]) hull() { ell(prof[i]); ell(prof[i+1]); }
}

module tail_fin() {
    rotate([90,0,0]) linear_extrude(fin_t, center=true)
        offset(r=1) offset(delta=-1)
        polygon([[L-8, 2.5],[L+fin_len, fin_h],[L+fin_len-4, 0.5],[L+fin_len, -fin_h+2],[L-8,-2.5]]);
}

function h_at(x) = lookup(x, [for (p=prof) [p[0], p[1]-p[3]]]);   // Bauchtiefe (positiv)

module cavities() {
    // Drahtkanal: waagerecht, dann senkrecht zur Hakenöse
    translate([-2, 0, wire_z]) rotate([0,90,0]) cylinder(d=wire_d, h=hook_x+2, $fn=24);
    translate([hook_x, 0, wire_z]) rotate([180,0,0]) cylinder(d=wire_d, h=20, $fn=24);
    // Kugeltaschen
    for (b=balls) translate([b[0], 0, b[1]]) rotate([90,0,0]) cylinder(d=ball_d+0.2, h=ball_d+0.2, center=true);
    // Kielbuchse
    translate([keel_x, 0, -h_at(keel_x)-1]) cylinder(d=sock_d, h=sock_h+1);
    // Augenmulden
    for (s=[-1,1]) translate([eye_x, s*(eye_d/2 + 5.4), eye_z]) sphere(d=eye_d);
}

module pin_holes() {
    for (p=pins) translate([p[0], 0, p[1]]) rotate([90,0,0]) cylinder(d=pin_hole, h=2*pin_depth, center=true, $fn=16);
}

module body() {
    difference() {
        union() { hull_body(); tail_fin(); }
        cavities();
        pin_holes();
    }
}

module half(s) {   // s = +1 rechts, -1 links; Teilungsebene y = 0
    intersection() {
        body();
        translate([-50, s > 0 ? 0 : -50, -50]) cube([200, 50, 100]);
    }
}

module keel(d=keel_d) {
    // Druck stehend, Zapfen oben. Ein Schlitz macht den Zapfen federnd.
    difference() {
        union() {
            if (d > 0) {
                translate([0,0,1]) cylinder(d=d, h=keel_h-1);
                cylinder(d1=d-2, d2=d, h=1);          // kleine Fase unten
            } else cylinder(d=sock_d+3, h=1.2);       // Stopfen (ohne Kiel fischen)
            translate([0,0, d>0 ? keel_h : 1.2]) {
                cylinder(d=peg_d, h=peg_h-0.8);
                translate([0,0,peg_h-0.8]) cylinder(d1=peg_d+0.4, d2=peg_d-0.4, h=0.8);   // Rastwulst
            }
        }
        translate([-0.6, -5, (d>0 ? keel_h : 1.2) + 1]) cube([1.2, 10, peg_h+1]);        // Federschlitz
    }
}

if (part == "right") rotate([90,0,0]) half(1);
else if (part == "left") rotate([-90,0,0]) half(-1);
else if (part == "keel") keel(keel_d);
else if (part == "plug") keel(0);
else {
    color("lightsteelblue") body();
    color("orange") translate([keel_x, 0, -h_at(keel_x) - keel_h]) keel(keel_d);
    color("silver") translate([-4, 0, wire_z]) rotate([0,90,0]) cylinder(d=0.8, h=hook_x+4, $fn=12);
}
