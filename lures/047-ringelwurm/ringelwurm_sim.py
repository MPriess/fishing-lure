"""Ringelwurm – Kette aus abgestuften Schnapp-Zellen (vorgekrümmte Doppel-Biegebalken, Q=h/t=1,8,
monostabil mit Hysterese) zwischen Kopf und Schwanz. Kopfbewegung vorgegeben (Twitch), jede Zelle ist eine
nichtlineare Feder nach Qiu/Lang/Slocum (2004), Modus 1:
    F = U * c*D*((D-1.5)^2 + a),  c = 1.5*pi^4*Q^2,  a = 4/(3Q^2) - 1/4,  D = x/h,  U = E*I*h/l^3 (je Balken)
Segmente: Masse + Zusatzmasse + Widerstand; am Schwanz Paddel + Wolfram.
"""
import numpy as np, sys
ARGS=[a for a in sys.argv[1:] if a!="plot"]
rho=1000.
E=2.0e9                 # PETG
t=0.40e-3; Q=1.8; h=Q*t; l=24e-3
n=8
b=np.linspace(0.8e-3,1.2e-3,n)      # Balkenbreite (Druckhöhe) Kopf -> Schwanz
I=b*t**3/12; U=2*E*I*h/l**3          # Doppelbalken
c=1.5*np.pi**4*Q**2; a=4/(3*Q**2)-0.25
def Fcell(x,i):
    D=x/h
    F=U[i]*c*D*((D-1.5)**2+a)
    # Anschläge (Rahmen) bei D<-0.15 und D>2.3
    F+=np.where(D>2.3,400*U[i]*c*(D-2.3),0)+np.where(D<-0.15,400*U[i]*c*(D+0.15),0)
    return F
pk=lambda i: U[i]*c*0.557*((0.557-1.5)**2+a)
vl=lambda i: U[i]*c*1.443*((1.443-1.5)**2+a)
m_seg=0.35e-3; ma_seg=rho*np.pi*(2e-3)**2*12e-3   # Zelle PETG + Zusatzmasse (flach, quer ~)
A_seg=4e-3*12e-3; Cd_seg=0.05                     # Längsanströmung: Reibung/Formwiderstand klein
m_tail=float(ARGS[0]) if len(ARGS)>0 else 0.6e-3   # Saugnapf (PETG)
A_tail=float(ARGS[1]) if len(ARGS)>1 else 2.5e-4     # Saugnapf-Ellipse 20x16 mm
Cd_tail=1.2; ma_tail=rho*0.4*A_tail**1.5
cint=float(ARGS[2]) if len(ARGS)>2 else 0.02         # Materialdämpfung N s/m
VP=float(__import__("os").environ.get("VP","1.6"))
def head_v(t_):
    # langsames Einholen 0,3 m/s, Twitch: in 40 ms auf 1,6 m/s, 120 ms halten, dann zurück; Pause ab 0,8 s
    if t_<0.2: return 0.3
    if t_<0.24: return 0.3+(VP-0.3)*(t_-0.2)/0.04
    if t_<0.36: return VP
    if t_<0.40: return VP-VP*(t_-0.36)/0.04
    return 0.0
def sim(T=1.0,dt=4e-6):
    N=n     # Knoten hinter Zelle i; letzter Knoten = Schwanz
    pos=np.zeros(N); vel=np.full(N,0.3)
    # Ruhelage: Zellen leicht gedehnt durch Schleppkraft bei 0,3 m/s – Startwert 0
    xh=0.0; mass=np.full(N,m_seg+ma_seg); mass[-1]=m_tail+ma_tail
    ext_log=[]; ts=[]; state=np.zeros(n,int); events=[]
    t_=0; k=0
    while t_<T:
        vh=head_v(t_); xh+=vh*dt
        ext=np.concatenate([[xh-pos[0]],pos[:-1]-pos[1:]])
        rel=np.concatenate([[vh-vel[0]],vel[:-1]-vel[1:]])
        Fc=Fcell(ext,slice(None))+cint*rel
        drag=0.5*rho*Cd_seg*A_seg*vel*np.abs(vel); drag[-1]=0.5*rho*Cd_tail*A_tail*vel[-1]*abs(vel[-1])
        Fin=Fc.copy(); Fout=np.append(Fc[1:],0.0)
        acc=(Fin-Fout-drag)/mass
        vel+=acc*dt; pos+=vel*dt
        D=ext/h
        for i in range(n):
            if state[i]==0 and D[i]>1.2: state[i]=1; events.append((t_,i,'aus'))
            elif state[i]==1 and D[i]<0.8: state[i]=0; events.append((t_,i,'ein'))
        if k%250==0: ext_log.append(D.copy()); ts.append(t_)
        t_+=dt; k+=1
    return np.array(ts),np.array(ext_log),events
if __name__=='__main__' and 'plot' not in sys.argv:
    ts,D,ev=sim()
    print('Schnapp-Kräfte aus/ein [N]:',[round(pk(i),3) for i in range(n)],[round(vl(i),3) for i in range(n)])
    for e in ev: print(f'{e[0]*1000:7.1f} ms  Zelle {e[1]+1}  {e[2]}')
    np.save('/tmp/claude-0/s/296864412564/scratchpad/rw.npy',np.column_stack([ts,D]))

def plot(fn='ringelwurm-sim.png'):
    import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt, os, importlib
    fig,ax=plt.subplots(1,3,figsize=(13,4.2),sharey=True)
    for a,vp in zip(ax,['1.0','1.2','1.6']):
        os.environ['VP']=vp
        import ringelwurm_sim as R; importlib.reload(R)
        ts,D,ev=R.sim(T=0.6)
        im=a.imshow(D.T,aspect='auto',origin='lower',extent=[ts[0]*1000,ts[-1]*1000,0.5,R.n+0.5],cmap='viridis',vmin=0,vmax=2.4)
        for e in ev: a.plot(e[0]*1000,e[1]+1,'w|' if e[2]=='aus' else 'r|',ms=9,mew=1.5)
        na=len(set(e[1] for e in ev if e[2]=='aus'))
        a.set_title(f'Twitch {vp} m/s: {na} Ringe, {len(ev)} Klicks',fontsize=10)
        a.axvspan(200,400,color='w',alpha=0.08); a.set_xlabel('Zeit [ms]')
    ax[0].set_ylabel('Zelle (1 = Kopf … 8 = Schwanz)')
    cb=fig.colorbar(im,ax=ax,shrink=0.85); cb.set_label('Dehnung x/h  (weiß | = Strecken-Klick, rot | = Zusammen-Klick)')
    fig.suptitle('047 Ringelwurm – Streckwelle aus abgestuften Schnapp-Zellen (Kopf: 0,3 m/s → Twitch 200–400 ms → Stopp)',fontsize=11)
    fig.savefig(fn,dpi=110,bbox_inches='tight')
if __name__=='__main__' and 'plot' in sys.argv: plot()
