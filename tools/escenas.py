#!/usr/bin/env python3
"""Los GIF jugados: el juego ejecutado (tools/maquina.py) con las teclas de tests/ruta_*.json o con las de cada escena, una imagen por volcado de la
ventana y cada una con los ciclos que ha durado. tools/coteja.py comprueba que esas pantallas son, byte a byte, las que salen de dibujar la cinta.

En la memoria no se cambia nada en ninguna.

Uso: escenas.py carpeta [escena ...]
"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from pantalla import a_imagen  # noqa: E402
from partida import BUCLE, DE, ESPERA, FIN_VUELCA, HZ, MENU, RAIZ, Juego  # noqa: E402

LEE = 1.8                                                      # segundos que se deja leer un mensaje que espera una tecla
CAMPOS = {"a": "pantalla muriendo claseTocada premio vuelaGranada escudo arma cuantosEnemigos pasoBestia golpesBestia bestiaMuerta trepando X Y salto granadas robots agachado".split(),
          "b": "pantalla muriendo enAscensor traje escudo golpesJefe trepando X Y salto granadas cuantosEnemigos jefeMuerto disparosEstatua sinAlas dibujoGranada vidas cayendo".split()}


class Camara:
    def __init__(self):
        self.im, self.t, self.info, self.extra = [], [], [], 0.0

    def __call__(self, g, lee=0.0):
        self.im.append(g.indices().copy())
        self.t.append(g.ciclos / HZ + self.extra)
        d = {k: getattr(g, k) for k in CAMPOS[g.cara]}
        d["energia"] = g.energia if g.palabra("pBarra") else 32
        base = 0xAE53 if g.cara == "a" else 0xADAD
        d["clases"] = tuple(sorted({g.mem[base + 12 * k + 5] for k in range(4) if g.mem[base + 12 * k] > 2}))
        d["visibles"] = tuple((g.mem[base + 12 * k + 5], g.mem[base + 12 * k + 2]) for k in range(4) if g.mem[base + 12 * k] > 2)
        d["tiros"] = sum(g.mem[g.v["tiros"] + 5 * k] != 0 for k in range(3))
        self.info.append(d)
        self.extra += lee

    def trozo(self, a, b):
        c = Camara()
        c.im, c.t, c.info = self.im[max(0, a):b], self.t[max(0, a):b], self.info[max(0, a):b]
        return c

    def guarda(self, ruta, escala=2, cola=1.0):
        """Las imagenes iguales seguidas se juntan. El GIF cuenta en centesimas: se redondea el tiempo acumulado."""
        t = [x - self.t[0] for x in self.t] + [self.t[-1] - self.t[0] + cola]
        ims, ini = [], []
        for k, p in enumerate(self.im):
            if not ims or (p != ims[-1]).any():
                ims.append(p)
                ini.append(round(t[k] * 100))
        ini.append(round(t[-1] * 100))
        ok, ot = [], []
        for k, p in enumerate(ims):
            if ini[k + 1] - ini[k] >= 2:
                ok.append(a_imagen(p, escala))
                ot.append(ini[k])
        ot.append(ini[-1])
        ok[0].save(ruta, save_all=True, append_images=ok[1:], duration=[10 * (b - a) for a, b in zip(ot, ot[1:])], loop=0, disposal=1, optimize=False)
        print("%-30s %4d imagenes %6.1f s %6d KB" % (os.path.basename(ruta), len(ok), ot[-1] / 100, os.path.getsize(ruta) // 1024), flush=True)


def sigue(g, c, t=""):
    """Una vuelta, con una imagen por volcado. Devuelve "bucle", "espera" o "menu"."""
    g.pulsa(*[DE.get(x, x) for x in t])
    while True:
        p = g.hasta_pc(*FIN_VUELCA[g.cara], BUCLE[g.cara], ESPERA, MENU[g.cara])
        if p in FIN_VUELCA[g.cara]:
            if c is not None:
                c(g)
            continue
        return "bucle" if p == BUCLE[g.cara] else "espera" if p == ESPERA else "menu"


def ruta(nombre):
    with open(os.path.join(RAIZ, "tests", "ruta_%s.json" % nombre), encoding="utf-8") as f:
        return [t for t, n in json.load(f) for _ in range(n)]


_G = {}


def grabada(nombre):
    """Una partida entera. La de cada parte sigue hasta el mensaje del final: la clave o GAME  OVER."""
    if nombre not in _G:
        g, c = Juego(nombre[0], "partida"), Camara()
        r = "bucle"
        for t in ruta(nombre):
            r = sigue(g, c, t)
            if r != "bucle":
                break
        if len(nombre) == 1:
            for _ in range(200):                               # nada pulsado: lo que queda lo hace el juego
                if r != "bucle":
                    break
                r = sigue(g, c)
            assert r == "espera", "no acaba en el mensaje: " + r
            c(g, LEE)
        _G[nombre] = c
    return _G[nombre]


def primera(c, cuando, desde=0):
    for k in range(desde, len(c.info)):
        if cuando(c.info[k]):
            return k
    raise SystemExit("no sale en la partida")


def sala(nombre, n, desde=0, tope=400):
    """El paso por una pantalla."""
    def f():
        c = grabada(nombre)
        i = primera(c, lambda x: x["pantalla"] == n, desde)
        j = next((k for k in range(i, len(c.info)) if c.info[k]["pantalla"] != n), len(c.info))
        return c.trozo(i, min(j, i + tope))
    return f


def cambia(nombre, cuando, antes=15, despues=35):
    def f():
        c = grabada(nombre)
        i = primera(c, cuando)
        return c.trozo(i - antes, i + despues)
    return f


def con(nombre, clase, tope=60, antes=8, despues=10):
    """El rato mas largo con un enemigo de esa clase a la vista."""
    def f():
        c, mejor, k = grabada(nombre), (0, 0), 0
        ve = lambda x: x["pantalla"] < 22 and any(q == clase and 0 <= e < 56 for q, e in x["visibles"])  # noqa: E731
        while k < len(c.info):
            i = k
            while k < len(c.info) and ve(c.info[k]):
                k += 1
            if k - i > mejor[1] - mejor[0]:
                mejor = (i, k)
            k += 1
        i, j = mejor
        assert j > i
        return c.trozo(i - antes, min(j, i + tope) + despues)
    return f


# -------------------------------------------------------- la primera parte
def p1_menu():
    """El menu: el 1 y las ocho teclas."""
    g, c = Juego("a"), Camara()
    for _ in range(12):
        g.pulsa()
        g.hasta_pc(MENU["a"])
        g.hasta_pc(0x5F64)
        c(g)
    g.pulsa("1")
    for k in ("q", "a", "o", "p", "espacio", "graph", "h", "esc"):
        g.hasta_pc(ESPERA)
        c(g, 0.7)
        g.pulsa()
        g.hasta_pc(0xD7D4)
        g.pulsa(k)
        g.hasta_pc(0x606F)
        g.pulsa()
    g.hasta_pc(MENU["a"])
    c(g, 0.8)
    return c


def p1_movimientos():
    """Andar, saltar, agacharse y disparar, a los dos lados."""
    g, c = Juego("a", "partida"), Camara()
    for t, n in (("", 6), ("D", 12), ("DS", 1), ("D", 9), ("", 3), ("B", 4), ("BF", 1), ("B", 5), ("F", 1), ("", 5), ("I", 10), ("IS", 1), ("I", 9), ("B", 4), ("BF", 1), ("B", 4),
                 ("S", 1), ("", 11), ("F", 1), ("", 8)):
        for _ in range(n):
            sigue(g, c, t)
    return c


def bidon(quiere):
    """Tres disparos al bidon de la pantalla 0. Lo que sale depende del momento: se espera unas vueltas mas hasta que toca lo que se busca."""
    def f():
        for espera in range(400):
            g, c = Juego("a", "partida"), Camara()
            for _ in range(14):
                sigue(g, c, "D")
            for _ in range(espera):
                sigue(g, None)
            c = Camara()
            for t in ("", "", "F", "", "", "F", "", "", "", "F") + ("",) * 14:
                sigue(g, c, t)
                if g.muriendo:
                    break
            if g.muriendo or g.palabra("pPremio") == 0:
                continue
            k = 9 if g.premio else g.mem[g.palabra("pPremio")] if g.palabra("pBidon") else 0
            if k != quiere:
                continue
            antes = (g.granadas, g.arma, g.escudo)
            for _ in range(45):                                # y a por ello
                r = sigue(g, c, "D" if g.X < 34 else "")
                if r != "bucle":
                    break
            if (quiere == 13) != bool(g.muriendo) and quiere != 9:
                continue
            if quiere in (10, 11, 12) and antes == (g.granadas, g.arma, g.escudo):
                continue
            return c
        raise SystemExit("no sale el premio %d" % quiere)
    return f


def p1_granada():
    g, c = Juego("a", "partida"), Camara()
    for t, n in (("", 5), ("G", 1), ("", 22), ("D", 6), ("G", 1), ("", 22)):
        for _ in range(n):
            sigue(g, c, t)
    return c


def p1_granada_doble():
    """La granada con el disparo doble, en la partida entera."""
    c = grabada("a")
    i = primera(c, lambda x: x["arma"] == 4 and x["vuelaGranada"] in (1, 2, 3))
    return c.trozo(i - 8, i + 26)


def p1_muere_sin_energia():
    """Quieto hasta que se acaba la barra."""
    g, c = Juego("a", "partida"), Camara()
    for _ in range(3000):
        sigue(g, c)
        if g.muriendo:
            break
    i = len(c.im) - 60
    v = g.vidas
    for _ in range(80):
        if sigue(g, c) != "bucle" or not g.muriendo:
            break
    assert v == g.vidas
    for _ in range(10):
        sigue(g, c)
    return c.trozo(i, len(c.im))


def p1_muere_en_el_foso():
    """En la pantalla 2, andando hasta el final del puente."""
    c0 = ruta("a")
    g, c = Juego("a", "partida"), Camara()
    for t in c0:
        sigue(g, None, t)
        if g.pantalla == 2:
            break
    for _ in range(200):
        sigue(g, c, "D")
        if g.muriendo:
            break
    for _ in range(60):
        sigue(g, c)
        if not g.muriendo:
            break
    for _ in range(8):
        sigue(g, c)
    return c


def p1_final():
    c = grabada("a")
    i = primera(c, lambda x: x["pantalla"] == 18 and x["robots"] == 0)
    return c.trozo(i - 20, len(c.im))


def p1_escalera():
    c = grabada("a")
    i = primera(c, lambda x: x["trepando"])
    j = next(k for k in range(i, len(c.info)) if not c.info[k]["trepando"])
    return c.trozo(i - 10, j + 10)


# -------------------------------------------------------- la segunda parte
def clave(texto):
    def f():
        g, c = Juego("b"), Camara()
        for _ in range(8):
            g.hasta_pc(0x5B63)
            c(g)
            g.hasta_pc(MENU["b"])
        g.pulsa("4")
        g.hasta_pc(0x5C15)
        g.pulsa()
        for q in texto:
            g.hasta_pc(0xD7D4)
            c(g, 0.35)
            g.pulsa(q)
            g.hasta_pc(0xD6BD, 0xD6CA)
            g.pulsa()
        if len(texto) < 5:
            g.hasta_pc(0xD7D4)
            c(g, 0.35)
            g.pulsa("return")
        g.hasta_pc(0x5C50, 0x5CA2)
        g.pulsa()
        c(g, LEE)
        g.hasta_pc(0xD7D4)
        g.pulsa("z")
        g.hasta_pc(MENU["b"])
        c(g, 0.8)
        return c
    return f


def p2_movimientos():
    """Andar, saltar, agacharse, disparar y lanzar la media luna."""
    g, c = Juego("b", "partida"), Camara()
    for t, n in (("", 5), ("D", 5), ("F", 1), ("", 5), ("B", 4), ("BF", 1), ("B", 4), ("S", 1), ("", 11), ("G", 1), ("", 8), ("I", 8), ("G", 1), ("", 8)):
        for _ in range(n):
            sigue(g, c, t)
    return c


def hasta(nombre, n):
    """El juego, por la ruta, recien llegado a una pantalla."""
    g = Juego(nombre[0], "partida")
    for t in ruta(nombre):
        if g.pantalla == n:
            return g
        assert sigue(g, None, t) == "bucle"
    assert g.pantalla == n
    return g


def p2_mina():
    """La primera de la pantalla 5, andando."""
    g, c = hasta("b", 5), Camara()
    for _ in range(80):
        sigue(g, c, "D")
        if g.muriendo:
            break
    assert g.muriendo
    for _ in range(45):
        sigue(g, c)
    return c


def p2_agua_sin_traje():
    """El agua de la pantalla 1, bajando por la escalera."""
    g, c = hasta("b", 1), Camara()
    for k in range(400):
        x = g.X if g.X < 128 else g.X - 256
        sigue(g, c, "B" if g.trepando or x in (14, 15, 16) and g.Y < 60 else "D")
        if g.muriendo:
            break
    assert g.muriendo
    for _ in range(40):
        sigue(g, c)
    return c


def p2_roca_cierra():
    """A la 13 sin pasar por la estatua: se anda contra la roca y no deja."""
    g, c = hasta("b_roca", 13), Camara()
    assert not g.escudo
    for _ in range(45):
        assert sigue(g, c, "D") == "bucle" and not g.muriendo
    assert g.pantalla == 13 and g.X < 40
    return c


def p2_jefe():
    c = grabada("b")
    i = primera(c, lambda x: x["pantalla"] == 22)
    return c.trozo(i, len(c.im))


def p2_jefe_sin_alas():
    c = grabada("b")
    i = primera(c, lambda x: x["sinAlas"])
    return c.trozo(i - 15, i + 70)


ESCENAS = {
    "p1_menu_teclas": p1_menu, "p1_movimientos": p1_movimientos, "p1_escalera": p1_escalera, "p1_plataformas": sala("a", 2),
    "p1_bidon_energia": bidon(9), "p1_bidon_granadas": bidon(10), "p1_bidon_escudo": bidon(11), "p1_bidon_disparo_doble": bidon(12), "p1_bidon_bomba": bidon(13),
    "p1_lanza_granada": p1_granada, "p1_granada_con_disparo_doble": p1_granada_doble,
    "p1_enemigo_volador": con("a", 0), "p1_enemigo_aleton": con("a", 1), "p1_enemigo_mono": con("a", 2), "p1_tiros_del_canon": sala("a", 3),
    "p1_combate_bestia": sala("a", 10, tope=500), "p1_combate_robots": sala("a", 18, tope=900),
    "p1_muere_sin_energia": p1_muere_sin_energia, "p1_muere_en_el_foso": p1_muere_en_el_foso, "p1_final_clave": p1_final,
    "p2_clave_buena": clave("65535"), "p2_clave_menos_uno": clave("-1"), "p2_clave_mala": clave("12345"), "p2_movimientos": p2_movimientos,
    "p2_enemigo_zancudo": con("b", 0), "p2_enemigo_volador": con("b", 1), "p2_enemigo_soldado": con("b", 2),
    "p2_pisa_mina": p2_mina, "p2_sube_en_ascensor": cambia("b", lambda x: x["pantalla"] == 11, 60, 25), "p2_estatua_y_rayos": cambia("b", lambda x: x["disparosEstatua"] == 36, 4, 60),
    "p2_roca_cierra_el_paso": p2_roca_cierra, "p2_pasa_la_roca": sala("b", 13), "p2_coge_traje": cambia("b", lambda x: x["traje"], 12, 40),
    "p2_agua_con_traje": cambia("b", lambda x: x["pantalla"] == 21, 25, 25), "p2_agua_sin_traje": p2_agua_sin_traje, "p2_tiros_del_canon": sala("b", 15),
    "p2_rebota_en_pinchos": cambia("b_pinchos", lambda x: x["pantalla"] == 8, 0, 200), "p2_coge_energia": cambia("b_abajo", lambda x: x["pantalla"] == 20, 0, 200),
    "p2_combate_jefe": p2_jefe, "p2_jefe_pierde_alas": p2_jefe_sin_alas,
}
ENTERAS = {"p1_entera": lambda: grabada("a"), "p2_entera": lambda: grabada("b"), "p2_ramal_de_abajo": lambda: grabada("b_abajo").trozo(
    primera(grabada("b_abajo"), lambda x: x["pantalla"] == 17) - 30, None)}


def main(d, cuales):
    os.makedirs(d, exist_ok=True)
    for grupo, e in ((ESCENAS, 2), (ENTERAS, 1)):
        for n, f in grupo.items():
            if not cuales or n in cuales:
                c = f()
                if c is None:
                    raise SystemExit(n + ": no sale")
                c.guarda(os.path.join(d, n + ".gif"), escala=e)


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "work/web/gif", sys.argv[2:])
