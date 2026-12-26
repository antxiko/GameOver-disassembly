"""Lo que dicen los listados, comprobado sin ejecutar el juego. Sin numpy ni PIL."""
import hashlib
import json
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
import monta_cintas  # noqa: E402
import pintor as P  # noqa: E402
from modulos import MODULOS, SHA, memoria  # noqa: E402

A, B = F.parte("a"), F.parte("b")


def lee(*p):
    with open(os.path.join(RAIZ, *p), encoding="utf-8") as f:
        return f.read()


def crudo(m):
    with open(os.path.join(RAIZ, "work", m + ".raw"), "rb") as f:
        return f.read()


class Cinta(unittest.TestCase):
    def test_las_dos_cintas_se_montan(self):
        """Con los ficheros y los metadatos sale el sha256 de cada original. make verify lo hace con lo reensamblado."""
        import shutil
        import tempfile
        d = tempfile.mkdtemp(dir=os.path.join(RAIZ, "work"))
        try:
            for m in MODULOS:
                with open(os.path.join(d, m + ".bin"), "wb") as f:
                    f.write(crudo(m))
            for c in "ab":
                self.assertEqual(hashlib.sha256(monta_cintas.monta(c, d)).hexdigest(), SHA[c])
        finally:
            shutil.rmtree(d)

    def test_el_arranque_dos_veces(self):
        """0xD098 es 0 en el primer BIN y no lo es en el segundo: por eso el programa sabe que ya puede empezar."""
        for c in "ab":
            self.assertEqual(crudo("biblioteca_" + c)[0xD098 - 0xCE20], 0)
            self.assertNotEqual(crudo("motor_" + c)[0xD098 - 0x906A], 0)
            self.assertIn(bytes.fromhex("21a041eb21c08f01603eedb0"), crudo("programa_" + c)[:0x50])

    def test_lo_que_comparten_las_dos_caras(self):
        a, b = crudo("biblioteca_a"), crudo("biblioteca_b")
        self.assertEqual([0xCE20 + i for i in range(len(a)) if a[i] != b[i]], [0xCE20, 0xD69A])


class Listados(unittest.TestCase):
    def test_todo_explicado(self):
        for m, (_c, _b, _i, _f, org) in MODULOS.items():
            n = len(crudo(m))
            hecho = bytearray(n)
            for k, a, b in json.loads(lee("work", m + ".trace.json"))["blocks"]:
                if k == "c":
                    hecho[a - org:b - org] = b"\1" * (b - a)
            for ln in lee("src", m + ".notes").splitlines():
                if ln.startswith("D "):
                    a, b = (int(x, 0) for x in ln.split()[1:3])
                    hecho[max(0, a - org):b - org] = b"\1" * (min(b, org + n) - max(a, org))
            self.assertEqual(hecho.count(0), 0, m)

    def test_comentarios(self):
        for m, minimo in (("programa_a", 49), ("programa_b", 49), ("motor_a", 48), ("motor_b", 44), ("biblioteca_a", 43), ("pantalla", 34)):
            ins = [x for x in lee("src", m + ".asm").splitlines() if re.match(r"^\t(?!defb|defw|org).*;[0-9a-f]{4}", x)]
            con = [x for x in ins if re.search(r";[0-9a-f]{4}\s+;", x)]
            self.assertGreaterEqual(100 * len(con) / len(ins), minimo, m)

    def test_ninguna_rutina_llamada_sin_nombre(self):
        for m in MODULOS:
            self.assertEqual(re.findall(r"call L_[0-9A-F]{4}", lee("src", m + ".asm")), [], m)

    def test_ninguna_sentencia_a_medias(self):
        """La traduccion de vuelta al BASIC no deja nada sin entender, menos el numero que devuelve INPUT."""
        for m, n in (("programa_a", 0), ("programa_b", 1)):
            t = re.findall(r"; (?:IF|POKE|DOKE|FILL|MUEVE|GOTO|PRINT|\w+ =)[^\n]*\?", lee("src", m + ".asm"))
            self.assertEqual(len(t), n, t[:5])

    def test_nada_de_otros_juegos(self):
        import glob
        fs = [os.path.join("src", m + ".asm") for m in MODULOS] + [os.path.relpath(f, RAIZ) for f in glob.glob(os.path.join(RAIZ, "src", "*.mano"))]
        for f in fs:
            t = lee(f).lower()
            for q in ("helicoptero", "jinete", "jeep", "37215", "18757", "dustin", "trueno", "basket", "cascada", "moto "):
                self.assertNotIn(q, t, f)


