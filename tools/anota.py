#!/usr/bin/env python3
"""Hace src/<modulo>.notes con lo escrito a mano (src/*.mano), las sentencias que saca tools/basic.py y los nombres de las variables.

  - los .mano de una parte pueden hablar de cualquiera de sus listados: cada nota va al que toca por su direccion.
  - src/motor.mano lleva las notas del motor, con las direcciones de la primera parte; para la segunda se pasan emparejando las instrucciones
    (las mismas, salvo las direcciones que llevan dentro).
  - una linea "= direccion a|b||c" reparte comentarios entre las instrucciones que siguen a esa direccion; "- direccion..." los quita.
  - en el programa compilado cada sentencia va en la instruccion que la remata; lo que queda sin comentar y lee o escribe una variable lleva
    su nombre y para que sirve.
  - los textos que van detras de un print, los bytes sueltos del compilador y las etiquetas sin nombre se ponen solos.
"""
import os
import re
import sys
from collections import defaultdict

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import basic  # noqa: E402
from modulos import MODULOS, W, memoria, modulos, traza  # noqa: E402
from z80trace import Tracer  # noqa: E402

S = os.path.join(RAIZ, "src")
FIN_BASIC = {"a": 0x6E2C, "b": 0x6EEE}
MOTOR = {"a": [(0xAF00, 0xD09A)], "b": [(0x6F5C, 0x7069), (0xAF2D, 0xD09A)]}


class Memoria:
    """Los listados que van juntos, con su traza y sus instrucciones."""

    def __init__(self, cara):
        self.cara = cara
        if cara == "p":
            self.mods, self.org = ["pantalla"], MODULOS["pantalla"][4]
            with open(os.path.join(W, "pantalla.raw"), "rb") as f:
                self.m = f.read()
        else:
            self.mods, self.org, self.m = modulos(cara), 0, bytes(memoria(cara)[0])
        self.t = Tracer(self.m, self.org)
        self.sitio, self.ins, self.bl, self.ent, self.par = {}, [], [], set(), {}
        for n in self.mods:
            tr = traza(n)
            self.sitio[n] = (tr["blocks"][0][1], tr["blocks"][-1][2])
            self.bl += tr["blocks"]
            self.ent |= set(tr["entries"])
            self.par.update(map(tuple, tr["params"]))
            for k, a, b in tr["blocks"]:
                while k == "c" and a < b:
                    self.ins.append(a)
                    a += self.t.ilen(a)
        self.ins.sort()
        self.k = {a: i for i, a in enumerate(self.ins)}
        self.dentro = {a + i: a for a in self.ins for i in range(self.t.ilen(a))}

    def b(self, a, i=0):
        return self.m[a - self.org + i]

    def modulo(self, a, que=""):
        """El listado de una direccion. La biblioteca trae debajo del motor unos restos: esos van con D y nada mas."""
        c = [n for n in self.mods if self.sitio[n][0] <= a < self.sitio[n][1]]
        if len(c) > 1:
            c = [n for n in c if n[:5] == "motor"]
        if not c:
            raise SystemExit("%s: 0x%04X no esta en ningun listado (%s)" % (self.cara, a, que))
        return c[0]

    def clave(self, a):
        n, op = self.t.ilen(a), self.b(a)
        d = self.m[a - self.org:a - self.org + n]
        if op in (0xDD, 0xFD):
            return d if n < 4 or d[1] not in (0x21, 0x22, 0x2A) else d[:2]
        if op == 0xED:
            return d[:2]
        return d[:1] if n == 3 or op in (0x10, 0x18, 0x20, 0x28, 0x30, 0x38) else d


def lee(n):
    r = os.path.join(S, n)
    with open(r, encoding="utf-8") as f:
        return [x.rstrip() for x in f if x.strip() and not x.startswith("#")]


def reparte(lineas, mem, nombre):
    """Las lineas "=" a lineas C."""
    out = []
    for ln in lineas:
        if ln.startswith("= "):
            _i, a, t = (ln + " ").split(" ", 2)
            a = int(a, 16)
            if a not in mem.k:
                raise SystemExit("%s: %04X no es el principio de una instruccion" % (nombre, a))
            for i, c in enumerate(t.rstrip().split("|")):
                if c.strip():
                    out.append((mem.ins[mem.k[a] + i], "C", c.strip()))
        elif ln.startswith("- "):                     # quita los comentarios de esas direcciones
            q = {int(x, 16) for x in ln.split()[1:]}
            if q - {a for a, k, _t in out if k == "C"}:
                raise SystemExit("%s: no hay comentario en %s" % (nombre, " ".join(hex(x) for x in q - {a for a, k, _t in out if k == "C"})))
            out = [x for x in out if x[1] != "C" or x[0] not in q]
        else:
            q = ln.split(" ", 2)
            a = int(q[1], 16)
            if q[0] in "CL" and a not in mem.k:
                raise SystemExit("%s: %s no es el principio de una instruccion" % (nombre, ln))
            out.append((a, q[0], q[2]))
    return out


