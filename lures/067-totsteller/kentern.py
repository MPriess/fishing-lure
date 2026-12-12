"""067 Totsteller – Kentern bei lockerer Schnur, Zurückrollen bei Zug.

Rollgleichung um die Längsachse durch den Schwerpunkt G (Winkel φ, 0 = Rücken oben):
    (J + J_a) φ'' = (B + D)·d_B·sin φ  −  T·d_e·sin φ  −  M_damp(φ')
  B   Auftrieb (Gewicht des verdrängten Wassers), greift im Volumenschwerpunkt an, d_B = z_G − z_B > 0 (kopflastig!)
  D   Widerstand beim Absinken (= Unterwassergewicht im stationären Fall), Annahme: greift ebenfalls bei B an
  T   Schnurzug an der Rückenöse, d_e = z_Öse − z_G
  J_a Zusatz-Trägheit des Wassers (Streifenmethode, Ellipsenquerschnitte), M_damp quadratisch (Platten-Ansatz, Cd = 1,5)
Kentern, sobald T < T* = (B + D)·d_B / d_e. Massen, Trägheit und Querschnitte stammen aus den STLs.
"""
import numpy as np, trimesh, subprocess, os, tempfile, matplotlib
matplotlib.use("Agg"); import matplotlib.pyplot as plt
from scipy.integrate import solve_ivp

here = os.path.dirname(os.path.abspath(__file__)); scad = os.path.join(here, "067-totsteller.scad"); tmp = tempfile.mkdtemp()
def stl(part):
    f = os.path.join(tmp, part + ".stl"); subprocess.run(["openscad", "-q", "-D", f'part="{part}"', "-o", f, scad], check=True); return trimesh.load(f)
mir = lambda m: m.copy().apply_transform(np.diag([1, -1, 1, 1]))
back, belly, spine = stl("a_back"), stl("a_belly"), stl("a_spine")
parts = [(back, 3.5), (mir(back), 3.5), (belly, 1.27), (mir(belly), 1.27), (spine, 1.27)]   # g/ml = g/cm³
cav = [s for s in belly.split() if s.volume < 0]
Vcav = -2 * sum(s.volume for s in cav) / 1000
m = sum(p.volume * r for p, r in parts) / 1000                       # g
Vs = sum(p.volume for p, _ in parts) / 1000; V = Vs + Vcav           # ml
G = sum(p.center_mass * p.volume * r for p, r in parts) / 1000 / m
cc = cav[0].center_mass if cav else np.zeros(3)
Bc = (sum(p.center_mass * p.volume for p, _ in parts) / 1000 + np.array([cc[0], 0, cc[2]]) * Vcav) / V
Wg = m - V
xw = (G[0] * m - Bc[0] * V) / Wg
z_eye = 13.0
dB = (G[2] - Bc[2]) * 1e-3; de = (z_eye - G[2]) * 1e-3
# Trägheit um die x-Achse durch G [kg m²]
J = 0.0
for p, r in parts:
    I = p.moment_inertia * r * 1e-12                        # trimesh: Einheitsdichte in mm⁵; × r [g/cm³ = 1e-3 g/mm³] × 1e-9 → kg m²
    d = p.center_mass - G
    J += I[0, 0] + r * p.volume * 1e-12 * (d[1]**2 + d[2]**2)   # Steiner-Anteil
# Streifenmethode für Zusatzträgheit und Dämpfung
rho, g = 1000.0, 9.81
asm = trimesh.util.concatenate([back, mir(back), belly, mir(belly), spine])
Ja, Cdamp = 0.0, 0.0; dx = 1.0
for x in np.arange(asm.bounds[0, 0] + 0.5, asm.bounds[1, 0], dx):
    sec = asm.section(plane_origin=[x, 0, 0], plane_normal=[1, 0, 0])
    if sec is None: continue
    v = sec.vertices; z1, z2 = v[:, 2].min(), v[:, 2].max(); b = (v[:, 1].max() - v[:, 1].min()) / 2
    a = (z2 - z1) / 2; zc = (z1 + z2) / 2
    a_, b_, off = a * 1e-3, b * 1e-3, (zc - G[2]) * 1e-3
    Ja += np.pi / 8 * rho * (a_**2 - b_**2)**2 * dx * 1e-3   # Rollen einer Ellipse um ihre Mitte
    Ja += np.pi * rho * a_**2 * off**2 * dx * 1e-3            # Querversatz des Querschnitts gegenüber G (Schwojen-Zusatzmasse)
    r1, r2 = (z1 - G[2]) * 1e-3, (z2 - G[2]) * 1e-3
    Cdamp += 0.5 * rho * 1.5 * (abs(r1)**4 + abs(r2)**4) / 4 * dx * 1e-3