class Datos(unittest.TestCase):
    def test_los_dibujos_van_seguidos(self):
        """Los dibujos con mascara de cada tramo van uno detras de otro, sin huecos."""
        n = 0
        for p, a, fin in ((A, 0x6E5E, 0x7574), (A, 0x906A, 0xA78A), (A, 0xB5A4, 0xCB0E), (B, 0x90BF, 0xA893), (B, 0xB5A1, 0xBDBD), (B, 0xBDBD, 0xCEFB)):
            while a < fin:
                a, n = F.Dibujo(p.m, a).fin, n + 1
            self.assertEqual(a, fin)
        self.assertEqual(n, 191)

    def test_las_pantallas(self):
        """Las piezas de cada pantalla ocupan lo que dice su ficha y van seguidas; las dos listas de colores cuadran con ellas."""
        for p, fin, colores in ((A, 0x7D6D, 0xA974), (B, 0x7A08, 0xAA74)):
            a, q = p.piezas, p.colores
            for n in range(p.pantallas):
                self.assertEqual(p.piezas + p.w(p.indice + 3 * n), a, n)
                self.assertEqual(p.colores + p.w(p.donde_colores + 2 * n), q, n)
                L = p.lista(n)
                a += p.m[p.indice + 3 * n + 2]
                q += len(L)
                for _y, _x, z, _r, _v, _k, _c in L:
                    self.assertLess(z, p.n_dibujos)
            self.assertLessEqual(a, fin)
            self.assertLessEqual(q, colores)

    def test_los_ascensores_van_y_vuelven(self):
        d = {n: b[12] for n in range(23) for k, b in B.objetos_de(n) if k == 2}
        self.assertEqual(d, {5: 17, 17: 5, 7: 11, 11: 7, 9: 13, 13: 9})

    def test_la_clave(self):
        """La primera parte la lleva escrita y la segunda la compara con 0xFFFF (0x4210)."""
        self.assertIn(b"CLAVE ACCESO PLANETA SCKUN 65535\0", crudo("programa_a"))
        self.assertEqual(B.m[0x4210:0x4216], bytes.fromhex("21ffff22b9d9"))

    def test_los_objetos(self):
        self.assertEqual([n for n in range(20) if any(k == 2 for k, _b in A.objetos_de(n))], [0, 1, 2, 3, 4, 6, 7, 8, 9, 11, 12, 13, 14, 15, 16])
        self.assertEqual([n for n in range(23) if any(k == 6 for k, _b in B.objetos_de(n))], [0, 8, 10])
        self.assertEqual([n for n in range(23) if any(k == 7 for k, _b in B.objetos_de(n))], [16])
        self.assertEqual([[n for n in range(23) if c in {q[5] for q in B.lista(n)}] for c in (3, 4, 10, 11)], [[12], [20], [13], [8]])

    def test_el_altavoz_del_spectrum(self):
        """La segunda parte trae una rutina que escribe en el puerto 0xFE, y nadie apunta a ella."""
        m = B.m
        self.assertEqual(bytes(m[0xAC88:0xAC8D]), bytes.fromhex("afd3feee10"))
        self.assertEqual(sum(m[a:a + 2] == b"\xD3\xFE" for a in range(0xAC4F, 0xACFE)), 6)
        for a in range(0x4000, 0xE4A0):
            if not 0xAC4F <= a < 0xAD7B:
                self.assertNotIn(m[a:a + 2], (b"\x4F\xAC", b"\x50\xAC", b"\xCD\x4F"), hex(a))

    def test_los_poke_a_la_rom(self):
        """Los restos de pedir aquellos efectos: ld hl,0 / ex de,hl / ld a,n / ld (de),a."""
        t = lee("src", "programa_b.asm")
        self.assertEqual(sorted(re.findall(r"POKE 0x0000, (\d+)", t)), sorted("4 6 9 9 6 6 6".split()))
        self.assertNotIn("POKE 0x0000", lee("src", "programa_a.asm"))

    def test_solo_un_sitio_escribe_en_el_sonido(self):
        """Un solo call a WRTPSG por parte, y ningun out a los puertos del PSG: no hay musica escondida."""
        for c in "ab":
            t = "\n".join(lee("src", m + ".asm") for m in ("programa_" + c, "motor_" + c, "biblioteca_" + c))
            self.assertEqual(len(re.findall(r"^\tcall 00093h", t, re.M)), 1)
            self.assertEqual(re.findall(r"^\tout \(0a[01]h\)", t, re.M), [])

    def test_restos(self):
        self.assertEqual(A.m[0xB138:0xB13A], b"\xA1\x4A")
        for c in "ab":
            self.assertIn(b"Insert disk with batch file", crudo("biblioteca_" + c))
        # el camino de la muerte acaba justo donde empiezan los dibujos
        self.assertEqual(0xB550 + 2 * 42, 0xB5A4)

    def test_el_numero_sin_signo(self):
        """0xD802: un jr incondicional donde otros juegos llevan jr z."""
        self.assertEqual([p.m[0xD802] for p in (A, B)], [0x18, 0x18])

    def test_el_ruido_cruzado(self):
        """Las mascaras del ruido de la primera y la tercera voz son la una de la otra."""
        for p, v in ((A, 0xCF4F), (B, 0x7069)):
            self.assertEqual([~p.m[v + 8 * k + 4] & 0x38 for k in range(3)], [0x20, 0x10, 0x08])

    def test_la_portada_es_de_spectrum(self):
        p = crudo("pantalla")
        self.assertEqual(len(p) - (0xA000 - 0x9E98), 6912)
        self.assertLess(max(p[0xB800 - 0x9E98:]), 128)

    def test_el_menu_se_dibuja(self):
        self.assertEqual(sum(P.menu("a").pat) != 0, True)


class Material(unittest.TestCase):
    """Lo que se deja para la web. En una copia sin work/web no hay nada que mirar."""

    def test_nada_con_el_mismo_nombre(self):
        """La web junta imagenes y GIF en una carpeta."""
        w = os.path.join(RAIZ, "work", "web")
        if not os.path.isdir(w):
            return
        a, b = (os.listdir(os.path.join(w, d)) for d in ("imagenes", "gif"))
        self.assertEqual({x.rsplit(".", 1)[0] for x in a} & {x.rsplit(".", 1)[0] for x in b}, set())
        self.assertFalse([x for x in a + b if "carga" in x.lower() or "portada" in x.lower()])

    def test_todo_esta_en_el_informe(self):
        if not os.path.isdir(os.path.join(RAIZ, "work", "web")):
            return
        t = lee("work", "INFORME-WEB.md")
        for d in ("imagenes", "gif", "audio"):
            for f in os.listdir(os.path.join(RAIZ, "work", "web", d)):
                if "_pantalla_" not in f:
                    self.assertTrue(f in t, f)


if __name__ == "__main__":
    unittest.main()
