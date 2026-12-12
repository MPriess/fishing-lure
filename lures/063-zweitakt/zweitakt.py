# 063 Zweitakt – parametrische Roll-Resonanz (Mathieu) eines an der Rückenflosse hängenden Vertikalköders
# Massen/Trägheiten aus den STLs; hydrodynamische Zusatzmassen und quadratische Dämpfung per Streifenmethode.
import numpy as np, trimesh, matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
from scipy.integrate import solve_ivp
rho, g = 1000.0, 9.81
CU, PETG = 3500.0, 1270.0
# Hälften liegen gedreht -> in Einbaulage zurückdrehen
B = trimesh.load('stl/063-zweitakt-body_right.stl'); B.apply_transform(trimesh.transformations.rotation_matrix(np.pi/2,[1,0,0]))
B2 = trimesh.load('stl/063-zweitakt-body_left.stl'); B2.apply_transform(trimesh.transformations.rotation_matrix(-np.pi/2,[1,0,0]))
B = trimesh.util.concatenate([B,B2])
S = trimesh.load('stl/063-zweitakt-spine.stl'); S.apply_transform(trimesh.transformations.rotation_matrix(np.pi/2,[1,0,0]))
S.apply_translation([0,-S.center_mass[1],0])
def mprops(m,rho_):
    V=m.volume*1e-9; M=V*rho_; c=m.center_mass*1e-3
    I=m.moment_inertia*rho_*1e-15   # kg m² um eigenen Schwerpunkt (trimesh: Dichte 1, mm^5)
    return M,V,c,I
Mb,Vb,cb,Ib = mprops(B,CU); Ms,Vs,cs,Is = mprops(S,PETG)
Mh, zh = 0.40e-3, -11.2e-3-6e-3     # Drilling Gr. 10 (Stahl), Schwerpunkt ~6 mm unter der Bauchöse
m = Mb+Ms+Mh; V = Vb+Vs+Mh/7800
zg = (Mb*cb[2]+Ms*cs[2]+Mh*zh)/m; xg=(Mb*cb[0]+Ms*cs[0])/(Mb+Ms); zb=(Vb*cb[2]+Vs*cs[2])/(Vb+Vs)
W = (m-rho*V)*g
print(f"Masse {m*1e3:.1f} g (Kupfer {Mb*1e3:.1f}, PETG {Ms*1e3:.1f}, Haken 0,4) | Unterwassergewicht {W/g*1e3:.1f} gf | SP x={xg*1e3:.1f} z={zg*1e3:.2f} mm, Auftriebspkt z={zb*1e3:.2f} mm")
# Streifen: Seitenansicht-Silhouette (Körper + Rückgrat) je x
allm = trimesh.util.concatenate([B,S])
xs = np.linspace(allm.bounds[0,0]+0.3, allm.bounds[1,0]-0.3, 140)*1e-3; dx = xs[1]-xs[0]
secs=[]
for x in xs:
    zz = np.linspace(-20,25,451)*1e-3
    pts = np.c_[np.full_like(zz,x*1e3), np.zeros_like(zz), zz*1e3]
    inside = allm.contains(pts)
    if not inside.any(): continue
    zin = zz[inside]
    # halbe Breite des Körpers an dieser Stelle
    yy=np.linspace(0,8,81); pb=np.c_[np.full_like(yy,x*1e3), yy, np.full_like(yy,np.median(zin)*1e3)]
    b = yy[B.contains(pb)].max()*1e-3 if B.contains(pb).any() else 0.001
    secs.append((x, zin.min(), zin.max(), b, zin))
def hydro(zp):
    ma_y=0; Ia=0; J3=0; maz=0
    for x,z1,z2,b,zin in secs:
        a=(z2-z1)/2; zc=(z1+z2)/2
        my = rho*np.pi*a**2*dx                     # seitliche Zusatzmasse
        Ia += my*(zp-zc)**2 + np.pi/8*rho*(a**2-b**2)**2*dx
        maz += rho*np.pi*b**2*dx                   # senkrechte Zusatzmasse
        dz = 0.1e-3; J3 += np.sum(np.abs(zp-zin)**3)*dz*dx     # ∫|r|³ dA (Seitenfläche)
    return Ia, J3, maz
