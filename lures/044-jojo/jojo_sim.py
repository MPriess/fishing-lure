# 044 Jojo – Fall/Steig-Simulation eines Jojo-Köders im Wasser (fester Faden, Achse).
import numpy as np
rho=1000; g=9.81
def params(R=17e-3, t=12e-3, r0=2.5e-3, nW=12, rW=12.5e-3, mW=0.645e-3, m_pla=7.0e-3, V=9.5e-6, CM=None):
    m=m_pla+nW*mW+1.2e-3            # + Stahlstift, Bügel, Haken
    I=0.5*m_pla*R**2*0.9 + nW*mW*rW**2
    W=(m-rho*V)*g                   # Gewicht im Wasser
    return m,I,W
def sim(L=0.25, r0=2.5e-3, R=17e-3, t=12e-3, pump=0.0, T=12, **kw):
    m,I,W=params(R=R,t=t,r0=r0,**kw)
    ma=m+rho*0.1*np.pi*R**2*t       # kleine Zusatzmasse (kantig bewegt)
    A=2*R*t; Cd=1.1
    y=0; v=0; w=0; dt=1e-4; out=[]; s=0  # y = abgewickelte Länge (nach unten +)
    for i in range(int(T/dt)):
        Re=abs(w)*R*R/1e-6+1
        CM=3.87/np.sqrt(Re) if Re<3e5 else 0.146*Re**-0.2
        Tq_drag=0.5*rho*w*abs(w)*R**5*CM*2
        Fd=0.5*rho*Cd*A*v*abs(v)
        # Kopplung: v = r0*w (Faden), Vorzeichen je Wickelseite
        sgn=1 if y<L else -1
        # Abwärtsbewegung: Faden wickelt ab; unten (y>=L) kehrt um. Einfach: Bewegungsgleichung in Fallkoordinate
        a=(W-Fd-np.sign(v)*0+(-Tq_drag/r0*np.sign(w)*np.sign(v) if v!=0 else 0))/(ma+I/r0**2)
        a=(W-Fd-Tq_drag/r0*np.sign(v)*np.sign(w)*np.sign(w))/(ma+I/r0**2) if False else (W-Fd-abs(Tq_drag)/r0*np.sign(v))/(ma+I/r0**2)
        v+=a*dt; y+=v*dt; w=abs(v)/r0
        if y>=L and v>0: v=-v*0.9   # Umkehr unten (Faden wickelt andersherum auf), 10 % Stoßverlust
        if y<=0 and v<0: v=0; y=0
        out.append((i*dt,y,v,w))
    return np.array(out),(m,I,W)
V=2*np.pi*12e-3**2*5.5e-3+np.pi*3.5e-3**2*1e-3
o,(m,I,W)=sim(R=12e-3,r0=3.5e-3,nW=16,rW=7.5e-3,m_pla=3.955e-6*1240*0.75,V=V,T=6)  # Ausführung 044
print(f'Masse {m*1000:.1f} g, I {I*1e9:.0f} g·mm², Gewicht im Wasser {W*1000:.0f} mN ({W/g*1000:.1f} g)')
t,y,v,w=o.T
# Erste Abwärtsphase
k=np.argmax(y>=0.2499); print(f'erster Fall 25 cm: {t[k]:.2f} s, v_end {v[k-1]:.2f} m/s, Drehzahl {w[k-1]/2/np.pi:.0f} U/s')
# Umkehrpunkte
tops=[(t[i],y[i]) for i in range(1,len(y)-1) if v[i-1]<0<=v[i] ]
print('obere Umkehrpunkte (t, abgewickelt):',[(round(a,2),round(b*100,1)) for a,b in tops[:6]])
import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
fig,ax=plt.subplots(2,1,figsize=(7,5),dpi=130,sharex=True)
ax[0].plot(t,-(y)*100,color='#2b6cb0'); ax[0].set_ylabel('Höhe unter Wirbel [cm]'); ax[0].axhline(-25,ls=':',color='0.5')
ax[1].plot(t,w/2/np.pi,color='#d9822b'); ax[1].set_ylabel('Drehzahl [U/s]'); ax[1].set_xlabel('Zeit [s]')
ax[0].set_title('Jojo-Köder ohne Nachpumpen: Fall, Umkehr, gedämpftes Auf und Ab (Ø24, Nabe Ø7, 16× Wolfram Ø4)',fontsize=9)
for a in ax: a.grid(alpha=.3)
fig.tight_layout(); fig.savefig('jojo-sim.png')
