"""Setzt das Logo klein auf die Brust der Shirt-Fotos. Aufruf: python3 website/montage.py ORDNER_MIT_ORIGINALEN
Originale (Unsplash-Lizenz), Datei <kürzel>.jpg = https://images.unsplash.com/photo-<id>?w=1600&q=88&fm=jpg
  a 1521572163474-6864f9cf17ab   b 1622445275463-afa2ab738c34
  c 1618517351616-38fb9c5210c6   d 1581655353564-df123a1eb820"""
import os, sys
from PIL import Image, ImageFilter, ImageChops
W = os.path.dirname(os.path.abspath(__file__))
# Kürzel, Ziel, Motiv, Mitte x/y und Breite (Bild = 500 breit), Drehung, Ausschnitt
JOBS = [("a", "weiss-studio", "mini-schwarz", 302, 128, 23, -2, None),
        ("b", "weiss-garten", "logo-schwarz", 377, 342, 32, -4, (0, 40, 500, 665)),
        ("c", "schwarz-strasse", "mini-weiss", 318, 292, 21, -5, (0, 20, 500, 645)),
        ("d", "weiss-buegel", "schriftzug-schwarz", 290, 425, 34, 0, (50, 200, 450, 700))]
for k, ziel, motiv, x, y, b, dreh, aus in JOBS:
    im = Image.open(f"{sys.argv[1]}/{k}.jpg").convert("RGB"); f = im.width / 500
    lo = Image.open(f"{W}/../brand/d34db417-{motiv}.png").getchannel("A")
    w = round(b * f); lo = lo.resize((w, round(lo.height * w / lo.width)), Image.LANCZOS)
    lo = lo.rotate(dreh, Image.BICUBIC, expand=True).filter(ImageFilter.GaussianBlur(.7))
    maske = Image.new("L", im.size); maske.paste(lo, (round(x*f - lo.width/2), round(y*f - lo.height/2)))
    if "weiss" in motiv:   # helle Farbe: Stoffstruktur schimmert durch
        farbe = ImageChops.add(Image.new("RGB", im.size, (205, 207, 206)), im)
    else:                  # dunkle Farbe: Schatten des Stoffs bleiben erhalten
        farbe = ImageChops.add(ImageChops.multiply(im, Image.new("RGB", im.size, (34, 33, 35))), Image.new("RGB", im.size, (8, 8, 8)))
    im.paste(farbe, (0, 0), maske.point(lambda v: round(v * .93)))
    if aus: im = im.crop(tuple(round(v*f) for v in aus))
    im.thumbnail((1200, 1500), Image.LANCZOS)
    if k == "d":  # fremdes Markenetikett im Kragen neutralisieren
        im.paste(im.getpixel((595, 527)), (596, 520, 625, 535))
    im.save(f"{W}/fotos/{ziel}.jpg", quality=84, optimize=True, progressive=True)