def pareja(A, B, minimo=6, semilla=3):
    """{direccion de la primera parte: la de la segunda} en los trozos seguidos iguales del motor."""
    dentro = lambda c, a: any(x <= a < y for x, y in MOTOR[c])  # noqa: E731
    ia, ib = [a for a in A.ins if dentro("a", a)], [a for a in B.ins if dentro("b", a)]
    ka, kb = [A.clave(a) for a in ia], [B.clave(a) for a in ib]
    ix = defaultdict(list)
    for i in range(len(kb) - semilla + 1):
        ix[tuple(kb[i:i + semilla])].append(i)
    r, i = {}, 0
    while i < len(ka):
        mejor = (0, 0)
        for j in ix.get(tuple(ka[i:i + semilla]), []):
            n = 0
            while i + n < len(ka) and j + n < len(kb) and ka[i + n] == kb[j + n]:
                n += 1
            mejor = max(mejor, (n, j))
        n, j = mejor
        if n < minimo:
            raise SystemExit("0x%04X no tiene pareja en la segunda parte" % ia[i])
        r.update((ia[i + q], ib[j + q]) for q in range(n))
        i += n
    return r


def traduce(notas, A, B):
    """Las notas del motor, con las direcciones de la segunda parte (tambien las que se citan dentro)."""
    p = pareja(A, B)
    lados = sorted(p)

    def pasa(a, que):
        if a in p:
            return p[a]
        i = A.dentro.get(a)
        if i in p:
            return p[i] + a - i
        # datos entre dos rutinas: la misma distancia que la instruccion anterior
        ant = [x for x in lados if x < a]
        if not ant or a - ant[-1] > 0x30:
            raise SystemExit("la nota cita 0x%04X, que no tiene pareja: %s" % (a, que))
        return p[ant[-1]] + a - ant[-1]

    def cita(k):
        a = int(k.group(), 16)
        suyo = 0xAF00 <= a < 0xB578 or 0xCB00 <= a < 0xCF67                # el codigo del motor y sus variables, sin los dibujos
        return "0x%04X" % pasa(a, k.string) if suyo else k.group()
    out = []
    for a, k, t in notas:
        if k == "D":
            f, r = t.split(" ", 1)
            t = "0x%04x %s" % (pasa(int(f, 16) - 1, t) + 1, r)
        out.append((pasa(a, t), k, re.sub(r"0x[A-D][0-9A-F]{3}\b", cita, t)))
    return out


def variables(c):
    v = {}
    for f in ("variables_comun.txt", "variables_%s.txt" % c):
        for ln in lee(f):
            a, n, d = ln.split(" ", 2)
            v[int(a, 16)] = (n, d)
    return v


PARAMS = {0x4102: "fila del cursor", 0x4103: "columna del cursor", 0x4104: "las filas del teclado", 0x410F: "numero de la tecla", 0x4110: "su letra", 0x4111: "cuadros",
          0x4113: "tercer byte de los cuadros", 0x4114: "la semilla", 0x411A: "el resto", 0x411C: "la rutina que decide", 0x411E: "cifras que caben, o 0xC9 al imprimir",
          0x411F: "la base", 0x4121: "que mando", 0x4122: "hay signo menos", 0x4123: "con que tecla acabo", 0x4146: "las cifras tecleadas",
          0xD098: "la Y, o el valor", 0xD099: "la X", 0xD09A: "el puntero", 0xD09C: "cual ha tocado", 0xD09E: "su ficha", 0xD0A0: "el alto",
          0xD0A2: "el ancho", 0xD0A4: "los atributos", 0xD0A6: "los del fondo", 0xD1BC: "el color",
          0xD1B1: "los ceros de delante", 0xD1B2: "en hexadecimal", 0xD1B3: "columnas del tabulador", 0xD1B4: "a la pantalla o al bufer", 0xD1B5: "columnas",
          0xD1B6: "el bufer de patrones", 0xD1B8: "el de colores", 0xD1BA: "su color", 0xD1CB: "el registro 7 del VDP", 0xD1C5: "el registro 1", 0xD1CC: "donde empieza la letra",
          0xD1CE: "la tabla de teclas a letras", 0xD1D0: "la tabla", 0xD218: "los bits de la palanca", 0xD221: "la ranura del BASIC", 0xD222: "la de la RAM"}


