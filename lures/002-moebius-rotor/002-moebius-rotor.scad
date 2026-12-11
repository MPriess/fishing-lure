// ============================================================================
// 002 – Möbius-Rotor
// Ein Spinner-Hybrid, dessen „Blatt“ ein geschlossenes Möbiusband ist. Das Band
// steckt quer auf einer Drahtachse. Durch den Halbtwist stehen die beiden
// Seitenbögen gegensinnig schräg in der Strömung, das erzeugt ein Drehmoment um
// die Zugachse: Der Ring rollt um einen Gewichtskern, Wasser strömt durch das
// Ringinnere und wird verwirbelt. Weil das Band nur eine Seite hat, zeigt es bei
// jeder Umdrehung dieselbe Fläche in allen Winkeln → gleichmäßiges Flankenblitzen.
// Lizenz: CC BY-SA 4.0
// ============================================================================

part = "all";      // "all" (Vorschau mit Draht/Kern) | "ring" (Druckteil)
fn   = 48;         // Rundungen; Export mit -D fn=96
seg  = 144;        // Segmente des Möbiusbands (Export: 240)

// ---------- Band ------------------------------------------------------------
R   = 15;          // Radius der Mittellinie [mm]
w   = 10;          // Bandbreite [mm]
t   = 1.6;         // Banddicke [mm] (≥ 1,6, sonst bricht der Ring beim Biss)

// ---------- Achse / Naben ---------------------------------------------------
bore_d   = 1.2;    // für 0,8-mm-Edelstahldraht, Ring dreht frei
hub_d    = 4.5;    // Naben-Ø
hub_z0   = w/2;    // Achshöhe an der Front-Nabe (Band senkrecht, θ = 0)
hub_z1   = 2.4;    // Achshöhe an der Heck-Nabe (Band liegt flach, θ = 180°)
hub_len0 = t + 3;  // Länge Front-Nabe
hub_len1 = w;      // Länge Heck-Nabe

// ---------- Kern (nur Vorschau) --------------------------------------------
core_d   = 8;      // Messingperle oder Stahlkugel mit Bohrung als Gewichtskern

// ============================================================================
function phi(th) = th/2;
function corner(th, sw, st) =
    let(r=[cos(th), sin(th), 0], z=[0,0,1], f=phi(th),
        d = cos(f)*z + sin(f)*r,
        n = -sin(f)*z + cos(f)*r,
        zc = (w/2)*abs(cos(f)) + (t/2)*abs(sin(f)),   // Unterkante liegt immer auf dem Bett
        c = R*r + [0,0,zc])
    c + sw*(w/2)*d + st*(t/2)*n;

SW = [ 1,-1,-1, 1];
ST = [ 1, 1,-1,-1];

module moebius() {
    pts = [for (i=[0:seg-1]) for (k=[0:3]) corner(360*i/seg, SW[k], ST[k])];
    // Index der Ecke k im Segment i; beim Schließen ist der Querschnitt um 180° gedreht
    function idx(i,k) = i<seg ? i*4 + (k%4) : ((k+2)%4);
    faces = [for (i=[0:seg-1]) for (k=[0:3])
                [idx(i,k), idx(i+1,k), idx(i+1,(k+1)%4), idx(i,(k+1)%4)]];
    polyhedron(points=pts, faces=faces, convexity=6);
}

P0 = [ R, 0, hub_z0];
P1 = [-R, 0, hub_z1];
ax = P0 - P1;
ax_len = norm(ax);
ax_ang = atan2(ax[2], ax[0]);           // Neigung der Achse (≈ 5°)

module on_axis(p) { translate(p) rotate([0, 90 - ax_ang, 0]) children(); }

module hubs() {
    on_axis(P0) cylinder(d=hub_d, h=hub_len0, center=true, $fn=fn);
    // Heck-Nabe sitzt auf dem flach liegenden Band: Tropfenform, damit kein Überhang entsteht
    hull() {
        on_axis(P1) cylinder(d=hub_d, h=hub_len1, center=true, $fn=fn);
        translate([-R - hub_len1/2 + 0.5, -hub_d/4, 0]) cube([hub_len1 - 1, hub_d/2, 0.4]);
    }
}

module bore() { on_axis(P1 + ax/2) cylinder(d=bore_d, h=2*R + 30, center=true, $fn=24); }

module ring() {
    difference() {
        union() { moebius(); hubs(); }
        bore();
        translate([-100,-100,-10]) cube([200,200,10]);   // alles unter dem Bett weg
    }
}

if (part == "ring") ring();
else {
    color("gold") ring();
    color("silver") on_axis(P1 + ax/2) cylinder(d=0.8, h=2*R + 24, center=true, $fn=12);
    color("darkgoldenrod") translate(P1 + ax/2) sphere(d=core_d, $fn=fn);
}
