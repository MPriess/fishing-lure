"""Erzeugt alle D34DB417-Logos (SVG + PNG). Aufruf: python3 brand/build_logo.py
Benötigt: shapely, cairosvg. Alles ist eigene Geometrie, es wird kein Font verwendet."""
import math, os
import cairosvg
from shapely.geometry import Polygon, LineString, Point, box
from shapely.ops import unary_union as U
from shapely.affinity import translate as T, rotate as R, scale as S

OUT = os.path.dirname(os.path.abspath(__file__))


def bez(start, *segs, n=80):
    pts = [start]
    for s in segs:
        p0 = pts[-1]
        if len(s) == 2:
            pts.append(s)
            continue
        a, b, c = (s[0], s[1]), (s[2], s[3]), (s[4], s[5])
        for i in range(1, n + 1):
            t = i / n; u = 1 - t
            pts.append(tuple(u**3*p0[k] + 3*u*u*t*a[k] + 3*u*t*t*b[k] + t**3*c[k] for k in (0, 1)))
    return pts


def sym(start, *segs):
    p = bez(start, *segs)
    return Polygon(p + [(-x, y) for x, y in reversed(p)]).buffer(0)


def mir(g):
    return S(g, -1, 1, origin=(0, 0))


def line(pts, w, cap=1):
    return LineString(pts).buffer(w / 2, quad_segs=24, cap_style=cap, join_style=1)


def soften(g, r=2.5):
    return g.buffer(-r).buffer(2 * r).buffer(-r)


# ---------- Totenkopf ----------
def skull(grob=False):
    """grob=True: weniger und breitere Details für kleine Drucke auf dem Köder"""
    zahn, zs = (15, (0, 44)) if grob else (9, (0, 31, 62))
    cran = sym((0, -215), (105, -215, 178, -150, 178, -52), (178, -12, 160, 12, 158, 40),
               (157, 58, 170, 70, 164, 92), (157, 118, 122, 124, 108, 138),
               (99, 150, 100, 170, 95, 190), (60, 203, 30, 206, 0, 206))
    # Augenhöhle: böse nach innen geneigt
    eye = Polygon(bez((24, 20), (58, 2, 100, -26, 140, -58), (156, -14, 148, 40, 114, 60), (80, 76, 30, 66, 24, 20)))
    # zweites Auge: X wie beim toten Comic-Fisch
    c = (-86, 8)
    x = U([R(box(c[0]-72, c[1]-16, c[0]+72, c[1]+16), a, origin=c) for a in (45, -45)])
    # Nase = kleiner Fisch, Kopf oben, Schwanzflosse unten
    nose = sym((0, 46), (21, 62, 24, 86, 9, 102), (18, 108, 27, 118, 31, 133), (18, 131, 8, 127, 0, 119))
    cuts = [eye, x, nose]
    # Zahnfugen oben
    for tx in zs:
        for s in ((1, -1) if tx else (1,)):
            cuts.append(line([(s*tx, 154 - tx*.08), (s*tx*1.02, 215)], zahn, 1))
            cuts.append(Point(s*tx, 154 - tx*.08).buffer(zahn / 2))
    # Wangenschatten
    ck = Polygon(bez((152, 84), (138, 100, 116, 104, 92, 124), (100, 100, 122, 88, 152, 84)))
    if not grob:
        cuts += [ck, mir(ck)]
    # Risse im Schädel
    if not grob:
        cuts.append(Polygon([(52, -222), (72, -214), (62, -176), (84, -158), (70, -128), (92, -98),
                         (56, -126), (66, -152), (42, -172)]))
    cran = cran.difference(U(cuts))
    # Unterkiefer
    u = 224 if grob else 220
    jaw = sym((0, u), (30, u, 62, u - 3, 92, u - 15), (104, 196), (112, 172, 118, 158, 132, 146),
              (140, 190, 128, 232, 98, 262), (70, 284, 36, 288, 0, 288))
    jc = [line([(s*tx, 205), (s*tx*.98, 246 - tx*.1)], zahn, 1) for tx in zs for s in (1, -1)]
    jaw = jaw.difference(U(jc))
    return soften(U([cran, jaw]), 1.5), U([sym((0, -215), (105, -215, 178, -150, 178, -52),
        (178, -12, 160, 12, 158, 40), (157, 58, 170, 70, 164, 92), (157, 118, 138, 140, 135, 160),
        (138, 200, 126, 234, 98, 262), (70, 284, 36, 288, 0, 288))])


