"""070 Falter – Rechnung: Massen, Wirkpunkt, Klappflanken (Panel-Druckmodell auf dem Flanken-Mesh), Absinken mit
Fallschirm-V, Schließen beim Anheben und im Stillstand. Rendert die Teile mit OpenSCAD. Schreibt flug.png. Lizenz: CC BY-SA 4.0"""
import subprocess, tempfile, os, re, numpy as np, trimesh
import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
H = os.path.dirname(os.path.abspath(__file__)); SC = os.path.join(H, '070-falter.scad'); T = tempfile.mkdtemp()
def part(p, **kw):
    f = os.path.join(T, p + '.stl'); d = sum([['-D', f'{k}={v}'] for k, v in kw.items()], [])
    subprocess.run(['openscad', '-q', '-D', f'part="{p}"', *d, '-o', f, SC], check=True); return trimesh.load(f)
src = open(SC).read(); num = lambda n: float(re.search(rf'^{n}\s*=\s*([-\d.]+)', src, re.M).group(1))
vec = lambda n: np.array([float(v) for v in re.search(rf'^{n}\s*=\s*\[([^\]]+)\]', src, re.M).group(1).split(',')[:2]] + [num('za')])
CU, PETG, RW, rho, g = 3.5e-3, 1.27e-3, 1.0e-3, 1000.0, 9.81
head, ridge, wing, spine, chin, eye = part('a_head'), part('a_ridge'), part('a_wing'), part('a_spine'), part('a_chin'), part('a_eye')
vec3 = lambda n: np.array([num('ya') if v.strip() == 'ya' else float(v) for v in re.search(rf'^{n}\s*=\s*\[([^\]]+)\]', src, re.M).group(1).split(',')])
Q0, Q1 = vec3('Q0'), vec3('Q1'); Q0[1] = Q1[1] = num('ya'); thmax = num('thmax')
ax = (Q0 - Q1) / np.linalg.norm(Q0 - Q1)                  # Achsrichtung wie openr(+a) in der SCAD (nach vorn-oben)
P0 = Q0
parts = [(head, CU, 2), (ridge, PETG, 2), (wing, PETG, 2), (spine, PETG, 1), (chin, CU, 1), (eye, PETG, 2)]
G = sum(m.volume * r * n for m, r, n in parts); V = sum(m.volume * n for m, r, n in parts); W = G - V * RW
cgi = lambda i: sum(m.volume * r * n * m.center_mass[i] for m, r, n in parts) / G
cbi = lambda i: sum(m.volume * n * m.center_mass[i] for m, r, n in parts) / V
xw = (G * cgi(0) - V * RW * cbi(0)) / W
mw = wing.volume * PETG
print(f'Masse {G:.2f} g (Kopf {2*head.volume*CU:.2f}, Leiste {2*ridge.volume*PETG:.2f}, Bauchkiel {chin.volume*CU:.2f}, Flanken {2*mw:.2f}, Rückgrat {spine.volume*PETG:.2f}) | '
      f'Volumen {V/1000:.2f} ml | W\' {W:.2f} gf')
print(f'Wirkpunkt x {xw:.2f} mm | Rollen: Schwerpunkt z {cgi(2):.2f}, Auftriebspunkt z {cbi(2):.2f} → '
      f'{"stabil" if cgi(2) < cbi(2) else "INSTABIL"} ({cbi(2)-cgi(2):+.2f} mm)')
def rot(v, a):                                         # Rodrigues um ax (Achse durch P0)
    c, s = np.cos(a), np.sin(a); k = ax
    return v * c + np.cross(k, v) * s + np.outer(v @ k, k) * (1 - c)
tri = wing.triangles_center - P0; nrm = wing.face_normals; area = wing.area_faces * 1e-6
r_c = (wing.center_mass - P0); mw_kg = mw * 1e-3; Vw = wing.volume * 1e-9
pts = trimesh.sample.volume_mesh(wing, 20000) - P0
d_perp = np.linalg.norm(pts - np.outer(pts @ ax, ax), axis=1) * 1e-3
Iw = mw_kg * np.mean(d_perp**2); b = 0.016; Lw = 0.027
Ia = 1.1 * rho * np.pi * b**4 / 32 * Lw * 2
print(f'Flanke {mw:.2f} g, I = {Iw*1e9:.0f} + {Ia*1e9:.0f} (Wasser) g·mm²')
wc30 = P0 + rot((wing.center_mass - P0)[None, :], np.radians(thmax))[0]          # Flanken-Schwerpunkt offen
dz = wc30[2] - wing.center_mass[2]
zG30 = cgi(2) + 2 * mw * dz / G; zB30 = cbi(2) + 2 * wing.volume * dz / V
print(f'Rollen offen ({thmax:.0f}°): Schwerpunkt z {zG30:.2f}, Auftriebspunkt z {zB30:.2f} → {"stabil" if zG30 < zB30 else "INSTABIL"} ({zB30-zG30:+.2f} mm)')
inner = (nrm[:, 1] < -0.9) & (wing.triangles_center[:, 1] < 0.05)   # Innenfläche (liegt geschlossen an der Gegenflanke)
Cw, Cl = 1.0, 0.3                                      # Staudruck luvseitig, Sog leeseitig (Newton-Platte, Schätzung)
def wing_load(th, om, vz):
    """Moment um die Achse (+ = öffnen) und z-Kraft einer Flanke bei Öffnung th, Winkelgeschw. om, Ködergeschw. vz."""
    rc = rot(tri, th) * 1e-3; n = rot(nrm, th)
    u = np.array([0, 0, -vz]) - om * np.cross(ax, rc)            # Anströmung relativ zur Fläche
    un = np.einsum('ij,ij->i', u, n)
    if th < np.radians(0.5): un = np.where(inner, 0.0, un)
    p = np.where(un < 0, -0.5 * rho * Cw * un**2, 0.5 * rho * Cl * un**2)  # <0: Druck auf die Fläche
    F = (p * area)[:, None] * n                                    # Druck drückt gegen n
    tau = np.einsum('ij,j->i', np.cross(rc, F), ax).sum()
    rcg = rot(r_c[None, :], th)[0] * 1e-3; Wv = np.array([0, 0, -(mw_kg - rho * Vw) * g])
    tau += np.cross(rcg, Wv) @ ax
    return tau, F[:, 2].sum()
