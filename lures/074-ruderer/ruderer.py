"""074 Ruderer – Rechnung: Massen, Roll-/Nickstabilität, Nasenpropeller als Turbine (Blattelemente, Plattenpolare),
Lastmoment der beiden zwangsgeführten Brustflossen (Kurbelzapfen in Gabel, Flossen als schlagende Platten mit
Zusatzmasse), Lagerreibung → Schlagfrequenz und -ausschlag über dem Einholtempo. Rendert die Teile mit OpenSCAD,
schreibt rudern.png. Lizenz: CC BY-SA 4.0"""
import subprocess, tempfile, os, re, numpy as np, trimesh
import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
H = os.path.dirname(os.path.abspath(__file__)); SC = os.path.join(H, '074-ruderer.scad'); T = tempfile.mkdtemp()
src = open(SC).read(); num = lambda n: float(re.search(rf'(?:^|;)\s*{n}\s*=\s*([-\d.]+)', src, re.M).group(1))
def part(p, **kw):
    f = os.path.join(T, p + str(kw) + '.stl'); d = sum([['-D', f'{k}={v}'] for k, v in kw.items()], [])
    subprocess.run(['openscad', '-q', '-D', f'part="{p}"', *d, '-o', f, SC], check=True); return trimesh.load(f)
CU, PETG, RW, rho, g = 3.5e-3, 1.27e-3, 1.0e-3, 1000.0, 9.81
up, lo, spine, shaft, prop, finr, finl, pin, eye = [part(p) for p in
    ['a_upper', 'a_lower', 'a_spine', 'a_shaft', 'a_prop', 'a_finr', 'a_finl', 'pin', 'a_eye']]
def mir(m):
    c = m.copy(); c.apply_transform(trimesh.transformations.reflection_matrix([0, 0, 0], [0, 1, 0])); return c
parts = [(up, PETG, 1), (mir(up), PETG, 1), (lo, CU, 1), (mir(lo), CU, 1), (spine, PETG, 1), (shaft, PETG, 1), (prop, PETG, 1),
         (finr, PETG, 1), (finl, PETG, 1), (pin, PETG, 2), (eye, PETG, 1), (mir(eye), PETG, 1)]
for m in [up, lo, finr, finl]: assert m.is_watertight
G = sum(m.volume * r * n for m, r, n in parts); V = sum(m.volume * n for m, r, n in parts); W = G - V * RW
cg = lambda i: sum(m.volume * r * n * m.center_mass[i] for m, r, n in parts) / G
cb = lambda i: sum(m.volume * n * m.center_mass[i] for m, r, n in parts) / V
xe, ze = num('xe'), num('ze')
print(f'Masse {G:.2f} g (Unterteile Kupfer {2*lo.volume*CU:.2f}, Oberteil PETG {2*up.volume*PETG:.2f}, Flossen {(finr.volume+finl.volume)*PETG:.2f}, '
      f'Propeller {prop.volume*PETG:.2f}) | Volumen {V/1000:.2f} ml | W\' {W:.2f} gf')
print(f'Schwerpunkt x {cg(0):.2f} / y {cg(1):+.3f} / z {cg(2):.2f} | Auftriebspunkt x {cb(0):.2f} / z {cb(2):.2f} → Rollen '
      f'{"stabil" if cg(2) < cb(2) else "INSTABIL"} ({cb(2)-cg(2):+.2f} mm)')
xw = (G * cg(0) - V * RW * cb(0)) / W
print(f'Wirkpunkt x {xw:.2f} mm, Schnuröse x {xe:.1f} → hängt in Ruhe {abs(np.degrees(np.arctan2(xw-xe, ze-cg(2)))):.1f}° '
      f'{"kopfunter" if xw < xe else "kopfüber"}')
# ---- Propeller ----
Rp, Pp, nb, r0 = num('Rp'), num('Pp'), int(num('nb')), 2.2
rs_ = np.linspace(r0, Rp, 30); dr = (rs_[1] - rs_[0]) * 1e-3
crd = lambda r: (6.0 - 2.4 * (r - r0) / (Rp - r0)) * 1e-3
beta = np.arctan(Pp / (2 * np.pi * rs_))
def Q_aero(om, U):
    r = rs_ * 1e-3; phi = np.arctan2(U, om * r + 1e-12); a = phi - beta
    CL = np.sin(2 * a); CD = 0.04 + 2 * np.sin(a)**2
    return nb * (0.5 * rho * (U**2 + (om * r)**2) * crd(rs_) * (CL * np.sin(phi) - CD * np.cos(phi)) * r * dr).sum()
# ---- Brustflosse: Streifen der Draufsicht (Flossenplatte außerhalb des Körpers), Abstand zur Schwenkachse ----
yp, ec, rc, gk, spn = num('yp'), num('ec'), num('rc'), num('gk'), num('spn')
fr0 = part('a_finr', ph=90)                                                         # bei 90° liegt die rechte Flosse waagerecht
sec = fr0.section(plane_origin=[0, 0, 0], plane_normal=[0, 0, 1]); P2, M2 = sec.to_2D(to_2D=np.eye(4))
from shapely.geometry import LineString
ys = np.linspace(6.6, 6.6 + spn, 70); cs = []
for y in ys:
    cs.append(sum(pg.intersection(LineString([(-30, y), (10, y)])).length for pg in P2.polygons_full))
