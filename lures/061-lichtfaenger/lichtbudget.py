"""Lichtfänger – Lichtbudget des fluoreszierenden Lichtskeletts (Lumineszenz-Konzentrator, LSC) unter Wasser.
Flossen (Sammelfläche A_c, beidseitig belichtet) absorbieren grünes Umgebungslicht (in 4–12 m Winterwasser bleibt v. a. Grün; orange fluoreszierendes PETG absorbiert ≈ 500–560 nm) (Anteil α), der Farbstoff
emittiert orange ≈ 590 nm (Quantenausbeute QY). Im Wasser (n=1,33) bleibt in PETG (n=1,57) der Anteil cosθc durch
Totalreflexion gefangen und wird zu den Lichtleiter-Zapfen (Augen, Seitenlinie; Austrittsfläche A_o) geführt:
Transmission exp(-d/λ) (λ = Dämpfungslänge des gedruckten Materials, unsicher!), Sammelanteil C_geo,
Auskopplung f_out. Vergleich: gleich helle Leuchtdichte einer normalen fluoreszierenden Oberfläche.
"""
import numpy as np, sys
n_p,n_w=1.57,1.33
cos_c=np.sqrt(1-(n_w/n_p)**2)
A_c=2*560.0          # mm² Sammelfläche (Rücken-, Schwanz-, Afterflosse, beide Seiten)
A_o=2*7.07+2*4.0          # mm² Austritt: 2 Pupillen Ø3, 2 Kiemenflecken 2×2
d=18.0               # mm mittlerer Lichtweg Flosse -> Zapfen
alpha,QY=0.6,0.85
def gain(lam,C_geo,f_out=0.5):
    # Referenz: fluoreszierende Fläche, Leuchtdichte ∝ alpha·QY·(1-cos_c)/2 je Flächeneinheit Licht (eine Seite)
    ref=alpha*QY*(1-cos_c)/2
    out=alpha*QY*(A_c/2)*cos_c*C_geo*np.exp(-d/lam)*f_out/A_o
    return out/ref
if __name__=='__main__':
    print(f'Gefangener Anteil im Wasser cosθc = {cos_c:.2f} (an Luft wären es {np.sqrt(1-(1/n_p)**2):.2f}); A_c={A_c:.0f} mm², A_o={A_o:.1f} mm², geometrisch {A_c/2/A_o:.0f}×')
    print('Helligkeitsgewinn der Leuchtpunkte gegenüber normaler Fluo-Farbe:')
    for lam in [8,15,30,60]:
        print(f'  λ = {lam:2d} mm: ' + ', '.join(f'C_geo {c}: {gain(lam,c):4.1f}×' for c in [0.2,0.35,0.5]))
    # Licht in der Tiefe (Winter, bedeckt, mesotropher See, K_d≈0,45/m im Grünen, ≈0,8/m im Blauen)
    for z in [4,8,12]:
        print(f'  Tiefe {z:2d} m: Blau {100*np.exp(-0.8*z):.2f} %, Grün {100*np.exp(-0.45*z):.1f} % des Oberflächenlichts -> Farbstoff muss Grün sammeln')
    if 'plot' in sys.argv:
        import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
        lam=np.linspace(5,80,100); fig,ax=plt.subplots(figsize=(7.5,4.3))
        for c,col in [(0.2,'#9bb7d4'),(0.35,'#1f5fa8'),(0.5,'#0b2f66')]:
            ax.plot(lam,gain(lam,c),color=col,lw=2,label=f'Sammelanteil {c}')
        ax.axhline(1,color='#e07a1f',ls='--'); ax.text(60,1.3,'normale Fluo-Farbe',color='#e07a1f')
        ax.axvspan(10,30,color='#ffe0b2',alpha=.5); ax.text(11,ax.get_ylim()[1]*0.9 if False else 9.5,'gedrucktes\nklares PETG\n(Schätzung)',color='#b26a00')
        ax.set_xlabel('Dämpfungslänge λ des gedruckten Lichtleiters [mm]'); ax.set_ylabel('Leuchtpunkt-Helligkeit (relativ)')
        ax.set_title('Lichtfänger: Konzentrationsgewinn der Leuchtpunkte'); ax.grid(alpha=.3); ax.legend()
        fig.tight_layout(); fig.savefig('lichtbudget.png',dpi=130)