# ---------- Gräte (liegt auf der x-Achse, Schwanz rechts) ----------
def bones(x0, x1, n, h0, h1, w=13, frei=None):
    """frei: Sperrfläche; Rippen, die hineinragen, entfallen ganz statt angeschnitten zu werden"""
    parts = [line([(x0, 0), (x1 + 10, 0)], 17)]
    for i in range(n):
        t = i / max(1, n - 1)
        x = x0 + (x1 - x0) * (i + .6) / (n + .3)
        h = h0 + (h1 - h0) * t
        for s in (1, -1):
            r = bez((x, 0), (x + h*.12, s*h*.5, x + h*.3, s*h*.8, x + h*.55, s*h))
            r = line(r, w)
            if frei is None or not r.intersects(frei):
                parts.append(r)
    return U(parts)


def tail(x, h):
    p = bez((x - 26, -5), (x - 4, -9), (x + .3*h, -.25*h, x + .6*h, -.8*h, x + 1.15*h, -h),
            (x + .85*h, -.5*h, x + .75*h, -.2*h, x + .72*h, 0))
    t = Polygon(p + [(a, -b) for a, b in reversed(p)]).buffer(0)
    return t.buffer(4).buffer(-2)


def fishhead(x, h):
    """Kopf zeigt nach links, x = Kiemenkante"""
    p = bez((x, -h), (x - .7*h, -1.0*h, x - 1.5*h, -.55*h, x - 1.95*h, -.08*h),
            (x - 1.25*h, .1*h), (x - 1.8*h, .32*h), (x - 1.4*h, .8*h, x - .6*h, 1.0*h, x, h),
            (x - .3*h, .4*h, x - .3*h, -.4*h, x, -h))
    c = (x - .82*h, -.32*h); r = .27*h
    X = U([R(box(c[0]-r, c[1]-5, c[0]+r, c[1]+5), a + 35, origin=c) for a in (45, -45)])
    return Polygon(p).buffer(0).difference(X)


def crossfish(frei):
    f = U([bones(-335, 345, 13, 62, 40, 15, frei), tail(345, 84), fishhead(-335, 70)])
    return f


# ---------- Schrift ----------
def cham(x0, y0, x1, y1, c, corners="abcd"):
    p = []
    p += [(x0, y0 + c), (x0 + c, y0)] if "a" in corners else [(x0, y0)]
    p += [(x1 - c, y0), (x1, y0 + c)] if "b" in corners else [(x1, y0)]
    p += [(x1, y1 - c), (x1 - c, y1)] if "c" in corners else [(x1, y1)]
    p += [(x0 + c, y1), (x0, y1 - c)] if "d" in corners else [(x0, y1)]
    return Polygon(p)


def glyph(ch):
    W, H, s = 100, 160, 32
    if ch == "D":
        return cham(0, 0, W, H, 26, "bc").difference(cham(s, 30, W - s, H - 30, 9, "bc")), W
    if ch == "B":
        o = U([cham(0, 0, W - 4, 86, 20, "bc"), cham(0, 74, W, H, 20, "bc")])
        return o.difference(U([box(s, 28, W - s - 4, 64), box(s, 94, W - s, H - 28)])), W
    if ch == "3":
        o = U([cham(0, 0, W - 4, 86, 20, "bc"), cham(0, 74, W, H, 20, "bc")])
        o = o.difference(U([box(-1, 28, W - s - 4, 64), box(-1, 94, W - s, H - 28)]))
        return o.difference(box(-1, 60, 26, 98)), W
    if ch == "4":
        o = Polygon([(46, 0), (88, 0), (88, 92), (106, 92), (106, 122), (88, 122), (88, H), (56, H),
                     (56, 122), (0, 122), (0, 94)])
        return o.difference(Polygon([(56, 42), (56, 92), (30, 92)])), 106
    if ch == "1":
        return Polygon([(26, 0), (58, 0), (58, H - 28), (78, H - 28), (78, H), (4, H), (4, H - 28), (26, H - 28), (26, 42), (0, 54), (0, 22)]), 78
    if ch == "7":
        return Polygon([(0, 0), (W, 0), (W, 34), (58, H), (22, H), (62, 32), (0, 32)]), W


def word(txt="D34DB417", gap=15, bite=True):
    x, parts = 0, []
    for ch in txt:
        g, w = glyph(ch)
        parts.append(T(g, x, 0)); x += w + gap
    g = U(parts)
    if bite:  # gezackter Kratzer quer durch die Schrift
        L = x - gap
        up = [(-10, 82), (L*.17, 74), (L*.21, 79), (L*.46, 70), (L*.5, 75), (L*.77, 63), (L*.81, 68), (L + 10, 58)]
        lo = [(a, b + 9) for i, (a, b) in enumerate(up)]
        g = g.difference(Polygon(up + lo[::-1]))
    return T(g, -(x - gap) / 2, 0)


