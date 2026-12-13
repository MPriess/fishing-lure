"""071 Kurbler – Rechnung: Massen, Roll-/Nickstabilität, Nasenpropeller als Turbine (Blattelemente, Plattenpolare),
Lastmoment des zwangsgetriebenen Schwanzes (Kurbelschleife, quasistationäre Plattenkräfte, Trägheit), Lagerreibung →
Zitterfrequenz und -ausschlag über dem Einholtempo. Rendert die Teile mit OpenSCAD, schreibt zittern.png. Lizenz: CC BY-SA 4.0"""
import subprocess, tempfile, os, re, numpy as np, trimesh
import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
H = os.path.dirname(os.path.abspath(__file__)); SC = os.path.join(H, '071-kurbler.scad'); T = tempfile.mkdtemp()
src = open(SC).read(); num = lambda n: float(re.search(rf'(?:^|;)\s*{n}\s*=\s*([-\d.]+)', src, re.M).group(1))
def part(p, **kw):
    f = os.path.join(T, p + str(kw) + '.stl'); d = sum([['-D', f'{k}={v}'] for k, v in kw.items()], [])
    subprocess.run(['openscad', '-q', '-D', f'part="{p}"', *d, '-o', f, SC], check=True); return trimesh.load(f)
CU, PETG, RW, rho, g = 3.5e-3, 1.27e-3, 1.0e-3, 1000.0, 9.81
up, lo, spine, shaft, prop, tail, pin, eye = [part(p) for p in ['a_upper', 'a_lower', 'a_spine', 'a_shaft', 'a_prop', 'a_tail', 'a_pin', 'a_eye']]
parts = [(up, PETG, 2), (lo, CU, 2), (spine, PETG, 1), (shaft, PETG, 1), (prop, PETG, 1), (tail, PETG, 1), (pin, PETG, 1), (eye, PETG, 2)]
G = sum(m.volume * r * n for m, r, n in parts); V = sum(m.volume * n for m, r, n in parts); W = G - V * RW
cg = lambda i: sum(m.volume * r * n * m.center_mass[i] for m, r, n in parts) / G
cb = lambda i: sum(m.volume * n * m.center_mass[i] for m, r, n in parts) / V
xe, ze = num('xe'), num('ze')
print(f'Masse {G:.2f} g (Unterteil Kupfer {2*lo.volume*CU:.2f}, Oberteil PETG {2*up.volume*PETG:.2f}, Schwanz {tail.volume*PETG:.2f}, Propeller {prop.volume*PETG:.2f}) | '
      f'Volumen {V/1000:.2f} ml | W\' {W:.2f} gf')
print(f'Schwerpunkt x {cg(0):.2f} / z {cg(2):.2f} | Auftriebspunkt x {cb(0):.2f} / z {cb(2):.2f} → Rollen '
      f'{"stabil" if cg(2) < cb(2) else "INSTABIL"} ({cb(2)-cg(2):+.2f} mm)')
xw = (G * cg(0) - V * RW * cb(0)) / W
pitch = np.degrees(np.arctan2(xw - xe, ze - cg(2)))
print(f'Wirkpunkt x {xw:.2f} mm, Schnuröse x {xe:.1f} → hängt in Ruhe {abs(pitch):.1f}° {"kopfunter" if xw < xe else "kopfüber"}')
# ---- Propeller ----
Rp, Pp, nb, r0 = num('Rp'), num('Pp'), int(num('nb')), 2.2
rs_ = np.linspace(r0, Rp, 30); dr = (rs_[1] - rs_[0]) * 1e-3
crd = lambda r: (6.0 - 2.4 * (r - r0) / (Rp - r0)) * 1e-3
beta = np.arctan(Pp / (2 * np.pi * rs_))
def Q_aero(om, U):
    r = rs_ * 1e-3; phi = np.arctan2(U, om * r + 1e-12); a = phi - beta
    CL = np.sin(2 * a); CD = 0.04 + 2 * np.sin(a)**2
    return nb * (0.5 * rho * (U**2 + (om * r)**2) * crd(rs_) * (CL * np.sin(phi) - CD * np.cos(phi)) * r * dr).sum()
# ---- Schwanz: Streifen aus der Seitenansicht (tail2d + Stiel), Abstand zur Gelenkachse ----
xt, ec, xbk, gy = num('xt'), num('ec'), num('xbk'), num('gy'); d = xbk - xt
sec = tail.section(plane_origin=[0, 0, 0], plane_normal=[0, 1, 0])
P2, _ = sec.to_2D(to_2D=np.array([[1, 0, 0, 0], [0, 0, 1, 0], [0, -1, 0, 0], [0, 0, 0, 1]]))
xs = np.linspace(-37, xt, 120); hs = []
for x in xs:
    zz = [p for pg in P2.polygons_full for p in [pg.intersection(__import__('shapely').geometry.LineString([(x, -20), (x, 20)])).length]]
    hs.append(sum(zz))
