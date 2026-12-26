#!/usr/bin/env python3
"""Traza cada parte del juego con sus cuatro trozos puestos en su sitio, porque se llaman unos a otros, y reparte el resultado.

Las semillas son las de src/<modulo>.entries. Sale work/<modulo>.trace.json por listado, y work/une_a.json y work/une_b.json con todo junto.
La biblioteca no salta a los programas; los rotulos son iguales en las dos partes (en la segunda van dos bytes mas arriba).
"""
import json
import os
import re
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
from modulos import MODULOS, W, memoria, modulos  # noqa: E402
from z80trace import Tracer  # noqa: E402


def lee(n, ext):
    r = os.path.join(RAIZ, "src", n + ext)
    if not os.path.exists(r):
        return []
    with open(r, encoding="utf-8") as f:
        return [x for x in (ln.split("#")[0].split() for ln in f) if x]


def traza(raw, org, nombres, fuera=()):
    sem, saltos, nc = [], {}, list(fuera)
    for n in nombres:
        for p in lee(n, ".entries"):
            if p[0] == "!skip":
                saltos[int(p[1], 0)] = p[2]
            else:
                sem.append(int(p[0], 0))
        nc += [(int(p[0], 0), int(p[1], 0)) for p in lee(n, ".nocode")]
    t = Tracer(raw, org, rst_follow=False, nocode=nc, saltos=saltos)
    t.trace(sem)
    return t


def corta(t, org, largo, desde=0):
    """La parte de la traza que cae en un listado. Lo de antes de `desde` lo tapa en la memoria otro listado: aqui son datos."""
    fin = org + largo
    bl = [["d", org, desde]] if desde > org else []
    ini, org = org, max(org, desde)
    for k, a, b in t.blocks():
        a, b = max(a, org), min(b, fin)
        if a < b and bl and bl[-1][0] == k:
            bl[-1][2] = b
        elif a < b:
            bl.append([k, a, b])
    assert bl[0][1] == ini and bl[-1][2] == fin
    n = sum(b - a for k, a, b in bl if k == "c")
    ins = [a for a in t.starts if org <= a < fin]
    return {"report": {"code_bytes": n, "data_bytes": largo - n, "coverage": n / largo, "instructions": len(ins)},
            "entries": sorted(a for a in t.entries if org <= a < fin), "blind": [[hex(a), k] for a, k in t.blind if org <= a < fin],
            "params": [[a, b] for a, b in t.params if org <= a < fin], "blocks": bl}


def guarda(n, d):
    with open(os.path.join(W, n + ".json"), "w", encoding="utf-8") as f:
        json.dump(d, f, indent=1)


def main():
    for n in ("pantalla", "a", "b"):
        if n == "pantalla":
            with open(os.path.join(W, "pantalla.raw"), "rb") as f:
                raw = f.read()
            partes, org = [n], MODULOS[n][4]
            t = traza(raw, org, partes)
        else:
            m, ok = memoria(n)
            huecos = [(k.start(), k.end()) for k in re.finditer(b"\0+", bytes(ok))]
            partes, org = modulos(n), 0
            t = traza(bytes(m), 0, partes, huecos)
            guarda("une_" + n, corta(t, 0, 65536))
        if t.rechazados:
            raise SystemExit("semillas dentro de datos: " + " ".join(hex(a) for a in t.rechazados))
        for p in partes:
            o = MODULOS[p][4]
            with open(os.path.join(W, p + ".raw"), "rb") as f:
                largo = len(f.read())
            d = corta(t, o, largo, 0xD09A if p[:4] == "bibl" else 0)
            guarda(p + ".trace", d)
            r = d["report"]
            print("  %-13s %5d bytes de codigo de %5d, %4d instrucciones; saltos indirectos: %s"
                  % (p, r["code_bytes"], largo, r["instructions"], " ".join(a for a, _k in d["blind"]) or "ninguno"))


if __name__ == "__main__":
    main()
