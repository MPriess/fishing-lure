"""073 Flatterflosse – Rechnung: Massen und Stabilität; federlose Zwei-Glied-Kette (Stiel + Flosse) in der Anströmung:
Streifen aus den STL-Schnitten, quasistationäre Normalkraft (Anstellung + Querströmung) mit Zusatzmasse, Kupfer-
Augenflecken als Punktmassen. Lineare Stabilität (Eigenwerte ∝ U) und nichtlinearer Grenzzyklus. Schreibt flattern.png.
Lizenz: CC BY-SA 4.0"""
import subprocess, tempfile, os, re, sys, numpy as np, trimesh, shapely.geometry as sg
import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
H = os.path.dirname(os.path.abspath(__file__)); SC = os.path.join(H, '073-flatterflosse.scad'); T = tempfile.mkdtemp()
src = open(SC).read(); num = lambda n: float(re.search(rf'(?:^|;)\s*{n}\s*=\s*([-\d.]+)', src, re.M).group(1))
def part(p, **kw):
    f = os.path.join(T, p + str(kw) + '.stl'); d = sum([['-D', f'{k}={v}'] for k, v in kw.items()], [])
    subprocess.run(['openscad', '-q', '-D', f'part="{p}"', *d, '-o', f, SC], check=True); return trimesh.load(f)
CU, PETG, RW, rho, g = 3.5e-3, 1.27e-3, 1.0e-3, 1000.0, 9.81
up, lo, spine, stalk, fin, spot, eye = [part(p) for p in ['a_upper', 'a_lower', 'a_spine', 'a_stalk', 'a_fin', 'a_rim', 'a_eye']]
parts = [(up, PETG, 2), (lo, CU, 2), (spine, PETG, 1), (stalk, PETG, 1), (fin, PETG, 1), (spot, CU, 1), (eye, PETG, 2)]
G = sum(m.volume * r * n for m, r, n in parts); V = sum(m.volume * n for m, r, n in parts); W = G - V * RW
cg = lambda i: sum(m.volume * r * n * m.center_mass[i] for m, r, n in parts) / G
cb = lambda i: sum(m.volume * n * m.center_mass[i] for m, r, n in parts) / V
xe, ze = num('xe'), num('ze'); xw = (G * cg(0) - V * RW * cb(0)) / W
print(f'Masse {G:.2f} g (Kupfer-Unterteil {2*lo.volume*CU:.2f}, Stiel {stalk.volume*PETG:.2f}, Flosse {fin.volume*PETG:.2f}, Kupfersaum {spot.volume*CU:.2f}) | W\' {W:.2f} gf')
print(f'Rollen {"stabil" if cg(2) < cb(2) else "INSTABIL"} ({cb(2)-cg(2):+.2f} mm) | Wirkpunkt x {xw:.2f}, Öse x {xe:.1f} → Hängelage {np.degrees(np.arctan2(xw-xe, ze-cg(2))):+.1f}°')
x1, x2 = num('x1'), num('x1') - num('L1')
def strips(m, x0, x1_):
    sec = m.section(plane_origin=[0, 0, 0], plane_normal=[0, 1, 0])
    P2, _ = sec.to_2D(to_2D=np.array([[1, 0, 0, 0], [0, 0, 1, 0], [0, -1, 0, 0], [0, 0, 0, 1]]))
    xs = np.linspace(x0, x1_, 120)
    return xs, np.array([sum(p.intersection(sg.LineString([(x, -30), (x, 30)])).length for p in P2.polygons_full) for x in xs])
xs_s, h_s = strips(stalk, x2 + 0.01, x1 - 0.01)
xmin = min(fin.bounds[0][0], spot.bounds[0][0]) + 0.01
xs_f, h_pf = strips(fin, xmin, x2 - 0.01)                            # PETG-Vorderteil
_, h_cu = strips(spot, xmin, x2 - 0.01)                               # Kupfersaum
h_f = h_pf + h_cu
xs = np.concatenate([xs_f, xs_s]); h = np.concatenate([h_f, h_s]) * 1e-3; isfin = np.r_[np.ones(len(xs_f)), np.zeros(len(xs_s))].astype(bool)
dx = np.r_[np.full(len(xs_f), (xs_f[1] - xs_f[0])), np.full(len(xs_s), xs_s[1] - xs_s[0])] * 1e-3
Sf = (h_f * 1e-3 * dx[isfin]).sum(); ARf = (h_f.max() * 1e-3)**2 / Sf; CLa = np.where(isfin, 2 * np.pi * ARf / (2 + ARf), 1.0)
t_f = 1.2e-3
def mstrip(rho_cu):
    mf = (PETG * 1e3 * h_pf * 1e-3 + rho_cu * 1e3 * h_cu * 1e-3) * t_f * dx[isfin]        # kg (Dichten g/mm³ → kg/m³ ×1e6 … s. u.)
    msl = stalk.volume * PETG * 1e-3 * (h_s / h_s.sum())
    return np.r_[mf * 1e3, msl]
