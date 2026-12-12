"""066 Wendeblatt – Abschätzung der Autorotation, Blinkfrequenz, Anstellung und Lagerreibung.

Autorotation einer freien Platte um ihre Spannweitenachse quer zur Strömung (Lanchester 1907, Fallkarte):
empirisch dreht sie mit einer Spitzen-Schnelllaufzahl k = Ω·c/(2U) ≈ 0,3…0,5 (Literatur-Größenordnung,
aus dem Gedächtnis, nicht nachgeschlagen – Nutzervorgabe: keine Recherche). Die Rechnung nutzt k = 0,4 (0,3…0,5 als Band).
Masse und Schwerpunkt stammen aus den STLs (Kupfer-PLA 3,5 g/ml, PETG 1,27 g/ml).
"""
import numpy as np, trimesh, matplotlib
matplotlib.use("Agg"); import matplotlib.pyplot as plt
import subprocess, os, tempfile

here = os.path.dirname(os.path.abspath(__file__))
scad = os.path.join(here, "066-wendeblatt.scad")
tmp = tempfile.mkdtemp()
def stl(part, **d):
    f = os.path.join(tmp, part + ".stl")
    args = ["openscad", "-q", "-D", f'part="{part}"'] + sum([["-D", f"{k}={v}"] for k, v in d.items()], []) + ["-o", f, scad]
    subprocess.run(args, check=True); return trimesh.load(f)

body = stl("a_body"); bodyL = body.copy(); bodyL.apply_transform(np.diag([1, -1, 1, 1]))
parts = [(body, 3.5), (bodyL, 3.5), (stl("a_spine"), 1.27), (stl("a_blade"), 1.27), (stl("a_pin"), 1.27)]
m = sum(p.volume * r for p, r in parts) / 1000          # g
V = sum(p.volume for p, _ in parts) / 1000              # ml
cg = sum(p.center_mass * p.volume * r for p, r in parts) / 1000 / m
cb = sum(p.center_mass * p.volume for p, _ in parts) / 1000 / V
Wg = m - V                                               # Unterwassergewicht in gf (Wasser 1 g/ml)
cw = (cg * m - cb * V) / Wg                              # Wirkpunkt des Unterwassergewichts
print(f"Masse {m:.2f} g, Volumen {V:.3f} ml, Unterwassergewicht {Wg:.2f} gf, Wirkpunkt x = {cw[0]:.2f} mm")

rho, g = 1000.0, 9.81
c, s = 15e-3, 16e-3          # Blattsehne, Spannweite
x_blade = -30e-3             # Blattmitte x
h_eye = 11.2e-3              # Schnurloch über Wirkpunkt
W = Wg / 1000 * g            # N
nu4, nu20 = 1.57e-6, 1.00e-6
k_nom, k_lo, k_hi = 0.4, 0.3, 0.5
Cd_blade = 1.0               # mittlerer Widerstandsbeiwert der rotierenden Platte (Annahme)
mu, r_bore = 0.3, 0.95e-3    # Reibwert PETG/PETG nass (Annahme), Bohrungsradius

U = np.linspace(0.03, 0.6, 300)
f_rot = lambda k: k * 2 * U / c / (2 * np.pi)          # Umdrehungen pro Sekunde
flash = lambda k: 2 * f_rot(k)                          # 2 Flächenblitze je Umdrehung (seitlicher Betrachter)
Re4, Re20 = U * c / nu4, U * c / nu20
Re_min = 1000.0                                          # angenommene Untergrenze sicherer Autorotation
U_min4, U_min20 = Re_min * nu4 / c, Re_min * nu20 / c

# Anstellung (Nicken) beim Absenken/Anheben an gespannter Schnur: Blattwiderstand hinten gegen Pendel-Rückstellung
F_bl = 0.5 * rho * U**2 * Cd_blade * c * s
M = F_bl * abs(x_blade - cw[0] / 1000)
theta = np.degrees(np.arcsin(np.clip(M / (W * h_eye), 0, 1)))

# Lagerreibung relativ zum aerodynamischen Momentenmaßstab 0,5·ρ·U²·c²·s (unabhängig von U, solange Widerstand > Blattgewicht)
fr = mu * Cd_blade * r_bore / c

# Freier Fall an lockerer Schnur: Köder kippt Kopf voran (Blattachse ∥ Strömung, Blatt steht) – Endgeschwindigkeit
A_front = 11e-3 * 17e-3; Cd_front = 0.5
v_free = np.sqrt(2 * W / (rho * Cd_front * A_front))

for u in [0.1, 0.2, 0.3, 0.4]:
    i = np.argmin(abs(U - u))
    print(f"U = {u:.1f} m/s: {f_rot(k_nom)[i]:.1f} U/s, {flash(k_nom)[i]:.1f} Blitze/s, Re(4 °C) {Re4[i]:.0f}, Nicken {theta[i]:.0f}°")
print(f"Mindestgeschwindigkeit (Re ≥ {Re_min:.0f}): {U_min4:.2f} m/s bei 4 °C, {U_min20:.2f} m/s bei 20 °C")
print(f"Lagerreibung / aerodyn. Moment: {fr*100:.1f} % (Plattengewicht im Wasser vernachlässigbar)")
print(f"Freier Fall Kopf voran: ≈ {v_free:.2f} m/s")

fig, ax = plt.subplots(1, 2, figsize=(15, 5.6))
a = ax[0]
a.fill_between(U, flash(k_lo), flash(k_hi), color="#ff6a00", alpha=0.18, label="Blitze/s, k = 0,3…0,5")
a.plot(U, flash(k_nom), color="#ff6a00", lw=2.5, label="Blitze/s (k = 0,4)")
a.plot(U, f_rot(k_nom), color="#444", lw=1.8, ls="--", label="Umdrehungen/s (k = 0,4)")
a.axvspan(0, U_min4, color="#9fc5e8", alpha=0.35, label=f"Re < 1000 bei 4 °C (U < {U_min4:.2f} m/s)")
a.axvspan(0.1, 0.4, ymin=0, ymax=0.04, color="k", alpha=0.6)
a.text(0.25, 1.0, "typisches Absenken/Anheben", ha="center", fontsize=10)
a.set_xlabel("Vertikalgeschwindigkeit U [m/s]"); a.set_ylabel("Frequenz [1/s]")
a.set_title("Wendeblatt: Drehzahl und Blinkfrequenz (Sehne 15 mm)"); a.grid(alpha=.3); a.legend(loc="upper left")
a = ax[1]
ok = U <= 0.45
a.plot(U[ok], theta[ok], color="#2b6cb0", lw=2.5)
a.axhspan(30, 50, color="#f4cccc", alpha=0.5)
a.text(0.04, 40, "über ≈ 0,35 m/s: Blatt steht schräg im Strom,\nquasistatisches Modell wird ungenau", fontsize=10, va="center")
a.set_xlabel("Vertikalgeschwindigkeit U [m/s]"); a.set_ylabel("Nickwinkel [°]")
a.set_title("Anstellung an gespannter Schnur (Blattwiderstand vs. Pendel)"); a.grid(alpha=.3)
a.text(0.04, 0.95 * theta[ok].max(), f"Wirkpunkt x = {cw[0]:.1f} mm, Schnurloch 11,2 mm darüber\nBlattmitte 32 mm dahinter, Cd = 1,0 (Annahme)", fontsize=10, va="top")
plt.tight_layout(); plt.savefig(os.path.join(here, "wendeblatt.png"), dpi=110)
