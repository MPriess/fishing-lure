"""Leuchtsehne – Dehnung der beiden mechanolumineszenten Silikonbänder über dem Gelenk eines zweiteiligen Swimbaits.
Gelenk (Drahtkettenglied) bei x = 0. Anker vorn bei (+xa, ±w), hinten bei (-xa, ±w) im Schwanzteil (dreht um θ).
Band ist beim Einbau um eps0 vorgespannt. Mechanolumineszenz (ZnS:Cu in Silikon) wird ab ≈ 10 % Dehnung sichtbar
(Literatur: Zyklen bis 30 % Dehnung, 1–80 Hz) und ist umso heller, je größer Dehnung und Dehnrate.
"""
import numpy as np, sys
xa=9.5; w=8.5; eps0=0.08
L0=2*xa                                     # Ankerabstand in Mittellage [mm]
Lc=L0/(1+eps0)                              # gegossene (entspannte) Länge
def L(th, side):                            # side +1 = linke Flanke (+y)
    A=np.array([xa, side*w]); B=np.array([-xa*np.cos(th) - side*w*np.sin(th), -xa*np.sin(th) + side*w*np.cos(th)])
    return np.linalg.norm(A-B)
def eps(th, side): return L(th,side)/Lc - 1
# Bandquerschnitt und Silikon
A_band=4.0*1.2                              # mm²
sil={'Shore 00-30 (Ecoflex)':0.07,'Shore 10A':0.25,'Shore 20A':0.6}  # E-Modul [MPa] (Richtwerte)
def moment(th,E):                           # Rückstellmoment beider Bänder auf das Schwanzteil [mNm] (Band trägt nur Zug)
    M=0
    for s in (1,-1):
        e=max(eps(th,s),0); F=E*A_band*e     # N
        A=np.array([xa,s*w]); B=np.array([-xa*np.cos(th)-s*w*np.sin(th), -xa*np.sin(th)+s*w*np.cos(th)])
        d=(A-B)/np.linalg.norm(A-B)          # Zugrichtung am hinteren Anker
        M+= B[0]*F*d[1]-B[1]*F*d[0]          # z-Moment um das Gelenk
    return abs(M)
if __name__=='__main__':
    print(f'Ankerabstand {L0:.1f} mm, gegossen {Lc:.1f} mm (Vorspannung {eps0*100:.0f} %)')
    for deg in [0,10,20,25,30]:
        th=np.radians(deg)
        print(f'  θ={deg:2d}°: Dehnung außen (gedehnt) {eps(th,1)*100:5.1f} %, innen (entlastet) {eps(th,-1)*100:5.1f} %  | Moment: '+
              ', '.join(f'{k.split()[1]} {moment(th,E):.2f}' for k,E in sil.items())+' mNm')
    # Hydrodynamisches Moment am Schwanzteil (Querkraft der Schwanzflosse+Rumpf, grob)
    for U in [0.4,0.7,1.0]:
        q=0.5*1000*U**2; Mh=q*(0.022*0.016)*1.0*0.030*1e3
        print(f'  U={U} m/s: hydrodyn. Schwanzmoment (Anstellwinkel ≈ 1 rad·CL) ≈ {Mh:.2f} mNm')
    if 'plot' in sys.argv:
        import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
        fig,ax=plt.subplots(1,2,figsize=(12,4.2))
        th=np.radians(np.linspace(-30,30,121))
        ax[0].plot(np.degrees(th),[eps(t,1)*100 for t in th],color='#2a9d4b',lw=2,label='Band links')
        ax[0].plot(np.degrees(th),[eps(t,-1)*100 for t in th],color='#1f6fb2',lw=2,label='Band rechts')
        ax[0].axhspan(10,40,color='#c8f7c5',alpha=.5); ax[0].text(-29,31,'leuchtet (≥ 10 %)')
        ax[0].axhline(0,color='k',lw=.6); ax[0].set_xlabel('Schwanzwinkel θ [°]'); ax[0].set_ylabel('Banddehnung [%]')
        ax[0].set_title('Dehnung über dem Gelenk'); ax[0].legend(); ax[0].grid(alpha=.3)
        t=np.linspace(0,1.2,600); f=2.5; thd=np.radians(25)*np.sin(2*np.pi*f*t)
        eL=np.array([eps(x,1) for x in thd])*100; eR=np.array([eps(x,-1) for x in thd])*100
        ax[1].plot(t,eL,color='#2a9d4b',lw=2,label='links'); ax[1].plot(t,eR,color='#1f6fb2',lw=2,label='rechts')
        ax[1].fill_between(t,10,eL,where=eL>10,color='#7CFC00',alpha=.6); ax[1].fill_between(t,10,eR,where=eR>10,color='#7CFC00',alpha=.6)
        ax[1].set_xlabel('Zeit [s]'); ax[1].set_ylabel('Dehnung [%]'); ax[1].set_title('Schwanzschlag ±25° bei 2,5 Hz: 5 Blitze/s, abwechselnd')
        ax[1].legend(); ax[1].grid(alpha=.3)
        fig.tight_layout(); fig.savefig('leuchtsehne.png',dpi=130)
