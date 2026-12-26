#!/usr/bin/env python3
"""Las imagenes fijas, dibujadas desde la cinta con tools/pintor.py y tools/formatos.py: el menu, el marcador, las pantallas de las dos partes
con lo que hay en ellas, y cada personaje, arma, premio y explosion con sus colores del juego.

La pantalla de carga se descifra (carga()), pero no se publica: enseña un pecho desnudo. De ella solo sale la firma.

Uso: imagenes.py carpeta
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import numpy as np  # noqa: E402
import formatos as F  # noqa: E402
import pintor as P  # noqa: E402
from modulos import W  # noqa: E402
from pantalla import a_imagen  # noqa: E402

SOLO_TINTA = 0x100                                             # colores que no son un atributo del juego: indice MSX directo


# ------------------------------------------------------------ sueltos
def suelto(cara, a, atributo, medio=0):
    """Un dibujo: (indices de color, donde tapa). La tinta, la del atributo; lo tapado sin tinta, negro, que es el papel de casi todo."""
    p = F.parte(cara)
    d = F.Dibujo(p.m, a)
    g = np.unpackbits(np.frombuffer(b"".join(x for x, _k in d.lineas), np.uint8)).reshape(d.alto, d.cols * 8).astype(bool)
    k = np.unpackbits(np.frombuffer(b"".join(y for _g, y in d.lineas), np.uint8)).reshape(d.alto, d.cols * 8).astype(bool)
    t = atributo - SOLO_TINTA if atributo >= SOLO_TINTA else p.color(atributo) >> 4
    return np.where(g, t, 1).astype(np.uint8), g | ~k


def junta(partes, alto=None, ancho=None):
    """Varios sueltos en un lienzo negro: [(suelto, x, y)]."""
    al = alto or max(y + s[0].shape[0] for s, _x, y in partes)
    an = ancho or max(x + s[0].shape[1] for s, x, _y in partes)
    L = np.ones((al, an), np.uint8)
    for (im, tapa), x, y in partes:
        y1, x1 = min(al, y + im.shape[0]), min(an, x + im.shape[1])
        y0, x0 = max(0, y), max(0, x)
        np.copyto(L[y0:y1, x0:x1], im[y0 - y:y1 - y, x0 - x:x1 - x], where=tapa[y0 - y:y1 - y, x0 - x:x1 - x])
    return L


def fila(ims, hueco=8):
    """Imagenes en fila, apoyadas en el mismo suelo."""
    ims = [i if isinstance(i, np.ndarray) else junta([(i, 0, 0)]) for i in ims]
    al = max(i.shape[0] for i in ims)
    L = np.ones((al + 2 * hueco, sum(i.shape[1] + hueco for i in ims) + hueco), np.uint8)
    x = hueco
    for i in ims:
        L[hueco + al - i.shape[0]:hueco + al, x:x + i.shape[1]] = i
        x += i.shape[1] + hueco
    return L


def pila(ls):
    an = max(x.shape[1] for x in ls)
    return np.vstack([np.pad(x, ((0, 0), (0, an - x.shape[1])), constant_values=1) for x in ls])


def seguidos(cara, a, n, atributo):
    out = []
    for _ in range(n):
        out.append(suelto(cara, a, atributo))
        a = F.Dibujo(F.parte(cara).m, a).fin
    return out


def coloreado(cara, a, tabla):
    """Un dibujo que empieza en un caracter justo, con un atributo por caracter (los que no caben se quedan con el ultimo)."""
    p = F.parte(cara)
    im, tapa = suelto(cara, a, 7)
    out = im.copy()
    for f in range(im.shape[0] // 8):
        for c in range(im.shape[1] // 8):
            t = tabla[min(f, len(tabla) - 1)]
            v = p.color(t[min(c, len(t) - 1)])
            z = im[8 * f:8 * f + 8, 8 * c:8 * c + 8]
            out[8 * f:8 * f + 8, 8 * c:8 * c + 8] = np.where(z != 1, v >> 4, v & 15)
    return out, np.ones_like(tapa)


# ------------------------------------------- los personajes, de una pieza
def bestia(cabeza=0):
    """A 0x65D7: la cabeza y, 24 lineas mas abajo, las patas."""
    return junta([(suelto("a", (0x9B52, 0x9C74)[cabeza], 4), 0, 0), (suelto("a", 0x9D96, 4), 0, 24)])


def jefe(alas=1, cuerpo=1, boca=False, fuego=0):
    """B 0x6023-0x604F: alas (0x650D), cuerpo (0x648F), cabeza (0x63FA) o, sin cuerpo, el fuego (0x6442). Colores: 7, y 6 el fuego."""
    q, y0, x0 = 0x9CF5, 16, 8                                  # la Y y la X del jefe en el lienzo, con hueco para las alas (X en medios caracteres)
    s = []
    if alas:
        s.append((suelto("b", q + 194 * alas - 194, 7), 4 * (x0 - 4), y0 - 11))
        s.append((suelto("b", q + 450 * alas - 62, 7), 4 * (x0 + 4), y0 - 13))
    if cuerpo:
        s.append((suelto("b", q + 386 * cuerpo + 1006, 7), 4 * x0, y0 + 15))
    s.append((suelto("b", q + 1159 + (67 if boca else 1), 7), 4 * x0, y0 + 1))
    if not cuerpo:
        s.append((suelto("b", q + 34 * fuego + 1324, 6), 4 * (x0 + 2), y0 + 18))
    L = junta(s, 84, 104)
    y, x = np.where(L != 1)
    return L[y.min():y.max() + 1, x.min():x.max() + 1]


def premio(k):
    """A 0x4EC8: las piezas 36 a 39, en blanco (0x67FC)."""
    p = F.parte("a")
    return suelto("a", p.dir_pieza(36 + k), 7)


DIBUJOS = {
    # la primera parte
    "p1_protagonista": lambda: pila([fila(seguidos("a", 0x6E5E, 4, 7)), fila(seguidos("a", 0x70A6, 4, 7)), fila(seguidos("a", 0x72EE, 2, 7))]),
    "p1_disparos": lambda: fila(seguidos("a", 0x7412, 2, 7), 6),
    "p1_granada": lambda: fila([suelto("a", 0x7448, 5)]),
    "p1_bala_y_tiro": lambda: fila([suelto("a", 0x7436, 6), suelto("a", 0x745A, 7)], 6),
    "p1_explosiones": lambda: fila(seguidos("a", 0x746C, 4, 7)),
    "p1_escudo": lambda: fila(seguidos("a", 0xA644, 2, 7)),
    "p1_volador": lambda: fila(seguidos("a", 0x906A, 6, 5)),
    "p1_aleton": lambda: fila(seguidos("a", 0x93D6, 8, 5)),
    "p1_mono": lambda: fila(seguidos("a", 0x9A2E, 2, 4) + seguidos("a", 0x97E6, 4, 4)),
    "p1_bestia": lambda: fila([bestia(0), bestia(1)]),
    "p1_robot": lambda: fila(seguidos("a", 0x9FD8, 4, 5)),
    "p1_plataforma": lambda: fila([suelto("a", 0xA602, 7)]),
    "p1_canon": lambda: fila([suelto("a", 0xA748, 1)]),
    "p1_bidon": lambda: fila([coloreado("a", 0xC4B0, F.parte("a").tabla_color(0x8A))]),
    "p1_premios": lambda: fila([premio(k) for k in range(4)]),
    "p1_energia": lambda: fila(seguidos("a", 0xCA86, 4, 2)),
    # la segunda
    "p2_protagonista": lambda: pila([fila(seguidos("b", 0xB5A1, 4, 7)), fila(seguidos("b", 0xB7E9, 4, 7)), fila(seguidos("b", 0xBA31, 2, 7))]),
    "p2_disparo_y_media_luna": lambda: fila(seguidos("b", 0xBB55, 3, 6)),
    "p2_bala_y_tiros": lambda: fila([suelto("b", 0xBBCB, 2), suelto("b", 0xBBDD, 5), suelto("b", 0xBBEF, 5)]),
    "p2_explosiones": lambda: fila(seguidos("b", 0xBC31, 6, 7)),
    "p2_zancudo": lambda: fila(seguidos("b", 0x90BF, 3, 4)),
    "p2_volador": lambda: fila(seguidos("b", 0x9395, 4, 4)),
    "p2_soldado": lambda: fila(seguidos("b", 0x969D, 6, 7)),
    "p2_ascensor": lambda: fila([suelto("b", 0x9C71, 7)]),
    "p2_canon": lambda: fila([suelto("b", 0x9CC3, 7)]),
    "p2_premio_medias_lunas": lambda: fila([suelto("b", 0xA6EB, 7)]),
    "p2_traje": lambda: fila([suelto("b", 0xA74D, 7)] + seguidos("b", 0xA78F, 2, 7)),
    "p2_rayos": lambda: fila(seguidos("b", 0x9B6D, 2, 7)),
    "p2_estatua": lambda: fila([coloreado("b", F.parte("b").dir_pieza(32), F.parte("b").tabla_color(0x86))]),
    "p2_mina": lambda: fila([suelto("b", F.parte("b").dir_pieza(28), 2)]),
    "p2_power": lambda: fila([coloreado("b", F.parte("b").dir_pieza(31), F.parte("b").tabla_color(0x87))]),
    "p2_jefe": lambda: pila([fila([jefe(1, 1), jefe(2, 2, True)]), fila([jefe(0, 1), jefe(0, 3, True)]), fila([jefe(0, 0), jefe(0, 0, True, 1)])]),
}


# ------------------------------------------------- las pantallas llenas
def dentro(x):
    """Los que salen por un borde se dibujan pegados a el, por dentro, para que se vean."""
    return 54 if 54 < x < 128 else 0 if x >= 128 else x


def llena(cara, n):
    """La pantalla con sus objetos y los enemigos que salen siempre del mismo sitio."""
    v = P.Ventana(cara).monta(n)
    p = v.p
    for k, b in p.objetos_de(n):
        y, x = b[1], b[2]
        if cara == "a":
            if k == 2:
                v.pinta(y, x, b[5] | b[6] << 8, 7)             # 0x67FC
                v.colorea(y // 8, (x + 2) // 2, p.tabla_color(0x8A))
            elif k == 3:
                v.pinta(y, x, 0xA748, 1)                       # 0x6867
            else:
                for q in (b[:14], b[14:]):
                    v.pinta(q[4], q[5], 0xA602, 0x80)          # 0x6721
        elif k == 2:
            alto = max((q for q in b[8:12] if q < 112), default=104)
            v.pinta(alto, x, 0x9C71, 0x80)                     # 0x6691, parado en su tope mas bajo de los que se ven
            v.pinta(alto - 32 & 255, x + 1, 0xC871, 0x80)
        elif k == 5:
            v.pinta(y, x, 0x9CC3, 0x80)                        # 0x6843
        else:
            v.pinta(y, x, 0xA6EB + 98 * (k - 6), 7)            # 0x6884
    for _f, k, y, x in p.saca(n):
        if y is None:
            continue
        if cara == "a":
            if k == 4:
                v.pinta(y, x, 0x9B52, 4)
                v.pinta(y + 24, x, 0x9D96, 4)
            elif k == 5:
                pass
            else:
                v.pinta(y, x, 0x97E6, 4)                       # ya brotado
        elif k == 4:
            y, x = 24, 36
            for a, dy, dx, c in ((0x9CF5, -11, -4, 7), (0x9E79, -13, 4, 7), (0xA265, 15, 0, 7), (0xA17D, 1, 0, 7)):
                v.pinta(y + dy, x + dx, a, c)
        else:
            izq = x < 128 and x > 57 or 20 < x < 58            # los del borde derecho y los que nacen en medio miran a la izquierda
            a = {0: 0x90BF, 1: 0x9519 if izq else 0x9395, 2: 0x98E3 if izq else 0x969D}[k]
            v.pinta(y, dentro(x), a, 7 if k == 2 else 4)
    if cara == "a" and n == 18:                                # 0x5552: los tres robots, en fila
        for x, a in ((8, 0x9FD8), (26, 0xA15A), (44, 0xA2DC)):
            v.pinta(56, x, a, 5)
    return v


def puntos(v):
    return np.array(v.indices(), np.uint8).reshape(112, 240)


# ------------------------------------------------------ la de carga
def carga():
    """La pantalla de carga (0x9ECD): puntos y atributos en el orden de un Spectrum."""
    with open(os.path.join(W, "pantalla.raw"), "rb") as f:
        d = f.read()
    q = lambda a: d[a - 0x9E98]  # noqa: E731
    out = np.zeros((192, 256), np.uint8)
    for y in range(192):
        for c in range(32):
            g = q(0xA000 + ((y & 0xC0) << 5) + ((y & 7) << 8) + ((y & 0x38) << 2) + c)
            k = q(0x9F80 + (q(0xB800 + 32 * (y >> 3) + c) & 0x7F))
            for i in range(8):
                out[y, 8 * c + i] = k >> 4 if g >> 7 - i & 1 else k & 15
    return out


def guarda(im, ruta, escala):
    a_imagen(im, escala).save(ruta, optimize=True)


def main(c):
    os.makedirs(c, exist_ok=True)
    for cara, q in (("a", "p1"), ("b", "p2")):
        guarda(np.array(P.menu(cara).indices(), np.uint8).reshape(192, 256), os.path.join(c, q + "_menu.png"), 2)
        s = P.Pantalla(cara)
        s.marco()
        s.marcador()
        guarda(np.array(s.indices(), np.uint8).reshape(192, 256)[120:176], os.path.join(c, q + "_marcador.png"), 2)
        for n in range(F.parte(cara).pantallas):
            guarda(puntos(llena(cara, n)), os.path.join(c, "%s_pantalla_%02d.png" % (q, n)), 2)
        p = F.parte(cara)
        ims = [coloreado(cara, p.dir_pieza(z), [bytes([7])]) for z in range(p.n_dibujos)]
        guarda(pila([fila(ims[i:i + 8]) for i in range(0, len(ims), 8)]), os.path.join(c, q + "_piezas.png"), 2)
        L = np.ones((4 * 12, 16 * 10), np.uint8)
        for i in range(59):
            g = np.unpackbits(np.frombuffer(p.m[p.letra + 8 * i:p.letra + 8 * i + 8], np.uint8)).reshape(8, 8)
            L[12 * (i // 16) + 2:12 * (i // 16) + 10, 10 * (i % 16) + 1:10 * (i % 16) + 9] = np.where(g, 15, 1)
        guarda(L, os.path.join(c, q + "_letra.png"), 3)
    for n, f in DIBUJOS.items():
        guarda(f(), os.path.join(c, n + ".png"), 3)
    guarda(carga()[174:184, 4:56], os.path.join(c, "firma_snatcho.png"), 6)
    print(len(os.listdir(c)), "imagenes en", c)


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "work/web/imagenes")
