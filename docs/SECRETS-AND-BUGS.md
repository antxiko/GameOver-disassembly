# Secrets and bugs

Found by reading the listing and checked by running the game, except where stated.

## Minus one

![minus one](imagenes/p2_clave_menos_uno.gif)

*The game's letters have no minus sign, and a gap comes out.*

The code is 65535, always the same. It is the biggest number that fits in two bytes, and **to the computer it is written the same as -1** (0x5C1B in `programa_b.asm`). So typing `-1` also gets you in. And so does `&FFFF`, which is the same in hexadecimal.

![a wrong code](imagenes/p2_clave_mala.gif)

## With the suit on, do not die

If you lose a life while wearing the suit, **the game can no longer be finished**. It takes it off you (0x4332 in `programa_b.asm`), and it does not appear again in 16: the objects are only put back on starting over. Without the suit there is no way of reaching the last enemy.

## The statue only gives once

The program checks whether you have made **exactly** forty shots (0x4E32 in `programa_b.asm`). If you lose the rays, the next forty are no use: the count goes on rising, and does not pass through forty again until 256 shots later. This last part we have read, not played.

## A hundred points that never arrive

Each blow to the last enemy is worth a hundred points. The game notes them down in a variable **nobody looks at afterwards**, and the score does not move during the whole fight (0x63EF in `programa_b.asm`).

## The mine that hardly sounds

The sound of the mine carries the noise of an explosion that **cannot be heard**: the program opens the noise on one channel of the chip and sets the volume on another (0x706D in `motor_b.asm`).

## It is written in BASIC

Like [Army Moves](https://antxiko.github.io/ArmyMoves-disassembly/), the game is **a BASIC program put through a compiler**, and `tools/basic.py` reads it back:

    ld a,(0da19h)
    ld e,a
    ld a,007h
    cp e
    jp nz,coge_fin        ; IF claseTocada <> 7 GOTO coge_fin

The engine that draws and sounds is assembler, and the compiler's library is the same as in Army Moves and Phantis, with seven bytes changed.

## Seven statements that do nothing

On shooting, picking something up or killing somebody, the second part does a `POKE` at address 0 (0x445F in `programa_b.asm`, among others). On the MSX the fixed memory is there, and nothing happens. We suppose that on the Spectrum this was how a sound was asked for: **the routine that played it through its speaker is still on the tape**, whole and with nobody calling it (0xAC4F in `motor_b.asm`).

## Left behind on the tape

- A sound effect that is not used, the same in both parts (0xD05D in `motor_a.asm`).
- A whole routine for dumping the screen (0xAF48 in `motor_a.asm`).
- A scrap of **MSX-DOS**, with its list of commands: COPY, TYPE, REN...

## The other editions

We compared them, we did not play them. The English ones only change the texts: the code, the drawings and the loading screen are the same.
