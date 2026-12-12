"""Grundpaddler – Kinematik und Rollbedingung des Schaufelrads (Schleppen über Grund im Winter).
Rad: Trommel r_h, 8 Rippen bis r_r, Breite b. Rollen ohne Gleiten -> Drehzahl n = v/(2π r_r).
Rollbedingung: Haltemoment aus Bodengriff (Rippen im Schlamm, μ_eff) > Achsreibung + Rippen-Schlammwiderstand.
Sediment: jede Rippentasche (Zwischenraum) wird unten gefüllt, oben/hinten ausgeworfen.
"""
import numpy as np, sys
g=9.81
r_h, r_r, b, nrib, t_rib = 4.5e-3, 6.5e-3, 7.0e-3, 8, 1.2e-3
r_ax, mu_ax = 1.25e-3, 0.30                    # Achse Ø2,5 PETG in PETG, nass
W_water = float(sys.argv[1]) if len(sys.argv)>1 and sys.argv[1][0].isdigit() else 0.124   # N (Gewicht im Wasser, Kupfer-Filament ρ≈3,5, aus CAD)
share = 0.75                                    # Anteil auf dem Rad (Rest Afterflossen-Kufe)
N = W_water*share
pocket = (np.pi*(r_r**2-r_h**2) - nrib*t_rib*(r_r-r_h))/nrib * b     # m³ je Tasche
def run(v, mu_eff=0.5, fill=0.3, tau_mud=60.):
    n=v/(2*np.pi*r_r); f_rib=n*nrib
    M_grip=mu_eff*N*r_r
    M_ax=mu_ax*N*r_ax
    # Rippe pflügt beim Eintauchen durch Schlamm (Bingham-Fließgrenze tau_mud, eingetaucht ≈ 1 mm)
    M_mud=tau_mud*b*1.0e-3*r_r
    V_sed=pocket*fill*f_rib                     # m³/s Sediment
    return n,f_rib,M_grip,M_ax+M_mud,V_sed
if __name__=='__main__':
    print(f'Gewicht im Wasser {W_water*1000/g:.1f} g, davon auf dem Rad {N*1000/g:.1f} g; Taschenvolumen {pocket*1e9:.0f} mm³')
    for v in [0.01,0.02,0.03,0.05]:
        n,f,Mg,Mr,V=run(v)
        print(f'v = {v*100:.0f} cm/s: {n:.2f} U/s, {f:.1f} Rippen/s, Sediment ≈ {V*1e9:.0f} mm³/s; Haltemoment {Mg*1e6:.0f} µN·m vs. Widerstand {Mr*1e6:.0f} µN·m -> {"rollt" if Mg>Mr else "RUTSCHT"} (Reserve {Mg/Mr:.1f}×)')
    for mu in [0.3,0.5,0.8]:
        for tau in [20,60,150]:
            _,_,Mg,Mr,_=run(0.03,mu,tau_mud=tau); print(f'  μ_eff {mu}, Schlamm-Fließgrenze {tau} Pa: Reserve {Mg/Mr:.2f}×')
