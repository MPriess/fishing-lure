"""Knacktiefe der beiden Kapseln: h = F_Auslöse / (A_eff * rho * g); Rückschnappen bei F_Rück ≈ 0,5 F_Auslöse.
Luftfeder: Tellerhub ≈ 0,7 mm (Scheitelweg der Scheibe) * A_eff gegen 1,7 ml Luftvolumen."""
import numpy as np, matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
rho,g=1000,9.81
caps={'Rücken (20×8, A=133 mm²)':133e-6,'Bauch (12×6, A=55 mm²)':55e-6}
gf=np.array([160,250,340,450]); F=gf*9.81e-3
V_air=1.7e-6; stroke=0.7e-3
fig,ax=plt.subplots(figsize=(8,4.6))
for (n,A),col in zip(caps.items(),['#1f77b4','#d62728']):
    h=F/(A*rho*g); hr=0.5*h
    ax.plot(gf,h,'o-',color=col,label=n+': Klick beim Absinken')
    ax.plot(gf,hr,'o--',color=col,alpha=.6,label=n+': Klick beim Aufsteigen')
    ax.fill_between(gf,hr,h,color=col,alpha=.08)
    for x,y in zip(gf,h): ax.annotate(f'{y:.1f} m',(x,y),textcoords='offset points',xytext=(4,4),fontsize=8,color=col)
    dp=stroke*A/V_air*101325
    print(f'{n}: Tiefen {np.round(h,2)} m, Rück {np.round(hr,2)} m, Luftgegendruck nach Schnappen {dp/1000:.1f} kPa = {dp/rho/g:.2f} m')
ax.invert_yaxis(); ax.set_xlabel('Auslösekraft der Schnappscheibe Ø12 [gf]'); ax.set_ylabel('Wassertiefe [m]')
ax.set_title('048 Tiefenknacker – Knacktiefe je Kapsel (Hysterese-Band schattiert)'); ax.grid(alpha=.3); ax.legend(fontsize=8,loc='lower left')
fig.tight_layout(); fig.savefig('knacktiefe.png',dpi=110)
