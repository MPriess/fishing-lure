"""068 Nachbeben – Rechnung: Massen, Wirkpunkt, Parallelfeder, Eigenfrequenz, Nachbeben nach einem Rutenruck.
Rendert die STLs mit OpenSCAD (Teilaufruf) und schreibt nachbeben.png.  Lizenz: CC BY-SA 4.0"""
import subprocess, tempfile, os, numpy as np, trimesh
import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
H = os.path.dirname(os.path.abspath(__file__)); SC = os.path.join(H, '068-nachbeben.scad'); T = tempfile.mkdtemp()
def part(p, **kw):
    f = os.path.join(T, p + '.stl'); d = sum([['-D', f'{k}={v}'] for k, v in kw.items()], [])
    subprocess.run(['openscad', '-q', '-D', f'part="{p}"', *d, '-o', f, SC], check=True); return trimesh.load(f)
CU, PETG, RW = 3.5e-3, 1.27e-3, 1.0e-3            # g/mm³ (Kupfer-PLA, PETG, Wasser 4 °C)
body = part('a_body'); spine = part('a_spine'); mass = part('a_mass'); outer = part('a_outer')
mb = 2 * body.volume * CU; ms = spine.volume * PETG; mi = mass.volume * CU; G = mb + ms + mi
xG = (2 * body.volume * CU * body.center_mass[0] + ms * spine.center_mass[0] + mi * mass.center_mass[0]) / G
zG = (2 * body.volume * CU * body.center_mass[2] + ms * spine.center_mass[2] + mi * mass.center_mass[2]) / G
V = outer.volume; B = V * RW; W = G - B; xB, zB = outer.center_mass[0], outer.center_mass[2]
xw = (G * xG - B * xB) / W
print(f'Masse {G:.2f} g (Körper {mb:.2f}, Rückgrat {ms:.2f}, Schwingmasse {mi:.2f}) | Verdrängung {V/1000:.2f} ml | W\' {W:.2f} gf')
print(f'G (x {xG:.2f}, z {zG:.2f}) | B (x {xB:.2f}, z {zB:.2f}) | Wirkpunkt x {xw:.2f} mm')
# ---- Parallelfeder: 2 PETG-Zungen, beidseitig eingespannt, Spitze geführt ----
E, tw, tz, L, s = 2.0e3, 1.0, 0.42, 19.0, 1.2       # N/mm², mm
I = tw * tz**3 / 12; k = 2 * 12 * E * I / L**3       # N/mm
mt = 2 * tw * tz * L * PETG                          # g Zungen
mi_eff = mi + 0.37 * mt                              # mitschwingende Masse (13/35 der Zunge)
sag = mi * 9.81e-3 / k                               # mm Durchhang (in Luft, Kammer)
# Körper mit Mitbewegung (Zusatzmasse quer: ρ·π·(b/2)²·dx über die Breite)
prof = [[26.5,2.8],[21,5.2],[12,6.2],[0,6.2],[-10,5.2],[-18,3.4],[-22.5,2.2]]
xs = np.linspace(-22.5, 26.5, 400); bw = np.interp(xs, [p[0] for p in prof[::-1]], [p[1] for p in prof[::-1]])
ma = np.trapezoid(RW * np.pi * bw**2, xs)            # g (Querschnitt-Halbachse senkrecht zur Bewegung = bw)
Mb = G - mi + ma
mr = mi_eff * Mb / (mi_eff + Mb)
w0 = np.sqrt(k * 1e3 / (mr * 1e-3)); f0 = w0 / 2 / np.pi   # k in N/m, m in kg
sig = lambda d: (k * d / 2) * (L / 2) * (tz / 2) / I       # Biegespannung an der Einspannung [N/mm² = MPa]
print(f'Feder k {k*1e3:.1f} N/m | Durchhang {sag:.2f} mm | Zusatzmasse Wasser {ma:.1f} g | f0 {f0:.1f} Hz')
print(f'Spannung: statisch {sig(sag):.1f} MPa, am Anschlag {sig(sag+s):.1f} MPa')
# ---- Dämpfung ----
nu, mu = 1.57e-6, 1.57e-3                           # 4 °C
dlt = np.sqrt(2 * nu / w0)                           # Stokes-Schicht [m]
A = outer.area * 1e-6                                # m²
cb = 2.0 * mu * A / dlt                              # Wasser-Dämpfung Körper [N·s/m] (Faktor 2: Druck-/Kanteneffekte, Schätzung)
zm = 0.010                                          # Werkstoffdämpfung PETG (Verlustfaktor 0,02)
cm = 2 * zm * np.sqrt(k * 1e3 * mr * 1e-3)
r = mi_eff / (mi_eff + Mb)                           # Körperanteil der Relativbewegung
z_w = cb * r**2 / (2 * np.sqrt(k * 1e3 * mr * 1e-3)) * (Mb / (mi_eff + Mb))**-0  # grob
print(f'Stokes-Schicht {dlt*1e3:.3f} mm | c_Körper {cb*1e3:.2f} mN·s/m | Körperanteil {r:.3f}')
# ---- Simulation: Ruck (Körper geführt: 0,25 m/s aufwärts, 60 ms), danach hängt der Körper an der Schnur ----
# Schnur + Rutenspitze als weiche Feder k_l (Aufhängepunkt bleibt nach dem Ruck stehen), dazu lineare Wasserdämpfung
# der Körperbewegung. So driftet der Körper nicht mehr frei weiter (Fehler der ersten Fassung).
k_l = 8.0                                            # N/m (Rutenspitze + 6 m Mono, Schätzung)
def sim(vj=0.25, tj=0.06, e=0.4, cbf=1.0, zmf=1.0, Tend=4.0, dt=2e-5):
    m1, m2 = Mb * 1e-3, mi_eff * 1e-3; kk = k * 1e3; S = s * 1e-3
    xb = vb = xi = vi = 0.0; out = []; clicks = []; xa = 0.0                # xa: Aufhängepunkt der Schnur
    n = int(Tend / dt)
    for j in range(n):
        t = j * dt; rel = xi - xb
        Fs = -kk * rel - cm * zmf * (vi - vb)
        ai = Fs / m2
        if t < tj: vb = vj; xb += vb * dt; xa = xb                           # Körper geführt (Ruck)
        else:
            ab = (-Fs - cb * cbf * vb - k_l * (xb - xa) - 0.02 * vb) / m1    # 0,02 N·s/m: Widerstand der Grundbewegung
            vb += ab * dt; xb += vb * dt
        vi += ai * dt; xi += vi * dt
        rel = xi - xb
        if abs(rel) > S:                                                     # Anschlag: Stoß mit Restitution e
            sg = np.sign(rel); xi = xb + sg * S
            if t < tj: vi = vb - e * (vi - vb)
            else:
                P = m1 * vb + m2 * vi; vr = -e * (vi - vb)
                vb = (P - m2 * vr) / (m1 + m2); vi = vb + vr
            clicks.append(t)
        if j % 20 == 0: out.append((t, rel * 1e3, vb * 1e3))
    o = np.array(out)
    # Zittern = Schwingkomponente: gleitender Mittelwert über eine Periode 1/f0 abziehen (Hochpass)
    nw = max(1, int(round(1 / f0 / (20 * dt))))
    vm = np.convolve(o[:, 2], np.ones(nw) / nw, mode='same')
    return np.column_stack([o, o[:, 2] - vm]), np.array(clicks)
