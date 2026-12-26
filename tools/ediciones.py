#!/usr/bin/env python3
"""Compara los ficheros BIN de estas dos cintas con los de otras (.cas o .tsx), por bytes y por textos. Solo lee.

Uso: ediciones.py fichero...
"""
import os
import re
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CAS = bytes.fromhex("1fa6debacc137d74")


def bins(datos):
    """[(principio, fin, arranque, contenido)] de cada BIN: la cabecera de BLOAD va detras de diez 0xD0 y un nombre de seis letras."""
    out = []
    for m in re.finditer(b"\xd0{10}.{6}", datos, re.S):
        for q in range(m.end(), m.end() + 200):                # en un .cas hay relleno y otra marca; en un .tsx, la cabecera del bloque
            i, f, e = (datos[q + 2 * k] | datos[q + 2 * k + 1] << 8 for k in range(3))
            if (i, f) in ((0x9E98, 0xBAFF), (0x8B0A, 0xD9B7), (0x906A, 0xD099)) or (0x8000 <= i < f < 0xE400 and datos[q - 8:q] == CAS):
                out.append((i, f, e, datos[q + 6:q + 7 + f - i]))
                break
    return out


def textos(d):
    return set(x.decode("latin1").strip() for x in re.findall(rb"[ -Z]{5,}", d) if re.search(rb"[A-Z]{4}", x))


def main():
    propias = {c: bins(open(os.path.join(RAIZ, "gameover_%s.tsx" % c), "rb").read()) for c in "ab"}
    for f in sys.argv[1:]:
        with open(f, "rb") as h:
            d = h.read()
        print("\n" + os.path.basename(f), len(d))
        for i, fi, e, cont in bins(d):
            mejor = None
            for c, b in propias.items():
                for k, x in enumerate(b):
                    if x[:2] == (i, fi):
                        n = [q for q in range(min(len(cont), len(x[3]))) if cont[q] != x[3][q]]
                        if mejor is None or len(n) < len(mejor[2]):
                            mejor = (c, k, n)
            if not mejor:
                print("  %04X-%04X,%04X  sin pareja; textos: %s" % (i, fi, e, sorted(textos(cont))[:12]))
                continue
            c, k, n = mejor
            print("  %04X-%04X,%04X  como el BIN %d de la cara %s: %s" % (i, fi, e, k + 1, c, "IGUAL" if not n else "%d bytes distintos" % len(n)))
            if n and len(n) < 6000:
                tr, a = [], n[0]
                for p, q in zip(n, n[1:] + [10 ** 9]):
                    if q - p > 8:
                        tr.append((a, p))
                        a = q
                print("     tramos (direccion de carga):", " ".join("%04X-%04X" % (i + a, i + b) for a, b in tr[:30]), "..." if len(tr) > 30 else "")
            t0, t1 = textos(propias[c][k][3]), textos(cont)
            if t0 != t1:
                print("     textos que faltan:", sorted(t0 - t1)[:14], "\n     textos nuevos:", sorted(t1 - t0)[:14])


if __name__ == "__main__":
    main()