hs = np.array(hs) * 1e-3; rr = (xt - xs) * 1e-3; dx = (xs[1] - xs[0]) * 1e-3
S_t = (hs * dx).sum(); r_t = (hs * rr * dx).sum() / S_t
I_t = tail.volume * PETG * 1e-3 * (r_t * 0.8)**2 + (rho * np.pi / 4 * hs**2 * rr**2 * dx).sum()   # Masse + Zusatzmasse (Platte quer)
AR = (hs.max())**2 / S_t; CLa = 2 * np.pi * AR / (2 + AR)
print(f'Schwanzfläche {S_t*1e6:.0f} mm², Schwerpunktabstand {r_t*1e3:.1f} mm, Streckung {AR:.1f}, I = {I_t*1e9:.0f} g·mm² (mit Wasser)')
th_amp = np.degrees(np.arcsin(ec / d)); th_eff = np.degrees(np.arcsin((ec - gy) / d))
print(f'Kurbel: e = {ec} mm, Hebel {d:.1f} mm → ±{th_amp:.1f}° (mit Spiel {gy} mm: ±{th_eff:.1f}°)')
def tail_moment(th, thd, thdd, U):
    a = th + np.arctan2(thd * rr, U + 1e-9); v2 = U**2 + (thd * rr)**2
    CN = CLa * np.sin(a) * np.cos(a) + 1.2 * np.sin(a) * np.abs(np.sin(a))   # Anstellung + Querströmung
    return (0.5 * rho * v2 * CN * hs * rr * dx).sum() + I_t * thdd
mu, rsh = 0.25, num('rs') * 1e-3
Wrot = (shaft.volume + prop.volume) * (PETG - RW) * 1e-3 * g
def load(om, U, n=72):
    phis = np.linspace(0, 2 * np.pi, n, endpoint=False); q = []
    for p in phis:
        s = (ec - gy) / d                                            # wirksame Exzentrizität (Spiel abgezogen)
        th = np.arcsin(s * np.sin(p)); dth = s * np.cos(p) / np.cos(th)
        thd = dth * om; thdd = -s * np.sin(p) * om**2 / np.cos(th)
        M = tail_moment(th, thd, thdd, U)
        F = M / (d * 1e-3)                                           # Kontaktkraft am Kugelkopf
        q.append(M * dth + mu * (abs(F) + Wrot) * rsh + mu * abs(F) * num('rbk') * 1e-3 * 0.5)
    return np.mean(q), np.max(q)
def omega(U):
    om_max = 2 * np.pi * U / (Pp * 1e-3) * 1.1; om = np.linspace(0, om_max, 300)
    net = np.array([Q_aero(o, U) - load(o, U, 36)[0] for o in om])
    if net[0] <= 0: return 0.0, 0.0
    i = np.argmax(net < 0); o = om[i] if i > 0 else om[-1]
    return o, load(o, U)[1]
Us = np.linspace(0.03, 0.30, 28); res = np.array([omega(U) for U in Us]); f = res[:, 0] / (2 * np.pi)
U0 = Us[np.argmax(res[:, 0] > 0)]
print(f'Anlauf ab ≈ {U0:.2f} m/s (Antriebsmoment im Stillstand > Lastmoment)')
GM = (cb(2) - cg(2)) * 1e-3; Wn = W * 1e-3 * g
for Ut in [0.08, 0.10, 0.15, 0.20, 0.25]:
    om, qmax = omega(Ut); qm = load(om, Ut)[0] if om > 0 else 0
    tip = (xt - (-36.5)) * np.sin(np.radians(th_eff))
    print(f'U = {Ut:.2f} m/s: {om/2/np.pi:5.1f} Hz (Freilauf {Ut/(Pp*1e-3):.1f} Hz) | Schwanz ±{th_eff:.1f}°, Flossenspitze ±{tip:.1f} mm, '
          f'{2*np.pi*om/2/np.pi*tip:.0f} mm/s | Moment mittel {qm*1e6:.2f} / Spitze {qmax*1e6:.2f} µN·m (Antrieb bei 0 U/min {Q_aero(0,Ut)*1e6:.2f}) | '
          f'Gegenrollen {np.degrees(qm/(Wn*GM)) if GM>0 else float("nan"):.1f}°')
fig, ax = plt.subplots(1, 2, figsize=(13, 4.6))
ax[0].plot(Us, f, c='#ff6a00', lw=2, label='Zitterfrequenz = Propellerdrehzahl')
ax[0].plot(Us, Us / (Pp * 1e-3), c='#888', ls='--', lw=1, label=f'Freilauf ohne Last (U / Steigung {Pp:.0f} mm)')
ax[0].axvspan(0.1, 0.25, color='#2a7ab0', alpha=0.08); ax[0].text(0.175, 0.5, 'Winter-Tempo', ha='center', fontsize=9, color='#2a7ab0')
ax[0].set(xlabel='Einholtempo [m/s]', ylabel='Frequenz [Hz]', title=f'Kurbler: zittert ab ≈ {U0:.2f} m/s'); ax[0].legend(fontsize=8)
om = omega(0.15)[0]; t = np.linspace(0, 0.4, 800); s = (ec - gy) / d
ax[1].plot(t * 1e3, np.degrees(np.arcsin(s * np.sin(om * t))), c='#ff6a00', lw=1.6)
ax[1].set(xlabel='Zeit [ms]', ylabel='Schwanzwinkel [°]', title=f'Zwangsgeführtes Schwanzzittern bei 0,15 m/s ({om/2/np.pi:.1f} Hz, ±{th_eff:.0f}°)')
for a in ax: a.grid(alpha=0.3)
plt.tight_layout(); plt.savefig(os.path.join(H, 'zittern.png'), dpi=130)
