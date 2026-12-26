# Game Over - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Game Over** (Dinamic, 1988) para MSX, una cinta de dos caras, con un planeta en cada una.

- **100 %** del binario explicado: 30.125 bytes de código y 49.089 de datos con nombre; ni un byte sin asignar.
- **48,2 %** de las instrucciones comentadas, 1.295 rutinas y etiquetas.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- Los dos planetas, con su mapa y jugados enteros: [HYPSIS](docs/es/HYPSIS.md) y [SCKUNN](docs/es/SCKUNN.md).
- La clave -1, la partida que ya no se puede acabar y otros hallazgos: [SECRETOS Y FALLOS](docs/es/SECRETOS-Y-FALLOS.md).
- El BASIC compilado, recuperado orden a orden en `src/programa_a.asm` y `src/programa_b.asm`.

La web: <https://antxiko.github.io/GameOver-disassembly/es/>
(en inglés: <https://antxiko.github.io/GameOver-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `gameover_a.tsx` (sha1 `4fa33863...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
