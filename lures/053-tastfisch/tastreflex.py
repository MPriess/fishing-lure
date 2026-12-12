"""Tastfisch – Fühler -> Schubstange -> Heckruder (gekreuzt). Ebenes Gier-/Querschwenk-Modell des geschleppten Köders.
Vorzeichen: y, ψ positiv nach links; α = ψ - v_y/U (Nase links der Anströmung).
Querkräfte (+y): Tauchschaufel vorn F_l = q A_l a_l α, Rumpf F_b = q A_s C_Y α, Heckruder F_r = q A_r a_r (α + l_r r/U + δ),
δ > 0 = Ruder-Hinterkante rechts. Die Schnur (10 m) zieht in +x: Querkraft -T y/L, dazu Rückstellmoment -T l_n sin ψ.
Fühler links berührt -> Bügel dreht gegen den Uhrzeigersinn -> Schubstange nach hinten -> Ruder-Hinterkante rechts (δ>0)
-> Heck nach links -> Nase nach rechts -> Köder weicht nach rechts aus.
"""
import numpy as np, sys
rho=1000.
A_l=0.020*0.012; a_l=2.5; l_l=0.045        # Tauchschaufel
A_s=0.090*0.020; CY=1.2                     # Rumpf-Seitenfläche
A_r=2.3e-4; a_r=1.4; l_r=0.046             # Heckruder 24×11 mm (Seitenverhältnis ≈0,8 -> flache Auftriebskurve)
l_n=0.045; L_line=10.0; CT=0.9; Af=0.022*0.019+0.020*0.012
m=0.018; ma=0.03; I=(m+0.01)*0.03**2*2
r_bar=2.0e-3; r_horn=2.0e-3; L_wh=33e-3; xcp_r=8e-3   # CAD: Anlenkung 2 mm/2 mm, Fühler 30 mm + Arm
def run(U=0.8, t_touch=(0.2,0.6), dmax=np.radians(18), T_end=2.0, tau_d=0.05):
    q=0.5*rho*U**2; T=CT*q*Af; dt=2e-4
    psi=r=y=vy=0.0; d=0.0; out=[]
    for k in range(int(T_end/dt)):
        t=k*dt
        dset = dmax if t_touch[0]<=t<t_touch[1] else 0.0
        d += (dset-d)/tau_d*dt                       # Ruder folgt mit kurzer Verzögerung
        al = psi - vy/U
        Fl=q*A_l*a_l*al; Fb=q*A_s*CY*al; Fr=q*A_r*a_r*(al + l_r*r/U + d)   # Heck bewegt sich mit -l_r*r quer -> Anstellwinkel +l_r*r/U
        Mz = l_l*Fl - l_r*Fr - T*l_n*np.sin(psi) - 0.5*q*A_s*CY*(0.03**2)*r/U
        vy += (Fl+Fb+Fr - T*y/L_line)/(m+ma)*dt; y += vy*dt
        r += Mz/I*dt; psi += r*dt
        out.append((t,np.degrees(psi),y*100,np.degrees(d)))
    return np.array(out),T
if __name__=='__main__':
    q=0.5*rho*0.8**2
    Mr=q*A_r*a_r*np.radians(18)*xcp_r
    print(f'Ruder-Rückstellmoment bei 18° (0,8 m/s): {Mr*1e3:.2f} mNm -> Kontaktkraft am Fühlerende ≈ {Mr*r_bar/r_horn/L_wh*1e3:.1f} mN')
    for U in [0.5,0.8,1.2]:
        o,T=run(U)
        print(f'U={U} m/s: Schnurzug {T:.2f} N, Gier min {o[:,1].min():+.0f}°, Querversatz am Kontaktende {o[int(0.6/2e-4),2]:+.1f} cm, nach 2 s {o[-1,2]:+.1f} cm')
    if 'plot' in sys.argv:
        import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
        fig,ax=plt.subplots(1,2,figsize=(12,4.2))
        for U,c in [(0.5,'#5b8c3a'),(0.8,'#2a6f97'),(1.2,'#e07a1f')]:
            o,_=run(U); ax[0].plot(o[:,0],o[:,2],color=c,lw=2,label=f'{U} m/s'); ax[1].plot(o[:,0],o[:,1],color=c,lw=2,label=f'{U} m/s')
        for a in ax: a.axvspan(0.2,0.6,color='#eee'); a.grid(alpha=.3); a.legend(); a.set_xlabel('Zeit [s]')
        ax[0].set_ylabel('Querversatz [cm] (– = nach rechts)'); ax[0].set_title('Ausweichen bei 0,4 s Fühlerkontakt links (grau)')
        ax[1].set_ylabel('Gierwinkel [°] (– = Nase rechts)'); ax[1].set_title('Gierbewegung')
        fig.tight_layout(); fig.savefig('tastreflex.png',dpi=130)
