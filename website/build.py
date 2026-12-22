"""Baut website/index.html aus vorlage.html und den Logos in brand/. Aufruf: python3 website/build.py"""
import os, re
W = os.path.dirname(os.path.abspath(__file__)); B = os.path.join(W, "..", "brand")
sym = ""
for n in ("logo", "emblem", "koeder-graete", "koeder-schrift", "schriftzug", "mini"):
    for c in ("schwarz", "weiss"):
        s = open(f"{B}/d34db417-{n}-{c}.svg").read()
        d = re.sub(r"\d+\.\d+", lambda m: f"{float(m[0]):.1f}", re.search(r' d="([^"]+)"', s)[1])
        sym += f'<symbol id="{n}-{c}" viewBox="{re.search(r"viewBox=.([^\"]+)", s)[1]}"><path fill="currentColor" fill-rule="evenodd" d="{d}"/></symbol>\n'
open(f"{W}/index.html", "w").write(open(f"{W}/vorlage.html").read().replace("<!--SYMBOLE-->", sym))
