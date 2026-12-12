# 062 Fächler – Flossenstellung über die Schnurspannung
# Kinematik: Strebe läuft von der Schiebermitte (0, zc) durch eine Doppelkeil-Taille (La, zp) in der Körperwand
# und gleitet dort durch. Flossenwinkel psi: tan(psi) = (zp - zc)/La. Feder: zwei TPU-Biegegelenke an der Mitte.
import numpy as np, matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
E20, E4 = 12.0, 20.0          # MPa, TPU 85A bei 20 °C / 4 °C (Kälte versteift, Annahme ~1,7x)
w, t, lc = 2.0, 0.60, 1.5     # Gelenk: Breite (Sehne), Dicke, Länge mm
La = 3.3                      # wirksamer Hebel: Gelenkmitte -> Taille (4,5 - 2,4/2) mm
psi0, psis = np.radians(25), np.radians(-40)   # gedruckte Ruhelage / Anschlag
g = 9.81
I = w*t**3/12
def F(psi,E):                 # Schnurzug-Anteil am Schieber [N]: U = k (psi0-psi)^2, z = zp - La tan psi
    k = E*I/lc
    return 2*k*(psi0-psi)*np.cos(psi)**2/La
def gf(x): return x*1000/g
rho_cu = 3.5
for E,n in [(E20,'20 °C'),(E4,' 4 °C')]:
    ps=np.linspace(psis,0,400); print(f"{n}: waagerecht bei {gf(F(0,E)):.1f} gf, Maximum {gf(F(ps,E).max()):.1f} gf bei {np.degrees(ps[F(ps,E).argmax()]):.0f}°, Anschlag {gf(F(psis,E)):.1f} gf")
Wn = F(0,E4)
m = gf(Wn)/(1-1/rho_cu)
print(f"Soll-Unterwassergewicht Körper {gf(Wn):.1f} gf -> Masse {m:.1f} g / {m/rho_cu:.2f} ml Kupfer-PLA")
print(f"Randdehnung Gelenk max {t/2*(psi0-psis)/lc*100:.0f} %; Weg Schieber {La*(np.tan(psi0)-np.tan(psis)):.1f} mm")
kl = 2*(E4*I/lc)/La**2        # N/mm um psi=0
ma = m*1.5/1000
f0 = np.sqrt(kl*1000/ma)/2/np.pi
print(f"Federrate {kl*1000:.0f} N/m, Eigenfrequenz Körper an Flossenfeder {f0:.1f} Hz")
def fan(f,A=0.005,zeta=0.3):
    r=f/f0; H=1/np.sqrt((1-r**2)**2+(2*zeta*r)**2)
    return min(np.degrees(A*r**2*H*1000/La),40)
for f in [2,3,4,5]: print(f"Zittern {f} Hz / 5 mm -> Fächeln ±{fan(f):.0f}°")
a = 2*0.10/0.15**2; T = Wn + ma*a
print(f"Ruck 10 cm/0,15 s: Zug {gf(T):.0f} gf  -> Flossen schnappen an (Kippkraft {gf(F(np.linspace(psis,0,400),E4).max()):.0f} gf)")
# Sinkgeschwindigkeit flach (Cd 1.1), Flossen V vs angelegt
for A,n in [(8.4e-4,'Flossen offen (V)'),(6.0e-4,'Flossen angelegt')]:
    print(f"Absinken {n}: {np.sqrt(2*Wn/(1000*1.1*A)):.2f} m/s")
fig,ax=plt.subplots(1,2,figsize=(12,4.6))
ps=np.linspace(psis,psi0,200)
for E,c,n in [(E20,'#f28e2b','20 °C'),(E4,'#4e79a7','4 °C (Auslegung)')]:
    ax[0].plot(gf(F(ps,E)),np.degrees(ps),c=c,lw=2.4,label=n)
ax[0].axvline(gf(Wn),c='#555',ls='--'); ax[0].text(gf(Wn)+0.3,12,'hängt\n(Eigengewicht)',fontsize=9)
ax[0].axvline(gf(T),c='#c0392b',ls=':'); ax[0].text(gf(T)-6,-34,'Ruck',fontsize=9,color='#c0392b')
ax[0].text(0.4,21,'Absinken:\nV-Stellung',fontsize=9)
ax[0].set_xlabel('Schnurzug am Schieber (ohne Haken) [gf]'); ax[0].set_ylabel('Flossenwinkel [°] (+ = hoch)'); ax[0].legend(loc='lower left'); ax[0].grid(alpha=.3)
ax[0].set_title('Drei Stellungen aus einer Feder (Kippen = Anschnappen)')
fs=np.linspace(0.5,10,200); ax[1].plot(fs,[fan(f) for f in fs],c='#4e79a7',lw=2.4)
ax[1].axvspan(2,4,color='#ffd166',alpha=.4); ax[1].text(2.1,2,'typisches\nRutenzittern',fontsize=9)
ax[1].set_xlabel('Zitterfrequenz [Hz] (5 mm Amplitude)'); ax[1].set_ylabel('Flossenfächeln ± [°] (Anschlag 40°)'); ax[1].grid(alpha=.3)
ax[1].set_title(f'Fächeln (Eigenfrequenz {f0:.1f} Hz)'); fig.tight_layout(); fig.savefig('faecheln.png',dpi=110)
