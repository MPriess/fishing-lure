# 065 Kippbild – gedrucktes Linsenraster (Lentikular) über Farbstreifen, Luftspalt dahinter.
# 2D-Raytracing im Querschnitt (y-z): Wasser -> ebene PETG-Außenfläche -> Zylinderlinsen-Rippen (PETG -> Luft)
# -> Luftspalt -> Streifenebene (Orange/Schwarz, je p/2). Blickwinkel alpha = Rollwinkel des Köders.
import numpy as np, matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
n_w, n_p, n_a = 1.333, 1.57, 1.0
p, R, t0 = 2.0, 1.625, 1.5         # Rippenabstand, Linsenradius, Schalendicke bis Rippenansatz (mm)
smax = R - np.sqrt(R**2-(p/2)**2)  # Pfeilhöhe der Rippe
def refract(d, nrm, n1, n2):        # d: Einheitsrichtung, nrm: Einheitsnormale zur Einfallsseite hin
    c = -np.dot(nrm, d); r = n1/n2; k = 1 - r*r*(1-c*c)
    if k < 0: return None
    return r*d + (r*c - np.sqrt(k))*nrm
def trace(alpha_deg, g, nray=400):
    a = np.radians(alpha_deg)
    d0 = np.array([-np.cos(a), np.sin(a)])          # (y,z): Licht läuft Richtung -y in den Köder (Blick umgekehrt)
    d1 = refract(d0, np.array([1.0,0.0]), n_w, n_p) # ebene Außenfläche y=0, Normale +y (Wasserseite)
    res=[]
    for z0 in np.linspace(0, p, nray, endpoint=False):
        # vom Punkt (0,z0) in PETG bis zur Rippenfläche; Rippe k mit Zentrum zc=k*p, Kreiszentrum (yc,zc)
        hit=None
        for k in range(-3,4):
            zc=k*p; yc=-t0-smax+R      # Krümmungsmittelpunkt (auf PETG-Seite)
            P=np.array([0.0,z0]); C=np.array([yc,zc]); f=P-C
            b=np.dot(f,d1); cc=np.dot(f,f)-R*R; disc=b*b-cc
            if disc<0: continue
            s=-b+np.sqrt(disc)          # Austrittspunkt (weiter entfernter Schnitt, konvexe Seite zur Luft)
            Q=P+s*d1
            if abs(Q[1]-zc)<=p/2 and (hit is None or s<hit[0]): hit=(s,Q,C)
        if hit is None: res.append(('x',0)); continue
        s,Q,C=hit; nrm=(Q-C)/R                     # zeigt in die Luft
        d2=refract(d1, -nrm, n_p, n_a)             # Normale zur Einfallsseite (PETG) hin
        if d2 is None: res.append(('TIR',0)); continue
        yS=-(t0+smax+g)                            # Streifenebene
        if d2[0]>=0: res.append(('x',0)); continue
        zS=Q[1]+(yS-Q[0])/d2[0]*d2[1]
        res.append(('S',zS))
    return res
M=2   # Streifenpaare je Linse (Streifenbreite p/4 = 0,5 mm)
def colour(alpha,g):
    r=trace(alpha,g); n=len(r)
    tir=sum(1 for q in r if q[0]=='TIR')/n
    zs=np.array([q[1] for q in r if q[0]=='S'])
    ps=p/M; org=np.mean(((zs % ps) < ps/2)) if len(zs) else 0
    return org*(1-tir), tir
alphas=np.linspace(-30,30,241)
gaps=[1.25,1.75,2.25]
fig,ax=plt.subplots(1,2,figsize=(12.5,4.6))
best=None
for g,c in zip(gaps,['#59a14f','#f28e2b','#4e79a7']):
    o=np.array([colour(a,g)[0] for a in alphas]); t=np.array([colour(a,g)[1] for a in alphas])
    ax[0].plot(alphas,o,c=c,lw=2,label=f'Luftspalt {g} mm')
    # Umschlagwinkel: Abstand zwischen Maxima
    contrast=o.max()-o.min()
    sw = np.diff(np.sign(o-np.median(o))); flips=alphas[1:][sw!=0]
    per = np.mean(np.diff(flips))*2 if len(flips)>2 else np.nan
    print(f"Spalt {g} mm: Kontrast {contrast:.2f}, Farbwechsel alle {per/2:.1f}° (Periode {per:.1f}°), TIR-Anteil max {t.max():.2f}")
    if g==1.75: best=(o,t,per)
ax[0].set_xlabel('Blickwinkel / Rollwinkel [°]'); ax[0].set_ylabel('sichtbarer Orange-Anteil'); ax[0].grid(alpha=.3); ax[0].legend()
ax[0].set_title(f'Linsenraster p = {p} mm, R = {R} mm, 2 Streifenpaare je Linse')
# Flackern: Klingen-Vibration mit Amplitude A und Frequenz f -> Farbwechsel pro Sekunde
o,t,per=best
for A in [5,10,15,20]:
    f=np.linspace(2,14,60); flick=[]
    for fv in f:
        tt=np.linspace(0,1,4000); ang=A*np.sin(2*np.pi*fv*tt)
        oo=np.interp(ang,alphas,o); flick.append(np.sum(np.abs(np.diff(np.sign(oo-np.median(o)))))/2)
    ax[1].plot(f,flick,lw=2,label=f'Amplitude ±{A}°')
ax[1].axhspan(0,25,color='#ffd166',alpha=.35); ax[1].text(2.3,21,'unter der Flimmer-\nverschmelzung (kalter Barsch, Annahme ≲ 25/s)',fontsize=8)
ax[1].set_xlabel('Vibrationsfrequenz der Klinge [Hz]'); ax[1].set_ylabel('Farbwechsel pro Sekunde'); ax[1].grid(alpha=.3); ax[1].legend(fontsize=8)
ax[1].set_title('Flackern beim Anheben (Spalt 1,75 mm)')
fig.tight_layout(); fig.savefig('linsen.png',dpi=110)
print("Pfeilhöhe",round(smax,3),"mm; Brennweite PETG->Luft (paraxial, von Rippe) ≈",round(n_a*R/(n_p-n_a),2),"mm")
for a in [0,5,10,15,20]: print(a,'°: Orange',round(colour(a,1.75)[0],2),'TIR',round(colour(a,1.75)[1],2))
