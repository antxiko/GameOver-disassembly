"""Lo que pasa al ejecutar las dos cintas en nuestro emulador, contra lo que dice el listado. Hacen falta la BIOS de un MSX1, gcc, numpy y PIL: si
faltan, estos tests fallan, no se saltan. Donde se escribe en la memoria del juego, se dice."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import coteja  # noqa: E402
import escenas  # noqa: E402
import sonidos  # noqa: E402
from maquina import Maquina  # noqa: E402
from modulos import memoria  # noqa: E402
from partida import BUCLE, MENU, Juego  # noqa: E402

_C = {}


def calco(c):
    if c not in _C:
        k = coteja.partida_entera(c)
        _C[c] = k, k.g.guarda()
    k, estado = _C[c]
    k.g.vuelve(estado)                                         # la memoria del emulador es una para todos
    return k


class Carga(unittest.TestCase):
    def test_las_dos_cintas_se_cargan(self):
        """RUN"CAS:" lee los 44.184 bytes de cada cinta y en la memoria queda lo que dicen los listados."""
        for c, cambia in (("a", {0xAF47, 0xAF4B}), ("b", {0x90BE})):
            g = Maquina().carga(c)
            self.assertEqual(g.leidos, 44184)
            m, ok = memoria(c)
            lin = {"a": 0xB154, "b": 0xB17C}[c]
            dif = {i for i in range(0x41A0, 0xE4A0) if ok[i] and m[i] != g.mem[i]}
            vivos = set(range(lin, lin + 224)) | cambia | set(range(0xCF4F, 0xCF67)) | set(range(0x7069, 0x7081)) | set(range(0xD098, 0xD0F0)) | set(range(0xD1B1, 0xD229))
            vivos |= {0xCE48, 0x6F62, 0xD49B, 0xD49C} | set(range(0xD9B6, 0xD9BB))
            self.assertEqual(dif - vivos, set(), sorted(hex(i) for i in dif - vivos)[:9])
            self.assertEqual(g.w(lin), 0xE4A0)
            self.assertEqual(g.w(lin + 222), 0xE4A0 + 111 * 30)


class Dibujar(unittest.TestCase):
    def test_las_43_pantallas(self):
        """Puntos, atributos y tabla de choques de cada una. Para verlas todas se escribe el numero de pantalla."""
        for c, n in (("a", 20), ("b", 23)):
            self.assertEqual(coteja.pantallas(c), {k: (0, 0, True) for k in range(n)})

    def test_menus_marco_y_marcador(self):
        self.assertEqual(coteja.menus(), {"menu_a": 0, "marco_a": 0, "menu_b": 0, "marco_b": 0})

    def test_las_dos_partidas_dibujadas(self):
        """Cada volcado de las dos partidas enteras, contra lo que sale de dibujar la cinta."""
        for c, v, d in (("a", 800, 7000), ("b", 1200, 8000)):
            k = calco(c)
            self.assertEqual(k.mal, [])
            self.assertGreater(k.volcados, v)
            self.assertGreater(k.dibujos, d)


class Partidas(unittest.TestCase):
    def test_la_primera_se_acaba(self):
        g = calco("a").g
        for _ in range(200):
            if g.vuelta() != "bucle":
                break
        self.assertEqual((g.pantalla, g.terminada, g.robots, g.bestiaMuerta), (19, 1, 0, 1))
        self.assertEqual(g.z.pc, 0xD7C7)                       # espera una tecla con la clave en la pantalla

    def test_la_segunda_se_acaba(self):
        g = calco("b").g
        for _ in range(300):
            if g.vuelta() != "bucle":
                break
        self.assertEqual((g.pantalla, g.jefeMuerto), (22, 1))
        self.assertGreaterEqual(g.golpesJefe, 100)
        self.assertEqual(g.z.pc, 0xD7C7)

    def test_los_puntos_del_jefe_se_pierden(self):
        """0x63EF: cien por golpe en una variable aparte; el marcador no se mueve."""
        g = calco("b").g
        self.assertEqual(g.palabra("puntosPerdidos"), 100 * g.golpesJefe)


class Clave(unittest.TestCase):
    def test_que_claves_valen(self):
        """65535 y -1 son el mismo numero de dieciseis bits. Con la clave dada, el 3 empieza la partida."""
        for t, vale in (("65535", True), ("-1", True), ("12345", False), ("0", False), ("65534", False)):
            g = Juego("b")
            self.assertEqual(g.da_clave(t), vale, t)
            self.assertEqual(g.faltaClave, 0 if vale else 1)

    def test_la_clave_en_hexadecimal(self):
        """La tecla que la tabla de 0xD1D0 lee como & cambia a base 16 (0xD658): FFFF tambien abre."""
        g = Juego("b")
        g.pulsa("4")
        g.hasta_pc(0x5C15)
        g.pulsa()
        for c in (bytes(g.mem[0xD1D0:0xD218]).index(b"&"), "f", "f", "f", "f"):
            g.hasta_pc(0xD7D4)
            g.pulsa(c)
            g.hasta_pc(0xD6BD, 0xD676)
            g.pulsa()
        self.assertEqual(g.hasta_pc(0x5C28, 0x5C81), 0x5C28)

    def test_sin_clave_no_se_juega(self):
        g = Juego("b")
        g.pulsa("3")
        for _ in range(5):
            g.hasta_pc(MENU["b"])
        self.assertEqual(g.faltaClave, 1)
        self.assertNotEqual(g.mem[BUCLE["b"]], 0)


class Reglas(unittest.TestCase):
    def test_el_salto(self):
        """0x47DC: diez vueltas, 20 lineas de alto y 20 medios caracteres de largo."""
        g = Juego("a", "partida")
        for _ in range(8):
            g.vuelta()
        y0, x0, ys = g.Y, g.X, []
        g.vuelta("DS")
        ys.append(g.Y)
        while g.salto:
            g.vuelta("D")
            ys.append(g.Y)
        self.assertEqual((y0 - min(ys), g.Y, g.X - x0), (20, y0, 20))

    def test_la_energia_son_32_golpes(self):
        g = Juego("a", "partida")
        for _ in range(4000):
            g.vuelta()
            if g.muriendo:
                break
        self.assertEqual(g.palabra("pBarra"), 0xB134)
        self.assertEqual(g.vidas, 2)

    def test_el_bidon(self):
        """Los cinco premios, solo con teclas: cambiando las vueltas que se espera antes de abrirlo."""
        for k in (9, 10, 11, 12, 13):
            self.assertGreater(len(escenas.bidon(k)().im), 20)

    def test_la_mina_mata(self):
        self.assertIsNotNone(escenas.p2_mina())

    def test_el_agua(self):
        """Sin el traje mata; con el, lleva a la pantalla 21."""
        self.assertIsNotNone(escenas.p2_agua_sin_traje())
        c = escenas.grabada("b")
        i = next(k for k, x in enumerate(c.info) if x["pantalla"] == 21)
        self.assertEqual((c.info[i - 1]["pantalla"], bool(c.info[i - 1]["traje"]), c.info[i]["escudo"]), (4, True, 0))

    def test_el_traje_no_vuelve(self):
        """tests/ruta_b_sin_traje.json: se coge, se pierde una vida en la 15 y se vuelve a la 16. Ni se lleva ni esta."""
        c, g = [], Juego("b", "partida")
        for t in escenas.ruta("b_sin_traje"):
            self.assertEqual(g.vuelta(t), "bucle")
            c.append(bool(g.traje))
        self.assertIn(True, c)
        self.assertEqual((g.pantalla, g.traje, g.palabra("pPremio"), g.mem[g.palabra("pObjeto")]), (16, 0, 0, 0xFF))

    def test_los_rayos(self):
        c = escenas.grabada("b")
        i = next(k for k, x in enumerate(c.info) if x["escudo"])
        self.assertEqual((c.info[i]["pantalla"], c.info[i]["disparosEstatua"]), (12, 40))


class Sonido(unittest.TestCase):
    def test_los_efectos_acaban(self):
        for cara, f, a, _q, voz, ritmo in sonidos.todos():
            n = len(sonidos.parte(cara).efecto(a))
            cu = sonidos.efecto(cara, a, voz, ritmo)
            self.assertLessEqual(abs(len(cu) - n * (ritmo + 1)), ritmo + 3, f)

    def test_el_ruido_de_la_mina_no_se_oye(self):
        """0x498C pide un efecto con ruido en la primera voz, y se abre el ruido del canal C, que esta a volumen 0."""
        cu = sonidos.efecto("b", 0x7117, 0, 1)
        mez = [v for q in cu for r, v in q if r == 7]
        self.assertTrue(any(not v & 0x20 for v in mez))        # el ruido del canal C, abierto
        self.assertTrue(all(v & 0x08 for v in mez))            # el del A, que es el que suena, cerrado siempre
        self.assertEqual([v for q in cu for r, v in q if r == 10 and v], [])


if __name__ == "__main__":
    unittest.main()
