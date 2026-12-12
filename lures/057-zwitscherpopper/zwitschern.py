"""Zwitscherpopper – Pumpkammer + gedruckte Pfeife.
Beim Ruck staut der Becher Wasser (Δp ≈ Cp·½ρU²), das durch den Maulkanal in die Pumpkammer strömt
und die Luft darin durch den Pfeifenkanal (Windkanal 0,5 × 1,6 mm) über die Schneide drückt.
Modell: Luft adiabat, Ausflussgleichungen (Bernoulli mit Cd). Ton entsteht, solange der Luftstrahl
schneller als v_min ist; Tonhöhe = Helmholtz-Resonator hinter der Schneide.
"""
import numpy as np, sys
rho=1000.; rho_a=1.2; p0=101325.; gam=1.4; c=343.
A_p=np.pi/4*(4e-3)**2; Cd_p=0.6            # Maulkanal Ø4 (drosselt den Wasserzulauf)
A_w=0.5e-3*1.6e-3; Cd_w=0.75                # Windkanal 0,5 × 1,6 mm
Va0=1.45e-6                                 # Luft in der Pumpkammer über dem Innenwasserspiegel (CAD: 1,73 ml Kammer, davon über der Wasserlinie ≈ 1,45 ml)
Cp=0.9                                      # Staudruckbeiwert im Becher
v_min=8.0                                   # Anblasgeschwindigkeit für stabilen Schneidenton (Richtwert)
# Resonator hinter der Schneide
A_win=2.1e-3*1.6e-3; L_win=2.0e-3+0.8*np.sqrt(A_win/np.pi)*2; V_r=0.55e-6
f_res=c/(2*np.pi)*np.sqrt(A_win/(V_r*L_win))
def pop(U0=1.4, T=0.15, dt=2e-6, t_end=0.35):
    Va=Va0; pc=0.0; out=[]
    for k in range(int(t_end/dt)):
        t=k*dt
        U=U0*np.sin(np.pi*t/T) if t<T else 0.0
        dp=Cp*0.5*rho*U*U
        qin = Cd_p*A_p*np.sqrt(2*max(dp-pc,0)/rho) - (Cd_p*A_p*np.sqrt(2*max(pc-dp,0)/rho) if pc>dp else 0)
        vj = np.sign(pc)*np.sqrt(2*abs(pc)/rho_a)
        qout = Cd_w*A_w*vj
        pc += gam*(p0+pc)/Va*(qin-qout)*dt
        Va -= qin*dt
        if k%50==0: out.append((t,U,pc,vj,(Va0-Va)*1e6))
    return np.array(out)
if __name__=='__main__':
    print(f'Resonator: {f_res:.0f} Hz')
    for U0 in [0.8,1.1,1.4,1.8]:
        o=pop(U0); on=o[:,3]>v_min
        dur=on.sum()*o[1,0]*1e3 if on.any() else 0
        print(f'Ruck {U0} m/s: Kammerdruck max {o[:,2].max():.0f} Pa, Strahl max {o[:,3].max():.1f} m/s, Ton ≈ {dur:.0f} ms, Wasser hinein {o[:,4].max():.2f} ml')
    if 'plot' in sys.argv:
        import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
        fig,ax=plt.subplots(1,2,figsize=(12,4.2))
        for U0,col in [(0.8,'#9bb7d4'),(1.1,'#5b8fc7'),(1.4,'#1f5fa8'),(1.8,'#0b2f66')]:
            o=pop(U0)
            ax[0].plot(o[:,0]*1e3,o[:,3],color=col,lw=2,label=f'Ruck {U0} m/s')
            ax[1].plot(o[:,0]*1e3,o[:,2],color=col,lw=2,label=f'Ruck {U0} m/s')
        ax[0].axhline(v_min,color='#e07a1f',ls='--'); ax[0].text(250,v_min+0.5,'Tonschwelle',color='#e07a1f')
        ax[0].set_ylabel('Luftstrahl an der Schneide [m/s]'); ax[1].set_ylabel('Überdruck Pumpkammer [Pa]')
        ax[0].set_title(f'Zwitschern: Pfeifton ≈ {f_res/1000:.1f} kHz, solange der Strahl über der Schwelle ist')
        ax[1].set_title('Druck in der Pumpkammer')
        for a in ax: a.set_xlabel('Zeit ab Rutenruck [ms]'); a.grid(alpha=.3); a.legend()
        fig.tight_layout(); fig.savefig('zwitschern.png',dpi=130)