# Las cuentas del dibujo (0xB311, y 0xB33C en la segunda parte).
MOTORVARS = {0xB311: "el alto y el ancho del dibujo", 0xB312: "el ancho", 0xB313: "la tabla de lineas", 0xB315: "lo que se suma a la direccion del bufer: 0",
             0xB317: "que parte se ve", 0xB31B: "los caracteres que se saltan", 0xB31D: "el bufer de una linea"}
MOTORV = {}


def nombra(mem, a, va):
    """Que variable toca una instruccion que no lleva comentario."""
    op, n = mem.b(a), mem.t.ilen(a)
    if op in (0x3A, 0x2A, 0x32, 0x22, 0x21, 0x01, 0x11):
        v = mem.t.word(a + 1)
    elif op == 0xED and mem.b(a, 1) in (0x4B, 0x5B, 0x43, 0x53, 0x7B, 0x73) or op in (0xDD, 0xFD) and n == 4 and mem.b(a, 1) in (0x21, 0x2A, 0x22):
        v = mem.t.word(a + 2)
    else:
        return None
    guarda = op in (0x32, 0x22) or op == 0xED and mem.b(a, 1) in (0x43, 0x53) or op in (0xDD, 0xFD) and mem.b(a, 1) == 0x22
    if v in va and v >= 0x4000:
        return (re.sub("^a el ", "al ", "a " + va[v]) if guarda else va[v])
    if guarda and v in mem.dentro:
        return "escribe dentro de la instruccion de 0x%04X" % mem.dentro[v]
    return None


# Las fichas a las que apuntan IX e IY en cada rutina del motor (direcciones de la primera parte).
CAJA = {0: "la Y de la caja", 1: "su X", 4: "cual es", 8: "su alto", 10: "su ancho"}
FICHA = {0: "su clase", 1: "su Y", 2: "su X", 3: "su alto", 4: "su ancho"}
DIB = {0: "la linea", 1: "las lineas que se ven", 2: "la columna", 3: "los caracteres que se ven", 4: "los que se saltan"}
VOZ = {0: "en marcha", 1: "la espera", 2: "por donde va el efecto", 3: "por donde va el efecto", 4: "la mascara que abre su ruido", 5: "la que lo cierra",
       6: "el registro de su periodo", 7: "el de su volumen"}
CAMPOS = [(0xB234, 0xB30D, FICHA, CAJA), (0xB382, 0xB4E0, {0: "la Y", 1: "la X"}, DIB), (0xB4E0, 0xB52F, {0: "la direccion de la linea"}, DIB),
          (0xB52F, 0xB541, {}, {0: "el dibujo", 3: "su mascara"}), (0xCB6E, 0xCBE8, {0: "el atributo de este caracter"}, {0: "su color del MSX"}), (0xCE75, 0xCF49, {}, VOZ)]


def campo(mem, a, de_a):
    """La ficha que toca un ld con IX o IY en el motor."""
    if mem.b(a) not in (0xDD, 0xFD) or mem.t.ilen(a) != 3 and mem.b(a, 1) != 0x36:
        return None
    x = de_a.get(a)
    for ini, fin, ix, iy in CAMPOS:
        if x is not None and ini <= x < fin:
            t = (ix if mem.b(a) == 0xDD else iy).get(mem.b(a, 2))
            return t and (re.sub("^a el ", "al ", "a " + t) if 0x70 <= mem.b(a, 1) < 0x78 or mem.b(a, 1) == 0x36 else t)
    return None


def etiquetas(mem, con):
    """Las etiquetas sin nombre: el de la rutina que las precede y un numero."""
    usados, base, n = set(con.values()), None, 0
    for a in mem.ins:
        if a in con:
            base, n = con[a], 0
        elif a in mem.ent and base:
            n += 1
            while "%s_%d" % (base, n) in usados:
                n += 1
            con[a] = "%s_%d" % (base, n)
            usados.add(con[a])


def sueltos(mem, notas):
    """Los textos de los print y los ret de mas que deja el compilador."""
    hechos = [(a, int(t.split()[0], 16)) for a, k, t in notas if k == "D"]
    out = []
    for k, a, b in mem.bl:
        if k != "d" or any(x < b and a < y for x, y in hechos):
            continue
        d = mem.m[a - mem.org:b - mem.org]
        if a in mem.par and mem.par[a] == b:
            t = d[:-1].decode("latin1")
            out.append((a, "D", "0x%04x texto_%04x El texto, hasta el 0: %s" % (b, a, '"%s"' % t if t.strip() else "%d espacios" % len(t))))
        elif d == b"\xC9":
            out.append((a, "D", "0x%04x ret_%04x Un ret de mas que deja el compilador" % (b, a)))
    return out