Jt = J + Ja
B, W = V * 1e-3 * g, Wg * 1e-3 * g                         # N
print(f"Masse {m:.2f} g, Volumen {V:.3f} ml (Luftkammern {Vcav:.2f} ml), Unterwassergewicht {Wg:.2f} gf")
print(f"G z = {G[2]:.2f} mm, B z = {Bc[2]:.2f} mm → d_B = {dB*1e3:.2f} mm (kopflastig); Öse {z_eye} mm → d_e = {de*1e3:.2f} mm")
print(f"Wirkpunkt x = {xw:.2f} mm; J = {J*1e9:.0f} g·mm², Zusatzträgheit J_a = {Ja*1e9:.0f} g·mm², Dämpfung C = {Cdamp*1e9:.2f} (×1e-9 N·m·s²)")
Tstar_still = B * dB / de; Tstar_fall = (B + W) * dB / de
print(f"Kenterschwelle T*: {Tstar_still/W:.3f}·W' (stehend, lockere Schnur), {Tstar_fall/W:.3f}·W' (im Absinken)")

def run(phi0, T, D, tend=2.0):
    def f(t, y):
        ph, om = y
        M = ((B + D) * dB - T * de) * np.sin(ph) - Cdamp * om * abs(om)
        return [om, M / Jt]
    return solve_ivp(f, [0, tend], [phi0, 0.0], max_step=1e-3, dense_output=True)
cases = [("Pause, Schnur locker (T = 0)", np.radians(5), 0.0, 0.0, "#d62728"),
         ("Absinken, Schnur locker (T = 0, D = W')", np.radians(5), 0.0, W, "#ff7f0e"),
         ("Zug T = W' (Hängen) ab 175°", np.radians(175), W, 0.0, "#1f77b4"),
         ("Ruck T = 2·W' ab 175°", np.radians(175), 2 * W, 0.0, "#2ca02c")]
fig, ax = plt.subplots(1, 2, figsize=(15, 5.6))
for name, p0, T, D, col in cases:
    s = run(p0, T, D); t = np.linspace(0, 2, 2001); ph = np.degrees(s.sol(t)[0])
    ax[0].plot(t, ph, color=col, lw=2.2, label=name)
    if p0 < 1:
        i = np.argmax(ph >= 150); print(f"{name}: 5° → 150° in {t[i]:.2f} s" if ph.max() >= 150 else f"{name}: max {ph.max():.0f}°")
    else:
        i = np.argmax(ph <= 30); print(f"{name}: 175° → 30° in {t[i]:.2f} s" if ph.min() <= 30 else f"{name}: min {ph.min():.0f}°")
ax[0].set_xlabel("Zeit [s]"); ax[0].set_ylabel("Rollwinkel φ [°] (0 = Rücken oben, 180 = Bauch oben)")
ax[0].set_title("Kentern und Zurückrollen (aus STL-Massen, Streifenmethode)"); ax[0].grid(alpha=.3); ax[0].legend(fontsize=9)
ax[0].set_yticks([0, 30, 60, 90, 120, 150, 180])
Tr = np.linspace(0, 1.2, 300)
Mnet = (B * dB - Tr * W * de) * 1e6
ax[1].plot(Tr, Mnet / (B * dB * 1e6), color="#444", lw=2.2)
ax[1].axhline(0, color="k", lw=0.8); ax[1].axvline(Tstar_still / W, color="#d62728", ls="--")
ax[1].text(Tstar_still / W + 0.02, 0.4, f"T* = {Tstar_still/W:.2f}·W'\n(darunter kentert er)", color="#d62728")
ax[1].fill_between(Tr, -15, 1.2, where=Tr < Tstar_still / W, color="#f4cccc", alpha=0.5)
ax[1].set_ylim(-14, 1.5); ax[1].set_xlabel("Schnurzug T / W'"); ax[1].set_ylabel("Kippmoment / (B·d_B)  (>0: kentert)")
ax[1].set_title("Bifurkation: Schnurzug entscheidet über aufrecht oder bauchoben"); ax[1].grid(alpha=.3)
plt.tight_layout(); plt.savefig(os.path.join(here, "kentern.png"), dpi=110)
