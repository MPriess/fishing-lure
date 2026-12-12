"""Tiefenchamäleon – Kolbenweg und Farbumschlag über der Tiefe.
5-ml-Spritze als Luftfeder: Spitze verschlossen, Luftsäule L0 bei Oberflächendruck. Wasserdruck schiebt den Stopfen
hinein (Boyle). Haftreibung F_r des Stopfens -> Hysterese (ab-/aufwärts). Der Stopfen schiebt den Farbschieber:
Fenster 5 mm breit, Streifen A (natürlich) und B (Signalfarbe) je 5 mm -> 5 mm Weg = voller Umschlag.
"""
import numpy as np, sys
p0=101.3e3; rho=1000; g=9.81
A=np.pi/4*(12.06e-3)**2        # 5 ml, Innen-Ø 12,06
Fr=0.35                         # Reibung des Stopfens (nass), N
win=5.0                         # Schieberweg für vollen Umschlag, mm
def x_of(h, L0, sign=0, T=0.0):
    """Kolbenweg [mm] in Tiefe h; sign=+1 abwärts (Reibung bremst das Hineinschieben), -1 aufwärts; T: Abkühlung in K"""
    p=p0+rho*g*h - sign*Fr/A
    L=L0*(p0/p)*(1-T/293.)
    return L0-L
def frac(x, x0): return np.clip((x-x0)/win,0,1)
if __name__=='__main__':
    print(f'Reibungs-Totband ±{Fr/A/rho/g:.2f} m Wassersäule')
    for L0 in [18,24,32]:
        print(f'L0 = {L0} mm:', ', '.join(f'{h} m -> {x_of(h,L0):.1f} mm' for h in [1,2,3,4,6]))
    if 'plot' in sys.argv:
        import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
        fig,ax=plt.subplots(1,2,figsize=(12,4.5))
        H=np.linspace(0,8,200)
        for L0,c in [(18,'#5b8c3a'),(24,'#2a6f97'),(32,'#e07a1f')]:
            x0=x_of(0.5,L0,+1)   # Startpunkt: Schieber beginnt erst nach dem Totband zu wandern
            ax[0].plot(H,[x_of(h,L0,+1) for h in H],color=c,lw=2,label=f'L0 = {L0} mm, abwärts')
            ax[0].plot(H,[max(x_of(h,L0,-1),0) for h in H],color=c,lw=1.2,ls='--',label=f'L0 = {L0} mm, aufwärts')
        ax[0].axhspan(0,win,color='#ddd',alpha=.5); ax[0].text(0.2,win-0.6,'Umschlagbereich (5 mm)',fontsize=8)
        ax[0].set_xlabel('Tiefe [m]'); ax[0].set_ylabel('Kolbenweg [mm]'); ax[0].set_title('Luftfeder-Kolben (5-ml-Spritze)'); ax[0].legend(fontsize=7); ax[0].grid(alpha=.3)
        # Licht: Restanteil Rot (650 nm) vs Gelbgrün (560 nm) in klarem See
        kR,kG=0.35,0.07
        ax[1].plot(H,np.exp(-kR*H)*100,color='#c0392b',lw=2,label='Rot 650 nm (k≈0,35/m)')
        ax[1].plot(H,np.exp(-kG*H)*100,color='#9acd32',lw=2,label='Gelbgrün 560 nm (k≈0,07/m)')
        ax[1].plot(H,[frac(x_of(h,24,+1),0)*100 for h in H],color='#2a6f97',lw=2,ls='-.',label='Anteil Signalfarbe im Fenster (L0 24 mm)')
        ax[1].set_xlabel('Tiefe [m]'); ax[1].set_ylabel('%'); ax[1].set_title('Warum umschalten: Licht im klaren See'); ax[1].legend(fontsize=8); ax[1].grid(alpha=.3)
        fig.tight_layout(); fig.savefig('farbtiefe.png',dpi=130)
