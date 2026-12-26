#!/usr/bin/env python3
"""Vuelve a leer como BASIC el codigo que dejo un compilador de BASIC.

El programa de cada parte (0x41A0-0x6E2B en la primera, 0x41A0-0x6EED en la segunda) no esta escrito a mano: sale de un compilador, y cada sentencia deja siempre la misma
forma: `ld hl,X / ex de,hl / ld a,V / ld (de),a` es un POKE, `ld a,(v) / ld e,a / ld a,N / cp e / jp z,L` un IF, etc.
Aqui se siguen los registros con valores simbolicos y, en cada instruccion que tiene un efecto, se escribe la sentencia.

Uso: basic.py binario org traza.json variables.txt etiquetas.notes [desde hasta]
Como modulo: sentencias(...) da una lista (principio, direccion del efecto, texto).
"""
import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from z80trace import Tracer  # noqa: E402


def variables(path):
    v = {}
    if path and os.path.exists(path):
        with open(path, encoding="utf-8") as f:
            for ln in f:
                ln = ln.split("#")[0].split()
                if len(ln) >= 2:
                    v[int(ln[0], 0)] = ln[1]
    return v


def etiquetas(path):
    v = {}
    if path and os.path.exists(path):
        with open(path, encoding="utf-8") as f:
            for ln in f:
                p = ln.split()
                if p[:1] == ["L"]:
                    v[int(p[1], 0)] = p[2]
    return v


def num(x):
    return isinstance(x, int)