# ---------- Kompositionen ----------
SK, SIL = skull()
SKG, _ = skull(grob=True)


RAND = 13  # Konturstärke der Variante für helle Untergründe


def kopf(hell, sk=SK, rand=RAND):
    """hell=True: Druck in dunkler Farbe auf hellem Grund -> Schädel bleibt hell, Kontur wird gedruckt.
    hell=False: Druck in heller Farbe auf dunklem Grund -> Schädel wird gedruckt."""
    return (SIL.buffer(rand).difference(sk), rand + 14) if hell else (sk, 16)


def ohne_splitter(g, a=1200):
    return U([p for p in getattr(g, "geoms", [g]) if p.area > a])


def emblem(hell):
    k, frei = kopf(hell)
    a = T(R(crossfish(R(T(SIL.buffer(frei), 0, -52), 33, origin=(0, 0))), -33, origin=(0, 0)), 0, 52)
    b = mir(a)
    return U([ohne_splitter(U([a, b]).difference(SIL.buffer(frei))), k])


def full(hell):
    e = emblem(hell)
    w = S(word(), .97, .97, origin=(0, 0))
    return U([e, T(w, 0, e.bounds[3] + 30)])


def lure(hell):
    """Totenkopf als Fischkopf + Gräte: längliches Motiv für die Köderflanke"""
    k, frei = kopf(hell, SKG, 18)
    b = U([bones(205, 880, 10, 175, 62, 25), tail(880, 150), line([(150, 0), (890, 0)], 32)])
    return U([T(b, 0, 20).difference(SIL.buffer(frei)), k])


def lure_word(hell):
    k, _ = kopf(hell, SKG, 18)
    w = S(word(gap=18, bite=False), 1.7, 1.7, origin=(0, 0))
    w = T(w, 0, -136 + 36)
    s = T(k, w.bounds[0] - 235, 0)
    return U([s, w, T(tail(0, 150), w.bounds[2] + 60, 36)])


def svg(g, color, pad=30, bg=None):
    g = g.simplify(.02)
    x0, y0, x1, y1 = g.bounds
    d = []
    for p in getattr(g, "geoms", [g]):
        if p.area < 40:  # Splitter entfernen
            continue
        for r in [p.exterior, *p.interiors]:
            c = list(r.coords)[:-1]
            d.append("M" + "L".join(f"{a - x0 + pad:.2f} {b - y0 + pad:.2f}" for a, b in c) + "Z")
    w, h = x1 - x0 + 2*pad, y1 - y0 + 2*pad
    r = f'<rect width="100%" height="100%" fill="{bg}"/>' if bg else ""
    return (f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {w:.1f} {h:.1f}" width="{w:.1f}" height="{h:.1f}">'
            f'<title>D34DB417</title>{r}<path fill="{color}" fill-rule="evenodd" d="{"".join(d)}"/></svg>')


def min_detail(g):
    """kleinste Linien-/Lückenbreite in Einheiten, bei der < 0,3 % der Fläche verloren gehen"""
    def lim(q):
        w = 1.0
        while q.difference(q.buffer(-w/2).buffer(w/2*1.05)).area < .003*g.area and w < 60:
            w += .5
        return w
    hull = g.envelope
    return lim(g), lim(hull.difference(g))


if __name__ == "__main__":
    for name, fn, px in [("logo", full, 4500), ("emblem", emblem, 3000), ("schriftzug", lambda h: word(), 3000),
                         ("koeder-graete", lure, 3000), ("koeder-schrift", lure_word, 3000),
                         ("mini", lambda h: kopf(h, SKG, 18)[0], 1500)]:
        for cn, col, hell in [("schwarz", "#000000", True), ("weiss", "#ffffff", False)]:
            g = fn(hell)
            s = svg(g, col)
            base = f"{OUT}/d34db417-{name}-{cn}"
            open(base + ".svg", "w").write(s)
            cairosvg.svg2png(bytestring=s.encode(), write_to=base + ".png", output_width=px)
            W, H = g.bounds[2] - g.bounds[0], g.bounds[3] - g.bounds[1]
            print(name, cn, f"{W:.0f}x{H:.0f}", "min Linie/Lücke", min_detail(g))
