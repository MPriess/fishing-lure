// 015 – Glasbrut
// Dropshot-Köder als durchsichtige Fischbrut aus klarem PETG. Statt Farbe trägt er ein
// Muster aus einzeln gedruckten, ausgerichteten Rippen ("Myomere"): Jede Rippe ist genau
// EINE Extrusionsbahn – die Polymerketten liegen längs der Bahn, das Material wird
// doppelbrechend. Rücken- und Bauchrippen stehen gegenläufig (±60°). Für Menschen ist
// der Köder fast unsichtbar, für Fische mit Polarisationssehen flimmert er bei jedem
// Zittern wie echte, glasklare Fischlarven (deren Muskeln ebenfalls doppelbrechend sind).
// Lizenz: CC BY-SA 4.0
//
// Druckausrichtung = Modell: Fisch liegt flach auf der Seite (z = Körperbreite).

part = "all";        // "all" | "body"
fn = 48; $fn = fn;

L      = 55;         // Länge ohne Schwanzflosse
H      = 12.5;       // größte Körperhöhe
T      = 4.0;        // Körperbreite (= Druckhöhe)
wall   = 0.9;        // Außenkontur (2 Bahnen)
rib_w  = 0.5;        // Myomer-Rippe = 1 Bahn (Linienbreite 0,5 im Slicer!)
rib_pitch = 3.2;     // Abstand der Myomere
rib_ang   = 60;      // Winkel Rippe zur Längsachse
chord_h   = 3.6;     // "Chorda" (Rückgrat-Steg) mit Drahtkanal
wire_d    = 1.2;
snout     = 4.5;     // massiver Kopfblock (Öse)
eye_r     = 1.9;     eye_pos = [-7.5, 1.7];
tail_len  = 13;      tail_h = 11; tail_T = 2.0;

// Seitenprofil (x, halbe Höhe oben, halbe Höhe unten)
prof = [[-1.5,1.4,1.4],[-6,4.6,4.4],[-16,6.3,6.2],[-30,5.6,5.0],[-42,3.6,3.0],[-L,1.8,1.8]];

module outline2d() for (i=[0:len(prof)-2]) hull() for (j=[i,i+1])
    translate([prof[j][0],(prof[j][1]-prof[j][2])/2]) scale([1.6,(prof[j][1]+prof[j][2])/2]) circle(r=1);

module ribs2d() {
    for (x=[-snout-1.5 : -rib_pitch : -L+2]) {
        // Rücken: "<" nach hinten oben, Bauch nach hinten unten (gegenläufig)
        translate([x,0]) rotate(180-rib_ang) translate([0,-rib_w/2]) square([20,rib_w]);
        translate([x,0]) rotate(180+rib_ang) translate([0,-rib_w/2]) square([20,rib_w]);
    }
}

module tail2d() {
    difference() {
        polygon([[-L+2,-1.6],[-L+2,1.6],[-L-tail_len,tail_h/2],[-L-tail_len+4,0],[-L-tail_len,-tail_h/2]]);
        offset(delta=-wall) polygon([[-L+2,-1.6],[-L+2,1.6],[-L-tail_len,tail_h/2],[-L-tail_len+4,0],[-L-tail_len,-tail_h/2]]);
    }
    // Flossenstrahlen (je 1 Bahn)
    intersection() {
        polygon([[-L+2,-1.6],[-L+2,1.6],[-L-tail_len,tail_h/2],[-L-tail_len+4,0],[-L-tail_len,-tail_h/2]]);
        for (a=[-24,-12,0,12,24]) translate([-L+1,0]) rotate(180+a) translate([0,-rib_w/2]) square([tail_len+4,rib_w]);
    }
}

module body2d() {
    difference() { outline2d(); offset(delta=-wall) outline2d(); }          // Kontur
    intersection() { outline2d(); union() {
        ribs2d();
        translate([-L,-chord_h/2]) square([L,chord_h]);                      // Chorda
        translate([-snout,-10]) square([snout+2,20]);                        // Kopfblock
        translate(eye_pos) circle(r=eye_r);                                  // Auge (schwarz anmalen)
        translate([eye_pos[0]-3.5,-3.8]) circle(r=1.6);                      // Kiemendeckel-Punkt
    }}
}

module glasbrut() {
    difference() {
        union() {
            linear_extrude(T) body2d();
            linear_extrude(tail_T) tail2d();
        }
        // Drahtkanal in der Chorda, Mitte der Breite
        translate([2,0,T/2]) rotate([0,-90,0]) cylinder(d=wire_d, h=L-1, $fn=16);
        // Pupillen-Mulde für Farbe / 2-mm-Perle
        translate([eye_pos[0],eye_pos[1],T-0.6]) cylinder(r=1.0, h=1);
        translate([eye_pos[0],eye_pos[1],-0.4]) cylinder(r=1.0, h=1);
    }
}

glasbrut();
