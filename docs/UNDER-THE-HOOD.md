# Under the hood

## Rebuilding the tapes

The tapes are not distributed. With yours in the root as `gameover_a.tsx` (44,583 bytes, sha1 `4fa3386363641a06d924e26175e2904d6df7479f`) and `gameover_b.tsx` (44,569 bytes):

    make              # trace, listings, the tapes put together byte by byte and checks
    make test         # the tests of the listing
    make test_juego   # the tests of the game (they need gcc and an MSX BIOS)
    make imagenes     # the pictures (needs PIL)
    make gif          # the games played and the GIFs
    make sonidos      # the MP3s (needs lameenc)
    make coteja       # what is drawn against what is run
    make web          # the pages, with Jekyll

`make verify` reassembles the eight listings, puts both tapes back together with them and compares all of them with the originals.

## The figures

| | |
|---|---|
| bytes in the eight listings | 79,214 |
| of which, code | 30,125 |
| and data, all named | 49,089 |
| unidentified bytes | 0 |
| instructions | 14,402 |
| commented instructions | 6,941 (48.2%) |
| routines and labels | 1,295 |

The pace comes from counting cycles on our emulator, at 50 Hz: it has not been compared with an MSX.

## A loader that goes round in circles

The loader is two lines: `BLOAD "cas:",R` and `GOTO 20`. It loads the screen and then the game in **two pieces that go to the same place**. The first, on starting, copies itself underneath the BASIC and comes back; the `GOTO` loads the second on top. One byte tells it everything is there, and then it jumps.

| Listing | What it is |
|---|---|
| `pantalla.asm` | the loading screen |
| `programa_a.asm` and `programa_b.asm` | the game of each part, in compiled BASIC |
| `motor_a.asm` and `motor_b.asm` | the drawings, the tables and the engine |
| `biblioteca_a.asm` and `biblioteca_b.asm` | the compiler's library |
| `rotulos.asm` | the signs on the menu |

| In `programa_a.asm` | |
|---|---|
| `bidon_tocado` (0x4E02) | the drums |
| `energia_sube` (0x4F2A) | the rising heart |
| `vuela_granada` (0x50C9) | the grenade |
| `mueve_volador` (0x59C5) | those that fly |
| `mueve_mono` (0x5AEA) | the apes |
| `mueve_robot` (0x62EE) | the robots |
| `mueve_bestia` (0x647F) | the beast |
| `mueve_plataformas` (0x66F8) | the platforms |

## How it is painted

- **A screen is a list of pieces**, four bytes each: where, which one and **what class it is**. The class decides everything: floor, ladder, statue, mine, energy, rock or spikes (0x6ADC in `programa_a.asm`).
- Everything is drawn on a copy of the screen and dumped at the end of each pass, some nine per second. **Only what has changed is dumped** (0xCB0E in `motor_a.asm`).
- The colours come from a Spectrum and are translated with a table (0xB074 in `motor_a.asm`).
- The compiler keeps the one-letter variables in a row, in alphabetical order. That is how we know that **the hero's X and Y really are X and Y** (0xD0C6 and 0xD0C8).
