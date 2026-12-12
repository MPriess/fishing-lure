"""Widder – hydraulischer Stoßheber im Köder (Wakebait).
Treibrohr: Einlass im Kinn (Staudruck q = ½ρU²), Rohr L, Ø D bis zur Ventilkammer.
Stoßventil: Kugel liegt durch ihr Gewicht unter Wasser auf dem unteren Anschlag (offen); die Strömung nach oben
durch den Sitz hebt sie, sobald der Druckabfall am Spalt × Sitzfläche ihr Unterwassergewicht übersteigt -> schlägt zu.
Wasserschlag: Die Säule wird gegen den Windkessel (Luftpolster) abgebremst, Druckventil offen, Wasser wird gefördert.
Rückprall: Die zurückfedernde Säule (Anteil e) saugt die Kugel vom Sitz, das Spiel beginnt neu.
Windkessel -> Düse oben am Rücken: Springbrunnen. Mittelwert: geförderte Menge je Takt = Düsenabfluss je Takt.
Konzentriertes Modell (starre Säule, Schlagphase analytisch), Kugelfall mit Auftrieb und Widerstand.
"""
import numpy as np, sys
rho=1000.; g=9.81
D=5.0e-3; L=0.075; A=np.pi/4*D**2
Kin=0.5; f=0.035                       # Einlaufverlust, Rohrreibung (rau, gedruckt)
ds=3.6e-3; As=np.pi/4*ds**2; h=1.2e-3; Cd=0.65   # Sitz-Ø, Kugelhub, Spalt-Ausflusszahl
e=0.3                                   # Rückprall-Anteil der Säulengeschwindigkeit
dn=0.51e-3; An=np.pi/4*dn**2; Cn=0.8     # Düse
zn=0.02                                 # Düse 2 cm über Wasser
balls={'Glas Ø5':2500,'Si3N4 Ø5':3200,'Stahl Ø5':7850}
def ball(name):
    rb=balls[name]; V=np.pi/6*(5e-3)**3; W=(rb-rho)*V*g; m=rb*V+0.5*rho*V   # Gewicht unter Wasser, Masse + Zusatzmasse
    return W,m
def pvalve(v):   # Druckabfall über das offene Ventil (Ringspalt π ds h)
    return 0.5*rho*(A*v/(Cd*np.pi*ds*h))**2
def cycle(U,bn,pacc):
    """Ein Takt. Rückgabe: Periode T, Fördervolumen dV, v_c, ok"""
    q=0.5*rho*U**2; W,m=ball(bn); plift=W/As
    vc=np.sqrt(plift/(0.5*rho))*Cd*np.pi*ds*h/A          # Säulengeschwindigkeit beim Abheben der Kugel
    vss=np.sqrt(q/(0.5*rho*(1+Kin+f*L/D))+0)              # ohne Ventil
    # Beschleunigungsphase (Kugel unten): rho L dv/dt = q - Verluste - pvalve
    v=-e*vc; t=0; dt=2e-5
    while v<vc:
        a=(q-0.5*rho*(Kin+f*L/D)*v*abs(v)-pvalve(v)*np.sign(v))/(rho*L)
        if a<=1e-6 and v>0: return None                    # erreicht v_c nie -> Ventil bleibt offen (unter dem Fenster)
        v+=a*dt; t+=dt
        if t>5: return None
    # Kugelweg nach oben (Spalt schließt sich, Kraft wächst) – kurz: Hub unter mittlerer Überkraft 2W
    t_close=np.sqrt(2*h*m/(2*W))
    # Schlag/Förderung gegen den Windkessel
    if pacc<=q: return None
    t_d=rho*L*vc/(pacc-q); dV=A*vc*t_d/2
    # Rückprall + Kugelfall (Auftrieb-bereinigtes Gewicht, Fall über Hub)
    t_fall=np.sqrt(2*h*m/W)
    T=t+t_close+t_d+t_fall
    return T,dV,vc,t_d
def steady(U,bn):
    """Windkesseldruck so, dass Förderung = Düsenabfluss (Düse zn über Wasser)."""
    lo,hi=0.5*rho*U**2*1.01+rho*g*zn,2e5
    if cycle(U,bn,hi) is None: return None
    for _ in range(60):
        p=np.sqrt(lo*hi); c=cycle(U,bn,p)
        Qn=Cn*An*np.sqrt(2*max(p-rho*g*zn,0)/rho)
        if c[1]/c[0]>Qn: lo=p
        else: hi=p
    T,dV,vc,td=cycle(U,bn,p); hjet=0.85*(p/(rho*g)-zn)   # 15 % Verlust Düse/Luft
    Pin=0.5*rho*U**2*A*0                                 # (nur informativ)
    return dict(f=1/T,p=p,h=hjet,Q=dV/T*1e9,vc=vc,dV=dV*1e9,td=td)
if __name__=='__main__':
    for bn in balls:
        W,m=ball(bn); print(f'{bn}: Unterwassergewicht {W*1e3/g*1000:.0f} mg, Abhebedruck {W/As:.0f} Pa')
        for U in [0.3,0.4,0.5,0.6,0.8,1.0,1.2,1.5]:
            r=steady(U,bn)
            if r is None: print(f'   U={U:.1f} m/s: läuft nicht (Ventil bleibt offen)'); continue
            print(f"   U={U:.1f} m/s: {r['f']:5.1f} Schläge/s, v_c={r['vc']:.2f} m/s, Windkessel {r['p']/1000:4.1f} kPa, Fontäne {r['h']*100:4.0f} cm, {r['Q']:5.0f} µl/s ({r['dV']:.1f} µl/Schlag)")
def plot(fn):
    import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
    fig,ax=plt.subplots(1,2,figsize=(12,4.4))
    cols={'Glas Ø5':'#2a6f97','Si3N4 Ø5':'#e07a1f','Stahl Ø5':'#5b8c3a'}
    for bn,c in cols.items():
        U=np.linspace(0.3,1.6,53); F=[];H=[]
        for u in U:
            r=steady(u,bn); F.append(r['f'] if r else np.nan); H.append(r['h']*100 if r else np.nan)
        ax[0].plot(U,F,color=c,lw=2,label=bn); ax[1].plot(U,H,color=c,lw=2,label=bn)
    ax[0].set_xlabel('Einholtempo [m/s]'); ax[0].set_ylabel('Schläge pro Sekunde'); ax[0].set_title('Klopftakt des Stoßventils')
    ax[1].set_xlabel('Einholtempo [m/s]'); ax[1].set_ylabel('Fontänenhöhe über der Düse [cm]'); ax[1].set_title('Springbrunnen (Düse 21G, 2 cm über Wasser)')
    for a in ax: a.grid(alpha=.3); a.legend(title='Ventilkugel')
    fig.tight_layout(); fig.savefig(fn,dpi=130)
if 'plot' in sys.argv: plot('widder-sim.png')
