"""Wechselfeder – Wilberforce-Pendel als Vertikalköder.
Gedruckte PETG-Schraubenfeder mit steiler Steigung (Helixwinkel α) koppelt Dehnung z und Verdrehung φ.
Nachgiebigkeit eines Schraubenfeder-Strangs (Wahl): C_FF = L R² (cos²α/GJ + sin²α/EI), C_MM = L (sin²α/GJ + cos²α/EI),
C_FM = L R sinα cosα (1/GJ - 1/EI). n Stränge parallel -> Steifigkeit ×n.
Köder aus zwei gleichen Körpern: Kopf (hängt an der geflochtenen Schnur, vertikal ~fest) und Rumpf (an der Feder).
Die Schnur hält keine Verdrehung -> Drehschwingung ist die Gegendrehung beider Körper mit reduzierter Trägheit I/2.
Masse m (+ mitbewegtes Wasser), Drehträgheit I (+ Wasser), quadratische Dämpfung (Körper axial, Flossen tangential beider Körper).
"""
import numpy as np, sys
rho=1000.
E=2.1e9; G=E/(2*1.38)                      # PETG
def spring(d=0.75e-3, R=4.5e-3, alpha=np.radians(50), turns=2.5, n=3):
    J=np.pi*d**4/32; I=np.pi*d**4/64; GJ=G*J; EI=E*I
    L=2*np.pi*R*turns/np.cos(alpha)
    ca,sa=np.cos(alpha),np.sin(alpha)
    C=np.array([[L*R*R*(ca**2/GJ+sa**2/EI), L*R*sa*ca*(1/GJ-1/EI)],
                [L*R*sa*ca*(1/GJ-1/EI),    L*(sa**2/GJ+ca**2/EI)]])
    K=np.linalg.inv(C)*n
    length=turns*2*np.pi*R*np.tan(alpha)
    return K,length
# Köder
m_body=0.029; V=11e-6; m=m_body+0.5*rho*V        # Masse + mitbewegtes Wasser (grob)
CdA_z=0.9*np.pi*(7e-3)**2                         # axiale Anströmung des Körpers
vanes=dict(n=3, r=10.5e-3, A=10e-3*11e-3, Cd=1.2)  # 3 Blinkflossen, Flächenmitte bei r
I_core=14.7e-3*16e-6 + 3.0e-3*(12e-3)**2   # Stahlschrot im Kern (r 1–5,6 mm) + PLA-Arme
mb=2.1e-3                                         # Trimmkugel Stahl Ø8
def I_tot(r_ball):                                # 3 Stahlkugeln Ø8 in Trimmtaschen bei Radius r_ball
    Iv=vanes['n']*(rho*np.pi/4*(11e-3)**2*10e-3/3)*vanes['r']**2   # mitbewegtes Wasser der Flossen (grob)
    return I_core + 3*mb*r_ball**2 + Iv
def sim(K, I, z0=0.015, T=6.0, dt=1e-4):
    M=np.diag([m,I/2]); Minv=np.linalg.inv(M)      # reduzierte Trägheit zweier gleicher Körper
    x=np.array([z0,0.0]); v=np.zeros(2); out=[]
    for k in range(int(T/dt)):
        Fd=np.array([-0.5*rho*CdA_z*v[0]*abs(v[0]),
                     -vanes['n']*0.5*rho*vanes['Cd']*vanes['A']*vanes['r']**3*v[1]*abs(v[1])])
        Fd[1]*=0.5   # Relativdrehung φ: jeder Körper dreht φ/2 -> Flossendämpfung beider Körper, auf φ umgerechnet
        a=Minv@(-K@x+Fd); v+=a*dt; x+=v*dt
        if k%20==0: out.append((k*dt,x[0]*1000,np.degrees(x[1])))
    return np.array(out)
if __name__=='__main__':
    K,length=spring()
    rc=K[0,1]/np.sqrt(K[0,0]*K[1,1])
    fz=np.sqrt(K[0,0]/m)/2/np.pi
    print(f'Feder: k_z={K[0,0]:.2f} N/m, k_φ={K[1,1]*1e3:.3f} mNm/rad, Kopplung={K[0,1]*1e3:.2f} mN/rad, Kopplungsgrad {abs(rc):.3f}, Länge {length*1e3:.1f} mm')
    print(f'Hubfrequenz f_z={fz:.2f} Hz')
    # Trimmradius so wählen, dass f_φ = f_z
    for rb in np.arange(4e-3,13e-3,1e-3):
        fphi=np.sqrt(K[1,1]/(I_tot(rb)/2))/2/np.pi
        print(f'  Trimmkugeln bei r={rb*1e3:4.1f} mm: f_φ={fphi:.2f} Hz')
    rbs=np.arange(3e-3,14e-3,0.05e-3); rb_opt=rbs[np.argmin([abs(np.sqrt(K[1,1]/(I_tot(r)/2))/2/np.pi-fz) for r in rbs])]
    print(f'Abgestimmt bei r ≈ {rb_opt*1e3:.1f} mm')
    o=sim(K,I_tot(rb_opt))
    # Zeitpunkt maximaler Drehung
    i=np.argmax(abs(o[:,2])); print(f'größte Drehung {abs(o[i,2]):.0f}° bei t={o[i,0]:.2f} s; Hub nach 1 s: {abs(o[(o[:,0]>0.9)&(o[:,0]<1.4),1]).max():.1f} mm')
    o2=sim(K,I_tot(rb_opt+3e-3))
    if 'plot' in sys.argv:
        import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
        fig,ax=plt.subplots(2,1,figsize=(11,6),sharex=True)
        ax[0].plot(o[:,0],o[:,1],color='#1f6fb2',lw=1.6,label='abgestimmt'); ax[0].plot(o2[:,0],o2[:,1],color='#aaa',lw=1,label='verstimmt (+3 mm)')
        ax[1].plot(o[:,0],o[:,2],color='#e07a1f',lw=1.6,label='abgestimmt'); ax[1].plot(o2[:,0],o2[:,2],color='#aaa',lw=1,label='verstimmt (+3 mm)')
        ax[0].set_ylabel('Wippen z [mm]'); ax[1].set_ylabel('Gegendrehung Kopf/Rumpf φ [°]'); ax[1].set_xlabel('Zeit nach dem Anheben [s]')
        ax[0].set_title('Wechselfeder: Energie pendelt zwischen Wippen und Drehen (Startauslenkung 15 mm)')
        for a in ax: a.grid(alpha=.3); a.legend(loc='upper right')
        fig.tight_layout(); fig.savefig('wechselspiel.png',dpi=130)
