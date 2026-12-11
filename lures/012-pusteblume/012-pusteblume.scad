// 012 – Pusteblume
// Eis-/Vertikalköder, der wie ein Löwenzahnsamen fällt: Ein poröser Speichenkranz
// (Porosität ~0,85–0,92) erzeugt einen abgelösten Wirbelring über dem Köder,
// der ihn sehr langsam, senkrecht und ruhig absinken lässt.
// Lizenz: CC BY-SA 4.0
//
// Druckausrichtung = Kopf nach unten: Kranz flach auf dem Bett, Stiel und Körper
// wachsen senkrecht nach oben. Im Wasser hängt der Körper UNTER dem Kranz.

part = "all";          // "all" | "crown6" | "crown10" | "crown16"
spokes = 10;           // Speichenzahl: 6 = Taumel (eps≈0,92), 10 = Ruhig (≈0,88), 16 = Bremse (≈0,82)
fn = 48;
$fn = fn;

// --- Kranz (Pappus) ---
crown_r   = 22;        // Radius bis Speichenspitze
crown_t   = 1.0;       // Speichenhöhe (= Dicke in Fallrichtung)
spoke_w0  = 1.0;       // Speichenbreite an der Nabe
spoke_w1  = 0.6;       // Speichenbreite an der Spitze
knob_r    = 0.8;       // Knopf an der Speichenspitze (Pappus-Härchen, schont Schnur)
hub_r     = 3.0;       // Nabe
hub_h     = 2.2;

// --- Schnabel (Stiel) ---
stem_r    = 1.6;
stem_len  = 9;

// --- Körper (Achäne / Larve) ---
body_len  = 16;        // Länge des Samenkörpers
body_r    = 3.6;       // größter Radius
cone_h    = 2.2;       // 45°-Übergang Stiel -> Körper
rib_n     = 6;         // Längsrippen wie bei der Achäne
rib_d     = 0.35;      // Rippentiefe

// --- Drahtachse ---
wire_d    = 1.2;       // Kanal für 0,8-mm-Edelstahldraht

module spoke(a) {
    rotate([0,0,a])
    hull() {
        translate([hub_r-0.5,0,0]) cylinder(d=spoke_w0, h=crown_t, $fn=16);
        translate([crown_r-knob_r,0,0]) cylinder(d=spoke_w1, h=crown_t, $fn=16);
    }
    rotate([0,0,a]) translate([crown_r-knob_r,0,0]) cylinder(r=knob_r, h=crown_t, $fn=20);
}

module body() {
    z0 = hub_h + stem_len;
    // Übergang Stiel -> Körper (45°, stützfrei)
    translate([0,0,z0]) cylinder(r1=stem_r, r2=stem_r+cone_h, h=cone_h);
    // Spindel: Ellipsoid, untere Hälfte durch Kegel gestützt
    difference() {
        hull() {
            translate([0,0,z0+cone_h]) cylinder(r=stem_r+cone_h, h=0.01);
            translate([0,0,z0+cone_h+body_len*0.35]) scale([1,1,1.0]) sphere(r=body_r);
            translate([0,0,z0+cone_h+body_len-1.2]) sphere(r=1.2);
        }
        // Längsrillen
        for (i=[0:rib_n-1]) rotate([0,0,i*360/rib_n+30])
            translate([body_r+0.9-rib_d,0,z0+cone_h+1.5]) cylinder(r=0.9, h=body_len-4, $fn=12);
    }
}

module pusteblume(n) {
    difference() {
        union() {
            for (i=[0:n-1]) spoke(i*360/n);
            cylinder(r=hub_r, h=hub_h);
            cylinder(r=stem_r, h=hub_h+stem_len+0.1);
            body();
        }
        translate([0,0,-1]) cylinder(d=wire_d, h=100, $fn=16);
        // Fase der Drahtöffnung am Bett (Elefantenfuß)
        translate([0,0,-0.01]) cylinder(d1=wire_d+0.8, d2=wire_d, h=0.4, $fn=16);
    }
}

if (part=="crown6")  pusteblume(6);
if (part=="crown10") pusteblume(10);
if (part=="crown16") pusteblume(16);
if (part=="all") {
    // Vorschau in Wasserlage: Kranz oben, drei Varianten nebeneinander
    for (k=[0:2]) translate([k*50-50,0,0]) mirror([0,0,1])
        color(k==1 ? "Gold" : "Wheat") pusteblume([6,10,16][k]);
}
