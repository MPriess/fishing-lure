// ============================================================================
// 004 – Schirmqualle
// Ein Vertikal-/Meeresjig mit nachgiebigem TPU-Schirm. Beim Anheben drückt die
// Anströmung von oben die acht Schirmlappen nach unten zusammen: Der Köder
// schießt schlank nach oben. In der Fallphase strömt das Wasser von unten in die
// hohle Schirmseite, die Lappen schnappen auf und bremsen wie ein Fallschirm.
// Jeder Zupfer wird so zu einem Quallen-Pulsschlag. Das Gewicht kommt aus
// austauschbaren Edelstahl-Muttern im Kern, von Barsch bis Dorsch.
// Lizenz: CC BY-SA 4.0
// ============================================================================

part = "all";      // "all" | "bell" (TPU) | "core" (PETG) | "spacer" (PETG, Platzhalter-Mutter)
fn   = 64;
$fn  = fn;

// ---------- Schirm (TPU 95A) ------------------------------------------------
bell_R    = 22;    // Randradius [mm]
bell_H    = 20;    // Höhe Kegel [mm]  (≥ ~0,9·R, sonst zu flacher Überhang beim Druck)
bell_t    = 1.0;   // Wandstärke [mm] (0,8 = weicher Puls, 1,4 = straff)
lobes     = 8;     // Anzahl der Lappen
slit_w    = 1.2;   // Schlitzbreite
slit_frac = 0.68;  // Schlitzlänge als Anteil der Höhe (vom Rand aus)
hub_d     = 9;     // Nabe oben
hub_h     = 4;
rim_wave  = 2.0;   // Lappenenden gewellt (Radiuszuschlag Lappenmitte)

// ---------- Kern (PETG) -----------------------------------------------------
nut_af    = 13;    // Schlüsselweite M8-Mutter (DIN 934) [mm]
nut_h     = 6.5;   // Höhe M8-Mutter
nut_n     = 4;     // Plätze im Kern
nut_clear = 0.35;
core_wall = 1.6;
core_tip  = 9;     // Länge der Spitze unten
skirt_groove = true;   // Rille für Silikonfäden („Tentakel“)

bore_d    = 1.2;   // Draht Ø 0,8 mm

// ============================================================================
core_d = (nut_af + nut_clear) / cos(30) + 2*core_wall;
core_h = nut_n * nut_h + 2;

module bell() {
    difference() {
        union() {
            // Kegelmantel
            difference() {
                hull() {
                    cylinder(r=bell_R + rim_wave, h=0.01);
                    translate([0,0,bell_H]) cylinder(d=hub_d, h=0.01);
                }
                // Innenfläche = Außenfläche um die Wandstärke (senkrecht zur Wand) nach unten versetzt
                translate([0,0,-bell_t/cos(atan(bell_H/(bell_R + rim_wave - hub_d/2)))]) hull() {
                    cylinder(r=bell_R + rim_wave + 1, h=0.01);
                    translate([0,0,bell_H]) cylinder(d=hub_d, h=0.01);
                }
            }
            translate([0,0,bell_H - hub_h + 1]) cylinder(d=hub_d, h=hub_h);
        }
        // Schlitze zwischen den Lappen
        for (i=[0:lobes-1]) rotate([0,0,i*360/lobes])
            translate([0, -slit_w/2, -1]) cube([bell_R + 10, slit_w, bell_H*slit_frac + 1]);
        // Lappenenden rund: Rand wellig beschneiden
        difference() {
            translate([0,0,-1]) cylinder(r=bell_R + rim_wave + 5, h=bell_H*slit_frac*0.5);
            for (i=[0:lobes-1]) rotate([0,0,(i+0.5)*360/lobes])
                translate([0,0,-2]) scale([1, 0.42, 1]) cylinder(r=bell_R + rim_wave, h=bell_H);
        }
        translate([0,0,-1]) cylinder(d=bore_d, h=bell_H + 10, $fn=24);
    }
}

module hex_pocket(h) cylinder(d=(nut_af + nut_clear)/cos(30), h=h, $fn=6);

module core() {   // Druck: Öffnung nach unten (Spitze oben); hier in Druckausrichtung
    difference() {
        union() {
            cylinder(d=core_d, h=core_h);
            translate([0,0,core_h]) cylinder(d1=core_d, d2=4, h=core_tip);
        }
        translate([0,0,-1]) hex_pocket(nut_n*nut_h + 1);
        // 45°-Abschluss statt Brücke
        translate([0,0,nut_n*nut_h - 0.01])
            cylinder(d1=(nut_af + nut_clear)/cos(30), d2=1, h=(nut_af)/2, $fn=6);
        translate([0,0,-1]) cylinder(d=bore_d, h=core_h + core_tip + 2, $fn=24);
        if (skirt_groove) translate([0,0,core_h + 1.5])
            rotate_extrude() translate([core_d/2 - 0.2, 0]) circle(d=1.6, $fn=16);
    }
}

module spacer() {   // Platzhalter statt Mutter, damit der Stapel fest sitzt
    difference() {
        cylinder(d=nut_af/cos(30) - 0.2, h=nut_h, $fn=6);
        translate([0,0,-1]) cylinder(d=3, h=nut_h + 2);
    }
}

if (part == "bell") bell();
else if (part == "core") core();
else if (part == "spacer") spacer();
else {
    // Montiert: Kern unter der Nabe, Spitze nach unten
    color("orchid", 0.85) bell();
    color("lightgray") translate([0,0,bell_H - hub_h + 1]) mirror([0,0,1]) core();
    color("silver") translate([0,0,-core_h - core_tip - 10]) cylinder(d=0.8, h=core_h + core_tip + bell_H + 18, $fn=12);
}
