"""Los listados de las dos cintas: nombre -> (bloque de la cinta, desde, hasta, org).

Cada cara trae tres BIN sin nombre propio (go, go1 y go1; en la cara B, go, go2 y go2): la pantalla de carga y dos trozos del juego.
Los dos trozos arrancan en 0x8FC0. La primera vez el programa lleva a la RAM de la pagina 1 lo que hay de 0x8FC0 a 0xCE1F y vuelve al
BASIC; la segunda, con el otro trozo ya cargado encima, copia los rotulos a 0xDFEA y empieza. Cada listado va donde se ejecuta o se lee.
desde y hasta son posiciones dentro del BIN, sin contar la cabecera de seis bytes.
"""
import json
import os

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.path.join(RAIZ, "work")

MODULOS = {
    "pantalla":     ("a", 11, 0, None, 0x9E98),
    "rotulos":      ("a", 13, 0, 0x04B6, 0xDFEA),
    "programa_a":   ("a", 13, 0x04B6, 0x4316, 0x41A0),
    "programa_b":   ("b", 9, 0x04B6, 0x4316, 0x41A0),
    "biblioteca_a": ("a", 13, 0x4316, None, 0xCE20),
    "biblioteca_b": ("b", 9, 0x4316, None, 0xCE20),
    "motor_a":      ("a", 15, 0, None, 0x906A),
    "motor_b":      ("b", 11, 0, None, 0x906A),
}
# Los BIN de cada cara: nombre en la cinta, carga, fin, arranque y los listados que lo forman.
FICHEROS = {c: [("go    ", 0x9E98, 0xBAFF, 0x9E98, ["pantalla"]),
                ("go%d   " % n, 0x8B0A, 0xD9B7, 0x8FC0, ["rotulos", "programa_" + c, "biblioteca_" + c]),
                ("go%d   " % n, 0x906A, 0xD099, 0x8FC0, ["motor_" + c])] for c, n in (("a", 1), ("b", 2))}
BASIC = {"a": b"Game_1", "b": b"Game_2"}
SHA = {"a": "a4dd9bd24be5f96300cfd64b8ac77a30c1393689c8c730dcd7de536886e14056",
       "b": "97825b426fe70132f8b507a1d5d647a6f2fe92ebc12e156a047ec178d5ef0cc6"}


def modulos(cara):
    """Los listados que estan en la memoria mientras se juega esa parte."""
    return ["programa_" + cara, "motor_" + cara, "biblioteca_" + cara, "rotulos"]


def memoria(cara):
    """(64 KB, cuales vienen de la cinta): la memoria con los dos BIN del juego cargados y ya repartidos por su sitio."""
    m, ok = bytearray(65536), bytearray(65536)
    for n in ("biblioteca_" + cara, "motor_" + cara, "programa_" + cara, "rotulos"):      # el segundo BIN pisa el final del primero
        org = MODULOS[n][4]
        with open(os.path.join(W, n + ".raw"), "rb") as f:
            d = f.read()
        if n == "rotulos" and cara == "b":
            org += 2                                                                     # 0x41C3: la segunda parte los copia a 0xDFEC
        m[org:org + len(d)] = d
        ok[org:org + len(d)] = b"\1" * len(d)
    return m, ok


def traza(n):
    with open(os.path.join(W, n + ".trace.json"), encoding="utf-8") as f:
        return json.load(f)
