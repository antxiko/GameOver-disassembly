#!/usr/bin/env python3
"""Las pantallas de Game Over dibujadas desde la cinta, con las mismas cuentas que el juego (cada funcion dice de donde salen).

Ventana es el bufer: 30 columnas x 112 lineas de puntos y 32 x 14 atributos al estilo del Spectrum. Pantalla son los 6144 bytes de patrones y
los 6144 de colores de la VRAM, con el marco, el marcador y la ventana.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402

AN, AL = 30, 112


def firma(b):
    return b - 256 if b > 127 else b


class Ventana:
    def __init__(self, cara):
        self.p = F.parte(cara)
        self.pat = bytearray(AN * AL)                          # 0xE4A0
        self.at = bytearray(32 * 14)                           # 0xF1C0
        self.marco = 7                                         # el atributo con el que se quedan las columnas de los lados

    # -------------------------------------------------------- un dibujo
    def pinta(self, y, x, a, color):
        """A 0xB35C, B 0xB387."""
        y, x = y & 255, x & 255
        d = F.Dibujo(self.p.m, a)
        # que columnas se ven (A 0xB382-0xB424)
        col, medio, n = x >> 1, x & 1, d.cols + (x & 1)
        if x & 0x80:
            col -= 128
        salta = 0
        if col < 0 or col >= AN:
            n2 = firma(col + n & 255)
            if n2 <= 0 or n2 >= n:
                n = 0
            else:
                salta, n, col = n - n2, n2, 0
        elif col + n >= AN:
            n = AN - col
        # que lineas (A 0xB3A9)
        lin, h = y, d.alto
        if lin >= AL:
            h2 = lin + h & 255
            if h2 & 0x80 or h2 >= h:
                return
            h, lin = h2, 0
        if lin + h >= AL:
            h = AL - lin
        if n <= 0 or h <= 0:
            return
        self._colores(y, lin, h, col, n, color)
        for i in range(h):
            g, k = d.lineas[i + d.alto - h if y >= AL else i]
            if medio:                                          # A 0xB541: medio caracter a la derecha
                ng, nk = len(g) * 8 + 8, len(k) * 8 + 8
                g = (int.from_bytes(g, "big") << 4).to_bytes(ng // 8, "big")
                k = (0xF << nk - 4 | int.from_bytes(k, "big") << 4 | 0xF).to_bytes(nk // 8, "big")
            q = (lin + i) * AN + col
            for j in range(n):
                self.pat[q + j] = self.pat[q + j] & k[salta + j] | g[salta + j]

    def _colores(self, y, lin, h, col, n, color):
        """A 0xB47B: cambia la tinta y los bits 6 y 7, respeta el papel y no toca los 0x40."""
        filas = h >> 3
        filas = filas + (1 if y & 7 else 0) if filas else 1
        for f in range(filas):
            for c in range(n):
                q = 32 * (lin // 8 + f) + 1 + col + c
                if q < len(self.at) and self.at[q] != 0x40:
                    self.at[q] = self.at[q] & 0x38 | color & 0xC7

    def colorea(self, fila, col, tabla):
        """A 0xAF06, B 0xAF2D: un atributo por caracter, sin mirar lo que habia."""
        for i, t in enumerate(tabla):
            for j, v in enumerate(t):
                q = 32 * (fila + i) + (col + j & 255)
                if q < len(self.at):
                    self.at[q] = v

    # ------------------------------------------------------ una pantalla
    def monta(self, n):
        """A 0x6ADC, B 0x6B14. Deja tambien self.choques, la tabla con la que se choca."""
        p = self.p
        self.pat, self.at, self.choques = bytearray(AN * AL), bytearray([7]) * (32 * 14), []
        for y, x, z, rep, veces, clase, c in p.lista(n):
            a = p.dir_pieza(z)
            d = F.Dibujo(p.m, a)
            self._pieza(y, x, a, c)
            y0, x0, alto, ancho = y, x, d.alto, d.ancho        # la ficha de choque: la de la primera copia, tan larga como todas
            for _ in range(max(1, veces - 1) if rep else 0):   # el FOR da una vuelta de menos: `veces` copias en total
                d = F.Dibujo(p.m, a)
                if rep < 254:
                    x = x + d.ancho & 255
                else:
                    y = y + d.alto & 255
                if rep in (253, 255):                          # y la que sigue es el dibujo siguiente
                    a = d.fin
                self._pieza(y, x, a, c)
                if rep in (252, 253):
                    ancho = veces * d.ancho & 255
                elif rep == 254:
                    alto = veces * d.alto & 255
            if clase:
                if p.cara == "b" and clase == 9:               # B 0x6CAE: la mina
                    y0, x0, alto, ancho = y0 + 3, x0 + 1, 5, 2
                self.choques.append((clase, y0, x0, alto, ancho))
        if p.cara == "b":
            for f in range(14):
                self.at[32 * f] = self.at[32 * f + 31] = 13
            self.choques.append((1, 104, 248, 8, 8))           # B 0x6C1F
        self.at_fondo, self.pat_fondo = bytes(self.at), bytes(self.pat)
        return self

    def _pieza(self, y, x, a, c):
        self.pinta(y, x, a, c)
        if c > 120:                                            # A 0x6CBA
            self.colorea(y // 8, x // 2 + 1, self.p.tabla_color(c))

    # -------------------------------------------------------- a puntos
    def indices(self):
        """240 x 112 puntos en los quince colores del MSX."""
        return [b for y in range(AL) for b in self.linea(y)]

    def color(self, fila, col):
        """El byte de color de un caracter de la ventana. A 0xCB70: 0x80 y mas, el del fondo."""
        v = self.at[32 * fila + col + 1]
        if v >= 0x80:
            v = self.at_fondo[32 * fila + col + 1]
        return self.p.color(v)

    def linea(self, y):
        out = []
        for c in range(AN):
            g, k = self.pat[y * AN + c], self.color(y // 8, c)
            out += [(k >> 4 if g >> 7 - i & 1 else k & 15) for i in range(8)]
        return out


class Pantalla:
    """La VRAM entera de SCREEN 2, pintada como el juego."""

    def __init__(self, cara):
        self.p = F.parte(cara)
        self.pat, self.col = bytearray(6144), bytearray([0xE1]) * 6144

    def caracter(self, fila, col, puntos, color):
        q = 256 * fila + 8 * col
        self.pat[q:q + 8] = puntos
        self.col[q:q + 8] = bytes([color]) * 8

    def letra(self, fila, col, c, color):
        a = self.p.letra + 8 * (ord(c) - 32)
        self.caracter(fila, col, self.p.m[a:a + 8], color)

    def texto(self, fila, col, t, color):
        for i, c in enumerate(t):
            self.letra(fila, col + i, c, color)

    def rotulo(self, fila, col, a, filas, cols, color):
        """0xD24C: puntos linea a linea, sin mascara."""
        for f in range(filas):
            for c in range(cols):
                self.caracter(fila + f, col + c, bytes(self.p.m[a + (8 * f + i) * cols + c] for i in range(8)), color)

    def marco(self):
        """A 0x4299-0x4307, B 0x4270-0x42EA: el caracter ! de la letra, arriba y a los lados."""
        for c in range(32):
            self.letra(0, c, "!", 0x74)
        for f in range(1, 15):
            self.letra(f, 0, "!", 0x74)
            self.letra(f, 31, "!", 0x74)

    def marcador(self, puntos=0, vidas=3, granadas=None, energia=32):
        p = self.p
        for i in range(224):
            self.letra(15 + i // 32, i % 32, chr(p.m[p.marcador + i]), p.color(p.m[p.marcador + 224 + i]))
        if p.cara == "a":
            self.texto(19, 3, "0", 0x81)
            self.texto(19, 4, str(vidas - 1), 0x81)
        else:
            self.texto(19, 2, "00" + str(vidas - 1), 0x81)
        self.texto(19, 16, "%02d" % (granadas if granadas is not None else 10 if p.cara == "a" else 25), 0x81)
        self.texto(17, 7, "%05d0" % puntos, 0x81)
        for f in range(17, 21):
            self.letra(f, 22, "#", 0x81)
        for i in range(32 - energia):                          # A 0x61C7: VPOKE 0 en la direccion siguiente de la barra
            self.pat[p.w(p.barra + 2 * i)] = 0

    def ventana(self, v):
        """A 0xCB0E, B 0xCF19: la ventana, en la fila 1 y la columna 1."""
        for f in range(14):
            for c in range(30):
                self.caracter(1 + f, 1 + c, bytes(v.pat[(8 * f + i) * AN + c] for i in range(8)), v.color(f, c))

    def indices(self):
        out = []
        for y in range(192):
            for c in range(32):
                q = 256 * (y // 8) + 8 * c + y % 8
                g, k = self.pat[q], self.col[q]
                out += [(k >> 4 if g >> 7 - i & 1 else k & 15) for i in range(8)]
        return out


def menu(cara, flecha=10):
    """A 0x5E1F, B 0x59F8."""
    s = Pantalla(cara)
    d, x = (0, 10) if cara == "a" else (2, 11)
    for f, t in ((10, "1 TECLADO"), (12, "2 JOYSTICK"), (14, "3 JUGAR")) + (((16, "4 CLAVE DE ACCESO"),) if cara == "b" else ()):
        s.texto(f, x, t, 0x71)
    s.texto(23, 2, "COPYRIGHT DINAMIC SOFT 1988", 0x20)
    s.rotulo(0, x + 1, 0xDFEC + d, 2, 7, 0xA1)
    s.rotulo(2, 2, 0xE05E + d, 2, 28, 0xF0)
    s.rotulo(4, 2, 0xE21E + d, 2, 28, 0x71)
    s.rotulo(7, 10, 0xE3E0 + d, 2, 12, 0x81)
    if flecha:
        s.texto(flecha, x + 1, "$", 0x81)
    return s


def partida(cara, n, **mas):
    """Una pantalla del juego con el marco y el marcador, recien montada."""
    s = Pantalla(cara)
    s.marco()
    s.marcador(**mas)
    s.ventana(Ventana(cara).monta(n))
    return s
