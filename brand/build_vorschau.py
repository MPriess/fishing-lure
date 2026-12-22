"""Übersicht aller Motive als PNG. Vorher build_logo.py ausführen. Benötigt: pillow."""
import os
from PIL import Image, ImageDraw
D = os.path.dirname(os.path.abspath(__file__))
im = Image.new("RGB", (2400, 2060), "#f3f1ea")
d = ImageDraw.Draw(im)
d.rectangle((1200, 0, 2400, 1060), fill="#151515")
d.rectangle((0, 1060, 1200, 2060), fill="#151515")


def p(n, cx, cy, w):
    a = Image.open(f"{D}/d34db417-{n}.png")
    a = a.resize((w, round(a.height * w / a.width)), Image.LANCZOS)
    im.paste(a, (cx - w // 2, cy - a.height // 2), a)


p("logo-schwarz", 600, 530, 1040)
p("logo-weiss", 1800, 530, 1040)
p("koeder-graete-weiss", 600, 1330, 900)
p("koeder-schrift-weiss", 600, 1790, 1040)
p("koeder-graete-schwarz", 1800, 1330, 900)
p("koeder-schrift-schwarz", 1650, 1790, 760)
p("emblem-schwarz", 2210, 1790, 260)
im.save(f"{D}/vorschau.png")
