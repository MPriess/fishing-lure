// 020 – Phantomrad
// Moiré-Teaser zum Schleppen: ein feststehender Außenkäfig mit N1 Stäben (Stator)
// und ein strömungsgetriebener, leicht schraubig verdrehter Innenkäfig mit N2 = N1-1
// Stäben (Rotor). Wo die Stäbe beider Käfige verzahnen, entsteht ein großes dunkles
// Band; wo sie fluchten, ein helles Fenster. Dreht der Rotor mit ω, läuft dieses Band
// mit N2·ω GEGENLÄUFIG um den Teaser (Nonius-Übersetzung) – aus einer trägen Drehung
// wird ein schnelles, großes Flackern.
// Lizenz: CC BY-SA 4.0
//
// Druckkoordinaten: Achse = z (z = 0 vorn / Zugöse). Montage: Draht entlang der Achse.

part = "all";      // "all" | "stator" | "cap" | "rotor"
fn = 64; $fn = fn;

// Stator (Außenkäfig)
N1 = 8;   s_ro = 15;  s_t = 1.6;  s_duty = 0.5;
L = 66;   end_t = 3;  hub_d = 7;  wire_bore = 1.4;
spokes = 3; spoke_w = 2.4;
// Kiel mit Ballastkugel (hält den Stator aufrecht, damit er nicht mitdreht)
keel_h = 11; keel_t = 3; keel_z = [10, 58]; bulb_d = 11; ball_d = 8; ball_zc = 40;
// Rotor (Innenkäfig)
N2 = 7;   r_ro = 12.0; r_t = 1.4; r_duty = 0.5;
r_len = 52; r_z0 = 7; helix = 10;     // Schraubwinkel der Stäbe gegen die Achse [°]
r_ring = 2.4; r_hub_d = 6; r_stub = 1;  // Nabenstummel für Glasperlen Ø3
pin_d = 1.95;

module slats(N, ro, t, duty, h, twist=0) {
    linear_extrude(h, twist=twist, slices=max(1,ceil(abs(twist)/3)), convexity=6)
        for (i=[0:N-1]) rotate(i*360/N) intersection() {
            difference() { circle(r=ro); circle(r=ro-t); }
            polygon([[0,0],[2*ro,0],[2*ro*cos(360/N*duty), 2*ro*sin(360/N*duty)]]);
        }
}
module end_disc(ro, ri, t, hub, bore) difference() {
    union() {
        difference() { cylinder(r=ro, h=t); translate([0,0,-1]) cylinder(r=ri, h=t+2); }
        cylinder(d=hub, h=t);
        for (i=[0:spokes-1]) rotate(i*360/spokes+90) translate([0,-spoke_w/2,0]) cube([ro-0.5, spoke_w, t]);
    }
    translate([0,0,-1]) cylinder(d=bore, h=t+2, $fn=16);
}
// Kiel liegt in -y (unten in Wasserlage)
module keel(z0, z1) {
    translate([-keel_t/2, -(s_ro+keel_h), z0]) cube([keel_t, keel_h+1, z1-z0]);
    // Bulb: senkrecht druckbar (Zylinder mit 45°-Kegeln)
    translate([0, -(s_ro+keel_h)+1, 0]) {
        translate([0,0,z0+bulb_d/2]) cylinder(d=bulb_d, h=z1-z0-bulb_d);
        translate([0,0,z0]) cylinder(d1=0.01, d2=bulb_d, h=bulb_d/2);
        translate([0,0,z1-bulb_d/2]) cylinder(d1=bulb_d, d2=0.01, h=bulb_d/2);
    }
}
module stator() difference() {
    union() {
        end_disc(s_ro, s_ro-2.5, end_t, hub_d, wire_bore);
        translate([0,0,end_t]) slats(N1, s_ro, s_t, s_duty, L-2*end_t);
        // Ring oben (Klebefläche für den Deckel)
        translate([0,0,L-end_t-2]) difference() { cylinder(r=s_ro, h=2); translate([0,0,-1]) cylinder(r=s_ro-2.5, h=4); }
        keel(keel_z[0], L-end_t);
    }
    // Ballastkugel: Tasche von der Seite (+x) einpressen, mit Epoxid schließen
    translate([0, -(s_ro+keel_h)+1, ball_zc]) hull() { sphere(d=ball_d+0.3); translate([8,0,0]) sphere(d=ball_d+0.3); }
    // Passstiftlöcher für den Deckel
    for (a=[45, 225]) rotate(a) translate([s_ro-1.25,0,L-end_t-3]) cylinder(d=pin_d, h=4, $fn=16);
    translate([0, -(s_ro+keel_h)+2.5, L-end_t-3]) cylinder(d=pin_d, h=4, $fn=16);
}
module cap() difference() {
    union() {
        end_disc(s_ro, s_ro-2.5, end_t, hub_d, wire_bore);
        // Kielstück, damit der Kiel hinten bündig abschließt
        translate([-keel_t/2, -(s_ro+keel_h), 0]) cube([keel_t, keel_h+1, end_t]);
    }
    for (a=[45, 225]) rotate(a) translate([s_ro-1.25,0,-1]) cylinder(d=pin_d, h=end_t+2, $fn=16);
    translate([0, -(s_ro+keel_h)+2.5, -1]) cylinder(d=pin_d, h=end_t+2, $fn=16);
}
module rotor() {
    tw = r_len * tan(helix) / r_ro * 180/PI;   // Drehwinkel über die Länge
    end_disc(r_ro, r_ro-r_t, r_ring, r_hub_d, wire_bore+0.3);
    translate([0,0,-r_stub]) difference() { cylinder(d=r_hub_d-2, h=r_stub+0.6); translate([0,0,-1]) cylinder(d=wire_bore+0.3, h=4, $fn=16); }
    slats(N2, r_ro, r_t, r_duty, r_len, twist=-tw);
    translate([0,0,r_len-r_ring]) rotate(tw) end_disc(r_ro, r_ro-r_t, r_ring, r_hub_d, wire_bore+0.3);
    translate([0,0,r_len-0.6]) difference() { cylinder(d=r_hub_d-2, h=r_stub+0.6); translate([0,0,-1]) cylinder(d=wire_bore+0.3, h=4, $fn=16); }
}

if (part=="stator") stator();
if (part=="cap") cap();
if (part=="rotor") rotor();
if (part=="all") rotate([0,90,0]) rotate([0,0,90]) {   // Achse -> x, Kiel nach unten
    color("DimGray") stator();
    color("DimGray") translate([0,0,L]) mirror([0,0,1]) cap();
    color("Gold") translate([0,0,r_z0]) rotor();
}
