#!/usr/bin/env python3
"""Busca las teclas con las que se acaba cada parte, sin tocar la memoria: el propio juego, ejecutado en tools/maquina.py, dice que pasa.

El camino, tramo a tramo, sale del listado y de las piezas de las pantallas; aqui solo se buscan las teclas de cada tramo. Desde cada postura
se prueban las jugadas que el listado dice que hay (andar dos medios caracteres por vuelta, saltar diez vueltas, un disparo por pulsacion,
granadas...), tres vueltas cada una, y se siguen las mejores, una por sitio. El azar del juego sale de su reloj, asi que las mismas teclas
dan siempre la misma partida.

Uso: ruta.py a|b [ancho] [--sigue]        escribe tests/ruta_a.json o tests/ruta_b.json: [[teclas, vueltas], ...]
"""
import json
import os
import pickle
import sys
import time

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
from partida import Juego  # noqa: E402

JUGADAS = [("D", "D", "D"), ("DF", "D", "DF"), ("DS", "D", "D"), ("F", "", "F"), ("B", "B", "B"), ("BF", "B", "BF"), ("", "", ""), ("I", "I", "I"),
           ("IS", "I", "I"), ("G", "", ""), ("IF", "I", "IF"), ("S", "S", "S"), ("SF", "S", "SF")]


class Tramo:
    """De una pantalla a otra (o hasta que pase algo dentro de la misma): como se sabe que se ha llegado y que postura es mejor."""

    def __init__(self, texto, fin, nota, tope=110, mortal=False):
        self.texto, self.fin, self.nota, self.tope = texto, fin, nota, tope
        self.mortal = mortal                                   # se puede perder una vida: el juego sigue donde estaba, con la barra llena


def equis(g):
    return g.X - 256 if g.X > 128 else g.X


def sale(destino, lado, y0=0, y1=255, tope=110):
    """Pasar a la pantalla de al lado por entre esas alturas (la Y de los pies es la del protagonista mas 24)."""
    return Tramo("a la %d por la %s" % (destino, "derecha" if lado > 0 else "izquierda"),
                 lambda g: g.pantalla == destino and (y0 <= g.Y <= y1 or g.Y > 230 and y0 == 0), lambda g: 2 * lado * equis(g), tope)


def sube(destino, x):
    """Coger el ascensor de la pantalla, que pasa por la X dada, hasta la de arriba o la de abajo."""
    return Tramo("a la %d en ascensor" % destino, lambda g: g.pantalla == destino, lambda g: -2 * abs(equis(g) - x) + 60 * bool(g.enAscensor) + (120 - g.Y if g.Y < 128 else 120))


def baja(destino, x):
    """Lo mismo, hacia abajo."""
    return Tramo("a la %d en ascensor" % destino, lambda g: g.pantalla == destino, lambda g: -2 * abs(equis(g) - x) + (60 + g.Y if g.enAscensor and g.Y < 128 else 0))


# Por donde se va. Sale de las piezas y los objetos de cada pantalla (tools/formatos.py).
# Primera parte: todo hacia la derecha menos una vez. El suelo de abajo de la 14 acaba en un foso de la 15; para llegar al piso de arriba hay que
# subir la escalera de la 14, volver a la 13 por el piso del medio y subir alli la otra.
# Segunda parte: 0-7 por el suelo; en la 7, el ascensor a la 11; por abajo hasta la 9, y su ascensor hasta el piso de arriba; por el se llega a la
# 12, donde cuarenta disparos a la estatua dan los rayos. Vuelta a la 9 y ascensor a la 13: la roca que cuelga solo deja pasar con algo alrededor
# (0x48ED). En la 16 esta el traje, y con el se puede caer al agua, que lleva a la 21. El agua esta en las pantallas 1, 2 y 4: hay que volver
# atras hasta la 4. Quien pierde una vida con el traje puesto se queda sin el y no hay otro; por eso, y porque se llega con media barra, se
# pierde una antes, en la 15, que devuelve la barra entera. En la 22, el ultimo enemigo.
CAMINO = {
    "a": [sale(n, 1, tope=600 if n == 11 else 110) for n in range(1, 15)] + [sale(13, -1, 0, 56), sale(14, 1, 0, 16), sale(15, 1, 0, 40)] + [sale(n, 1) for n in range(16, 19)] + [sale(19, 1, tope=600)],
    "b": [sale(n, 1) for n in range(1, 8)] + [sube(11, 40), sale(10, -1), sale(9, -1),
          Tramo("a la 10 por el piso de arriba", lambda g: g.pantalla == 10 and g.Y < 40,
                lambda g: 200 + 2 * equis(g) if g.Y < 40 and not g.enAscensor else -2 * abs(equis(g) - 7) + 60 * bool(g.enAscensor) + 100 - min(g.Y, 100)),
          sale(11, 1, 0, 40), sale(12, 1, 0, 40), Tramo("los rayos", lambda g: g.escudo, lambda g: min(2 * equis(g), 60) + 10 * g.disparosEstatua, 300),
          sale(11, -1, 0, 40), sale(10, -1, 0, 40), sale(9, -1, 0, 40), sube(13, 7), sale(14, 1), sale(15, 1),
          Tramo("una vida menos en la 15", lambda g: g.vidas == 2 and not g.muriendo and g.energia == 32, lambda g: -8 * g.energia - 500 * (g.vidas - 1), 300, True),
          sale(16, 1),
          Tramo("el traje", lambda g: g.traje, lambda g: 2 * equis(g) - g.Y),
          sale(15, -1), sale(14, -1), sale(13, -1), baja(9, 7),
          Tramo("a la 10 por el piso de abajo", lambda g: g.pantalla == 10 and 56 < g.Y < 128,
                lambda g: 200 + 2 * equis(g) if 60 < g.Y < 128 and not g.enAscensor else -2 * abs(equis(g) - 7) + (g.Y if g.Y < 128 else 0)),
          sale(11, 1, 56, 128), baja(7, 40), sale(6, -1), sale(5, -1), sale(4, -1),
          Tramo("al agua", lambda g: g.pantalla == 21, lambda g: -2 * abs(equis(g) - 18)), sale(22, 1),
          Tramo("el ultimo enemigo", lambda g: g.jefeMuerto, lambda g: 0, 600, True)],
}


