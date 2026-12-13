"""069 Rauchzeichen – Rechnung: Massen, Wirkpunkt, Pumpe (Laden beim Absinken, Feuern beim Anheben), Wirbelring.
Rendert die Teile mit OpenSCAD (Teilaufruf), simuliert senkrecht (1D) und schreibt puls.png.  Lizenz: CC BY-SA 4.0"""
import subprocess, tempfile, os, numpy as np, trimesh
import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
H = os.path.dirname(os.path.abspath(__file__)); SC = os.path.join(H, '069-rauchzeichen.scad'); T = tempfile.mkdtemp()
def part(p, **kw):
    f = os.path.join(T, p + '.stl'); d = sum([['-D', f'{k}={v}'] for k, v in kw.items()], [])
    subprocess.run(['openscad', '-q', '-D', f'part="{p}"', *d, '-o', f, SC], check=True); return trimesh.load(f)
CU, PETG, RW = 3.5e-3, 1.27e-3, 1.0e-3            # g/mm³ (Kupfer-PLA, PETG, Wasser 4 °C)
head, rumpf, spine, cheeks, eye = part('a_head'), part('a_rumpf'), part('a_spine'), part('a_cheeks'), part('a_eye')
parts = [(head, CU, 2), (rumpf, PETG, 2), (spine, PETG, 1), (cheeks, CU, 1), (eye, PETG, 2)]
G = sum(m.volume * r * n for m, r, n in parts); V = sum(m.volume * n for m, r, n in parts); B = V * RW; W = G - B
cx = lambda i: sum(m.volume * r * n * m.center_mass[i] for m, r, n in parts) / G
bx = lambda i: sum(m.volume * n * m.center_mass[i] for m, r, n in parts) / V
xw = (G * cx(0) - B * bx(0)) / W
# Kern = Kopf + Rückgrat + Wangen + Augen (hängt an der Schnur), gleitend = Rumpf
mb = 2 * rumpf.volume * PETG; mc = 2 * head.volume * CU + spine.volume * PETG + cheeks.volume * CU + 2 * eye.volume * PETG
Wb = mb - 2 * rumpf.volume * RW; Wc = mc - (2 * head.volume + spine.volume + cheeks.volume + 2 * eye.volume) * RW
print(f'Masse {G:.2f} g (Kern {mc:.2f}: Kopf {2*head.volume*CU:.2f}, Rückgrat {spine.volume*PETG:.2f}, Wangen {cheeks.volume*CU:.2f} | Rumpf {mb:.2f})')
print(f'Volumen {V/1000:.2f} ml (Kammer/Kanal geflutet) | W\' {W:.2f} gf (Kern {Wc:.2f}, Rumpf {Wb:.2f})')
print(f'G (x {cx(0):.2f}, z {cx(2):.2f}) | B (x {bx(0):.2f}, z {bx(2):.2f}) | Wirkpunkt x {xw:.2f} mm')
# ---- Pumpe ----
st, Ap, Dn = 4.5, 8 * 6, 4.0                        # Hub mm, Kolbenfläche mm², Düse mm
An = np.pi * Dn**2 / 4; Lch = 34.0                   # Kanallänge (Kugelkette) mm
eta = 0.9                                            # Leckverluste (Spalt 0,15 mm) ≈ 10 %
print(f'Kolben {Ap} mm², Düse Ø{Dn} ({An:.1f} mm², Verhältnis {Ap/An:.1f}) | Hubvolumen {Ap*st/1000:.3f} ml | '
      f'Pfropfen L/D = {Ap*st/An/Dn:.1f} (Formationszahl ≈ 4)')
