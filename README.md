# Game Over - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Game Over** (Dinamic, 1988) for the MSX, a two-sided tape, with a planet on each.

- **100 %** of the binary explained: 30,125 bytes of code and 49,089 of named data; not one byte unassigned.
- **48.2 %** of the instructions commented, 1,295 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- Both planets, with their maps and played in full: [HYPSIS](docs/HYPSIS.md) and [SCKUNN](docs/SCKUNN.md).
- The code -1, the game that can no longer be finished and other finds: [SECRETS AND BUGS](docs/SECRETS-AND-BUGS.md).
- The compiled BASIC, recovered statement by statement in `src/programa_a.asm` and `src/programa_b.asm`.

The site: <https://antxiko.github.io/GameOver-disassembly/>
(in Spanish: <https://antxiko.github.io/GameOver-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `gameover_a.tsx` (sha1 `4fa33863...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
