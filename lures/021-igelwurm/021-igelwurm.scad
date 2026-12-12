// 021 – Igelwurm
// Wurm/Egel aus TPU, dessen Mittelteil ein KIRIGAMI-Band ist: versetzte Querschnitte.
// Zieht der Schaufelschwanz beim Ruck am Band, knicken die Stege zwischen den
// Schnitten aus der Ebene aus und stellen sich als Schuppen schräg auf
// (Buckling-induced kirigami). Bei Durchhang liegt das Band wieder glatt.
// Folge: Silhouette, Glitzern und Widerstand wechseln im Takt der Rucke.
// Lizenz: CC BY-SA 4.0
//
// Druckkoordinaten = Wasserlage: x nach hinten, z nach oben; flach aufs Bett.

part = "all";        // "all" | "soft" | "hard"
fn = 48; $fn = fn;
t = 0.5;             // Banddicke (soft 0,5 / hard 0,7)

W = 16;              // Bandbreite
K = 50;              // Kirigami-Länge
Lc = 6.0; hinge = 1.0; delta = 1.2; kerf = 0.6;   // Schnittlänge, Gelenk, Steg, Schnittbreite
edge = 0.8;          // massiver Rand vorn/hinten am Band

// Kopf
head_L = 20; head_W = 16; head_H = 10;
wire_d = 1.3; ball_d = 5; wire_z = 7.0; ball_x = 5; ball_z = 2.8;
// Schwanz
stem_L = 8; pad_W = 18; pad_H = 16; pad_t = 1.4;

module head() difference() {
    hull() {
        translate([3,0,head_H/2]) scale([3,head_W/2,head_H/2]) sphere(r=1);
        translate([head_L-3,0,head_H*0.45]) scale([3,head_W/2,head_H*0.45]) sphere(r=1);
        translate([1.5,-head_W/2+1.5,0]) cube([head_L-3, head_W-3, 0.1]);   // flache Druckauflage
    }
    // Drahtkanal: Zugöse vorn (x<0) -> Hakenhänger unten am Kopfende
    hull() { translate([-2,0,wire_z]) sphere(d=wire_d,$fn=12); translate([head_L*0.55,0,wire_z]) sphere(d=wire_d,$fn=12); }
    hull() { translate([head_L*0.55,0,wire_z]) sphere(d=wire_d,$fn=12); translate([head_L*0.75,0,-2]) sphere(d=wire_d,$fn=12); }
    // Ballastkugel (TPU dehnt sich: von unten durch Ø4 eindrücken)
    translate([ball_x,0,ball_z]) sphere(d=ball_d+0.1);
    translate([ball_x,0,-1]) cylinder(d=3.5, h=ball_z+1);
    // Augen
    for (s=[-1,1]) translate([4.5, s*(head_W/2-0.6), head_H*0.62]) sphere(r=1.3);
}

module cuts2d() {
    p = Lc + hinge;
    rows = floor((K - 2*edge + delta) / (kerf + delta));
    for (r=[0:rows-1]) translate([edge + r*(kerf+delta), 0]) {
        if (r%2==0)      // Reihe A: Schnitte zwischen Mittelgelenk und Rand-Gelenk
            for (c=[-1,1]) translate([0, c*(hinge/2 + Lc/2) - Lc/2]) square([kerf, Lc]);
        else {           // Reihe B: Mittelschnitt + zum Rand offene Schnitte
            translate([0,-Lc/2]) square([kerf, Lc]);
            for (c=[-1,1]) translate([0, c > 0 ? Lc/2 + hinge : -W]) square([kerf, W/2 - Lc/2 - hinge + 1]);
        }
    }
}
module band() linear_extrude(t) difference() {
    translate([0,-W/2]) square([K, W]);
    cuts2d();
}
module tail() {
    // Stiel verjüngt + Schaufel (senkrecht zur Zugrichtung, leicht gewölbt)
    hull() { translate([0,-W/2,0]) cube([0.1, W, 1.2]); translate([stem_L,-2.5,0]) cube([0.1,5,4]); }
    translate([stem_L,0,0]) hull() {            // Schaufel, senkrecht zur Zugrichtung
        translate([0,-pad_W/2+2,0]) cube([pad_t, pad_W-4, 0.1]);
        for (s=[-1,1]) translate([0, s*(pad_W/2-2), pad_H-2]) rotate([0,90,0]) cylinder(r=2, h=pad_t);
    }
}
module lure() {
    head();
    translate([head_L-4,0,0]) band();
    translate([head_L-4+K-0.5,0,0]) tail();
}
if (part=="soft") lure();
if (part=="hard") { t = 0.7; lure(); }
if (part=="all") color("SaddleBrown") lure();