res = {}
for lab, kw in [('Normal (0,25 m/s)', {}), ('Sanft (0,10 m/s)', dict(vj=0.10)), ('Wasserdämpfung ×3', dict(cbf=3.0)), ('PETG-Dämpfung ×2', dict(zmf=2.0))]:
    o, c = sim(**kw)
    env = np.abs(o[:, 1]); t = o[:, 0]
    pk = np.maximum.accumulate(env[::-1])[::-1]
    after = t > 0.08
    a0 = pk[after][0]; t10 = t[after][np.argmax(pk[after] < 0.1 * a0)] - 0.08
    vbody = np.max(np.abs(o[(t > 0.5) & (t < 0.6), 3]))                 # nur Schwingkomponente
    xbody = vbody / w0
    v01 = np.max(np.abs(o[(t > 0.08) & (t < 0.18), 3]))
    res[lab] = (o, c)
    print(f'{lab:22s}: Klicks {len(c):3d} (bis {c[-1] if len(c) else 0:.2f} s) | Start-Amplitude {a0:.2f} mm | auf 10 % nach {t10:.2f} s | Zittern direkt danach {v01:.1f} mm/s (±{v01/w0:.3f} mm), bei 0,5 s {vbody:.1f} mm/s (±{xbody:.3f} mm)')
# Schwelle: Mindestruck, damit die Masse anschlägt (Geschwindigkeitssprung Δv → Amplitude Δv/ω)
print(f'Anschlag-Schwelle Δv ≈ {s*1e-3*w0*(mi_eff+Mb)/Mb:.3f} m/s')
# ---- Plot ----
fig, ax = plt.subplots(1, 2, figsize=(13, 4.6))
for lab, (o, c) in res.items():
    ax[0].plot(o[:, 0], o[:, 1], lw=0.6, label=lab)
ax[0].axhline(s, c='k', ls=':', lw=0.8); ax[0].axhline(-s, c='k', ls=':', lw=0.8)
ax[0].set(xlabel='Zeit nach dem Ruck [s]', ylabel='Weg der Masse im Körper [mm]', title=f'Nachbeben: f₀ ≈ {f0:.0f} Hz, Anschläge ±{s} mm', xlim=(0, 3))
ax[0].legend(fontsize=8, loc='upper right')
o, c = res['Normal (0,25 m/s)']
m_ = o[:, 0] > 0.065; ax[1].plot(o[m_, 0], o[m_, 3], lw=0.6, c='#ff6a00'); ax[1].set(xlabel='Zeit [s]', ylabel='Zittergeschwindigkeit Körper [mm/s]', title='Was der Barsch spürt: Körperzittern (ohne Grundbewegung)', xlim=(0, 3), ylim=(-20, 20))
for t in c[:60]: ax[1].axvline(t, c='#5a3b26', lw=0.3, alpha=0.4)
ax[1].text(0.98, 0.95, 'braune Striche = Anschlag-Klicks', transform=ax[1].transAxes, ha='right', va='top', fontsize=8)
for a in ax: a.grid(alpha=0.3)
plt.tight_layout(); plt.savefig(os.path.join(H, 'nachbeben.png'), dpi=130)