Ixx_b = Ib[0,0]+Mb*((cb[2]-zg)**2+cb[1]**2); Ixx_s = Is[0,0]+Ms*(cs[2]-zg)**2
Icg = Ixx_b+Ixx_s+Mh*(zh-zg)**2
res={}
holes=[10.5,14.0,17.5]
for Cd in [1.2,2.0,3.0]:
  for h in holes:
    zp=h*1e-3
    Ia,J3,maz = hydro(zp)
    dg, db = zp-zg, zp-zb
    I = Icg + m*dg**2 + Ia
    K0 = m*g*dg - rho*V*g*db
    f0 = np.sqrt(K0/I)/2/np.pi
    Amax_acc = W/(m+maz)      # Schnur bleibt gespannt, solange Abwärtsbeschl. < W/(m+maz)
    res[(Cd,h)] = (I,K0,f0,J3,maz,dg,db,Amax_acc)
    if Cd==2.0: print(f"Loch {h} mm: f0 = {f0:.2f} Hz -> Zittern bei {2*f0:.1f} Hz | I={I*1e9:.0f} g·mm² (Wasseranteil {Ia/I*100:.0f} %) | Schnur straff bis a = {Amax_acc:.1f} m/s²")
def sim(Cd,h,fd,A,T=8.0):
    I,K0,f0,J3,maz,dg,db,_=res[(Cd,h)]
    w=2*np.pi*fd; c=0.5*rho*Cd*J3; cl=2*0.02*np.sqrt(K0*I)   # 2 % lineare Restdämpfung
    def rhs(t,y):
        az=-A*w**2*np.cos(w*t)
        K=K0+(m*dg+maz*db)*az
        return [y[1], -(K*np.sin(y[0])+c*y[1]*abs(y[1])+cl*y[1])/I]
    s=solve_ivp(rhs,[0,T],[np.radians(2),0],max_step=1/(fd*40),rtol=1e-6)
    th=s.y[0][s.t>T-2]; return np.degrees(np.abs(th).max())
fds=np.linspace(3.5,9,34)
fig,ax=plt.subplots(1,2,figsize=(12.5,4.8))
cols=['#4e79a7','#f28e2b','#59a14f']
for h,c in zip(holes,cols):
    f0=res[(2.0,h)][2]
    for A,ls in [(0.0025,'-'),(0.0015,'--')]:
        amp=[sim(2.0,h,fd,A) if A*(2*np.pi*fd)**2<res[(2.0,h)][7] else np.nan for fd in fds]
        ax[0].plot(fds,amp,c=c,ls=ls,lw=2,label=f'Loch {h} mm (f0 {f0:.1f} Hz), A={A*1e3:.1f} mm')
ax[0].set_xlabel('Zitterfrequenz senkrecht [Hz]'); ax[0].set_ylabel('Rollwinkel ± [°] (eingeschwungen)'); ax[0].grid(alpha=.3); ax[0].legend(fontsize=8)
ax[0].set_title('Rollen nur nahe 2·f0 (Kurvenende: Schnur würde durchhängen)')
h=14.0; f0=res[(2.0,h)][2]
for Cd,c in zip([1.2,2.0,3.0],cols):
    amp=[sim(Cd,h,fd,0.0025) if 0.0025*(2*np.pi*fd)**2<res[(Cd,h)][7] else np.nan for fd in fds]
    ax[1].plot(fds,amp,c=c,lw=2,label=f'Cd = {Cd}')
ax[1].set_xlabel('Zitterfrequenz [Hz]'); ax[1].set_title(f'Empfindlichkeit Dämpfung (Loch 14 mm, A = 2,5 mm)'); ax[1].grid(alpha=.3); ax[1].legend()
fig.tight_layout(); fig.savefig('zweitakt.png',dpi=110)
for h in holes:
    f0=res[(2.0,h)][2]
    print(f"Loch {h}: bei 2·f0={2*f0:.1f} Hz, A 2,5 mm -> ±{sim(2.0,h,2*f0,0.0025):.0f}° (Cd 1,2: ±{sim(1.2,h,2*f0,0.0025):.0f}°, Cd 3: ±{sim(3.0,h,2*f0,0.0025):.0f}°); bei f0 selbst: ±{sim(2.0,h,f0,0.0025):.0f}°")