class Basic:
    def __init__(self, raw, org, traza, varis, etis):
        self.d, self.org, self.v, self.e = raw, org, varis, etis
        self.t = Tracer(raw, org)
        self.starts = set()
        self.saltos = set(traza["entries"])
        par = [(a, b) for a, b in traza["params"]]
        self.par = dict(par)
        for k, a, b in traza["blocks"]:
            if k != "c":
                continue
            while a < b:
                self.starts.add(a)
                n = self.t.ilen(a)
                if not n:
                    break
                a += n

    def mem(self, a, w=False):
        if num(a):
            return self.v.get(a) or ("%s[%04X]" % ("W" if w else "", a))
        return "%s(%s)" % ("DEEK" if w else "PEEK", self.s(a))

    def s(self, x):
        if num(x):
            if x in self.v and x >= 0x4000:
                return "&" + self.v[x]
            return "0x%04X" % x if x > 0x3FFF else str(x)
        return x

    def entre(self, x):
        x = self.s(x)
        return "(%s)" % x if " " in x and not (x[0] == "(" and x[-1] == ")" and x.count("(") == 1) else x

    def eti(self, a):
        return self.e.get(a) or "L_%04X" % a

    def suma(self, a, b):
        if num(a) and num(b):
            return (a + b) & 0xFFFF
        if a == 0:
            return b
        if b == 0:
            return a
        k = re.match(r"^(.*) \+ (\d+)$", a) if num(b) and isinstance(a, str) else None
        if k and "(" not in k.group(1)[:1]:
            return "%s + %d" % (k.group(1), int(k.group(2)) + b)
        return "%s + %s" % (self.s(a), self.s(b))

    def par16(self, h, l):
        if h == 0:
            return l
        if num(h) and num(l):
            return h << 8 | l
        if isinstance(h, tuple) or isinstance(l, tuple):
            return "?"
        return "(%s,%s)" % (self.s(h), self.s(l))

    def sentencias(self, desde=None, hasta=None):
        out = []
        r = {}
        ini = None

        def reset():
            nonlocal r
            r = {k: "?" for k in ("a", "hl", "de", "bc", "ce", "h16")}
            r["cmp"] = None

        reset()
        pcs = sorted(x for x in self.starts if (desde or 0) <= x < (hasta or 0x10000))
        D = lambda a: self.d[a - self.org]
        W = lambda a: D(a) | D(a + 1) << 8
        cur = None
        for pc in pcs:
            if pc in self.saltos or cur != pc:
                reset()
                ini = None
            if ini is None:
                ini = pc
            op, n = D(pc), self.t.ilen(pc)
            cur = pc + n
            txt = None
            if op == 0x21: r["hl"] = W(pc + 1)
            elif op == 0x11: r["de"] = W(pc + 1)
            elif op == 0x01: r["bc"] = W(pc + 1)
            elif op == 0x2A: r["hl"] = self.mem(W(pc + 1), True)
            elif op == 0x3A: r["a"] = self.mem(W(pc + 1))
            elif op == 0x3E: r["a"] = D(pc + 1)
            elif op == 0x0E: r["bc"] = ("c", D(pc + 1))
            elif op == 0x7C: r["a"] = ("h", r["hl"])
            elif op == 0xB5 and isinstance(r["a"], tuple): r["cmp"] = (r["a"][1], 0)
            elif op == 0xFE: r["cmp"] = (r["a"], D(pc + 1))
            elif op == 0x26: r["hl"] = r["hl"][1] if isinstance(r["hl"], tuple) else r["hl"]
            elif op == 0xEB: r["hl"], r["de"] = r["de"], r["hl"]
            elif op == 0x5F: r["de"] = ("e", r["a"])
            elif op == 0x57: r["de"] = ("d", r["a"], r["de"][1] if isinstance(r["de"], tuple) else r["de"])
            elif op == 0x6E: r["hl"] = ("l", self.mem(r["hl"]))
            elif op == 0x7E: r["a"] = self.mem(r["hl"]); r["dk"] = r["hl"]
            elif op == 0x4E: r["bc"] = ("c", self.mem(r["hl"]))
            elif op == 0x66: r["h16"] = r.get("dk")
            elif op == 0x6F: r["hl"] = self.mem(r["h16"], True) if r["h16"] not in ("?", None) else r["a"]; r["h16"] = "?"
            elif op == 0x23:
                r["hl"] = self.suma(r["hl"], 1) if not isinstance(r["hl"], tuple) else "?"
            elif op == 0x13: r["de"] = self.suma(r["de"], 1) if not isinstance(r["de"], tuple) else "?"
            elif op == 0x09: r["hl"] = self.suma(r["hl"], r["bc"])
            elif op == 0x81: r["a"] = self.suma(r["a"], r["bc"][1] if isinstance(r["bc"], tuple) else "?")
            elif op == 0x91: r["a"] = "%s - %s" % (self.s(r["a"]), self.s(r["bc"][1] if isinstance(r["bc"], tuple) else "?"))
            elif op == 0xAF: r["a"] = 0
            elif op == 0x7B: r["a"] = "lo(%s)" % self.s(r["de"] if not isinstance(r["de"], tuple) else r["de"][1])
            elif op == 0x7D: r["a"] = "lo(%s)" % self.s(r["hl"]) if not isinstance(r["hl"], tuple) else "?"
            elif op in (0xB1, 0xA1):
                r["a"] = "(%s %s %s)" % (self.s(r["a"]), "OR" if op == 0xB1 else "AND", self.s(r["bc"][1] if isinstance(r["bc"], tuple) else "?"))
            elif op == 0xB7: r["cmp"] = (r["a"], 0)
            elif op == 0xBB: r["cmp"] = (r["a"], r["de"][1] if isinstance(r["de"], tuple) else r["de"])
            elif op == 0xBE: r["cmp"] = (r["a"], self.mem(r["hl"]))
            elif op == 0x32:
                txt = "%s = %s" % (self.mem(W(pc + 1)), self.s(r["a"]))
                if not num(r["a"]): r["a"] = self.mem(W(pc + 1))
            elif op == 0x22:
                txt = "%s = %s" % (self.mem(W(pc + 1), True), self.s(r["hl"]))
                if not num(r["hl"]): r["hl"] = self.mem(W(pc + 1), True)
            elif op == 0x12:
                a = r["de"]
                txt = "POKE %s, %s" % (self.s(a) if not num(a) else "0x%04X%s" % (a, " (%s)" % self.v[a] if a in self.v else ""), self.s(r["a"]))
            elif op == 0x77: txt = "POKE %s, %s" % (self.s(r["hl"]), self.s(r["a"]))
            elif op == 0x34: txt = "%s = %s + 1" % (self.mem(r["hl"]), self.mem(r["hl"]))
            elif op == 0x35: txt = "%s = %s - 1" % (self.mem(r["hl"]), self.mem(r["hl"]))
            elif op == 0xDF: txt = "PRINT CHR$(%s)" % self.s(r["a"])
            elif op == 0xED:
                o2 = D(pc + 1)
                if o2 == 0x5B: r["de"] = self.mem(W(pc + 2), True)
                elif o2 == 0x4B: r["bc"] = self.mem(W(pc + 2), True)
                elif o2 == 0x52: r["cmp"] = (r["hl"], r["de"]); r["hl"] = "%s - %s" % (self.s(r["hl"]), self.s(r["de"]))
                elif o2 == 0x42: r["hl"] = "%s - %s" % (self.s(r["hl"]), self.s(r["bc"]))
                elif o2 == 0x53:
                    de = r["de"]
                    if W(pc + 2) == 0x4102 and isinstance(de, tuple) and de[0] == "d":
                        txt = "LOCATE columna %s, fila %s" % (self.s(de[1]), self.s(de[2]))
                    else:
                        txt = "%s = %s" % (self.mem(W(pc + 2), True), self.s(de) if not isinstance(de, tuple) else "?")
                elif o2 == 0xB0: txt = "MUEVE %s bytes de %s a %s" % tuple(self.s(r[k]) if not isinstance(r[k], tuple) else "?" for k in ("bc", "hl", "de"))
                else: txt = "ed %02x" % o2
            elif op == 0xCB:
                txt = "cb %02x a=%s" % (D(pc + 1), self.s(r["a"]) if not isinstance(r["a"], tuple) else "?")
            elif op == 0xCD:
                t = W(pc + 1)
                hl = "hl=" + (self.s(r["hl"]) if not isinstance(r["hl"], tuple) else "?")
                a = "a=" + (self.s(r["a"]) if not isinstance(r["a"], tuple) else "?")
                bc = "bc=" + (self.s(r["bc"]) if not isinstance(r["bc"], tuple) else "?")
                if t in (0xD16C, 0xD724):
                    r["hl"] = "%s * %s" % (self.entre(r["hl"]), self.entre(r["bc"])); continue
                if t == 0xD17B:
                    r["a"] = "INKEY(%s)" % self.s(r["a"]); r["hl"] = r["a"]; continue
                if t == 0xD17E:
                    r["a"] = "RND"; r["hl"] = "RND"; continue
                if t == 0xD172:
                    r["hl"] = "%s / %s" % (self.entre(r["hl"]), self.entre(r["bc"])); continue
                if t == 0xD16F:
                    r["a"] = "%s * %s" % (self.entre(r["a"]), self.entre(r["bc"][1] if isinstance(r["bc"], tuple) else "?")); continue
                if t == 0xD175:
                    r["a"] = "%s / %s" % (self.entre(r["a"]), self.entre(r["bc"][1] if isinstance(r["bc"], tuple) else "?")); continue
                if t == 0xD199:
                    f = self.par[cur]
                    txt = 'PRINT "%s"' % bytes(self.d[cur - self.org:f - 1 - self.org]).decode("latin1")
                    cur = f
                elif t == 0xD184: txt = "FILL desde %s, %s bytes" % (self.s(r["hl"]), self.s(r["bc"]))
                elif t == 0xD193: txt = "DOKE %s, %s" % (self.s(r["de"]) if not isinstance(r["de"], tuple) else "?", self.s(r["hl"]) if not isinstance(r["hl"], tuple) else "?")
                elif t == 0xD19C: txt = "PRINT %s" % (self.s(r["hl"]) if not isinstance(r["hl"], tuple) else "?")
                elif t == 0xD19F: txt = "PRINT %s" % self.s(r["a"])
                elif t == 0xD196: txt = "PAUSE %s" % self.s(r["a"])
                elif t == 0xD181: txt = "BORDER %s" % self.s(r["a"])
                else:
                    ex = [x for x in (a, hl, bc) if "?" not in x]
                    txt = "GOSUB %s%s" % (self.eti(t), "   (%s)" % ", ".join(ex) if ex and t >= 0xD000 else "")
                for k in ("a", "hl", "de", "bc"):
                    r[k] = "?"
            elif op == 0xC3: txt = "GOTO %s" % self.eti(W(pc + 1))
            elif op == 0x18: txt = "GOTO %s" % self.eti(cur + (D(pc + 1) ^ 128) - 128)
            elif op == 0xC9: txt = "RETURN"
            elif op in (0xC2, 0xCA, 0xD2, 0xDA, 0xEA, 0xFA, 0xF2, 0xE2):
                x, y = r["cmp"] or ("?", "?")
                x = self.s(x) if not isinstance(x, tuple) else self.s(x[1])
                y = self.s(y) if not isinstance(y, tuple) else self.s(y[1])
                # se escribe la variable delante
                sg = {0xC2: "<>", 0xCA: "=", 0xD2: ">=", 0xDA: "<"}.get(op, "?%02x" % op)
                if num(r["cmp"][0] if r["cmp"] else "?"):
                    x, y = y, x
                    sg = {">=": "<=", "<": ">"}.get(sg, sg)
                txt = "IF %s %s %s GOTO %s" % (x, sg, y, self.eti(W(pc + 1)))
                out.append((ini, pc, txt)); ini = cur
                continue
            elif op in (0x00,): pass
            else:
                txt = "op %02x" % op
            if txt:
                out.append((ini, pc, txt))
                ini = None if False else cur
        return out


def main():
    raw = open(sys.argv[1], "rb").read()
    b = Basic(raw, int(sys.argv[2], 0), json.load(open(sys.argv[3])), variables(sys.argv[4]), etiquetas(sys.argv[5]))
    rng = [int(x, 16) for x in sys.argv[6:8]] or [None, None]
    for ini, pc, t in b.sentencias(*rng):
        for x in range(ini, ini + 1):
            if x in b.saltos:
                print("%s:" % b.eti(x))
        print("  %04X  %s" % (ini, t))


if __name__ == "__main__":
    main()
