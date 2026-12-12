"""Resonanzrassel – Kugel rollt in einer quer liegenden Kreisbahn (Radius R, Kugelradius r, l = R - r) im Köderkörper.
Der Köder wobbelt (Rollen θ, Seitenschwanken y) mit f = k_f·U. Die Kugel ist ein Pendel (rollend: ω0² = 5g/(7l)).
Nur nahe der Resonanz wird ihr Ausschlag groß genug, um an die Bahnenden zu schlagen -> Klick.
Bewegungsgleichung (Lagrange, Rollen ohne Gleiten, φ = absoluter Winkel um den Bahnmittelpunkt in Höhe zc über der Rollachse):
  (7/5) l φ'' = -g sin φ - a_c cos φ + (2/5)(l + r) θ''   mit  a_c = y'' - zc θ''
Anschlag: |φ - θ| = ψmax, Stoßzahl e.
"""
import numpy as np, sys
g=9.81; k_f=6.0                     # Wobbelfrequenz ≈ 6 Hz je m/s (Annahme, je Köder per Zeitlupe messen)
th0=np.radians(12); y0=0.0           # Wobbel = Rollen ±12° (Seitenschwanken vernachlässigt, s. README)
TR = {'A': dict(r=4e-3, l=10.0e-3, zc=4e-3, psi=np.radians(28), name='Bahn A (Kugel Ø8)'),
      'B': dict(r=3e-3, l=4.1e-3,  zc=0.5e-3, psi=np.radians(28), name='Bahn B (Kugel Ø6)')}
def f0(t): return np.sqrt(5*g/(7*t['l']))/2/np.pi
def run(U, t, T=4.0, zeta=0.06, e=0.45):
    w=2*np.pi*k_f*U; dt=2e-5; ph=0.0; dph=0.0; clicks=0; l=t['l']; r=t['r']
    wn=np.sqrt(5*g/(7*l)); c=2*zeta*wn; amp=0
    for k in range(int(T/dt)):
        tt=k*dt
        th=th0*np.sin(w*tt); thdd=-w*w*th; thd=th0*w*np.cos(w*tt)
        ydd=-w*w*y0*np.sin(w*tt)
        ac=ydd - t['zc']*thdd
        pdd=(-g*np.sin(ph) - ac*np.cos(ph) + 0.4*(l+r)*thdd)/(1.4*l) - c*(dph-thd)
        dph+=pdd*dt; ph+=dph*dt
        rel=ph-th
        if abs(rel)>t['psi']:
            ph=th+np.sign(rel)*t['psi']; relv=dph-thd
            if relv*np.sign(rel)>0:
                dph=thd - e*relv
                if abs(relv)*l>0.015 and tt>1.0: clicks+=1     # hörbarer Schlag (>1,5 cm/s), Einschwingen abwarten
        if tt>1.0: amp=max(amp,abs(rel))
    return clicks/(T-1.0), np.degrees(amp)
if __name__=='__main__':
    Us=np.round(np.arange(0.3,1.61,0.05),2)
    res={}
    for key,t in TR.items():
        print(f"{t['name']}: l={t['l']*1e3:.1f} mm, f0={f0(t):.2f} Hz -> Resonanz bei {f0(t)/k_f:.2f} m/s")
        res[key]=[run(U,t) for U in Us]
        for U,(c,a) in zip(Us,res[key]):
            if abs(U*20-round(U*20))<1e-6 and round(U*20)%2==0: print(f'  U={U:.2f}  Klicks/s={c:5.1f}  max Ausschlag {a:4.1f}°')
    if 'plot' in sys.argv:
        import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
        fig,ax=plt.subplots(1,2,figsize=(12,4.2))
        for key,col in [('A','#2a6f97'),('B','#e07a1f')]:
            ax[0].plot(Us,[c for c,a in res[key]],'-o',color=col,ms=3,lw=2,label=TR[key]['name'])
            ax[1].plot(Us,[a for c,a in res[key]],'-o',color=col,ms=3,lw=2,label=TR[key]['name'])
        ax[1].axhline(28,color='k',ls='--',lw=1); ax[1].text(0.32,29,'Anschlag ±28°')
        ax[0].set_ylabel('Klicks pro Sekunde'); ax[1].set_ylabel('Kugelausschlag relativ zur Bahn [°]')
        ax[0].set_title('Tempofenster: Klopfen nur nahe der Resonanz'); ax[1].set_title('Kugelausschlag')
        for a in ax: a.set_xlabel('Einholtempo [m/s]'); a.grid(alpha=.3); a.legend()
        fig.tight_layout(); fig.savefig('tempofenster.png',dpi=130)