g0, rho = 9.81, 1000.0
mB = mb * 1e-3 + rho * np.pi * (6.2e-3)**2 * 0.035 + 0.6e-3   # Rumpf + mitbewegtes Wasser (senkrecht) + Kanalfüllung
mC = mc * 1e-3 + rho * np.pi * (5.5e-3)**2 * 0.022            # Kern + mitbewegtes Wasser am Kopf
WB, WC = Wb * 1e-3 * g0, Wc * 1e-3 * g0              # N
ApS, AnS = Ap * 1e-6, An * 1e-6
I = rho * Lch * 1e-3 * ApS / AnS                     # Kanalträgheit: p = I·ü + R·u̇|u̇|   [Pa/(m/s²)]
R = 0.5 * rho * 1.5 * (ApS / AnS)**2                 # Austritts-/Eintrittsverlust (K = 1,5)
CdA_b, CdA_c = 1.0 * 4.6e-4, 1.0 * 2.6e-4            # Widerstand senkrecht (Draufsicht): Rumpf mit Flossen, Kopf
KL = 8.0; cl = 0.05                                  # Schnur + weiche Eisruten-Spitze N/m, Dämpfung N·s/m
T_DROP, T_LIFT, V_LIFT = 0.3, 1.5, 0.3
def tip(t, h):                                       # Rutenspitze: schnell h absenken (Schnur locker), halten, anheben
    if t < T_DROP: return 0.0
    if t < T_DROP + 0.05: return -h * (t - T_DROP) / 0.05
    if t < T_LIFT: return -h
    return min(0.0, -h + V_LIFT * (t - T_LIFT))
def sim(h, Tend=2.0, dt=2e-6, kl=None):
    kl = kl or KL
    U = -st * 1e-3                                   # Kernlage relativ: 0 gefeuert, −st geladen
    xc = -(WB + WC) / kl; xb = xc; vc = vb = 0.0; u = 0.0; ud = 0.0
    out = []; jets = []; knocks = []
    for j in range(int(Tend / dt)):
        t = j * dt; xt = tip(t, h)
        Tn = max(0.0, kl * (xt - xc) + cl * ((tip(t + dt, h) - xt) / dt - vc)) if xt > xc else 0.0
        Db = 0.5 * rho * CdA_b * vb * abs(vb); Dc = 0.5 * rho * CdA_c * vc * abs(vc)
        Fc = Tn - WC - Dc; Fb = -WB - Db
        mu = 1 / mC + 1 / mB
        Frel = Fc / mC - Fb / mB
        udd = (Frel - ApS * mu * R * ud * abs(ud)) / (1 + ApS * mu * I)
        locked = (u >= 0 and udd > 0 and ud >= 0) or (u <= U and udd < 0 and ud <= 0)
        if locked:
            a = (Fc + Fb) / (mC + mB); vc += a * dt; vb = vc; p = 0.0; ud = 0.0; udd = 0.0
        else:
            p = I * udd + R * ud * abs(ud)
            vc += (Fc - p * ApS) / mC * dt; vb += (Fb + p * ApS) / mB * dt
        xc += vc * dt; xb += vb * dt
        un = xc - xb; ud = vc - vb
        if un > 0: knocks.append((t, ud)); xb = xc; vb = vc = (mC * vc + mB * vb) / (mC + mB); un = 0.0; ud = 0.0
        if un < U: xb = xc - U; vb = vc = (mC * vc + mB * vb) / (mC + mB); un = U; ud = 0.0
        u = un
        vj = ud * ApS / AnS * eta                    # Düsengeschwindigkeit (+ = Ausstoß)
        if j % 50 == 0: out.append((t, xt * 1e3, xc * 1e3, xb * 1e3, u * 1e3, vj, Tn))
    return np.array(out), knocks
def pulses(o):                                       # alle Ausstöße (zusammenhängend v_Düse > 0,02 m/s)
    on = o[:, 5] > 0.02; out = []; i = 0
    while i < len(o):
        if on[i]:
            j = i
            while j < len(o) and on[j]: j += 1
            t, vj = o[i:j, 0], o[i:j, 5]; dtm = np.gradient(t) if len(t) > 1 else np.array([1e-4])
            L = np.sum(vj * dtm); Tej = t[-1] - t[0] + dtm[0]; Gam = 0.5 * np.sum(vj**2 * dtm)
            Rr = 0.6 * Dn * 1e-3; a = 0.25 * Rr                       # Ringradius, Kernradius (Erfahrungswerte)
            Ur = Gam / (4 * np.pi * Rr) * (np.log(8 * Rr / a) - 0.25)   # Eigengeschwindigkeit dünner Ring
            if L > 1e-3: out.append(dict(t=t[0], vmax=vj.max(), L=L * 1e3, LD=L * 1e3 / Dn, T=Tej * 1e3, Gam=Gam * 1e4, Ur=Ur, Re=Gam / 1.57e-6))
            i = j
        else: i += 1
    return out