cs = np.array(cs) * 1e-3; rr = (ys - yp) * 1e-3; dy = (ys[1] - ys[0]) * 1e-3
S_f = (cs * dy).sum(); r_f = (cs * rr * dy).sum() / S_f
I_f = finr.volume * PETG * 1e-3 * (r_f * 0.75)**2 + (rho * np.pi / 4 * cs**2 * rr**2 * dy).sum()   # Masse + Zusatzmasse
print(f'Brustflosse: Fläche je {S_f*1e6:.0f} mm², Flächenschwerpunkt {r_f*1e3:.1f} mm von der Achse, I = {I_f*1e9:.0f} g·mm² (mit Wasser)')
def th_r(p, s=1):                                      # Flossenwinkel [rad] aus Kurbelwinkel, wirksame Exzentrizität (Spiel ab)
    e = ec - gk; return -np.arctan(e * np.cos(p) / (yp + s * e * np.sin(p)))
pp = np.linspace(0, 2 * np.pi, 721); TR, TL = np.degrees(th_r(pp)), np.degrees(th_r(pp, -1))
print(f'Ausschlag rechts {TR.min():+.1f}…{TR.max():+.1f}°, links {TL.min():+.1f}…{TL.max():+.1f}°, '
      f'Flossenspitze ±{(6.6+spn-yp)*np.sin(np.radians((TR.max()-TR.min())/2)):.1f} mm')
def fin_M(th, thd, thdd, U):
    w = thd * rr; v2 = U**2 + w**2; a = np.arctan2(w, U + 1e-9)
    CN = 2 * np.pi * np.sin(a) * np.cos(a) / (1 + 2 / (spn / 4)) + 1.2 * np.sin(a) * np.abs(np.sin(a))
    return (0.5 * rho * v2 * CN * cs * rr * dy).sum() + I_f * thdd
mu, rsh = 0.25, num('rs') * 1e-3
Wrot = (shaft.volume + prop.volume) * (PETG - RW) * 1e-3 * g
def load(om, U, n=72):
    ph = np.linspace(0, 2 * np.pi, n, endpoint=False); h = 1e-3; q = []
    for p in ph:
        Qp = 0
        for s in (1, -1):
            th = th_r(p, s); d1 = (th_r(p + h, s) - th_r(p - h, s)) / (2 * h); d2 = (th_r(p + h, s) - 2 * th + th_r(p - h, s)) / h**2
            M = fin_M(th, d1 * om, d2 * om**2, U); F = M / (yp * 1e-3)
            Qp += M * d1 + mu * abs(F) * rc * 1e-3
            Fs = abs(F)
        q.append(Qp + mu * (Fs + Wrot) * rsh)
    return np.mean(q), np.max(q)
def omega(U):
    om_max = 2 * np.pi * U / (Pp * 1e-3) * 1.1; om = np.linspace(0, om_max, 300)
    net = np.array([Q_aero(o, U) - load(o, U, 36)[0] for o in om])
    if net[0] <= 0: return 0.0, 0.0
    i = np.argmax(net < 0); o = om[i] if i > 0 else om[-1]
    return o, load(o, U)[1]
Us = np.linspace(0.03, 0.30, 28); res = np.array([omega(U) for U in Us]); f = res[:, 0] / (2 * np.pi)
U0 = Us[np.argmax(res[:, 0] > 0)]
print(f'Anlauf ab ≈ {U0:.2f} m/s')
GM = (cb(2) - cg(2)) * 1e-3; Wn = W * 1e-3 * g; amp = (TR.max() - TR.min()) / 2
tip = (6.6 + spn - yp) * np.sin(np.radians(amp))
for Ut in [0.08, 0.10, 0.15, 0.20, 0.25]:
    om, qmax = omega(Ut); qm = load(om, Ut)[0] if om > 0 else 0
    print(f'U = {Ut:.2f} m/s: {om/2/np.pi:5.1f} Hz (Freilauf {Ut/(Pp*1e-3):.1f} Hz) | Flossen ±{amp:.1f}°, Spitze ±{tip:.1f} mm, '
          f'{2*np.pi*om/2/np.pi*tip:.0f} mm/s | Moment mittel {qm*1e6:.2f} / Spitze {qmax*1e6:.2f} µN·m | '
          f'Gegenrollen {np.degrees(qm/(Wn*GM)) if GM>0 else float("nan"):.1f}°')
fig, ax = plt.subplots(1, 2, figsize=(13, 4.6))
ax[0].plot(Us, f, c='#ff6a00', lw=2, label='Flossenschlag = Propellerdrehzahl')
ax[0].plot(Us, Us / (Pp * 1e-3), c='#888', ls='--', lw=1, label=f'Freilauf ohne Last (U / Steigung {Pp:.0f} mm)')
ax[0].axvspan(0.1, 0.25, color='#2a7ab0', alpha=0.08); ax[0].text(0.175, 0.5, 'Winter-Tempo', ha='center', fontsize=9, color='#2a7ab0')
ax[0].set(xlabel='Einholtempo [m/s]', ylabel='Frequenz [Hz]', title=f'Ruderer: Flossen schlagen ab ≈ {U0:.2f} m/s'); ax[0].legend(fontsize=8)
om = omega(0.15)[0]; t = np.linspace(0, 0.4, 800)
ax[1].plot(t * 1e3, np.degrees(th_r(om * t)), c='#ff6a00', lw=1.6, label='rechte Flosse')
ax[1].plot(t * 1e3, np.degrees(th_r(om * t, -1)), c='#2a7ab0', lw=1.2, ls='--', label='linke Flosse')
ax[1].set(xlabel='Zeit [ms]', ylabel='Flossenwinkel [°]', title=f'Brustflossen bei 0,15 m/s ({om/2/np.pi:.1f} Hz, ±{amp:.0f}°)'); ax[1].legend(fontsize=8)
for a in ax: a.grid(alpha=0.3)
plt.tight_layout(); plt.savefig(os.path.join(H, 'rudern.png'), dpi=130)
