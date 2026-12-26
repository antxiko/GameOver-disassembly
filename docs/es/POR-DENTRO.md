# Por dentro

## Rehacer las cintas

Las cintas no se distribuyen. Con las tuyas en la raíz como `gameover_a.tsx` (44.583 bytes, sha1 `4fa3386363641a06d924e26175e2904d6df7479f`) y `gameover_b.tsx` (44.569 bytes):

    make              # trazado, listados, las cintas montadas byte a byte y comprobaciones
    make test         # las pruebas del listado
    make test_juego   # las pruebas del juego (necesitan gcc y una BIOS de MSX)
    make imagenes     # las imágenes (necesita PIL)
    make gif          # las partidas y los GIF
    make sonidos      # los MP3 (necesita lameenc)
    make coteja       # lo dibujado contra lo ejecutado
    make web          # las páginas, con Jekyll

`make verify` reensambla los ocho listados, vuelve a montar las dos cintas con ellos y las compara enteras con las originales.

## Las cifras

| | |
|---|---|
| bytes en los ocho listados | 79.214 |
| de ellos, código | 30.125 |
| y datos, con nombre | 49.089 |
| bytes sin identificar | 0 |
| instrucciones | 14.402 |
| instrucciones comentadas | 6.941 (48,2 %) |
| rutinas y etiquetas | 1.295 |

El ritmo sale de contar ciclos en nuestro emulador, a 50 Hz: no está comparado con un MSX.

## Un cargador que da vueltas

El cargador son dos líneas: `BLOAD "cas:",R` y `GOTO 20`. Carga la pantalla y luego el juego en **dos trozos que van al mismo sitio**. El primero, al arrancar, se copia debajo del BASIC y vuelve; el `GOTO` carga el segundo encima. Un byte le dice que ya está todo, y entonces salta.

| Listado | Qué es |
|---|---|
| `pantalla.asm` | la pantalla de carga |
| `programa_a.asm` y `programa_b.asm` | el juego de cada parte, en BASIC compilado |
| `motor_a.asm` y `motor_b.asm` | los dibujos, las tablas y el motor |
| `biblioteca_a.asm` y `biblioteca_b.asm` | la biblioteca del compilador |
| `rotulos.asm` | los rótulos del menú |

| En `programa_a.asm` | |
|---|---|
| `bidon_tocado` (0x4E02) | los bidones |
| `energia_sube` (0x4F2A) | el corazón que sube |
| `vuela_granada` (0x50C9) | la granada |
| `mueve_volador` (0x59C5) | los que vuelan |
| `mueve_mono` (0x5AEA) | los monos |
| `mueve_robot` (0x62EE) | los robots |
| `mueve_bestia` (0x647F) | la bestia |
| `mueve_plataformas` (0x66F8) | las plataformas |

## Cómo se pinta

- **Una pantalla es una lista de piezas**, cuatro bytes cada una: dónde, cuál y **de qué clase es**. La clase lo decide todo: suelo, escalera, estatua, mina, energía, roca o pinchos (0x6ADC de `programa_a.asm`).
- Todo se dibuja en una copia de la pantalla y se vuelca al final de cada vuelta, unas nueve por segundo. **Solo se vuelca lo que ha cambiado** (0xCB0E de `motor_a.asm`).
- Los colores vienen de un Spectrum y se traducen con una tabla (0xB074 de `motor_a.asm`).
- El compilador guarda seguidas, por orden alfabético, las variables de una letra. Por eso se sabe que **la X y la Y del protagonista son, de verdad, X e Y** (0xD0C6 y 0xD0C8).
