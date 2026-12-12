# 041 Drehzug – Zug-Dreh-Gelenk: N schräge TPU-Stäbe zwischen zwei starren Scheiben (Hyperboloid). Energie-Minimierung über (H, phi).
import numpy as np
from scipy.optimize import minimize
def model(N=6,R=4.5,H0=12.0,phi0=np.radians(60),d=1.2,E=26.0,phi0deg=None):
    p0=np.array([R,0,0]); q=lambda H,ph: np.array([R*np.cos(ph),R*np.sin(ph),H])
    r0=q(H0,phi0)-p0; l0=np.linalg.norm(r0); e0=r0/l0
    A=np.pi*d*d/4; I=np.pi*d**4/64
    ka=E*A/l0; kb=12*E*I/l0**3
    def U(x):
        H,ph=x; r=q(H,ph)-p0; dr=r-r0
        ax=np.dot(dr,e0); tr=dr-ax*e0
        return N*(0.5*ka*ax**2+0.5*kb*np.dot(tr,tr))
    return U,l0,ka,kb
def sweep(**kw):
    U,l0,ka,kb=model(**kw); H0=kw.get('H0',12.0); p0=np.radians(kw.get('phi0deg',60))
    out=[]
    for F in (0.0,0.02,0.05,0.1,0.15,0.2,0.3,0.5,1.0):
        res=minimize(lambda x:U(x)-F*x[0],[H0,p0],method='Nelder-Mead',options={'xatol':1e-7,'fatol':1e-12,'maxiter':20000})
        H,ph=res.x; out.append((F,H-H0,np.degrees(p0-ph)))
    return out,l0
for d in (1.0,1.2,1.4):
  for H0 in (10,12):
    out,l0=sweep(N=6,R=4.5,H0=H0,phi0=np.radians(60),d=d,phi0deg=60)
    print(f'd={d} H0={H0} l0={l0:.2f}: '+'  '.join(f'F{F:.2f}:+{dh:.2f}mm/{dp:.0f}°' for F,dh,dp in out))

# Kennlinie für README
import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
fig,ax=plt.subplots(figsize=(7,4.2),dpi=130)
for d,c in ((1.0,'#d9822b'),(1.2,'#2b6cb0')):
    U,l0,ka,kb=model(N=6,R=4.5,H0=12,phi0=np.radians(60),d=d)
    Fs=np.linspace(0,1.0,41); dh=[];dp=[]; x0=[12,np.radians(60)]
    for F in Fs:
        r=minimize(lambda x:U(x)-F*x[0],x0,method='Nelder-Mead',options={'xatol':1e-8,'fatol':1e-13,'maxiter':20000}); x0=r.x
        dh.append(r.x[0]-12); dp.append(60-np.degrees(r.x[1]))
    dh=np.array(dh); dp=np.array(dp); m=dh<=1.6
    ax.plot(Fs[m],dp[m],color=c,lw=2,label=f'Stäbe Ø{d:.1f} mm')
    if (~m).any(): ax.plot(Fs[~m],np.full((~m).sum(),dp[m][-1]),color=c,lw=2,ls=':')
ax.axvspan(0,0.05,color='0.9'); ax.text(0.005,3,'gleichm.\nEinholen',fontsize=8)
ax.axvspan(0.2,0.5,color='#fde8cf',alpha=.6); ax.text(0.27,3,'Twitch',fontsize=8)
ax.set_xlabel('Zug im Gelenk F [N]'); ax.set_ylabel('Rollwinkel des Schwanzes [°]')
ax.set_title('Zug-Dreh-Kennlinie (6 Stäbe, R 4,5, H 12, Vordrall 60°, TPU 95A)\npunktiert: Anschlag am Draht (1,6 mm Hub)',fontsize=9)
ax.legend(frameon=False); ax.grid(alpha=.3); fig.tight_layout(); fig.savefig('/home/user/fishing-lure/lures/041-drehzug/kennlinie.png')