# Tres ramales de la segunda parte por los que la partida no pasa: (de que cara, desde que tramo del camino, tramos).
RAMAL = {
    "b_abajo": ("b", 5, [sube(17, 47), sale(18, 1, 0, 40), sale(19, 1, 0, 40), sale(20, 1, 0, 40),
                         Tramo("la energia de la 20", lambda g: g.pantalla == 20 and 40 < g.X < 60 and g.Y < 30 and g.energia == 32, lambda g: 2 * equis(g))]),
    "b_roca": ("b", 11, [sale(9, -1, 0, 40), sube(13, 7)]),      # a la 13 sin los rayos
    "b_pinchos": ("b", 7, [sale(8, 1), Tramo("los pinchos", lambda g: g.pantalla == 8 and g.saltoDX == 251 and g.salto > 4, lambda g: 2 * equis(g))]),
}


def ganado(g):
    """Lo que se ha avanzado con lo que hay que romper y lo que conviene llevar."""
    if g.cara == "a":
        n = g.golpesBidon * 6 if g.palabra("pBidon") else 25
        n += g.golpesBestia * 8 + g.bestiaMuerta * 400
        n += 4 * g.granadas + 60 * (g.arma == 4) + 25 * bool(g.escudo)            # lo que conviene llevar a la pantalla 18
        if g.pantalla == 18:
            n += (3 - g.robots) * 300 + 8 * sum(g.mem[0xAE53 + 12 * k + 10] for k in range(3) if g.mem[0xAE53 + 12 * k])
        return n
    return 3 * g.granadas + 8 * g.golpesJefe


