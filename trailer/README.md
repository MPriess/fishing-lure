# Trailer

`swimbait-studio-trailer.mp4`: 86 s, 1920 × 1080 (Bild 2,39:1), 24 Bilder/s. Köder und Schwimmbewegung stammen aus `index.html`.

Neu erzeugen, im Ordner `quellen`:

1. `python3 seite.py ../../index.html`; `three.min.js` sowie die Schriften Cinzel (latin 400, 600) und Cormorant Garamond (latin 500 kursiv) als woff2 von @fontsource daneben legen.
2. `python3 gen.py` erzeugt Sprecher, Musik und Effekte über ElevenLabs (kostet Credits, klingt jedes Mal anders; Schnittzeiten in `mix.py` und `shots.js` passen zur ursprünglichen Musik). `python3 mix.py` mischt `mix.wav`.
3. `node cap.mjs bilder 1920 0 8101 0-2064` rendert alle Bilder; mehrere Bereiche mit eigenen Ports laufen parallel. Danach mit ffmpeg zusammenfügen.
