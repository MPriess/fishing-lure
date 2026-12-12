// 043 – Meeresleuchten
// Nacht-Twitchbait fürs Meer mit LEBENDEM Meeresleuchten: Ein Glasfläschchen (2-ml-Gewindeflasche 12×32 mm)
// voll Pyrocystis-Kultur (biolumineszente Dinoflagellaten) sitzt in einem gefensterten Körper.
// Die Zellen blitzen nur, wenn das Wasser um sie geschert wird: Jeder Twitch wirft eine Glasperle durch
// das Fläschchen – der Köder leuchtet blau auf, genau wie ein Fischchen, das nachts durch leuchtendes
// Plankton flieht ("Einbrecher-Alarm"-Effekt). In Ruhe ist er dunkel. Tagsüber lädt Licht durch die Fenster
// die Algen wieder auf (Photosynthese).
// Lizenz: CC BY-SA 4.0
//
// Koordinaten = Wasserlage: x nach vorn, z nach oben, Teilungsebene y = 0.

part = "all";   // "all" | "right" | "left" | "tail_right" | "tail_left" | "cut"
$fn = 40;

prof = [[40,3.5,4.5,-1],[34,7,9,-0.5],[24,8.5,11.5,0],[8,8.6,11.8,0],[-10,8.4,11.2,0],[-17,8.1,10.6,0],[-22,7.9,10.3,0]];
prof_tail = [[-20,7.6,10.2,0],[-29,5.2,7.6,0.3],[-37,3,4.8,0.5],[-41,1.6,2.8,0.5]];
x_rear = -20;                 // Rückfläche Körper / Stirn des Schwanzstopfens

// ---------- Fläschchen ----------
vial_d = 12.0;  vial_l = 35.5;         // 2-ml-Gewindeflasche inkl. Kappe (Ø11,6–12,0 × 32 + Kappe)
tun_d  = 12.8;  tun_z = 1.5;           // Tunnel für das Fläschchen
tun_x  = [x_rear-0.01, 19];            // von hinten eingeschoben
spig_l = 3.0;                          // Zapfen des Schwanzstopfens im Tunnel
windows_x = [[-15,-8],[-4,2.5],[6.5,13]];   // Fenster (dazwischen 4-mm-Rippen)
win_z  = [-3.5, 6.5];                  // seitliche Fenster
win_top_y = 3.6;                       // Rückenfenster (halbe Breite)

// ---------- Draht, Ballast, Stifte, Lippe ----------
wire_d = 1.3;
wpath = [[47,-2],[38,-2],[32,-7.6],[-18,-7.6]];
eyes  = [[20,-7.6,-16.5],[-15,-7.6,-15.5]];     // Bauchösen vorn/hinten (x, z_von, z_bis)
balls = [];                                 // kein Zusatzballast nötig: Glas + Kultur trimmen den Köder (optional Stahl Ø4 bei [27,-2.5])
pins  = [[32,3.5],[22,-2]]; pin_d = 1.95;
lock_pin = [x_rear+1.5, tun_z];             // Querstift (Filament) sichert den Schwanzstopfen
lip_root = [36,-6]; lip_len = 16; lip_ang = 38; lip_w = 8; lip_t = 1.6;

module ell(p,k=0) translate([p[0],0,p[3]]) scale([3.2,max(p[1]-k,0.1),max(p[2]-k,0.1)]) sphere(r=1);
module chain(pr,k=0) for (i=[0:len(pr)-2]) hull() { ell(pr[i],k); ell(pr[i+1],k); }
module seg(p,q,d) hull() { translate([p[0],0,p[1]]) sphere(d=d,$fn=16); translate([q[0],0,q[1]]) sphere(d=d,$fn=16); }

module tunnel() translate([tun_x[0],0,tun_z]) rotate([0,90,0]) cylinder(d=tun_d,h=tun_x[1]-tun_x[0],$fn=48);
module windows() for (w=windows_x) {
  hull() for (x=[w[0]+1.5,w[1]-1.5], z=[win_z[0]+1.5,win_z[1]-1.5]) translate([x,0,z]) rotate([90,0,0]) cylinder(r=1.5,h=40,center=true,$fn=16);
  hull() for (x=[w[0]+1.5,w[1]-1.5], y=[-win_top_y+1.5,win_top_y-1.5]) translate([x,y,0]) cylinder(r=1.5,h=30,$fn=16);
}
module wire(e=0) { for (i=[0:len(wpath)-2]) seg(wpath[i],wpath[i+1],wire_d+e);
                   for (q=eyes) seg([q[0],q[1]],[q[0],q[2]],wire_d+e); }
module lip() translate([lip_root[0],0,lip_root[1]]) rotate([0,lip_ang,0])
  hull() for (y=[-lip_w/2+1.5,lip_w/2-1.5]) { translate([0,y,0]) rotate([0,90,0]) cylinder(d=lip_t,h=0.1,$fn=12);
                                               translate([lip_len,y*1.15,0]) rotate([0,90,0]) cylinder(r=1.5,h=lip_t,center=true,$fn=24); }
module pins_() for (p=pins) translate([p[0],0,p[1]]) rotate([90,0,0]) cylinder(d=pin_d,h=60,center=true,$fn=16);
module lockpin() translate([lock_pin[0],0,lock_pin[1]]) rotate([90,0,0]) cylinder(d=pin_d,h=60,center=true,$fn=16);
module balls_() for (b=balls) translate([b[0],0,b[1]]) sphere(d=b[2]+0.3,$fn=32);
module body_outer() intersection() { chain(prof); translate([x_rear,-50,-50]) cube([100,100,100]); }
module body_holes() { tunnel(); windows(); wire(); pins_(); lockpin(); balls_(); }
module body() difference() { union() { body_outer(); lip(); } body_holes(); }
module tail_outer() intersection() { chain(prof_tail); translate([-60,-50,-50]) cube([60+x_rear,100,100]); }
module tail() difference() {
  union() { tail_outer();
            translate([x_rear-0.01,0,tun_z]) rotate([0,90,0]) cylinder(d=tun_d-0.4,h=spig_l,$fn=48); }
  lockpin();
}
module half(r) intersection() { children(); translate([-100, r ? -50 : 0, -50]) cube([200,50,100]); }
module vial() translate([tun_x[1]-0.5-vial_l,0,tun_z]) rotate([0,90,0]) {
  cylinder(d=vial_d-0.4,h=vial_l-4); translate([0,0,vial_l-4]) cylinder(d=vial_d,h=4); }
module loop_xz(c,r) translate([c[0],0,c[1]]) rotate([90,0,0]) rotate_extrude($fn=24) translate([r,0]) circle(d=1.1,$fn=10);
module wire_all() { wire(); loop_xz([47+2.4,-2],2.4); for (q=eyes) loop_xz([q[0],q[2]-2.4],2.4); }

if (part=="right")      rotate([-90,0,0]) half(true)  body();
if (part=="left")       rotate([90,0,0])  half(false) body();
if (part=="tail_right") rotate([-90,0,0]) half(true)  tail();
if (part=="tail_left")  rotate([90,0,0])  half(false) tail();
if (part=="all")  { color("DarkSlateGray") body(); color("DarkSlateGray") tail(); color("DeepSkyBlue",0.6) vial(); color("Silver") wire_all(); }
if (part=="cut")  { color("DarkSlateGray") half(false) body(); color("DarkSlateGray") half(false) tail(); color("DeepSkyBlue",0.6) vial(); color("Silver") wire_all(); }