def junta(mem, notas, va, de_a):
    """Lo de mano, mas lo que se saca solo. Devuelve {modulo: lineas}."""
    com = {a: t for a, k, t in notas if k == "C"}
    con = {}
    for a, k, t in notas:
        if k == "L":
            if t in con.values() and con.get(a) != t:
                raise SystemExit("etiqueta repetida: " + t)
            con[a] = t
    notas = [x for x in notas if x[1] not in "CL"] + sueltos(mem, notas)
    fin = FIN_BASIC.get(mem.cara, 0)
    etiquetas(mem, con)
    if fin:
        b = basic.Basic(mem.m, 0, {"entries": sorted(mem.ent), "params": sorted(mem.par.items()), "blocks": sorted(mem.bl, key=lambda x: x[1])},
                        {a: n for a, (n, _d) in va.items()}, con)
        for _ini, pc, t in b.sentencias(0x41A0, fin):
            com[pc] = t + ("; " + com[pc] if pc in com else "")
    largo = {a: "%s: %s" % (n, d) for a, (n, d) in va.items()}
    for a in mem.ins:
        if a not in com:
            t = nombra(mem, a, {**largo, **PARAMS, **MOTORV} if not a < fin else largo) or campo(mem, a, de_a)
            if t:
                com[a] = t
    out = {n: [] for n in mem.mods}
    for a, k, t in notas:
        n = mem.modulo(a, t) if not t.split(" ")[1:2] == ["resto_ce20"] else "biblioteca_" + mem.cara
        if n != "rotulos" or mem.cara == "a":
            out[n].append((a, k, t))
    for a, t in con.items():
        out[mem.modulo(a, t)].append((a, "L", t))
    for a, t in com.items():
        out[mem.modulo(a, t)].append((a, "C", t))
    # los nombres de los otros listados de la misma parte a los que se llama o se salta desde este
    for n in mem.mods:
        a0, b0 = mem.sitio[n]
        for a in mem.ins:
            if a0 <= a < b0 and mem.modulo(a) == n and mem.t.ilen(a) == 3 and mem.b(a) in (0xCD, 0xC3, 0xC2, 0xCA, 0xD2, 0xDA, 0xC4, 0xCC):
                v = mem.t.word(a + 1)
                if v in con and mem.modulo(v) != n:
                    out[n].append((v, "L", con[v]))
    return out


def main():
    M = {c: Memoria(c) for c in "pab"}
    motor = reparte(lee("motor.mano"), M["a"], "motor")
    bib = lee("biblioteca.mano")
    for c, mem in M.items():
        va = variables(c) if c != "p" else {}
        if c == "p":
            notas = reparte(lee("pantalla.mano"), mem, "pantalla")
        else:
            notas = reparte(bib, mem, "biblioteca") + reparte(lee("biblioteca_%s.mano" % c), mem, "biblioteca_" + c)
            notas += motor if c == "a" else traduce(motor, M["a"], mem)
            notas += reparte(lee("rotulos.mano"), mem, "rotulos") if c == "a" else []
            mias = reparte(lee("parte_%s.mano" % c), mem, "parte_" + c)
            pisa = {(a, k) for a, k, _t in mias if k in "CLF"}
            notas = [x for x in notas if (x[0], x[1]) not in pisa] + mias
        de_a = {} if c == "p" else {a: a for a in mem.ins} if c == "a" else {y: x for x, y in pareja(M["a"], mem).items()}
        MOTORV.clear()
        if c != "p":
            MOTORV.update({a + (0x2B if c == "b" else 0): t for a, t in MOTORVARS.items()})
        for n, L in junta(mem, notas, va, de_a).items():
            if n == "rotulos" and c == "b":
                continue
            vistos, fin = set(), []
            for a, k, t in sorted(L, key=lambda x: ("LCDFB".index(x[1]), x[0])) if n != "x" else L:
                if (a, k) in vistos and k in "LCF":
                    continue
                vistos.add((a, k))
                fin.append("%s 0x%04x %s" % (k, a, t))
            with open(os.path.join(S, n + ".notes"), "w", encoding="utf-8", newline="\n") as f:
                f.write("# Generado por tools/anota.py a partir de src/*.mano. No se edita.\n" + "\n".join(fin) + "\n")


if __name__ == "__main__":
    main()
