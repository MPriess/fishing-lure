"""Baut praesentation.html (eine Datei, Logos eingebettet). Vorher build_logo.py ausführen."""
import os, re
D = os.path.dirname(os.path.abspath(__file__))
sym = ""
for n in ("logo", "emblem", "koeder-graete", "koeder-schrift", "schriftzug"):
    for c in ("schwarz", "weiss"):
        s = open(f"{D}/d34db417-{n}-{c}.svg").read()
        vb = re.search(r'viewBox="([^"]+)"', s)[1]
        d = re.search(r' d="([^"]+)"', s)[1]
        d = re.sub(r"\d+\.\d+", lambda m: f"{float(m[0]):.1f}", d)
        sym += f'<symbol id="{n}-{c}" viewBox="{vb}"><path fill="currentColor" fill-rule="evenodd" d="{d}"/></symbol>\n'
t = open(f"{D}/praesentation.vorlage.html").read()
open(f"{D}/praesentation.html", "w").write(t.replace("<!--SYMBOLE-->", sym))
