#!/usr/bin/env python3
"""Los efectos de sonido de Game Over: se ejecuta la rutina de sonido del juego (A 0xCE44, B 0x6F5E), se apunta lo que escribe en el PSG cuadro a
cuadro y se sintetiza. Se piden como los pide el programa: voz, efecto y ritmo (tools/formatos.py, EFECTOS). No hay ninguna musica: la
interrupcion solo lleva estas tres voces, y nadie mas escribe en el PSG.

Los que duran menos de seis decimas llevan silencio detras hasta llegar a ellas.

Uso: sonidos.py carpeta
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from formatos import EFECTOS, parte  # noqa: E402
from maquina import CUADRO, HZ  # noqa: E402
from partida import Juego  # noqa: E402

TOCA, RITMO, VOCES = {"a": 0xCE44, "b": 0x6F5E}, {"a": 0xCE47, "b": 0x6F61}, {"a": 0xCF4F, "b": 0x7069}


def por_cuadros(log, t0, t1):
    out = [[] for _ in range(int((t1 - t0) // CUADRO) + 1)]
    for t, r, v in log:
        if t0 <= t <= t1:
            out[int((t - t0) // CUADRO)].append((r, v))
    return out


def efecto(cara, a, voz, ritmo):
    """[escrituras en el PSG por cuadro] de un efecto, con el resto del juego parado."""
    g = Juego(cara)
    g.mem[0xD098], g.mem[0xD099] = voz, 0
    g.mem[0xD09A], g.mem[0xD09B] = a & 255, a >> 8
    g.mem[RITMO[cara]] = ritmo
    g.mem[0xFF00], g.mem[0xFF01] = 0x18, 0xFE                  # jr a si mismo: solo queda la interrupcion
    g.llama(TOCA[cara])
    g.z.pc = 0xFF00
    g.sonido()
    t0 = g.ciclos
    for _ in range(2000):
        if not g.mem[VOCES[cara] + 8 * voz]:
            break
        g.instrucciones(3000)
    assert not g.mem[VOCES[cara] + 8 * voz], "no acaba"
    return por_cuadros(g.sonido(), t0, g.ciclos)


def todos():
    """[(cara, fichero, direccion, para que, voz, ritmo)]"""
    return [(c, "p%d_%s" % (1 + (c == "b"), n), a, q, v, r) for c in "ab" for a, n, q, v, r in EFECTOS[c]]


def main(c):
    import numpy as np
    from psg_sintesis import MUESTREO, a_mp3, sintetiza
    os.makedirs(c, exist_ok=True)
    for cara, f, a, _q, voz, ritmo in todos():
        cu = efecto(cara, a, voz, ritmo)
        w = sintetiza(cu, hz=HZ / CUADRO, psg0={6: 0x1F, 7: 0xB8})
        largo = len(w)
        w = np.concatenate([w, np.zeros(max(int(0.12 * MUESTREO), int(0.6 * MUESTREO) - largo), np.int16)])
        a_mp3(w, os.path.join(c, f + ".mp3"))
        print("%-22s 0x%04X voz %d ritmo %d  %3d pasos  %5.2f s" % (f, a, voz, ritmo, len(parte(cara).efecto(a)), largo / MUESTREO))


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "work/web/audio")