def body_drag(vz):                                    # Kiel + Kopf + Rückgrat (fest), Draufsicht-Fläche
    return -np.sign(vz) * 0.5 * rho * 1.0 * Akeel * vz**2
Akeel = 22e-3 * 12.6e-3 + 11e-3 * 6.8e-3             # Kopf 22×12,6 + Kinngewicht 11×6,8 mm² (Draufsicht, grob)
mtot = G * 1e-3 + rho * np.pi * (6.3e-3)**2 * 0.055   # + mitbewegtes Wasser senkrecht
Wn = W * 1e-3 * g
def sim(phase, T=1.6, dt=4e-4, th0=0.0):
    th, om, vz = th0, 0.0, 0.0; out = []
    for j in range(int(T / dt)):
        t = j * dt
        tau, Fz = wing_load(th, om, vz)
        if phase == 'fall':
            a = (-Wn + 2 * Fz + body_drag(vz)) / mtot; vz += a * dt
        elif phase == 'lift':
            vz = 0.3 if t < 0.6 else 0.0
        else: vz = 0.0
        al = tau / (Iw + Ia); om += al * dt; th += om * dt
        if th <= 0: th, om = 0.0, max(om, 0.0)
        if th >= np.radians(thmax): th, om = np.radians(thmax), min(om, 0.0)
        out.append((t, np.degrees(th), vz))
    return np.array(out)
# Momente statisch (om = 0) über dem Winkel
angs = np.arange(0, thmax + 0.1, 1.0)
M = {lab: np.array([wing_load(np.radians(a), 0, vz)[0] for a in angs]) * 1e6
     for lab, vz in [('Absinken 0,2 m/s', -0.2), ('Absinken 0,4 m/s', -0.4), ('Anheben 0,3 m/s', 0.3), ('Stillstand', 0.0)]}
for lab, m in M.items(): print(f'{lab:17s}: Moment 0° / 10° / {thmax:.0f}° = {m[0]:+.1f} / {m[10]:+.1f} / {m[-1]:+.1f} µN·m (+ öffnet)')
ga = np.arange(0, 40, 0.5); gm = np.array([wing_load(np.radians(a), 0, 0)[0] for a in ga])
print(f'Schwerkraft: Totpunkt bei {ga[np.argmax(gm > 0)]:.1f}°' if (gm > 0).any() else f'Schwerkraft schließt bei jedem Winkel 0–40° (kein Totpunkt)')
def first(a, cond):
    i = np.argmax(cond); return a[i, 0] if cond[i] else float('nan')
fa = sim('fall'); thm = fa[:, 1].max()
print(f'Absinken an lockerer Schnur: Öffnung max {thm:.1f}° (je Flanke), 90 % nach {first(fa, fa[:,1] >= 0.9*thm)*1e3:.0f} ms, '
      f'Sinkgeschwindigkeit {abs(fa[-1,2]):.2f} m/s')
li = sim('lift', T=1.2, th0=np.radians(thmax)); print(f'Anheben 0,3 m/s aus offen: zu (< 1°) nach {first(li, li[:,1] < 1)*1e3:.0f} ms')
st = sim('still', T=3.0, th0=np.radians(thmax)); print(f'Stillstand aus offen (Schwerkraft): zu (< 1°) nach {first(st, st[:,1] < 1)*1e3:.0f} ms')
fig, axs = plt.subplots(1, 2, figsize=(13, 4.6))
axs[0].plot(fa[:, 0], fa[:, 1], c='#2a9d5c', lw=1.6, label='Absinken an lockerer Schnur (aus zu)')
axs[0].plot(li[:, 0], li[:, 1], c='#c45000', lw=1.6, label='Anheben 0,3 m/s (aus offen)')
axs[0].plot(st[:, 0], st[:, 1], c='#555', lw=1.2, ls='--', label='Stillstand (aus offen)')
axs[0].set(xlabel='Zeit [s]', ylabel='Öffnung je Flanke [°]', title='Flanken: auf beim Absinken, zu beim Anheben und in der Ruhe', xlim=(0, 1.6), ylim=(-1, thmax + 3))
axs[0].legend(fontsize=8)
for (lab, m), c in zip(M.items(), ['#7fc79a', '#2a9d5c', '#c45000', '#555']):
    axs[1].plot(angs, m, c=c, lw=1.6, label=lab)
axs[1].axhline(0, c='k', lw=0.6)
axs[1].set(xlabel='Öffnung je Flanke [°]', ylabel='Moment um die Gelenkachse [µN·m]  (+ öffnet)', title='Panel-Druckmodell auf dem Flanken-Mesh'); axs[1].legend(fontsize=8)
for a in axs: a.grid(alpha=0.3)
plt.tight_layout(); plt.savefig(os.path.join(H, 'flug.png'), dpi=130)
