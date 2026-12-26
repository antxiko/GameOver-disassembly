#!/usr/bin/env python3
"""Los datos de Game Over leidos de la cinta: dibujos, pantallas, enemigos, objetos y sonidos. Sin numpy ni PIL.

Direcciones de cada parte en la memoria del juego, las del listado.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from modulos import memoria  # noqa: E402

SITIOS = {
    "a": dict(pantallas=20, piezas=0x7574, indice=0xAB3D, colores=0xA7B2, donde_colores=0xA78A, dibujos=0xB5A4, donde_dibujos=0x7F9C, n_dibujos=41,
              tablas=0xA97F, donde_tablas=0xA974, n_tablas=11, msx=0xB074, letra=0xABEF, marcador=0xCC7E, entradas=0xCC58, n_entradas=19,
              objetos=0x7E9D, donde_objetos=0x7D76, enemigos=0xAA3F, donde_enemigos=0x7D8A, teclas=0xABE5, nombres=0xABAD, barra=0xB0F4),
    "b": dict(pantallas=23, piezas=0x71C6, indice=0x7C08, colores=0xA8D4, donde_colores=0xA8A2, dibujos=0xBDBD, donde_dibujos=0x7F9C, n_dibujos=39,
              tablas=0x7F04, donde_tablas=0xA893, n_tablas=13, msx=0xB09C, letra=0xAA77, marcador=0x7A0E, entradas=0xD034, n_entradas=23,
              objetos=0x7CAC, donde_objetos=0x7C8E, enemigos=0x7E14, donde_enemigos=0x7DFB, teclas=0xAECF, nombres=0x7BD0, barra=0xB11C),
}
# Los efectos de sonido que el programa pide: direccion -> (nombre, para que, [(voz, ritmo)...] tal como los pide). El ritmo se cambia en
# 0xCE47 (A) o 0x6F61 (B) y vale para las tres voces.
EFECTOS = {
    "a": [(0xCF6B, "coger", "coger algo; tambien elegir una tecla en el menu", 0, 1), (0xCF9D, "disparo", "el disparo sencillo", 0, 0),
          (0xCFC5, "disparo_doble", "el disparo doble", 0, 0), (0xCFF7, "explosion", "un enemigo que muere o una bala que da", 1, 0),
          (0xD02E, "bestia_cae", "la bestia cae al suelo", 1, 5), (0xD03F, "dispara_enemigo", "dispara un enemigo", 2, 1),
          (0xD03F, "tiro_apuntado", "un tiro apuntado: canon, bestia o robot", 2, 0), (0xD07B, "granada", "la granada con el disparo sencillo", 1, 2),
          (0xD07B, "granada_doble", "la granada con el disparo doble", 1, 4), (0xD07B, "bomba", "la bomba de un bidon", 1, 1)],
    "b": [(0x7135, "disparo", "el disparo", 0, 0), (0x70C7, "media_luna", "lanzar la media luna", 0, 0), (0x70C7, "elegir_tecla", "elegir una tecla en el menu", 0, 1),
          (0x718F, "explosion", "un enemigo que muere o una bala que da", 1, 0), (0x718F, "muerte", "perder una vida", 1, 6),
          (0x7117, "mina", "pisar una mina", 0, 1), (0x70B3, "pasos", "los pasos del zancudo", 2, 1), (0x70B3, "pasos_caida", "el zancudo echa a caer", 2, 3),
          (0x7171, "dispara_enemigo", "dispara un enemigo", 2, 1), (0x7171, "tiro_canon", "el tiro del canon", 2, 0),
          (0x7171, "energia", "coger la energia", 2, 3), (0x715D, "tiro_jefe", "dispara el ultimo enemigo", 1, 0),
          (0x7081, "traje", "coger el traje", 0, 2), (0x7081, "estatua", "un disparo en la estatua de la pantalla 12", 0, 0),
          (0x7081, "rayos", "la estatua de la pantalla 12 da los rayos", 0, 3), (0x7081, "final", "cae el ultimo enemigo", 2, 3)],
}


class Dibujo:
    """Alto en lineas, ancho en medios caracteres y, por linea, ancho/2 bytes de dibujo y ancho/2 de mascara (un 1, se ve el fondo)."""

    def __init__(self, m, a):
        self.a, self.alto, self.ancho = a, m[a], m[a + 1]
        self.cols = self.ancho // 2
        n = self.ancho
        self.lineas = [(bytes(m[a + 2 + n * i:a + 2 + n * i + self.cols]), bytes(m[a + 2 + n * i + self.cols:a + 2 + n * (i + 1)])) for i in range(self.alto)]
        self.fin = a + 2 + self.alto * n


class Parte:
    def __init__(self, cara):
        self.cara = cara
        self.m = bytes(memoria(cara)[0])
        self.__dict__.update(SITIOS[cara])

    def w(self, a):
        return self.m[a] | self.m[a + 1] << 8

    def dir_pieza(self, z):
        return self.dibujos + self.w(self.donde_dibujos + 2 * z) & 0xFFFF

    def lista(self, n):
        """Las piezas de una pantalla: (Y, X, dibujo, como se repite, veces, clase, color)."""
        p = self.piezas + self.w(self.indice + 3 * n)
        fin, q, out = p + self.m[self.indice + 3 * n + 2], self.colores + self.w(self.donde_colores + 2 * n), []
        while p < fin:
            y, x, z, k = self.m[p:p + 4]
            rep, veces = 0, 0
            if k >= 252:
                rep, veces, k = k, self.m[p + 4], self.m[p + 5]
                p += 2
            out.append((y, x, z // 2, rep, veces, k, self.m[q]))
            p, q = p + 4, q + 1
        assert p == fin
        return out

    def tabla_color(self, c):
        a = self.tablas + self.m[self.donde_tablas + c - 0x80]
        h, w = self.m[a], self.m[a + 1]
        return [bytes(self.m[a + 2 + w * i:a + 2 + w * (i + 1)]) for i in range(h)]

    def saca(self, n):
        """Los enemigos que pueden salir en una pantalla: (lo facil que es, clase, Y, X); en la primera parte, las clases 0 y 1 no llevan sitio."""
        a, out = self.enemigos + self.m[self.donde_enemigos + n], []
        while self.m[a] != 0xFF:
            f, k = self.m[a], self.m[a + 1]
            if self.cara == "a" and k < 2:
                out.append((f, k, None, None))
                a += 2
            else:
                out.append((f, k, self.m[a + 2], self.m[a + 3]))
                a += 4
        return out

    def objetos_de(self, n):
        """Los objetos de una pantalla: (clase, sus bytes)."""
        a, out = self.objetos + self.m[self.donde_objetos + n], []
        largo = {1: 14, 2: 9, 3: 4} if self.cara == "a" else {2: 16, 5: 5, 6: 5, 7: 5}
        while self.m[a] != 0xFF:
            k = self.m[a]
            # detras de unas plataformas van dos fichas; el programa las lee de nueve en nueve bytes y acaba en el 0xFF del final
            n_ = 28 if self.cara == "a" and k == 1 else largo[k]
            out.append((k, bytes(self.m[a:a + n_])))
            a += n_
            if self.cara == "b":
                break
        return out

    def entrada(self, n):
        return self.m[self.entradas + 2 * n], self.m[self.entradas + 2 * n + 1]

    def color(self, atributo):
        """Un atributo al estilo del Spectrum en un byte de color del MSX."""
        return self.m[self.msx + (atributo & 0x7F)]

    def efecto(self, a):
        """[(volumen, periodo, con ruido)] de un efecto."""
        out = []
        while self.m[a] != 0xFF:
            b, c = self.m[a], self.m[a + 1]
            out.append((b >> 4, (b & 3) << 8 | c, bool(b & 4)))
            a += 2
        return out

    def fin_efecto(self, a):
        while self.m[a] != 0xFF:
            a += 2
        return a + 1


_P = {}


def parte(cara):
    if cara not in _P:
        _P[cara] = Parte(cara)
    return _P[cara]


if __name__ == "__main__":
    for c in "ab":
        p = parte(c)
        for n in range(p.pantallas):
            print(c, n, len(p.lista(n)), "piezas", p.saca(n), [(k, b.hex()) for k, b in p.objetos_de(n)])
