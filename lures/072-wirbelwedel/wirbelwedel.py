"""072 Wirbelwedel – Rechnung: Massen und Stabilität, frei drehbare Schwanzflosse als Wetterfahne (Steifigkeit und Dämpfung
aus der Anströmung, Streifen aus dem STL-Schnitt), Eigenfrequenz/Tempo gegen Strouhal-Frequenz/Tempo des Kragens,
erzwungene Antwort auf die Nachlaufböen. Schreibt resonanz.png.  Lizenz: CC BY-SA 4.0"""
import subprocess, tempfile, os, re, sys, numpy as np, trimesh, shapely.geometry as sg
import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
H = os.path.dirname(os.path.abspath(__file__)); SC = os.path.join(H, '072-wirbelwedel.scad'); T = tempfile.mkdtemp()
src = open(SC).read(); num = lambda n: float(re.search(rf'(?:^|;)\s*{n}\s*=\s*([-\d.]+)', src, re.M).group(1))
DEF = dict(a.split('=') for a in sys.argv[1:])                      # Variantenrechnung: python3 wirbelwedel.py Lf=14 Hf=7
def part(p, **kw):
    kw = {**{k: v for k, v in DEF.items()}, **kw}
    f = os.path.join(T, p + str(kw) + '.stl'); d = sum([['-D', f'{k}={v}'] for k, v in kw.items()], [])
    subprocess.run(['openscad', '-q', '-D', f'part="{p}"', *d, '-o', f, SC], check=True); return trimesh.load(f)
CU, PETG, RW, rho, g, nu = 3.5e-3, 1.27e-3, 1.0e-3, 1000.0, 9.81, 1.57e-6
up, lo, spine, tail, pin, eye = [part(p) for p in ['a_upper', 'a_lower', 'a_spine', 'a_tail', 'a_pin', 'a_eye']]
parts = [(up, PETG, 2), (lo, CU, 2), (spine, PETG, 1), (tail, PETG, 1), (pin, PETG, 1), (eye, PETG, 2)]
G = sum(m.volume * r * n for m, r, n in parts); V = sum(m.volume * n for m, r, n in parts); W = G - V * RW
cg = lambda i: sum(m.volume * r * n * m.center_mass[i] for m, r, n in parts) / G
cb = lambda i: sum(m.volume * n * m.center_mass[i] for m, r, n in parts) / V
xe, ze = num('xe'), num('ze'); xw = (G * cg(0) - V * RW * cb(0)) / W
print(f'Masse {G:.2f} g (Kupfer-Unterteil {2*lo.volume*CU:.2f}, PETG-Oberteil {2*up.volume*PETG:.2f}, Schwanz {tail.volume*PETG:.2f}) | '
      f'Volumen {V/1000:.2f} ml | W\' {W:.2f} gf')
print(f'Rollen: Schwerpunkt z {cg(2):.2f}, Auftriebspunkt z {cb(2):.2f} → {"stabil" if cg(2) < cb(2) else "INSTABIL"} ({cb(2)-cg(2):+.2f} mm) | '
      f'Wirkpunkt x {xw:.2f}, Öse x {xe:.1f} → Hängelage {np.degrees(np.arctan2(xw-xe, ze-cg(2))):+.1f}°')
