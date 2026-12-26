; ==========================================================================
; GAME OVER - MSX (Dinamic) - la biblioteca del compilador (cara A)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0ce20


; ----------------------------------------------------------------------
; DATOS resto_ce20: Lo que habia en la memoria del ordenador en el que se
;   grabo: un trozo del COMMAND.COM del MSX-DOS, con sus ordenes (COPY,
;   TYPE...). El segundo BIN pisa hasta 0xD099. El byte de 0xD098 es un 0: por
;   el sabe el arranque que falta el segundo
;   0xce20..0xd163  (835 bytes)
DATA_resto_ce20:
	defb 020h,004h,023h,0cdh,090h,0ceh,0feh,02fh,020h,020h,023h,0cdh,099h,0ceh,028h,01ah	; ce20   .#..../  #...(.
	defb 038h,018h,023h,0e5h,021h,04ch,0ceh,006h,010h,0beh,028h,008h,023h,0cbh,038h,030h	; ce30  8.#.!L....(.#.80
	defb 0f8h,0e1h,018h,0d6h,078h,0b1h,04fh,0e1h,018h,0d0h,079h,0c9h,042h,041h,056h,050h	; ce40  ....x.O...y.BAVP
	defb 057h,00eh,009h,0cdh,005h,000h,011h,0d1h,0d3h,03eh,00ch,012h,00eh,00ah,0cdh,005h	; ce50  W........>......
	defb 000h,0cdh,075h,0d0h,021h,0d3h,0d3h,0cdh,090h,0ceh,0feh,00dh,0c8h,0cdh,086h,0ceh	; ce60  ..u.!...........
	defb 0d8h,04fh,0cdh,086h,0ceh,038h,00bh,0f5h,079h,087h,087h,081h,087h,04fh,0f1h,081h	; ce70  .O...8..y....O..
	defb 00ch,0c9h,0f6h,001h,079h,0c9h,07eh,0d6h,030h,0d8h,0feh,00ah,03fh,0d8h,023h,0c9h	; ce80  ....y.~.0...?.#.
	defb 07eh,023h,0cdh,0c5h,0ceh,028h,0f9h,02bh,0c9h,07eh,0feh,061h,038h,006h,0feh,07bh	; ce90  ~#...(.+.~.a8..{
	defb 030h,002h,0d6h,020h,0feh,03ah,0c8h,0feh,02eh,0c8h,0feh,022h,0c8h,0feh,05bh,0c8h	; cea0  0.. .:....."..[.
	defb 0feh,05dh,0c8h,0feh,05fh,0c8h,0feh,02fh,0c8h,0feh,02bh,0c8h,0feh,03dh,0c8h,0feh	; ceb0  .].._../..+..=..
	defb 03bh,0c8h,0feh,02ch,0c8h,0feh,009h,0c8h,0feh,020h,0c9h,03ah,05ch,000h,03ch,0c0h	; cec0  ;..,..... .:\.<.
	defb 0d1h,011h,085h,0d1h,0c3h,002h,0c4h,021h,05dh,000h,0cdh,0f3h,0ceh,03dh,0c0h,00eh	; ced0  .......!]....=..
	defb 012h,0c5h,011h,00ah,0d4h,00eh,01ah,0cdh,005h,000h,0c1h,011h,05ch,000h,0cdh,005h	; cee0  ............\...
	defb 000h,0b7h,0c9h,006h,00bh,03eh,03fh,0beh,023h,03eh,001h,0c8h,010h,0f7h,03dh,0c9h	; cef0  .....>?.#>....=.
	defb 0d5h,011h,064h,000h,04dh,044h,0cdh,0c6h,0cfh,05dh,051h,0c1h,03ah,00eh,0f3h,0feh	; cf00  ..d.MD...]Q.:...
	defb 001h,030h,022h,0d5h,050h,059h,0c1h,0cdh,084h,0cfh,0cdh,048h,0cfh,0e5h,011h,0d5h	; cf10  .0".PY.....H....
	defb 0d3h,021h,0d6h,0d3h,001h,008h,000h,0edh,0b0h,03eh,02dh,032h,0dah,0d3h,03eh,00dh	; cf20  .!.......>-2..>.
	defb 032h,0ddh,0d3h,0e1h,0c9h,028h,003h,078h,041h,04fh,0cdh,084h,0cfh,02ah,0dch,0d3h	; cf30  2....(.xAO...*..
	defb 022h,0dbh,0d3h,03eh,00dh,032h,0ddh,0d3h,03eh,00ah,032h,0d2h,0d3h,03eh,02dh,018h	; cf40  "..>.2..>.2..>-.
	defb 029h,07ch,0feh,00ch,03eh,061h,038h,002h,03eh,070h,032h,0deh,0d3h,07ch,0feh,00dh	; cf50  )|..>a8.>p2..|..
	defb 030h,005h,0b7h,020h,004h,0c6h,018h,0d6h,00ch,04dh,047h,0cdh,084h,0cfh,03eh,02eh	; cf60  0.. .....MG...>.
	defb 032h,0dbh,0d3h,03eh,009h,032h,0d2h,0d3h,03eh,03ah,032h,0d5h,0d3h,032h,0d8h,0d3h	; cf70  2..>.2..>:2..2..
	defb 021h,0d3h,0d3h,0c9h,021h,0d3h,0d3h,078h,0cdh,0a1h,0cfh,079h,0cdh,0a1h,0cfh,07ah	; cf80  !...!..x...y...z
	defb 0cdh,0a1h,0cfh,07bh,0cdh,0a1h,0cfh,03eh,030h,021h,0d3h,0d3h,0beh,0c0h,036h,020h	; cf90  ...{...>0!....6 
	defb 0c9h,006h,02fh,004h,0d6h,00ah,030h,0fbh,0c6h,03ah,070h,023h,077h,023h,023h,0c9h	; cfa0  ../...0..:p#w##.
	defb 021h,000h,000h,078h,006h,011h,018h,007h,030h,001h,019h,0cbh,01ch,0cbh,01dh,01fh	; cfb0  !..x....0.......
	defb 0cbh,019h,010h,0f4h,047h,0c9h,021h,000h,000h,078h,006h,010h,0cbh,011h,017h,0cbh	; cfc0  ....G.!..x......
	defb 015h,0cbh,014h,038h,00dh,0edh,052h,030h,001h,019h,03fh,0cbh,011h,017h,010h,0efh	; cfd0  ...8..R0..?.....
	defb 047h,0c9h,0b7h,0edh,052h,018h,0f4h,00eh,009h,0cdh,005h,000h,00eh,008h,0cdh,005h	; cfe0  G...R...........
	defb 000h,0c3h,070h,0d0h,021h,00bh,0d4h,006h,008h,0cdh,001h,0d0h,0cdh,079h,0d0h,006h	; cff0  ..p.!........y..
	defb 003h,07eh,023h,0cdh,07bh,0d0h,010h,0f9h,0c9h,03ah,032h,0d4h,06fh,026h,000h,011h	; d000  .~#.{....:2.o&..
	defb 000h,000h,0cdh,026h,0d0h,011h,0e4h,0d1h,00eh,009h,0cdh,005h,000h,03ah,032h,0d4h	; d010  ...&.........:2.
	defb 03dh,0c8h,03eh,073h,018h,055h,001h,000h,000h,0edh,043h,036h,0d4h,0edh,043h,038h	; d020  =.>s.U....C6..C8
	defb 0d4h,00eh,020h,029h,0cbh,013h,0cbh,012h,0e5h,021h,036h,0d4h,006h,004h,07eh,08fh	; d030  .. ).....!6...~.
	defb 027h,077h,023h,010h,0f9h,0e1h,00dh,020h,0eah,001h,010h,004h,021h,039h,0d4h,07eh	; d040  'w#.... ....!9.~
	defb 01fh,01fh,01fh,01fh,0cdh,065h,0d0h,03eh,001h,090h,020h,001h,04fh,07eh,02bh,0cdh	; d050  .....e.>.. .O~+.
	defb 065h,0d0h,010h,0ebh,0c9h,0e6h,00fh,028h,002h,00eh,000h,0f6h,030h,091h,018h,00bh	; d060  e......(....0...
	defb 03eh,00dh,0cdh,07bh,0d0h,03eh,00ah,018h,002h,03eh,020h,0f5h,0c5h,0d5h,0e5h,05fh	; d070  >..{.>...> ...._
	defb 00eh,002h,0cdh,005h,000h,0e1h,0d1h,0c1h,0f1h,0c9h,01ah,013h,0b7h,0c8h,0d5h,05fh	; d080  ..............._
	defb 00eh,006h,0cdh,005h,000h,0d1h,018h,0f2h,000h,000h,052h,020h,020h,020h,020h,020h	; d090  ..........R     
	defb 092h,0c5h,043h,04fh,050h,059h,020h,020h,020h,020h,0f0h,0c7h,054h,059h,050h,045h	; d0a0  ..COPY    ..TYPE
	defb 020h,020h,020h,020h,025h,0c7h,052h,045h,04eh,020h,020h,020h,020h,020h,077h,0c7h	; d0b0      %.REN     w.
	defb 044h,045h,04ch,020h,020h,020h,020h,020h,08ah,0c7h,044h,041h,054h,045h,020h,020h	; d0c0  DEL     ..DATE  
	defb 020h,020h,096h,0cbh,054h,049h,04dh,045h,020h,020h,020h,020h,085h,0cch,052h,045h	; d0d0    ..TIME    ..RE
	defb 04eh,041h,04dh,045h,020h,020h,077h,0c7h,045h,052h,041h,053h,045h,020h,020h,020h	; d0e0  NAME  w.ERASE   
	defb 08ah,0c7h,050h,041h,055h,053h,045h,020h,020h,020h,071h,0c7h,052h,045h,04dh,020h	; d0f0  ..PAUSE   q.REM 
	defb 020h,020h,020h,020h,001h,0c4h,056h,045h,052h,049h,046h,059h,020h,020h,0c5h,0c7h	; d100      ..VERIFY  ..
	defb 04dh,04fh,044h,045h,020h,020h,020h,020h,008h,0cdh,042h,041h,053h,049h,043h,020h	; d110  MODE    ..BASIC 
	defb 020h,020h,050h,0cdh,046h,04fh,052h,04dh,041h,054h,020h,020h,056h,0cdh,00dh,00ah	; d120    P.FORMAT  V...
	defb 049h,06eh,073h,065h,072h,074h,020h,064h,069h,073h,06bh,020h,077h,069h,074h,068h	; d130  Insert disk with
	defb 020h,062h,061h,074h,063h,068h,020h,066h,069h,06ch,065h,00dh,00ah,061h,06eh,064h	; d140   batch file..and
	defb 020h,073h,074h,072h,069h,06bh,065h,020h,061h,06eh,079h,020h,06bh,065h,079h,020h	; d150   strike any key 
	defb 0c3h,058h,0d3h	; d160

; ======================================================================
; CODIGO 0xd163..0xd1b1  (78 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LA BIBLIOTECA DEL COMPILADOR =====
; Rutinas de pantalla, teclado, numeros y azar para un BASIC compilado. Es la misma biblioteca que llevan otros juegos de Dinamic
; (Army Moves, Phantis); aqui cambian siete bytes: los numeros salen sin signo (0xD802), arrancar no borra la pantalla (0xD3B0) y volver
; al BASIC no pone el modo de texto (0xD47F). Viaja en el primer BIN de cada cara y el segundo la usa ya cargada.
; ----------------------------------------------------------------------
v_azar_entre:
	jp azar_entre		;d163   ; azar entre dos numeros
v_input:
	jp input_texto		;d166   ; INPUT de un texto
v_espera_tecla:
	jp espera_tecla_lib		;d169   ; espera a que se suelte todo y se pulse una tecla
v_multiplica:
	jp multiplica		;d16c   ; HL = HL x BC
v_multiplica_byte:
	jp multiplica_byte		;d16f   ; A = A x C
v_divide:
	jp divide		;d172   ; HL = HL / BC
v_divide_byte:
	jp divide_byte		;d175   ; A = A / C
v_vuelve_al_basic:
	jp vuelve_al_basic		;d178   ; devuelve la ROM y vuelve al BASIC
v_inkey:
	jp inkey		;d17b   ; mira una tecla por su numero
v_azar:
	jp azar		;d17e   ; RND
v_borde:
	jp borde		;d181   ; color del borde
v_llena:
	jp llena		;d184   ; llena BC bytes desde HL
v_cls:
	jp cls		;d187   ; borra la pantalla
v_tinta:
	jp tinta		;d18a   ; color de las letras
v_input_numero:
	jp input_numero		;d18d   ; INPUT de un numero
v_papel:
	jp papel		;d190   ; color del fondo
v_doke:
	jp doke		;d193   ; escribe una palabra
v_pausa:
	jp pausa		;d196   ; PAUSE; con 0, espera una tecla
v_print:
	jp imprime_texto		;d199   ; PRINT del texto que va detras de la llamada, hasta un 0
v_print_numero:
	jp imprime_numero		;d19c   ; PRINT de un entero
v_print_byte:
	jp imprime_byte		;d19f   ; PRINT de un byte
v_lee_teclado:
	jp lee_teclado		;d1a2   ; lee el teclado entero
v_mira_tecla:
	jp mira_tecla		;d1a5   ; busca el bit de una tecla
v_llena_pieza:
	jp llena_pieza		;d1a8   ; llena el sitio de una pieza con un valor
v_pinta_pieza:
	jp pinta_pieza_lib		;d1ab   ; pinta una pieza
v_direccion:
	jp direccion		;d1ae   ; direccion en el bufer de una linea y una columna

; ----------------------------------------------------------------------
; DATOS modoNumero: Los ceros de delante de los numeros: 0, no salen; 1,
;   salen; 2, espacios
;   0xd1b1..0xd1b2  (1 bytes)
DATA_modoNumero:
	defb 000h	; d1b1

; ----------------------------------------------------------------------
; DATOS modoHexa: Con algo distinto de 0, en hexadecimal
;   0xd1b2..0xd1b3  (1 bytes)
DATA_modoHexa:
	defb 000h	; d1b2

; ----------------------------------------------------------------------
; DATOS anchoTab: Columnas del tabulador
;   0xd1b3..0xd1b4  (1 bytes)
DATA_anchoTab:
	defb 008h	; d1b3

; ----------------------------------------------------------------------
; DATOS aPantalla: 0: las letras y las piezas van a la pantalla; 1: al bufer
;   0xd1b4..0xd1b5  (1 bytes)
DATA_aPantalla:
	defb 000h	; d1b4

; ----------------------------------------------------------------------
; DATOS anchoBufer: Columnas del bufer o de la pantalla
;   0xd1b5..0xd1b6  (1 bytes)
DATA_anchoBufer:
	defb 020h	; d1b5

; ----------------------------------------------------------------------
; DATOS pBufPatrones: Bufer de patrones
;   0xd1b6..0xd1b8  (2 bytes)
DATA_pBufPatrones:
	defb 028h,0a0h	; d1b6

; ----------------------------------------------------------------------
; DATOS pBufColores: Bufer de colores
;   0xd1b8..0xd1ba  (2 bytes)
DATA_pBufColores:
	defb 0e0h,0abh	; d1b8

; ----------------------------------------------------------------------
; DATOS pColorAqui: El color de la ultima direccion calculada
;   0xd1ba..0xd1bc  (2 bytes)
DATA_pColorAqui:
	defb 000h,000h	; d1ba

; ----------------------------------------------------------------------
; DATOS colorLetras: Color con el que se pinta una pieza o una letra. El juego
;   solo cambia el primero
;   0xd1bc..0xd1c4  (8 bytes)
DATA_colorLetras:
	defb 0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h,0f1h	; d1bc  ........

; ----------------------------------------------------------------------
; DATOS registrosVDP: Los ocho registros del VDP: SCREEN 2
;   0xd1c4..0xd1cc  (8 bytes)
DATA_registrosVDP:
	defb 002h,0e0h,006h,0ffh,003h,036h,007h,001h	; d1c4  .....6..

; ----------------------------------------------------------------------
; DATOS pLetras: Donde empieza la letra
;   0xd1cc..0xd1ce  (2 bytes)
DATA_pLetras:
	defb 0bfh,01bh	; d1cc

; ----------------------------------------------------------------------
; DATOS pCodigos: La tabla de teclas a letras
;   0xd1ce..0xd1d0  (2 bytes)
DATA_pCodigos:
	defb 0d0h,0d1h	; d1ce

; ----------------------------------------------------------------------
; DATOS codigosTeclas: Que letra da cada tecla, por fila y bit
;   0xd1d0..0xd218  (72 bytes)
DATA_codigosTeclas:
	defb 030h,031h,032h,033h,034h,035h,036h,037h	; d1d0  01234567
	defb 038h,039h,02dh,03dh,05ch,028h,029h,03ah	; d1d8  89-=\():
	defb 02ch,03bh,02ch,026h,02fh,040h,041h,042h	; d1e0  ,;,&/@AB
	defb 043h,044h,045h,046h,047h,048h,049h,04ah	; d1e8  CDEFGHIJ
	defb 04bh,04ch,04dh,04eh,04fh,050h,051h,052h	; d1f0  KLMNOPQR
	defb 053h,054h,055h,056h,057h,058h,059h,05ah	; d1f8  STUVWXYZ
	defb 001h,002h,003h,004h,006h,031h,032h,033h	; d200  .....123
	defb 034h,035h,000h,009h,00ah,010h,00bh,00dh	; d208  45......
	defb 020h,014h,015h,016h,010h,002h,001h,009h	; d210   .......

; ----------------------------------------------------------------------
; DATOS bitsPalanca: Que bit se apaga por cada direccion de la palanca
;   0xd218..0xd221  (9 bytes)
DATA_bitsPalanca:
	defb 0ffh,0dfh,05fh,07fh,03fh,0bfh,0afh,0efh,0cfh	; d218  .._.?....

; ----------------------------------------------------------------------
; DATOS ranuras: Ranura de la ROM, ranura de la RAM, contadores de la busqueda
;   y la pila de antes
;   0xd221..0xd229  (8 bytes)
DATA_ranuras:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; d221  ........

; ----------------------------------------------------------------------
; DATOS firmaRAM: Los siete bytes DiNaMiC, con los que se prueba si hay RAM en
;   la pagina 1; detras, el mensaje Insuficiente Ram+:
;   0xd229..0xd241  (24 bytes)
DATA_firmaRAM:
	defb 044h,069h,04eh,061h,04dh,069h,043h,049h,06eh,073h,075h,066h,069h,063h,069h,065h	; d229  DiNaMiCInsuficie
	defb 06eh,074h,065h,020h,052h,061h,06dh,02bh	; d239  nte Ram+

; ======================================================================
; CODIGO 0xd241..0xd3b1  (368 bytes)
; ======================================================================


llena_pieza:
	ld a,(0d1b4h)		;d241   ; a la pantalla o al bufer?
	or a			;d244
	jr nz,llena_pieza_bufer		;d245   ; al bufer
	ld hl,0003eh		;d247   ; 0x3E: el valor de detras, en vez del dibujo
	jr pinta_pieza_vram		;d24a
pinta_pieza_lib:
	ld a,(0d1b4h)		;d24c   ; a la pantalla o al bufer?
	or a			;d24f
	jr nz,pinta_pieza_bufer		;d250   ; al bufer
	ld hl,0007eh		;d252   ; 0x7E: ld a,(hl), byte a byte

; ----------------------------------------------------------------------
; A la pantalla: por caracteres, y luego los colores con el mismo bucle cambiando su primera instruccion
; ----------------------------------------------------------------------
pinta_pieza_vram:
	ld (pinta_pieza_byte),hl		;d255   ; la instruccion de 0xD2A7
	ld a,(0d099h)		;d258   ; columna x 8
	rlca			;d25b
	rlca			;d25c
	rlca			;d25d   ; x 8
	ld l,a			;d25e
	ld a,(0d098h)		;d25f   ; linea / 8 es el byte alto
	srl a		;d262
	srl a		;d264
	srl a		;d266   ; linea / 8
	or 040h		;d268   ; bit 6: escribir
	ld h,a			;d26a
	ld de,(0d0a2h)		;d26b   ; ancho x 8, para el paso
	ld a,e			;d26f
	rlca			;d270
	rlca			;d271
	rlca			;d272   ; x 8
	ld (0d2b7h),a		;d273   ; escribe dentro de la instruccion de 0xD2B6
	push hl			;d276
	call pinta_pieza_filas		;d277   ; los patrones
	ld a,(0d1bch)		;d27a   ; y ahora los colores: ld a,color
	ld h,a			;d27d
	ld l,03eh		;d27e
	ld (pinta_pieza_byte),hl		;d280   ; escribe dentro de la instruccion de 0xD2A7
	pop hl			;d283   ; la misma direccion
	ld a,h			;d284
	or 020h		;d285   ; 0x2000 mas arriba
	ld h,a			;d287
pinta_pieza_filas:
	ld a,(0d0a0h)		;d288   ; lineas / 8
	srl a		;d28b
	srl a		;d28d
	srl a		;d28f
	ld b,a			;d291
pinta_pieza_fila:
	push bc			;d292
	push hl			;d293
	ld a,l			;d294   ; direccion de la VRAM
	di			;d295   ; que no entre la interrupcion a medias
	out (099h),a		;d296
	ld a,h			;d298
	out (099h),a		;d299   ; direccion
	ei			;d29b
	ld hl,(0d09ah)		;d29c   ; el puntero
	ld a,(0d0a2h)		;d29f   ; el ancho
	ld b,a			;d2a2
pinta_pieza_caracter:
	push bc			;d2a3
	push hl			;d2a4
	ld b,008h		;d2a5   ; ocho lineas
pinta_pieza_byte:
	ld a,(hl)			;d2a7   ; la cambian 0xD255 y 0xD280
	nop			;d2a8
	out (098h),a		;d2a9   ; a la VRAM
	add hl,de			;d2ab   ; a la linea de abajo del caracter: DE es el ancho
	djnz pinta_pieza_byte		;d2ac   ; ocho lineas
	pop hl			;d2ae
	inc hl			;d2af   ; el caracter siguiente
	pop bc			;d2b0
	djnz pinta_pieza_caracter		;d2b1   ; todos los caracteres
	ld hl,(0d09ah)		;d2b3   ; el puntero
	ld bc,00000h		;d2b6   ; 7 x ancho; lo escribe 0xD273
	add hl,bc			;d2b9   ; a la fila siguiente de la pieza
	ld (0d09ah),hl		;d2ba   ; al puntero
	pop hl			;d2bd
	inc h			;d2be   ; una fila mas
	pop bc			;d2bf
	djnz pinta_pieza_fila		;d2c0   ; todas las filas
	ret			;d2c2
llena_pieza_bufer:
	ld hl,borra_linea		;d2c3   ; llenando con ceros: 0xD308
	jr pinta_pieza_bufer_2		;d2c6
pinta_pieza_bufer:
	ld hl,copia_linea		;d2c8   ; copiando: 0xD300
pinta_pieza_bufer_2:
	ld (0d2f5h),hl		;d2cb   ; la rutina de copiar una linea
	ld a,(0d0a2h)		;d2ce   ; ancho
	ld (0d2f3h),a		;d2d1   ; escribe dentro de la instruccion de 0xD2F2
	ld b,a			;d2d4
	ld a,(0d1b5h)		;d2d5   ; 30 menos el ancho: el paso
	sub b			;d2d8
	ld (0d2f8h),a		;d2d9   ; escribe dentro de la instruccion de 0xD2F7
	ld (0d32dh),a		;d2dc   ; escribe dentro de la instruccion de 0xD32C
	ld a,(0d099h)		;d2df   ; columna
	ld e,a			;d2e2
	ld a,(0d098h)		;d2e3   ; la Y, o el valor
	call direccion		;d2e6   ; HL = direccion en el bufer
	ld de,(0d09ah)		;d2e9   ; el puntero
	ld a,(0d0a0h)		;d2ed   ; el alto
	ld b,a			;d2f0
pinta_pieza_linea:
	push bc			;d2f1
	ld b,004h		;d2f2   ; el ancho lo escribe 0xD2D1
	call copia_linea		;d2f4   ; copia una linea (0xD300) o la borra (0xD308)
	ld bc,0001eh		;d2f7   ; el paso lo escribe 0xD2D9
	add hl,bc			;d2fa
	pop bc			;d2fb
	djnz pinta_pieza_linea		;d2fc   ; todas las lineas
	jr pinta_pieza_colores		;d2fe   ; al acabar, los colores (0xD30E)
copia_linea:
	ld a,(de)			;d300
	nop			;d301   ; un nop: el sitio justo para un and, or o xor (hl)
	ld (hl),a			;d302   ; al bufer
	inc de			;d303
	inc hl			;d304
	djnz copia_linea		;d305
	ret			;d307
borra_linea:
	ld (hl),000h		;d308
	inc hl			;d30a
	djnz borra_linea		;d30b
	ret			;d30d
pinta_pieza_colores:
	ld hl,(0d1bah)		;d30e   ; el sitio del bufer de colores
	ld a,(0d0a0h)		;d311   ; filas, una de mas
	srl a		;d314
	srl a		;d316
	srl a		;d318   ; lineas / 8
	inc a			;d31a
	ld b,a			;d31b
	ld a,(0d1bch)		;d31c   ; el color
	ld (pinta_pieza_color+1),a		;d31f   ; escribe dentro de la instruccion de 0xD327
pinta_pieza_colores_fila:
	push bc			;d322
	ld a,(0d0a2h)		;d323   ; el ancho
	ld b,a			;d326
pinta_pieza_color:
	ld (hl),000h		;d327   ; el color lo escribe 0xD31C
	inc hl			;d329
	djnz pinta_pieza_color		;d32a   ; una fila
	ld bc,00000h		;d32c   ; a la fila siguiente; lo escribe 0xD2DC
	add hl,bc			;d32f
	pop bc			;d330
	djnz pinta_pieza_colores_fila		;d331   ; todas
	ret			;d333

; ----------------------------------------------------------------------
; VPOKE: direccion en 0xD09A y valor en 0xD098
; ----------------------------------------------------------------------
vpoke:
	ld hl,(0d09ah)		;d334   ; el puntero
	ld a,l			;d337
	di			;d338
	out (099h),a		;d339
	ld a,h			;d33b
	or 040h		;d33c   ; bit 6: escribir
	out (099h),a		;d33e
	ei			;d340
	ld a,(0d098h)		;d341   ; el valor
	out (098h),a		;d344   ; a la VRAM
	ret			;d346
vpeek:
	ld hl,(0d09ah)		;d347   ; VPEEK
	ld a,l			;d34a
	di			;d34b
	out (099h),a		;d34c
	ld a,h			;d34e
	out (099h),a		;d34f
	ei			;d351
	in a,(098h)		;d352   ; lee
	ld (0d098h),a		;d354   ; a la Y, o el valor
	ret			;d357

; ----------------------------------------------------------------------
; ===== EL ARRANQUE DE LA BIBLIOTECA =====
; Busca RAM para la pagina 1 (0x4000-0x7FFF), donde el MSX tiene el BASIC, y pone su propia interrupcion en modo 2
; ----------------------------------------------------------------------
arranca:
	di			;d358   ; nada de interrupciones mientras tanto
	in a,(099h)		;d359   ; borra el aviso del VDP
	pop hl			;d35b   ; la direccion de vuelta, antes de cambiar de pila
	ld (0d227h),sp		;d35c   ; la pila del BASIC, para volver
	ld sp,0f55ch		;d360   ; la pila nueva
	push hl			;d363   ; la direccion de vuelta, en la pila nueva
	ld b,001h		;d364   ; que ranura hay en la pagina 1
	call ranura_de_pagina		;d366   ; A = su numero de ranura
	ld (0d221h),a		;d369   ; la del BASIC
	ld a,040h		;d36c   ; busca RAM en la pagina 0x40
	ld (0d225h),a		;d36e
	call busca_ram		;d371
	jr c,$+63		;d374   ; no hay
	ld a,(0d226h)		;d376   ; la ranura encontrada
	ld (0d222h),a		;d379   ; a la de la RAM
	ld hl,04111h		;d37c   ; variables de 0x4111-0x4115 a cero
	ld bc,00005h		;d37f
	call llena		;d382
	call pone_registros		;d385   ; los registros del VDP
	ld a,0c3h		;d388   ; un jp en 0xFEE4, el gancho de escribir en pantalla de la BIOS: el rst 0x18 acaba en 0xD8DF
	ld (0fee4h),a		;d38a   ; 0xC3: jp
	ld hl,0d8dfh		;d38d
	ld (0fee5h),hl		;d390
	ld hl,04000h		;d393   ; la tabla del modo 2: 257 bytes iguales a 0x41 en 0x4000-0x4100
	ld bc,00041h		;d396
arranca_tabla:
	ld (hl),c			;d399
	inc hl			;d39a
	djnz arranca_tabla		;d39b
	ld (hl),c			;d39d
	ld a,0c3h		;d39e   ; y en 0x4141, un jp a la interrupcion
	ld (04141h),a		;d3a0
	ld hl,0d48bh		;d3a3
	ld (04142h),hl		;d3a6
	ld a,040h		;d3a9   ; la tabla esta en la pagina 0x40
	ld i,a		;d3ab   ; I = 0x40
	im 2		;d3ad   ; modo 2
	ei			;d3af
	ret			;d3b0   ; en otros juegos aqui sigue borrando la pantalla

; ----------------------------------------------------------------------
; DATOS resto_d3b1: Lo que queda del salto a borrar la pantalla
;   0xd3b1..0xd3b3  (2 bytes)
DATA_resto_d3b1:
	defb 0cah,0d4h	; d3b1

; ======================================================================
; CODIGO 0xd3b3..0xd804  (1105 bytes)
; ======================================================================


sin_ram:
	ld a,00dh		;d3b3   ; un salto de linea
	call 000a2h		;d3b5   ; BIOS CHPUT - Displays one character
	ld hl,0d230h		;d3b8   ; Insuficiente Ram+:
sin_ram_letra:
	ld a,(hl)			;d3bb
	cp 02bh		;d3bc   ; hasta el +
	jr z,sin_ram_fin		;d3be
	call 000a2h		;d3c0   ; BIOS CHPUT - Displays one character
	inc hl			;d3c3
	jr sin_ram_letra		;d3c4
sin_ram_fin:
	ld a,0ffh		;d3c6   ; espera y reinicia el MSX
	call pausa		;d3c8
	rst 0			;d3cb   ; rst 0: arranque en frio
ranura_de_pagina:
	call 00138h		;d3cc   ; BIOS RSLREG - Reads the primary slot register | RSLREG: las cuatro ranuras primarias
	inc b			;d3cf
	push bc			;d3d0
ranura_de_pagina_corre:
	dec b			;d3d1   ; dos bits por pagina
	jr z,ranura_de_pagina_2		;d3d2
	rrca			;d3d4
	rrca			;d3d5   ; la pagina siguiente
	jr ranura_de_pagina_corre		;d3d6
ranura_de_pagina_2:
	and 003h		;d3d8
	ld e,a			;d3da
	ld d,000h		;d3db
	ld hl,0fcc1h		;d3dd   ; EXPTBL: esta ampliada?
	add hl,de			;d3e0
	ld e,a			;d3e1
	ld a,(hl)			;d3e2
	and 080h		;d3e3   ; bit 7: ampliada
	or e			;d3e5   ; ranura, con su bit 7
	ld e,a			;d3e6
	inc hl			;d3e7   ; y la ranura secundaria, en la copia de cuatro bytes mas alla
	inc hl			;d3e8
	inc hl			;d3e9
	inc hl			;d3ea
	ld a,(hl)			;d3eb
	pop bc			;d3ec
ranura_secundaria:
	dec b			;d3ed
	jr z,ranura_secundaria_2		;d3ee
	rrca			;d3f0
	rrca			;d3f1
	jr ranura_secundaria		;d3f2
ranura_secundaria_2:
	rlca			;d3f4
	rlca			;d3f5
	and 00ch		;d3f6   ; bits 2 y 3: la secundaria
	or e			;d3f8
	ret			;d3f9
busca_ram:
	xor a			;d3fa   ; desde la ranura 0
busca_ram_ranura:
	ld (0d223h),a		;d3fb
	ld e,a			;d3fe
	ld d,000h		;d3ff
	ld hl,0fcc1h		;d401
	add hl,de			;d404   ; su sitio en EXPTBL
	bit 7,(hl)		;d405   ; si esta ampliada, mira sus cuatro
	jr nz,busca_ram_ampliada		;d407   ; si
	ld a,(0d225h)		;d409
	ld h,a			;d40c
	ld a,(0d223h)		;d40d
	ld (0d226h),a		;d410
	call 00024h		;d413   ; BIOS ENASLT - Switches to specified slot and page definitively | ENASLT: la pone en la pagina
	call es_ram		;d416   ; es RAM?
	jr nz,busca_ram_siguiente		;d419   ; no
	xor a			;d41b   ; carry a cero: encontrada
	ret			;d41c
busca_ram_siguiente:
	ld a,(0d223h)		;d41d
	inc a			;d420
	cp 004h		;d421
	jr c,busca_ram_ranura		;d423   ; las cuatro
	scf			;d425   ; carry: no hay
	ret			;d426
busca_ram_ampliada:
	xor a			;d427
busca_ram_secundaria:
	ld (0d224h),a		;d428
	rlca			;d42b
	rlca			;d42c
	and 00ch		;d42d   ; la secundaria, en los bits 2 y 3
	set 7,a		;d42f   ; bit 7: ranura ampliada
	ld e,a			;d431
	ld a,(0d223h)		;d432
	or e			;d435   ; mas la primaria
	ld e,a			;d436
	ld a,(0d225h)		;d437
	ld h,a			;d43a
	ld a,e			;d43b
	ld (0d226h),a		;d43c
	call 00024h		;d43f   ; BIOS ENASLT - Switches to specified slot and page definitively | ENASLT
	call es_ram		;d442   ; es RAM?
	jr nz,busca_ram_sig_secundaria		;d445
	xor a			;d447
	ret			;d448
busca_ram_sig_secundaria:
	ld a,(0d224h)		;d449
	inc a			;d44c
	cp 004h		;d44d
	jr c,busca_ram_secundaria		;d44f   ; las cuatro
	jr busca_ram_siguiente		;d451

; ----------------------------------------------------------------------
; Escribe DiNaMiC al principio de la pagina y mira si se queda escrito
; ----------------------------------------------------------------------
es_ram:
	ld a,(0d225h)		;d453
	ld d,a			;d456   ; DE = 0x4000
	ld e,000h		;d457
	ld hl,0d229h		;d459   ; los siete bytes de 0xD229
	push de			;d45c
	push hl			;d45d
	ld bc,00007h		;d45e
	ldir		;d461   ; escribe la firma
	pop hl			;d463
	pop de			;d464
	ld b,007h		;d465
es_ram_compara:
	ld a,(de)			;d467
	cp (hl)			;d468
	ret nz			;d469   ; no se ha quedado: no es RAM
	inc de			;d46a
	inc hl			;d46b
	djnz es_ram_compara		;d46c   ; los siete
	ret			;d46e

; ----------------------------------------------------------------------
; Quita el gancho, vuelve al modo 1 y repone la ROM del BASIC. Tambien saldria con la tecla de codigo 5, pero la tabla no da el 5 a ninguna
; ----------------------------------------------------------------------
vuelve_al_basic:
	di			;d46f
	ld a,0c9h		;d470   ; un ret en el gancho
	ld (0fee4h),a		;d472
	im 1		;d475   ; modo 1, el de la BIOS
	ld h,040h		;d477   ; pagina 0x40
	ld a,(0d221h)		;d479   ; la ranura del BASIC
	call 00024h		;d47c   ; BIOS ENASLT - Switches to specified slot and page definitively
	nop			;d47f   ; tres nop: aqui iba la llamada que pone el modo de texto
	nop			;d480
	nop			;d481
	ei			;d482   ; y las interrupciones de la BIOS
	ld sp,(0d227h)		;d483   ; la pila de antes
	ret			;d487
v_409b:
	jp 0409bh		;d488   ; jp 0x409B, un sitio de la RAM sin codigo. No llega nadie aqui

; ----------------------------------------------------------------------
; ===== LA INTERRUPCION ===== Una vez por cuadro: musica o efecto, reloj y teclado
; ----------------------------------------------------------------------
interrupcion:
	di			;d48b   ; no a medias
	push af			;d48c
	in a,(099h)		;d48d   ; el VDP avisa con el bit 7
	and a			;d48f
	jp p,interrupcion_fin		;d490   ; no era el
	push bc			;d493
	push hl			;d494
	push de			;d495
	push ix		;d496
	push iy		;d498   ; todos los registros que se usan
	call nada_de_musica		;d49a   ; la musica o el efecto: la direccion la escribe la rutina de tocar. En la cinta, un ret
	call reloj		;d49d   ; el reloj
	call mira_teclado		;d4a0   ; el teclado
	pop iy		;d4a3
	pop ix		;d4a5
	pop de			;d4a7
	pop hl			;d4a8
	pop bc			;d4a9
interrupcion_fin:
	pop af			;d4aa
	ei			;d4ab   ; otra vez
nada_de_musica:
	ret			;d4ac
reloj:
	ld hl,(04111h)		;d4ad   ; cuadros desde el arranque
	inc hl			;d4b0
	ld (04111h),hl		;d4b1   ; a cuadros
	ld a,h			;d4b4
	or l			;d4b5
	jr nz,reloj_azar		;d4b6   ; no ha dado la vuelta
	ld hl,04113h		;d4b8   ; el tercer byte
	inc (hl)			;d4bb
reloj_azar:
	ld hl,(04114h)		;d4bc   ; y la semilla del azar cambia tambien en cada cuadro
	inc hl			;d4bf
	ld (04114h),hl		;d4c0   ; a la semilla
	ret			;d4c3
mira_teclado:
	call lee_filas		;d4c4
	jp que_tecla		;d4c7
cls:
	call apaga_pantalla		;d4ca   ; la pantalla, apagada
	ld hl,00000h		;d4cd   ; el cursor, arriba a la izquierda
	ld (04102h),hl		;d4d0   ; a fila del cursor
	ld bc,01800h		;d4d3   ; patrones a cero
	xor a			;d4d6
	call llena_vram		;d4d7
	ld hl,02000h		;d4da   ; colores al de 0xD1BC
	ld bc,01800h		;d4dd
	ld a,(0d1bch)		;d4e0   ; el color
	call llena_vram		;d4e3   ; 0x1800 bytes
	ld hl,01800h		;d4e6   ; nombres 0-255 tres veces
	ld bc,00300h		;d4e9
	xor a			;d4ec
	call cuenta_en_vram		;d4ed   ; 768 nombres
enciende_pantalla:
	ld hl,0d1c5h		;d4f0   ; el registro 1
	set 6,(hl)		;d4f3   ; bit 6: pantalla encendida
registro_1:
	ld b,(hl)			;d4f5
	ld c,001h		;d4f6
escribe_registro:
	ld a,b			;d4f8   ; el valor en B y el registro en C
	out (099h),a		;d4f9
	ld a,c			;d4fb
	or 080h		;d4fc   ; bit 7: es un registro
	out (099h),a		;d4fe
	ret			;d500
apaga_pantalla:
	ld hl,0d1c5h		;d501   ; el registro 1
	res 6,(hl)		;d504   ; bit 6 a cero: apagada
	jr registro_1		;d506
pone_registros:
	ld hl,0d1cbh		;d508   ; del 7 al 0
	ld c,007h		;d50b
pone_registro:
	ld b,(hl)			;d50d
	call escribe_registro		;d50e
	dec hl			;d511
	dec c			;d512
	jp p,pone_registro		;d513   ; los ocho
	ret			;d516
llena_vram:
	ld e,a			;d517
	ld a,l			;d518   ; direccion de escritura
	out (099h),a		;d519
	ld a,h			;d51b
	or 040h		;d51c
	out (099h),a		;d51e   ; direccion
llena_vram_byte:
	ld a,e			;d520
	out (098h),a		;d521   ; un byte
	dec bc			;d523
	ld a,b			;d524
	or c			;d525
	jr nz,llena_vram_byte		;d526   ; todos
	ret			;d528
cuenta_en_vram:
	ld e,a			;d529
	ld a,l			;d52a   ; direccion de escritura
	out (099h),a		;d52b
	ld a,h			;d52d
	or 040h		;d52e
	out (099h),a		;d530
cuenta_en_vram_byte:
	ld a,e			;d532
	out (098h),a		;d533   ; el nombre
	inc e			;d535   ; 0, 1, 2... 255 y vuelta a empezar
	dec bc			;d536
	ld a,b			;d537
	or c			;d538
	jr nz,cuenta_en_vram_byte		;d539   ; todos
	ret			;d53b

; ----------------------------------------------------------------------
; Llena con el byte de 0xD53D, que en la cinta es un 0
; ----------------------------------------------------------------------
llena:
	ld (hl),000h		;d53c   ; el byte
	push hl			;d53e   ; y se copia hacia delante
	pop de			;d53f
	inc de			;d540
	dec bc			;d541
	ldir		;d542   ; el byte se va copiando a si mismo
	ret			;d544
borde:
	ld (0d1cbh),a		;d545   ; al registro 7 del VDP
	ld b,a			;d548
	ld c,007h		;d549   ; registro 7 del VDP
	jr escribe_registro		;d54b
papel:
	ld b,a			;d54d   ; cambia los cuatro bits de abajo del color
	ld a,(0d1bch)		;d54e   ; el color
	and 0f0h		;d551   ; se queda con la tinta
	jr junta_color		;d553
tinta:
	rlca			;d555   ; y los de arriba
	rlca			;d556
	rlca			;d557
	rlca			;d558   ; a los cuatro bits de arriba
	ld b,a			;d559
	ld a,(0d1bch)		;d55a   ; el color
	and 00fh		;d55d
junta_color:
	or b			;d55f   ; y los dos juntos
	ld (0d1bch),a		;d560   ; al color
	ret			;d563
lee_teclado:
	di			;d564
	call lee_filas		;d565
	ei			;d568
	ret			;d569
lee_filas:
	ld hl,04104h		;d56a   ; a 0x4104: nueve filas de teclas y dos de palanca
	xor a			;d56d
lee_fila:
	push af			;d56e
	call 00141h		;d56f   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix | SNSMAT
	di			;d572
	ld (hl),a			;d573   ; su fila
	inc hl			;d574
	pop af			;d575
	inc a			;d576
	cp 009h		;d577
	jr c,lee_fila		;d579   ; nueve filas
	ld a,001h		;d57b   ; los dos mandos: su palanca y su boton
	ld (04121h),a		;d57d   ; a que mando
	call lee_mando		;d580
	ld a,003h		;d583   ; mando 2
	ld (04121h),a		;d585   ; a que mando
	dec a			;d588   ; y su puerto
lee_mando:
	push hl			;d589
	call 000d5h		;d58a   ; BIOS GTSTCK - Returns the joystick status | GTSTCK
	di			;d58d
	ld hl,0d218h		;d58e   ; el bit que toca
	ld e,a			;d591
	ld d,000h		;d592
	add hl,de			;d594
	ld a,(hl)			;d595   ; el dibujo de bits de esa direccion
	pop hl			;d596
	ld (hl),a			;d597
	push hl			;d598
	ld a,(04121h)		;d599   ; que mando
	call 000d8h		;d59c   ; BIOS GTTRIG - Returns current trigger status | GTTRIG
	di			;d59f
	pop hl			;d5a0
	cp 0ffh		;d5a1   ; no pulsado
	jr nz,lee_mando_fin		;d5a3
	res 0,(hl)		;d5a5   ; con el boton, el bit 0
lee_mando_fin:
	inc hl			;d5a7
	ret			;d5a8

; ----------------------------------------------------------------------
; Busca la primera tecla pulsada; deja su numero en 0x410F y su letra en 0x4110
; ----------------------------------------------------------------------
que_tecla:
	ld hl,04104h		;d5a9   ; las filas del teclado
	ld b,00ah		;d5ac
que_tecla_fila:
	ld a,(hl)			;d5ae
	cp 0ffh		;d5af
	jr z,que_tecla_siguiente		;d5b1   ; nada en esta fila
	ld c,000h		;d5b3
que_tecla_bit:
	rrca			;d5b5
	jr nc,que_tecla_numero		;d5b6   ; aqui esta
	inc c			;d5b8
	jr que_tecla_bit		;d5b9
que_tecla_numero:
	ld a,00ah		;d5bb
	sub b			;d5bd   ; fila = 10 - las que quedan
	rlca			;d5be   ; fila x 8 + bit
	rlca			;d5bf
	rlca			;d5c0
	add a,c			;d5c1
	ld (0410fh),a		;d5c2   ; a numero de la tecla
	ld e,a			;d5c5
	ld d,000h		;d5c6
	ld hl,(0d1ceh)		;d5c8   ; su letra
	add hl,de			;d5cb
	ld a,(hl)			;d5cc
	cp 005h		;d5cd   ; el codigo 5 volveria al BASIC. No esta en la tabla
	jp z,vuelve_al_basic		;d5cf   ; adios
que_tecla_guarda:
	ld (04110h),a		;d5d2   ; a su letra
	ret			;d5d5
que_tecla_siguiente:
	inc hl			;d5d6
	djnz que_tecla_fila		;d5d7   ; las diez filas
	ld (0410fh),a		;d5d9   ; 0xFF: ninguna
	jr que_tecla_guarda		;d5dc
mira_tecla:
	ld l,a			;d5de
	srl l		;d5df   ; numero / 8, la fila
	srl l		;d5e1
	srl l		;d5e3   ; / 8
	ld bc,04104h		;d5e5   ; las filas del teclado
	ld h,000h		;d5e8
	add hl,bc			;d5ea
	and 007h		;d5eb   ; numero mod 8, el bit
	rlca			;d5ed
	rlca			;d5ee
	rlca			;d5ef
	or 046h		;d5f0   ; 0x46 + 8 x bit: el segundo byte de bit n,(hl)
	ld (0d5f6h),a		;d5f2   ; el bit, escrito dentro del propio bit n,(hl)
	bit 0,(hl)		;d5f5   ; bit n: 0 si esta pulsada
	ret			;d5f7
inkey:
	call mira_tecla		;d5f8
	ld h,000h		;d5fb
	jr z,inkey_si		;d5fd   ; pulsada
	ld a,0ffh		;d5ff   ; 0xFF si no esta pulsada
	ld l,a			;d601
	ret			;d602
inkey_si:
	xor a			;d603   ; 0 si lo esta
	ld l,a			;d604
	ret			;d605

; ----------------------------------------------------------------------
; RND: la semilla por 41 (sumas y desplazamientos), sin el bit 15
; ----------------------------------------------------------------------
azar:
	push de			;d606
	ld hl,(04114h)		;d607   ; la semilla
	ld d,h			;d60a
	ld e,l			;d60b
	add hl,hl			;d60c
	add hl,hl			;d60d   ; x 4
	add hl,de			;d60e   ; x 5
	add hl,hl			;d60f
	add hl,hl			;d610
	add hl,hl			;d611   ; x 40
	add hl,de			;d612   ; x 41
	res 7,h		;d613   ; sin signo
	ld (04114h),hl		;d615   ; a la semilla
	ld a,l			;d618   ; el byte bajo, para quien quiera un byte
	pop de			;d619
	ret			;d61a
azar_entre:
	ld de,(0d098h)		;d61b   ; los dos limites
	ld hl,(0d09ah)		;d61f   ; el puntero
	push de			;d622
	xor a			;d623
	sbc hl,de		;d624   ; lo que va de uno a otro
	push hl			;d626
	pop bc			;d627
	ld hl,07fffh		;d628
	call divide		;d62b   ; paso
	push hl			;d62e
	call azar		;d62f   ; el azar, a escala
	pop bc			;d632
	call divide		;d633   ; azar / paso
	pop de			;d636
	add hl,de			;d637   ; mas el primero
	ld (0d098h),hl		;d638   ; a la Y, o el valor
	ret			;d63b
doke:
	ex de,hl			;d63c
	ld (hl),e			;d63d   ; la palabra
	inc hl			;d63e
	ld (hl),d			;d63f
	inc hl			;d640
	ex de,hl			;d641
	ret			;d642

; ----------------------------------------------------------------------
; ===== INPUT ===== Que letras se admiten: aqui 0-9 y A-F
; ----------------------------------------------------------------------
letra_hexa:
	cp 030h		;d643
	jr c,input_tecla		;d645   ; menor que el 0
	cp 03ah		;d647
	jr c,cifra		;d649   ; 0 a 9
	cp 041h		;d64b
	jr c,input_tecla		;d64d   ; entre el 9 y la A
	cp 047h		;d64f
	jr nc,input_tecla		;d651   ; mayor que la F
	rst 18h			;d653   ; la pinta
	sub 037h		;d654   ; A = 10
	jr input_guarda		;d656
letra_decimal:
	cp 026h		;d658   ; un & cambia a hexadecimal
	jr nz,letra_decimal_2		;d65a   ; no lo es
	rst 18h			;d65c
	jr input_hexa		;d65d
letra_decimal_2:
	cp 030h		;d65f
	jr c,input_tecla		;d661   ; no es cifra: otra tecla
	cp 03ah		;d663
	jr nc,input_tecla		;d665   ; tampoco
cifra:
	rst 18h			;d667   ; la pinta y la pasa a numero
	sub 030h		;d668   ; 0 a 9
	jr input_guarda		;d66a
input_numero:
	ld bc,0000ah		;d66c   ; base 10, cinco cifras
	ld a,005h		;d66f
	ld de,letra_decimal		;d671
	jr input		;d674
input_hexa:
	ld bc,00010h		;d676   ; base 16, cuatro cifras
	ld a,004h		;d679
	ld de,letra_hexa		;d67b
	jr input		;d67e
input_texto:
	ld bc,00000h		;d680   ; base 0: letras sin convertir
	ld a,(0d098h)		;d683   ; la Y, o el valor
	ld de,input_pinta		;d686
input:
	ld (0411ch),de		;d689   ; a la rutina que decide
	ld (0411eh),a		;d68d   ; a cifras que caben, o 0xC9 al imprimir
	ld (0411fh),bc		;d690   ; a la base
	ld de,04146h		;d694   ; las cifras tecleadas
	ld b,000h		;d697
input_cursor:
	ld a,05fh		;d699   ; el cursor: lo pinta y vuelve atras
	rst 18h			;d69b
	ld a,008h		;d69c
	rst 18h			;d69e   ; y atras: el cursor se queda encima
	ld a,0ffh		;d69f
	ld (de),a			;d6a1   ; fin de lo tecleado
input_tecla:
	call espera_tecla_lib		;d6a2
	cp 02dh		;d6a5   ; el menos no cuenta como cifra, y vale en cualquier sitio
	jr nz,input_tecla_2		;d6a7
	dec b			;d6a9   ; no gasta sitio
	jr input_pinta		;d6aa
input_tecla_2:
	cp 00dh		;d6ac   ; RETURN acaba
	jr z,input_fin		;d6ae
	cp 07fh		;d6b0
	jr nc,input_fin		;d6b2   ; DEL y los simbolos tambien acaban
	cp 010h		;d6b4   ; borrar
	jr z,input_borra		;d6b6
	ld hl,(0411ch)		;d6b8   ; a la rutina que mira si la letra vale: 0xD643, 0xD658 o 0xD6BC
	jp (hl)			;d6bb
input_pinta:
	rst 18h			;d6bc   ; la pinta
input_guarda:
	ld (de),a			;d6bd   ; y la guarda
	inc de			;d6be
	ld a,0ffh		;d6bf
	ld (de),a			;d6c1
	inc b			;d6c2   ; una mas
	ld a,b			;d6c3
	ld hl,0411eh		;d6c4   ; cifras que caben, o 0xC9 al imprimir
	cp (hl)			;d6c7   ; con todas las cifras acaba solo, sin RETURN
	jr c,input_cursor		;d6c8   ; caben mas
input_fin:
	ld (04123h),a		;d6ca   ; con que tecla ha acabado
	ld a,020h		;d6cd   ; borra el cursor
	rst 18h			;d6cf
	ld a,(0411fh)		;d6d0   ; base 0: solo interesa el largo
	or a			;d6d3
	jr nz,input_convierte		;d6d4
	ld a,b			;d6d6   ; cuantas
	ld (0d098h),a		;d6d7   ; a la Y, o el valor
	ret			;d6da
input_convierte:
	ld de,04146h		;d6db   ; las cifras tecleadas
	ld hl,00000h		;d6de
	xor a			;d6e1
	ld (04122h),a		;d6e2   ; a hay signo menos
input_convierte_una:
	ld a,(de)			;d6e5   ; cada cifra
	cp 02dh		;d6e6   ; hay un menos: el resultado cambiara de signo
	jr nz,input_convierte_cifra		;d6e8
	ld a,001h		;d6ea
	ld (04122h),a		;d6ec   ; a hay signo menos
	jr input_convierte_sig		;d6ef
input_convierte_cifra:
	cp 0ffh		;d6f1
	jr z,input_signo		;d6f3   ; fin de lo tecleado
	push af			;d6f5
	ld bc,(0411fh)		;d6f6   ; lo que hay por la base, mas la cifra, sin mirar si se pasa de 16 bits
	call multiplica		;d6fa   ; por la base
	pop af			;d6fd
	ld c,a			;d6fe
	ld b,000h		;d6ff
	add hl,bc			;d701   ; mas la cifra
input_convierte_sig:
	inc de			;d702
	jr input_convierte_una		;d703
input_signo:
	ld a,(04122h)		;d705   ; hay signo menos
	or a			;d708
	ret z			;d709   ; no lo habia
cambia_signo:
	ld a,h			;d70a   ; complemento a dos
	cpl			;d70b
	ld h,a			;d70c
	ld a,l			;d70d
	cpl			;d70e
	ld l,a			;d70f
	inc hl			;d710   ; y uno mas
	ret			;d711
input_borra:
	ld a,b			;d712
	or a			;d713
	jr z,input_cursor		;d714   ; nada que borrar
	dec de			;d716
	dec b			;d717   ; una cifra menos
	ld a,020h		;d718
	rst 18h			;d71a   ; borra el cursor
	ld a,008h		;d71b
	rst 18h			;d71d   ; y dos atras
	ld a,010h		;d71e
input_borra_2:
	rst 18h			;d720
	jp input_cursor		;d721
multiplica:
	push de			;d724
	ld de,00000h		;d725
	ex de,hl			;d728
	ld a,010h		;d729   ; dieciseis bits
multiplica_bit:
	srl b		;d72b
	rr c		;d72d   ; el bit que toca del segundo
	jr nc,multiplica_dobla		;d72f
	add hl,de			;d731   ; suma
multiplica_dobla:
	sla e		;d732   ; el primero, por dos
	rl d		;d734
	dec a			;d736
	jr nz,multiplica_bit		;d737   ; los dieciseis
	pop de			;d739
	ret			;d73a
divide:
	push de			;d73b
	ld de,00000h		;d73c
	ex de,hl			;d73f
	ld a,010h		;d740
divide_bit:
	rl e		;d742   ; baja el bit siguiente
	rl d		;d744
	adc hl,hl		;d746
	sbc hl,bc		;d748   ; cabe?
	jr nc,divide_guarda		;d74a
	add hl,bc			;d74c   ; no: se repone
divide_guarda:
	ccf			;d74d
	dec a			;d74e
	jr nz,divide_bit		;d74f   ; los dieciseis
	rl e		;d751
	rl d		;d753
	ld (0411ah),hl		;d755   ; el resto, a 0x411A
	ex de,hl			;d758   ; HL, el cociente
	pop de			;d759
	ret			;d75a
multiplica_byte:
	ld l,a			;d75b
	ld b,008h		;d75c
	xor a			;d75e
multiplica_byte_bit:
	srl c		;d75f
	jr nc,multiplica_byte_dobla		;d761
	add a,l			;d763   ; suma
multiplica_byte_dobla:
	sla l		;d764
	djnz multiplica_byte_bit		;d766   ; ocho bits
	ret			;d768
divide_byte:
	ld l,a			;d769
	xor a			;d76a
	ld b,008h		;d76b
divide_byte_bit:
	rl l		;d76d
	adc a,a			;d76f
	sbc a,c			;d770   ; cabe?
	jr nc,divide_byte_guarda		;d771
	add a,c			;d773   ; no: se repone
divide_byte_guarda:
	ccf			;d774
	djnz divide_byte_bit		;d775   ; ocho bits
	rl l		;d777
	ld (0411ah),a		;d779   ; al resto
	ld a,l			;d77c
	ret			;d77d

; ----------------------------------------------------------------------
; Con la columna en E y la linea en A: HL = bufer de patrones + linea x ancho + columna; 0xD1BA = lo mismo en el de colores, con linea / 8
; ----------------------------------------------------------------------
direccion:
	ld d,000h		;d77e
	push de			;d780
	ld e,a			;d781
	push de			;d782
	ld hl,00000h		;d783
	ld ix,00000h		;d786
	ld a,(0d1b5h)		;d78a   ; ancho del bufer
	ld b,006h		;d78d
direccion_bit:
	rrca			;d78f
	jr nc,direccion_dobla		;d790   ; ese bit del ancho no esta
	add hl,de			;d792   ; suma
direccion_dobla:
	sla e		;d793
	rl d		;d795   ; columna, por dos
	djnz direccion_bit		;d797   ; seis bits: el ancho es menor de 64
	pop de			;d799
	srl e		;d79a   ; linea / 8
	srl e		;d79c
	srl e		;d79e
	ld a,(0d1b5h)		;d7a0   ; columnas
	ld b,006h		;d7a3
direccion_color_bit:
	rrca			;d7a5
	jr nc,direccion_color_dobla		;d7a6
	add ix,de		;d7a8   ; suma
direccion_color_dobla:
	sla e		;d7aa
	rl d		;d7ac
	djnz direccion_color_bit		;d7ae   ; seis bits
	pop bc			;d7b0
	ld de,(0d1b8h)		;d7b1   ; mas el principio del bufer de colores
	add ix,de		;d7b5
	add ix,bc		;d7b7   ; y la columna
	ld (0d1bah),ix		;d7b9   ; a su color
	ld de,(0d1b6h)		;d7bd   ; y el de patrones
	add hl,de			;d7c1
	add hl,bc			;d7c2   ; y la columna
	ret			;d7c3
pausa:
	or a			;d7c4   ; PAUSE 0 espera una tecla
	jr nz,pausa_veces		;d7c5
espera_tecla_lib:
	push hl			;d7c7
	push bc			;d7c8
	push de			;d7c9
espera_soltar:
	call espera_y_lee		;d7ca
	ld a,(04110h)		;d7cd   ; su letra
	cp 0ffh		;d7d0
	jr nz,espera_soltar		;d7d2   ; primero, que se suelte la que hubiera
espera_pulsar:
	call espera_y_lee		;d7d4
	ld a,(04110h)		;d7d7   ; su letra
	cp 0ffh		;d7da
	jr z,espera_pulsar		;d7dc   ; y luego, que se pulse otra
	pop de			;d7de
	pop bc			;d7df
	pop hl			;d7e0
	ret			;d7e1
pausa_veces:
	ld b,a			;d7e2
pausa_vuelta:
	ld hl,00362h		;d7e3   ; 866 vueltas
pausa_bucle:
	dec hl			;d7e6
	ld a,h			;d7e7
	or l			;d7e8
	jr nz,pausa_bucle		;d7e9   ; unos 27 milisegundos
	djnz pausa_vuelta		;d7eb   ; tantas veces como diga A
	ret			;d7ed
espera_y_lee:
	ld a,005h		;d7ee   ; una pausa corta, contra los rebotes
	call pausa_veces		;d7f0
	call lee_teclado		;d7f3
	jp que_tecla		;d7f6
imprime_byte:
	ld l,a			;d7f9
	ld h,000h		;d7fa

; ----------------------------------------------------------------------
; Los numeros salen sin signo, de 0 a 65535: el salto de 0xD802 es incondicional y nunca se mira si es negativo
; ----------------------------------------------------------------------
imprime_numero:
	xor a			;d7fc
	ld (04122h),a		;d7fd   ; a hay signo menos
	bit 7,h		;d800   ; miraba si era negativo
	jr $+10		;d802   ; pero sigue siempre por aqui

; ----------------------------------------------------------------------
; DATOS signoQuitado: Sacar el signo menos y cambiar el numero a positivo; el
;   jr de 0xD802 se lo salta siempre
;   0xd804..0xd80c  (8 bytes)
DATA_signoQuitado:
	defb 03eh,02dh,032h,022h,041h,0cdh,00ah,0d7h	; d804  >-2"A...

; ======================================================================
; CODIGO 0xd80c..0xd9b6  (426 bytes)
; ======================================================================


imprime_modo:
	ld a,(0d1b1h)		;d80c   ; como se tratan los ceros de delante
	cp 001h		;d80f
	jr c,imprime_modo_0		;d811   ; modo 0
	jr z,imprime_modo_1		;d813   ; modo 1
	ld bc,cero_es_espacio		;d815
	xor a			;d818
	jr imprime_base		;d819
imprime_modo_0:
	call imprime_menos		;d81b
	ld bc,cero_se_salta		;d81e
	ld a,0c9h		;d821   ; un ret: el signo ya ha salido
	jr imprime_base		;d823
imprime_modo_1:
	ld bc,cero_se_imprime		;d825
	xor a			;d828
imprime_base:
	ld (0411ch),bc		;d829   ; a la rutina que decide
	ld (0411eh),a		;d82d   ; a cifras que caben, o 0xC9 al imprimir
	ld a,(0d1b2h)		;d830   ; en hexadecimal?
	or a			;d833
	jr z,imprime_decimal		;d834   ; no
	ld a,h			;d836
	call nibble_alto		;d837   ; cuatro cifras hexadecimales
	call imprime_cifra		;d83a
	ld a,h			;d83d
	call nibble_bajo		;d83e
	call imprime_cifra		;d841
	ld a,l			;d844
	call nibble_alto		;d845
	call imprime_cifra		;d848
	ld a,l			;d84b
	call nibble_bajo		;d84c
	jr imprime_unidades		;d84f
imprime_decimal:
	ld de,0d8f0h		;d851   ; restando 10000, 1000, 100 y 10
	call cifra_decimal		;d854
	ld de,0fc18h		;d857
	call cifra_decimal		;d85a
	ld de,0ff9ch		;d85d
	call cifra_decimal		;d860
	ld de,0fff6h		;d863
	call cifra_decimal		;d866
	ld a,l			;d869   ; las unidades
	add a,030h		;d86a
imprime_unidades:
	rst 18h			;d86c   ; la ultima cifra sale siempre
	ld a,(0411eh)		;d86d   ; cifras que caben, o 0xC9 al imprimir
	or a			;d870
	ret nz			;d871   ; el signo ya ha salido
imprime_menos:
	ld a,(04122h)		;d872   ; hay signo menos
	or a			;d875
	ret z			;d876   ; no hay signo: nunca
	rst 18h			;d877
	ret			;d878
cifra_decimal:
	ld c,02fh		;d879   ; una antes del 0
cifra_decimal_resta:
	inc c			;d87b
	add hl,de			;d87c   ; resta
	jr c,cifra_decimal_resta		;d87d   ; cabe otra vez
	ex de,hl			;d87f
	ld a,d			;d880
	call cambia_signo		;d881
	cpl			;d884
	add hl,de			;d885   ; repone lo restado de mas
	ld d,a			;d886
	ld a,c			;d887   ; la cifra
imprime_cifra:
	push hl			;d888
	ld hl,(0411ch)		;d889   ; la rutina que decide
	jp (hl)			;d88c   ; a 0xD88D, 0xD89A o 0xD89D, segun lo que haya que hacer con los ceros
cero_se_salta:
	pop hl			;d88d
	cp 030h		;d88e
	ret z			;d890   ; un cero de delante: nada
primera_cifra:
	ld bc,cero_se_imprime		;d891   ; desde ahora se imprimen todas
	ld (0411ch),bc		;d894   ; a la rutina que decide
	rst 18h			;d898
	ret			;d899
cero_se_imprime:
	pop hl			;d89a
	rst 18h			;d89b
	ret			;d89c
cero_es_espacio:
	pop hl			;d89d
	cp 030h		;d89e
	jr nz,primera_cifra		;d8a0   ; cifra distinta de cero
	ld a,020h		;d8a2
	rst 18h			;d8a4
	ret			;d8a5
nibble_alto:
	and 0f0h		;d8a6
	rra			;d8a8
	rra			;d8a9
	rra			;d8aa
	rra			;d8ab
nibble_a_letra:
	add a,030h		;d8ac
	cp 03ah		;d8ae
	ret c			;d8b0   ; 0 a 9
	add a,007h		;d8b1   ; A a F
	ret			;d8b3
nibble_bajo:
	and 00fh		;d8b4
	jr nibble_a_letra		;d8b6
imprime_texto:
	pop hl			;d8b8   ; el texto va detras del call
	ld a,(hl)			;d8b9
	inc hl			;d8ba
	push hl			;d8bb   ; la direccion de vuelta, detras del texto
	or a			;d8bc   ; el 0 lo acaba y se sigue por ahi
	ret z			;d8bd   ; se acabo el texto
	rst 18h			;d8be   ; letra a letra
	jr imprime_texto		;d8bf
color_de_letra_vram:
	ld a,l			;d8c1
	di			;d8c2
	out (099h),a		;d8c3
	ld a,h			;d8c5
	add a,020h		;d8c6   ; 0x2000 mas arriba, los colores
	out (099h),a		;d8c8   ; direccion
	ei			;d8ca
	ld de,0d1bch		;d8cb   ; el color
	ld b,008h		;d8ce
color_de_letra_linea:
	ld a,(de)			;d8d0
	out (098h),a		;d8d1   ; ocho veces
	nop			;d8d3
	djnz color_de_letra_linea		;d8d4
	ret			;d8d6
color_de_letra_bufer:
	ld hl,(0d1bah)		;d8d7   ; su color
	ld a,(0d1bch)		;d8da   ; el color
	ld (hl),a			;d8dd
	ret			;d8de

; ----------------------------------------------------------------------
; ===== PINTAR UNA LETRA ===== Aqui llega el rst 0x18 por el gancho de la BIOS (0xFEE4)
; ----------------------------------------------------------------------
gancho_de_letra:
	push bc			;d8df
	push de			;d8e0
	push hl			;d8e1
	call pinta_letra		;d8e2   ; la pinta
	pop hl			;d8e5
	pop de			;d8e6
	pop bc			;d8e7
	pop af			;d8e8   ; tira las dos direcciones de la BIOS y no vuelve a ella
	pop af			;d8e9
	ret			;d8ea
pinta_letra:
	cp 020h		;d8eb   ; los codigos de control
	jr nc,pinta_letra_normal		;d8ed   ; no es de control
	cp 00dh		;d8ef
	jp z,linea_nueva		;d8f1   ; 13: linea nueva
	cp 008h		;d8f4
	jp z,atras		;d8f6   ; 8: atras
	cp 009h		;d8f9
	jp z,tabulador		;d8fb   ; 9: tabulador
	cp 010h		;d8fe
	jp z,borra_letra		;d900   ; 16: borra
pinta_letra_normal:
	ld l,a			;d903
	ld h,000h		;d904
	add hl,hl			;d906   ; ocho bytes por letra
	add hl,hl			;d907
	add hl,hl			;d908
	ld de,(0d1cch)		;d909   ; donde empieza la letra
	add hl,de			;d90d   ; HL, su dibujo
	ld a,(0d1b4h)		;d90e   ; a la pantalla o al bufer?
	or a			;d911
	jr nz,pinta_letra_bufer		;d912   ; al bufer
	ex de,hl			;d914
	ld a,(04103h)		;d915   ; columna x 8
	rlca			;d918
	rlca			;d919
	rlca			;d91a
	ld l,a			;d91b
	di			;d91c
	out (099h),a		;d91d
	ld a,(04102h)		;d91f   ; la fila es el byte alto
	or 040h		;d922   ; bit 6: escribir
	ld h,a			;d924
	out (099h),a		;d925
	ei			;d927
	ld b,008h		;d928
pinta_letra_vram:
	ld a,(de)			;d92a
	out (098h),a		;d92b   ; ocho lineas
	inc de			;d92d
	djnz pinta_letra_vram		;d92e
	call color_de_letra_vram		;d930   ; y su color
	jr avanza_cursor		;d933
pinta_letra_bufer:
	push hl			;d935
	ld a,(04103h)		;d936   ; columna del cursor
	ld e,a			;d939
	ld a,(04102h)		;d93a   ; fila del cursor
	rlca			;d93d
	rlca			;d93e
	rlca			;d93f
	call direccion		;d940   ; HL, su sitio en el bufer
	ld a,(0d1b5h)		;d943   ; columnas
	ld e,a			;d946
	ld d,000h		;d947
	pop ix		;d949
	ld b,008h		;d94b
pinta_letra_linea:
	ld a,(ix+000h)		;d94d   ; una linea
	nop			;d950
	ld (hl),a			;d951
	inc ix		;d952
	add hl,de			;d954   ; a la linea de abajo
	djnz pinta_letra_linea		;d955
	call color_de_letra_bufer		;d957   ; y su color
avanza_cursor:
	ld a,(04103h)		;d95a   ; columna del cursor
	inc a			;d95d
	ld hl,0d1b5h		;d95e   ; pasa de la ultima columna?
	cp (hl)			;d961
	jr c,pone_columna		;d962   ; no
linea_nueva:
	xor a			;d964
	ld (04103h),a		;d965   ; a columna del cursor
	ld a,(04102h)		;d968   ; fila del cursor
	inc a			;d96b
	cp 018h		;d96c
	jr c,pone_fila		;d96e   ; no ha llegado abajo
	xor a			;d970   ; vuelve arriba del todo
pone_fila:
	ld (04102h),a		;d971   ; a fila del cursor
	ret			;d974
pone_columna:
	ld (04103h),a		;d975   ; a columna del cursor
	ret			;d978
atras:
	ld a,(04103h)		;d979   ; columna del cursor
	or a			;d97c
	jr nz,atras_una		;d97d   ; dentro de la linea
	ld a,(0d1b5h)		;d97f   ; columnas
	dec a			;d982
	ld (04103h),a		;d983   ; a columna del cursor
	ld a,(04102h)		;d986   ; fila del cursor
	or a			;d989
	jr nz,sube_una		;d98a   ; hay linea encima
	ld a,017h		;d98c   ; la ultima
	jr pone_fila		;d98e
atras_una:
	dec a			;d990
	jr pone_columna		;d991
sube_una:
	dec a			;d993
	jr pone_fila		;d994
tabulador:
	ld a,(04103h)		;d996   ; columna del cursor
	or a			;d999
	ret z			;d99a
	ld b,a			;d99b
	ld a,(0d1b3h)		;d99c   ; columnas del tabulador
	ld c,a			;d99f
tabulador_salta:
	cp b			;d9a0
	jr nc,pone_columna		;d9a1   ; el siguiente multiplo
	add a,c			;d9a3
	ld hl,0d1b5h		;d9a4   ; columnas
	cp (hl)			;d9a7
	jr c,tabulador_salta		;d9a8
	jr linea_nueva		;d9aa
borra_letra:
	call atras		;d9ac   ; atras
	ld a,020h		;d9af
	call pinta_letra		;d9b1   ; un espacio encima
	jr atras		;d9b4   ; y atras otra vez

; ----------------------------------------------------------------------
; DATOS resto_d9b6: Dos bytes de mas; con la partida en marcha, aqui empiezan
;   las variables
;   0xd9b6..0xd9b8  (2 bytes)
DATA_resto_d9b6:
	defb 0ffh,061h	; d9b6
