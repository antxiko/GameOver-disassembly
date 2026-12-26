#!/usr/bin/env python3
"""Jugar a Game Over con las teclas, una vuelta del juego cada vez. Lo usan ruta.py, escenas.py, coteja.py y los tests.

Las direcciones son las del listado. Las teclas son las que trae la cinta (0xABE5 en la primera parte, 0xAECF en la segunda): Q subir o
saltar, A bajar o agacharse, O izquierda, P derecha, espacio disparar, GRAPH granada, H pausa y ESC abortar.
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
from maquina import CUADRO, HZ, TECLA, Maquina  # noqa: E402,F401

DE = {"D": "p", "I": "o", "S": "q", "B": "a", "F": "espacio", "G": "graph"}   # derecha, izquierda, saltar, bajar, fuego, granada
MENU = {"a": 0x5F4C, "b": 0x5B4B}
BUCLE = {"a": 0x4438, "b": 0x43CD}
ESPERA = 0xD7C7                                                # espera a que se suelte todo y se pulse una tecla
VUELCA = {"a": 0xCB0E, "b": 0xCF19}
FIN_VUELCA = {"a": (0x5DE9, 0x5DF8), "b": (0x59EB,)}           # los ret de despues del volcado


def variables(cara):
    v = {}
    for f in ("comun", cara):
        with open(os.path.join(RAIZ, "src", "variables_%s.txt" % f), encoding="utf-8") as h:
            for ln in h:
                if ln[:2] == "0x":
                    a, n = ln.split()[:2]
                    v[n] = int(a, 16)
    return v


V = {c: variables(c) for c in "ab"}
_FOTO = {}


class Juego(Maquina):
    def __init__(self, cara, donde="menu"):
        super().__init__()
        self.cara, self.v = cara, V[cara]
        if cara not in _FOTO:
            self.carga(cara)
            self.hasta_pc(MENU[cara])
            _FOTO[cara] = self.guarda()
        self.vuelve(_FOTO[cara])
        self.pulsa()
        if donde == "partida":
            if cara == "b":
                assert self.da_clave("65535")
            self.a_jugar()

    def __getattr__(self, n):
        v = self.__dict__.get("v")
        if v and n in v:
            return self.mem[v[n]]
        raise AttributeError(n)

    def palabra(self, n):
        return self.w(self.v[n])

    def da_clave(self, texto):
        """Pulsa el 4, escribe la clave y RETURN. True si la da por buena."""
        self.pulsa("4")
        self.hasta_pc(0x5C15)
        self.pulsa()
        for c in texto:
            self.hasta_pc(0xD7D4)                              # todo suelto: espera a que se pulse una
            self.pulsa(c)
            self.hasta_pc(0xD6BD, 0xD6CA, 0xD712)              # la guarda, acaba o borra
            self.pulsa()
        p = self.z.pc
        if p != 0xD6CA and len(texto.lstrip("-&")) < 5:
            self.hasta_pc(0xD7D4)
            self.pulsa("return")
            self.hasta_pc(0xD6CA)
            self.pulsa()
        self.hasta_pc(0x5C28, 0x5C81)
        bien = self.z.pc == 0x5C28
        self.hasta_pc(0xD7D4)
        self.foto_clave = self.guarda()
        self.pulsa("z")
        self.hasta_pc(MENU["b"])
        self.pulsa()
        return bien

    def a_jugar(self):
        self.pulsa("3")
        self.hasta_pc(BUCLE[self.cara])
        self.pulsa()

    def vuelta(self, t=""):
        """Una vuelta con esas teclas ("DF" es derecha y fuego). Devuelve "bucle", "espera" (pide una tecla) o "menu"."""
        self.pulsa(*[DE.get(c, c) for c in t])
        p = self.hasta_pc(BUCLE[self.cara], ESPERA, MENU[self.cara])
        return "bucle" if p == BUCLE[self.cara] else "espera" if p == ESPERA else "menu"

    @property
    def energia(self):
        """Las lineas de la barra que quedan, de 32."""
        a = {"a": 0xB134, "b": 0xB15C}[self.cara]
        return (a - self.w(self.v["pBarra"])) // 2


if __name__ == "__main__":
    for c in "ab":
        g = Juego(c, "partida")
        print(c, "pantalla", g.pantalla, "Y", g.Y, "X", g.X, "vidas", g.vidas, "granadas", g.granadas, "energia", g.energia)
        t0 = g.ciclos
        for _ in range(40):
            g.vuelta("D")
        print("   40 vueltas a la derecha: pantalla", g.pantalla, "X", g.X, "Y", g.Y, "%.1f cuadros por vuelta" % ((g.ciclos - t0) / 40 / CUADRO))
        g.imagen(2).save(os.path.join(RAIZ, "work", "p_%s.png" % c))
