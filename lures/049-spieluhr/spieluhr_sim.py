"""Spieluhr – Aufzug durch den Wurf, Ablauf über eine Spritzen-Dämpfung mit Dosiernadel.
Geschlossener Ölkreis: Arbeitsspritze A <-> Ausgleichsspritze B (freier Kolben, Rückseite zum Wasser offen).
Aufziehen: Die Beschleunigung beim Wurf (längs der Schnur zur Rutenspitze) drückt den Wolfram-Schlitten nach
hinten; Kolben A schiebt das Silikonöl schnell über ein Entenschnabelventil nach B und spannt die Feder.
Ablauf: Die Feder zieht Kolben A zurück, das Öl kann nur durch eine Kanüle (Hagen-Poiseuille) zurück –
Zeitkonstante zehn Sekunden und mehr, egal ob in Luft oder Wasser. Kammzähne am Schlitten zupfen dabei die Brustflossen.
"""
import numpy as np, sys
oils={'Silikonöl 50 cSt':0.048,'Silikonöl 100 cSt':0.097}   # dyn. Viskosität Pa s (20 °C)
TEMPF=1.45   # Viskositätszunahme 20 -> 5 °C (Silikonöl, Faktor ≈1,4–1,5)
A=np.pi/4*(4.78e-3)**2          # 1-ml-Spritze, Innen-Ø 4,78 mm
m=7.2e-3                         # Schlitten: 3x Wolfram Ø6 + Kolben + Träger
k=60.0; F0=0.55                  # Feder: Vorspannung 0,55 N, 60 N/m
fric=0.30                        # Reibung Gummistopfen (nass)
stroke=12e-3; pitch=1.0e-3; Fpl=0.08   # Kammteilung je Seite, Zupfkraft (Spitze)
teeth=np.sort(np.r_[np.arange(12)*pitch+0.3e-3, np.arange(12)*pitch+0.8e-3])[::-1]   # Zahnspitzen beider Seiten (versetzt)
needles={'23G':(0.33e-3,7.2e-3),'25G':(0.26e-3,7.2e-3),'27G':(0.20e-3,7.2e-3)}   # Innen-Ø, Länge (Dosiernadel auf 7,2 mm gekürzt, im Ventilblock)
def Rn(needle,mu):
    r,L=needle[0]/2,needle[1]; return 8*mu*L/(np.pi*r**4)
def load(gpk,needle,mu,Tflug=1.5):
    """Wurf: Beschleunigung längs Schnur als Halbsinus 0,25 s, Spitze gpk*g; danach Flug Tflug s ohne Last.
    Vorwärts (Aufziehen): Ventil offen, Öffnungsdruck 3 kPa. Rückwärts: nur durch die Kanüle."""
    x=0; v=0; dt=2e-6; t=0; R=Rn(needle,mu); xmax=0
    while t<0.25+Tflug:
        a=gpk*9.81*np.sin(np.pi*t/0.25) if t<0.25 else 0
        Fs=F0+k*x
        Fd=m*a-Fs
        if Fd>fric+3e3*A:                       # Aufziehen
            F=Fd-fric-3e3*A; v+=F/m*dt; v=max(v,0); x+=v*dt
        else:                                    # Rücklauf nur über die Kanüle (quasistatisch)
            v=0; dp=max(Fs-fric-m*a,0)/A; x-=dp/R/A*dt
        x=min(max(x,0),stroke); xmax=max(xmax,x); t+=dt
    return x,xmax
def release(x0,needle,mu,traj=False):
    R=Rn(needle,mu)                # Strömungswiderstand Pa s/m^3
    x=x0; t=0; dt=2e-3; plucks=[]; todo=[p for p in teeth if p<x0]; tr=[]
    while x>0 and t<300:
        Fs=F0+k*x
        pl=Fpl if (todo and x-todo[0]<0.4e-3) else 0   # Zahnflanke lenkt die Flosse aus
        dp=max(Fs-fric-pl,0)/A
        v=dp/R/A
        if v<=0: break
        x-=v*dt; t+=dt
        if todo and x<=todo[0]: plucks.append(t); todo.pop(0)
        if traj: tr.append((t,x))
    return (t,plucks,np.array(tr)) if traj else (t,plucks)
def plot(fn):
    import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
    fig,ax=plt.subplots(1,2,figsize=(12,4.6),gridspec_kw={'width_ratios':[1,1.6]})
    std=(needles['25G'],oils['Silikonöl 100 cSt'])
    G=np.arange(6,34,1); X=[load(g,*std)[0]*1000 for g in G]
    ax[0].plot(G,X,color='#2a6f97',lw=2); ax[0].set_xlabel('Spitzenbeschleunigung beim Wurf [g]'); ax[0].set_ylabel('Aufzug bei Landung [mm]')
    ax[0].axhline(12,color='gray',ls=':'); ax[0].set_title('Aufziehen (25G, 100 cSt)'); ax[0].grid(alpha=.3)
    for (n,on,f,c) in [('23G','Silikonöl 100 cSt',1,'#e07a1f'),('25G','Silikonöl 100 cSt',1,'#2a6f97'),('25G','Silikonöl 100 cSt',TEMPF,'#7fb3d5'),('27G','Silikonöl 100 cSt',1,'#5b8c3a')]:
        t,pl,tr=release(stroke,needles[n],oils[on]*f,traj=True)
        lab=f"{n}, {on[-7:]}, {'5' if f>1 else '20'} °C: {t:.0f} s, {len(pl)} Zucker"
        ax[1].plot(tr[:,0],tr[:,1]*1000,color=c,lw=2,label=lab)
        pt=np.interp(pl,tr[:,0],tr[:,1]*1000); ax[1].plot(pl,pt,'|',color=c,ms=9)
    ax[1].set_xlabel('Zeit nach der Landung [s]'); ax[1].set_ylabel('Schlittenweg [mm]'); ax[1].set_title('Ablauf: Feder gegen Kanüle, Striche = Flossenzucker')
    ax[1].legend(fontsize=8); ax[1].grid(alpha=.3)
    fig.tight_layout(); fig.savefig(fn,dpi=130)
if __name__=='__main__':
    std=(needles['25G'],oils['Silikonöl 100 cSt'])
    print('Aufzug je Wurfstärke (25G, 100 cSt; nach 1,5 s Flug):')
    for gpk in [8,12,16,20,25,30]:
        x,xm=load(gpk,*std)
        print(f'  Spitze {gpk:2d} g -> max {xm*1000:5.1f} mm, bei Landung {x*1000:5.1f} mm')
    print('Ablauf ab 12 mm:')
    for on,mu in oils.items():
        for n,nd in needles.items():
            for f,T in [(1,'20°C'),(TEMPF,' 5°C')]:
                t,pl=release(stroke,nd,mu*f)
                print(f'  {on:18s} {n} {T}: Laufzeit {t:6.1f} s, {len(pl)} Flossenzucker, Abstand {np.diff(pl).mean() if len(pl)>1 else 0:4.1f} s')
    if 'plot' in sys.argv: plot('spieluhr-sim.png')
