// 017 – Fahrstuhl
// Dropshot-/Vertikalelement, das an der Hauptschnur HOCHKLETTERT: Die Schnur läuft durch
// den Körper einer Zuckmücken-Puppe; eine Klemmzunge aus TPU (Sperrklinke, Spitze nach
// unten) lässt den Körper nur nach oben gleiten. Jedes Zittern der Rutenspitze schiebt die
// Puppe ein Stück aufwärts – wie eine schlüpfende Puppe, die zur Oberfläche steigt.
// Lizenz: CC BY-SA 4.0
//
// Koordinaten = Wasserlage gekippt: x = nach OBEN (Kopf), Teilungsebene y = 0.

part = "all";        // "all" | "right" | "left" | "tongue_soft" | "tongue_hard" | "tongue"
fn   = 48; $fn = fn;

// Körperprofil [x, Radius]
prof = [[-15,1.6],[-12,2.4],[-8,2.9],[-4,3.2],[0,3.3],[4,3.4],[7,4.6],[11,5.5],[15,5.9],[18,4.6],[20,2.2]];
seg_dx = 2.6;         // Segmentringe am Hinterleib
seg_d  = 0.35;

line_d  = 1.2;        // Schnurkanal (Mono/Fluo bis 0,40 mm)

// Klemmzunge (Sperrklinke)
tg_ang   = 40;        // Winkel Zunge zur Schnur
tg_t_soft= 0.7;       // Zungendicke weich
tg_t_hard= 1.0;       // Zungendicke hart
tg_w     = 3.0;       // Breite (y)
tg_root  = [12.6,-1.8];   // Fußpunkt (x,z)
tg_tip_z = 0.6;       // Zungenspitze drückt bis an die Kanalwand (Vorspannung)
base_len = 3.6; base_h = 1.6;
pocket_cl = 0.2;

// Hakenöhr-Aufnahme am Schwanz (Schnur läuft durchs Öhr!)
eye_x = -9.5; eye_od = 3.0; eye_t = 0.9; shank_w = 0.9;

// Tarier-Kugel (Stahl 2,5 mm, optional) im Brustteil über dem Schnurkanal
ball_d = 2.5; balls = [[9.5,0]];
ball_z = 2.5;

pin_d = 1.95;

tg_len = (tg_tip_z - tg_root[1]) / sin(tg_ang);
tg_tip = [tg_root[0] - tg_len*cos(tg_ang), tg_tip_z];

module body_solid() {
    for (i=[0:len(prof)-2]) hull() for (j=[i,i+1])
        translate([prof[j][0],0,0]) rotate([0,90,0]) cylinder(r=prof[j][1], h=0.01, center=true);
}
module rings() for (x=[-13:seg_dx:3]) translate([x,0,0]) rotate([0,90,0])
    difference() { cylinder(r=10, h=0.7, center=true); cylinder(r=lookup(x,[for(p=prof)[p[0],p[1]]])-seg_d, h=1, center=true); }

module tongue2d(t) {   // Profil in x-z
    translate([tg_root[0]-0.3, tg_root[1]-base_h]) square([base_len, base_h]);
    hull() {
        translate(tg_root) circle(d=t, $fn=16);
        translate(tg_tip) circle(d=t*0.8, $fn=16);
    }
}
module tongue(t) rotate([90,0,0]) linear_extrude(tg_w, center=true) tongue2d(t);

module pocket() {
    // Raum für Fuß und freie Bewegung der Zunge (nur unterhalb des Schnurkanals)
    translate([0,0,0]) rotate([90,0,0]) linear_extrude(tg_w+2*pocket_cl, center=true)
        offset(delta=pocket_cl) hull() {
            translate([tg_root[0]-0.3, tg_root[1]-base_h]) square([base_len, base_h]);
            translate(tg_tip+[-0.6,-0.6]) square([0.6,0.6]);
            translate([tg_tip[0]-0.6, -line_d/2]) square([tg_root[0]+base_len-tg_tip[0]+0.3, 0.01]);
        }
}

module holes() {
    translate([-30,0,0]) rotate([0,90,0]) cylinder(d=line_d, h=60, $fn=16);       // Schnurkanal
    pocket();
    // Hakenöhr-Tasche (Öhr steht quer zur Schnur) + Schlitz für den Schenkel nach unten
    translate([eye_x,0,0]) rotate([0,90,0]) cylinder(d=eye_od, h=eye_t, center=true);
    translate([eye_x-eye_t/2, -shank_w/2, -10]) cube([eye_t, shank_w, 10]);
    for (b=balls) translate([b[0],0,ball_z]) sphere(d=ball_d+0.15);
    for (p=[[12.8,2.9],[7.0,-2.2]]) translate([p[0],0,p[1]]) rotate([90,0,0]) cylinder(d=pin_d, h=3, center=true, $fn=16);
    // Kiemenbüschel: Loch für weiße Wolle/CDC am Kopf (seitlich versetzt zur Schnur)
    for (m=[0,1]) mirror([0,0,m]) translate([18.0,0,1.7]) rotate([0,30,0]) cylinder(d=1.6, h=5, $fn=12);
}

module body() difference() { body_solid(); holes(); rings(); }
module right_half() intersection() { body(); translate([-50,-50,-50]) cube([100,50,100]); }
module left_half()  intersection() { body(); translate([-50,0,-50])   cube([100,50,100]); }

if (part=="right") rotate([-90,0,0]) right_half();
if (part=="left")  rotate([90,0,0])  left_half();
if (part=="tongue_soft") linear_extrude(tg_w) tongue2d(tg_t_soft);
if (part=="tongue_hard") linear_extrude(tg_w) tongue2d(tg_t_hard);
if (part=="all") {
    rotate([0,-90,0]) {   // aufrecht wie im Wasser
        color("OliveDrab") body();
        color("Orange") tongue(tg_t_soft);
        color("White") translate([-40,0,0]) rotate([0,90,0]) cylinder(d=0.3, h=90, $fn=8);  // Schnur
    }
}
if (part=="cutaway") {   // Schnittbild: rechte Hälfte mit eingelegter Zunge und Schnur
    color("OliveDrab") right_half();
    color("Orange") tongue(tg_t_soft);
    color("White") translate([-19,0,0.45]) rotate([0,90,0]) cylinder(d=0.3, h=42, $fn=8);
}
