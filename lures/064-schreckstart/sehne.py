# 064 Schreckstart – Sehnenantrieb: Schnurzug T im Abstand e vom TPU-Rückgrat krümmt den Hinterleib.
import numpy as np, trimesh, matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
g, rho = 9.81, 1000.0
D = {'head_right':3500,'head_left':3500,'seg1':3500,'seg2':3500,'seg3':3500,'tailseg':1270,'spine':1200}
X = {'head_right':15.3,'head_left':15.3,'seg1':-1.0,'seg2':-8.0,'seg3':-15.0,'tailseg':-22.6,'spine':-13.5}  # x-Schwerpunkte in Einbaulage
m=0; W=0; mx=0
for p,r in D.items():
    V=trimesh.load(f'stl/064-schreckstart-{p}.stl').volume*1e-9; M=V*r
    m+=M; W+=(M-rho*V)*g; mx+=M*X[p]
Mh=0.40e-3; m+=Mh; W+=Mh*g*(1-1/7.8); mx+=Mh*(-22.5)
print(f"Masse {m*1e3:.1f} g, Unterwassergewicht {W/g*1e3:.1f} gf, Schwerpunkt x = {mx/m:.1f} mm (Schnureintritt x = 7,9)")
e, t, h = 2.4e-3, 0.50e-3, 4.0e-3          # Abstand, Rückgratdicke, -höhe
Lf = 4*3.0e-3                               # freie Biegelänge (4 Spalte à 3 mm)
I = h*t**3/12
E = {'4 °C':80e6, '20 °C':50e6}             # TPU 95A (Annahme: Kälte versteift ~1,6x)
th0 = np.radians(-30)                       # gedruckte Vorkrümmung
mu, wrap = 0.2, np.radians(90+24)           # Reibung Schnur/Kanal, Umschlingung im Kopf
Wh = W
def theta(T,Ek,load=True):
    if load: Ts = T/np.exp(mu*wrap)                                   # Seilreibung beim Anziehen
    else:    Ts = np.minimum(T*np.exp(mu*wrap), 4*Wh/np.exp(mu*wrap))  # beim Nachlassen (nach Ruck 4×W)
    return th0 + Ts*e*Lf/(Ek*I)
Wh = W
for k,Ek in E.items():
    print(f"{k}: hängend {np.degrees(theta(Wh,Ek)):+.0f}°, Ruck 3×W {np.degrees(theta(3*Wh,Ek)):+.0f}°, Ruck 4×W {np.degrees(theta(4*Wh,Ek)):+.0f}°, locker {np.degrees(th0):+.0f}°")
# Auslegungscheck: welches EI macht 'hängend = gerade' bei 4 °C (mit Reibung)?
EIreq = (Wh/np.exp(mu*wrap))*e*Lf/(-th0)
print(f"EI für 'hängend gerade': {EIreq*1e6:.2f} N·mm², vorhanden (4 °C) {E['4 °C']*I*1e6:.2f} N·mm²")
# Rückschnellen (Schwanzschlag) nach dem Ruck: Hinterleib als Drehschwinger um den ersten Spalt
segx = np.array([-1.0,-8.0,-15.0,-22.6])*1e-3; gap0=2.5e-3
Vseg = np.array([trimesh.load(f'stl/064-schreckstart-{p}.stl').volume*1e-9 for p in ['seg1','seg2','seg3','tailseg']])
rseg = np.array([3500,3500,3500,1270])
r = gap0-segx
I_body = np.sum(Vseg*rseg*r**2)
# Zusatzmasse quer (Streifen): Höhe 2a je Wirbel ~ 10/9/8/7 mm, Schwanzflosse 16 mm hoch, 12 mm lang bei r ≈ 33 mm
a = np.array([5.5,5.0,4.2,3.6])*1e-3; Lseg=np.array([4,4,4,5.5])*1e-3
I_add = np.sum(rho*np.pi*a**2*Lseg*r**2) + rho*np.pi*(8e-3)**2*12e-3*(33e-3)**2
k_rot = {kk:Ek*I/Lf for kk,Ek in E.items()}
for kk in E:
    f = np.sqrt(k_rot[kk]/(I_body+I_add))/2/np.pi
    print(f"{kk}: Schwanzschlag-Frequenz beim Zurückschnellen {f:.1f} Hz (Wasser {I_add/(I_body+I_add)*100:.0f} % der Trägheit)")
# Spannung/Dehnung im Rückgrat bei +60°: Krümmung je Spalt
kap = np.radians(90)/Lf   # von -30 auf +60 = 90° Änderung über Lf
print(f"Randdehnung Rückgrat bei +60°: {kap*t/2*100:.1f} % (gegenüber gedruckter Form −30°)")
# Plot
Ts=np.linspace(0,5*Wh,200)
fig,ax=plt.subplots(figsize=(7.5,4.6))
for (k,Ek),c in zip(E.items(),['#4e79a7','#f28e2b']):
    ax.plot(Ts/g*1e3,np.degrees(theta(Ts,Ek,True)),c=c,lw=2.4,label=f'{k} – anziehen')
    Tu=np.linspace(0,4*Wh,150); ax.plot(Tu/g*1e3,np.degrees(theta(Tu,Ek,False)),c=c,lw=1.4,ls='--',label=f'{k} – nachlassen nach Ruck (Seilreibung)')
ax.axvline(Wh/g*1e3,c='#555',ls=':'); ax.text(Wh/g*1e3+0.4,-45,'hängt',fontsize=9)
ax.axvspan(3*Wh/g*1e3,4*Wh/g*1e3,color='#ffd166',alpha=.4); ax.text(3*Wh/g*1e3+0.3,95,'Ruck',fontsize=9)
ax.axhline(0,c='#999',lw=.8)
ax.set_xlabel('Schnurzug [gf]'); ax.set_ylabel('Krümmung Hinterleib [°] (+ = C zur Schnurseite)'); ax.set_ylim(-50,140)
ax.grid(alpha=.3); ax.legend(fontsize=8,loc='upper left'); ax.set_title('Schnur als Sehne: Zug ⇒ C-Krümmung')
fig.tight_layout(); fig.savefig('sehne.png',dpi=110)
