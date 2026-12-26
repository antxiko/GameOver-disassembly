#!/usr/bin/env python3
"""Los mapas enteros de las dos partes, montados desde la cinta con tools/pintor.py, con lo que hay en cada pantalla y las conexiones.

Las conexiones salen del codigo: por la derecha se pasa a la pantalla siguiente y por la izquierda a la anterior (A 0x44C0, B 0x4466), los
ascensores llevan a la que dice su ficha (B 0x6764) y el agua, con el traje, a la 21 (B 0x5F66).
Cada mapa sale en espanol y en ingles, a tamano real y reducido (_peq).

Uso: mapas.py carpeta
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np  # noqa: E402
import formatos as F  # noqa: E402
from imagenes import llena, puntos  # noqa: E402
from vdp import PALETA  # noqa: E402

PAL = np.array(PALETA, np.uint8)
FUENTE = "C:/Windows/Fonts/consolab.ttf"
AN, AL, ROT = 240, 112, 30                                     # la ventana y la franja de los rotulos
AMARILLO, BLANCO, VERDE = (222, 208, 135), (235, 235, 235), (116, 208, 125)

# lo que se rotula, en los dos idiomas
TXT = {"bidon": ("bidón", "barrel"), "canon": ("cañón", "cannon"), "plataformas": ("plataformas", "platforms"), "volador": ("volador", "flyer"),
       "aleton": ("aletón", "winged flyer"), "mono": ("mono", "ape"), "bestia": ("la bestia", "the beast"), "robots": ("tres robots", "three robots"),
       "fin1": ("fin: sale la clave", "end: the code"), "inicio": ("inicio", "start"), "ascensor": ("ascensor", "lift"), "granadas": ("5 medias lunas", "5 crescents"),
       "traje": ("el traje", "the suit"), "zancudo": ("zancudo", "strider"), "soldado": ("soldado", "soldier"), "jefe": ("el último enemigo", "the last enemy"),
       "rayos": ("estatua: los rayos", "statue: the rays"), "roca": ("roca que cierra el paso", "rock blocks the way"), "power": ("energía", "energy"),
       "pinchos": ("pinchos", "spikes"), "agua": ("agua", "water"), "foso": ("foso", "pit"),
       "sigue": ("sigue en la %d", "on to %d"), "viene": ("viene de la %d", "from %d"),
       "cae": ("con el traje, por el agua de la 1, la 2 o la 4, a la 21", "with the suit, through the water in 1, 2 or 4, to 21"), "t1": ("GAME OVER - primera parte: Hypsis", "GAME OVER - part one: Hypsis"),
       "t2": ("GAME OVER - segunda parte: Sckunn", "GAME OVER - part two: Sckunn")}


def que_hay(cara, n):
    """Los rotulos de una pantalla: los objetos, los enemigos que pueden salir y lo que se choca de forma especial."""
    p, out = F.parte(cara), []
    if n == 0:
        out.append("inicio")
    clases = {q[5] for q in p.lista(n)}
    for k, _b in p.objetos_de(n):
        out.append(({1: "plataformas", 2: "bidon", 3: "canon"} if cara == "a" else {2: "ascensor", 5: "canon", 6: "granadas", 7: "traje"})[k])
    for k in sorted({q[1] for q in p.saca(n)}):
        out.append(({0: "volador", 1: "aleton", 2: "mono", 4: "bestia", 5: "robots"} if cara == "a" else {0: "zancudo", 1: "volador", 2: "soldado", 4: "jefe"})[k])
    if cara == "a" and n == 19:
        out.append("fin1")
    if cara == "b":
        if any(z == 6 for _y, _x, z, _r, _v, _k, _c in p.lista(n)):
            out.append("agua")
        out += [t for k, t in ((3, "rayos"), (4, "power"), (10, "roca"), (11, "pinchos")) if k in clases]
    return out


def fuente(n):
    from PIL import ImageFont
    return ImageFont.truetype(FUENTE, n)


class Lienzo:
    def __init__(self, cols, filas, titulo, idioma, hueco=0):
        from PIL import Image, ImageDraw
        self.h, self.i = hueco, idioma
        self.x0, self.y0 = 40, 40
        self.im = Image.new("RGB", (cols * AN + 2 * self.x0, filas * (AL + ROT + hueco) + self.y0 + 16), (24, 24, 32))
        self.d = ImageDraw.Draw(self.im)
        self.d.text((self.x0, 8), TXT[titulo][idioma], font=fuente(20), fill=BLANCO)

    def esquina(self, c, f):
        return self.x0 + c * AN, self.y0 + f * (AL + ROT + self.h) + ROT

    def pantalla(self, cara, n, c, f):
        from PIL import Image
        x, y = self.esquina(c, f)
        self.im.paste(Image.fromarray(PAL[puntos(llena(cara, n))]), (x, y))
        self.d.line([(x, y), (x, y + AL)], fill=(90, 90, 110))
        self.d.text((x + 3, y - ROT + 1), str(n), font=fuente(14), fill=AMARILLO)
        lin, k = [""], [TXT[t][self.i] for t in que_hay(cara, n)]
        for j, t in enumerate(k):                              # en dos renglones si no caben en uno
            s = t + (", " if j < len(k) - 1 else "")
            if len(lin[-1]) + len(s) > 33 and len(lin) < 2:
                lin.append("")
            lin[-1] += s
        for j, t in enumerate(lin):
            self.d.text((x + 24, y - ROT + 2 + 13 * j), t, font=fuente(11), fill=BLANCO)

    def flecha(self, x0, y0, x1, y1, color=VERDE, puntas=(1,)):
        self.d.line([(x0, y0), (x1, y1)], fill=color, width=3)
        import math
        for q in puntas:
            (ax, ay), (bx, by) = ((x0, y0), (x1, y1)) if q else ((x1, y1), (x0, y0))
            a = math.atan2(by - ay, bx - ax)
            self.d.polygon([(bx, by)] + [(bx - 10 * math.cos(a + s), by - 10 * math.sin(a + s)) for s in (0.5, -0.5)], fill=color)

    def guarda(self, c, nombre, reduce):
        from PIL import Image
        self.im.save(os.path.join(c, nombre + ("_en" if self.i else "") + ".png"), optimize=True)
        p = self.im.resize((self.im.width // reduce, self.im.height // reduce), Image.BOX)
        p.save(os.path.join(c, nombre + ("_en" if self.i else "") + "_peq.png"), optimize=True)


def parte1(c, i):
    L = Lienzo(5, 4, "t1", i, 8)
    for n in range(20):
        L.pantalla("a", n, n % 5, n // 5)
    for f in range(4):
        y = L.esquina(0, f)[1] + AL // 2
        if f < 3:
            x = L.esquina(5, f)[0]
            L.flecha(x + 4, y, x + 32, y)
            L.d.text((x + 6, y + 8), str(5 * f + 5), font=fuente(14), fill=AMARILLO)
        if f:
            L.flecha(4, y, 34, y)
            L.d.text((6, y + 8), str(5 * f - 1), font=fuente(14), fill=AMARILLO)
    L.guarda(c, "mapa_parte1", 2)


# la segunda parte: las que se pasan andando van seguidas, y cada fila, encima o debajo segun sus ascensores
SITIO = {**{n: (n, 2) for n in range(9)}, **{n: (n - 4, 1) for n in range(9, 13)}, **{n: (n - 8, 0) for n in range(13, 17)},
         **{n: (n - 12, 3) for n in range(17, 21)}, 21: (7, 4), 22: (8, 4)}


def parte2(c, i):
    L = Lienzo(9, 5, "t2", i, 34)
    for n, (x, f) in SITIO.items():
        L.pantalla("b", n, x, f)
    p = F.parte("b")
    for n in SITIO:
        for k, b in p.objetos_de(n):
            m = b[12] if k == 2 else 0
            if k == 2 and SITIO[m][1] > SITIO[n][1]:           # cada pareja una vez, desde la de arriba
                x = L.esquina(*SITIO[n])[0] + 4 * (b[2] + 4) + 4
                L.flecha(x, L.esquina(*SITIO[n])[1] + AL + 2, x, L.esquina(*SITIO[m])[1] - ROT - 2, puntas=(0, 1))
    x, y = L.esquina(*SITIO[4])                                # el agua de la 4 (y la de la 1 y la 2), con el traje, a la 21
    x1, y1 = L.esquina(*SITIO[21])
    d, azul = L.d, (101, 219, 239)
    d.line([(x + 80, y + AL + 2), (x + 80, y1 + AL // 2)], fill=azul, width=3)
    L.flecha(x + 80, y1 + AL // 2, x1 - 4, y1 + AL // 2, azul)
    d.text((x + 92, y1 + AL // 2 + 8), TXT["cae"][i], font=fuente(12), fill=azul)
    L.guarda(c, "mapa_parte2", 2)


def main(c):
    os.makedirs(c, exist_ok=True)
    for i in (0, 1):
        parte1(c, i)
        parte2(c, i)
    print("mapas en", c)


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "work/web/imagenes")
