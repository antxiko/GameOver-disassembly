#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Game Over'
EDITOR = 'Dinamic'
ANIO = 1988
REPOSITORIO = 'https://github.com/antxiko/GameOver-disassembly'
SHA1 = '4fa3386363641a06d924e26175e2904d6df7479f'
TAM = 79214
CODIGO = 30125
DATOS = 49089
RUTINAS = 1295
INSTRUCCIONES = 14402
COMENTARIOS = 6941


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Game Over</em> es un juego de Dinamic de 1988 para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Game Over</em> is a 1988 Dinamic game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Game Over - desensamblado comentado',
        'claim': 'Un soldado y dos planetas. Aqu&iacute; est&aacute;n <b>las 43 pantallas</b>, los dos mapas y las dos partes '
                 'jugadas enteras, con <b>el camino que el juego no explica</b>: la estatua, la roca, el traje y el agua. Y sus '
                 'secretos: la clave es 65535, <b>pero con -1 tambi&eacute;n se entra</b>, y hay una manera de morir que deja la '
                 'partida sin final.',
        'ficha': ['Dinamic Soft - <b>(c) 1988</b>',
                  "<b>Snatcho's Game Over</b>",
                  'MSX by <b>P.Sudon</b>',
                  'cinta de <b>dos caras</b>',
                  '<b>MSX</b>, 64 KB',
                  'Volcado <b>4fa33863...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la cinta</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro, y las partidas est&aacute;n jugadas con las teclas.'},
 'en': {'titulo': 'Game Over - commented disassembly',
        'claim': 'A soldier and two planets. Here are <b>the 43 screens</b>, both maps and both parts played in full, with '
                 '<b>the way the game does not explain</b>: the statue, the rock, the suit and the water. And its secrets: the '
                 'code is 65535, <b>but -1 gets you in as well</b>, and there is a way of dying that leaves the game with no '
                 'ending.',
        'ficha': ['Dinamic Soft - <b>(c) 1988</b>',
                  "<b>Snatcho's Game Over</b>",
                  'MSX by <b>P.Sudon</b>',
                  '<b>two-sided</b> tape',
                  '<b>MSX</b>, 64 KB',
                  'Dump <b>4fa33863...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the tape's own "
                 'data</b> or from <b>running it</b> on an emulator of ours, and the games are played with the keys.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'the keys, the energy and the drums',
   'las teclas, la energ&iacute;a y los bidones'),
  ('HYPSIS.html',
   'HYPSIS.html',
   'Hypsis',
   'Hypsis',
   'the first part: map, enemies and the whole game played',
   'la primera parte: mapa, enemigos y la partida entera'),
  ('SCKUNN.html',
   'SCKUNN.html',
   'Sckunn',
   'Sckunn',
   'the second part, and the way nobody explains',
   'la segunda parte, y el camino que nadie explica'),
  ('THE-PICTURES.html',
   'LOS-DIBUJOS.html',
   'The pictures',
   'Los dibujos',
   'the hero, the enemies and the pieces of the scenery',
   'el protagonista, los enemigos y las piezas del decorado'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'twenty-six recordings, in MP3',
   'veintis&eacute;is grabaciones, en MP3'),
  ('THE-TEXTS.html',
   'LOS-TEXTOS.html',
   'The texts',
   'Los textos',
   'everything it writes, translated, and who signs it',
   'todo lo que escribe, traducido, y qui&eacute;n lo firma')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'the code -1, the suit and the points that never arrive',
   'la clave -1, el traje y los puntos que no llegan')],
 [('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'the loader that goes round, the program and how it is painted',
   'el cargador que da vueltas, el programa y c&oacute;mo se pinta')]]

VIEJAS = {}

LOGOTIPO = 'p1_menu.png'