res = {}
for lab, h, kk in [('Fall 10 cm, weiche Spitze', 0.10, None), ('Fall 25 cm, weiche Spitze', 0.25, None),
                   ('Fall 25 cm, harte Rute', 0.25, 30.0), ('Fall 50 cm, weiche Spitze', 0.50, None)]:
    o, kn = sim(h, kl=kk); res[lab] = (o, kn)
    fall = o[(o[:, 0] > T_DROP) & (o[:, 0] < T_LIFT)]; idx = np.argmax(fall[:, 4] <= -st + 0.05)
    tl = fall[idx, 0] - T_DROP if fall[idx, 4] <= -st + 0.05 else float('nan')
    print(f'{lab}: geladen {tl*1e3:.0f} ms nach Lockerlassen')
    for q in pulses(o):
        ph = 'Fang am Schnurende' if q['t'] < T_LIFT else 'Anheben'
        print(f'   {ph:18s} t={q["t"]:.3f} s: Strahl max {q["vmax"]:.2f} m/s, {q["T"]:.0f} ms, Pfropfen {q["L"]:.0f} mm (L/D {q["LD"]:.1f}) | '
              f'Γ {q["Gam"]:.0f} cm²/s, Re_Γ {q["Re"]:.0f}, Ring ≈ {q["Ur"]:.2f} m/s')
# ---- Plot ----
fig, ax = plt.subplots(1, 2, figsize=(13, 4.6))
o, kn = res['Fall 25 cm, weiche Spitze']
ax[0].plot(o[:, 0], o[:, 1], c='#888', lw=1, label='Rutenspitze')
ax[0].plot(o[:, 0], o[:, 2], c='#b87333', lw=1.4, label='Kopf + Rückgrat (Kupfer, Ösen)')
ax[0].plot(o[:, 0], o[:, 3], c='#3c8d6e', lw=1, ls='--', label='Rumpf (PETG)')
a2 = ax[0].twinx(); a2.plot(o[:, 0], o[:, 4], c='#2a7ab0', lw=1.2); a2.set_ylabel('Hub [mm]  (0 = gefeuert, −4,5 = geladen)', color='#2a7ab0')
a2.set_ylim(-14, 1)
ax[0].text(0.62, -205, 'Schnur locker:\nKopf fällt voraus → laden', ha='center', fontsize=8)
ax[0].text(1.05, -150, 'Schnur fängt ihn:\nRumpf drückt nach → Ring', ha='center', fontsize=8)
ax[0].set(xlabel='Zeit [s]', ylabel='Höhe [mm]', title='Ein Zyklus: 25 cm an lockerer Schnur fallen lassen, halten, anheben', ylim=(-330, 40))
ax[0].legend(fontsize=8, loc='lower right')
for lab, (o, kn) in res.items():
    ps = pulses(o)
    if not ps: continue
    t0 = ps[0]['t']; m = (o[:, 0] > t0 - 0.01) & (o[:, 0] < t0 + 0.12)
    ax[1].plot((o[m, 0] - t0) * 1e3, o[m, 5], lw=1.2, label=lab)
ax[1].set(xlabel='Zeit ab Ausstoßbeginn [ms]', ylabel='Strahl an der Heckdüse [m/s]', title='Ausstoß beim Auffangen: daraus rollt sich der Wirbelring auf')
ax[1].legend(fontsize=8)
for a in ax: a.grid(alpha=0.3)
plt.tight_layout(); plt.savefig(os.path.join(H, 'puls.png'), dpi=130)
