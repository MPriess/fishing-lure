"""Leierkasten – Takt und Kraftbedarf der Stiftwalze.
Heckpropeller (Steigung P, Schlupf s) dreht die Welle; ein Mitnehmer (Daumen) rückt das Zählrad
(Z Zähne) je Umdrehung um einen Zahn weiter. Die Walze trägt Z Stiftplätze je Spur, 2 Spuren
(links / rechts). Jeder gesteckte Stift zupft die Brustflosse seiner Seite einmal.
"""
import numpy as np, sys
P=0.060; slip=0.35; Z=12          # Propellersteigung, Schlupf, Zähne/Stiftplätze
Dp=0.024                           # Propeller-Ø
rho=1000.
def rate(U): n=U*(1-slip)/P; return n, n/Z          # U/s Welle, Walzenumdrehungen/s
def torque(U, Cp=0.15):
    """verfügbares Wellenmoment: Turbinenleistung Cp·½ρU³A bei der Laufdrehzahl (kleiner Propeller, kleine Re: Cp≈0,15)"""
    n,_=rate(U); return Cp*0.5*rho*U**3*np.pi/4*Dp**2/(2*np.pi*n)
# Bedarf: Flosse (TPU 95A) über den Finger auslenken
E=26e6; b=2.5e-3; t=0.8e-3; Lf=6e-3                 # TPU-Festkörpergelenk 0,8 × 2,5 (Spurband), Länge 6
kth=E*b*t**3/12/Lf                                  # Nm/rad
r_f=4.0e-3; dfing=1.0e-3; th=dfing/r_f; Mf=kth*th   # Fingerhebel 4 mm, Überdeckung 1,0 mm
F_pin=Mf/r_f; r_pin=8e-3
ratio=(2*np.pi/Z)/(np.radians(110))                 # Walzenwinkel je Wellenwinkel während des Eingriffs (Daumen ≈110°)
M_need=F_pin*r_pin*ratio*2.0                        # Reibung/Wirkungsgrad ×2
prog={'Standard':('x.x...x.x...','..x.x.x.....'),'Flucht':('xxxxxx......','......xxxxxx'),'Wechsel':('x.x.x.x.x.x.','.x.x.x.x.x.x')}
if __name__=='__main__':
    print(f'TPU-Gelenk {kth*1e3:.3f} mNm/rad, Auslenkung {np.degrees(th):.0f}°, Stiftkraft {F_pin*1e3:.0f} mN, Wellenmoment nötig {M_need*1e6:.0f} µNm')
    for U in [0.3,0.5,0.8,1.0,1.3]:
        n,w=rate(U); print(f'  U={U:.1f} m/s: Welle {n:5.1f} U/s, {n:5.1f} Schritte/s, Programm {1/w:4.2f} s, verfügbar ≈ {torque(U)*1e6:5.0f} µNm ({torque(U)/M_need:4.1f}×)')
    if 'plot' in sys.argv:
        import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
        fig,ax=plt.subplots(len(prog),1,figsize=(11,5.6),sharex=True)
        U=0.6; n,w=rate(U); T=1/n
        for a,(name,(L,R)) in zip(ax,prog.items()):
            for k in range(3*Z):
                t=k*T
                if L[k%Z]=='x': a.add_patch(plt.Rectangle((t,0.55),T*0.6,0.35,color='#2a6f97'))
                if R[k%Z]=='x': a.add_patch(plt.Rectangle((t,0.1),T*0.6,0.35,color='#e07a1f'))
            for k in range(4): a.axvline(k*Z*T,color='gray',ls=':')
            a.set_ylim(0,1); a.set_yticks([0.275,0.725]); a.set_yticklabels(['rechts','links']); a.set_title(f'Programm „{name}“: links {L}  rechts {R}',fontsize=10,loc='left')
        ax[-1].set_xlabel(f'Zeit [s] bei {U} m/s (Walze {1/w:.2f} s je Umdrehung, gestrichelt)'); ax[-1].set_xlim(0,3*Z*T)
        fig.tight_layout(); fig.savefig('leierkasten-takt.png',dpi=130)
