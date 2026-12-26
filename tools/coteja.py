#!/usr/bin/env python3
"""Lo que dibuja tools/pintor.py contra lo que pinta el juego en nuestro emulador.

  pantallas(cara)   las pantallas montadas, una a una: puntos, atributos y tabla de choques (aqui si se escribe el numero de pantalla)
  menus()           el menu, el marco y el marcador, byte a byte en la VRAM
  Calco             sigue una partida: cada vez que el juego repone el fondo, pinta un dibujo o vuelca, hace lo mismo con el pintor, que lee los
                    dibujos de la cinta, y en cada volcado compara la ventana entera con la VRAM. Del juego solo se toman los parametros:
                    que dibujo, donde y de que color
"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pintor as P  # noqa: E402
from partida import BUCLE, DE, ESPERA, FIN_VUELCA, MENU, RAIZ, Juego  # noqa: E402

DIR = {"a": dict(coloca=0x4385, pinta=0xB35C, colorea=0xAF0A, monta=0x6ADC, repone=0x5D79, bidon=0x4E84),
       "b": dict(coloca=0x4329, pinta=0xB387, colorea=0xAF31, monta=0x6B14, repone=0x59A3, bidon=0)}


def pantallas(cara):
    """{pantalla: (puntos distintos, atributos distintos, choques iguales)}"""
    g = Juego(cara, "partida")
    foto, out = g.guarda(), {}
    v = P.Ventana(cara)
    for n in range(v.p.pantallas):
        g.vuelve(foto)
        g.mem[g.v["pantalla"]] = n
        g.z.pc = DIR[cara]["coloca"]
        g.hasta_pc(BUCLE[cara])
        v.monta(n)
        pat, at = bytes(g.mem[0x8000:0x8D20]), bytes(g.mem[0x8D20:0x8EE0])
        a, ch = g.v["choquesDecorado"], []
        for k in range(len(v.choques)):
            ch.append(tuple(g.mem[a + 5 * k:a + 5 * k + 5]))
        out[n] = (sum(x != y for x, y in zip(pat, v.pat_fondo)), sum(x != y for i, (x, y) in enumerate(zip(at, v.at_fondo)) if 0 < i % 32 < 31),
                  ch == v.choques)
    return out


def distintos(g, s, filas=range(24), cols=range(32)):
    """Bytes de la VRAM que no son los de una Pantalla, en esos caracteres."""
    n = 0
    for f in filas:
        for c in cols:
            q = 256 * f + 8 * c
            n += sum(a != b for a, b in zip(g.vram[q:q + 8], s.pat[q:q + 8]))
            n += sum(a != b for a, b in zip(g.vram[0x2000 + q:0x2008 + q], s.col[q:q + 8]))
    return n


def menus():
    out = {}
    for c in "ab":
        g = Juego(c)
        g.instrucciones(20000)
        g.hasta_pc(MENU[c])
        out["menu_" + c] = distintos(g, P.menu(c))
        g = Juego(c, "partida")
        g.hasta_pc(*FIN_VUELCA[c])
        s = P.Pantalla(c)
        s.marco()
        s.marcador()
        out["marco_" + c] = distintos(g, s, range(1)) + distintos(g, s, range(15, 24)) + distintos(g, s, range(1, 15), (0, 31))
    return out


class Calco:
    def __init__(self, g):
        self.g, self.d = g, DIR[g.cara]
        self.v = P.Ventana(g.cara)
        self.v.monta(g.pantalla)
        self.v.pat = bytearray(g.mem[0xE4A0:0xF1C0])
        self.v.at = bytearray(g.mem[0xF1C0:0xF380])
        self.volcados, self.dibujos, self.mal, self.montando = 0, 0, [], False
        self.vistos = {}
        self.al_volcar = None

    def _vuelca(self):
        """El volcado deja los atributos como toca y la VRAM tiene que ser la del pintor."""
        v, g = self.v, self.g
        temblor = 1 if g.mem[0xD09C] == 2 else 0               # A 0x5DC5: la ventana, una fila mas abajo
        s = P.Pantalla(g.cara)
        self.colores(v, s)
        malos = 0
        for f in range(14 - temblor):
            for c in range(30):
                if v.at[32 * f + c + 1] > 0x81:                # nada que hacer: en la pantalla sigue lo de antes
                    continue
                q = 256 * (1 + f + temblor) + 8 * (1 + c)
                malos += sum(a != b for a, b in zip(g.vram[q:q + 8], s.pat[256 * (1 + f) + 8 * (1 + c):][:8]))
                malos += sum(a != b for a, b in zip(g.vram[0x2000 + q:0x2008 + q], s.col[256 * (1 + f) + 8 * (1 + c):][:8]))
        self.volcados += 1
        if malos:
            self.mal.append((self.volcados, g.pantalla, malos))
        siempre = g.cara == "a" and g.pantalla == 10
        for i, x in enumerate(v.at):
            if 0 < i % 32 < 31 and i // 32 < 14 - temblor:
                v.at[i] = x if x > 0x81 else (0x81 if siempre else 0x82) if x == 0x81 else 0x81

    @staticmethod
    def colores(v, s):
        s.ventana(v)

    def vuelta(self, t=""):
        """Como Juego.vuelta, siguiendo lo que pinta."""
        g, d, v = self.g, self.d, self.v
        g.pulsa(*[DE.get(c, c) for c in t])
        fines = (BUCLE[g.cara], ESPERA, MENU[g.cara])
        while True:
            pc = g.hasta_pc(d["pinta"], d["colorea"], d["monta"], d["repone"], *FIN_VUELCA[g.cara], *fines, *([d["bidon"]] if d["bidon"] else []))
            m = g.mem
            if pc in fines:
                self.montando = False
                return "bucle" if pc == fines[0] else "espera" if pc == ESPERA else "menu"
            if pc == d["monta"]:
                v.monta(g.pantalla)
                v.at = bytearray([0x81]) * len(v.at)
                self.montando = True
            elif pc == d["repone"]:
                v.pat = bytearray(v.pat_fondo)
                self.montando = False
            elif pc in FIN_VUELCA[g.cara]:
                self._vuelca()
                if self.al_volcar:
                    self.al_volcar(self)
            elif pc == d["bidon"]:                             # 0x4E6C: los dos caracteres del bidon que se abre
                k = g.w(g.v["K"]) - 0xF1C0
                v.at[k] = v.at[k + 32] = 0x81
            elif not self.montando:
                if pc == d["pinta"]:
                    a = g.w(0xD09A)
                    v.pinta(m[0xD098], m[0xD099], a, m[0xD1BC])
                    self.dibujos += 1
                    self.vistos[a] = self.vistos.get(a, 0) + 1
                else:
                    a = g.w(0xD09A)
                    v.colorea(m[0xD098], m[0xD099], [bytes(m[a + 2 + m[a + 1] * i:a + 2 + m[a + 1] * (i + 1)]) for i in range(m[a])])


def ruta(cara):
    with open(os.path.join(RAIZ, "tests", "ruta_%s.json" % cara), encoding="utf-8") as f:
        return [t for t, n in json.load(f) for _ in range(n)]


def partida_entera(cara, tope=None):
    g = Juego(cara, "partida")
    c = Calco(g)
    for t in ruta(cara)[:tope]:
        if c.vuelta(t) != "bucle":
            break
    return c


def main():
    for c in "ab":
        r = pantallas(c)
        print("pantallas de la parte %s: %d montadas, puntos distintos %d, atributos distintos %d, tablas de choques iguales %d"
              % (c, len(r), sum(x[0] for x in r.values()), sum(x[1] for x in r.values()), sum(x[2] for x in r.values())),
              {k: x for k, x in r.items() if x != (0, 0, True)} or "")
    print("menu y marcador:", menus())
    for c in "ab":
        if os.path.exists(os.path.join(RAIZ, "tests", "ruta_%s.json" % c)):
            k = partida_entera(c)
            print("partida %s: %d volcados, %d dibujos, %d volcados distintos" % (c, k.volcados, k.dibujos, len(k.mal)), k.mal[:5])


if __name__ == "__main__":
    main()
