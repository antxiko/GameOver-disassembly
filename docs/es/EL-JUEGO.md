# El juego

![el menú de la primera parte](../imagenes/p1_menu.png)

Un soldado, dos planetas y mucho que disparar. La cinta trae una parte en cada cara: **Hypsis**, veinte pantallas seguidas, y **Sckunn**, veintitrés que no van en línea y esconden un camino que el juego no explica.

## Las teclas

| | Teclado | Joystick |
|---|---|---|
| Izquierda y derecha | O y P | palanca |
| Saltar o subir, y agacharse o bajar | Q y A | palanca |
| Disparar | espacio | botón |
| Granada, o media luna en la segunda parte | GRAPH | se elige |
| Pausa | H | se elige |
| Volver al menú | ESC | se elige |

![elegir las teclas](../imagenes/p1_menu_teclas.gif)

![los movimientos](../imagenes/p1_movimientos.gif)

![una escalera](../imagenes/p1_escalera.gif)

![las plataformas](../imagenes/p1_plataformas.gif)

## La energía y las vidas

Tres vidas y una barra de energía. Una bala quita una raya y chocar con un enemigo, dos. Caer a un foso mata.

![sin energía](../imagenes/p1_muere_sin_energia.gif)

![el foso](../imagenes/p1_muere_en_el_foso.gif)

## Los bidones

Se abren con tres disparos y lo que sale **es un sorteo** (0x4E97 de `programa_a.asm`):

| | Sale | Qué hace |
|---|---|---|
| Corazón | 30 % | sube solo; si lo coges, llena la barra |
| Tres granadas | 26 % | tres granadas más |
| Escudo | 19 % | unos diez segundos sin que nada te quite |
| POW UP | 14 % | disparo doble, y granadas que estallan a lo grande |
| **Bomba** | 11 % | **tocarla cuesta una vida** |

![un corazón](../imagenes/p1_bidon_energia.gif)

![granadas](../imagenes/p1_bidon_granadas.gif)

![el escudo](../imagenes/p1_bidon_escudo.gif)

![el disparo doble](../imagenes/p1_bidon_disparo_doble.gif)

![la bomba](../imagenes/p1_bidon_bomba.gif)

![una granada](../imagenes/p1_lanza_granada.gif)

![la granada, con el disparo doble](../imagenes/p1_granada_con_disparo_doble.gif)

## La clave

![el final de la primera parte](../imagenes/p1_final_clave.gif)

*Al acabar la primera parte el protagonista revienta y sale la clave de la segunda: **65535**.*

![la clave buena](../imagenes/p2_clave_buena.gif)

![los movimientos, en la segunda parte](../imagenes/p2_movimientos.gif)

*Todos los GIF de esta web están jugados con las teclas, sin tocar la memoria.*