ms_cu = mstrip(CU); ms_pe = mstrip(PETG)
ma = rho * np.pi * (h / 2)**2 * dx
J = np.vstack([(xs - x1) * 1e-3, np.where(isfin, (xs - x2) * 1e-3, 0)]); P = np.vstack([np.ones_like(xs), isfin * 1.0])
M_cu = (J * (ms_cu + ma)) @ J.T; M_pe = (J * (ms_pe + ma)) @ J.T; M = M_cu
mc = spot.volume * CU * 1e-3; xc = spot.center_mass[0]
print(f'Flosse {Sf*1e6:.0f} mm² (davon Kupfersaum {(h_cu*1e-3*dx[isfin]).sum()*1e6:.0f} mm²), Streckung {ARf:.2f} | Kupfersaum {mc*1e3:.2f} g, Schwerpunkt {x2-xc:.1f} mm hinter Gelenk 2 | Massenkopplung {M[0,1]/np.sqrt(M[0,0]*M[1,1]):.2f}')
def lin(U, with_cu=True):
    q = 0.5 * rho * U * CLa * h * dx
    K = -(J * q * U) @ P.T; C = (J * q) @ J.T
    Mm = M_cu if with_cu else M_pe
    A = np.block([[np.zeros((2, 2)), np.eye(2)], [-np.linalg.solve(Mm, K), -np.linalg.solve(Mm, C)]])
    ev = np.linalg.eigvals(A); i = np.argmax(ev.real); return ev[i].real, abs(ev[i].imag) / (2 * np.pi)
s1, f1 = lin(1.0); s0, f0 = lin(1.0, False)
print(f'Linear (je m/s Tempo): Anfachung {s1:+.1f} 1/s, Frequenz {f1:.1f} Hz | Saum aus PETG statt Kupfer: {s0:+.1f} 1/s, {f0:.1f} Hz  (> 0 = flattert)')
# ---- Nichtlinearer Grenzzyklus ----
def rhs(st, U):
    q, qd = st[:2], st[2:]
    psi = P.T @ q; yd = J.T @ qd
    a = psi - np.arctan2(yd, U)
    v2 = U**2 + yd**2
    CN = CLa * np.sin(a) * np.cos(a) + 1.8 * np.sin(a) * np.abs(np.sin(a))
    Fy = 0.5 * rho * v2 * CN * h * dx * np.cos(psi)
    Q = J @ Fy
    return np.r_[qd, np.linalg.solve(M, Q)]
S1, S2, EPS = np.radians(30), np.radians(42), 0.3                   # Anschläge (Kollisionsprüfung) und Stoßzahl
def limit(U, T=3.0):
    dt = 1e-4 * 0.15 / max(U, 0.05); st = np.array([np.radians(1.0), 0.0, 0, 0]); out = []; hits = 0
    for k in range(int(T / dt)):
        k1 = rhs(st, U); k2 = rhs(st + dt / 2 * k1, U); k3 = rhs(st + dt / 2 * k2, U); k4 = rhs(st + dt * k3, U)
        st = st + dt / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
        for i, lim in [(0, S1), (1, S2)]:
            if abs(st[i]) > lim: st[i] = np.sign(st[i]) * lim; st[2 + i] = -EPS * st[2 + i]; hits += 1
        if k % 20 == 0: out.append((k * dt, *np.degrees(st[:2])))
    o = np.array(out); tail = o[o[:, 0] > T * 0.6]
    zc = np.where(np.diff(np.sign(tail[:, 1])) > 0)[0]
    f = (len(zc) - 1) / (tail[zc[-1], 0] - tail[zc[0], 0]) if len(zc) > 2 else 0
    return o, np.abs(tail[:, 1]).max(), np.abs(tail[:, 1] + tail[:, 2]).max(), f
res = {}
for U in [0.05, 0.10, 0.15, 0.20, 0.25]:
    o, a1, a2, f = limit(U); res[U] = o
    tip = (x1 - xs.min()) * 1e-3
    print(f'U = {U:.2f} m/s: Flattern {f:.1f} Hz | Stiel ±{a1:.0f}° (Anschlag 30°), Flosse absolut ±{a2:.0f}° | Flossenspitze ±{abs(np.sin(np.radians(a1)))*(x1-x2)+abs(np.sin(np.radians(a2)))*(x2-xs.min()):.1f} mm')
fig, ax = plt.subplots(1, 2, figsize=(13, 4.6))
o = res[0.15]; m_ = o[:, 0] < 1.5
ax[0].plot(o[m_, 0], o[m_, 1], c='#5a3b26', lw=1.2, label='Stiel'); ax[0].plot(o[m_, 0], o[m_, 1] + o[m_, 2], c='#ff6a00', lw=1.4, label='Flosse (absolut)')
ax[0].axhline(30, c='k', ls=':', lw=0.7); ax[0].axhline(-30, c='k', ls=':', lw=0.7)
ax[0].set(xlabel='Zeit [s]', ylabel='Winkel [°]', title='Flattern bei 0,15 m/s: aus 1° Anstoß wächst der Grenzzyklus'); ax[0].legend(fontsize=8)
Us = np.linspace(0.03, 0.3, 30)
ax[1].plot(Us, [f1 * U for U in Us], c='#ff6a00', lw=2, label='Flatterfrequenz (linear, ∝ U)')
fl = [limit(U, 2.0)[3] for U in [0.05, 0.1, 0.15, 0.2, 0.25]]
ax[1].plot([0.05, 0.1, 0.15, 0.2, 0.25], fl, 'o', c='#5a3b26', label='Grenzzyklus (nichtlinear)')
ax[1].axvspan(0.1, 0.25, color='#2a7ab0', alpha=0.08)
ax[1].set(xlabel='Einholtempo [m/s]', ylabel='Frequenz [Hz]', title='Federlos: Frequenz wächst mit dem Tempo'); ax[1].legend(fontsize=8)
for a in ax: a.grid(alpha=0.3)
plt.tight_layout(); plt.savefig(os.path.join(H, 'flattern.png'), dpi=130)
