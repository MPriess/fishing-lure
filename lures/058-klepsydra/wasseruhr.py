"""Klepsydra – Füllkurve der gedruckten Wasseruhr im Winter-Einsatz (untergetaucht am Carolina-/Dropshot-Rig).
1) Absinken auf Tiefe d: die Tankluft wird nach Boyle-Mariotte komprimiert -> sofortiger Wassereinstrom.
2) Danach perlt die Restluft durch die Entlüftung in der Schnorchelflosse aus; Wasser strömt laminar durch
   das Kapillar-Labyrinth nach (Hagen-Poiseuille, Rechteckkanal 1,0 × 0,8 mm).
   Antrieb: rho·g·(z_Auslass – Innenspiegel) – Kapillardruck der Blase am Auslass (4σ/d).
Auftriebsreserve = Hüllvolumen – Trockenmasse – Wasser im Tank.  Werte aus den CAD-STLs.
Aufruf: python3 wasseruhr.py <hülle.stl> <hohlräume.stl> <tank.stl> [plot]
"""
import trimesh, numpy as np, sys
o,h,tk=[trimesh.load(f) for f in sys.argv[1:4]]
rho=1000.; g=9.81; mu=1.6e-3            # Wasser bei ≈ 4 °C (Viskosität 1,57 mPa·s!)
sigma=0.075; p0=101325.
z_exit=15.5; vent_d=3.5e-3; L_kap=0.034
Vo=o.volume/1e3; M0=(o.volume-h.volume)/1e3*1.27+1.5; Vt=tk.volume/1e3
np.random.seed(3); Pt=trimesh.sample.volume_mesh(tk,40000); zs=np.sort(Pt[:,2])
def level(Vw):  # Innenspiegel [mm] bei Wassermenge Vw [ml]
    return np.interp(Vw/Vt, np.linspace(0,1,len(zs)), zs)
p_cap=4*sigma/vent_d
def kap_Q(dp,L=L_kap):  # m^3/s
    w,hh=1.0e-3,0.8e-3
    return w*hh**3/(12*mu*L)*(1-0.63*hh/w)*max(dp,0)
def run(d, L=L_kap, T=150, dt=0.05):
    Vw=Vt*(1-p0/(p0+rho*g*d)); out=[]
    for k in range(int(T/dt)):
        dp=rho*g*(z_exit-level(Vw))*1e-3-p_cap
        Vw=min(Vw+kap_Q(dp,L)*1e6*dt, Vt); out.append((k*dt,Vw,Vo-M0-Vw))
    return np.array(out)
A_side=1.45e-3; Cd=1.2                  # Seitenfläche ≈ 14,5 cm², breitseits steigend
v_rise=lambda F_g: np.sqrt(2*max(F_g,0)*1e-3*g/(rho*Cd*A_side))
if __name__=='__main__':
    h_stop=z_exit-p_cap/(rho*g)*1e3
    print(f'Hülle {Vo:.2f} ml, Trockenmasse {M0:.2f} g, Tank {Vt:.2f} ml, Kapillardruck Auslass {p_cap:.0f} Pa -> Restluft oberhalb z={h_stop:.1f} mm')
    print(f'Reserve trocken {Vo-M0:+.2f} g (Steigen {v_rise(Vo-M0)*100:.1f} cm/s), voll {Vo-M0-Vt:+.2f} g')
    for L in [0.020,0.034,0.054]:
        for d in [4,8,12]:
            r=run(d,L); res=r[:,2]; t1=r[np.argmax(res<0.5*(res[0]+r[-1,2])),0]
            print(f'  Labyrinth {L*1e3:.0f} mm, {d:2d} m: nach Absinken {res[0]:+.2f} g ({v_rise(res[0])*100:.1f} cm/s), '
                  f'Halbwert {t1:.0f} s, nach 60 s {np.interp(60,r[:,0],res):+.2f} g, Ende {r[-1,2]:+.2f} g ({v_rise(r[-1,2])*100:.1f} cm/s)')
    # Entleeren beim Hängen an der Rutenspitze (Nase oben) und im Wurf (~20 g)
    for n,ge in [('hängend',1.0),('Wurf',20.0)]:
        v=0.6*np.sqrt(2*ge*g*0.02); print(f'Entleeren {n}: ≈ {Vt/(v*np.pi/4*vent_d**2*1e6):.1f} s')
    if 'plot' in sys.argv:
        import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
        fig,ax=plt.subplots(1,2,figsize=(12,4.3))
        for d,col in [(4,'#9bb7d4'),(8,'#1f5fa8'),(12,'#0b2f66')]:
            r=run(d); ax[0].plot(r[:,0],r[:,2],color=col,lw=2,label=f'{d} m Tiefe')
            ax[1].plot(r[:,0],[v_rise(x)*100 for x in r[:,2]],color=col,lw=2,label=f'{d} m Tiefe')
        ax[0].axhline(Vo-M0,color='#999',ls=':'); ax[0].text(80,Vo-M0-0.18,'trocken (an der Oberfläche)',color='#777')
        ax[0].set_ylabel('Auftriebsreserve [g]'); ax[0].set_title('Wasseruhr: Auftrieb sinkt nach dem Absinken von selbst')
        ax[1].set_ylabel('Steiggeschwindigkeit breitseits [cm/s]'); ax[1].set_title('„Zeitlupe“: Steigen nach jedem Zupfer')
        for a in ax: a.set_xlabel('Zeit am Grund [s]'); a.grid(alpha=.3); a.legend()
        fig.tight_layout(); fig.savefig('wasseruhr.png',dpi=130)
