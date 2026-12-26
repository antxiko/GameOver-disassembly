# Secretos y fallos

Encontrados leyendo el listado y comprobados ejecutando el juego, salvo donde se dice.

## Menos uno

![menos uno](../imagenes/p2_clave_menos_uno.gif)

*Las letras del juego no tienen signo menos, y sale un hueco.*

La clave es 65535, siempre la misma. Es el número más grande que cabe en dos bytes, y **para el ordenador se escribe igual que -1** (0x5C1B de `programa_b.asm`). Así que con teclear `-1` también se entra. Y con `&FFFF`, que es lo mismo en hexadecimal.

![una clave mala](../imagenes/p2_clave_mala.gif)

## Con el traje puesto, no te mueras

Si pierdes una vida llevando el traje, **la partida ya no se puede acabar**. El juego te lo quita (0x4332 de `programa_b.asm`), y en la 16 no vuelve a salir: los objetos solo se reponen al empezar de nuevo. Sin traje no hay manera de llegar al último enemigo.

## La estatua solo da una vez

El programa mira si llevas cuarenta disparos **justos** (0x4E32 de `programa_b.asm`). Si pierdes los rayos, los siguientes cuarenta ya no sirven: la cuenta sigue subiendo, y no vuelve a pasar por cuarenta hasta 256 disparos después. Esto último lo hemos leído, no jugado.

## Cien puntos que no llegan

Cada golpe al último enemigo vale cien puntos. El juego los apunta en una variable **que luego no mira nadie**, y el marcador no se mueve en todo el combate (0x63EF de `programa_b.asm`).

## La mina que casi no suena

El sonido de la mina lleva un ruido de explosión que **no se oye**: el programa abre el ruido en un canal del chip y pone el volumen en otro (0x706D de `motor_b.asm`).

## Está escrito en BASIC

Como [Army Moves](https://antxiko.github.io/ArmyMoves-disassembly/es/), el juego es **un programa en BASIC pasado por un compilador**, y `tools/basic.py` lo vuelve a leer:

    ld a,(0da19h)
    ld e,a
    ld a,007h
    cp e
    jp nz,coge_fin        ; IF claseTocada <> 7 GOTO coge_fin

El motor que dibuja y suena es ensamblador, y la biblioteca del compilador es la misma que en Army Moves y Phantis, con siete bytes cambiados.

## Siete órdenes que no hacen nada

Al disparar, coger algo o matar a alguien, la segunda parte hace un `POKE` en la dirección 0 (0x445F de `programa_b.asm`, entre otras). En el MSX ahí está la memoria fija, y no pasa nada. Suponemos que en el Spectrum así se pedía un sonido: **la rutina que lo tocaba por su altavoz sigue en la cinta**, entera y sin que la llame nadie (0xAC4F de `motor_b.asm`).

## Lo que se quedó por la cinta

- Un efecto de sonido que no se usa, igual en las dos partes (0xD05D de `motor_a.asm`).
- Una rutina entera para volcar la pantalla (0xAF48 de `motor_a.asm`).
- Un pedazo del **MSX-DOS**, con su lista de órdenes: COPY, TYPE, REN…

## Las otras ediciones

Las hemos comparado, no jugado. Las inglesas solo cambian los textos: la clave, los dibujos y la pantalla de carga son los mismos.