# ---- Flosse: Streifen hinter der Gelenkachse ----
xt, Dk = num('xt'), num('Dk')
sec = tail.section(plane_origin=[0, 0, 0], plane_normal=[0, 1, 0])
P2, _ = sec.to_2D(to_2D=np.array([[1, 0, 0, 0], [0, 0, 1, 0], [0, -1, 0, 0], [0, 0, 0, 1]]))
polys = P2.polygons_full
x0 = xt - Dk / 2                                                      # Kragenrand: davor liegt die Flosse im Kragen-Schatten
xs = np.linspace(min(p.bounds[0] for p in polys), x0, 160); dx = (xs[1] - xs[0]) * 1e-3
hs = np.array([sum(p.intersection(sg.LineString([(x, -30), (x, 30)])).length for p in polys) for x in xs]) * 1e-3
rr = (xt - xs) * 1e-3
S = (hs * dx).sum(); AR = hs.max()**2 / S; CLa = 2 * np.pi * AR / (2 + AR)
K1 = 0.5 * rho * CLa * (hs * rr * dx).sum()                          # Moment je (U²·rad)
C1 = 0.5 * rho * CLa * (hs * rr**2 * dx).sum()                       # Dämpfung je U
It = tail.volume * PETG * 1e-3 * ((tail.center_mass[0] - xt) * 1e-3)**2 * 1.2 + (rho * np.pi / 4 * hs**2 * rr**2 * dx).sum()
fn_U = np.sqrt(K1 / It) / (2 * np.pi)                                # Eigenfrequenz je (m/s)
zeta = C1 / (2 * np.sqrt(K1 * It))                                   # tempounabhängig
St = 0.21; fs_U = St / (Dk * 1e-3)
print(f'Flosse {S*1e6:.0f} mm², Streckung {AR:.2f}, I = {It*1e9:.0f} g·mm² (mit Wasser) | Dämpfungsgrad aus der Anströmung ζ = {zeta:.2f}')
print(f'Eigenfrequenz Wetterfahne {fn_U:.1f} Hz je m/s | Wirbelablösung Kragen Ø{Dk:.0f}: {fs_U:.1f} Hz je m/s | Verhältnis f_n/f_s = {fn_U/fs_U:.2f}')
# ---- Erzwungene Antwort: Querböe der Wirbelstraße, abklingend hinter dem Kragen (Schätzung) ----
s_ = (xt - xs) * 1e-3 / (Dk * 1e-3)                                  # Abstand hinter der Kragenmitte in D
gust = 0.35 * np.exp(-np.clip(s_ - 0.5, 0, None) / 2.5)               # v'/U: ≈ 0,35 im Bildungsbereich, Abklingen ~ 2,5 D
a_eff = (hs * rr * gust * dx).sum() / (hs * rr * dx).sum()
def amp(r):                                                           # r = f_s / f_n
    return a_eff / np.sqrt((1 - r**2)**2 + (2 * zeta * r)**2)
r0 = fs_U / fn_U; th = np.degrees(amp(r0))
print(f'Wirksame Böe α\' ≈ {np.degrees(a_eff):.1f}° | Antwort bei f_s/f_n = {r0:.2f}: Schwanz ±{th:.1f}° (Anschlag ±17°)')
L_tip = (xt - xs.min()) * 1e-3
for U in [0.05, 0.10, 0.15, 0.20, 0.25]:
    f = fs_U * U; Re = U * Dk * 1e-3 / nu
    print(f'U = {U:.2f} m/s: Zittern {f:4.1f} Hz (Re_D {Re:.0f}), Flossenspitze ±{L_tip*np.sin(np.radians(min(th,17)))*1e3:.1f} mm, '
          f'{2*np.pi*f*L_tip*np.sin(np.radians(min(th,17)))*1e3:.0f} mm/s')
fig, ax = plt.subplots(1, 2, figsize=(13, 4.6))
r = np.linspace(0.2, 2.5, 300)
ax[0].plot(r, np.degrees(amp(r)), c='#ff6a00', lw=2); ax[0].axvline(r0, c='#2a7ab0', ls='--'); ax[0].axhline(17, c='k', ls=':', lw=0.8)
ax[0].text(r0, np.degrees(amp(r0)) + 1, f' Wirbelwedel: {r0:.2f}', color='#2a7ab0', fontsize=9)
ax[0].set(xlabel='Frequenzverhältnis f_Wirbel / f_Schwanz  (tempounabhängig!)', ylabel='Schwanzausschlag [°]', title=f'Resonanz bei jedem Tempo (ζ = {zeta:.2f})')
Us = np.linspace(0.03, 0.3, 50)
ax[1].plot(Us, fs_U * Us, c='#ff6a00', lw=2, label='Wirbelablösung am Kragen (St = 0,21)')
ax[1].plot(Us, fn_U * Us, c='#5a3b26', ls='--', lw=1.5, label='Eigenfrequenz des Schwanzes (Wetterfahne)')
ax[1].axvspan(0.1, 0.25, color='#2a7ab0', alpha=0.08)
ax[1].set(xlabel='Einholtempo [m/s]', ylabel='Frequenz [Hz]', title='Beide wachsen proportional zum Tempo'); ax[1].legend(fontsize=8)
for a in ax: a.grid(alpha=0.3)
plt.tight_layout(); plt.savefig(os.path.join(H, 'resonanz.png'), dpi=130)
