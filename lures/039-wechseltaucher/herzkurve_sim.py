# Quasistatische 2D-Simulation der Herzkurve (Fühlerspitze r=0,4 mm gleitet reibungsfrei an den Wänden).
# Aufruf: python3 herzkurve_sim.py  (benötigt shapely)
from shapely.geometry import Polygon, Point
outer=[(-16.6,0),(-14.5,3.4),(-7.6,3.4),(-4.8,1.7),(-4.8,0.9),(-7.4,0.7),(-5.0,-1.0),(-4.8,-1.0),(-4.8,-1.4),(-7.6,-3.4),(-14.5,-3.4)]
isl=[(-13.0,-1.0),(-11.0,2.0),(-8.5,2.0),(-10.0,0.0),(-8.5,-0.3),(-9.5,-2.0),(-12.0,-2.0)]
O=Polygon(outer).buffer(-0.3).buffer(0.3)
free=O.difference(Polygon(isl)).buffer(-0.4)   # Raum für den Mittelpunkt der Spitze (r=0.4)
smin,smax=-16.0,-5.5
def move(s,t,target):
    d=0.01 if target>s else -0.01
    while (target-s)*d>0:
        ns=s+d
        if free.contains(Point(ns,t)): s=ns; continue
        ok=False
        for k in range(1,120):
            for sg in (1,-1):
                nt=t+sg*k*0.005
                if free.contains(Point(ns,nt)): s,t=ns,nt; ok=True; break
            if ok: break
        if not ok: return s,t,True
    return s,t,False
s,t=smin,0.0
print('start free?',free.contains(Point(s,t)))
for i in range(6):
    s,t,b=move(s,t,smax); print(f'Jerk {i+1}: bis s={s:.2f} t={t:.2f} blockiert={b}')
    s,t,b=move(s,t,smin); print(f'   Rückweg: s={s:.2f} t={t:.2f} blockiert={b}  -> Schlitten {"HINTEN eingerastet" if s>smin+0.5 else "vorn"} (Versatz {s-smin:.1f} mm)')
import random
print('--- Robustheit')
for smx in (-5.4,-5.5,-5.7,-5.9,-6.1,-6.4,-7.0):
  for noise in (0.0,0.1,0.15):
    random.seed(1); s,t=smin,0.0; seq=[]
    for i in range(8):
        s,t,b=move(s,t,smx); t+=random.uniform(-noise,noise)
        if not free.contains(Point(s,t)): t-= (t>0)*noise
        s,t,b=move(s,t,smin); seq.append('H' if s>smin+0.5 else 'V'); t+=random.uniform(-noise,noise)
        if not free.contains(Point(s,t)): t=0
    print(smx,noise,''.join(seq))
