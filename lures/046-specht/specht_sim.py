"""Klopfspecht unter Wasser – nichtglattes 2-Modus-Modell (nach dem Spielzeugspecht, Pfeiffer/Leine).
Masse der Hülse vernachlässigt. Moden:
  JAM  : Hülse verklemmt (Drehpunkt fest), Körper schwingt an der Federstahl-Feder.
  SLIDE: Hülse frei (Federmoment ~0), Körper fällt und dreht frei.
Übergänge: SLIDE->JAM, wenn die Hülsenneigung phi=theta-theta_s die Grenze phi_c erreicht (Stoß, Drall um Drehpunkt erhalten).
           JAM->SLIDE, wenn das Federmoment das Vorzeichen wechselt.
Klopfen: Stirn schlägt an die Hülse bei theta=theta_k (Stoßzahl e).
"""
import numpy as np, sys
rho=1000.; g=9.81
# --- Köder ---
m=float(sys.argv[1]) if len(sys.argv)>1 else 0.0064   # Masse Körper+Draht+Haken kg
V=float(__import__("os").environ.get("VOL","2.0e-6"))  # Verdrängung m^3
r=0.015           # Abstand Drehpunkt -> Schwerpunkt (horizontal)
L0,L1=0.004,0.036 # Körper von x=L0..L1 (vom Drehpunkt)
h=0.011           # Körperhöhe
k=float(sys.argv[2]) if len(sys.argv)>2 else 0.0144   # Federsteifigkeit Nm/rad
phic=np.radians(float(sys.argv[3]) if len(sys.argv)>3 else 6.1)
theta_k=np.radians(float(sys.argv[4]) if len(sys.argv)>4 else -21)  # Klopf-Anschlag unten (Stirn an Hülse)
e=0.3
Wp=(m-rho*V)*g
ma=rho*np.pi*(h/2)**2*(L1-L0)                # Zusatzmasse quer
Ic=m*(0.012**2)/3                             # eigene Trägheit um SP (grob)
Ia=rho*np.pi*(h/2)**2*(L1**3-L0**3)/3         # Zusatzträgheit um Drehpunkt
Ip=Ic+m*r**2+Ia
cq=float(__import__("os").environ.get("CQF","1"))*0.5*rho*1.2*h*(L1**4-L0**4)/4              # quadr. Drehdämpfung
cz=0.5*rho*1.2*h*(L1-L0)                      # quadr. Dämpfung senkrecht
# Federvorspannung so, dass Ruhelage theta=0 im Klemmzustand (phi=+phic)
theta_s=-Wp*r/k - phic   # k(theta-phi-theta_s) + Wp r =0 bei theta=0, phi=phic
def sim(T=6.0,dt=2e-5):
    th,om,z,vz=0.08,0.0,0.0,0.0; mode='JAM'; phi=phic
    out=[];t=0;knocks=[]
    while t<T:
        if mode=='JAM':
            M=-k*(th-phi-theta_s)-Wp*r*np.cos(th)-cq*om*abs(om)
            om+=M/Ip*dt; th+=om*dt
            # Klopfen
            if th<theta_k and om<0: th=theta_k; om=-e*om; knocks.append(t)
            # Lösen: Federmoment auf Hülse kehrt um
            Ms=k*(th-phi-theta_s)
            if np.sign(Ms)!=np.sign(phi): mode='SLIDE'; vz=0.0
        else:
            # Schwerpunkt fällt, Körper dreht frei (Federmoment 0)
            az=(-Wp - cz*vz*abs(vz)*np.sign(1))/(m+ma)
            az=(-Wp - cz*vz*abs(vz))/(m+ma)
            vz+=az*dt; z+=vz*dt
            om+=(-cq*om*abs(om)/(Ic+0.5*Ia))*dt; th+=om*dt
            phi=th-theta_s
            if abs(phi)>=phic:
                phi=np.sign(phi)*phic
                # Stoß: Drall um Drehpunkt erhalten; Schwerpunktgeschw. = (0,vz) (Drehpunkt + Rotation)
                # v_c = vp + om x r ; vor Stoß vp=(0,vz_p). Näherung: vz ist Drehpunkt-Geschw.
                Lp=(Ic+0.5*Ia)*om + (m+0.5*ma)*(r*np.cos(th))*vz*1.0
                om=Lp/Ip; vz=0.0; mode='JAM'
        out.append((t,th,z,1 if mode=='JAM' else 0)); t+=dt
    return np.array(out),knocks
if __name__=='__main__':
    o,kn=sim()
    t,th,z,md=o.T
    sl=t>2
    v=-(z[-1]-z[sl][0])/(t[-1]-t[sl][0])
    kn=np.array(kn); kn2=kn[kn>2]
    f=(len(kn2)-1)/(kn2[-1]-kn2[0]) if len(kn2)>2 else 0
    print(f"W'={Wp*1000/g:.2f} g  Ip={Ip:.2e}  f0={np.sqrt(k/Ip)/2/np.pi:.1f} Hz  theta_s={np.degrees(theta_s):.1f}°")
    print(f"Abstieg {v*100:.2f} cm/s, Klopfen {f:.1f} Hz, Amplitude {np.degrees(th[sl].min()):.1f}..{np.degrees(th[sl].max()):.1f}°, JAM-Anteil {md[sl].mean():.2f}")
    pass

def zyklen(o):
    t,th,z,md=o.T; s=t>2
    ch=np.where(np.diff(md[s])==1)[0]
    return len(ch)/(t[s][-1]-t[s][0])

def plot(fn='specht-sim.png'):
    import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt, os, importlib
    fig,ax=plt.subplots(2,1,figsize=(9,6),sharex=True)
    for cqf,col in [('1','#1f77b4'),('2','#ff7f0e'),('3','#2ca02c')]:
        os.environ['CQF']=cqf
        import specht_sim as S; importlib.reload(S)
        o,kn=S.sim(T=1.5); t,th,z,md=o.T
        ax[0].plot(t,np.degrees(th),col,lw=1,label=f'Drehdämpfung ×{cqf}')
        ax[1].plot(t,z*100,col,lw=1.2)
    ax[0].axhline(np.degrees(S.theta_k),color='k',ls=':',lw=.8); ax[0].text(0.02,np.degrees(S.theta_k)-2.5,'Klopfanschlag (Kinn an Hülse)',fontsize=8)
    ax[0].set_ylabel('Körperwinkel θ [°]'); ax[0].legend(fontsize=8,loc='upper right')
    ax[1].set_ylabel('Höhe an der Schnur [cm]'); ax[1].set_xlabel('Zeit [s]')
    ax[0].set_title('046 Specht – Klemm/Gleit-Grenzzyklus unter Wasser (Modell, angestoßen bei t=0)')
    for a in ax: a.grid(alpha=.3)
    fig.tight_layout(); fig.savefig(fn,dpi=110)

if __name__=='__main__':
    plot()