def fase(g):
    """Donde estan las plataformas o el ascensor: esperar quieto a que vengan tambien es avanzar."""
    if g.cara == "a" and g.hayPlataformas:
        p = g.palabra("pPlataformas")
        return g.mem[p + 4] // 10, g.mem[p + 18] // 10
    if g.cara == "a" and g.pantalla == 18:                     # los robots que pasan de largo tardan en volver a entrar
        return tuple(g.mem[0xAE53 + 12 * k + 2] // 12 if g.mem[0xAE53 + 12 * k] else -1 for k in range(3))
    if g.cara == "b" and g.hayAscensor:
        p = g.palabra("pAscensor")
        return g.mem[p + 1] // 10, g.mem[p + 5] // 10
    if g.cara == "b" and g.pantalla == 22:
        return g.faseJefe, g.jefeX // 6
    return 0


def reparte(fichas, ancho):
    """Las mejores, por turnos entre las alturas: el camino de arriba no se pierde porque el de abajo vaya mas deprisa."""
    pisos = {}
    for q in sorted(fichas, key=lambda q: -q[0]):
        pisos.setdefault(q[3] // 20, []).append(q)
    out, i = [], 0
    while len(out) < ancho and any(len(v) > i for v in pisos.values()):
        out += [v[i] for v in pisos.values() if len(v) > i]
        i += 1
    return out[:ancho]


def busca(g, ficha, tramo, ancho=40, resto=20):
    """Las teclas de un tramo. Devuelve [(nota, estado, teclas, altura)], la mejor por cada altura a la que se llega."""
    g.vuelve(ficha[1])
    tope = tramo.tope
    p0, frente, fin, vistas, ultimo = g.pantalla, [ficha], {}, {}, tope
    for paso in range(tope):
        nuevas = {}
        for _n, est, tec, _y in frente:
            for j in JUGADAS:
                g.vuelve(est)
                hechas, mal, ya = [], False, False
                for t in j:
                    r = g.vuelta(t)
                    hechas.append(t)
                    ya = bool(tramo.fin(g))
                    mal = not ya and (r != "bucle" or g.muriendo or g.pantalla != p0)
                    if ya or mal:
                        break
                if mal and tramo.mortal and g.muriendo and g.vidas and r == "bucle" and g.pantalla == p0:
                    for _ in range(80):
                        if not g.muriendo:
                            break
                        r = g.vuelta()
                        hechas.append("")
                    mal = r != "bucle" or g.pantalla != p0
                if mal or g.muriendo and not ya:                # en la 19 "muere" adrede: asi acaba la primera parte (0x4433)
                    continue
                a = ganado(g)
                if ya:
                    q = (a + 3 * g.energia - paso, g.guarda(), tec + hechas, g.Y)
                    k = (g.Y // 8, g.salto // 3)
                    if k not in fin or fin[k][0] < q[0]:
                        fin[k] = q
                    ultimo = min(ultimo, paso + resto)
                    continue
                nota = tramo.nota(g) + a + 3 * g.energia - paso / 4 + (130 * g.vidas if tramo.mortal else 0)
                clave = (equis(g) // 3, g.Y // 6, a, (g.salto + 1) // 2, fase(g))
                if clave in nuevas and nuevas[clave][0] >= nota or vistas.get(clave, -999) > nota + 8:   # el 8 deja esperar un rato quieto
                    continue
                nuevas[clave] = (nota, g.guarda(), tec + hechas, g.Y)
                vistas[clave] = max(nota, vistas.get(clave, -999))
        frente = reparte(nuevas.values(), ancho)
        if paso % 25 == 24 and frente:
            print("     %d jugadas: %.0f" % (paso + 1, max(q[0] for q in frente)), flush=True)
        if not frente or paso >= ultimo:
            break
    return list(fin.values())


def comprime(t):
    out = []
    for x in t:
        if out and out[-1][0] == x:
            out[-1][1] += 1
        else:
            out.append([x, 1])
    return out


def main():
    nombre, ancho = sys.argv[1], int(sys.argv[2]) if len(sys.argv) > 2 else 40
    cara, desde, tramos = RAMAL.get(nombre, (nombre, 0, CAMINO.get(nombre)))
    g = Juego(cara, "partida")
    pilas = [[(0, g.guarda(), [], 0)]]
    r = os.path.join(RAIZ, "work", "ruta_%s_pilas.pickle" % nombre)
    if desde:                                                  # un ramal sale de la busqueda del camino principal
        with open(os.path.join(RAIZ, "work", "ruta_%s_pilas.pickle" % cara), "rb") as f:
            pilas = [pickle.load(f)[desde]]
    if "--sigue" in sys.argv:                                  # desde donde se quedo
        with open(r, "rb") as f:
            pilas = pickle.load(f)
    t0 = time.time()
    for tramo in tramos[len(pilas) - 1:]:
        sal, bien = [], 0
        for f in pilas[-1]:
            q = busca(g, f, tramo, ancho)
            sal, bien = sal + q, bien + bool(q)
            if bien == 2:
                break
        if not sal:
            raise SystemExit("%s: no lo encuentra" % tramo.texto)
        sal.sort(key=lambda q: -q[0])
        por_y = {}
        for q in sal:
            por_y.setdefault(q[3] // 8, q)
        pilas.append(list(por_y.values())[:3])
        with open(r, "wb") as f:
            pickle.dump(pilas, f)
        g.vuelve(sal[0][1])
        print("%s: energia %d  granadas %d  puntos %d0  vueltas %d  alturas %s  (%.0f s)"
              % (tramo.texto, g.energia, g.granadas, g.palabra("puntos"), len(sal[0][2]), [q[3] for q in pilas[-1]], time.time() - t0), flush=True)
    with open(os.path.join(RAIZ, "tests", "ruta_%s.json" % nombre), "w", encoding="utf-8") as f:
        json.dump(comprime(pilas[-1][0][2]), f)


if __name__ == "__main__":
    main()
