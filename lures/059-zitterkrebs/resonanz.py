"""Zitterkrebs – Resonanzverstärkung des Rutenzitterns durch den TPU-Biegegelenk-Fächer.
Körper folgt der Rutenspitze vertikal: z_b = A·sin(2πft). Schwanzfächer = starre Platte an einer
TPU-Blattfeder (Drehfeder k = E·I/L). Streifenmethode: hydrodynamische Zusatzmasse ρ·π·b²/4 je Länge,
quadratischer Druckwiderstand ½ρ·Cd·b·|v|·v. Ausgabe: Fächerspitzen-Ausschlag / Rutenamplitude.
"""
import numpy as np, sys
rho=1000.; Cd=1.9
E=float(sys.argv[1]) if len(sys.argv)>1 and sys.argv[1][0].isdigit() else 35e6   # TPU 95A bei ≈ 4 °C (20 °C: ≈ 26 MPa)
w_l,t_l,L_l=5e-3,0.6e-3,8e-3            # Blattfeder Breite/Dicke/Länge
k=E*w_l*t_l**3/12/L_l                    # N·m/rad
s=np.linspace(L_l,L_l+16e-3,60); ds=s[1]-s[0]           # Fächer: 16 mm, Breite 6 → 14 mm
b=np.interp(s,[s[0],s[-1]],[6e-3,14e-3]); th_f=1.0e-3; rho_t=1210.
m_s=rho_t*b*th_f; m_a=rho*np.pi*b**2/4
I=np.sum((m_s+m_a)*s**2)*ds; S1=np.sum((m_s+m_a)*s)*ds
f0=np.sqrt(k/I)/2/np.pi
def sim(f,A,T=None,stop=None,dt=2e-4):
    T=T or max(3.0,12/f); th=0.;om=0.; out=[]
    w=2*np.pi*f
    for n in range(int(T/dt)):
        t=n*dt; on = stop is None or t<stop
        zb_dd=-A*w*w*np.sin(w*t) if on else 0.; zb_d=A*w*np.cos(w*t) if on else 0.
        v=zb_d+s*om
        D=np.sum(0.5*rho*Cd*b*np.abs(v)*v*s)*ds
        al=(-k*th-S1*zb_dd-D)/I
        om+=al*dt; th+=om*dt; out.append((t,th,zb_d))
    return np.array(out)
if __name__=='__main__':
    print(f'Federsteifigkeit {k*1e3:.3f} N·mm/rad, Trägheit inkl. Zusatzmasse {I*1e9:.1f} g·mm², Eigenfrequenz {f0:.2f} Hz (E = {E/1e6:.0f} MPa)')
    tip=s[-1]*1e3
    for A in [0.5e-3,1e-3,2e-3]:
        row=[]
        for f in [2,3,4,5,6,8]:
            o=sim(f,A); n=len(o)//3; amp=np.abs(o[n:,1]).max()
            row.append(f'{f} Hz: {tip*np.sin(amp)/ (A*1e3):.1f}× ({np.degrees(amp):.0f}°)')
        print(f'Rute ±{A*1e3:.1f} mm  ', ' | '.join(row))
    o=sim(f0,1e-3,T=3.0,stop=2.0); post=o[o[:,0]>2.0]; big=np.abs(post[:,1])>np.radians(3)
    print(f'Nachzittern nach Stopp (Resonanz, ±1 mm): Ausschlag > 3° noch {post[big,0].max()-2.0 if big.any() else 0:.2f} s')
    if 'plot' in sys.argv:
        import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
        fig,ax=plt.subplots(1,2,figsize=(12,4.2)); fs=np.linspace(1.5,10,30)
        for A,col in [(0.5e-3,'#9bb7d4'),(1e-3,'#1f5fa8'),(2e-3,'#0b2f66')]:
            r=[]
            for f in fs:
                o=sim(f,A); n=len(o)//3; r.append(tip*np.sin(np.abs(o[n:,1]).max())/(A*1e3))
            ax[0].plot(fs,r,color=col,lw=2,label=f'Rutenspitze ±{A*1e3:.1f} mm')
        ax[0].axvspan(3,7,color='#ffe0b2',alpha=.5); ax[0].text(3.2,0.3,'typisches Zittern',color='#e07a1f')
        ax[0].set_xlabel('Zitterfrequenz [Hz]'); ax[0].set_ylabel('Fächerspitze / Rutenbewegung'); ax[0].set_title(f'Resonanzverstärkung (f₀ ≈ {f0:.1f} Hz)')
        o=sim(f0,1e-3,T=3.2,stop=2.0)
        ax[1].plot(o[:,0],np.degrees(o[:,1]),color='#1f5fa8',lw=1.5,label='Fächerwinkel [°]')
        ax[1].plot(o[:,0],o[:,2]*1e3*5,color='#bbb',lw=1,label='Rutenspitze (Geschw., skaliert)')
        ax[1].axvline(2.0,color='#e07a1f',ls='--'); ax[1].text(2.03,ax[1].get_ylim()[1]*0.8,'Rute steht',color='#e07a1f')
        ax[1].set_xlabel('Zeit [s]'); ax[1].set_title('Zittern bei f₀, ±1 mm – und Nachzittern')
        for a in ax: a.grid(alpha=.3); a.legend()
        fig.tight_layout(); fig.savefig('resonanz.png',dpi=130)
