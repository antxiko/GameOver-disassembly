; ==========================================================================
; GAME OVER - MSX (Dinamic) - el programa de la primera parte (cara A)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x041a0


; ----------------------------------------------------------------------
; Etiquetas de los otros listados de la misma parte (o dentro de una
; instruccion).
; ----------------------------------------------------------------------
colorea:	equ 0x0af06
busca_choque:	equ 0x0b234
busca_clase:	equ 0x0b2a2
pinta:	equ 0x0b30d
vuelca_ventana:	equ 0x0cb0e
s_empieza:	equ 0x0ce42
s_toca:	equ 0x0ce44
v_multiplica:	equ 0x0d16c
v_multiplica_byte:	equ 0x0d16f
v_divide:	equ 0x0d172
v_divide_byte:	equ 0x0d175
v_vuelve_al_basic:	equ 0x0d178
v_inkey:	equ 0x0d17b
v_azar:	equ 0x0d17e
v_borde:	equ 0x0d181
v_llena:	equ 0x0d184
v_cls:	equ 0x0d187
v_doke:	equ 0x0d193
v_pausa:	equ 0x0d196
v_print:	equ 0x0d199
v_print_numero:	equ 0x0d19c
v_print_byte:	equ 0x0d19f
pinta_pieza_lib:	equ 0x0d24c
vpoke:	equ 0x0d334
arranca:	equ 0x0d358

; ======================================================================
; CODIGO 0x41a0..0x4352  (434 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL PROGRAMA DE LA PRIMERA PARTE =====
; Escrito en BASIC y pasado por un compilador: cada sentencia deja siempre la misma forma. Los comentarios con una sentencia (`vidas = vidas - 1`,
; `IF ... GOTO ...`) son la traduccion de vuelta, hecha por tools/basic.py; los nombres de las variables y de las rutinas son de este
; desensamblado. Las que van de A a Z estan en orden desde 0xD098, dos bytes cada una: la X es 0xD0C6 y la Y, 0xD0C8, y son la X y la Y del
; protagonista. El tope de cada FOR va 0x34 bytes mas arriba. Los dibujos, los choques y el sonido los hace el motor, en ensamblador.
; .
; Esto arranca dos veces, las dos en 0x8FC0. Con el primer BIN, 0xD098 vale 0: se copia a la RAM de la pagina 1 (0x41A0) y vuelve al BASIC,
; que carga el segundo. Este trae 0xD098 con otra cosa: ahora salta a la copia y empieza. Por eso los saltos van ya a 0x41B9.
; ----------------------------------------------------------------------
inicio:
	call arranca		;41a0   ; GOSUB arranca
	ld a,(0d098h)		;41a3   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	or a			;41a6
	jp nz,instala		;41a7   ; IF pY <> 0 GOTO instala
	ld hl,inicio		;41aa
	ex de,hl			;41ad
	ld hl,08fc0h		;41ae
	ld bc,03e60h		;41b1
	ldir		;41b4   ; MUEVE 15968 bytes de 0x8FC0 a 0x41A0
	jp v_vuelve_al_basic		;41b6   ; GOTO v_vuelve_al_basic; y el BASIC carga el segundo BIN
instala:
	ld hl,0dfeah		;41b9
	ex de,hl			;41bc
	ld hl,08b0ah		;41bd
	ld bc,004b6h		;41c0
	ldir		;41c3   ; MUEVE 1206 bytes de 0x8B0A a 0xDFEA; los rotulos del menu, a 0xDFEA
	ld hl,0af4bh		;41c5
	ex de,hl			;41c8
	ld a,0c9h		;41c9
	ld (de),a			;41cb   ; POKE 0xAF4B, 201; un ret en el volcado viejo, que nadie llama
	ld hl,00000h		;41cc
	ld (0d0b2h),hl		;41cf   ; N = 0
	ld hl,0006fh		;41d2
	inc hl			;41d5
	ld (0d0e6h),hl		;41d6   ; finN = 112
tabla_de_lineas:
	ld hl,0b154h		;41d9   ; 0xB154: la direccion de cada una de las 112 lineas del bufer
	ld bc,(0d0b2h)		;41dc   ; N: la variable N
	add hl,bc			;41e0
	ld bc,(0d0b2h)		;41e1   ; N: la variable N
	add hl,bc			;41e5
	ex de,hl			;41e6
	ld hl,(0d0b2h)		;41e7   ; N: la variable N
	ld bc,0001eh		;41ea
	call v_multiplica		;41ed
	ld bc,0e4a0h		;41f0   ; bufer: los puntos de la ventana, 30 bytes por linea
	add hl,bc			;41f3
	call v_doke		;41f4   ; DOKE 0xB154 + N + N, N * 30 + &bufer
	ld hl,(0d0b2h)		;41f7   ; N: la variable N
	inc hl			;41fa
	ld (0d0b2h),hl		;41fb   ; N = N + 1
	ld de,(0d0e6h)		;41fe   ; finN: el de N
	xor a			;4202
	sbc hl,de		;4203
	jp c,tabla_de_lineas		;4205   ; IF N < finN GOTO tabla_de_lineas
	ld hl,0af47h		;4208   ; filaMarca: la fila de la flecha del menu
	ex de,hl			;420b
	ld a,00ah		;420c
	ld (de),a			;420e   ; POKE 0xAF47 (filaMarca), 10
	ld a,000h		;420f
	call v_borde		;4211   ; BORDER 0
	call borra_pantalla		;4214   ; GOSUB borra_pantalla
	ld hl,0d1cch		;4217   ; pLetras: donde empieza la letra
	ex de,hl			;421a
	ld hl,0abefh		;421b
	ld bc,00100h		;421e
	xor a			;4221
	sbc hl,bc		;4222
	call v_doke		;4224   ; DOKE &pLetras, 0xABEF - 256
	call s_empieza		;4227   ; GOSUB s_empieza; el sonido, en la interrupcion
al_menu:
	jp menu		;422a   ; GOTO menu

; ----------------------------------------------------------------------
; ===== EMPIEZA UNA PARTIDA ===== Variables a cero, los objetos como venian en la cinta, el marco y el marcador
; ----------------------------------------------------------------------
partida_nueva:
	call borra_pantalla		;422d   ; GOSUB borra_pantalla
	ld hl,(0d9b7h)		;4230   ; guardada: una palabra que se salva al borrar las variables; nada mas la usa
	ld (0d098h),hl		;4233   ; pY = guardada
	ld hl,0d9b7h		;4236   ; guardada: una palabra que se salva al borrar las variables; nada mas la usa
	ld bc,0012ch		;4239
	call v_llena		;423c   ; FILL desde &guardada, 300 bytes
	ld hl,(0d098h)		;423f   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ld (0d9b7h),hl		;4242   ; guardada = pY
	ld hl,0e4a0h		;4245   ; bufer: los puntos de la ventana, 30 bytes por linea
	ld bc,00d20h		;4248
	call v_llena		;424b   ; FILL desde &bufer, 3360 bytes
	ld hl,08000h		;424e   ; fondo: la copia de los puntos sin nada que se mueva
	ld bc,00d20h		;4251
	call v_llena		;4254   ; FILL desde &fondo, 3360 bytes
	ld hl,08d20h		;4257   ; fondoAtributos: la copia de sus atributos
	ld bc,001c0h		;425a
	call v_llena		;425d   ; FILL desde &fondoAtributos, 448 bytes
	ld hl,07d9eh		;4260
	ex de,hl			;4263
	ld hl,07e9dh		;4264
	ld bc,000ffh		;4267
	ldir		;426a   ; MUEVE 255 bytes de 0x7E9D a 0x7D9E; los objetos se gastan durante la partida: se copian de los originales
	ld hl,00008h		;426c
	ld (0d0a0h),hl		;426f   ; alto = 8
	ld hl,00001h		;4272
	ld (0d0a2h),hl		;4275   ; ancho = 1
	ld hl,0abf7h		;4278
	ld (0d09ah),hl		;427b   ; pDibujo = 0xABF7
	ld hl,0d2feh		;427e   ; saltoColores: el jp de pintar los colores de una pieza; con 0x18 pasa a ser un jr
	ex de,hl			;4281
	ld a,018h		;4282
	ld (de),a			;4284   ; POKE 0xD2FE (saltoColores), 24
	ld hl,0d1bch		;4285   ; color: el color con el que se pinta
	ex de,hl			;4288
	ld a,074h		;4289
	ld (de),a			;428b   ; POKE 0xD1BC (color), 116
	ld hl,00000h		;428c
	ld (0d0b2h),hl		;428f   ; N = 0
	ld hl,0001fh		;4292
	inc hl			;4295
	ld (0d0e6h),hl		;4296   ; finN = 32
marco_arriba:
	ld hl,0d098h		;4299   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;429c
	ld a,000h		;429d
	ld (de),a			;429f   ; POKE 0xD098 (pY), 0
	inc de			;42a0
	ld a,(0d0b2h)		;42a1   ; N: la variable N
	ld (de),a			;42a4   ; POKE 0xD099 (pX), N
	ld hl,0abf7h		;42a5
	ld (0d09ah),hl		;42a8   ; pDibujo = 0xABF7
	call pinta_pieza_lib		;42ab   ; GOSUB pinta_pieza_lib   (a=N, hl=0xABF7)
	ld hl,(0d0b2h)		;42ae   ; N: la variable N
	inc hl			;42b1
	ld (0d0b2h),hl		;42b2   ; N = N + 1
	ld de,(0d0e6h)		;42b5   ; finN: el de N
	xor a			;42b9
	sbc hl,de		;42ba
	jp c,marco_arriba		;42bc   ; IF N < finN GOTO marco_arriba
	ld hl,00008h		;42bf
	ld (0d0b2h),hl		;42c2   ; N = 8
	ld hl,00072h		;42c5
	inc hl			;42c8
	ld (0d0e6h),hl		;42c9   ; finN = 115
marco_lados:
	ld hl,0d098h		;42cc   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;42cf
	ld a,(0d0b2h)		;42d0   ; N: la variable N
	ld (de),a			;42d3   ; POKE 0xD098 (pY), N
	inc de			;42d4
	ld a,000h		;42d5
	ld (de),a			;42d7   ; POKE 0xD099 (pX), 0
	ld hl,0abf7h		;42d8
	ld (0d09ah),hl		;42db   ; pDibujo = 0xABF7
	call pinta_pieza_lib		;42de   ; GOSUB pinta_pieza_lib   (a=0, hl=0xABF7)
	ld hl,0d098h		;42e1   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;42e4
	ld a,(0d0b2h)		;42e5   ; N: la variable N
	ld (de),a			;42e8   ; POKE 0xD098 (pY), N
	inc de			;42e9
	ld a,01fh		;42ea
	ld (de),a			;42ec   ; POKE 0xD099 (pX), 31
	ld hl,0abf7h		;42ed
	ld (0d09ah),hl		;42f0   ; pDibujo = 0xABF7
	call pinta_pieza_lib		;42f3   ; GOSUB pinta_pieza_lib   (a=31, hl=0xABF7)
	ld hl,(0d0b2h)		;42f6   ; N: la variable N
	ld bc,00007h		;42f9
	add hl,bc			;42fc
	ld (0d0b2h),hl		;42fd   ; N = N + 7
	ld hl,(0d0b2h)		;4300   ; N: la variable N
	inc hl			;4303
	ld (0d0b2h),hl		;4304   ; N = N + 1
	ld de,(0d0e6h)		;4307   ; finN: el de N
	xor a			;430b
	sbc hl,de		;430c
	jp c,marco_lados		;430e   ; IF N < finN GOTO marco_lados
	ld hl,0d1bch		;4311   ; color: el color con el que se pinta
	ex de,hl			;4314
	ld a,0e1h		;4315
	ld (de),a			;4317   ; POKE 0xD1BC (color), 225
	call pinta_marcador		;4318   ; GOSUB pinta_marcador
	ld hl,00000h		;431b
	ld (0d9b9h),hl		;431e   ; pantalla = 0
	ld a,003h		;4321
	ld (0d9bbh),a		;4323   ; vidas = 3
	ld a,000h		;4326
	ld (0d9bdh),a		;4328   ; bestiaMuerta = 0
	ld a,00ah		;432b
	ld (0d9bfh),a		;432d   ; granadas = 10
	ld a,003h		;4330
	ld (0d9c1h),a		;4332   ; robots = 3
	ld hl,00000h		;4335
	ld (0d9c3h),hl		;4338   ; puntos = 0

; ----------------------------------------------------------------------
; Aqui se vuelve al perder una vida y al terminar. Con `terminada` a 1 sale la clave de la segunda parte
; ----------------------------------------------------------------------
nueva_vida:
	ld a,(0d9c5h)		;433b   ; terminada: ha llegado a la pantalla 19
	or a			;433e
	jp z,mira_vidas		;433f   ; IF terminada = 0 GOTO mira_vidas
	call borra_pantalla		;4342   ; GOSUB borra_pantalla
	ld a,00ah		;4345
	ld e,a			;4347
	ld a,000h		;4348
	ld d,a			;434a
	ld (04102h),de		;434b   ; LOCATE columna 0, fila 10
	call v_print		;434f   ; PRINT "CLAVE ACCESO PLANETA SCKUN 65535"

; ----------------------------------------------------------------------
; DATOS textoClave: La clave de la segunda parte, escrita tal cual: siempre es
;   la misma
;   0x4352..0x4373  (33 bytes)
DATA_textoClave:
	defb 043h,04ch,041h,056h,045h,020h,041h,043h,043h,045h,053h,04fh,020h,050h,04ch,041h	; 4352  CLAVE ACCESO PLA
	defb 04eh,045h,054h,041h,020h,053h,043h,04bh,055h,04eh,020h,036h,035h,035h,033h,035h	; 4362  NETA SCKUN 65535
	defb 000h	; 4372

; ======================================================================
; CODIGO 0x4373..0x527f  (3852 bytes)
; ======================================================================


	ld a,000h		;4373
	call v_pausa		;4375   ; PAUSE 0
	jp menu		;4378   ; GOTO menu
mira_vidas:
	ld a,(0d9bbh)		;437b   ; vidas: las que quedan
	or a			;437e
	jp nz,coloca		;437f   ; IF vidas <> 0 GOTO coloca
	jp menu		;4382   ; GOTO menu; sin vidas: al menu, sin mas
coloca:
	call pinta_vidas		;4385   ; GOSUB pinta_vidas
	call pinta_granadas		;4388   ; GOSUB pinta_granadas
	call llena_energia		;438b   ; GOSUB llena_energia
	ld hl,0ae21h		;438e   ; enemigosDeAntes: los enemigos de la pantalla que se deja
	ld bc,00064h		;4391
	call v_llena		;4394   ; FILL desde &enemigosDeAntes, 100 bytes
	ld a,000h		;4397
	ld (0d9c7h),a		;4399   ; muriendo = 0
	ld a,000h		;439c
	ld (0d9c9h),a		;439e   ; pasoBestia = 0
	ld a,000h		;43a1
	ld (0d9cbh),a		;43a3   ; escudo = 0
	ld hl,00002h		;43a6
	ld (0d9cdh),hl		;43a9   ; arma = 2
	ld a,004h		;43ac
	ld (0d9cfh),a		;43ae   ; altoArma = 4
	ld a,006h		;43b1
	ld (0d9d1h),a		;43b3   ; delante = 6
	ld a,000h		;43b6
	ld (0d9d3h),a		;43b8   ; salto = 0
	ld hl,00000h		;43bb
	ld (0d9d5h),hl		;43be   ; paso = 0
	ld hl,00000h		;43c1
	ld (0d9d7h),hl		;43c4   ; lado = 0
	ld hl,(0d9b9h)		;43c7   ; pantalla: el numero de pantalla
	ld bc,(0d9b9h)		;43ca   ; pantalla: el numero de pantalla
	add hl,bc			;43ce
	ld bc,0cc58h		;43cf
	add hl,bc			;43d2
	ld (0d0c6h),hl		;43d3   ; X = pantalla + pantalla + 0xCC58
	ld hl,(0d0c6h)		;43d6   ; su Y y su X en esa pantalla: 0xCC58, dos bytes por pantalla
	ld l,(hl)			;43d9
	ld h,000h		;43da
	ld (0d0c8h),hl		;43dc   ; Y = PEEK(X)
	ld hl,(0d0c6h)		;43df   ; X: la X del protagonista
	ld bc,00001h		;43e2
	add hl,bc			;43e5
	ld l,(hl)			;43e6
	ld h,000h		;43e7
	ld (0d0c6h),hl		;43e9   ; X = PEEK(X + 1)

; ----------------------------------------------------------------------
; ===== ENTRA EN UNA PANTALLA =====
; ----------------------------------------------------------------------
entra_en_pantalla:
	ld hl,0ae85h		;43ec   ; disparos: hasta cuatro, de cuatro bytes
	ld bc,00081h		;43ef
	call v_llena		;43f2   ; FILL desde &disparos, 129 bytes
	ld hl,00000h		;43f5
	ld (0d9d9h),hl		;43f8   ; pCanon = 0
	ld hl,00000h		;43fb
	ld (0d9dbh),hl		;43fe   ; pBidon = 0
	ld a,000h		;4401
	ld (0d9ddh),a		;4403   ; hayPlataformas = 0
	ld a,000h		;4406
	ld (0d9dfh),a		;4408   ; cuantosEnemigos = 0
	ld a,000h		;440b
	ld (0d9e1h),a		;440d   ; premio = 0
	ld a,000h		;4410
	ld (0d9e3h),a		;4412   ; vuelaGranada = 0
	call monta_pantalla		;4415   ; GOSUB monta_pantalla
	call cambia_enemigos		;4418   ; GOSUB cambia_enemigos
	ld a,(0d9e7h)		;441b   ; pantallaAnterior: de la que se viene
	ld (0d9e5h),a		;441e   ; pantallaPenultima = pantallaAnterior
	call lee_objetos		;4421   ; GOSUB lee_objetos
	ld a,(0d9b9h)		;4424   ; pantalla: el numero de pantalla
	ld e,a			;4427
	ld a,013h		;4428
	cp e			;442a
	jp nz,bucle		;442b   ; IF pantalla <> 19 GOTO bucle
	ld a,001h		;442e   ; la 19: ha llegado al final
	ld (0d9c7h),a		;4430   ; muriendo = 1
	ld a,001h		;4433
	ld (0d9c5h),a		;4435   ; terminada = 1

; ----------------------------------------------------------------------
; ===== EL BUCLE DE LA PARTIDA =====
; Una vuelta: repone el fondo en el bufer, mueve y pinta todo encima y lo vuelca. No espera a la pantalla: la vuelta dura lo que tarda
; en calcularse, y 0xCB56 rellena con una espera las que vuelcan poco.
; ----------------------------------------------------------------------
bucle:
	call repone_fondo		;4438   ; GOSUB repone_fondo
	ld a,(0d9ddh)		;443b   ; hayPlataformas: hay plataformas que se mueven
	or a			;443e
	jp z,bucle_vivo		;443f   ; IF hayPlataformas = 0 GOTO bucle_vivo
	call mueve_plataformas		;4442   ; GOSUB mueve_plataformas
bucle_vivo:
	ld a,(0d9c7h)		;4445   ; muriendo: cuadros desde que ha muerto; 0, vivo
	or a			;4448
	jp z,bucle_suelo		;4449   ; IF muriendo = 0 GOTO bucle_suelo
	jp muriendose		;444c   ; GOTO muriendose
bucle_suelo:
	ld a,(0d9e9h)		;444f   ; trepando: esta en una escalera
	or a			;4452
	jp nz,mira_derecha		;4453   ; IF trepando <> 0 GOTO mira_derecha
	call cae		;4456   ; GOSUB cae
mira_derecha:
	ld a,000h		;4459
	ld (0d9ebh),a		;445b   ; dx = 0
	ld hl,0abe5h		;445e   ; teclaArriba: las teclas elegidas, por numero: arriba
	ld bc,00003h		;4461
	add hl,bc			;4464
	ld a,(hl)			;4465
	call v_inkey		;4466
	ld hl,0d9e9h		;4469   ; trepando: esta en una escalera
	ld c,(hl)			;446c
	or c			;446d
	or a			;446e
	jp nz,mira_izquierda		;446f   ; IF (INKEY(teclaDerecha) OR trepando) <> 0 GOTO mira_izquierda
	ld a,002h		;4472   ; dos medios caracteres por vuelta
	ld (0d9ebh),a		;4474   ; dx = 2
	ld hl,00000h		;4477
	ld (0d9edh),hl		;447a   ; ladoNuevo = 0
	call anda		;447d   ; GOSUB anda
mira_izquierda:
	ld hl,0abe5h		;4480   ; teclaArriba: las teclas elegidas, por numero: arriba
	ld bc,00002h		;4483
	add hl,bc			;4486
	ld a,(hl)			;4487
	call v_inkey		;4488
	ld hl,0d9e9h		;448b   ; trepando: esta en una escalera
	ld c,(hl)			;448e
	or c			;448f
	or a			;4490
	jp nz,mira_disparo		;4491   ; IF (INKEY(teclaIzquierda) OR trepando) <> 0 GOTO mira_disparo
	ld a,0feh		;4494
	ld (0d9ebh),a		;4496   ; dx = 254
	ld hl,00248h		;4499
	ld (0d9edh),hl		;449c   ; ladoNuevo = 584
	call anda		;449f   ; GOSUB anda
mira_disparo:
	ld hl,0abe5h		;44a2   ; teclaArriba: las teclas elegidas, por numero: arriba
	ld bc,00004h		;44a5
	add hl,bc			;44a8
	ld a,(hl)			;44a9
	call v_inkey		;44aa
	or a			;44ad
	jp nz,mira_salida_derecha		;44ae   ; IF INKEY(teclaDisparo) <> 0 GOTO mira_salida_derecha
	ld a,(0d9efh)		;44b1   ; disparoPulsado: la tecla de disparo sigue apretada
	ld hl,0d9e9h		;44b4   ; trepando: esta en una escalera
	ld c,(hl)			;44b7
	or c			;44b8
	or a			;44b9
	jp nz,mira_salida_derecha		;44ba   ; IF (disparoPulsado OR trepando) <> 0 GOTO mira_salida_derecha
	call dispara		;44bd   ; GOSUB dispara; un disparo por pulsacion

; ----------------------------------------------------------------------
; La pantalla tiene 60 medios caracteres de ancho: con la X entre 58 y 128 ha salido por la derecha; con mas de 253 (o sea, menos de -2),
; por la izquierda. Pasa a la siguiente o a la anterior: no hay mas conexiones
; ----------------------------------------------------------------------
mira_salida_derecha:
	ld a,(0d9b9h)		;44c0   ; pantalla: el numero de pantalla
	ld (0d9e7h),a		;44c3   ; pantallaAnterior = pantalla
	ld a,(0d0c6h)		;44c6   ; X: la X del protagonista
	ld e,a			;44c9
	ld a,039h		;44ca
	cp e			;44cc
	jp nc,mira_salida_izquierda		;44cd   ; IF X <= 57 GOTO mira_salida_izquierda
	ld a,(0d0c6h)		;44d0   ; X: la X del protagonista
	ld e,a			;44d3
	ld a,080h		;44d4
	cp e			;44d6
	jp c,mira_salida_izquierda		;44d7   ; IF X > 128 GOTO mira_salida_izquierda
	ld a,0feh		;44da
	ld (0d0c6h),a		;44dc   ; X = 254
	ld a,(0d9b9h)		;44df   ; pantalla: el numero de pantalla
	ld c,001h		;44e2
	add a,c			;44e4
	ld (0d9b9h),a		;44e5   ; pantalla = pantalla + 1
	jp entra_en_pantalla		;44e8   ; GOTO entra_en_pantalla
mira_salida_izquierda:
	ld a,(0d0c6h)		;44eb   ; X: la X del protagonista
	ld e,a			;44ee
	ld a,0fdh		;44ef
	cp e			;44f1
	jp c,mira_granada		;44f2   ; IF X > 253 GOTO mira_granada
	ld a,(0d0c6h)		;44f5   ; X: la X del protagonista
	ld e,a			;44f8
	ld a,080h		;44f9
	cp e			;44fb
	jp nc,mira_granada		;44fc   ; IF X <= 128 GOTO mira_granada
	ld a,038h		;44ff
	ld (0d0c6h),a		;4501   ; X = 56
	ld a,(0d9b9h)		;4504   ; pantalla: el numero de pantalla
	ld c,001h		;4507
	sub c			;4509
	ld (0d9b9h),a		;450a   ; pantalla = pantalla - 1
	jp entra_en_pantalla		;450d   ; GOTO entra_en_pantalla
mira_granada:
	ld hl,0abe5h		;4510   ; teclaArriba: las teclas elegidas, por numero: arriba
	ld bc,00005h		;4513
	add hl,bc			;4516
	ld a,(hl)			;4517
	call v_inkey		;4518
	ld hl,0d9e3h		;451b   ; vuelaGranada: por donde va la granada; 0, no hay
	ld c,(hl)			;451e
	or c			;451f
	ld hl,0d9e9h		;4520   ; trepando: esta en una escalera
	ld c,(hl)			;4523
	or c			;4524
	or a			;4525
	jp nz,mira_arriba		;4526   ; IF ((INKEY(teclaGranada) OR vuelaGranada) OR trepando) <> 0 GOTO mira_arriba
	ld a,(0d9bfh)		;4529   ; granadas: las que quedan
	or a			;452c
	jp z,mira_arriba		;452d   ; IF granadas = 0 GOTO mira_arriba
	ld a,(0d0c8h)		;4530   ; Y: la Y del protagonista
	ld hl,0d9cfh		;4533   ; altoArma: a que altura del cuerpo sale el disparo
	ld c,(hl)			;4536
	add a,c			;4537
	ld (0d9f1h),a		;4538   ; granadaDesdeY = Y + altoArma
	ld a,(0d0c6h)		;453b   ; X: la X del protagonista
	ld c,002h		;453e
	add a,c			;4540
	ld (0d9f3h),a		;4541   ; granadaX = X + 2
	ld a,001h		;4544
	ld (0d9e3h),a		;4546   ; vuelaGranada = 1
	ld a,0fdh		;4549   ; sale hacia la izquierda
	ld (0d9f5h),a		;454b   ; granadaDX = 253
	ld a,(0d9bfh)		;454e   ; granadas: las que quedan
	ld c,001h		;4551
	sub c			;4553
	ld (0d9bfh),a		;4554   ; granadas = granadas - 1
	call pinta_granadas		;4557   ; GOSUB pinta_granadas
	ld hl,(0d9d7h)		;455a   ; lado: los dibujos de cada lado: 0, derecha; 584, izquierda; 1168, trepando
	ld a,h			;455d
	or l			;455e
	jp nz,mira_arriba		;455f   ; IF lado <> 0 GOTO mira_arriba
	ld a,003h		;4562   ; o hacia la derecha
	ld (0d9f5h),a		;4564   ; granadaDX = 3
mira_arriba:
	ld hl,0abe5h		;4567   ; teclaArriba: las teclas elegidas, por numero: arriba
	ld a,(hl)			;456a
	call v_inkey		;456b
	ld hl,0d9d3h		;456e   ; salto: por donde va el salto; 0, no salta
	ld c,(hl)			;4571
	or c			;4572
	or a			;4573
	jp nz,mira_abajo		;4574   ; IF (INKEY(teclaArriba) OR salto) <> 0 GOTO mira_abajo
	ld a,0fch		;4577
	ld (0d9f7h),a		;4579   ; dyEscalera = 252
	ld a,000h		;457c
	ld (0d9f9h),a		;457e   ; miraEscalera = 0
	ld hl,00010h		;4581
	ld (0d0a0h),hl		;4584   ; alto = 16
	call sube_o_baja		;4587   ; GOSUB sube_o_baja
mira_abajo:
	ld a,006h		;458a
	ld (0d9cfh),a		;458c   ; altoArma = 6
	ld a,000h		;458f
	ld (0d9fbh),a		;4591   ; agachado = 0
	ld hl,(0d9d5h)		;4594   ; paso: el dibujo del paso
	ld (0d9fdh),hl		;4597   ; dibujoPaso = paso
	ld hl,0abe5h		;459a   ; teclaArriba: las teclas elegidas, por numero: arriba
	ld bc,00001h		;459d
	add hl,bc			;45a0
	ld a,(hl)			;45a1
	call v_inkey		;45a2
	ld hl,0d9d3h		;45a5   ; salto: por donde va el salto; 0, no salta
	ld c,(hl)			;45a8
	or c			;45a9
	or a			;45aa
	jp nz,mira_si_suelta		;45ab   ; IF (INKEY(teclaAbajo) OR salto) <> 0 GOTO mira_si_suelta
	ld a,004h		;45ae
	ld (0d9f7h),a		;45b0   ; dyEscalera = 4
	ld a,010h		;45b3
	ld (0d9f9h),a		;45b5   ; miraEscalera = 16
	ld hl,00008h		;45b8
	ld (0d0a0h),hl		;45bb   ; alto = 8
	call sube_o_baja		;45be   ; GOSUB sube_o_baja
mira_si_suelta:
	ld a,000h		;45c1
	ld (0d9efh),a		;45c3   ; disparoPulsado = 0
	ld hl,0abe5h		;45c6   ; teclaArriba: las teclas elegidas, por numero: arriba
	ld bc,00004h		;45c9
	add hl,bc			;45cc
	ld a,(hl)			;45cd
	call v_inkey		;45ce
	or a			;45d1
	jp nz,mira_foso		;45d2   ; IF INKEY(teclaDisparo) <> 0 GOTO mira_foso
	ld a,001h		;45d5
	ld (0d9efh),a		;45d7   ; disparoPulsado = 1
mira_foso:
	ld a,(0d0c8h)		;45da   ; Y: la Y del protagonista
	ld e,a			;45dd
	ld a,062h		;45de
	cp e			;45e0
	jp nc,mira_golpes		;45e1   ; IF Y <= 98 GOTO mira_golpes
	ld a,(0d0c8h)		;45e4   ; Y: la Y del protagonista
	ld e,a			;45e7
	ld a,0b4h		;45e8
	cp e			;45ea
	jp c,mira_golpes		;45eb   ; IF Y > 180 GOTO mira_golpes
	call muere		;45ee   ; GOSUB muere; por debajo de la linea 98 no hay suelo: muere
mira_golpes:
	ld a,(0d9ffh)		;45f1   ; golpes: los rombos de energia por quitar
	or a			;45f4
	jp z,mira_salto		;45f5   ; IF golpes = 0 GOTO mira_salto
	call baja_energia		;45f8   ; GOSUB baja_energia
mira_salto:
	ld a,(0d9d3h)		;45fb   ; salto: por donde va el salto; 0, no salta
	or a			;45fe
	jp z,mira_abortar		;45ff   ; IF salto = 0 GOTO mira_abortar
	call salta		;4602   ; GOSUB salta
mira_abortar:
	ld hl,0abe5h		;4605   ; teclaArriba: las teclas elegidas, por numero: arriba
	ld bc,00007h		;4608
	add hl,bc			;460b
	ld a,(hl)			;460c
	call v_inkey		;460d
	or a			;4610
	jp nz,mira_canon		;4611   ; IF INKEY(teclaAbortar) <> 0 GOTO mira_canon
	jp al_menu		;4614   ; GOTO al_menu
mira_canon:
	ld hl,(0d9d9h)		;4617   ; pCanon: el canon de la pantalla; 0, no hay
	ld a,h			;461a
	or l			;461b
	jp z,mira_pausa		;461c   ; IF pCanon = 0 GOTO mira_pausa
	call mueve_canon		;461f   ; GOSUB mueve_canon
mira_pausa:
	ld hl,0abe5h		;4622   ; teclaArriba: las teclas elegidas, por numero: arriba
	ld bc,00006h		;4625
	add hl,bc			;4628
	ld a,(hl)			;4629
	call v_inkey		;462a
	or a			;462d
	jp nz,mira_bestia		;462e   ; IF INKEY(teclaPausa) <> 0 GOTO mira_bestia
	ld a,000h		;4631   ; hasta que se pulse otra tecla
	call v_pausa		;4633   ; PAUSE 0
mira_bestia:
	ld a,(0d9b9h)		;4636   ; pantalla: el numero de pantalla
	ld e,a			;4639
	ld a,00ah		;463a
	cp e			;463c
	jp nz,mira_premio		;463d   ; IF pantalla <> 10 GOTO mira_premio
	call mueve_bestia		;4640   ; GOSUB mueve_bestia
mira_premio:
	ld a,(0d9e1h)		;4643   ; premio: el dibujo del premio que sube; 0, no hay
	or a			;4646
	jp z,mira_bidon		;4647   ; IF premio = 0 GOTO mira_bidon
	call energia_sube		;464a   ; GOSUB energia_sube
mira_bidon:
	ld hl,(0d9dbh)		;464d   ; pBidon: el bidon de la pantalla; 0, no hay
	ld a,h			;4650
	or l			;4651
	jp z,mira_vuelo_granada		;4652   ; IF pBidon = 0 GOTO mira_vuelo_granada
	call pinta_bidon		;4655   ; GOSUB pinta_bidon
mira_vuelo_granada:
	ld a,(0d9e3h)		;4658   ; vuelaGranada: por donde va la granada; 0, no hay
	or a			;465b
	jp z,pinta_lo_suyo		;465c   ; IF vuelaGranada = 0 GOTO pinta_lo_suyo
	call vuela_granada		;465f   ; GOSUB vuela_granada
pinta_lo_suyo:
	ld a,008h		;4662
	ld hl,0d9fbh		;4664   ; agachado: esta agachado
	ld c,(hl)			;4667
	call v_multiplica_byte		;4668
	ld (0da01h),a		;466b   ; agachadoAlto = 8 * agachado
	ld hl,0d098h		;466e   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;4671
	ld a,(0d0c8h)		;4672   ; Y: la Y del protagonista
	ld (de),a			;4675   ; POKE 0xD098 (pY), Y
	inc de			;4676
	ld a,(0d0c6h)		;4677   ; X: la X del protagonista
	ld (de),a			;467a   ; POKE 0xD099 (pX), X
	ld hl,0ae17h		;467b   ; su caja: 21 lineas de alto (13 agachado) y 4 medios caracteres de ancho
	ex de,hl			;467e
	ld a,001h		;467f
	ld (de),a			;4681   ; POKE 0xAE17 (choquesProta), 1
	inc de			;4682
	ld a,(0da01h)		;4683   ; agachadoAlto: lo que baja al agacharse
	ld hl,0d0c8h		;4686   ; Y: la Y del protagonista
	ld c,(hl)			;4689
	add a,c			;468a
	ld c,001h		;468b
	add a,c			;468d
	ld (de),a			;468e   ; POKE 0xAE18, agachadoAlto + Y + 1
	inc de			;468f
	ld a,(0d0c6h)		;4690   ; X: la X del protagonista
	ld c,001h		;4693
	add a,c			;4695
	ld (de),a			;4696   ; POKE 0xAE19, X + 1
	inc de			;4697
	ld a,015h		;4698
	ld hl,0da01h		;469a   ; agachadoAlto: lo que baja al agacharse
	ld c,(hl)			;469d
	sub c			;469e
	ld (de),a			;469f   ; POKE 0xAE1A, 21 - agachadoAlto
	inc de			;46a0
	ld a,004h		;46a1
	ld (de),a			;46a3   ; POKE 0xAE1B, 4
	inc de			;46a4
	ld a,0ffh		;46a5
	ld (de),a			;46a7   ; POKE 0xAE1C, 255
	ld a,(0d9cbh)		;46a8   ; escudo: el dibujo del escudo; 0, sin el
	or a			;46ab
	jp z,pinta_protagonista		;46ac   ; IF escudo = 0 GOTO pinta_protagonista
	ld a,(0da03h)		;46af   ; el escudo gira cada `ritmoEscudo` vueltas; cada siete giros va mas despacio, y a la cuarta marcha se acaba
	ld c,001h		;46b2
	add a,c			;46b4
	ld (0da03h),a		;46b5   ; cuentaEscudo = cuentaEscudo + 1
	ld a,(0da03h)		;46b8   ; cuentaEscudo: cuadros desde el ultimo cambio
	ld e,a			;46bb
	ld a,(0da05h)		;46bc   ; ritmoEscudo: cada cuantos cambia
	cp e			;46bf
	jp nz,pinta_protagonista		;46c0   ; IF ritmoEscudo <> cuentaEscudo GOTO pinta_protagonista
	ld hl,0d098h		;46c3   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;46c6
	ld a,008h		;46c7
	ld hl,0d9fbh		;46c9   ; agachado: esta agachado
	ld c,(hl)			;46cc
	call v_multiplica_byte		;46cd
	ld hl,0d0c8h		;46d0   ; Y: la Y del protagonista
	ld c,(hl)			;46d3
	add a,c			;46d4
	ld c,006h		;46d5
	sub c			;46d7
	ld (de),a			;46d8   ; POKE 0xD098 (pY), 8 * agachado + Y - 6
	inc de			;46d9
	ld a,(0d0c6h)		;46da   ; X: la X del protagonista
	ld c,001h		;46dd
	sub c			;46df
	ld (de),a			;46e0   ; POKE 0xD099 (pX), X - 1
	ld hl,(0d9cbh)		;46e1   ; 130 bytes por dibujo: los de 0xA644 y 0xA6C6
	ld bc,00082h		;46e4
	call v_multiplica		;46e7
	ld bc,0906ah		;46ea
	add hl,bc			;46ed
	ld bc,01558h		;46ee
	add hl,bc			;46f1
	ld (0d09ah),hl		;46f2   ; pDibujo = escudo * 130 + 0x906A + 5464
	call pinta_con_su_color		;46f5   ; GOSUB pinta_con_su_color
	ld a,000h		;46f8
	ld (0da03h),a		;46fa   ; cuentaEscudo = 0
	ld a,(0d9cbh)		;46fd   ; escudo: el dibujo del escudo; 0, sin el
	ld c,001h		;4700
	add a,c			;4702
	ld (0d9cbh),a		;4703   ; escudo = escudo + 1
	ld a,(0d9cbh)		;4706   ; escudo: el dibujo del escudo; 0, sin el
	ld e,a			;4709
	ld a,003h		;470a
	cp e			;470c
	jp nz,pinta_protagonista		;470d   ; IF escudo <> 3 GOTO pinta_protagonista
	ld a,001h		;4710
	ld (0d9cbh),a		;4712   ; escudo = 1
	ld a,(0da07h)		;4715   ; vueltasEscudo: las que lleva
	ld c,001h		;4718
	add a,c			;471a
	ld (0da07h),a		;471b   ; vueltasEscudo = vueltasEscudo + 1
	ld a,(0da07h)		;471e   ; vueltasEscudo: las que lleva
	ld e,a			;4721
	ld a,007h		;4722
	cp e			;4724
	jp nz,pinta_protagonista		;4725   ; IF vueltasEscudo <> 7 GOTO pinta_protagonista
	ld a,000h		;4728
	ld (0da07h),a		;472a   ; vueltasEscudo = 0
	ld a,(0da05h)		;472d   ; ritmoEscudo: cada cuantos cambia
	ld c,001h		;4730
	add a,c			;4732
	ld (0da05h),a		;4733   ; ritmoEscudo = ritmoEscudo + 1
	ld a,(0da05h)		;4736   ; ritmoEscudo: cada cuantos cambia
	ld e,a			;4739
	ld a,004h		;473a
	cp e			;473c
	jp nz,pinta_protagonista		;473d   ; IF ritmoEscudo <> 4 GOTO pinta_protagonista
	ld a,000h		;4740
	ld (0d9cbh),a		;4742   ; escudo = 0
pinta_protagonista:
	call mueve_explosiones		;4745   ; GOSUB mueve_explosiones
	ld hl,0d1bch		;4748   ; color: el color con el que se pinta
	ex de,hl			;474b
	ld a,007h		;474c
	ld (de),a			;474e   ; POKE 0xD1BC (color), 7
	ld hl,0d098h		;474f   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;4752
	ld a,(0d0c8h)		;4753   ; Y: la Y del protagonista
	ld (de),a			;4756   ; POKE 0xD098 (pY), Y
	inc de			;4757
	ld a,(0d0c6h)		;4758   ; X: la X del protagonista
	ld (de),a			;475b   ; POKE 0xD099 (pX), X
	ld hl,06e5eh		;475c   ; 0x6E5E + el paso + el lado
	ld bc,(0d9fdh)		;475f   ; dibujoPaso: el paso que se pinta
	add hl,bc			;4763
	ld bc,(0d9d7h)		;4764   ; lado: los dibujos de cada lado: 0, derecha; 584, izquierda; 1168, trepando
	add hl,bc			;4768
	ld (0d09ah),hl		;4769   ; pDibujo = 0x6E5E + dibujoPaso + lado
	call pinta		;476c   ; GOSUB pinta
	call mueve_balas		;476f   ; GOSUB mueve_balas
	call saca_enemigos		;4772   ; GOSUB saca_enemigos
	call mueve_enemigos		;4775   ; GOSUB mueve_enemigos
	call mueve_disparos		;4778   ; GOSUB mueve_disparos
	call vuelca		;477b   ; GOSUB vuelca
	jp bucle		;477e   ; GOTO bucle; y otra vuelta

; ----------------------------------------------------------------------
; Tres dibujos de 146 bytes por lado; los otros dos lados van a 584 (izquierda) y 1168 (trepando)
; ----------------------------------------------------------------------
anda:
	ld hl,(0d9edh)		;4781   ; ladoNuevo: hacia donde mira si anda
	ld (0d9d7h),hl		;4784   ; lado = ladoNuevo
	ld a,(0d9d3h)		;4787   ; salto: por donde va el salto; 0, no salta
	ld hl,0d9fbh		;478a   ; agachado: esta agachado
	ld c,(hl)			;478d
	or c			;478e
	ld hl,0da09h		;478f   ; cayendo: no pisa nada
	ld c,(hl)			;4792
	or c			;4793
	or a			;4794
	jp nz,anda_si_puede		;4795   ; IF ((salto OR agachado) OR cayendo) <> 0 GOTO anda_si_puede
	ld hl,(0d9d5h)		;4798   ; paso: el dibujo del paso
	ld bc,00092h		;479b
	add hl,bc			;479e
	ld (0d9d5h),hl		;479f   ; paso = paso + 146
	ld hl,(0d9d5h)		;47a2   ; paso: el dibujo del paso
	ex de,hl			;47a5
	ld hl,0012ch		;47a6
	xor a			;47a9
	sbc hl,de		;47aa
	jp nc,anda_si_puede		;47ac   ; IF paso <= 300 GOTO anda_si_puede
	ld hl,00000h		;47af
	ld (0d9d5h),hl		;47b2   ; paso = 0
anda_si_puede:
	ld a,(0d9d3h)		;47b5   ; salto: por donde va el salto; 0, no salta
	or a			;47b8
	jp nz,anda_si_puede_1		;47b9   ; IF salto <> 0 GOTO anda_si_puede_1
	call mira_delante		;47bc   ; GOSUB mira_delante
	ld a,(0da09h)		;47bf   ; cayendo: no pisa nada
	ld hl,0d9fbh		;47c2   ; agachado: esta agachado
	ld c,(hl)			;47c5
	or c			;47c6
	ld hl,0da0bh		;47c7   ; tropieza: hay algo solido delante
	ld c,(hl)			;47ca
	or c			;47cb
	or a			;47cc
	jp nz,anda_si_puede_1		;47cd   ; IF ((cayendo OR agachado) OR tropieza) <> 0 GOTO anda_si_puede_1
	ld a,(0d0c6h)		;47d0   ; X: la X del protagonista
	ld hl,0d9ebh		;47d3   ; dx: lo que anda en este cuadro
	ld c,(hl)			;47d6
	add a,c			;47d7
	ld (0d0c6h),a		;47d8   ; X = X + dx
anda_si_puede_1:
	ret			;47db   ; RETURN

; ----------------------------------------------------------------------
; El salto dura diez vueltas y sube lo que diga la tabla de 0xAB79: hasta 20 lineas. Se mueve siempre hacia donde iba al saltar
; ----------------------------------------------------------------------
salta:
	ld hl,0ab79h		;47dc
	ld bc,(0d9d3h)		;47df   ; salto: por donde va el salto; 0, no salta
	add hl,bc			;47e3
	ld a,(hl)			;47e4
	ld (0da0dh),a		;47e5   ; alturaSalto = PEEK(0xAB79 + salto)
	ld a,(0da0fh)		;47e8   ; saltoDesdeY: la Y de la que salta
	ld hl,0da0dh		;47eb   ; alturaSalto: lo que sube en este paso
	ld c,(hl)			;47ee
	sub c			;47ef
	ld (0d0c8h),a		;47f0   ; Y = saltoDesdeY - alturaSalto
	ld a,(0d9d3h)		;47f3   ; salto: por donde va el salto; 0, no salta
	ld c,001h		;47f6
	add a,c			;47f8
	ld (0d9d3h),a		;47f9   ; salto = salto + 1
	ld a,(0d9d3h)		;47fc   ; salto: por donde va el salto; 0, no salta
	ld e,a			;47ff
	ld a,00ah		;4800
	cp e			;4802
	jp nz,salta_y_avanza		;4803   ; IF salto <> 10 GOTO salta_y_avanza
	ld a,000h		;4806
	ld (0d9d3h),a		;4808   ; salto = 0
salta_y_avanza:
	ld a,(0d9d3h)		;480b   ; salto: por donde va el salto; 0, no salta
	ld e,a			;480e
	ld a,004h		;480f
	cp e			;4811
	jp c,salta_y_avanza_1		;4812   ; IF salto > 4 GOTO salta_y_avanza_1
	call mira_techo		;4815   ; GOSUB mira_techo
salta_y_avanza_1:
	ld a,(0da11h)		;4818   ; saltoDX: hacia donde salta
	ld (0d9ebh),a		;481b   ; dx = saltoDX
	call mira_delante		;481e   ; GOSUB mira_delante
	ld a,(0da0bh)		;4821   ; tropieza: hay algo solido delante
	or a			;4824
	jp nz,salta_y_avanza_2		;4825   ; IF tropieza <> 0 GOTO salta_y_avanza_2
	ld a,(0d0c6h)		;4828   ; X: la X del protagonista
	ld hl,0da11h		;482b   ; saltoDX: hacia donde salta
	ld c,(hl)			;482e
	add a,c			;482f
	ld (0d0c6h),a		;4830   ; X = X + saltoDX
salta_y_avanza_2:
	ret			;4833   ; RETURN

; ----------------------------------------------------------------------
; Mira si pisa algo, en las tres lineas de debajo de los pies. Si no, cae cuatro lineas por vuelta
; ----------------------------------------------------------------------
cae:
	ld a,001h		;4834
	ld (0da09h),a		;4836   ; cayendo = 1
	ld hl,0d098h		;4839   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;483c
	ld a,(0d0c8h)		;483d   ; Y: la Y del protagonista
	ld c,018h		;4840
	add a,c			;4842
	ld (de),a			;4843   ; POKE 0xD098 (pY), Y + 24
	inc de			;4844
	ld a,(0d0c6h)		;4845   ; X: la X del protagonista
	ld (de),a			;4848   ; POKE 0xD099 (pX), X
	ld hl,00003h		;4849
	ld (0d0a0h),hl		;484c   ; alto = 3
	ld hl,00006h		;484f
	ld (0d0a2h),hl		;4852   ; ancho = 6
	call choca_decorado		;4855   ; GOSUB choca_decorado
	ld a,(0d09ch)		;4858   ; choque: 0xFFFF: no toca nada; si no, el numero de orden de lo que toca
	ld e,a			;485b
	ld a,0ffh		;485c
	cp e			;485e
	jp nz,cae_mira		;485f   ; IF choque <> 255 GOTO cae_mira
	ld a,(0d0c8h)		;4862   ; Y: la Y del protagonista
	ld c,004h		;4865
	add a,c			;4867
	ld (0d0c8h),a		;4868   ; Y = Y + 4
	ret			;486b   ; RETURN
cae_mira:
	ld hl,(0d09eh)		;486c   ; pChoque: la ficha de lo que ha tocado
	ld a,(hl)			;486f
	ld (0da13h),a		;4870   ; claseTocada = PEEK(pChoque)
	ld a,(0da13h)		;4873   ; claseTocada: la clase de lo que toca
	ld e,a			;4876
	ld a,002h		;4877
	cp e			;4879
	jp c,cae_sobre		;487a   ; IF claseTocada > 2 GOTO cae_sobre
	ld hl,(0d09eh)		;487d   ; clases 0 a 2: suelo. Se queda encima
	ld bc,00001h		;4880
	add hl,bc			;4883
	ld a,(hl)			;4884
	ld c,018h		;4885
	sub c			;4887
	ld (0d0c8h),a		;4888   ; Y = PEEK(pChoque + 1) - 24
	ld a,000h		;488b
	ld (0da09h),a		;488d   ; cayendo = 0
	ld a,000h		;4890
	ld (0d9d3h),a		;4892   ; salto = 0
	ret			;4895   ; RETURN
cae_sobre:
	call coge		;4896   ; GOSUB coge
	ld a,(0d0c8h)		;4899   ; Y: la Y del protagonista
	ld c,004h		;489c
	add a,c			;489e
	ld (0d0c8h),a		;489f   ; Y = Y + 4
	ret			;48a2   ; RETURN
mira_delante:
	ld a,0feh		;48a3
	ld (0d9d1h),a		;48a5   ; delante = 254
	ld a,(0d9ebh)		;48a8   ; dx: lo que anda en este cuadro
	ld e,a			;48ab
	ld a,002h		;48ac
	cp e			;48ae
	jp nz,mira_delante_1		;48af   ; IF dx <> 2 GOTO mira_delante_1
	ld a,006h		;48b2
	ld (0d9d1h),a		;48b4   ; delante = 6
mira_delante_1:
	ld hl,0d098h		;48b7   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;48ba
	ld a,(0d0c8h)		;48bb   ; Y: la Y del protagonista
	ld c,004h		;48be
	add a,c			;48c0
	ld (de),a			;48c1   ; POKE 0xD098 (pY), Y + 4
	inc de			;48c2
	ld a,(0d0c6h)		;48c3   ; X: la X del protagonista
	ld hl,0d9d1h		;48c6   ; delante: donde se mira el choque de lado
	ld c,(hl)			;48c9
	add a,c			;48ca
	ld (de),a			;48cb   ; POKE 0xD099 (pX), X + delante
	ld hl,00010h		;48cc
	ld (0d0a0h),hl		;48cf   ; alto = 16
	ld hl,00002h		;48d2
	ld (0d0a2h),hl		;48d5   ; ancho = 2
	call choca_decorado		;48d8   ; GOSUB choca_decorado
	ld a,000h		;48db
	ld (0da0bh),a		;48dd   ; tropieza = 0
	ld a,(0d09ch)		;48e0   ; choque: 0xFFFF: no toca nada; si no, el numero de orden de lo que toca
	ld e,a			;48e3
	ld a,0ffh		;48e4
	cp e			;48e6
	jp z,mira_delante_2		;48e7   ; IF choque = 255 GOTO mira_delante_2
	call choca_de_lado		;48ea   ; GOSUB choca_de_lado
mira_delante_2:
	ret			;48ed   ; RETURN
choca_de_lado:
	ld hl,(0d09eh)		;48ee   ; pChoque: la ficha de lo que ha tocado
	ld a,(hl)			;48f1
	ld (0da13h),a		;48f2   ; claseTocada = PEEK(pChoque)
	ld a,(0da13h)		;48f5   ; claseTocada: la clase de lo que toca
	ld e,a			;48f8
	ld a,002h		;48f9
	cp e			;48fb
	jp c,coge		;48fc   ; IF claseTocada > 2 GOTO coge
	ld a,001h		;48ff   ; solido: no pasa
	ld (0da0bh),a		;4901   ; tropieza = 1
	ret			;4904   ; RETURN

; ----------------------------------------------------------------------
; ===== LO QUE HAY EN LOS BIDONES ===== Clase 12, disparo doble; 10, tres granadas; 11, el escudo; 13, una bomba que mata; 9, energia
; ----------------------------------------------------------------------
coge:
	ld a,(0da13h)		;4905   ; claseTocada: la clase de lo que toca
	ld e,a			;4908
	ld a,00ch		;4909
	cp e			;490b
	jp nz,coge_granadas		;490c   ; IF claseTocada <> 12 GOTO coge_granadas
	ld a,004h		;490f
	ld (0d9cdh),a		;4911   ; arma = 4
	call quita_bidon		;4914   ; GOSUB quita_bidon
	call suena_coger		;4917   ; GOSUB suena_coger
	ret			;491a   ; RETURN
coge_granadas:
	ld a,(0da13h)		;491b   ; claseTocada: la clase de lo que toca
	ld e,a			;491e
	ld a,00ah		;491f
	cp e			;4921
	jp nz,coge_escudo		;4922   ; IF claseTocada <> 10 GOTO coge_escudo
	call quita_bidon		;4925   ; GOSUB quita_bidon
	ld a,(0d9bfh)		;4928   ; granadas: las que quedan
	ld c,003h		;492b
	add a,c			;492d
	ld (0d9bfh),a		;492e   ; granadas = granadas + 3
	call pinta_granadas		;4931   ; GOSUB pinta_granadas
	call suena_coger		;4934   ; GOSUB suena_coger
	ret			;4937   ; RETURN
coge_escudo:
	ld a,(0da13h)		;4938   ; claseTocada: la clase de lo que toca
	ld e,a			;493b
	ld a,00bh		;493c
	cp e			;493e
	jp nz,coge_bomba		;493f   ; IF claseTocada <> 11 GOTO coge_bomba
	ld a,000h		;4942
	ld (0da07h),a		;4944   ; vueltasEscudo = 0
	ld a,001h		;4947
	ld (0da05h),a		;4949   ; ritmoEscudo = 1
	ld a,000h		;494c
	ld (0da03h),a		;494e   ; cuentaEscudo = 0
	ld a,001h		;4951
	ld (0d9cbh),a		;4953   ; escudo = 1
	call quita_bidon		;4956   ; GOSUB quita_bidon
	call suena_coger		;4959   ; GOSUB suena_coger
	ret			;495c   ; RETURN
coge_bomba:
	ld a,(0da13h)		;495d   ; claseTocada: la clase de lo que toca
	ld e,a			;4960
	ld a,00dh		;4961
	cp e			;4963
	jp nz,coge_energia		;4964   ; IF claseTocada <> 13 GOTO coge_energia
	ld a,005h		;4967
	ld (0da15h),a		;4969   ; cuantasExplosiones = 5
	ld hl,0d098h		;496c   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;496f
	ld hl,(0d09eh)		;4970   ; pChoque: la ficha de lo que ha tocado
	ld bc,00001h		;4973
	add hl,bc			;4976
	ld a,(hl)			;4977
	inc hl			;4978
	ld h,(hl)			;4979
	ld l,a			;497a
	call v_doke		;497b   ; DOKE &pY, DEEK(pChoque + 1)
	call explosiones_juntas		;497e   ; GOSUB explosiones_juntas
	call quita_bidon		;4981   ; GOSUB quita_bidon
	call muere		;4984   ; GOSUB muere; una vida menos
	ld hl,00001h		;4987
	ld (0d098h),hl		;498a   ; pY = 1
	ld hl,0d03fh		;498d
	ld bc,0003ch		;4990
	add hl,bc			;4993
	ld (0d09ah),hl		;4994   ; pDibujo = 0xD07B
	ld a,001h		;4997
	ld (0da17h),a		;4999   ; ritmo = 1
	call suena_a_ritmo		;499c   ; GOSUB suena_a_ritmo
	ret			;499f   ; RETURN
coge_energia:
	ld a,(0da13h)		;49a0   ; claseTocada: la clase de lo que toca
	ld e,a			;49a3
	ld a,009h		;49a4
	cp e			;49a6
	jp nz,coge_energia_1		;49a7   ; IF claseTocada <> 9 GOTO coge_energia_1
	call llena_energia		;49aa   ; GOSUB llena_energia
	ld a,000h		;49ad
	ld (0d9e1h),a		;49af   ; premio = 0
	ld hl,(0da19h)		;49b2   ; pPremio: la ficha de choque del bidon
	ex de,hl			;49b5
	ld a,000h		;49b6
	ld (de),a			;49b8   ; POKE pPremio, 0
	call suena_coger		;49b9   ; GOSUB suena_coger
	ret			;49bc   ; RETURN
coge_energia_1:
	ret			;49bd   ; RETURN

; ----------------------------------------------------------------------
; La barra de energia: cuatro caracteres pintados de arriba abajo en la columna 22, con color 0x81
; ----------------------------------------------------------------------
llena_energia:
	ld hl,0d1bch		;49be   ; color: el color con el que se pinta
	ex de,hl			;49c1
	ld a,081h		;49c2
	ld (de),a			;49c4   ; POKE 0xD1BC (color), 129
	ld hl,0b0f4h		;49c5
	ld (0da1bh),hl		;49c8   ; pBarra = 0xB0F4
	ld a,000h		;49cb
	ld (0d9ffh),a		;49cd   ; golpes = 0
	ld hl,00008h		;49d0
	ld (0d0a0h),hl		;49d3   ; alto = 8
	ld hl,00001h		;49d6
	ld (0d0a2h),hl		;49d9   ; ancho = 1
	ld hl,00088h		;49dc
	ld (0d0b2h),hl		;49df   ; N = 136
	ld hl,000a0h		;49e2
	inc hl			;49e5
	ld (0d0e6h),hl		;49e6   ; finN = 161
llena_energia_1:
	ld hl,0d098h		;49e9   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;49ec
	ld a,(0d0b2h)		;49ed   ; N: la variable N
	ld (de),a			;49f0   ; POKE 0xD098 (pY), N
	inc de			;49f1
	ld a,016h		;49f2
	ld (de),a			;49f4   ; POKE 0xD099 (pX), 22
	ld hl,0ac07h		;49f5
	ld (0d09ah),hl		;49f8   ; pDibujo = 0xAC07
	call pinta_pieza_lib		;49fb   ; GOSUB pinta_pieza_lib   (a=22, hl=0xAC07)
	ld hl,(0d0b2h)		;49fe   ; N: la variable N
	ld bc,00007h		;4a01
	add hl,bc			;4a04
	ld (0d0b2h),hl		;4a05   ; N = N + 7
	ld hl,(0d0b2h)		;4a08   ; N: la variable N
	inc hl			;4a0b
	ld (0d0b2h),hl		;4a0c   ; N = N + 1
	ld de,(0d0e6h)		;4a0f   ; finN: el de N
	xor a			;4a13
	sbc hl,de		;4a14
	jp c,llena_energia_1		;4a16   ; IF N < finN GOTO llena_energia_1
	ret			;4a19   ; RETURN
suena_coger:
	ld hl,00000h		;4a1a
	ld (0d098h),hl		;4a1d   ; pY = 0
	ld hl,0cf6bh		;4a20
	ld (0d09ah),hl		;4a23   ; pDibujo = 0xCF6B
	ld a,001h		;4a26
	ld (0da17h),a		;4a28   ; ritmo = 1
	call suena_a_ritmo		;4a2b   ; GOSUB suena_a_ritmo
	ret			;4a2e   ; RETURN
mira_techo:
	ld hl,0d098h		;4a2f   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;4a32
	ld a,(0d0c8h)		;4a33   ; Y: la Y del protagonista
	ld (de),a			;4a36   ; POKE 0xD098 (pY), Y
	inc de			;4a37
	ld a,(0d0c6h)		;4a38   ; X: la X del protagonista
	ld (de),a			;4a3b   ; POKE 0xD099 (pX), X
	ld hl,00004h		;4a3c
	ld (0d0a0h),hl		;4a3f   ; alto = 4
	ld hl,00006h		;4a42
	ld (0d0a2h),hl		;4a45   ; ancho = 6
	call choca_decorado		;4a48   ; GOSUB choca_decorado
	ld a,(0d09ch)		;4a4b   ; choque: 0xFFFF: no toca nada; si no, el numero de orden de lo que toca
	ld e,a			;4a4e
	ld a,0ffh		;4a4f
	cp e			;4a51
	jp z,mira_techo_1		;4a52   ; IF choque = 255 GOTO mira_techo_1
	ld hl,(0d09eh)		;4a55   ; pChoque: la ficha de lo que ha tocado
	ld a,(hl)			;4a58
	ld (0da13h),a		;4a59   ; claseTocada = PEEK(pChoque)
	ld a,(0da13h)		;4a5c   ; claseTocada: la clase de lo que toca
	ld e,a			;4a5f
	ld a,001h		;4a60
	cp e			;4a62
	jp nz,mira_techo_1		;4a63   ; IF claseTocada <> 1 GOTO mira_techo_1
	ld a,000h		;4a66   ; una clase 1 por encima corta el salto
	ld (0d9d3h),a		;4a68   ; salto = 0
	ret			;4a6b   ; RETURN
mira_techo_1:
	call coge_energia		;4a6c   ; GOSUB coge_energia
	ret			;4a6f   ; RETURN
sube_o_baja:
	ld a,(0d9e9h)		;4a70   ; trepando: esta en una escalera
	or a			;4a73
	jp z,sube_o_baja_1		;4a74   ; IF trepando = 0 GOTO sube_o_baja_1
	jp trepa		;4a77   ; GOTO trepa; en una escalera
sube_o_baja_1:
	ld a,(0da09h)		;4a7a   ; cayendo: no pisa nada
	or a			;4a7d
	jp z,sube_o_baja_2		;4a7e   ; IF cayendo = 0 GOTO sube_o_baja_2
	ret			;4a81   ; RETURN
sube_o_baja_2:
	ld a,(0d9f7h)		;4a82   ; dyEscalera: hacia donde trepa
	ld e,a			;4a85
	ld a,004h		;4a86
	cp e			;4a88
	jp nz,sube_o_baja_3		;4a89   ; IF dyEscalera <> 4 GOTO sube_o_baja_3
	ld a,018h		;4a8c
	ld (0d9f9h),a		;4a8e   ; miraEscalera = 24
	call busca_escalera		;4a91   ; GOSUB busca_escalera
	ld a,(0d09ch)		;4a94   ; choque: 0xFFFF: no toca nada; si no, el numero de orden de lo que toca
	ld e,a			;4a97
	ld a,0ffh		;4a98
	cp e			;4a9a
	jp nz,sube_o_baja_3		;4a9b   ; IF choque <> 255 GOTO sube_o_baja_3
	jp se_agacha		;4a9e   ; GOTO se_agacha
sube_o_baja_3:
	ld a,000h		;4aa1
	ld (0d9e9h),a		;4aa3   ; trepando = 0
	call busca_escalera		;4aa6   ; GOSUB busca_escalera
	ld a,(0d09ch)		;4aa9   ; choque: 0xFFFF: no toca nada; si no, el numero de orden de lo que toca
	ld e,a			;4aac
	ld a,0ffh		;4aad
	cp e			;4aaf
	jp z,se_agacha		;4ab0   ; IF choque = 255 GOTO se_agacha
	ld a,001h		;4ab3
	ld (0d9e9h),a		;4ab5   ; trepando = 1
	ld hl,(0d9d7h)		;4ab8   ; lado: los dibujos de cada lado: 0, derecha; 584, izquierda; 1168, trepando
	ld (0da1dh),hl		;4abb   ; ladoGuardado = lado
	ld hl,00000h		;4abe
	ld (0d9d5h),hl		;4ac1   ; paso = 0
	ld hl,00000h		;4ac4
	ld (0d9fdh),hl		;4ac7   ; dibujoPaso = 0
	ld hl,00490h		;4aca
	ld (0d9d7h),hl		;4acd   ; lado = 1168
	ld hl,(0d09eh)		;4ad0   ; se pone a la X de la escalera
	ld bc,00002h		;4ad3
	add hl,bc			;4ad6
	ld a,(hl)			;4ad7
	ld (0d0c6h),a		;4ad8   ; X = PEEK(pChoque + 2)
	ret			;4adb   ; RETURN
se_agacha:
	ld a,(0d9f7h)		;4adc   ; dyEscalera: hacia donde trepa
	ld e,a			;4adf
	ld a,004h		;4ae0
	cp e			;4ae2
	jp nz,salta_empieza		;4ae3   ; IF dyEscalera <> 4 GOTO salta_empieza
	ld a,00ch		;4ae6
	ld (0d9cfh),a		;4ae8   ; altoArma = 12
	ld a,001h		;4aeb
	ld (0d9fbh),a		;4aed   ; agachado = 1
	ld hl,001b6h		;4af0
	ld (0d9fdh),hl		;4af3   ; dibujoPaso = 438
	ret			;4af6   ; RETURN
salta_empieza:
	ld a,(0d0c8h)		;4af7   ; Y: la Y del protagonista
	ld (0da0fh),a		;4afa   ; saltoDesdeY = Y
	ld a,(0d9ebh)		;4afd   ; dx: lo que anda en este cuadro
	ld (0da11h),a		;4b00   ; saltoDX = dx
	ld a,001h		;4b03
	ld (0d9d3h),a		;4b05   ; salto = 1
	ret			;4b08   ; RETURN
busca_escalera:
	ld hl,0d098h		;4b09   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;4b0c
	ld a,(0d0c8h)		;4b0d   ; Y: la Y del protagonista
	ld hl,0d9f9h		;4b10   ; miraEscalera: a que altura busca la escalera
	ld c,(hl)			;4b13
	add a,c			;4b14
	ld (de),a			;4b15   ; POKE 0xD098 (pY), Y + miraEscalera
	inc de			;4b16
	ld a,(0d0c6h)		;4b17   ; X: la X del protagonista
	ld (de),a			;4b1a   ; POKE 0xD099 (pX), X
	ld hl,00006h		;4b1b
	ld (0d0a2h),hl		;4b1e   ; ancho = 6
	ld hl,0adc7h		;4b21   ; choquesDecorado: cinco bytes por pieza del decorado: clase, Y, X, alto y ancho
	ld (0d09ah),hl		;4b24   ; pDibujo = &choquesDecorado
	call busca_clase		;4b27   ; GOSUB busca_clase
	ret			;4b2a   ; RETURN
trepa:
	ld a,(0d0c8h)		;4b2b   ; Y: la Y del protagonista
	ld hl,0d9f7h		;4b2e   ; dyEscalera: hacia donde trepa
	ld c,(hl)			;4b31
	add a,c			;4b32
	ld (0d0c8h),a		;4b33   ; Y = Y + dyEscalera
	ld hl,(0d9d5h)		;4b36   ; paso: el dibujo del paso
	ld bc,00092h		;4b39
	add hl,bc			;4b3c
	ld (0d9d5h),hl		;4b3d   ; paso = paso + 146
	ld hl,(0d9d5h)		;4b40   ; paso: el dibujo del paso
	ex de,hl			;4b43
	ld hl,00124h		;4b44
	xor a			;4b47
	sbc hl,de		;4b48
	jp nz,trepa_1		;4b4a   ; IF paso <> 292 GOTO trepa_1
	ld hl,00000h		;4b4d
	ld (0d9d5h),hl		;4b50   ; paso = 0
trepa_1:
	ld a,(0d9f7h)		;4b53   ; dyEscalera: hacia donde trepa
	ld e,a			;4b56
	ld a,004h		;4b57
	cp e			;4b59
	jp nz,trepa_2		;4b5a   ; IF dyEscalera <> 4 GOTO trepa_2
	ld a,018h		;4b5d
	ld (0d9f9h),a		;4b5f   ; miraEscalera = 24
trepa_2:
	call busca_escalera		;4b62   ; GOSUB busca_escalera
	ld a,(0d09ch)		;4b65   ; choque: 0xFFFF: no toca nada; si no, el numero de orden de lo que toca
	ld e,a			;4b68
	ld a,0ffh		;4b69
	cp e			;4b6b
	jp nz,trepa_3		;4b6c   ; IF choque <> 255 GOTO trepa_3
	ld a,000h		;4b6f
	ld (0d9e9h),a		;4b71   ; trepando = 0
	ld hl,(0da1dh)		;4b74   ; ladoGuardado: hacia donde miraba antes de trepar
	ld (0d9d7h),hl		;4b77   ; lado = ladoGuardado
trepa_3:
	ret			;4b7a   ; RETURN

; ----------------------------------------------------------------------
; Hasta dos disparos a la vez, o cuatro con el doble: tantos como `arma`, contados de cuatro en cuatro bytes
; ----------------------------------------------------------------------
dispara:
	ld hl,0ae85h		;4b7b   ; disparos: hasta cuatro, de cuatro bytes
	ld (0d0b2h),hl		;4b7e   ; N = &disparos
	ld hl,00004h		;4b81
	ld bc,(0d9cdh)		;4b84   ; arma: 2, disparo sencillo; 4, doble
	call v_multiplica		;4b88
	ld bc,0ae85h		;4b8b   ; disparos: hasta cuatro, de cuatro bytes
	add hl,bc			;4b8e
	ld bc,00001h		;4b8f
	xor a			;4b92
	sbc hl,bc		;4b93
	inc hl			;4b95
	ld (0d0e6h),hl		;4b96   ; finN = 4 * arma + &disparos - 1 + 1
dispara_busca:
	ld hl,(0d0b2h)		;4b99   ; N: la variable N
	ld a,(hl)			;4b9c
	or a			;4b9d
	jp nz,dispara_busca_1		;4b9e   ; IF PEEK(N) <> 0 GOTO dispara_busca_1
	call prepara_disparo		;4ba1   ; GOSUB prepara_disparo
	ld hl,(0d0b2h)		;4ba4   ; N: la variable N
	ld bc,00001h		;4ba7
	add hl,bc			;4baa
	ex de,hl			;4bab
	ld a,(0d0c8h)		;4bac   ; Y: la Y del protagonista
	ld hl,0d9cfh		;4baf   ; altoArma: a que altura del cuerpo sale el disparo
	ld c,(hl)			;4bb2
	add a,c			;4bb3
	ld (de),a			;4bb4   ; POKE N + 1, Y + altoArma
	inc de			;4bb5
	ld a,(0d0c6h)		;4bb6   ; X: la X del protagonista
	ld hl,0da1fh		;4bb9   ; disparoDesdeX: por que lado sale el disparo
	ld c,(hl)			;4bbc
	add a,c			;4bbd
	ld (de),a			;4bbe   ; POKE N + 2, X + disparoDesdeX
	ret			;4bbf   ; RETURN
dispara_busca_1:
	ld hl,(0d0b2h)		;4bc0   ; N: la variable N
	ld bc,00003h		;4bc3
	add hl,bc			;4bc6
	ld (0d0b2h),hl		;4bc7   ; N = N + 3
	ld hl,(0d0b2h)		;4bca   ; N: la variable N
	inc hl			;4bcd
	ld (0d0b2h),hl		;4bce   ; N = N + 1
	ld de,(0d0e6h)		;4bd1   ; finN: el de N
	xor a			;4bd5
	sbc hl,de		;4bd6
	jp c,dispara_busca		;4bd8   ; IF N < finN GOTO dispara_busca
	ret			;4bdb   ; RETURN
prepara_disparo:
	ld hl,(0d0b2h)		;4bdc   ; cuatro medios caracteres por vuelta, hacia la izquierda
	ex de,hl			;4bdf
	ld a,0fch		;4be0
	ld (de),a			;4be2   ; POKE N, 252
	ld a,0feh		;4be3
	ld (0da1fh),a		;4be5   ; disparoDesdeX = 254
	ld hl,(0d9d7h)		;4be8   ; lado: los dibujos de cada lado: 0, derecha; 584, izquierda; 1168, trepando
	ld a,h			;4beb
	or l			;4bec
	jp nz,prepara_disparo_1		;4bed   ; IF lado <> 0 GOTO prepara_disparo_1
	ld a,006h		;4bf0
	ld (0da1fh),a		;4bf2   ; disparoDesdeX = 6
	ld hl,(0d0b2h)		;4bf5   ; o hacia la derecha
	ex de,hl			;4bf8
	ld a,004h		;4bf9
	ld (de),a			;4bfb   ; POKE N, 4
prepara_disparo_1:
	ld hl,0cf6bh		;4bfc
	ld bc,00032h		;4bff
	add hl,bc			;4c02
	ld (0d09ah),hl		;4c03   ; pDibujo = 0xCF9D
	ld a,000h		;4c06
	ld (0da17h),a		;4c08   ; ritmo = 0
	ld hl,(0d9cdh)		;4c0b   ; arma: 2, disparo sencillo; 4, doble
	ex de,hl			;4c0e
	ld hl,00004h		;4c0f
	xor a			;4c12
	sbc hl,de		;4c13
	jp nz,prepara_disparo_2		;4c15   ; IF arma <> 4 GOTO prepara_disparo_2
	ld hl,0cf6bh		;4c18
	ld bc,0005ah		;4c1b
	add hl,bc			;4c1e
	ld (0d09ah),hl		;4c1f   ; pDibujo = 0xCFC5
prepara_disparo_2:
	ld hl,00000h		;4c22
	ld (0d098h),hl		;4c25   ; pY = 0
	call suena_a_ritmo		;4c28   ; GOSUB suena_a_ritmo
	ret			;4c2b   ; RETURN
mueve_disparos:
	ld a,000h		;4c2c
	ld (0da21h),a		;4c2e   ; claseExplosion = 0
	ld hl,00009h		;4c31   ; el dibujo: 0x7412, el sencillo; 0x7424, el doble
	ld bc,(0d9cdh)		;4c34   ; arma: 2, disparo sencillo; 4, doble
	call v_multiplica		;4c38
	ld bc,06e5eh		;4c3b
	add hl,bc			;4c3e
	ld bc,005a2h		;4c3f
	add hl,bc			;4c42
	ld (0da23h),hl		;4c43   ; pDisparo = 9 * arma + 0x6E5E + 1442
	ld hl,0ae85h		;4c46   ; disparos: hasta cuatro, de cuatro bytes
	ld (0d0b2h),hl		;4c49   ; N = &disparos
	ld hl,00004h		;4c4c
	ld bc,(0d9cdh)		;4c4f   ; arma: 2, disparo sencillo; 4, doble
	call v_multiplica		;4c53
	ld bc,0ae85h		;4c56   ; disparos: hasta cuatro, de cuatro bytes
	add hl,bc			;4c59
	ld bc,00001h		;4c5a
	xor a			;4c5d
	sbc hl,bc		;4c5e
	inc hl			;4c60
	ld (0d0e6h),hl		;4c61   ; finN = 4 * arma + &disparos - 1 + 1
mueve_un_disparo:
	ld hl,(0d0b2h)		;4c64   ; N: la variable N
	ld a,(hl)			;4c67
	ld (0da25h),a		;4c68   ; disparoDX = PEEK(N)
	ld a,(0da25h)		;4c6b   ; disparoDX: hacia donde va
	or a			;4c6e
	jp nz,mueve_un_disparo_1		;4c6f   ; IF disparoDX <> 0 GOTO mueve_un_disparo_1
	jp mueve_un_disparo_4		;4c72   ; GOTO mueve_un_disparo_4
mueve_un_disparo_1:
	ld hl,0d098h		;4c75   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;4c78
	ld hl,(0d0b2h)		;4c79   ; N: la variable N
	ld bc,00001h		;4c7c
	add hl,bc			;4c7f
	ld a,(hl)			;4c80
	inc hl			;4c81
	ld h,(hl)			;4c82
	ld l,a			;4c83
	call v_doke		;4c84   ; DOKE &pY, DEEK(N + 1)
	ld hl,(0da23h)		;4c87   ; pDisparo: el dibujo del disparo
	ld (0d09ah),hl		;4c8a   ; pDibujo = pDisparo
	call pinta_con_su_color		;4c8d   ; GOSUB pinta_con_su_color
	ld hl,00005h		;4c90
	ld (0d0a0h),hl		;4c93   ; alto = 5
	ld hl,00003h		;4c96
	ld (0d0a2h),hl		;4c99   ; ancho = 3
	call choca_enemigo		;4c9c   ; GOSUB choca_enemigo
	ld a,(0d09ch)		;4c9f   ; choque: 0xFFFF: no toca nada; si no, el numero de orden de lo que toca
	ld e,a			;4ca2
	ld a,0ffh		;4ca3
	cp e			;4ca5
	jp z,mueve_un_disparo_2		;4ca6   ; IF choque = 255 GOTO mueve_un_disparo_2
	call nueva_explosion		;4ca9   ; GOSUB nueva_explosion
	ld hl,(0d0b2h)		;4cac   ; N: la variable N
	ex de,hl			;4caf
	ld a,000h		;4cb0
	ld (de),a			;4cb2   ; POKE N, 0
	ld a,003h		;4cb3
	ld (0da15h),a		;4cb5   ; cuantasExplosiones = 3
	call enemigo_tocado		;4cb8   ; GOSUB enemigo_tocado
mueve_un_disparo_2:
	call choca_decorado		;4cbb   ; GOSUB choca_decorado
	ld a,(0d09ch)		;4cbe   ; choque: 0xFFFF: no toca nada; si no, el numero de orden de lo que toca
	ld e,a			;4cc1
	ld a,0ffh		;4cc2
	cp e			;4cc4
	jp z,mueve_un_disparo_3		;4cc5   ; IF choque = 255 GOTO mueve_un_disparo_3
	call decorado_tocado		;4cc8   ; GOSUB decorado_tocado
mueve_un_disparo_3:
	ld hl,(0d0b2h)		;4ccb   ; avanza
	ld bc,00002h		;4cce
	add hl,bc			;4cd1
	ex de,hl			;4cd2
	ld hl,(0d0b2h)		;4cd3   ; N: la variable N
	ld bc,00002h		;4cd6
	add hl,bc			;4cd9
	ld a,(hl)			;4cda
	ld hl,0da25h		;4cdb   ; disparoDX: hacia donde va
	ld c,(hl)			;4cde
	add a,c			;4cdf
	ld (de),a			;4ce0   ; POKE N + 2, PEEK(N + 2) + disparoDX
	ld hl,(0d0b2h)		;4ce1   ; N: la variable N
	ld bc,00002h		;4ce4
	add hl,bc			;4ce7
	ld a,(hl)			;4ce8
	ld e,a			;4ce9
	ld a,03ch		;4cea
	cp e			;4cec
	jp nc,mueve_un_disparo_4		;4ced   ; IF PEEK(N + 2) <= 60 GOTO mueve_un_disparo_4
	ld hl,(0d0b2h)		;4cf0   ; N: la variable N
	ex de,hl			;4cf3
	ld a,000h		;4cf4
	ld (de),a			;4cf6   ; POKE N, 0
mueve_un_disparo_4:
	ld hl,(0d0b2h)		;4cf7   ; N: la variable N
	ld bc,00003h		;4cfa
	add hl,bc			;4cfd
	ld (0d0b2h),hl		;4cfe   ; N = N + 3
	ld hl,(0d0b2h)		;4d01   ; N: la variable N
	inc hl			;4d04
	ld (0d0b2h),hl		;4d05   ; N = N + 1
	ld de,(0d0e6h)		;4d08   ; finN: el de N
	xor a			;4d0c
	sbc hl,de		;4d0d
	jp c,mueve_un_disparo		;4d0f   ; IF N < finN GOTO mueve_un_disparo
	ret			;4d12   ; RETURN
enemigo_tocado:
	ld hl,(0d09eh)		;4d13   ; pChoque: la ficha de lo que ha tocado
	ld a,(hl)			;4d16
	ld (0da13h),a		;4d17   ; claseTocada = PEEK(pChoque)
	ld a,(0da13h)		;4d1a   ; claseTocada: la clase de lo que toca
	ld e,a			;4d1d
	ld a,002h		;4d1e
	cp e			;4d20
	jp nz,enemigo_tocado_1		;4d21   ; IF claseTocada <> 2 GOTO enemigo_tocado_1
	jp bestia_tocada		;4d24   ; GOTO bestia_tocada
enemigo_tocado_1:
	ld a,(0da13h)		;4d27   ; claseTocada: la clase de lo que toca
	ld e,a			;4d2a
	ld a,005h		;4d2b
	cp e			;4d2d
	jp nz,enemigo_muere		;4d2e   ; IF claseTocada <> 5 GOTO enemigo_muere
	jp robot_tocado		;4d31   ; GOTO robot_tocado
enemigo_muere:
	ld hl,(0d09eh)		;4d34   ; los puntos: la clase, mas uno. Se ven con un cero detras: de 10 a 30
	ld bc,00005h		;4d37
	add hl,bc			;4d3a
	ld l,(hl)			;4d3b
	ld h,000h		;4d3c
	ld bc,(0d9c3h)		;4d3e   ; puntos: la puntuacion, sin el cero de detras
	add hl,bc			;4d42
	ld bc,00001h		;4d43
	add hl,bc			;4d46
	ld (0d9c3h),hl		;4d47   ; puntos = PEEK(pChoque + 5) + puntos + 1
	ld hl,(0d09eh)		;4d4a   ; pChoque: la ficha de lo que ha tocado
	ex de,hl			;4d4d
	ld a,000h		;4d4e
	ld (de),a			;4d50   ; POKE pChoque, 0
	ld a,(0d9dfh)		;4d51   ; cuantosEnemigos: los que hay en la pantalla
	ld c,001h		;4d54
	sub c			;4d56
	ld (0d9dfh),a		;4d57   ; cuantosEnemigos = cuantosEnemigos - 1
	ld hl,0d098h		;4d5a   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;4d5d
	ld hl,(0d09eh)		;4d5e   ; pChoque: la ficha de lo que ha tocado
	ld bc,00001h		;4d61
	add hl,bc			;4d64
	ld a,(hl)			;4d65
	inc hl			;4d66
	ld h,(hl)			;4d67
	ld l,a			;4d68
	call v_doke		;4d69   ; DOKE &pY, DEEK(pChoque + 1)
	call explosiones_juntas		;4d6c   ; GOSUB explosiones_juntas
	ld hl,00001h		;4d6f
	ld (0d098h),hl		;4d72   ; pY = 1
	ld hl,0cf6bh		;4d75
	ld bc,0008ch		;4d78
	add hl,bc			;4d7b
	ld (0d09ah),hl		;4d7c   ; pDibujo = 0xCFF7
	ld a,000h		;4d7f
	ld (0da17h),a		;4d81   ; ritmo = 0
	call suena_a_ritmo		;4d84   ; GOSUB suena_a_ritmo
	ret			;4d87   ; RETURN
canon_tocado:
	ld hl,(0d9d9h)		;4d88   ; pCanon: el canon de la pantalla; 0, no hay
	ld bc,00003h		;4d8b
	add hl,bc			;4d8e
	ld a,(hl)			;4d8f
	ld c,001h		;4d90
	add a,c			;4d92
	ld (0da27h),a		;4d93   ; golpesCanon = PEEK(pCanon + 3) + 1
	ld hl,(0d9d9h)		;4d96   ; pCanon: el canon de la pantalla; 0, no hay
	ld bc,00003h		;4d99
	add hl,bc			;4d9c
	ex de,hl			;4d9d
	ld a,(0da27h)		;4d9e   ; golpesCanon: los que lleva el canon
	ld (de),a			;4da1   ; POKE pCanon + 3, golpesCanon
	ld a,(0da27h)		;4da2   ; golpesCanon: los que lleva el canon
	ld e,a			;4da5
	ld a,00ah		;4da6
	cp e			;4da8
	jp nz,canon_tocado_1		;4da9   ; IF golpesCanon <> 10 GOTO canon_tocado_1
	ld hl,(0da29h)		;4dac   ; al decimo disparo
	ex de,hl			;4daf
	ld a,0ffh		;4db0
	ld (de),a			;4db2   ; POKE pChoques, 255
	ld hl,(0d9d9h)		;4db3   ; pCanon: el canon de la pantalla; 0, no hay
	ld bc,00003h		;4db6
	add hl,bc			;4db9
	ex de,hl			;4dba
	ld a,000h		;4dbb
	ld (de),a			;4dbd   ; POKE pCanon + 3, 0
	ld hl,00000h		;4dbe
	ld (0d9d9h),hl		;4dc1   ; pCanon = 0
canon_tocado_1:
	ret			;4dc4   ; RETURN
decorado_tocado:
	ld hl,(0d09eh)		;4dc5   ; pChoque: la ficha de lo que ha tocado
	ld a,(hl)			;4dc8
	ld (0da2bh),a		;4dc9   ; claseGolpeada = PEEK(pChoque)
	ld a,(0da2bh)		;4dcc   ; claseGolpeada: la clase de lo que toca el disparo
	ld e,a			;4dcf
	ld a,002h		;4dd0
	cp e			;4dd2
	jp nz,decorado_tocado_canon		;4dd3   ; IF claseGolpeada <> 2 GOTO decorado_tocado_canon
	call bidon_tocado		;4dd6   ; GOSUB bidon_tocado
	jp disparo_acaba		;4dd9   ; GOTO disparo_acaba
decorado_tocado_canon:
	ld a,(0da2bh)		;4ddc   ; claseGolpeada: la clase de lo que toca el disparo
	ld e,a			;4ddf
	ld a,003h		;4de0
	cp e			;4de2
	jp nz,decorado_tocado_otro		;4de3   ; IF claseGolpeada <> 3 GOTO decorado_tocado_otro
	call canon_tocado		;4de6   ; GOSUB canon_tocado
	jp disparo_acaba		;4de9   ; GOTO disparo_acaba
decorado_tocado_otro:
	ld a,(0da2bh)		;4dec   ; claseGolpeada: la clase de lo que toca el disparo
	ld e,a			;4def
	ld a,003h		;4df0
	cp e			;4df2
	jp nc,disparo_acaba		;4df3   ; IF claseGolpeada <= 3 GOTO disparo_acaba
	ret			;4df6   ; RETURN
disparo_acaba:
	ld hl,(0d0b2h)		;4df7   ; N: la variable N
	ex de,hl			;4dfa
	ld a,000h		;4dfb
	ld (de),a			;4dfd   ; POKE N, 0
	call nueva_explosion		;4dfe   ; GOSUB nueva_explosion
	ret			;4e01   ; RETURN
bidon_tocado:
	ld hl,(0d9dbh)		;4e02   ; pBidon: el bidon de la pantalla; 0, no hay
	ld bc,00006h		;4e05
	add hl,bc			;4e08
	ld a,(hl)			;4e09
	ld (0da2dh),a		;4e0a   ; golpesBidon = PEEK(pBidon + 6)
	ld a,(0da2dh)		;4e0d   ; golpesBidon: los que lleva el bidon
	ld c,001h		;4e10
	add a,c			;4e12
	ld (0da2dh),a		;4e13   ; golpesBidon = golpesBidon + 1
	ld hl,(0d9dbh)		;4e16   ; pBidon: el bidon de la pantalla; 0, no hay
	ld bc,00006h		;4e19
	add hl,bc			;4e1c
	ex de,hl			;4e1d
	ld a,(0da2dh)		;4e1e   ; golpesBidon: los que lleva el bidon
	ld (de),a			;4e21   ; POKE pBidon + 6, golpesBidon
	ld a,(0da2dh)		;4e22   ; al tercer disparo se abre
	ld e,a			;4e25
	ld a,002h		;4e26
	cp e			;4e28
	jp c,bidon_tocado_1		;4e29   ; IF golpesBidon > 2 GOTO bidon_tocado_1
	ret			;4e2c   ; RETURN
bidon_tocado_1:
	ld hl,(0d9dbh)		;4e2d   ; pBidon: el bidon de la pantalla; 0, no hay
	ld l,(hl)			;4e30
	ld h,000h		;4e31
	ld bc,00008h		;4e33
	call v_divide		;4e36
	ld (0da2fh),hl		;4e39   ; filaBidon = PEEK(pBidon) / 8
	ld hl,(0d9dbh)		;4e3c   ; pBidon: el bidon de la pantalla; 0, no hay
	ld bc,00001h		;4e3f
	add hl,bc			;4e42
	ld l,(hl)			;4e43
	ld h,000h		;4e44
	ld bc,00002h		;4e46
	add hl,bc			;4e49
	ld bc,00002h		;4e4a
	call v_divide		;4e4d
	ld bc,00001h		;4e50
	add hl,bc			;4e53
	ld (0da31h),hl		;4e54   ; columnaBidon = (PEEK(pBidon + 1) + 2) / 2 + 1
	ld hl,(0da2fh)		;4e57   ; filaBidon: su Y, o su fila
	ld bc,00020h		;4e5a
	call v_multiplica		;4e5d
	ld bc,(0da31h)		;4e60   ; columnaBidon: su X, o su columna
	add hl,bc			;4e64
	ld bc,0f1c0h		;4e65   ; atributos: los atributos de la ventana, 32 por fila
	add hl,bc			;4e68
	ld (0d0ach),hl		;4e69   ; K = filaBidon * 32 + columnaBidon + &atributos
	ld hl,(0d0ach)		;4e6c   ; que se vuelquen otra vez dos de sus caracteres, con el color del fondo
	ex de,hl			;4e6f
	ld a,081h		;4e70
	ld (de),a			;4e72   ; POKE K, 129
	ld hl,(0d0ach)		;4e73   ; K: la variable K de un FOR
	ld bc,00020h		;4e76
	add hl,bc			;4e79
	ex de,hl			;4e7a
	ld a,081h		;4e7b
	ld (de),a			;4e7d   ; POKE K + 32, 129
	ld hl,00003h		;4e7e
	ld (0da15h),hl		;4e81   ; cuantasExplosiones = 3
	call explosiones_juntas		;4e84   ; GOSUB explosiones_juntas
	ld hl,00000h		;4e87
	ld (0d0ach),hl		;4e8a   ; K = 0
	ld hl,00003h		;4e8d
	inc hl			;4e90
	ld (0d0e0h),hl		;4e91   ; finK = 4
bidon_abre:
	call un_byte_al_azar		;4e94   ; GOSUB un_byte_al_azar
	ld a,(0da33h)		;4e97   ; con el azar por debajo de 66, un premio de los cuatro; se prueba con cada uno
	ld e,a			;4e9a
	ld a,041h		;4e9b
	cp e			;4e9d
	jp c,bidon_abre_1		;4e9e   ; IF azar > 65 GOTO bidon_abre_1
	ld hl,(0d9dbh)		;4ea1   ; pBidon: el bidon de la pantalla; 0, no hay
	ld bc,00001h		;4ea4
	xor a			;4ea7
	sbc hl,bc		;4ea8
	ex de,hl			;4eaa
	ld a,002h		;4eab
	ld (de),a			;4ead   ; POKE pBidon - 1, 2
	ld hl,(0d9dbh)		;4eae   ; la clase: 10, 11, 12 o 13
	ld bc,00007h		;4eb1
	add hl,bc			;4eb4
	ex de,hl			;4eb5
	ld a,(0d0ach)		;4eb6   ; K: la variable K de un FOR
	ld c,00ah		;4eb9
	add a,c			;4ebb
	ld (de),a			;4ebc   ; POKE pBidon + 7, K + 10
	ld hl,(0da19h)		;4ebd   ; pPremio: la ficha de choque del bidon
	ex de,hl			;4ec0
	ld a,(0d0ach)		;4ec1   ; K: la variable K de un FOR
	ld c,00ah		;4ec4
	add a,c			;4ec6
	ld (de),a			;4ec7   ; POKE pPremio, K + 10
	ld hl,(0d9dbh)		;4ec8   ; y su dibujo, de la tabla de piezas
	ld bc,00004h		;4ecb
	add hl,bc			;4ece
	ex de,hl			;4ecf
	ld hl,(0d0ach)		;4ed0   ; K: la variable K de un FOR
	ld bc,00002h		;4ed3
	call v_multiplica		;4ed6
	ld bc,07f9ch		;4ed9
	add hl,bc			;4edc
	ld bc,00048h		;4edd
	add hl,bc			;4ee0
	ld a,(hl)			;4ee1
	inc hl			;4ee2
	ld h,(hl)			;4ee3
	ld l,a			;4ee4
	ld bc,0b5a4h		;4ee5
	add hl,bc			;4ee8
	call v_doke		;4ee9   ; DOKE pBidon + 4, DEEK(K * 2 + 0x7F9C + 72) + 0xB5A4
	ret			;4eec   ; RETURN
bidon_abre_1:
	ld hl,(0d0ach)		;4eed   ; K: la variable K de un FOR
	inc hl			;4ef0
	ld (0d0ach),hl		;4ef1   ; K = K + 1
	ld de,(0d0e0h)		;4ef4   ; finK: el de K
	xor a			;4ef8
	sbc hl,de		;4ef9
	jp c,bidon_abre		;4efb   ; IF K < finK GOTO bidon_abre
	call quita_bidon		;4efe   ; GOSUB quita_bidon; ninguno: sale un corazon de energia, que sube
	ld a,001h		;4f01
	ld (0d9e1h),a		;4f03   ; premio = 1
	ld hl,(0d09eh)		;4f06   ; pChoque: la ficha de lo que ha tocado
	ld bc,00001h		;4f09
	add hl,bc			;4f0c
	ld a,(hl)			;4f0d
	ld c,004h		;4f0e
	add a,c			;4f10
	ld (0da35h),a		;4f11   ; premioY = PEEK(pChoque + 1) + 4
	ld hl,(0d09eh)		;4f14   ; pChoque: la ficha de lo que ha tocado
	ld bc,00002h		;4f17
	add hl,bc			;4f1a
	ld a,(hl)			;4f1b
	ld c,001h		;4f1c
	add a,c			;4f1e
	ld (0da37h),a		;4f1f   ; premioX = PEEK(pChoque + 2) + 1
	ret			;4f22   ; RETURN
un_byte_al_azar:
	call v_azar		;4f23
	ld (0da33h),a		;4f26   ; azar = RND
	ret			;4f29   ; RETURN
energia_sube:
	ld hl,0d1bch		;4f2a   ; color: el color con el que se pinta
	ex de,hl			;4f2d
	ld a,002h		;4f2e
	ld (de),a			;4f30   ; POKE 0xD1BC (color), 2
	ld hl,(0da19h)		;4f31   ; pPremio: la ficha de choque del bidon
	ex de,hl			;4f34
	ld a,009h		;4f35
	ld (de),a			;4f37   ; POKE pPremio, 9
	inc de			;4f38
	ld a,(0da35h)		;4f39   ; premioY: la Y del premio
	ld (de),a			;4f3c   ; POKE pPremio + 1, premioY
	inc de			;4f3d
	ld a,(0da37h)		;4f3e   ; premioX: su X
	ld (de),a			;4f41   ; POKE pPremio + 2, premioX
	inc de			;4f42
	ld a,008h		;4f43
	ld (de),a			;4f45   ; POKE pPremio + 3, 8
	inc de			;4f46
	ld a,004h		;4f47
	ld (de),a			;4f49   ; POKE pPremio + 4, 4
	ld hl,0d098h		;4f4a   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;4f4d
	ld a,(0da35h)		;4f4e   ; premioY: la Y del premio
	ld (de),a			;4f51   ; POKE 0xD098 (pY), premioY
	inc de			;4f52
	ld a,(0da37h)		;4f53   ; premioX: su X
	ld (de),a			;4f56   ; POKE 0xD099 (pX), premioX
	ld hl,00022h		;4f57   ; 34 bytes por dibujo, desde 0xCA86
	ld bc,(0d9e1h)		;4f5a   ; premio: el dibujo del premio que sube; 0, no hay
	call v_multiplica		;4f5e
	ld bc,0b5a4h		;4f61
	add hl,bc			;4f64
	ld bc,014c0h		;4f65
	add hl,bc			;4f68
	ld (0d09ah),hl		;4f69   ; pDibujo = 34 * premio + 0xB5A4 + 5312
	call pinta		;4f6c   ; GOSUB pinta
	ld a,(0da35h)		;4f6f   ; dos lineas por vuelta
	ld c,002h		;4f72
	sub c			;4f74
	ld (0da35h),a		;4f75   ; premioY = premioY - 2
	ld a,(0d9e1h)		;4f78   ; premio: el dibujo del premio que sube; 0, no hay
	ld c,001h		;4f7b
	add a,c			;4f7d
	ld (0d9e1h),a		;4f7e   ; premio = premio + 1
	ld a,(0d9e1h)		;4f81   ; premio: el dibujo del premio que sube; 0, no hay
	ld e,a			;4f84
	ld a,005h		;4f85
	cp e			;4f87
	jp nz,energia_sube_1		;4f88   ; IF premio <> 5 GOTO energia_sube_1
	ld a,001h		;4f8b
	ld (0d9e1h),a		;4f8d   ; premio = 1
energia_sube_1:
	ld a,(0da35h)		;4f90   ; premioY: la Y del premio
	ld e,a			;4f93
	ld a,0c8h		;4f94
	cp e			;4f96
	jp nc,energia_sube_2		;4f97   ; IF premioY <= 200 GOTO energia_sube_2
	ld a,000h		;4f9a   ; ha salido por arriba: se pierde
	ld (0d9e1h),a		;4f9c   ; premio = 0
energia_sube_2:
	ret			;4f9f   ; RETURN
quita_bidon:
	ld hl,(0d9dbh)		;4fa0   ; pBidon: el bidon de la pantalla; 0, no hay
	ld bc,00001h		;4fa3
	xor a			;4fa6
	sbc hl,bc		;4fa7
	ex de,hl			;4fa9
	ld a,000h		;4faa
	ld (de),a			;4fac   ; POKE pBidon - 1, 0
	ld hl,(0d9dbh)		;4fad   ; pBidon: el bidon de la pantalla; 0, no hay
	ld bc,00007h		;4fb0
	add hl,bc			;4fb3
	ex de,hl			;4fb4
	ld a,000h		;4fb5
	ld (de),a			;4fb7   ; POKE pBidon + 7, 0
	ld hl,(0da19h)		;4fb8   ; pPremio: la ficha de choque del bidon
	ex de,hl			;4fbb
	ld a,000h		;4fbc
	ld (de),a			;4fbe   ; POKE pPremio, 0
	ld hl,00000h		;4fbf
	ld (0d9dbh),hl		;4fc2   ; pBidon = 0
	ld a,000h		;4fc5
	ld (0da13h),a		;4fc7   ; claseTocada = 0
	ret			;4fca   ; RETURN
nueva_explosion:
	ld hl,0aeb1h		;4fcb   ; explosiones: diez, de cuatro bytes
	ld (0d0aeh),hl		;4fce   ; L = &explosiones
	ld hl,0aeb1h		;4fd1   ; explosiones: diez, de cuatro bytes
	ld bc,00025h		;4fd4
	add hl,bc			;4fd7
	inc hl			;4fd8
	ld (0d0e2h),hl		;4fd9   ; finL = 0xAED7
nueva_explosion_busca:
	ld hl,(0d0aeh)		;4fdc   ; L: la variable L
	ld a,(hl)			;4fdf
	or a			;4fe0
	jp z,nueva_explosion_busca_1		;4fe1   ; IF PEEK(L) = 0 GOTO nueva_explosion_busca_1
	jp nueva_explosion_busca_2		;4fe4   ; GOTO nueva_explosion_busca_2
nueva_explosion_busca_1:
	ld hl,(0d0aeh)		;4fe7   ; L: la variable L
	ex de,hl			;4fea
	ld a,001h		;4feb
	ld (de),a			;4fed   ; POKE L, 1
	ld hl,(0d0aeh)		;4fee   ; L: la variable L
	ld bc,00001h		;4ff1
	add hl,bc			;4ff4
	ex de,hl			;4ff5
	ld hl,0d098h		;4ff6   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ld a,(hl)			;4ff9
	inc hl			;4ffa
	ld h,(hl)			;4ffb
	ld l,a			;4ffc
	call v_doke		;4ffd   ; DOKE L + 1, pY
	ld hl,(0d0aeh)		;5000   ; L: la variable L
	ld bc,00003h		;5003
	add hl,bc			;5006
	ex de,hl			;5007
	ld a,(0da21h)		;5008   ; claseExplosion: el color de la explosion
	ld (de),a			;500b   ; POKE L + 3, claseExplosion
	ret			;500c   ; RETURN
nueva_explosion_busca_2:
	ld hl,(0d0aeh)		;500d   ; L: la variable L
	ld bc,00003h		;5010
	add hl,bc			;5013
	ld (0d0aeh),hl		;5014   ; L = L + 3
	ld hl,(0d0aeh)		;5017   ; L: la variable L
	inc hl			;501a
	ld (0d0aeh),hl		;501b   ; L = L + 1
	ld de,(0d0e2h)		;501e   ; finL: el de L
	xor a			;5022
	sbc hl,de		;5023
	jp c,nueva_explosion_busca		;5025   ; IF L < finL GOTO nueva_explosion_busca
	ret			;5028   ; RETURN
mueve_explosiones:
	ld hl,0aeb1h		;5029   ; explosiones: diez, de cuatro bytes
	ld (0d0aeh),hl		;502c   ; L = &explosiones
	ld hl,0aeb1h		;502f   ; explosiones: diez, de cuatro bytes
	ld bc,00025h		;5032
	add hl,bc			;5035
	inc hl			;5036
	ld (0d0e2h),hl		;5037   ; finL = 0xAED7
mueve_una_explosion:
	ld hl,(0d0aeh)		;503a   ; L: la variable L
	ld a,(hl)			;503d
	or a			;503e
	jp nz,mueve_una_explosion_1		;503f   ; IF PEEK(L) <> 0 GOTO mueve_una_explosion_1
	jp mueve_una_explosion_3		;5042   ; GOTO mueve_una_explosion_3
mueve_una_explosion_1:
	ld hl,(0d0aeh)		;5045   ; L: la variable L
	ld bc,00003h		;5048
	add hl,bc			;504b
	ld a,(hl)			;504c
	ld (0da39h),a		;504d   ; colorExplosion = PEEK(L + 3)
	ld hl,(0d0aeh)		;5050   ; L: la variable L
	ld a,(hl)			;5053
	ld (0da3bh),a		;5054   ; pasoExplosion = PEEK(L)
	ld hl,0d098h		;5057   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;505a
	ld hl,(0d0aeh)		;505b   ; L: la variable L
	ld bc,00001h		;505e
	add hl,bc			;5061
	ld a,(hl)			;5062
	inc hl			;5063
	ld h,(hl)			;5064
	ld l,a			;5065
	call v_doke		;5066   ; DOKE &pY, DEEK(L + 1)
	ld hl,0aba3h		;5069   ; la tabla de 0xABA3: que dibujo toca en cada paso
	ld bc,(0da3bh)		;506c   ; pasoExplosion: por donde va
	add hl,bc			;5070
	ld bc,(0da39h)		;5071   ; colorExplosion: el de la que se pinta
	add hl,bc			;5075
	ld bc,00001h		;5076
	xor a			;5079
	sbc hl,bc		;507a
	ld l,(hl)			;507c
	ld h,000h		;507d
	ld bc,06e5eh		;507f
	add hl,bc			;5082
	ld bc,0060eh		;5083
	add hl,bc			;5086
	ld (0d09ah),hl		;5087   ; pDibujo = PEEK(0xABA3 + pasoExplosion + colorExplosion - 1) + 0x6E5E + 1550
	call pinta_con_su_color		;508a   ; GOSUB pinta_con_su_color
	ld a,(0da3bh)		;508d   ; pasoExplosion: por donde va
	ld c,001h		;5090
	add a,c			;5092
	ld (0da3bh),a		;5093   ; pasoExplosion = pasoExplosion + 1
	ld a,(0da3bh)		;5096   ; pasoExplosion: por donde va
	ld e,a			;5099
	ld a,004h		;509a
	cp e			;509c
	jp nz,mueve_una_explosion_2		;509d   ; IF pasoExplosion <> 4 GOTO mueve_una_explosion_2
	ld a,000h		;50a0
	ld (0da3bh),a		;50a2   ; pasoExplosion = 0
mueve_una_explosion_2:
	ld hl,(0d0aeh)		;50a5   ; L: la variable L
	ex de,hl			;50a8
	ld a,(0da3bh)		;50a9   ; pasoExplosion: por donde va
	ld (de),a			;50ac   ; POKE L, pasoExplosion
mueve_una_explosion_3:
	ld hl,(0d0aeh)		;50ad   ; L: la variable L
	ld bc,00003h		;50b0
	add hl,bc			;50b3
	ld (0d0aeh),hl		;50b4   ; L = L + 3
	ld hl,(0d0aeh)		;50b7   ; L: la variable L
	inc hl			;50ba
	ld (0d0aeh),hl		;50bb   ; L = L + 1
	ld de,(0d0e2h)		;50be   ; finL: el de L
	xor a			;50c2
	sbc hl,de		;50c3
	jp c,mueve_una_explosion		;50c5   ; IF L < finL GOTO mueve_una_explosion
	ret			;50c8   ; RETURN

; ----------------------------------------------------------------------
; La granada hace la misma curva que el salto y revienta a las once vueltas o al tocar algo
; ----------------------------------------------------------------------
vuela_granada:
	ld a,(0d9e3h)		;50c9   ; vuelaGranada: por donde va la granada; 0, no hay
	ld e,a			;50cc
	ld a,00bh		;50cd
	cp e			;50cf
	jp nc,vuela_granada_1		;50d0   ; IF vuelaGranada <= 11 GOTO vuela_granada_1
	jp vuelan_trozos		;50d3   ; GOTO vuelan_trozos
vuela_granada_1:
	ld hl,0ab79h		;50d6
	ld bc,(0d9e3h)		;50d9   ; vuelaGranada: por donde va la granada; 0, no hay
	add hl,bc			;50dd
	ld a,(hl)			;50de
	ld (0da3dh),a		;50df   ; granadaY = PEEK(0xAB79 + vuelaGranada)
	ld a,(0d9f1h)		;50e2   ; granadaDesdeY: la Y de la que sale la granada
	ld hl,0da3dh		;50e5   ; granadaY: la Y de la granada
	ld c,(hl)			;50e8
	sub c			;50e9
	ld (0da3dh),a		;50ea   ; granadaY = granadaDesdeY - granadaY
	ld a,(0d9f3h)		;50ed   ; granadaX: su X
	ld hl,0d9f5h		;50f0   ; granadaDX: hacia donde va
	ld c,(hl)			;50f3
	add a,c			;50f4
	ld (0d9f3h),a		;50f5   ; granadaX = granadaX + granadaDX
	ld hl,0d098h		;50f8   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;50fb
	ld a,(0da3dh)		;50fc   ; granadaY: la Y de la granada
	ld (de),a			;50ff   ; POKE 0xD098 (pY), granadaY
	inc de			;5100
	ld a,(0d9f3h)		;5101   ; granadaX: su X
	ld (de),a			;5104   ; POKE 0xD099 (pX), granadaX
	ld hl,06e5eh		;5105
	ld bc,005eah		;5108
	add hl,bc			;510b
	ld (0d09ah),hl		;510c   ; pDibujo = 0x7448
	ld hl,0d1bch		;510f   ; color: el color con el que se pinta
	ex de,hl			;5112
	ld a,005h		;5113
	ld (de),a			;5115   ; POKE 0xD1BC (color), 5
	call pinta		;5116   ; GOSUB pinta
	ld hl,00008h		;5119
	ld (0d0a0h),hl		;511c   ; alto = 8
	ld hl,00002h		;511f
	ld (0d0a2h),hl		;5122   ; ancho = 2
	call choca_decorado		;5125   ; GOSUB choca_decorado
	ld a,(0d09ch)		;5128   ; choque: 0xFFFF: no toca nada; si no, el numero de orden de lo que toca
	ld e,a			;512b
	ld a,0ffh		;512c
	cp e			;512e
	jp z,vuela_granada_1_1		;512f   ; IF choque = 255 GOTO vuela_granada_1_1
	ld hl,(0d09eh)		;5132   ; pChoque: la ficha de lo que ha tocado
	ld a,(hl)			;5135
	ld e,a			;5136
	ld a,001h		;5137
	cp e			;5139
	jp nz,vuela_granada_1_1		;513a   ; IF PEEK(pChoque) <> 1 GOTO vuela_granada_1_1
	call estalla_granada		;513d   ; GOSUB estalla_granada
	ret			;5140   ; RETURN
vuela_granada_1_1:
	call choca_enemigo		;5141   ; GOSUB choca_enemigo
	ld a,(0d09ch)		;5144   ; choque: 0xFFFF: no toca nada; si no, el numero de orden de lo que toca
	ld e,a			;5147
	ld a,0ffh		;5148
	cp e			;514a
	jp z,vuela_granada_1_2		;514b   ; IF choque = 255 GOTO vuela_granada_1_2
	call estalla_granada		;514e   ; GOSUB estalla_granada
	ret			;5151   ; RETURN
vuela_granada_1_2:
	ld a,(0d9e3h)		;5152   ; vuelaGranada: por donde va la granada; 0, no hay
	ld c,001h		;5155
	add a,c			;5157
	ld (0d9e3h),a		;5158   ; vuelaGranada = vuelaGranada + 1
	ld a,(0d9e3h)		;515b   ; vuelaGranada: por donde va la granada; 0, no hay
	ld e,a			;515e
	ld a,00ch		;515f
	cp e			;5161
	jp nz,vuela_granada_1_3		;5162   ; IF vuelaGranada <> 12 GOTO vuela_granada_1_3
	call estalla_granada		;5165   ; GOSUB estalla_granada
vuela_granada_1_3:
	ret			;5168   ; RETURN
estallido_visto:
	ld a,000h		;5169
	ld (0da21h),a		;516b   ; claseExplosion = 0
	ld hl,0d098h		;516e   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;5171
	ld a,(0da3dh)		;5172   ; granadaY: la Y de la granada
	ld (de),a			;5175   ; POKE 0xD098 (pY), granadaY
	inc de			;5176
	ld a,(0d9f3h)		;5177   ; granadaX: su X
	ld (de),a			;517a   ; POKE 0xD099 (pX), granadaX
	ld a,003h		;517b
	ld (0da15h),a		;517d   ; cuantasExplosiones = 3
	call explosiones_juntas		;5180   ; GOSUB explosiones_juntas
	ld a,000h		;5183
	ld (0d9e3h),a		;5185   ; vuelaGranada = 0
	ret			;5188   ; RETURN
estalla_granada:
	ld hl,00001h		;5189
	ld (0d098h),hl		;518c   ; pY = 1
	ld hl,0d03fh		;518f
	ld bc,0003ch		;5192
	add hl,bc			;5195
	ld (0d09ah),hl		;5196   ; pDibujo = 0xD07B
	ld a,(0d9cdh)		;5199   ; arma: 2, disparo sencillo; 4, doble
	ld (0da17h),a		;519c   ; ritmo = arma
	call suena_a_ritmo		;519f   ; GOSUB suena_a_ritmo
	ld a,00ch		;51a2
	ld (0d9e3h),a		;51a4   ; vuelaGranada = 12
	ld a,(0d9cdh)		;51a7   ; arma: 2, disparo sencillo; 4, doble
	ld e,a			;51aa
	ld a,002h		;51ab
	cp e			;51ad
	jp nz,estalla_en_trozos		;51ae   ; IF arma <> 2 GOTO estalla_en_trozos
	ld hl,00018h		;51b1
	ld (0d0a0h),hl		;51b4   ; alto = 24
	ld hl,00008h		;51b7
	ld (0d0a2h),hl		;51ba   ; ancho = 8
	ld a,00ch		;51bd   ; con el disparo sencillo, un estallido de 24 lineas x 8 medios caracteres
	ld (0da3fh),a		;51bf   ; ondaY = 12
	ld a,004h		;51c2
	ld (0da41h),a		;51c4   ; ondaX = 4
	call estallido		;51c7   ; GOSUB estallido
	jp estallido_visto		;51ca   ; GOTO estallido_visto

; ----------------------------------------------------------------------
; Con el disparo doble suelta ocho trozos que se abren en todas direcciones, y luego un estallido de 56 x 32
; ----------------------------------------------------------------------
estalla_en_trozos:
	ld a,001h		;51cd
	ld (0da43h),a		;51cf   ; cualTrozo = 1
	ld hl,0aedeh		;51d2   ; trozos: los doce pares de trozos que suelta la granada grande
	ld (0d0b2h),hl		;51d5   ; N = &trozos
	ld hl,0aedeh		;51d8   ; trozos: los doce pares de trozos que suelta la granada grande
	ld bc,0001eh		;51db
	add hl,bc			;51de
	inc hl			;51df
	ld (0d0e6h),hl		;51e0   ; finN = 0xAEFD
estalla_un_trozo:
	ld hl,(0d0b2h)		;51e3   ; N: la variable N
	ex de,hl			;51e6
	ld a,(0da43h)		;51e7   ; cualTrozo: el numero de trozo
	ld (de),a			;51ea   ; POKE N, cualTrozo
	inc de			;51eb
	ld a,(0da3dh)		;51ec   ; granadaY: la Y de la granada
	ld (de),a			;51ef   ; POKE N + 1, granadaY
	inc de			;51f0
	ld a,(0d9f3h)		;51f1   ; granadaX: su X
	ld (de),a			;51f4   ; POKE N + 2, granadaX
	inc de			;51f5
	ld a,(0da43h)		;51f6   ; cualTrozo: el numero de trozo
	ld (de),a			;51f9   ; POKE N + 3, cualTrozo
	inc de			;51fa
	ld a,(0da43h)		;51fb   ; cualTrozo: el numero de trozo
	ld (de),a			;51fe   ; POKE N + 4, cualTrozo
	inc de			;51ff
	ld a,(0da43h)		;5200   ; cualTrozo: el numero de trozo
	ld (de),a			;5203   ; POKE N + 5, cualTrozo
	inc de			;5204
	ld a,(0da3dh)		;5205   ; granadaY: la Y de la granada
	ld (de),a			;5208   ; POKE N + 6, granadaY
	inc de			;5209
	ld a,(0d9f3h)		;520a   ; granadaX: su X
	ld (de),a			;520d   ; POKE N + 7, granadaX
	inc de			;520e
	ld a,(0da43h)		;520f   ; cualTrozo: el numero de trozo
	ld (de),a			;5212   ; POKE N + 8, cualTrozo
	inc de			;5213
	ld a,000h		;5214
	ld hl,0da43h		;5216   ; cualTrozo: el numero de trozo
	ld c,(hl)			;5219
	sub c			;521a
	ld (de),a			;521b   ; POKE N + 9, 0 - cualTrozo
	inc de			;521c
	ld a,(0da43h)		;521d   ; cualTrozo: el numero de trozo
	ld (de),a			;5220   ; POKE N + 10, cualTrozo
	inc de			;5221
	ld a,(0da3dh)		;5222   ; granadaY: la Y de la granada
	ld (de),a			;5225   ; POKE N + 11, granadaY
	inc de			;5226
	ld a,(0d9f3h)		;5227   ; granadaX: su X
	ld (de),a			;522a   ; POKE N + 12, granadaX
	inc de			;522b
	ld a,000h		;522c
	ld hl,0da43h		;522e   ; cualTrozo: el numero de trozo
	ld c,(hl)			;5231
	sub c			;5232
	ld (de),a			;5233   ; POKE N + 13, 0 - cualTrozo
	inc de			;5234
	ld a,(0da43h)		;5235   ; cualTrozo: el numero de trozo
	ld (de),a			;5238   ; POKE N + 14, cualTrozo
	inc de			;5239
	ld a,(0da43h)		;523a   ; cualTrozo: el numero de trozo
	ld (de),a			;523d   ; POKE N + 15, cualTrozo
	inc de			;523e
	ld a,(0da3dh)		;523f   ; granadaY: la Y de la granada
	ld (de),a			;5242   ; POKE N + 16, granadaY
	inc de			;5243
	ld a,(0d9f3h)		;5244   ; granadaX: su X
	ld (de),a			;5247   ; POKE N + 17, granadaX
	inc de			;5248
	ld a,000h		;5249
	ld hl,0da43h		;524b   ; cualTrozo: el numero de trozo
	ld c,(hl)			;524e
	sub c			;524f
	ld (de),a			;5250   ; POKE N + 18, 0 - cualTrozo
	inc de			;5251
	ld a,000h		;5252
	ld hl,0da43h		;5254   ; cualTrozo: el numero de trozo
	ld c,(hl)			;5257
	sub c			;5258
	ld (de),a			;5259   ; POKE N + 19, 0 - cualTrozo
	ld a,(0da43h)		;525a   ; cualTrozo: el numero de trozo
	ld c,001h		;525d
	add a,c			;525f
	ld (0da43h),a		;5260   ; cualTrozo = cualTrozo + 1
	ld hl,(0d0b2h)		;5263   ; N: la variable N
	ld bc,00013h		;5266
	add hl,bc			;5269
	ld (0d0b2h),hl		;526a   ; N = N + 19
	ld hl,(0d0b2h)		;526d   ; N: la variable N
	inc hl			;5270
	ld (0d0b2h),hl		;5271   ; N = N + 1
	ld de,(0d0e6h)		;5274   ; finN: el de N
	xor a			;5278
	sbc hl,de		;5279
	jp c,estalla_un_trozo		;527b   ; IF N < finN GOTO estalla_un_trozo
	ret			;527e   ; RETURN

; ----------------------------------------------------------------------
; DATOS ret_527f: Un ret de mas que deja el compilador
;   0x527f..0x5280  (1 bytes)
DATA_ret_527f:
	defb 0c9h	; 527f

; ======================================================================
; CODIGO 0x5280..0x53fc  (380 bytes)
; ======================================================================


estallido_grande:
	ld hl,00038h		;5280
	ld (0d0a0h),hl		;5283   ; alto = 56
	ld hl,00020h		;5286
	ld (0d0a2h),hl		;5289   ; ancho = 32
	ld a,01ch		;528c
	ld (0da3fh),a		;528e   ; ondaY = 28
	ld a,010h		;5291
	ld (0da41h),a		;5293   ; ondaX = 16
estallido:
	ld a,(0da3dh)		;5296   ; granadaY: la Y de la granada
	ld (0da45h),a		;5299   ; estallidoY = granadaY
	ld a,(0da3dh)		;529c   ; granadaY: la Y de la granada
	ld hl,0da3fh		;529f   ; ondaY: lo que alcanza hacia arriba
	ld c,(hl)			;52a2
	sub c			;52a3
	ld e,a			;52a4
	ld a,0b4h		;52a5
	cp e			;52a7
	jp nc,estallido_1		;52a8   ; IF granadaY - ondaY <= 180 GOTO estallido_1
	ld a,(0da3fh)		;52ab   ; ondaY: lo que alcanza hacia arriba
	ld (0da45h),a		;52ae   ; estallidoY = ondaY
estallido_1:
	ld a,(0d9f3h)		;52b1   ; granadaX: su X
	ld (0da47h),a		;52b4   ; estallidoX = granadaX
	ld a,(0d9f3h)		;52b7   ; granadaX: su X
	ld hl,0da41h		;52ba   ; ondaX: lo que alcanza hacia los lados
	ld c,(hl)			;52bd
	sub c			;52be
	ld e,a			;52bf
	ld a,0dch		;52c0
	cp e			;52c2
	jp nc,estallido_2		;52c3   ; IF granadaX - ondaX <= 220 GOTO estallido_2
	ld a,(0da41h)		;52c6   ; ondaX: lo que alcanza hacia los lados
	ld (0da47h),a		;52c9   ; estallidoX = ondaX
estallido_2:
	ld hl,00000h		;52cc   ; hasta cuatro enemigos por estallido
	ld (0d0ach),hl		;52cf   ; K = 0
	ld hl,00003h		;52d2
	inc hl			;52d5
	ld (0d0e0h),hl		;52d6   ; finK = 4
estallido_mira:
	ld hl,0d098h		;52d9   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;52dc
	ld a,(0da45h)		;52dd   ; estallidoY: la Y del estallido
	ld hl,0da3fh		;52e0   ; ondaY: lo que alcanza hacia arriba
	ld c,(hl)			;52e3
	sub c			;52e4
	ld (de),a			;52e5   ; POKE 0xD098 (pY), estallidoY - ondaY
	inc de			;52e6
	ld a,(0da47h)		;52e7   ; estallidoX: su X
	ld hl,0da41h		;52ea   ; ondaX: lo que alcanza hacia los lados
	ld c,(hl)			;52ed
	sub c			;52ee
	ld (de),a			;52ef   ; POKE 0xD099 (pX), estallidoX - ondaX
	call choca_enemigo		;52f0   ; GOSUB choca_enemigo
	ld a,(0d09ch)		;52f3   ; choque: 0xFFFF: no toca nada; si no, el numero de orden de lo que toca
	ld e,a			;52f6
	ld a,0ffh		;52f7
	cp e			;52f9
	jp z,estallido_mira_1		;52fa   ; IF choque = 255 GOTO estallido_mira_1
	ld a,002h		;52fd
	ld (0da15h),a		;52ff   ; cuantasExplosiones = 2
	call enemigo_tocado		;5302   ; GOSUB enemigo_tocado
estallido_mira_1:
	ld hl,(0d0ach)		;5305   ; K: la variable K de un FOR
	inc hl			;5308
	ld (0d0ach),hl		;5309   ; K = K + 1
	ld de,(0d0e0h)		;530c   ; finK: el de K
	xor a			;5310
	sbc hl,de		;5311
	jp c,estallido_mira		;5313   ; IF K < finK GOTO estallido_mira
	ret			;5316   ; RETURN
vuelan_trozos:
	ld a,(0d9e3h)		;5317   ; vuelaGranada: por donde va la granada; 0, no hay
	ld c,001h		;531a
	add a,c			;531c
	ld (0d9e3h),a		;531d   ; vuelaGranada = vuelaGranada + 1
	ld hl,0aedeh		;5320   ; trozos: los doce pares de trozos que suelta la granada grande
	ld (0d0b2h),hl		;5323   ; N = &trozos
	ld hl,0aedeh		;5326   ; trozos: los doce pares de trozos que suelta la granada grande
	ld bc,00023h		;5329
	add hl,bc			;532c
	inc hl			;532d
	ld (0d0e6h),hl		;532e   ; finN = 0xAF02
vuela_un_trozo:
	ld hl,0d098h		;5331   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;5334
	ld hl,(0d0b2h)		;5335   ; N: la variable N
	ld bc,00001h		;5338
	add hl,bc			;533b
	ld a,(hl)			;533c
	inc hl			;533d
	ld h,(hl)			;533e
	ld l,a			;533f
	call v_doke		;5340   ; DOKE &pY, DEEK(N + 1)
	ld hl,(0d0b2h)		;5343   ; N: la variable N
	ld a,(hl)			;5346
	ld c,042h		;5347
	call v_multiplica_byte		;5349
	ld (0da49h),a		;534c   ; dibujoTrozo = PEEK(N) * 66
	ld hl,(0d0b2h)		;534f   ; N: la variable N
	ld bc,00001h		;5352
	add hl,bc			;5355
	ld a,(hl)			;5356
	ld (0da4bh),a		;5357   ; trozoY = PEEK(N + 1)
	ld hl,(0d0b2h)		;535a   ; N: la variable N
	ld bc,00002h		;535d
	add hl,bc			;5360
	ld a,(hl)			;5361
	ld (0da4dh),a		;5362   ; trozoX = PEEK(N + 2)
	ld hl,06e5eh		;5365
	ld bc,00692h		;5368
	add hl,bc			;536b
	ld bc,(0da49h)		;536c   ; dibujoTrozo: su dibujo
	xor a			;5370
	sbc hl,bc		;5371
	ld (0d09ah),hl		;5373   ; pDibujo = 0x74F0 - dibujoTrozo
	call pinta_con_su_color		;5376   ; GOSUB pinta_con_su_color
	ld hl,(0d0b2h)		;5379   ; N: la variable N
	ld bc,00001h		;537c
	add hl,bc			;537f
	ex de,hl			;5380
	ld hl,(0d0b2h)		;5381   ; N: la variable N
	ld bc,00004h		;5384
	add hl,bc			;5387
	ld a,(hl)			;5388
	ld c,002h		;5389
	call v_multiplica_byte		;538b
	ld hl,0da4bh		;538e   ; trozoY: su Y
	ld c,(hl)			;5391
	add a,c			;5392
	ld (de),a			;5393   ; POKE N + 1, (PEEK(N + 4)) * 2 + trozoY
	inc de			;5394
	ld hl,(0d0b2h)		;5395   ; N: la variable N
	ld bc,00003h		;5398
	add hl,bc			;539b
	ld a,(hl)			;539c
	ld hl,0da4dh		;539d   ; trozoX: su X
	ld c,(hl)			;53a0
	add a,c			;53a1
	ld (de),a			;53a2   ; POKE N + 2, PEEK(N + 3) + trozoX
	ld hl,(0d0b2h)		;53a3   ; N: la variable N
	ld bc,00004h		;53a6
	add hl,bc			;53a9
	ld (0d0b2h),hl		;53aa   ; N = N + 4
	ld hl,(0d0b2h)		;53ad   ; N: la variable N
	inc hl			;53b0
	ld (0d0b2h),hl		;53b1   ; N = N + 1
	ld de,(0d0e6h)		;53b4   ; finN: el de N
	xor a			;53b8
	sbc hl,de		;53b9
	jp c,vuela_un_trozo		;53bb   ; IF N < finN GOTO vuela_un_trozo
	ld a,(0d9e3h)		;53be   ; vuelaGranada: por donde va la granada; 0, no hay
	ld e,a			;53c1
	ld a,013h		;53c2
	cp e			;53c4
	jp nz,vuela_un_trozo_1		;53c5   ; IF vuelaGranada <> 19 GOTO vuela_un_trozo_1
	ld a,000h		;53c8
	ld (0d9e3h),a		;53ca   ; vuelaGranada = 0
vuela_un_trozo_1:
	ld a,(0d9e3h)		;53cd   ; vuelaGranada: por donde va la granada; 0, no hay
	ld e,a			;53d0
	ld a,00fh		;53d1
	cp e			;53d3
	jp nz,vuela_un_trozo_2		;53d4   ; IF vuelaGranada <> 15 GOTO vuela_un_trozo_2
	call estallido_grande		;53d7   ; GOSUB estallido_grande
vuela_un_trozo_2:
	ret			;53da   ; RETURN

; ----------------------------------------------------------------------
; ===== ENEMIGOS ===== Escribe los puntos y, en cada vuelta, tira un dado por cada enemigo de la lista de la pantalla (0xAA3F): si el azar
; sale por debajo de su numero, entra otro. Nunca hay mas de cuatro
; ----------------------------------------------------------------------
saca_enemigos:
	ld hl,0d1bch		;53db   ; color: el color con el que se pinta
	ex de,hl			;53de
	ld a,081h		;53df
	ld (de),a			;53e1   ; POKE 0xD1BC (color), 129
	ld hl,0d1b1h		;53e2   ; cerosDelante: 0, los numeros sin ceros delante; 1, con ellos
	ex de,hl			;53e5
	ld a,001h		;53e6
	ld (de),a			;53e8   ; POKE 0xD1B1 (cerosDelante), 1
	ld a,011h		;53e9   ; los puntos, siempre con ceros delante
	ld e,a			;53eb
	ld a,007h		;53ec
	ld d,a			;53ee
	ld (04102h),de		;53ef   ; LOCATE columna 7, fila 17
	ld hl,(0d9c3h)		;53f3   ; puntos: la puntuacion, sin el cero de detras
	call v_print_numero		;53f6   ; PRINT puntos
	call v_print		;53f9   ; PRINT "0"

; ----------------------------------------------------------------------
; DATOS textoCeroPuntos: El cero de detras de los puntos: no lo lleva la
;   variable
;   0x53fc..0x53fe  (2 bytes)
DATA_textoCeroPuntos:
	defb 030h,000h	; 53fc

; ======================================================================
; CODIGO 0x53fe..0x5e36  (2616 bytes)
; ======================================================================


	ld hl,07d8ah		;53fe
	ld bc,(0d9b9h)		;5401   ; pantalla: el numero de pantalla
	add hl,bc			;5405
	ld l,(hl)			;5406
	ld h,000h		;5407
	ld bc,0aa3fh		;5409
	add hl,bc			;540c
	ld (0da4fh),hl		;540d   ; pSalidas = PEEK(0x7D8A + pantalla) + 0xAA3F
	ld a,(0d9dfh)		;5410   ; cuantosEnemigos: los que hay en la pantalla
	ld e,a			;5413
	ld a,004h		;5414
	cp e			;5416
	jp nz,saca_uno		;5417   ; IF cuantosEnemigos <> 4 GOTO saca_uno
	ret			;541a   ; RETURN
saca_uno:
	ld hl,(0da4fh)		;541b   ; pSalidas: los enemigos que pueden salir en la pantalla
	ld bc,00001h		;541e
	add hl,bc			;5421
	ld a,(hl)			;5422
	ld (0da51h),a		;5423   ; claseEnemigo = PEEK(pSalidas + 1)
	ld hl,(0da4fh)		;5426   ; pSalidas: los enemigos que pueden salir en la pantalla
	ld a,(hl)			;5429
	ld (0da53h),a		;542a   ; prisaEnemigo = PEEK(pSalidas)
	ld a,(0da53h)		;542d   ; prisaEnemigo: lo facil que es que salga
	ld e,a			;5430
	ld a,0ffh		;5431
	cp e			;5433
	jp nz,saca_uno_1		;5434   ; IF prisaEnemigo <> 255 GOTO saca_uno_1
	ret			;5437   ; RETURN
saca_uno_1:
	ld a,(0da55h)		;5438   ; alEntrar: se acaba de entrar en la pantalla
	or a			;543b
	jp z,saca_uno_2		;543c   ; IF alEntrar = 0 GOTO saca_uno_2
	ld a,(0da53h)		;543f   ; al entrar en la pantalla es mucho mas facil que salgan
	ld c,064h		;5442
	add a,c			;5444
	ld (0da53h),a		;5445   ; prisaEnemigo = prisaEnemigo + 100
	call enemigos_fijos		;5448   ; GOSUB enemigos_fijos
saca_uno_2:
	ld a,(0da51h)		;544b   ; claseEnemigo: su clase
	ld e,a			;544e
	ld a,002h		;544f
	cp e			;5451
	jp nc,saca_uno_3		;5452   ; IF claseEnemigo <= 2 GOTO saca_uno_3
	jp saca_uno_4		;5455   ; GOTO saca_uno_4
saca_uno_3:
	call un_byte_al_azar		;5458   ; GOSUB un_byte_al_azar
	ld a,(0da33h)		;545b   ; azar: un byte al azar
	ld e,a			;545e
	ld a,(0da53h)		;545f   ; prisaEnemigo: lo facil que es que salga
	cp e			;5462
	jp c,saca_uno_4		;5463   ; IF prisaEnemigo < azar GOTO saca_uno_4
	call busca_sitio_enemigo		;5466   ; GOSUB busca_sitio_enemigo
saca_uno_4:
	ld hl,(0da4fh)		;5469   ; pSalidas: los enemigos que pueden salir en la pantalla
	ld bc,00002h		;546c
	add hl,bc			;546f
	ld (0da4fh),hl		;5470   ; pSalidas = pSalidas + 2
	ld a,(0da51h)		;5473   ; claseEnemigo: su clase
	ld e,a			;5476
	ld a,001h		;5477
	cp e			;5479
	jp nc,saca_uno_5		;547a   ; IF claseEnemigo <= 1 GOTO saca_uno_5
	ld hl,(0da4fh)		;547d   ; pSalidas: los enemigos que pueden salir en la pantalla
	ld bc,00002h		;5480
	add hl,bc			;5483
	ld (0da4fh),hl		;5484   ; pSalidas = pSalidas + 2
saca_uno_5:
	jp saca_uno		;5487   ; GOTO saca_uno
enemigo_nuevo:
	call sitio_enemigo		;548a   ; GOSUB sitio_enemigo
	ld hl,(0d0ach)		;548d   ; K: la variable K de un FOR
	ex de,hl			;5490
	ld a,003h		;5491
	ld (de),a			;5493   ; POKE K, 3
	inc de			;5494
	ld a,(0da57h)		;5495   ; enemigoY: su Y
	ld (de),a			;5498   ; POKE K + 1, enemigoY
	inc de			;5499
	ld a,(0da59h)		;549a   ; enemigoX: su X
	ld (de),a			;549d   ; POKE K + 2, enemigoX
	inc de			;549e
	ld a,000h		;549f
	ld (de),a			;54a1   ; POKE K + 3, 0
	inc de			;54a2
	ld a,000h		;54a3
	ld (de),a			;54a5   ; POKE K + 4, 0
	inc de			;54a6
	ld a,(0da51h)		;54a7   ; claseEnemigo: su clase
	ld (de),a			;54aa   ; POKE K + 5, claseEnemigo
	inc de			;54ab
	ld a,(0da5bh)		;54ac   ; enemigoDX: hacia donde va
	ld (de),a			;54af   ; POKE K + 6, enemigoDX
	inc de			;54b0
	ld a,000h		;54b1
	ld (de),a			;54b3   ; POKE K + 7, 0
	inc de			;54b4
	ld a,0ffh		;54b5
	ld (de),a			;54b7   ; POKE K + 8, 255
	ld a,(0d9dfh)		;54b8   ; cuantosEnemigos: los que hay en la pantalla
	ld c,001h		;54bb
	add a,c			;54bd
	ld (0d9dfh),a		;54be   ; cuantosEnemigos = cuantosEnemigos + 1
	ld hl,(0d0ach)		;54c1   ; su alto y su ancho, de la tabla de 0xAB9B
	ld bc,00003h		;54c4
	add hl,bc			;54c7
	ex de,hl			;54c8
	ld hl,(0da51h)		;54c9   ; claseEnemigo: su clase
	ld bc,00002h		;54cc
	call v_multiplica		;54cf
	ld bc,0ab9bh		;54d2
	add hl,bc			;54d5
	ld a,(hl)			;54d6
	inc hl			;54d7
	ld h,(hl)			;54d8
	ld l,a			;54d9
	call v_doke		;54da   ; DOKE K + 3, DEEK(claseEnemigo * 2 + 0xAB9B)
	ret			;54dd   ; RETURN
enemigos_fijos:
	ld a,(0da51h)		;54de   ; claseEnemigo: su clase
	ld e,a			;54e1
	ld a,004h		;54e2
	cp e			;54e4
	jp nz,saca_robots		;54e5   ; IF claseEnemigo <> 4 GOTO saca_robots
	ld a,(0d9bdh)		;54e8   ; la bestia, si no ha caido ya
	or a			;54eb
	jp nz,saca_robots		;54ec   ; IF bestiaMuerta <> 0 GOTO saca_robots
	call cierra_la_pantalla		;54ef   ; GOSUB cierra_la_pantalla
	ld a,028h		;54f2
	ld (0da5dh),a		;54f4   ; bocaY = 40
	ld a,001h		;54f7
	ld (0d9c9h),a		;54f9   ; pasoBestia = 1
	call busca_sitio_enemigo		;54fc   ; GOSUB busca_sitio_enemigo
	ld hl,(0d0ach)		;54ff   ; K: la variable K de un FOR
	ld bc,00001h		;5502
	add hl,bc			;5505
	ld (0da5fh),hl		;5506   ; pTirador = K + 1
	ld hl,(0d0ach)		;5509   ; K: la variable K de un FOR
	ex de,hl			;550c
	ld a,002h		;550d
	ld (de),a			;550f   ; POKE K, 2
	inc de			;5510
	ld a,024h		;5511
	ld (de),a			;5513   ; POKE K + 1, 36
	inc de			;5514
	ld a,02dh		;5515
	ld (de),a			;5517   ; POKE K + 2, 45
	inc de			;5518
	ld a,048h		;5519
	ld (de),a			;551b   ; POKE K + 3, 72
	inc de			;551c
	ld a,00dh		;551d
	ld (de),a			;551f   ; POKE K + 4, 13
	ld hl,(0da4fh)		;5520   ; pSalidas: los enemigos que pueden salir en la pantalla
	ld bc,00003h		;5523
	add hl,bc			;5526
	ld a,(hl)			;5527
	ld (0da61h),a		;5528   ; bestiaX = PEEK(pSalidas + 3)
	ld hl,(0da4fh)		;552b   ; pSalidas: los enemigos que pueden salir en la pantalla
	ld bc,00002h		;552e
	add hl,bc			;5531
	ld a,(hl)			;5532
	ld (0da63h),a		;5533   ; bestiaY = PEEK(pSalidas + 2)
	ld a,000h		;5536
	ld (0da65h),a		;5538   ; saltoBestia = 0
	ld a,000h		;553b
	ld (0da67h),a		;553d   ; golpesBestia = 0
saca_robots:
	ld a,(0da51h)		;5540   ; claseEnemigo: su clase
	ld e,a			;5543
	ld a,005h		;5544
	cp e			;5546
	jp nz,saca_robots_1		;5547   ; IF claseEnemigo <> 5 GOTO saca_robots_1
	call cierra_la_pantalla		;554a   ; GOSUB cierra_la_pantalla
	ld a,004h		;554d
	ld (0d9dfh),a		;554f   ; cuantosEnemigos = 4
	ld a,008h		;5552   ; las fichas de los tres robots, de golpe
	ld (0da5dh),a		;5554   ; bocaY = 8
	ld hl,0ae53h		;5557   ; enemigos: cuatro fichas de doce bytes
	ex de,hl			;555a
	ld a,005h		;555b
	ld (de),a			;555d   ; POKE 0xAE53 (enemigos), 5
	inc de			;555e
	ld a,038h		;555f
	ld (de),a			;5561   ; POKE 0xAE54, 56
	inc de			;5562
	ld a,03ah		;5563
	ld (de),a			;5565   ; POKE 0xAE55, 58
	inc de			;5566
	ld a,030h		;5567
	ld (de),a			;5569   ; POKE 0xAE56, 48
	inc de			;556a
	ld a,008h		;556b
	ld (de),a			;556d   ; POKE 0xAE57, 8
	inc de			;556e
	ld a,005h		;556f
	ld (de),a			;5571   ; POKE 0xAE58, 5
	inc de			;5572
	ld a,0ffh		;5573
	ld (de),a			;5575   ; POKE 0xAE59, 255
	inc de			;5576
	ld a,000h		;5577
	ld (de),a			;5579   ; POKE 0xAE5A, 0
	inc de			;557a
	ld a,000h		;557b
	ld (de),a			;557d   ; POKE 0xAE5B, 0
	inc de			;557e
	ld a,000h		;557f
	ld (de),a			;5581   ; POKE 0xAE5C, 0
	inc de			;5582
	ld a,000h		;5583
	ld (de),a			;5585   ; POKE 0xAE5D, 0
	inc de			;5586
	ld a,000h		;5587
	ld (de),a			;5589   ; POKE 0xAE5E, 0
	inc de			;558a
	ld a,005h		;558b
	ld (de),a			;558d   ; POKE 0xAE5F, 5
	inc de			;558e
	ld a,038h		;558f
	ld (de),a			;5591   ; POKE 0xAE60, 56
	inc de			;5592
	ld a,087h		;5593
	ld (de),a			;5595   ; POKE 0xAE61, 135
	inc de			;5596
	ld a,030h		;5597
	ld (de),a			;5599   ; POKE 0xAE62, 48
	inc de			;559a
	ld a,008h		;559b
	ld (de),a			;559d   ; POKE 0xAE63, 8
	inc de			;559e
	ld a,005h		;559f
	ld (de),a			;55a1   ; POKE 0xAE64, 5
	inc de			;55a2
	ld a,0ffh		;55a3
	ld (de),a			;55a5   ; POKE 0xAE65, 255
	inc de			;55a6
	ld a,002h		;55a7
	ld (de),a			;55a9   ; POKE 0xAE66, 2
	inc de			;55aa
	ld a,000h		;55ab
	ld (de),a			;55ad   ; POKE 0xAE67, 0
	inc de			;55ae
	ld a,000h		;55af
	ld (de),a			;55b1   ; POKE 0xAE68, 0
	inc de			;55b2
	ld a,000h		;55b3
	ld (de),a			;55b5   ; POKE 0xAE69, 0
	inc de			;55b6
	ld a,000h		;55b7
	ld (de),a			;55b9   ; POKE 0xAE6A, 0
	inc de			;55ba
	ld a,005h		;55bb
	ld (de),a			;55bd   ; POKE 0xAE6B, 5
	inc de			;55be
	ld a,038h		;55bf
	ld (de),a			;55c1   ; POKE 0xAE6C, 56
	inc de			;55c2
	ld a,064h		;55c3
	ld (de),a			;55c5   ; POKE 0xAE6D, 100
	inc de			;55c6
	ld a,030h		;55c7
	ld (de),a			;55c9   ; POKE 0xAE6E, 48
	inc de			;55ca
	ld a,008h		;55cb
	ld (de),a			;55cd   ; POKE 0xAE6F, 8
	inc de			;55ce
	ld a,005h		;55cf
	ld (de),a			;55d1   ; POKE 0xAE70, 5
	inc de			;55d2
	ld a,0ffh		;55d3
	ld (de),a			;55d5   ; POKE 0xAE71, 255
	inc de			;55d6
	ld a,004h		;55d7
	ld (de),a			;55d9   ; POKE 0xAE72, 4
	inc de			;55da
	ld a,000h		;55db
	ld (de),a			;55dd   ; POKE 0xAE73, 0
	inc de			;55de
	ld a,000h		;55df
	ld (de),a			;55e1   ; POKE 0xAE74, 0
	inc de			;55e2
	ld a,000h		;55e3
	ld (de),a			;55e5   ; POKE 0xAE75, 0
saca_robots_1:
	ret			;55e6   ; RETURN
cierra_la_pantalla:
	ld a,000h		;55e7   ; en el borde izquierdo
	ld (0d0c6h),a		;55e9   ; X = 0
	ld hl,(0da29h)		;55ec   ; y dos paredes de 112 lineas, una a cada lado: no se sale hasta acabar con ellos
	ex de,hl			;55ef
	ld a,001h		;55f0
	ld (de),a			;55f2   ; POKE pChoques, 1
	inc de			;55f3
	ld a,000h		;55f4
	ld (de),a			;55f6   ; POKE pChoques + 1, 0
	inc de			;55f7
	ld a,03eh		;55f8
	ld (de),a			;55fa   ; POKE pChoques + 2, 62
	inc de			;55fb
	ld a,070h		;55fc
	ld (de),a			;55fe   ; POKE pChoques + 3, 112
	inc de			;55ff
	ld a,002h		;5600
	ld (de),a			;5602   ; POKE pChoques + 4, 2
	inc de			;5603
	ld a,001h		;5604
	ld (de),a			;5606   ; POKE pChoques + 5, 1
	inc de			;5607
	ld a,000h		;5608
	ld (de),a			;560a   ; POKE pChoques + 6, 0
	inc de			;560b
	ld a,0feh		;560c
	ld (de),a			;560e   ; POKE pChoques + 7, 254
	inc de			;560f
	ld a,070h		;5610
	ld (de),a			;5612   ; POKE pChoques + 8, 112
	inc de			;5613
	ld a,002h		;5614
	ld (de),a			;5616   ; POKE pChoques + 9, 2
	inc de			;5617
	ld a,0ffh		;5618
	ld (de),a			;561a   ; POKE pChoques + 10, 255
	ret			;561b   ; RETURN

; ----------------------------------------------------------------------
; ===== LOS OBJETOS DE LA PANTALLA ===== 1, plataformas que se mueven; 2, bidon; 3, canon; 0xFF, fin
; ----------------------------------------------------------------------
lee_objetos:
	ld hl,07d76h		;561c
	ld bc,(0d9b9h)		;561f   ; pantalla: el numero de pantalla
	add hl,bc			;5623
	ld l,(hl)			;5624
	ld h,000h		;5625
	ld bc,07d9eh		;5627
	add hl,bc			;562a
	ld (0da69h),hl		;562b   ; pObjeto = PEEK(0x7D76 + pantalla) + 0x7D9E
lee_un_objeto:
	ld hl,(0da69h)		;562e   ; pObjeto: el objeto que se lee
	ld a,(hl)			;5631
	ld (0da6bh),a		;5632   ; claseObjeto = PEEK(pObjeto)
	ld a,(0da6bh)		;5635   ; claseObjeto: su clase
	ld e,a			;5638
	ld a,0ffh		;5639
	cp e			;563b
	jp nz,objeto_plataformas		;563c   ; IF claseObjeto <> 255 GOTO objeto_plataformas
	ret			;563f   ; RETURN
objeto_plataformas:
	ld a,(0da6bh)		;5640   ; claseObjeto: su clase
	ld e,a			;5643
	ld a,001h		;5644
	cp e			;5646
	jp nz,objeto_bidon		;5647   ; IF claseObjeto <> 1 GOTO objeto_bidon
	ld a,001h		;564a
	ld (0d9ddh),a		;564c   ; hayPlataformas = 1
	ld hl,(0da69h)		;564f   ; pObjeto: el objeto que se lee
	ld (0da6dh),hl		;5652   ; pPlataformas = pObjeto
	ret			;5655   ; RETURN
objeto_bidon:
	ld a,(0da6bh)		;5656   ; claseObjeto: su clase
	ld e,a			;5659
	ld a,002h		;565a
	cp e			;565c
	jp nz,objeto_canon		;565d   ; IF claseObjeto <> 2 GOTO objeto_canon
	ld hl,(0da29h)		;5660   ; pChoques: donde sigue la tabla de choques
	ex de,hl			;5663
	ld hl,(0da69h)		;5664   ; pObjeto: el objeto que se lee
	ld bc,00005h		;5667
	ldir		;566a   ; MUEVE 5 bytes de pObjeto a pChoques
	ld hl,(0da29h)		;566c   ; pChoques: donde sigue la tabla de choques
	ex de,hl			;566f
	ld hl,(0da69h)		;5670   ; pObjeto: el objeto que se lee
	ld bc,00008h		;5673
	add hl,bc			;5676
	ld a,(hl)			;5677
	ld (de),a			;5678   ; POKE pChoques, PEEK(pObjeto + 8)
	ld hl,(0da29h)		;5679   ; pChoques: donde sigue la tabla de choques
	ld (0da19h),hl		;567c   ; pPremio = pChoques
	ld hl,(0da29h)		;567f   ; pChoques: donde sigue la tabla de choques
	ld bc,00005h		;5682
	add hl,bc			;5685
	ld (0da29h),hl		;5686   ; pChoques = pChoques + 5
	ld hl,(0da29h)		;5689   ; pChoques: donde sigue la tabla de choques
	ex de,hl			;568c
	ld a,0ffh		;568d
	ld (de),a			;568f   ; POKE pChoques, 255
	ld hl,(0da69h)		;5690   ; pObjeto: el objeto que se lee
	ld bc,00001h		;5693
	add hl,bc			;5696
	ld (0d9dbh),hl		;5697   ; pBidon = pObjeto + 1
objeto_canon:
	ld a,(0da6bh)		;569a   ; claseObjeto: su clase
	ld e,a			;569d
	ld a,003h		;569e
	cp e			;56a0
	jp nz,objeto_siguiente		;56a1   ; IF claseObjeto <> 3 GOTO objeto_siguiente
	ld hl,(0da69h)		;56a4   ; pObjeto: el objeto que se lee
	ld bc,00003h		;56a7
	add hl,bc			;56aa
	ld a,(hl)			;56ab
	or a			;56ac
	jp z,objeto_siguiente		;56ad   ; IF PEEK(pObjeto + 3) = 0 GOTO objeto_siguiente
	ld hl,(0da69h)		;56b0   ; el cuarto byte: 0, ya lo han destruido
	ld (0d9d9h),hl		;56b3   ; pCanon = pObjeto
	ld a,000h		;56b6
	ld (0da5dh),a		;56b8   ; bocaY = 0
	ld hl,(0da69h)		;56bb   ; pObjeto: el objeto que se lee
	ld bc,00001h		;56be
	add hl,bc			;56c1
	ld (0da5fh),hl		;56c2   ; pTirador = pObjeto + 1
	ld hl,(0da29h)		;56c5   ; pChoques: donde sigue la tabla de choques
	ex de,hl			;56c8
	ld hl,(0da69h)		;56c9   ; pObjeto: el objeto que se lee
	ld bc,00003h		;56cc
	ldir		;56cf   ; MUEVE 3 bytes de pObjeto a pChoques
	ld hl,(0da29h)		;56d1   ; pChoques: donde sigue la tabla de choques
	ld bc,00003h		;56d4
	add hl,bc			;56d7
	ex de,hl			;56d8
	ld a,008h		;56d9
	ld (de),a			;56db   ; POKE pChoques + 3, 8
	inc de			;56dc
	ld a,008h		;56dd
	ld (de),a			;56df   ; POKE pChoques + 4, 8
	inc de			;56e0
	ld a,0ffh		;56e1
	ld (de),a			;56e3   ; POKE pChoques + 5, 255
objeto_siguiente:
	ld hl,(0da69h)		;56e4   ; pObjeto: el objeto que se lee
	ld bc,00009h		;56e7
	add hl,bc			;56ea
	ld (0da69h),hl		;56eb   ; pObjeto = pObjeto + 9
	ld a,(0da6bh)		;56ee   ; claseObjeto: su clase
	ld e,a			;56f1
	ld a,003h		;56f2
	cp e			;56f4
	jp nz,objeto_siguiente_1		;56f5   ; IF claseObjeto <> 3 GOTO objeto_siguiente_1
	ld hl,(0da69h)		;56f8   ; pObjeto: el objeto que se lee
	ld bc,00005h		;56fb
	xor a			;56fe
	sbc hl,bc		;56ff
	ld (0da69h),hl		;5701   ; pObjeto = pObjeto - 5
objeto_siguiente_1:
	jp lee_un_objeto		;5704   ; GOTO lee_un_objeto
busca_sitio_enemigo:
	ld hl,0ae53h		;5707   ; enemigos: cuatro fichas de doce bytes
	ld (0d0ach),hl		;570a   ; K = &enemigos
	ld hl,0ae53h		;570d   ; enemigos: cuatro fichas de doce bytes
	ld bc,00024h		;5710
	add hl,bc			;5713
	inc hl			;5714
	ld (0d0e0h),hl		;5715   ; finK = 0xAE78
busca_sitio_enemigo_1:
	ld hl,(0d0ach)		;5718   ; K: la variable K de un FOR
	ld a,(hl)			;571b
	or a			;571c
	jp nz,busca_sitio_enemigo_1_1		;571d   ; IF PEEK(K) <> 0 GOTO busca_sitio_enemigo_1_1
	jp enemigo_nuevo		;5720   ; GOTO enemigo_nuevo
busca_sitio_enemigo_1_1:
	ld hl,(0d0ach)		;5723   ; K: la variable K de un FOR
	ld bc,0000bh		;5726
	add hl,bc			;5729
	ld (0d0ach),hl		;572a   ; K = K + 11
	ld hl,(0d0ach)		;572d   ; K: la variable K de un FOR
	inc hl			;5730
	ld (0d0ach),hl		;5731   ; K = K + 1
	ld de,(0d0e0h)		;5734   ; finK: el de K
	xor a			;5738
	sbc hl,de		;5739
	jp c,busca_sitio_enemigo_1		;573b   ; IF K < finK GOTO busca_sitio_enemigo_1
	ret			;573e   ; RETURN
sitio_enemigo:
	ld hl,(0d0ach)		;573f   ; K: la variable K de un FOR
	ld bc,00009h		;5742
	add hl,bc			;5745
	ex de,hl			;5746
	ld a,004h		;5747
	ld (de),a			;5749   ; POKE K + 9, 4
	ld a,(0da51h)		;574a   ; claseEnemigo: su clase
	ld e,a			;574d
	ld a,002h		;574e
	cp e			;5750
	jp nz,sitio_enemigo_1		;5751   ; IF claseEnemigo <> 2 GOTO sitio_enemigo_1
	jp sitio_fijo		;5754   ; GOTO sitio_fijo
sitio_enemigo_1:
	call un_byte_al_azar		;5757   ; GOSUB un_byte_al_azar
	ld a,(0da51h)		;575a   ; claseEnemigo: su clase
	ld c,001h		;575d
	add a,c			;575f
	ld (0da5bh),a		;5760   ; enemigoDX = claseEnemigo + 1
	ld a,0fah		;5763
	ld (0da59h),a		;5765   ; enemigoX = 250
	call un_byte_al_azar		;5768   ; GOSUB un_byte_al_azar
	ld a,(0da33h)		;576b   ; azar: un byte al azar
	ld e,a			;576e
	ld a,080h		;576f
	cp e			;5771
	jp c,sitio_enemigo_2		;5772   ; IF azar > 128 GOTO sitio_enemigo_2
	ld a,0ffh		;5775
	ld hl,0da51h		;5777   ; claseEnemigo: su clase
	ld c,(hl)			;577a
	sub c			;577b
	ld (0da5bh),a		;577c   ; enemigoDX = 255 - claseEnemigo
	ld a,038h		;577f
	ld (0da59h),a		;5781   ; enemigoX = 56
sitio_enemigo_2:
	call un_byte_al_azar		;5784   ; GOSUB un_byte_al_azar; una altura cualquiera, de 0 a 88
	ld a,(0da33h)		;5787   ; azar: un byte al azar
	ld c,017h		;578a
	call v_divide_byte		;578c
	ld c,008h		;578f
	call v_multiplica_byte		;5791
	ld (0da57h),a		;5794   ; enemigoY = (azar / 23) * 8
	ld a,(0da55h)		;5797   ; alEntrar: se acaba de entrar en la pantalla
	or a			;579a
	jp z,sitio_enemigo_3		;579b   ; IF alEntrar = 0 GOTO sitio_enemigo_3
	call un_byte_al_azar		;579e   ; GOSUB un_byte_al_azar
	ld a,(0da33h)		;57a1   ; azar: un byte al azar
	ld c,007h		;57a4
	call v_divide_byte		;57a6
	ld c,00ah		;57a9
	add a,c			;57ab
	ld (0da59h),a		;57ac   ; enemigoX = azar / 7 + 10
sitio_enemigo_3:
	ret			;57af   ; RETURN
sitio_fijo:
	ld hl,(0da4fh)		;57b0   ; los de clase 2 salen siempre del mismo sitio: brotan del suelo
	ld bc,00002h		;57b3
	add hl,bc			;57b6
	ld a,(hl)			;57b7
	ld (0da57h),a		;57b8   ; enemigoY = PEEK(pSalidas + 2)
	ld hl,(0da4fh)		;57bb   ; pSalidas: los enemigos que pueden salir en la pantalla
	ld bc,00003h		;57be
	add hl,bc			;57c1
	ld a,(hl)			;57c2
	ld (0da59h),a		;57c3   ; enemigoX = PEEK(pSalidas + 3)
	ld a,0ffh		;57c6
	ld (0da5bh),a		;57c8   ; enemigoDX = 255
	ld a,(0da55h)		;57cb   ; alEntrar: se acaba de entrar en la pantalla
	or a			;57ce
	jp nz,sitio_fijo_1		;57cf   ; IF alEntrar <> 0 GOTO sitio_fijo_1
	ld hl,(0d0ach)		;57d2   ; K: la variable K de un FOR
	ld bc,00009h		;57d5
	add hl,bc			;57d8
	ex de,hl			;57d9
	ld a,000h		;57da
	ld (de),a			;57dc   ; POKE K + 9, 0
	ret			;57dd   ; RETURN
sitio_fijo_1:
	ret			;57de   ; RETURN
mueve_enemigos:
	ld a,000h		;57df
	ld (0da6fh),a		;57e1   ; tirosMovidos = 0
	ld hl,0ae53h		;57e4   ; enemigos: cuatro fichas de doce bytes
	ld (0d0ach),hl		;57e7   ; K = &enemigos
	ld hl,0ae53h		;57ea   ; enemigos: cuatro fichas de doce bytes
	ld bc,00024h		;57ed
	add hl,bc			;57f0
	inc hl			;57f1
	ld (0d0e0h),hl		;57f2   ; finK = 0xAE78
mueve_un_enemigo:
	ld hl,(0d0ach)		;57f5   ; K: la variable K de un FOR
	ld a,(hl)			;57f8
	ld e,a			;57f9
	ld a,002h		;57fa
	cp e			;57fc
	jp c,mueve_enemigo_lee		;57fd   ; IF PEEK(K) > 2 GOTO mueve_enemigo_lee
	jp mueve_enemigo_lee_7		;5800   ; GOTO mueve_enemigo_lee_7
mueve_enemigo_lee:
	ld hl,(0d0ach)		;5803   ; K: la variable K de un FOR
	ld bc,00009h		;5806
	add hl,bc			;5809
	ld a,(hl)			;580a
	ld (0da71h),a		;580b   ; estado = PEEK(K + 9)
	ld hl,(0d0ach)		;580e   ; K: la variable K de un FOR
	ld bc,00008h		;5811
	add hl,bc			;5814
	ld a,(hl)			;5815
	ld (0da73h),a		;5816   ; auxiliar = PEEK(K + 8)
	ld hl,(0d0ach)		;5819   ; K: la variable K de un FOR
	ld bc,00007h		;581c
	add hl,bc			;581f
	ld a,(hl)			;5820
	ld (0da75h),a		;5821   ; pasoEnemigo = PEEK(K + 7)
	ld hl,(0d0ach)		;5824   ; K: la variable K de un FOR
	ld bc,00001h		;5827
	add hl,bc			;582a
	ld a,(hl)			;582b
	ld (0da57h),a		;582c   ; enemigoY = PEEK(K + 1)
	ld hl,(0d0ach)		;582f   ; K: la variable K de un FOR
	ld bc,00006h		;5832
	add hl,bc			;5835
	ld a,(hl)			;5836
	ld (0da5bh),a		;5837   ; enemigoDX = PEEK(K + 6)
	ld hl,(0d0ach)		;583a   ; K: la variable K de un FOR
	ld bc,00002h		;583d
	add hl,bc			;5840
	ld a,(hl)			;5841
	ld hl,0da5bh		;5842   ; enemigoDX: hacia donde va
	ld c,(hl)			;5845
	add a,c			;5846
	ld (0da59h),a		;5847   ; enemigoX = PEEK(K + 2) + enemigoDX
	ld hl,(0d0ach)		;584a   ; K: la variable K de un FOR
	ld bc,00005h		;584d
	add hl,bc			;5850
	ld a,(hl)			;5851
	ld (0da51h),a		;5852   ; claseEnemigo = PEEK(K + 5)
	ld a,000h		;5855
	ld (0da77h),a		;5857   ; ladoEnemigo = 0
	ld a,(0da5bh)		;585a   ; enemigoDX: hacia donde va
	ld e,a			;585d
	ld a,0f0h		;585e
	cp e			;5860
	jp nc,mueve_enemigo_lee_1		;5861   ; IF enemigoDX <= 240 GOTO mueve_enemigo_lee_1
	ld a,002h		;5864
	ld (0da77h),a		;5866   ; ladoEnemigo = 2
mueve_enemigo_lee_1:
	ld hl,00004h		;5869   ; su primer dibujo, segun la clase y el lado: 0xAB8F
	ld bc,(0da51h)		;586c   ; claseEnemigo: su clase
	call v_multiplica		;5870
	ld bc,(0da77h)		;5873   ; ladoEnemigo: 0 a la derecha, 2 a la izquierda
	add hl,bc			;5877
	ld bc,0ab8fh		;5878
	add hl,bc			;587b
	ld a,(hl)			;587c
	inc hl			;587d
	ld h,(hl)			;587e
	ld l,a			;587f
	ld bc,0906ah		;5880
	add hl,bc			;5883
	ld (0da79h),hl		;5884   ; pEnemigo = DEEK(4 * claseEnemigo + ladoEnemigo + 0xAB8F) + 0x906A
	ld a,(0da51h)		;5887   ; claseEnemigo: su clase
	ld e,a			;588a
	ld a,001h		;588b
	cp e			;588d
	jp c,mueve_enemigo_lee_2		;588e   ; IF claseEnemigo > 1 GOTO mueve_enemigo_lee_2
	ld a,000h		;5891
	ld (0da7bh),a		;5893   ; dibujoBala = 0
	call mueve_volador		;5896   ; GOSUB mueve_volador
	jp mueve_enemigo_lee_5		;5899   ; GOTO mueve_enemigo_lee_5
mueve_enemigo_lee_2:
	ld a,(0da51h)		;589c   ; claseEnemigo: su clase
	ld e,a			;589f
	ld a,005h		;58a0
	cp e			;58a2
	jp nz,mueve_enemigo_lee_3		;58a3   ; IF claseEnemigo <> 5 GOTO mueve_enemigo_lee_3
	call mueve_robot		;58a6   ; GOSUB mueve_robot
	jp mueve_enemigo_lee_6		;58a9   ; GOTO mueve_enemigo_lee_6
mueve_enemigo_lee_3:
	call un_byte_al_azar		;58ac   ; GOSUB un_byte_al_azar
	ld a,(0da33h)		;58af   ; azar: un byte al azar
	ld e,a			;58b2
	ld a,01eh		;58b3
	cp e			;58b5
	jp c,mueve_enemigo_lee_4		;58b6   ; IF azar > 30 GOTO mueve_enemigo_lee_4
	ld a,024h		;58b9
	ld (0da7bh),a		;58bb   ; dibujoBala = 36
	call enemigo_dispara		;58be   ; GOSUB enemigo_dispara
mueve_enemigo_lee_4:
	ld hl,0d1bch		;58c1   ; color: el color con el que se pinta
	ex de,hl			;58c4
	ld a,004h		;58c5
	ld (de),a			;58c7   ; POKE 0xD1BC (color), 4
	call mueve_mono		;58c8   ; GOSUB mueve_mono
mueve_enemigo_lee_5:
	ld a,(0da59h)		;58cb   ; enemigoX: su X
	ld e,a			;58ce
	ld a,03ah		;58cf
	cp e			;58d1
	jp nc,mueve_enemigo_lee_6		;58d2   ; IF enemigoX <= 58 GOTO mueve_enemigo_lee_6
	ld a,(0da59h)		;58d5   ; enemigoX: su X
	ld e,a			;58d8
	ld a,0fah		;58d9
	cp e			;58db
	jp c,mueve_enemigo_lee_6		;58dc   ; IF enemigoX > 250 GOTO mueve_enemigo_lee_6
	ld hl,(0d0ach)		;58df   ; K: la variable K de un FOR
	ex de,hl			;58e2
	ld a,000h		;58e3
	ld (de),a			;58e5   ; POKE K, 0
	ld a,(0d9dfh)		;58e6   ; cuantosEnemigos: los que hay en la pantalla
	ld c,001h		;58e9
	sub c			;58eb
	ld (0d9dfh),a		;58ec   ; cuantosEnemigos = cuantosEnemigos - 1
mueve_enemigo_lee_6:
	ld hl,(0d0ach)		;58ef   ; K: la variable K de un FOR
	ld bc,00006h		;58f2
	add hl,bc			;58f5
	ex de,hl			;58f6
	ld a,(0da5bh)		;58f7   ; enemigoDX: hacia donde va
	ld (de),a			;58fa   ; POKE K + 6, enemigoDX
	inc de			;58fb
	ld a,(0da75h)		;58fc   ; pasoEnemigo: su paso
	ld (de),a			;58ff   ; POKE K + 7, pasoEnemigo
	inc de			;5900
	ld a,(0da73h)		;5901   ; auxiliar: lo que cada clase guarda para si
	ld (de),a			;5904   ; POKE K + 8, auxiliar
	inc de			;5905
	ld a,(0da71h)		;5906   ; estado: el estado del enemigo
	ld (de),a			;5909   ; POKE K + 9, estado
	ld hl,0d098h		;590a   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;590d
	ld a,(0da57h)		;590e   ; enemigoY: su Y
	ld (de),a			;5911   ; POKE 0xD098 (pY), enemigoY
	inc de			;5912
	ld a,(0da59h)		;5913   ; enemigoX: su X
	ld (de),a			;5916   ; POKE 0xD099 (pX), enemigoX
	ld hl,(0da79h)		;5917   ; pEnemigo: su dibujo
	ld (0d09ah),hl		;591a   ; pDibujo = pEnemigo
	call pinta		;591d   ; GOSUB pinta
	ld hl,(0da79h)		;5920   ; pEnemigo: su dibujo
	ld l,(hl)			;5923
	ld h,000h		;5924
	ld (0d0a0h),hl		;5926   ; alto = PEEK(pEnemigo)
	ld hl,(0da79h)		;5929   ; pEnemigo: su dibujo
	ld bc,00001h		;592c
	add hl,bc			;592f
	ld l,(hl)			;5930
	ld h,000h		;5931
	ld (0d0a2h),hl		;5933   ; ancho = PEEK(pEnemigo + 1)
	call choca_con_el		;5936   ; GOSUB choca_con_el
	ld hl,(0d0ach)		;5939   ; K: la variable K de un FOR
	ld bc,00001h		;593c
	add hl,bc			;593f
	ex de,hl			;5940
	ld a,(0da57h)		;5941   ; enemigoY: su Y
	ld (de),a			;5944   ; POKE K + 1, enemigoY
	inc de			;5945
	ld a,(0da59h)		;5946   ; enemigoX: su X
	ld (de),a			;5949   ; POKE K + 2, enemigoX
mueve_enemigo_lee_7:
	ld hl,(0d0ach)		;594a   ; K: la variable K de un FOR
	ld bc,0000bh		;594d
	add hl,bc			;5950
	ld (0d0ach),hl		;5951   ; K = K + 11
	ld hl,(0d0ach)		;5954   ; K: la variable K de un FOR
	inc hl			;5957
	ld (0d0ach),hl		;5958   ; K = K + 1
	ld de,(0d0e0h)		;595b   ; finK: el de K
	xor a			;595f
	sbc hl,de		;5960
	jp c,mueve_un_enemigo		;5962   ; IF K < finK GOTO mueve_un_enemigo
	ret			;5965   ; RETURN
choca_con_el:
	call choca_protagonista		;5966   ; GOSUB choca_protagonista
	ld a,(0d09ch)		;5969   ; choque: 0xFFFF: no toca nada; si no, el numero de orden de lo que toca
	ld e,a			;596c
	ld a,0ffh		;596d
	cp e			;596f
	jp nz,choca_con_el_1		;5970   ; IF choque <> 255 GOTO choca_con_el_1
	ret			;5973   ; RETURN
choca_con_el_1:
	ld a,(0da71h)		;5974   ; estado: el estado del enemigo
	ld e,a			;5977
	ld a,003h		;5978
	cp e			;597a
	jp nc,choca_con_el_2		;597b   ; IF estado <= 3 GOTO choca_con_el_2
	ld hl,(0d0ach)		;597e   ; K: la variable K de un FOR
	ld (0d09eh),hl		;5981   ; pChoque = K
	ld a,003h		;5984
	ld (0da15h),a		;5986   ; cuantasExplosiones = 3
	call golpe_doble		;5989   ; GOSUB golpe_doble; tocar a un enemigo cuesta dos rombos, y el enemigo muere
	call enemigo_muere		;598c   ; GOSUB enemigo_muere
choca_con_el_2:
	ld a,(0da51h)		;598f   ; claseEnemigo: su clase
	ld e,a			;5992
	ld a,005h		;5993
	cp e			;5995
	jp nz,choca_con_el_3		;5996   ; IF claseEnemigo <> 5 GOTO choca_con_el_3
	call te_toca		;5999   ; GOSUB te_toca
choca_con_el_3:
	ret			;599c   ; RETURN
te_toca:
	ld a,(0d09ch)		;599d   ; choque: 0xFFFF: no toca nada; si no, el numero de orden de lo que toca
	ld e,a			;59a0
	ld a,0ffh		;59a1
	cp e			;59a3
	jp z,te_toca_1		;59a4   ; IF choque = 255 GOTO te_toca_1
	ld hl,0d098h		;59a7   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;59aa
	ld a,(0d0c8h)		;59ab   ; Y: la Y del protagonista
	ld (de),a			;59ae   ; POKE 0xD098 (pY), Y
	inc de			;59af
	ld a,(0d0c6h)		;59b0   ; X: la X del protagonista
	ld (de),a			;59b3   ; POKE 0xD099 (pX), X
	ld a,003h		;59b4
	ld (0da15h),a		;59b6   ; cuantasExplosiones = 3
	ld a,003h		;59b9
	ld (0da21h),a		;59bb   ; claseExplosion = 3
	call golpe_doble		;59be   ; GOSUB golpe_doble
	call explosiones_juntas		;59c1   ; GOSUB explosiones_juntas
te_toca_1:
	ret			;59c4   ; RETURN

; ----------------------------------------------------------------------
; Clases 0 y 1. Al llegar a la X del protagonista disparan y dan media vuelta: los dibujos del giro salen de la tabla de 0xAAFD
; ----------------------------------------------------------------------
mueve_volador:
	ld hl,0d1bch		;59c5   ; color: el color con el que se pinta
	ex de,hl			;59c8
	ld a,005h		;59c9
	ld (de),a			;59cb   ; POKE 0xD1BC (color), 5
	ld a,(0da75h)		;59cc   ; pasoEnemigo: su paso
	ld e,a			;59cf
	ld a,002h		;59d0
	ld hl,0da51h		;59d2   ; claseEnemigo: su clase
	ld c,(hl)			;59d5
	call v_multiplica_byte		;59d6
	ld c,006h		;59d9
	add a,c			;59db
	cp e			;59dc
	jp nz,mueve_volador_1		;59dd   ; IF 2 * claseEnemigo + 6 <> pasoEnemigo GOTO mueve_volador_1
	ld a,000h		;59e0
	ld hl,0da5bh		;59e2   ; enemigoDX: hacia donde va
	ld c,(hl)			;59e5
	sub c			;59e6
	ld (0da5bh),a		;59e7   ; enemigoDX = 0 - enemigoDX
mueve_volador_1:
	ld a,(0da75h)		;59ea   ; pasoEnemigo: su paso
	or a			;59ed
	jp z,mueve_volador_2		;59ee   ; IF pasoEnemigo = 0 GOTO mueve_volador_2
	ld hl,00020h		;59f1
	ld bc,(0da51h)		;59f4   ; claseEnemigo: su clase
	call v_multiplica		;59f8
	ld bc,(0da73h)		;59fb   ; auxiliar: lo que cada clase guarda para si
	add hl,bc			;59ff
	ld bc,0aafdh		;5a00
	add hl,bc			;5a03
	ld bc,(0da75h)		;5a04   ; pasoEnemigo: su paso
	add hl,bc			;5a08
	ld a,(hl)			;5a09
	inc hl			;5a0a
	ld h,(hl)			;5a0b
	ld l,a			;5a0c
	ld bc,0906ah		;5a0d
	add hl,bc			;5a10
	ld (0da79h),hl		;5a11   ; pEnemigo = DEEK(32 * claseEnemigo + auxiliar + 0xAAFD + pasoEnemigo) + 0x906A
	ld a,(0da75h)		;5a14   ; pasoEnemigo: su paso
	ld c,002h		;5a17
	add a,c			;5a19
	ld (0da75h),a		;5a1a   ; pasoEnemigo = pasoEnemigo + 2
	ld a,(0da75h)		;5a1d   ; pasoEnemigo: su paso
	ld e,a			;5a20
	ld a,002h		;5a21
	ld hl,0da51h		;5a23   ; claseEnemigo: su clase
	ld c,(hl)			;5a26
	call v_multiplica_byte		;5a27
	ld c,00ch		;5a2a
	add a,c			;5a2c
	cp e			;5a2d
	jp nz,mueve_volador_2		;5a2e   ; IF 2 * claseEnemigo + 12 <> pasoEnemigo GOTO mueve_volador_2
	ld a,000h		;5a31
	ld (0da75h),a		;5a33   ; pasoEnemigo = 0
	ret			;5a36   ; RETURN
mueve_volador_2:
	ld a,001h		;5a37
	ld (0da7dh),a		;5a39   ; noDispara = 1
	ld a,(0da51h)		;5a3c   ; claseEnemigo: su clase
	or a			;5a3f
	jp nz,mueve_volador_3		;5a40   ; IF claseEnemigo <> 0 GOTO mueve_volador_3
	call persigue		;5a43   ; GOSUB persigue
	jp mueve_volador_4		;5a46   ; GOTO mueve_volador_4
mueve_volador_3:
	call un_byte_al_azar		;5a49   ; GOSUB un_byte_al_azar
	ld a,(0da33h)		;5a4c   ; azar: un byte al azar
	ld e,a			;5a4f
	ld a,00ah		;5a50
	cp e			;5a52
	jp c,mueve_volador_4		;5a53   ; IF azar > 10 GOTO mueve_volador_4
	ld a,000h		;5a56
	ld (0da7dh),a		;5a58   ; noDispara = 0
mueve_volador_4:
	ld a,(0da75h)		;5a5b   ; pasoEnemigo: su paso
	ld hl,0da7dh		;5a5e   ; noDispara: no le toca disparar
	ld c,(hl)			;5a61
	or c			;5a62
	or a			;5a63
	jp nz,mueve_volador_5		;5a64   ; IF (pasoEnemigo OR noDispara) <> 0 GOTO mueve_volador_5
	ld a,(0da71h)		;5a67   ; estado: el estado del enemigo
	ld e,a			;5a6a
	ld a,004h		;5a6b
	cp e			;5a6d
	jp nz,mueve_volador_5		;5a6e   ; IF estado <> 4 GOTO mueve_volador_5
	ld a,002h		;5a71
	ld (0da75h),a		;5a73   ; pasoEnemigo = 2
	ld a,007h		;5a76
	ld hl,0da77h		;5a78   ; ladoEnemigo: 0 a la derecha, 2 a la izquierda
	ld c,(hl)			;5a7b
	call v_multiplica_byte		;5a7c
	ld (0da73h),a		;5a7f   ; auxiliar = 7 * ladoEnemigo
	ld a,005h		;5a82
	ld (0da71h),a		;5a84   ; estado = 5
	call enemigo_dispara		;5a87   ; GOSUB enemigo_dispara
mueve_volador_5:
	ret			;5a8a   ; RETURN
persigue:
	ld a,(0da57h)		;5a8b   ; dos lineas por vuelta, hacia la altura del protagonista
	ld c,002h		;5a8e
	add a,c			;5a90
	ld (0da57h),a		;5a91   ; enemigoY = enemigoY + 2
	ld a,(0da57h)		;5a94   ; enemigoY: su Y
	ld e,a			;5a97
	ld a,(0d0c8h)		;5a98   ; Y: la Y del protagonista
	ld c,008h		;5a9b
	sub c			;5a9d
	cp e			;5a9e
	jp nc,persigue_1		;5a9f   ; IF Y - 8 >= enemigoY GOTO persigue_1
	ld a,(0da57h)		;5aa2   ; enemigoY: su Y
	ld c,004h		;5aa5
	sub c			;5aa7
	ld (0da57h),a		;5aa8   ; enemigoY = enemigoY - 4
persigue_1:
	ld a,(0da5bh)		;5aab   ; enemigoDX: hacia donde va
	ld e,a			;5aae
	ld a,078h		;5aaf
	cp e			;5ab1
	jp c,persigue_2		;5ab2   ; IF enemigoDX > 120 GOTO persigue_2
	jp persigue_de_vuelta		;5ab5   ; GOTO persigue_de_vuelta
persigue_2:
	ld a,(0da59h)		;5ab8   ; enemigoX: su X
	ld e,a			;5abb
	ld a,(0d0c6h)		;5abc   ; X: la X del protagonista
	ld c,00ch		;5abf
	add a,c			;5ac1
	cp e			;5ac2
	jp c,persigue_3		;5ac3   ; IF X + 12 < enemigoX GOTO persigue_3
	ld a,000h		;5ac6
	ld (0da7dh),a		;5ac8   ; noDispara = 0
persigue_3:
	ret			;5acb   ; RETURN
persigue_de_vuelta:
	ld a,(0da59h)		;5acc   ; enemigoX: su X
	ld e,a			;5acf
	ld a,(0d0c6h)		;5ad0   ; X: la X del protagonista
	ld c,00ch		;5ad3
	sub c			;5ad5
	cp e			;5ad6
	jp nc,persigue_de_vuelta_1		;5ad7   ; IF X - 12 >= enemigoX GOTO persigue_de_vuelta_1
	ld a,(0da59h)		;5ada   ; enemigoX: su X
	ld e,a			;5add
	ld a,03ch		;5ade
	cp e			;5ae0
	jp c,persigue_de_vuelta_1		;5ae1   ; IF enemigoX > 60 GOTO persigue_de_vuelta_1
	ld a,000h		;5ae4
	ld (0da7dh),a		;5ae6   ; noDispara = 0
persigue_de_vuelta_1:
	ret			;5ae9   ; RETURN

; ----------------------------------------------------------------------
; Clase 2, el mono: brota del suelo en cuatro vueltas, anda hacia el protagonista y se para en las paredes y al borde del suelo
; ----------------------------------------------------------------------
mueve_mono:
	ld a,(0da71h)		;5aea   ; estado: el estado del enemigo
	ld e,a			;5aed
	ld a,003h		;5aee
	cp e			;5af0
	jp c,mueve_mono_1		;5af1   ; IF estado > 3 GOTO mueve_mono_1
	ld hl,(0da71h)		;5af4   ; estado: el estado del enemigo
	ld bc,00002h		;5af7
	call v_divide		;5afa
	ld bc,00092h		;5afd
	call v_multiplica		;5b00
	ld bc,0906ah		;5b03
	add hl,bc			;5b06
	ld bc,009c4h		;5b07
	add hl,bc			;5b0a
	ld (0da79h),hl		;5b0b   ; pEnemigo = (estado / 2) * 146 + 0x906A + 2500
	ld a,(0da71h)		;5b0e   ; estado: el estado del enemigo
	ld c,001h		;5b11
	add a,c			;5b13
	ld (0da71h),a		;5b14   ; estado = estado + 1
	call un_paso_atras		;5b17   ; GOSUB un_paso_atras
	ret			;5b1a   ; RETURN
mueve_mono_1:
	ld hl,00092h		;5b1b
	ld bc,(0da75h)		;5b1e   ; pasoEnemigo: su paso
	call v_multiplica		;5b22
	ld bc,(0da79h)		;5b25   ; pEnemigo: su dibujo
	add hl,bc			;5b29
	ld (0da79h),hl		;5b2a   ; pEnemigo = 146 * pasoEnemigo + pEnemigo
	ld a,(0da75h)		;5b2d   ; pasoEnemigo: su paso
	ld c,001h		;5b30
	add a,c			;5b32
	ld (0da75h),a		;5b33   ; pasoEnemigo = pasoEnemigo + 1
	ld a,(0da75h)		;5b36   ; pasoEnemigo: su paso
	ld e,a			;5b39
	ld a,002h		;5b3a
	cp e			;5b3c
	jp nz,mueve_mono_2		;5b3d   ; IF pasoEnemigo <> 2 GOTO mueve_mono_2
	ld a,000h		;5b40
	ld (0da75h),a		;5b42   ; pasoEnemigo = 0
mueve_mono_2:
	ld a,(0da59h)		;5b45   ; enemigoX: su X
	ld e,a			;5b48
	ld a,004h		;5b49
	cp e			;5b4b
	jp c,mueve_mono_3		;5b4c   ; IF enemigoX > 4 GOTO mueve_mono_3
	ret			;5b4f   ; RETURN
mueve_mono_3:
	ld a,001h		;5b50
	ld (0da5bh),a		;5b52   ; enemigoDX = 1
	ld a,(0da59h)		;5b55   ; enemigoX: su X
	ld e,a			;5b58
	ld a,(0d0c6h)		;5b59   ; X: la X del protagonista
	cp e			;5b5c
	jp nc,mueve_mono_4		;5b5d   ; IF X >= enemigoX GOTO mueve_mono_4
	ld a,0ffh		;5b60
	ld (0da5bh),a		;5b62   ; enemigoDX = 255
mueve_mono_4:
	ld a,(0da73h)		;5b65   ; auxiliar: lo que cada clase guarda para si
	ld e,a			;5b68
	ld a,001h		;5b69
	cp e			;5b6b
	jp nz,mueve_mono_5		;5b6c   ; IF auxiliar <> 1 GOTO mueve_mono_5
	ld a,000h		;5b6f
	ld hl,0da5bh		;5b71   ; enemigoDX: hacia donde va
	ld c,(hl)			;5b74
	sub c			;5b75
	ld (0da5bh),a		;5b76   ; enemigoDX = 0 - enemigoDX
mueve_mono_5:
	ld a,003h		;5b79
	ld hl,0da5bh		;5b7b   ; enemigoDX: hacia donde va
	ld c,(hl)			;5b7e
	call v_multiplica_byte		;5b7f
	ld (0da7fh),a		;5b82   ; delanteEnemigo = 3 * enemigoDX
	ld hl,0d098h		;5b85   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;5b88
	ld a,(0da57h)		;5b89   ; enemigoY: su Y
	ld (de),a			;5b8c   ; POKE 0xD098 (pY), enemigoY
	inc de			;5b8d
	ld a,(0da59h)		;5b8e   ; enemigoX: su X
	ld c,003h		;5b91
	add a,c			;5b93
	ld hl,0da7fh		;5b94   ; delanteEnemigo: donde mira si puede seguir
	ld c,(hl)			;5b97
	add a,c			;5b98
	ld (de),a			;5b99   ; POKE 0xD099 (pX), enemigoX + 3 + delanteEnemigo
	ld hl,00018h		;5b9a
	ld (0d0a0h),hl		;5b9d   ; alto = 24
	ld hl,00001h		;5ba0
	ld (0d0a2h),hl		;5ba3   ; ancho = 1
	call choca_decorado		;5ba6   ; GOSUB choca_decorado
	ld a,(0d09ch)		;5ba9   ; choque: 0xFFFF: no toca nada; si no, el numero de orden de lo que toca
	ld e,a			;5bac
	ld a,0ffh		;5bad
	cp e			;5baf
	jp z,mueve_mono_6		;5bb0   ; IF choque = 255 GOTO mueve_mono_6
	ld hl,(0d09eh)		;5bb3   ; pChoque: la ficha de lo que ha tocado
	ld a,(hl)			;5bb6
	ld e,a			;5bb7
	ld a,002h		;5bb8
	cp e			;5bba
	jp c,mueve_mono_6		;5bbb   ; IF PEEK(pChoque) > 2 GOTO mueve_mono_6
	call un_paso_atras		;5bbe   ; GOSUB un_paso_atras
mueve_mono_6:
	ld hl,0001ch		;5bc1
	ld (0d0a0h),hl		;5bc4   ; alto = 28
	call choca_decorado		;5bc7   ; GOSUB choca_decorado
	ld a,(0d09ch)		;5bca   ; choque: 0xFFFF: no toca nada; si no, el numero de orden de lo que toca
	ld e,a			;5bcd
	ld a,0ffh		;5bce
	cp e			;5bd0
	jp nz,mueve_mono_7		;5bd1   ; IF choque <> 255 GOTO mueve_mono_7
	call un_paso_atras		;5bd4   ; GOSUB un_paso_atras
mueve_mono_7:
	ld a,(0da33h)		;5bd7   ; azar: un byte al azar
	ld e,a			;5bda
	ld a,0f0h		;5bdb
	cp e			;5bdd
	jp nc,mueve_mono_8		;5bde   ; IF azar <= 240 GOTO mueve_mono_8
	ld a,000h		;5be1
	ld hl,0da73h		;5be3   ; auxiliar: lo que cada clase guarda para si
	ld c,(hl)			;5be6
	sub c			;5be7
	ld (0da73h),a		;5be8   ; auxiliar = 0 - auxiliar
mueve_mono_8:
	ret			;5beb   ; RETURN
un_paso_atras:
	ld a,(0da59h)		;5bec   ; enemigoX: su X
	ld hl,0da5bh		;5bef   ; enemigoDX: hacia donde va
	ld c,(hl)			;5bf2
	sub c			;5bf3
	ld (0da59h),a		;5bf4   ; enemigoX = enemigoX - enemigoDX
	ret			;5bf7   ; RETURN
enemigo_dispara:
	ld hl,0aea5h		;5bf8   ; balas: las de los enemigos: tres, de cuatro bytes
	ld (0d0b2h),hl		;5bfb   ; N = &balas
	ld hl,0aea5h		;5bfe   ; balas: las de los enemigos: tres, de cuatro bytes
	ld bc,00008h		;5c01
	add hl,bc			;5c04
	inc hl			;5c05
	ld (0d0e6h),hl		;5c06   ; finN = 0xAEAE
enemigo_dispara_busca:
	ld hl,(0d0b2h)		;5c09   ; N: la variable N
	ld a,(hl)			;5c0c
	or a			;5c0d
	jp nz,enemigo_dispara_busca_1		;5c0e   ; IF PEEK(N) <> 0 GOTO enemigo_dispara_busca_1
	ld hl,(0d0b2h)		;5c11   ; N: la variable N
	ex de,hl			;5c14
	ld a,002h		;5c15
	ld hl,0da5bh		;5c17   ; enemigoDX: hacia donde va
	ld c,(hl)			;5c1a
	call v_multiplica_byte		;5c1b
	ld (de),a			;5c1e   ; POKE N, 2 * enemigoDX
	inc de			;5c1f
	ld a,(0da57h)		;5c20   ; enemigoY: su Y
	ld c,008h		;5c23
	add a,c			;5c25
	ld (de),a			;5c26   ; POKE N + 1, enemigoY + 8
	inc de			;5c27
	ld hl,(0da51h)		;5c28   ; claseEnemigo: su clase
	ld bc,00002h		;5c2b
	call v_multiplica		;5c2e
	ld bc,0ab9bh		;5c31
	add hl,bc			;5c34
	ld bc,00001h		;5c35
	add hl,bc			;5c38
	ld a,(hl)			;5c39
	ld hl,0da59h		;5c3a   ; enemigoX: su X
	ld c,(hl)			;5c3d
	add a,c			;5c3e
	ld (de),a			;5c3f   ; POKE N + 2, PEEK(claseEnemigo * 2 + 0xAB9B + 1) + enemigoX
	inc de			;5c40
	ld a,(0da7bh)		;5c41   ; dibujoBala: el de su bala
	ld (de),a			;5c44   ; POKE N + 3, dibujoBala
	call enemigo_dispara_lado		;5c45   ; GOSUB enemigo_dispara_lado
	ld hl,00002h		;5c48
	ld (0d098h),hl		;5c4b   ; pY = 2
	ld hl,0d03fh		;5c4e
	ld (0d09ah),hl		;5c51   ; pDibujo = 0xD03F
	ld a,001h		;5c54
	ld (0da17h),a		;5c56   ; ritmo = 1
	call suena_a_ritmo		;5c59   ; GOSUB suena_a_ritmo
	ret			;5c5c   ; RETURN
enemigo_dispara_busca_1:
	ld hl,(0d0b2h)		;5c5d   ; N: la variable N
	ld bc,00003h		;5c60
	add hl,bc			;5c63
	ld (0d0b2h),hl		;5c64   ; N = N + 3
	ld hl,(0d0b2h)		;5c67   ; N: la variable N
	inc hl			;5c6a
	ld (0d0b2h),hl		;5c6b   ; N = N + 1
	ld de,(0d0e6h)		;5c6e   ; finN: el de N
	xor a			;5c72
	sbc hl,de		;5c73
	jp c,enemigo_dispara_busca		;5c75   ; IF N < finN GOTO enemigo_dispara_busca
	ret			;5c78   ; RETURN
enemigo_dispara_lado:
	ld a,(0da5bh)		;5c79   ; enemigoDX: hacia donde va
	ld e,a			;5c7c
	ld a,0f0h		;5c7d
	cp e			;5c7f
	jp nc,enemigo_dispara_lado_1		;5c80   ; IF enemigoDX <= 240 GOTO enemigo_dispara_lado_1
	ld hl,(0d0b2h)		;5c83   ; N: la variable N
	ld bc,00002h		;5c86
	add hl,bc			;5c89
	ex de,hl			;5c8a
	ld a,(0da59h)		;5c8b   ; enemigoX: su X
	ld (de),a			;5c8e   ; POKE N + 2, enemigoX
enemigo_dispara_lado_1:
	ret			;5c8f   ; RETURN
mueve_balas:
	ld a,003h		;5c90
	ld (0da21h),a		;5c92   ; claseExplosion = 3
	ld hl,0aea5h		;5c95   ; balas: las de los enemigos: tres, de cuatro bytes
	ld (0d0b2h),hl		;5c98   ; N = &balas
	ld hl,0aea5h		;5c9b   ; balas: las de los enemigos: tres, de cuatro bytes
	ld bc,00008h		;5c9e
	add hl,bc			;5ca1
	inc hl			;5ca2
	ld (0d0e6h),hl		;5ca3   ; finN = 0xAEAE
mueve_una_bala:
	ld hl,(0d0b2h)		;5ca6   ; N: la variable N
	ld a,(hl)			;5ca9
	ld (0da81h),a		;5caa   ; balaDX = PEEK(N)
	ld a,(0da81h)		;5cad   ; balaDX: hacia donde va la bala
	or a			;5cb0
	jp nz,mueve_una_bala_1		;5cb1   ; IF balaDX <> 0 GOTO mueve_una_bala_1
	jp mueve_una_bala_2		;5cb4   ; GOTO mueve_una_bala_2
mueve_una_bala_1:
	ld hl,0d1bch		;5cb7   ; color: el color con el que se pinta
	ex de,hl			;5cba
	ld a,006h		;5cbb
	ld (de),a			;5cbd   ; POKE 0xD1BC (color), 6
	ld hl,0d098h		;5cbe   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;5cc1
	ld hl,(0d0b2h)		;5cc2   ; N: la variable N
	ld bc,00001h		;5cc5
	add hl,bc			;5cc8
	ld a,(hl)			;5cc9
	inc hl			;5cca
	ld h,(hl)			;5ccb
	ld l,a			;5ccc
	call v_doke		;5ccd   ; DOKE &pY, DEEK(N + 1)
	ld hl,(0d0b2h)		;5cd0   ; N: la variable N
	ld bc,00003h		;5cd3
	add hl,bc			;5cd6
	ld l,(hl)			;5cd7
	ld h,000h		;5cd8
	ld bc,06e5eh		;5cda
	add hl,bc			;5cdd
	ld bc,005d8h		;5cde
	add hl,bc			;5ce1
	ld (0d09ah),hl		;5ce2   ; pDibujo = PEEK(N + 3) + 0x6E5E + 1496
	call pinta		;5ce5   ; GOSUB pinta
	call bala_te_da		;5ce8   ; GOSUB bala_te_da
	ld hl,(0d0b2h)		;5ceb   ; N: la variable N
	ld bc,00002h		;5cee
	add hl,bc			;5cf1
	ld a,(hl)			;5cf2
	ld (0da83h),a		;5cf3   ; balaX = PEEK(N + 2)
	ld a,(0da83h)		;5cf6   ; balaX: su X
	ld hl,0da81h		;5cf9   ; balaDX: hacia donde va la bala
	ld c,(hl)			;5cfc
	add a,c			;5cfd
	ld (0da83h),a		;5cfe   ; balaX = balaX + balaDX
	ld hl,(0d0b2h)		;5d01   ; N: la variable N
	ld bc,00002h		;5d04
	add hl,bc			;5d07
	ex de,hl			;5d08
	ld a,(0da83h)		;5d09   ; balaX: su X
	ld (de),a			;5d0c   ; POKE N + 2, balaX
	ld a,(0da83h)		;5d0d   ; balaX: su X
	ld e,a			;5d10
	ld a,03ch		;5d11
	cp e			;5d13
	jp nc,mueve_una_bala_2		;5d14   ; IF balaX <= 60 GOTO mueve_una_bala_2
	ld hl,(0d0b2h)		;5d17   ; N: la variable N
	ex de,hl			;5d1a
	ld a,000h		;5d1b
	ld (de),a			;5d1d   ; POKE N, 0
mueve_una_bala_2:
	ld hl,(0d0b2h)		;5d1e   ; N: la variable N
	ld bc,00003h		;5d21
	add hl,bc			;5d24
	ld (0d0b2h),hl		;5d25   ; N = N + 3
	ld hl,(0d0b2h)		;5d28   ; N: la variable N
	inc hl			;5d2b
	ld (0d0b2h),hl		;5d2c   ; N = N + 1
	ld de,(0d0e6h)		;5d2f   ; finN: el de N
	xor a			;5d33
	sbc hl,de		;5d34
	jp c,mueve_una_bala		;5d36   ; IF N < finN GOTO mueve_una_bala
	ret			;5d39   ; RETURN
bala_te_da:
	ld hl,00008h		;5d3a
	ld (0d0a0h),hl		;5d3d   ; alto = 8
	ld hl,00003h		;5d40
	ld (0d0a2h),hl		;5d43   ; ancho = 3
	call choca_protagonista		;5d46   ; GOSUB choca_protagonista
	ld a,(0d09ch)		;5d49   ; choque: 0xFFFF: no toca nada; si no, el numero de orden de lo que toca
	ld e,a			;5d4c
	ld a,0ffh		;5d4d
	cp e			;5d4f
	jp z,bala_te_da_1		;5d50   ; IF choque = 255 GOTO bala_te_da_1
	call nueva_explosion		;5d53   ; GOSUB nueva_explosion
	ld hl,(0d0b2h)		;5d56   ; N: la variable N
	ex de,hl			;5d59
	ld a,000h		;5d5a
	ld (de),a			;5d5c   ; POKE N, 0
	call golpe		;5d5d   ; GOSUB golpe; un rombo
	ld hl,00001h		;5d60
	ld (0d098h),hl		;5d63   ; pY = 1
	ld hl,0cf6bh		;5d66
	ld bc,0008ch		;5d69
	add hl,bc			;5d6c
	ld (0d09ah),hl		;5d6d   ; pDibujo = 0xCFF7
	ld a,000h		;5d70
	ld (0da17h),a		;5d72   ; ritmo = 0
	call suena_a_ritmo		;5d75   ; GOSUB suena_a_ritmo
bala_te_da_1:
	ret			;5d78   ; RETURN
repone_fondo:
	ld hl,0e4a0h		;5d79   ; 3360 bytes: los puntos de la ventana sin nada encima
	ex de,hl			;5d7c
	ld hl,08000h		;5d7d   ; fondo: la copia de los puntos sin nada que se mueva
	ld bc,00d20h		;5d80
	ldir		;5d83   ; MUEVE 3360 bytes de &fondo a &bufer
	ret			;5d85   ; RETURN
vuelca:
	ld hl,0b074h		;5d86
	ld (0d098h),hl		;5d89   ; pY = 0xB074
	ld hl,0e4a0h		;5d8c   ; bufer: los puntos de la ventana, 30 bytes por linea
	ld (0d09ah),hl		;5d8f   ; pDibujo = &bufer
	ld hl,00001h		;5d92
	ld (0d09ch),hl		;5d95   ; choque = 1
	ld hl,00001h		;5d98
	ld (0d09eh),hl		;5d9b   ; pChoque = 1
	ld hl,0000eh		;5d9e
	ld (0d0a0h),hl		;5da1   ; alto = 14
	ld hl,0001eh		;5da4
	ld (0d0a2h),hl		;5da7   ; ancho = 30
	ld hl,0f1c0h		;5daa   ; atributos: los atributos de la ventana, 32 por fila
	ld bc,00001h		;5dad
	add hl,bc			;5db0
	ld (0d0a4h),hl		;5db1   ; pAtributos = 0xF1C1
	ld hl,08d20h		;5db4   ; fondoAtributos: la copia de sus atributos
	ld bc,00001h		;5db7
	add hl,bc			;5dba
	ld (0d0a6h),hl		;5dbb   ; pAtributosFondo = 0x8D21
	ld a,(0da85h)		;5dbe   ; la bestia ha caido de un salto: la pantalla se pinta un caracter mas abajo
	or a			;5dc1
	jp z,vuelca_1		;5dc2   ; IF tiembla = 0 GOTO vuelca_1
	ld hl,00002h		;5dc5
	ld (0d09ch),hl		;5dc8   ; choque = 2
	ld hl,0000dh		;5dcb
	ld (0d0a0h),hl		;5dce   ; alto = 13
vuelca_1:
	ld a,(0d9b9h)		;5dd1   ; pantalla: el numero de pantalla
	ld e,a			;5dd4
	ld a,00ah		;5dd5
	cp e			;5dd7
	jp nz,vuelca_2		;5dd8   ; IF pantalla <> 10 GOTO vuelca_2
	ld hl,0cb0eh		;5ddb   ; en la pantalla 10 se vuelca siempre todo lo que se ha tocado
	ld bc,00078h		;5dde
	add hl,bc			;5de1
	ex de,hl			;5de2
	ld a,081h		;5de3
	ld (de),a			;5de5   ; POKE 0xCB86, 129
	call vuelca_ventana		;5de6   ; GOSUB vuelca_ventana
	ret			;5de9   ; RETURN
vuelca_2:
	ld hl,0cb0eh		;5dea
	ld bc,00078h		;5ded
	add hl,bc			;5df0
	ex de,hl			;5df1
	ld a,082h		;5df2
	ld (de),a			;5df4   ; POKE 0xCB86, 130
	call vuelca_ventana		;5df5   ; GOSUB vuelca_ventana
	ret			;5df8   ; RETURN
pinta_con_su_color:
	ld hl,0d1bch		;5df9   ; 0x80: el color del fondo
	ex de,hl			;5dfc
	ld a,080h		;5dfd
	ld (de),a			;5dff   ; POKE 0xD1BC (color), 128
	call pinta		;5e00   ; GOSUB pinta
	ret			;5e03   ; RETURN
suena_a_ritmo:
	ld hl,0ce44h		;5e04
	ld bc,00003h		;5e07
	add hl,bc			;5e0a
	ex de,hl			;5e0b
	ld a,(0da17h)		;5e0c   ; ritmo: el ritmo del efecto que se pide
	ld (de),a			;5e0f   ; POKE 0xCE47 (ritmoSonido), ritmo
	call s_toca		;5e10   ; GOSUB s_toca
	ret			;5e13   ; RETURN
borra_pantalla:
	ld hl,0d1bch		;5e14   ; color: el color con el que se pinta
	ex de,hl			;5e17
	ld a,0e1h		;5e18
	ld (de),a			;5e1a   ; POKE 0xD1BC (color), 225
	call v_cls		;5e1b   ; GOSUB v_cls   (a=225)
	ret			;5e1e   ; RETURN

; ----------------------------------------------------------------------
; ===== EL MENU =====
; ----------------------------------------------------------------------
menu:
	call borra_pantalla		;5e1f   ; GOSUB borra_pantalla
	ld hl,0d1bch		;5e22   ; color: el color con el que se pinta
	ex de,hl			;5e25
	ld a,071h		;5e26
	ld (de),a			;5e28   ; POKE 0xD1BC (color), 113
	ld a,00ah		;5e29
	ld e,a			;5e2b
	ld a,00ah		;5e2c
	ld d,a			;5e2e
	ld (04102h),de		;5e2f   ; LOCATE columna 10, fila 10
	call v_print		;5e33   ; PRINT "1 TECLADO"

; ----------------------------------------------------------------------
; DATOS texto_5e36: El texto, hasta el 0: "1 TECLADO"
;   0x5e36..0x5e40  (10 bytes)
DATA_texto_5e36:
	defb 031h,020h,054h,045h,043h,04ch,041h,044h,04fh,000h	; 5e36  1 TECLADO.

; ======================================================================
; CODIGO 0x5e40..0x5e4d  (13 bytes)
; ======================================================================


	ld a,00ch		;5e40
	ld e,a			;5e42
	ld a,00ah		;5e43
	ld d,a			;5e45
	ld (04102h),de		;5e46   ; LOCATE columna 10, fila 12
	call v_print		;5e4a   ; PRINT "2 JOYSTICK"

; ----------------------------------------------------------------------
; DATOS texto_5e4d: El texto, hasta el 0: "2 JOYSTICK"
;   0x5e4d..0x5e58  (11 bytes)
DATA_texto_5e4d:
	defb 032h,020h,04ah,04fh,059h,053h,054h,049h,043h,04bh,000h	; 5e4d  2 JOYSTICK.

; ======================================================================
; CODIGO 0x5e58..0x5e65  (13 bytes)
; ======================================================================


	ld a,00eh		;5e58
	ld e,a			;5e5a
	ld a,00ah		;5e5b
	ld d,a			;5e5d
	ld (04102h),de		;5e5e   ; LOCATE columna 10, fila 14
	call v_print		;5e62   ; PRINT "3 JUGAR"

; ----------------------------------------------------------------------
; DATOS texto_5e65: El texto, hasta el 0: "3 JUGAR"
;   0x5e65..0x5e6d  (8 bytes)
DATA_texto_5e65:
	defb 033h,020h,04ah,055h,047h,041h,052h,000h	; 5e65  3 JUGAR.

; ======================================================================
; CODIGO 0x5e6d..0x5e81  (20 bytes)
; ======================================================================


	ld hl,0d1bch		;5e6d   ; verde y negro
	ex de,hl			;5e70
	ld a,020h		;5e71
	ld (de),a			;5e73   ; POKE 0xD1BC (color), 32
	ld a,017h		;5e74
	ld e,a			;5e76
	ld a,002h		;5e77
	ld d,a			;5e79
	ld (04102h),de		;5e7a   ; LOCATE columna 2, fila 23
	call v_print		;5e7e   ; PRINT "COPYRIGHT DINAMIC SOFT 1988"

; ----------------------------------------------------------------------
; DATOS texto_5e81: El texto, hasta el 0: "COPYRIGHT DINAMIC SOFT 1988"
;   0x5e81..0x5e9d  (28 bytes)
DATA_texto_5e81:
	defb 043h,04fh,050h,059h,052h,049h,047h,048h,054h,020h,044h,049h,04eh,041h,04dh,049h	; 5e81  COPYRIGHT DINAMI
	defb 043h,020h,053h,04fh,046h,054h,020h,031h,039h,038h,038h,000h	; 5e91  C SOFT 1988.

; ======================================================================
; CODIGO 0x5e9d..0x5f62  (197 bytes)
; ======================================================================


	ld a,00dh		;5e9d   ; un salto de linea, que con el cursor abajo vuelve arriba
	rst 18h			;5e9f   ; PRINT CHR$(13)
	ld hl,0d1bch		;5ea0   ; color: el color con el que se pinta
	ex de,hl			;5ea3
	ld a,0a1h		;5ea4
	ld (de),a			;5ea6   ; POKE 0xD1BC (color), 161
	ld hl,0d098h		;5ea7   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;5eaa
	ld a,000h		;5eab
	ld (de),a			;5ead   ; POKE 0xD098 (pY), 0
	inc de			;5eae
	ld a,00bh		;5eaf
	ld (de),a			;5eb1   ; POKE 0xD099 (pX), 11
	ld hl,0dfeah		;5eb2
	ld bc,00002h		;5eb5
	add hl,bc			;5eb8
	ld (0d09ah),hl		;5eb9   ; pDibujo = 0xDFEC
	ld hl,00010h		;5ebc
	ld (0d0a0h),hl		;5ebf   ; alto = 16
	ld hl,00007h		;5ec2
	ld (0d0a2h),hl		;5ec5   ; ancho = 7
	call pinta_pieza_lib		;5ec8   ; GOSUB pinta_pieza_lib   (a=11, hl=7, bc=2)
	ld hl,0d1bch		;5ecb   ; los rotulos: SNATCHO'S, las dos mitades de GAME OVER y MSX by P.Sudon
	ex de,hl			;5ece
	ld a,0f0h		;5ecf
	ld (de),a			;5ed1   ; POKE 0xD1BC (color), 240
	ld hl,0d098h		;5ed2   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;5ed5
	ld a,010h		;5ed6
	ld (de),a			;5ed8   ; POKE 0xD098 (pY), 16
	inc de			;5ed9
	ld a,002h		;5eda
	ld (de),a			;5edc   ; POKE 0xD099 (pX), 2
	ld hl,0dfeah		;5edd
	ld bc,00074h		;5ee0
	add hl,bc			;5ee3
	ld (0d09ah),hl		;5ee4   ; pDibujo = 0xE05E
	ld hl,00010h		;5ee7
	ld (0d0a0h),hl		;5eea   ; alto = 16
	ld hl,0001ch		;5eed
	ld (0d0a2h),hl		;5ef0   ; ancho = 28
	call pinta_pieza_lib		;5ef3   ; GOSUB pinta_pieza_lib   (a=2, hl=28, bc=116)
	ld hl,0d1bch		;5ef6   ; color: el color con el que se pinta
	ex de,hl			;5ef9
	ld a,071h		;5efa
	ld (de),a			;5efc   ; POKE 0xD1BC (color), 113
	ld hl,0d098h		;5efd   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;5f00
	ld a,020h		;5f01
	ld (de),a			;5f03   ; POKE 0xD098 (pY), 32
	inc de			;5f04
	ld a,002h		;5f05
	ld (de),a			;5f07   ; POKE 0xD099 (pX), 2
	ld hl,0dfeah		;5f08
	ld bc,00234h		;5f0b
	add hl,bc			;5f0e
	ld (0d09ah),hl		;5f0f   ; pDibujo = 0xE21E
	ld hl,00010h		;5f12
	ld (0d0a0h),hl		;5f15   ; alto = 16
	ld hl,0001ch		;5f18
	ld (0d0a2h),hl		;5f1b   ; ancho = 28
	call pinta_pieza_lib		;5f1e   ; GOSUB pinta_pieza_lib   (a=2, hl=28, bc=564)
	ld hl,0d1bch		;5f21   ; color: el color con el que se pinta
	ex de,hl			;5f24
	ld a,081h		;5f25
	ld (de),a			;5f27   ; POKE 0xD1BC (color), 129
	ld hl,0d098h		;5f28   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;5f2b
	ld a,038h		;5f2c
	ld (de),a			;5f2e   ; POKE 0xD098 (pY), 56
	inc de			;5f2f
	ld a,00ah		;5f30
	ld (de),a			;5f32   ; POKE 0xD099 (pX), 10
	ld hl,0dfeah		;5f33
	ld bc,003f6h		;5f36
	add hl,bc			;5f39
	ld (0d09ah),hl		;5f3a   ; pDibujo = 0xE3E0
	ld hl,00010h		;5f3d
	ld (0d0a0h),hl		;5f40   ; alto = 16
	ld hl,0000ch		;5f43
	ld (0d0a2h),hl		;5f46   ; ancho = 12
	call pinta_pieza_lib		;5f49   ; GOSUB pinta_pieza_lib   (a=10, hl=12, bc=1014)
menu_tecla:
	ld hl,0d1bch		;5f4c   ; color: el color con el que se pinta
	ex de,hl			;5f4f
	ld a,081h		;5f50
	ld (de),a			;5f52   ; POKE 0xD1BC (color), 129
	ld hl,0af47h		;5f53   ; filaMarca: la fila de la flecha del menu
	ld a,(hl)			;5f56
	ld e,a			;5f57
	ld a,00bh		;5f58
	ld d,a			;5f5a
	ld (04102h),de		;5f5b   ; LOCATE columna 11, fila filaMarca
	call v_print		;5f5f   ; PRINT "$"

; ----------------------------------------------------------------------
; DATOS texto_5f62: El texto, hasta el 0: "$"
;   0x5f62..0x5f64  (2 bytes)
DATA_texto_5f62:
	defb 024h,000h	; 5f62

; ======================================================================
; CODIGO 0x5f64..0x5fd1  (109 bytes)
; ======================================================================


	ld a,001h		;5f64
	call v_inkey		;5f66
	or a			;5f69
	jp nz,menu_joystick		;5f6a   ; IF INKEY(1) <> 0 GOTO menu_joystick
	call borra_flecha		;5f6d   ; GOSUB borra_flecha
	ld hl,00000h		;5f70
	ld (0d0b2h),hl		;5f73   ; N = 0
	call elige_teclas		;5f76   ; GOSUB elige_teclas
	ld hl,0af47h		;5f79   ; filaMarca: la fila de la flecha del menu
	ex de,hl			;5f7c
	ld a,00ah		;5f7d
	ld (de),a			;5f7f   ; POKE 0xAF47 (filaMarca), 10
menu_joystick:
	ld a,002h		;5f80
	call v_inkey		;5f82
	or a			;5f85
	jp nz,menu_jugar		;5f86   ; IF INKEY(2) <> 0 GOTO menu_jugar
	ld hl,0abe5h		;5f89   ; los numeros de la palanca y el boton del mando 1
	ex de,hl			;5f8c
	ld a,04dh		;5f8d
	ld (de),a			;5f8f   ; POKE 0xABE5 (teclaArriba), 77
	inc de			;5f90
	ld a,04eh		;5f91
	ld (de),a			;5f93   ; POKE 0xABE6 (teclaAbajo), 78
	inc de			;5f94
	ld a,04ch		;5f95
	ld (de),a			;5f97   ; POKE 0xABE7 (teclaIzquierda), 76
	inc de			;5f98
	ld a,04fh		;5f99
	ld (de),a			;5f9b   ; POKE 0xABE8 (teclaDerecha), 79
	inc de			;5f9c
	ld a,048h		;5f9d
	ld (de),a			;5f9f   ; POKE 0xABE9 (teclaDisparo), 72
	call borra_flecha		;5fa0   ; GOSUB borra_flecha
	ld hl,00005h		;5fa3   ; con el mando solo se eligen granada, pausa y abortar
	ld (0d0b2h),hl		;5fa6   ; N = 5
	call elige_teclas		;5fa9   ; GOSUB elige_teclas
	ld hl,0af47h		;5fac   ; filaMarca: la fila de la flecha del menu
	ex de,hl			;5faf
	ld a,00ch		;5fb0
	ld (de),a			;5fb2   ; POKE 0xAF47 (filaMarca), 12
menu_jugar:
	ld a,003h		;5fb3
	call v_inkey		;5fb5
	or a			;5fb8
	jp nz,menu_jugar_1		;5fb9   ; IF INKEY(3) <> 0 GOTO menu_jugar_1
	jp partida_nueva		;5fbc   ; GOTO partida_nueva
menu_jugar_1:
	jp menu_tecla		;5fbf   ; GOTO menu_tecla
borra_flecha:
	ld hl,0af47h		;5fc2   ; filaMarca: la fila de la flecha del menu
	ld a,(hl)			;5fc5
	ld e,a			;5fc6
	ld a,00bh		;5fc7
	ld d,a			;5fc9
	ld (04102h),de		;5fca   ; LOCATE columna 11, fila filaMarca
	call v_print		;5fce   ; PRINT " "

; ----------------------------------------------------------------------
; DATOS texto_5fd1: El texto, hasta el 0: 1 espacios
;   0x5fd1..0x5fd3  (2 bytes)
DATA_texto_5fd1:
	defb 020h,000h	; 5fd1

; ======================================================================
; CODIGO 0x5fd3..0x602e  (91 bytes)
; ======================================================================


	ret			;5fd3   ; RETURN

; ----------------------------------------------------------------------
; Pide las ocho teclas (desde la N) con sus nombres, de siete letras
; ----------------------------------------------------------------------
elige_teclas:
	ld hl,0d1bch		;5fd4   ; color: el color con el que se pinta
	ex de,hl			;5fd7
	ld a,0a1h		;5fd8
	ld (de),a			;5fda   ; POKE 0xD1BC (color), 161
	ld hl,(0d0b2h)		;5fdb   ; N: la variable N
	ld (0d0b2h),hl		;5fde   ; N = N
	ld hl,00007h		;5fe1
	inc hl			;5fe4
	ld (0d0e6h),hl		;5fe5   ; finN = 8
elige_una_tecla:
	ld hl,00000h		;5fe8
	ld (0d0b0h),hl		;5feb   ; M = 0
	ld hl,00006h		;5fee
	inc hl			;5ff1
	ld (0d0e4h),hl		;5ff2   ; finM = 7
elige_letra:
	ld hl,(0d0b2h)		;5ff5   ; N: la variable N
	ld bc,00007h		;5ff8
	call v_multiplica		;5ffb
	ld bc,0abadh		;5ffe
	add hl,bc			;6001
	ld bc,(0d0b0h)		;6002   ; M: la variable M
	add hl,bc			;6006
	ld a,(hl)			;6007
	ld (0d098h),a		;6008   ; pY = PEEK(N * 7 + 0xABAD + M)
	ld a,012h		;600b
	ld e,a			;600d
	ld a,00ch		;600e
	ld hl,0d0b0h		;6010   ; M: la variable M
	ld c,(hl)			;6013
	add a,c			;6014
	ld d,a			;6015
	ld (04102h),de		;6016   ; LOCATE columna 12 + M, fila 18
	ld a,(0d098h)		;601a   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	rst 18h			;601d   ; PRINT CHR$(pY)
	ld hl,(0d0b2h)		;601e   ; IZQUIERDA tiene nueve letras: las dos ultimas van aparte
	ex de,hl			;6021
	ld hl,00002h		;6022
	xor a			;6025
	sbc hl,de		;6026
	jp nz,elige_letra_1		;6028   ; IF N <> 2 GOTO elige_letra_1
	call v_print		;602b   ; PRINT "DA"

; ----------------------------------------------------------------------
; DATOS texto_602e: El texto, hasta el 0: "DA"
;   0x602e..0x6031  (3 bytes)
DATA_texto_602e:
	defb 044h,041h,000h	; 602e

; ======================================================================
; CODIGO 0x6031..0x6034  (3 bytes)
; ======================================================================


elige_letra_1:
	call v_print		;6031   ; PRINT "  "

; ----------------------------------------------------------------------
; DATOS texto_6034: El texto, hasta el 0: 2 espacios
;   0x6034..0x6037  (3 bytes)
DATA_texto_6034:
	defb 020h,020h,000h	; 6034

; ======================================================================
; CODIGO 0x6037..0x608d  (86 bytes)
; ======================================================================


	ld hl,(0d0b0h)		;6037   ; M: la variable M
	inc hl			;603a
	ld (0d0b0h),hl		;603b   ; M = M + 1
	ld de,(0d0e4h)		;603e   ; finM: el de M
	xor a			;6042
	sbc hl,de		;6043
	jp c,elige_letra		;6045   ; IF M < finM GOTO elige_letra
	ld a,000h		;6048
	call v_pausa		;604a   ; PAUSE 0
	ld hl,0abe5h		;604d   ; la primera tecla que se pulse, sin mirar si esta repetida
	ld bc,(0d0b2h)		;6050   ; N: la variable N
	add hl,bc			;6054
	ex de,hl			;6055
	ld hl,0410fh		;6056   ; teclaPulsada: el numero de la ultima tecla
	ld a,(hl)			;6059
	ld (de),a			;605a   ; POKE &teclaArriba + N, teclaPulsada
	ld hl,00000h		;605b
	ld (0d098h),hl		;605e   ; pY = 0
	ld hl,0cf6bh		;6061
	ld (0d09ah),hl		;6064   ; pDibujo = 0xCF6B
	ld a,001h		;6067
	ld (0da17h),a		;6069   ; ritmo = 1
	call suena_a_ritmo		;606c   ; GOSUB suena_a_ritmo
	ld hl,(0d0b2h)		;606f   ; N: la variable N
	inc hl			;6072
	ld (0d0b2h),hl		;6073   ; N = N + 1
	ld de,(0d0e6h)		;6076   ; finN: el de N
	xor a			;607a
	sbc hl,de		;607b
	jp c,elige_una_tecla		;607d   ; IF N < finN GOTO elige_una_tecla
	ld a,012h		;6080
	ld e,a			;6082
	ld a,00ah		;6083
	ld d,a			;6085
	ld (04102h),de		;6086   ; LOCATE columna 10, fila 18
	call v_print		;608a   ; PRINT "             "

; ----------------------------------------------------------------------
; DATOS texto_608d: El texto, hasta el 0: 13 espacios
;   0x608d..0x609b  (14 bytes)
DATA_texto_608d:
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,000h	; 608d               .

; ======================================================================
; CODIGO 0x609b..0x60c1  (38 bytes)
; ======================================================================


	ret			;609b   ; RETURN
pinta_granadas:
	ld hl,0d1bch		;609c   ; color: el color con el que se pinta
	ex de,hl			;609f
	ld a,081h		;60a0
	ld (de),a			;60a2   ; POKE 0xD1BC (color), 129
	ld hl,0d1b1h		;60a3   ; cerosDelante: 0, los numeros sin ceros delante; 1, con ellos
	ex de,hl			;60a6
	ld a,000h		;60a7
	ld (de),a			;60a9   ; POKE 0xD1B1 (cerosDelante), 0
	ld a,(0d9bfh)		;60aa   ; granadas: las que quedan
	ld e,a			;60ad
	ld a,009h		;60ae
	cp e			;60b0
	jp c,pinta_granadas_1		;60b1   ; IF granadas > 9 GOTO pinta_granadas_1
	ld a,013h		;60b4
	ld e,a			;60b6
	ld a,010h		;60b7
	ld d,a			;60b9
	ld (04102h),de		;60ba   ; LOCATE columna 16, fila 19
	call v_print		;60be   ; PRINT "0"

; ----------------------------------------------------------------------
; DATOS texto_60c1: El texto, hasta el 0: "0"
;   0x60c1..0x60c3  (2 bytes)
DATA_texto_60c1:
	defb 030h,000h	; 60c1

; ======================================================================
; CODIGO 0x60c3..0x60f6  (51 bytes)
; ======================================================================


	ld a,(0d9bfh)		;60c3   ; granadas: las que quedan
	call v_print_byte		;60c6   ; PRINT granadas
	ret			;60c9   ; RETURN
pinta_granadas_1:
	ld a,013h		;60ca
	ld e,a			;60cc
	ld a,010h		;60cd
	ld d,a			;60cf
	ld (04102h),de		;60d0   ; LOCATE columna 16, fila 19
	ld a,(0d9bfh)		;60d4   ; granadas: las que quedan
	call v_print_byte		;60d7   ; PRINT granadas
	ret			;60da   ; RETURN
pinta_vidas:
	ld hl,0d1bch		;60db   ; color: el color con el que se pinta
	ex de,hl			;60de
	ld a,081h		;60df
	ld (de),a			;60e1   ; POKE 0xD1BC (color), 129
	ld hl,0d1b1h		;60e2   ; cerosDelante: 0, los numeros sin ceros delante; 1, con ellos
	ex de,hl			;60e5
	ld a,000h		;60e6
	ld (de),a			;60e8   ; POKE 0xD1B1 (cerosDelante), 0
	ld a,013h		;60e9
	ld e,a			;60eb
	ld a,003h		;60ec
	ld d,a			;60ee
	ld (04102h),de		;60ef   ; LOCATE columna 3, fila 19
	call v_print		;60f3   ; PRINT "0"

; ----------------------------------------------------------------------
; DATOS texto_60f6: El texto, hasta el 0: "0"
;   0x60f6..0x60f8  (2 bytes)
DATA_texto_60f6:
	defb 030h,000h	; 60f6

; ======================================================================
; CODIGO 0x60f8..0x6e2c  (3380 bytes)
; ======================================================================


	ld a,(0d9bbh)		;60f8   ; vidas: las que quedan
	ld c,001h		;60fb
	sub c			;60fd
	call v_print_byte		;60fe   ; PRINT vidas - 1
	ret			;6101   ; RETURN

; ----------------------------------------------------------------------
; 224 caracteres del marcador (0xCC7E) y, detras, el atributo de cada uno, que se pasa a color del MSX con la tabla de 0xB074
; ----------------------------------------------------------------------
pinta_marcador:
	ld hl,0cc7eh		;6102
	ld (0da87h),hl		;6105   ; pMarcador = 0xCC7E
	ld a,00fh		;6108
	ld e,a			;610a
	ld a,000h		;610b
	ld d,a			;610d
	ld (04102h),de		;610e   ; LOCATE columna 0, fila 15
	ld a,000h		;6112
	ld (0d09eh),a		;6114   ; pChoque = 0
	ld a,0dfh		;6117
	ld (0d0d2h),a		;6119   ; finD = 223
pinta_marcador_uno:
	ld hl,(0da87h)		;611c   ; pMarcador: por donde va el marcador
	ld bc,000e0h		;611f
	add hl,bc			;6122
	ld l,(hl)			;6123
	ld h,000h		;6124
	ld (0d0b2h),hl		;6126   ; N = PEEK(pMarcador + 224)
	ld hl,0d1bch		;6129   ; color: el color con el que se pinta
	ex de,hl			;612c
	ld hl,0b074h		;612d
	ld bc,(0d0b2h)		;6130   ; N: la variable N
	add hl,bc			;6134
	ld a,(hl)			;6135
	ld (de),a			;6136   ; POKE 0xD1BC (color), PEEK(0xB074 + N)
	ld hl,(0da87h)		;6137   ; pMarcador: por donde va el marcador
	ld a,(hl)			;613a
	rst 18h			;613b   ; PRINT CHR$(PEEK(pMarcador))
	ld hl,(0da87h)		;613c   ; pMarcador: por donde va el marcador
	ld bc,00001h		;613f
	add hl,bc			;6142
	ld (0da87h),hl		;6143   ; pMarcador = pMarcador + 1
	ld hl,0d09eh		;6146   ; pChoque: la ficha de lo que ha tocado
	inc (hl)			;6149   ; pChoque = pChoque + 1
	ld a,(0d0d2h)		;614a   ; finD: hasta donde llega el FOR de D
	cp (hl)			;614d
	jp nc,pinta_marcador_uno		;614e   ; IF finD >= pChoque GOTO pinta_marcador_uno
	ret			;6151   ; RETURN

; ----------------------------------------------------------------------
; Los enemigos de la pantalla que se deja se guardan. Si se vuelve a ella nada mas salir, siguen donde estaban
; ----------------------------------------------------------------------
cambia_enemigos:
	ld a,(0d9e5h)		;6152   ; pantallaPenultima: la de hace dos
	ld e,a			;6155
	ld a,(0d9b9h)		;6156   ; pantalla: el numero de pantalla
	cp e			;6159
	jp nz,cambia_enemigos_limpia		;615a   ; IF pantalla <> pantallaPenultima GOTO cambia_enemigos_limpia
	ld hl,0ae53h		;615d   ; enemigos: cuatro fichas de doce bytes
	ld (0d0b2h),hl		;6160   ; N = &enemigos
	ld hl,0ae53h		;6163   ; enemigos: cuatro fichas de doce bytes
	ld bc,0002fh		;6166
	add hl,bc			;6169
	inc hl			;616a
	ld (0d0e6h),hl		;616b   ; finN = &finEnemigos
cambia_enemigos_uno:
	ld hl,(0d0b2h)		;616e   ; N: la variable N
	ld a,(hl)			;6171
	ld (0d098h),a		;6172   ; pY = PEEK(N)
	ld hl,(0d0b2h)		;6175   ; N: la variable N
	ex de,hl			;6178
	ld hl,(0d0b2h)		;6179   ; N: la variable N
	ld bc,00032h		;617c
	xor a			;617f
	sbc hl,bc		;6180
	ld a,(hl)			;6182
	ld (de),a			;6183   ; POKE N, PEEK(N - 50)
	ld hl,(0d0b2h)		;6184   ; N: la variable N
	ld bc,00032h		;6187
	xor a			;618a
	sbc hl,bc		;618b
	ex de,hl			;618d
	ld a,(0d098h)		;618e   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ld (de),a			;6191   ; POKE N - 50, pY
	ld hl,(0d0b2h)		;6192   ; N: la variable N
	inc hl			;6195
	ld (0d0b2h),hl		;6196   ; N = N + 1
	ld de,(0d0e6h)		;6199   ; finN: el de N
	xor a			;619d
	sbc hl,de		;619e
	jp c,cambia_enemigos_uno		;61a0   ; IF N < finN GOTO cambia_enemigos_uno
	ret			;61a3   ; RETURN
cambia_enemigos_limpia:
	ld hl,0ae21h		;61a4   ; enemigosDeAntes: los enemigos de la pantalla que se deja
	ex de,hl			;61a7
	ld hl,0ae53h		;61a8   ; enemigos: cuatro fichas de doce bytes
	ld bc,00032h		;61ab
	ldir		;61ae   ; MUEVE 50 bytes de &enemigos a &enemigosDeAntes
	ld hl,0ae53h		;61b0   ; enemigos: cuatro fichas de doce bytes
	ld bc,00032h		;61b3
	call v_llena		;61b6   ; FILL desde &enemigos, 50 bytes
	ld a,001h		;61b9   ; y se tira ya el dado de los que salen
	ld (0da55h),a		;61bb   ; alEntrar = 1
	call saca_enemigos		;61be   ; GOSUB saca_enemigos
	ld a,000h		;61c1
	ld (0da55h),a		;61c3   ; alEntrar = 0
	ret			;61c6   ; RETURN

; ----------------------------------------------------------------------
; Borra una linea de la barra por cada golpe: 32 lineas en total. En la ultima, muere
; ----------------------------------------------------------------------
baja_energia:
	ld hl,(0da1bh)		;61c7   ; pBarra: por donde va la barra de energia
	ld a,(hl)			;61ca
	inc hl			;61cb
	ld h,(hl)			;61cc
	ld l,a			;61cd
	ld (0d09ah),hl		;61ce   ; pDibujo = DEEK(pBarra)
	ld hl,00000h		;61d1
	ld (0d098h),hl		;61d4   ; pY = 0
	call vpoke		;61d7   ; GOSUB vpoke   (a=PEEK(pBarra), hl=0)
	ld hl,(0da1bh)		;61da   ; pBarra: por donde va la barra de energia
	ld bc,00002h		;61dd
	add hl,bc			;61e0
	ld (0da1bh),hl		;61e1   ; pBarra = pBarra + 2
	ld a,(0d9ffh)		;61e4   ; golpes: los rombos de energia por quitar
	ld c,001h		;61e7
	sub c			;61e9
	ld (0d9ffh),a		;61ea   ; golpes = golpes - 1
	ld hl,(0da1bh)		;61ed   ; pBarra: por donde va la barra de energia
	ex de,hl			;61f0
	ld hl,0b0f4h		;61f1
	ld bc,00040h		;61f4
	add hl,bc			;61f7
	xor a			;61f8
	sbc hl,de		;61f9
	jp nz,baja_energia_1		;61fb   ; IF pBarra <> 0xB134 GOTO baja_energia_1
	call muere		;61fe   ; GOSUB muere
baja_energia_1:
	ret			;6201   ; RETURN
muere:
	ld a,001h		;6202
	ld (0d9c7h),a		;6204   ; muriendo = 1
	ld a,(0d9bbh)		;6207   ; vidas: las que quedan
	ld c,001h		;620a
	sub c			;620c
	ld (0d9bbh),a		;620d   ; vidas = vidas - 1
	ret			;6210   ; RETURN
golpe_doble:
	ld a,(0d9cbh)		;6211   ; con el escudo no pasa nada
	or a			;6214
	jp nz,golpe		;6215   ; IF escudo <> 0 GOTO golpe
	ld a,(0d9ffh)		;6218   ; golpes: los rombos de energia por quitar
	ld c,001h		;621b
	add a,c			;621d
	ld (0d9ffh),a		;621e   ; golpes = golpes + 1
golpe:
	ld a,(0d9cbh)		;6221   ; escudo: el dibujo del escudo; 0, sin el
	or a			;6224
	jp nz,golpe_1		;6225   ; IF escudo <> 0 GOTO golpe_1
	ld a,(0d9ffh)		;6228   ; golpes: los rombos de energia por quitar
	ld c,001h		;622b
	add a,c			;622d
	ld (0d9ffh),a		;622e   ; golpes = golpes + 1
golpe_1:
	ret			;6231   ; RETURN
muriendose:
	ld a,003h		;6232
	ld (0da21h),a		;6234   ; claseExplosion = 3
	ld a,(0d9c7h)		;6237   ; muriendo: cuadros desde que ha muerto; 0, vivo
	ld c,001h		;623a
	add a,c			;623c
	ld (0d9c7h),a		;623d   ; muriendo = muriendo + 1
	ld a,(0d9c7h)		;6240   ; muriendo: cuadros desde que ha muerto; 0, vivo
	ld e,a			;6243
	ld a,013h		;6244
	cp e			;6246
	jp nc,muriendose_1		;6247   ; IF muriendo <= 19 GOTO muriendose_1
	jp muriendose_2		;624a   ; GOTO muriendose_2; de la vuelta 2 a la 19, explosiones encima de el
muriendose_1:
	ld a,00fh		;624d
	ld (0da89h),a		;624f   ; repartoY = 15
	ld a,028h		;6252
	ld (0da8bh),a		;6254   ; repartoX = 40
	ld a,(0d9c7h)		;6257   ; muriendo: cuadros desde que ha muerto; 0, vivo
	ld c,003h		;625a
	call v_divide_byte		;625c
	ld (0da15h),a		;625f   ; cuantasExplosiones = muriendo / 3
	ld hl,0d098h		;6262   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;6265
	ld a,(0d0c8h)		;6266   ; Y: la Y del protagonista
	ld (de),a			;6269   ; POKE 0xD098 (pY), Y
	inc de			;626a
	ld a,(0d0c6h)		;626b   ; X: la X del protagonista
	ld (de),a			;626e   ; POKE 0xD099 (pX), X
	call explosiones_repartidas		;626f   ; GOSUB explosiones_repartidas
	jp mira_salto		;6272   ; GOTO mira_salto
muriendose_2:
	ld a,(0d9c7h)		;6275   ; muriendo: cuadros desde que ha muerto; 0, vivo
	ld e,a			;6278
	ld a,031h		;6279
	cp e			;627b
	jp nz,muriendose_3		;627c   ; IF muriendo <> 49 GOTO muriendose_3
	jp nueva_vida		;627f   ; GOTO nueva_vida; a la 49, otra vida
muriendose_3:
	ld a,(0d9c7h)		;6282   ; muriendo: cuadros desde que ha muerto; 0, vivo
	ld e,a			;6285
	ld a,014h		;6286
	cp e			;6288
	jp nz,muriendose_4		;6289   ; IF muriendo <> 20 GOTO muriendose_4
	ld a,(0d0c8h)		;628c   ; Y: la Y del protagonista
	ld (0da8dh),a		;628f   ; restoY = Y
	ld a,(0d0c6h)		;6292   ; X: la X del protagonista
	ld (0da8fh),a		;6295   ; restoX = X
	ld a,08ch		;6298
	ld (0d0c8h),a		;629a   ; Y = 140
muriendose_4:
	ld a,(0d9c7h)		;629d   ; muriendo: cuadros desde que ha muerto; 0, vivo
	ld e,a			;62a0
	ld a,02ah		;62a1
	cp e			;62a3
	jp nc,sube_lo_que_queda		;62a4   ; IF muriendo <= 42 GOTO sube_lo_que_queda
	jp mira_salto		;62a7   ; GOTO mira_salto

; ----------------------------------------------------------------------
; Y de la 20 a la 41, tres explosiones por vuelta por el camino de 0xB578
; ----------------------------------------------------------------------
sube_lo_que_queda:
	ld hl,(0d9c7h)		;62aa   ; muriendo: cuadros desde que ha muerto; 0, vivo
	ld bc,00002h		;62ad
	call v_multiplica		;62b0
	ld bc,0b550h		;62b3
	add hl,bc			;62b6
	ld (0da91h),hl		;62b7   ; pResto = muriendo * 2 + 0xB550
	ld hl,(0da91h)		;62ba   ; pResto: su camino
	ld a,(hl)			;62bd
	ld hl,0da8dh		;62be   ; restoY: la Y de lo que queda del protagonista al morir
	ld c,(hl)			;62c1
	add a,c			;62c2
	ld (0da8dh),a		;62c3   ; restoY = PEEK(pResto) + restoY
	ld hl,(0da91h)		;62c6   ; pResto: su camino
	ld bc,00001h		;62c9
	add hl,bc			;62cc
	ld a,(hl)			;62cd
	ld hl,0da8fh		;62ce   ; restoX: su X
	ld c,(hl)			;62d1
	add a,c			;62d2
	ld (0da8fh),a		;62d3   ; restoX = PEEK(pResto + 1) + restoX
	ld hl,0d098h		;62d6   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;62d9
	ld a,(0da8dh)		;62da   ; restoY: la Y de lo que queda del protagonista al morir
	ld (de),a			;62dd   ; POKE 0xD098 (pY), restoY
	inc de			;62de
	ld a,(0da8fh)		;62df   ; restoX: su X
	ld (de),a			;62e2   ; POKE 0xD099 (pX), restoX
	ld a,003h		;62e3
	ld (0da15h),a		;62e5   ; cuantasExplosiones = 3
	call explosiones_juntas		;62e8   ; GOSUB explosiones_juntas
	jp mira_salto		;62eb   ; GOTO mira_salto

; ----------------------------------------------------------------------
; ===== LOS TRES ROBOTS DEL FINAL ===== Saltan, disparan apuntando y aguantan veinte disparos cada uno
; ----------------------------------------------------------------------
mueve_robot:
	ld hl,(0d0ach)		;62ee   ; K: la variable K de un FOR
	ld bc,00008h		;62f1
	add hl,bc			;62f4
	ld l,(hl)			;62f5
	ld h,000h		;62f6
	ld (0da73h),hl		;62f8   ; auxiliar = PEEK(K + 8)
	ld a,(0da6fh)		;62fb   ; tirosMovidos: los tiros ya se han movido en este cuadro
	or a			;62fe
	jp nz,mueve_robot_1		;62ff   ; IF tirosMovidos <> 0 GOTO mueve_robot_1
	call mueve_tiros		;6302   ; GOSUB mueve_tiros
	ld a,001h		;6305
	ld (0da6fh),a		;6307   ; tirosMovidos = 1
mueve_robot_1:
	ld hl,0d1bch		;630a   ; color: el color con el que se pinta
	ex de,hl			;630d
	ld a,005h		;630e
	ld (de),a			;6310   ; POKE 0xD1BC (color), 5
	ld hl,(0da75h)		;6311   ; pasoEnemigo: su paso
	ld bc,00002h		;6314
	call v_divide		;6317
	ld bc,00182h		;631a
	call v_multiplica		;631d
	ld bc,0906ah		;6320
	add hl,bc			;6323
	ld bc,00f6eh		;6324
	add hl,bc			;6327
	ld (0da79h),hl		;6328   ; pEnemigo = (pasoEnemigo / 2) * 386 + 0x906A + 3950
	ld a,(0da71h)		;632b   ; estado: el estado del enemigo
	or a			;632e
	jp nz,mueve_robot_2		;632f   ; IF estado <> 0 GOTO mueve_robot_2
	ld a,(0da75h)		;6332   ; pasoEnemigo: su paso
	ld c,001h		;6335
	add a,c			;6337
	ld (0da75h),a		;6338   ; pasoEnemigo = pasoEnemigo + 1
	ld a,(0da75h)		;633b   ; pasoEnemigo: su paso
	ld e,a			;633e
	ld a,006h		;633f
	cp e			;6341
	jp nz,mueve_robot_2		;6342   ; IF pasoEnemigo <> 6 GOTO mueve_robot_2
	ld a,000h		;6345
	ld (0da75h),a		;6347   ; pasoEnemigo = 0
mueve_robot_2:
	ld hl,(0d0ach)		;634a   ; K: la variable K de un FOR
	ld bc,00001h		;634d
	add hl,bc			;6350
	ld (0da5fh),hl		;6351   ; pTirador = K + 1
	call un_byte_al_azar		;6354   ; GOSUB un_byte_al_azar
	ld a,(0da33h)		;6357   ; azar: un byte al azar
	ld e,a			;635a
	ld a,050h		;635b
	cp e			;635d
	jp c,mueve_robot_3		;635e   ; IF azar > 80 GOTO mueve_robot_3
	call dispara_apuntando		;6361   ; GOSUB dispara_apuntando
mueve_robot_3:
	ld a,(0da71h)		;6364   ; estado: el estado del enemigo
	ld e,a			;6367
	ld a,001h		;6368
	cp e			;636a
	jp nz,mueve_robot_4		;636b   ; IF estado <> 1 GOTO mueve_robot_4
	ld hl,0ab85h		;636e
	ld bc,(0da73h)		;6371   ; auxiliar: lo que cada clase guarda para si
	add hl,bc			;6375
	ld a,(hl)			;6376
	ld hl,0da57h		;6377   ; enemigoY: su Y
	ld c,(hl)			;637a
	add a,c			;637b
	ld (0da57h),a		;637c   ; enemigoY = PEEK(0xAB85 + auxiliar) + enemigoY
	ld a,(0da73h)		;637f   ; auxiliar: lo que cada clase guarda para si
	ld c,001h		;6382
	add a,c			;6384
	ld (0da73h),a		;6385   ; auxiliar = auxiliar + 1
	call robot_salta		;6388   ; GOSUB robot_salta
mueve_robot_4:
	ld a,(0da71h)		;638b   ; estado: el estado del enemigo
	or a			;638e
	jp nz,mueve_robot_5		;638f   ; IF estado <> 0 GOTO mueve_robot_5
	ld a,(0da59h)		;6392   ; enemigoX: su X
	ld e,a			;6395
	ld a,(0da33h)		;6396   ; azar: un byte al azar
	ld c,016h		;6399
	call v_divide_byte		;639b
	ld hl,0d0c6h		;639e   ; X: la X del protagonista
	ld c,(hl)			;63a1
	add a,c			;63a2
	cp e			;63a3
	jp c,mueve_robot_5		;63a4   ; IF azar / 22 + X < enemigoX GOTO mueve_robot_5
	ld a,001h		;63a7
	ld (0da71h),a		;63a9   ; estado = 1
	ld a,005h		;63ac
	ld (0da75h),a		;63ae   ; pasoEnemigo = 5
mueve_robot_5:
	ld a,(0da59h)		;63b1   ; enemigoX: su X
	ld e,a			;63b4
	ld a,028h		;63b5
	cp e			;63b7
	jp nc,mueve_robot_6		;63b8   ; IF enemigoX <= 40 GOTO mueve_robot_6
	ld a,(0da73h)		;63bb   ; auxiliar: lo que cada clase guarda para si
	ld e,a			;63be
	ld a,004h		;63bf
	cp e			;63c1
	jp nz,mueve_robot_6		;63c2   ; IF auxiliar <> 4 GOTO mueve_robot_6
	ld a,001h		;63c5
	ld (0da71h),a		;63c7   ; estado = 1
mueve_robot_6:
	ld hl,(0d0ach)		;63ca   ; K: la variable K de un FOR
	ld bc,00008h		;63cd
	add hl,bc			;63d0
	ex de,hl			;63d1
	ld a,(0da73h)		;63d2   ; auxiliar: lo que cada clase guarda para si
	ld (de),a			;63d5   ; POKE K + 8, auxiliar
	ret			;63d6   ; RETURN
robot_salta:
	ld a,(0da73h)		;63d7   ; auxiliar: lo que cada clase guarda para si
	ld e,a			;63da
	ld a,004h		;63db
	cp e			;63dd
	jp nz,robot_salta_1		;63de   ; IF auxiliar <> 4 GOTO robot_salta_1
	ld a,002h		;63e1
	ld (0da71h),a		;63e3   ; estado = 2
	ld a,006h		;63e6
	ld (0da75h),a		;63e8   ; pasoEnemigo = 6
	ld a,002h		;63eb
	ld (0da5bh),a		;63ed   ; enemigoDX = 2
robot_salta_1:
	ld a,(0da73h)		;63f0   ; auxiliar: lo que cada clase guarda para si
	ld e,a			;63f3
	ld a,009h		;63f4
	cp e			;63f6
	jp nz,robot_salta_2		;63f7   ; IF auxiliar <> 9 GOTO robot_salta_2
	ld a,000h		;63fa
	ld (0da71h),a		;63fc   ; estado = 0
	ld a,000h		;63ff
	ld (0da73h),a		;6401   ; auxiliar = 0
	ld a,0ffh		;6404
	ld (0da5bh),a		;6406   ; enemigoDX = 255
	ld a,000h		;6409
	ld (0da75h),a		;640b   ; pasoEnemigo = 0
robot_salta_2:
	ret			;640e   ; RETURN
robot_tocado:
	ld hl,(0d09eh)		;640f   ; pChoque: la ficha de lo que ha tocado
	ld bc,0000ah		;6412
	add hl,bc			;6415
	ex de,hl			;6416
	ld hl,(0d09eh)		;6417   ; pChoque: la ficha de lo que ha tocado
	ld bc,0000ah		;641a
	add hl,bc			;641d
	ld a,(hl)			;641e
	ld c,001h		;641f
	add a,c			;6421
	ld (de),a			;6422   ; POKE pChoque + 10, PEEK(pChoque + 10) + 1
	ld hl,(0d09eh)		;6423   ; pChoque: la ficha de lo que ha tocado
	ld bc,0000ah		;6426
	add hl,bc			;6429
	ld a,(hl)			;642a
	ld e,a			;642b
	ld a,014h		;642c
	cp e			;642e
	jp nz,robot_tocado_1		;642f   ; IF PEEK(pChoque + 10) <> 20 GOTO robot_tocado_1
	ld hl,(0d9c3h)		;6432   ; 750, que se ven como 7500 puntos
	ld bc,002eeh		;6435
	add hl,bc			;6438
	ld (0d9c3h),hl		;6439   ; puntos = puntos + 750
	ld a,(0d9c1h)		;643c   ; robots: los del final que siguen vivos
	ld c,001h		;643f
	sub c			;6441
	ld (0d9c1h),a		;6442   ; robots = robots - 1
	ld hl,(0d09eh)		;6445   ; pChoque: la ficha de lo que ha tocado
	ex de,hl			;6448
	ld a,000h		;6449
	ld (de),a			;644b   ; POKE pChoque, 0
	ld hl,0d098h		;644c   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;644f
	ld hl,(0d09eh)		;6450   ; pChoque: la ficha de lo que ha tocado
	ld bc,00001h		;6453
	add hl,bc			;6456
	ld a,(hl)			;6457
	inc hl			;6458
	ld h,(hl)			;6459
	ld l,a			;645a
	call v_doke		;645b   ; DOKE &pY, DEEK(pChoque + 1)
	ld a,003h		;645e
	ld (0da21h),a		;6460   ; claseExplosion = 3
	ld a,00ah		;6463
	ld (0da15h),a		;6465   ; cuantasExplosiones = 10
	ld a,007h		;6468
	ld (0da89h),a		;646a   ; repartoY = 7
	call explosiones_repartidas		;646d   ; GOSUB explosiones_repartidas
	ld a,(0d9c1h)		;6470   ; robots: los del final que siguen vivos
	or a			;6473
	jp nz,robot_tocado_1		;6474   ; IF robots <> 0 GOTO robot_tocado_1
	ld hl,(0da29h)		;6477   ; el ultimo: quita la pared de la derecha
	ex de,hl			;647a
	ld a,000h		;647b
	ld (de),a			;647d   ; POKE pChoques, 0
robot_tocado_1:
	ret			;647e   ; RETURN

; ----------------------------------------------------------------------
; ===== LA BESTIA DE LA PANTALLA 10 ===== Salta de un lado a otro, hace temblar la pantalla al caer y aguanta cuarenta disparos
; ----------------------------------------------------------------------
mueve_bestia:
	ld a,(0d9c9h)		;647f   ; pasoBestia: por donde va la bestia; 0, no hay
	or a			;6482
	jp nz,mueve_bestia_1		;6483   ; IF pasoBestia <> 0 GOTO mueve_bestia_1
	ret			;6486   ; RETURN
mueve_bestia_1:
	ld a,000h		;6487
	ld (0da85h),a		;6489   ; tiembla = 0
	ld a,(0da65h)		;648c   ; saltoBestia: por donde va su salto; desde 20, reventando
	ld e,a			;648f
	ld a,013h		;6490
	cp e			;6492
	jp nc,mueve_bestia_2		;6493   ; IF saltoBestia <= 19 GOTO mueve_bestia_2
	jp bestia_revienta		;6496   ; GOTO bestia_revienta
mueve_bestia_2:
	call canon_dispara		;6499   ; GOSUB canon_dispara
	ld a,(0da65h)		;649c   ; saltoBestia: por donde va su salto; desde 20, reventando
	or a			;649f
	jp z,mueve_bestia_3		;64a0   ; IF saltoBestia = 0 GOTO mueve_bestia_3
	ld hl,0ab85h		;64a3
	ld bc,(0da65h)		;64a6   ; saltoBestia: por donde va su salto; desde 20, reventando
	add hl,bc			;64aa
	ld bc,00001h		;64ab
	xor a			;64ae
	sbc hl,bc		;64af
	ld a,(hl)			;64b1
	ld hl,0da63h		;64b2   ; bestiaY: su Y
	ld c,(hl)			;64b5
	add a,c			;64b6
	ld (0da63h),a		;64b7   ; bestiaY = PEEK(0xAB85 + saltoBestia - 1) + bestiaY
	ld a,(0da61h)		;64ba   ; bestiaX: la X de la bestia
	ld hl,0da93h		;64bd   ; bestiaDX: hacia donde salta la bestia
	ld c,(hl)			;64c0
	sub c			;64c1
	ld (0da61h),a		;64c2   ; bestiaX = bestiaX - bestiaDX
	ld a,(0da65h)		;64c5   ; saltoBestia: por donde va su salto; desde 20, reventando
	ld c,001h		;64c8
	add a,c			;64ca
	ld (0da65h),a		;64cb   ; saltoBestia = saltoBestia + 1
	ld a,(0da65h)		;64ce   ; saltoBestia: por donde va su salto; desde 20, reventando
	ld e,a			;64d1
	ld a,00ah		;64d2
	cp e			;64d4
	jp nz,mueve_bestia_3		;64d5   ; IF saltoBestia <> 10 GOTO mueve_bestia_3
	ld a,000h		;64d8
	ld (0da65h),a		;64da   ; saltoBestia = 0
	ld a,001h		;64dd
	ld (0da85h),a		;64df   ; tiembla = 1
	ld hl,00001h		;64e2
	ld (0d098h),hl		;64e5   ; pY = 1
	ld hl,0cf6bh		;64e8
	ld bc,000c3h		;64eb
	add hl,bc			;64ee
	ld (0d09ah),hl		;64ef   ; pDibujo = 0xD02E
	ld a,005h		;64f2
	ld (0da17h),a		;64f4   ; ritmo = 5
	call suena_a_ritmo		;64f7   ; GOSUB suena_a_ritmo
mueve_bestia_3:
	call pinta_bestia		;64fa   ; GOSUB pinta_bestia
	ld a,(0d9c9h)		;64fd   ; pasoBestia: por donde va la bestia; 0, no hay
	ld c,001h		;6500
	add a,c			;6502
	ld (0d9c9h),a		;6503   ; pasoBestia = pasoBestia + 1
	ld a,(0d9c9h)		;6506   ; pasoBestia: por donde va la bestia; 0, no hay
	ld e,a			;6509
	ld a,008h		;650a
	cp e			;650c
	jp nz,mueve_bestia_4		;650d   ; IF pasoBestia <> 8 GOTO mueve_bestia_4
	ld a,001h		;6510
	ld (0d9c9h),a		;6512   ; pasoBestia = 1
mueve_bestia_4:
	call un_byte_al_azar		;6515   ; GOSUB un_byte_al_azar
	ld a,(0da33h)		;6518   ; azar: un byte al azar
	ld e,a			;651b
	ld a,028h		;651c
	cp e			;651e
	jp c,mueve_bestia_5		;651f   ; IF azar > 40 GOTO mueve_bestia_5
	ld a,(0da65h)		;6522   ; saltoBestia: por donde va su salto; desde 20, reventando
	or a			;6525
	jp nz,mueve_bestia_5		;6526   ; IF saltoBestia <> 0 GOTO mueve_bestia_5
	ld a,001h		;6529
	ld (0da65h),a		;652b   ; saltoBestia = 1
	call un_byte_al_azar		;652e   ; GOSUB un_byte_al_azar
	ld a,(0da33h)		;6531   ; azar: un byte al azar
	ld c,055h		;6534
	call v_divide_byte		;6536
	ld (0da93h),a		;6539   ; bestiaDX = azar / 85
	ld a,(0da61h)		;653c   ; bestiaX: la X de la bestia
	ld e,a			;653f
	ld a,023h		;6540
	cp e			;6542
	jp c,mueve_bestia_5		;6543   ; IF bestiaX > 35 GOTO mueve_bestia_5
	ld a,000h		;6546
	ld hl,0da93h		;6548   ; bestiaDX: hacia donde salta la bestia
	ld c,(hl)			;654b
	sub c			;654c
	ld (0da93h),a		;654d   ; bestiaDX = 0 - bestiaDX
mueve_bestia_5:
	ld hl,00038h		;6550
	ld (0d0a0h),hl		;6553   ; alto = 56
	ld hl,0000ch		;6556
	ld (0d0a2h),hl		;6559   ; ancho = 12
	call choca_protagonista		;655c   ; GOSUB choca_protagonista
	call te_toca		;655f   ; GOSUB te_toca
	ret			;6562   ; RETURN
bestia_tocada:
	ld a,(0da67h)		;6563   ; golpesBestia: los que lleva
	ld c,001h		;6566
	add a,c			;6568
	ld (0da67h),a		;6569   ; golpesBestia = golpesBestia + 1
	ld a,(0da67h)		;656c   ; golpesBestia: los que lleva
	ld e,a			;656f
	ld a,028h		;6570
	cp e			;6572
	jp nz,bestia_tocada_1		;6573   ; IF golpesBestia <> 40 GOTO bestia_tocada_1
	ld hl,(0d9c3h)		;6576   ; mil, que se ven como 10000 puntos
	ld bc,003e8h		;6579
	add hl,bc			;657c
	ld (0d9c3h),hl		;657d   ; puntos = puntos + 1000
	ld hl,(0da29h)		;6580   ; pChoques: donde sigue la tabla de choques
	ex de,hl			;6583
	ld a,0ffh		;6584
	ld (de),a			;6586   ; POKE pChoques, 255
	ld a,001h		;6587
	ld (0d9bdh),a		;6589   ; bestiaMuerta = 1
	ld a,014h		;658c
	ld (0da65h),a		;658e   ; saltoBestia = 20
	ld a,000h		;6591
	ld (0da85h),a		;6593   ; tiembla = 0
	jp enemigo_muere		;6596   ; GOTO enemigo_muere
bestia_tocada_1:
	ret			;6599   ; RETURN
bestia_revienta:
	ld hl,0d098h		;659a   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;659d
	ld a,(0da63h)		;659e   ; bestiaY: su Y
	ld (de),a			;65a1   ; POKE 0xD098 (pY), bestiaY
	inc de			;65a2
	ld a,(0da61h)		;65a3   ; bestiaX: la X de la bestia
	ld (de),a			;65a6   ; POKE 0xD099 (pX), bestiaX
	ld a,004h		;65a7
	ld (0da15h),a		;65a9   ; cuantasExplosiones = 4
	ld a,003h		;65ac
	ld (0da21h),a		;65ae   ; claseExplosion = 3
	ld a,004h		;65b1
	ld (0da89h),a		;65b3   ; repartoY = 4
	ld a,01bh		;65b6
	ld (0da8bh),a		;65b8   ; repartoX = 27
	call explosiones_repartidas		;65bb   ; GOSUB explosiones_repartidas
	ld a,(0da65h)		;65be   ; saltoBestia: por donde va su salto; desde 20, reventando
	ld c,001h		;65c1
	add a,c			;65c3
	ld (0da65h),a		;65c4   ; saltoBestia = saltoBestia + 1
	ld a,(0da65h)		;65c7   ; saltoBestia: por donde va su salto; desde 20, reventando
	ld e,a			;65ca
	ld a,023h		;65cb
	cp e			;65cd
	jp nz,bestia_revienta_1		;65ce   ; IF saltoBestia <> 35 GOTO bestia_revienta_1
	ld a,000h		;65d1
	ld (0d9c9h),a		;65d3   ; pasoBestia = 0
bestia_revienta_1:
	ret			;65d6   ; RETURN
pinta_bestia:
	ld hl,0d1bch		;65d7   ; color: el color con el que se pinta
	ex de,hl			;65da
	ld a,004h		;65db
	ld (de),a			;65dd   ; POKE 0xD1BC (color), 4
	ld hl,0d098h		;65de   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;65e1
	ld a,(0da63h)		;65e2   ; bestiaY: su Y
	ld (de),a			;65e5   ; POKE 0xD098 (pY), bestiaY
	inc de			;65e6
	ld a,(0da61h)		;65e7   ; bestiaX: la X de la bestia
	ld (de),a			;65ea   ; POKE 0xD099 (pX), bestiaX
	ld hl,(0da5fh)		;65eb   ; pTirador: donde estan la Y y la X de quien tira
	ex de,hl			;65ee
	ld hl,0d098h		;65ef   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ld a,(hl)			;65f2
	inc hl			;65f3
	ld h,(hl)			;65f4
	ld l,a			;65f5
	call v_doke		;65f6   ; DOKE pTirador, pY
	ld hl,(0d9c9h)		;65f9   ; la cabeza, dos dibujos de 290 bytes
	ld bc,00004h		;65fc
	call v_divide		;65ff
	ld bc,00122h		;6602
	call v_multiplica		;6605
	ld bc,0906ah		;6608
	add hl,bc			;660b
	ld bc,00ae8h		;660c
	add hl,bc			;660f
	ld (0d09ah),hl		;6610   ; pDibujo = (pasoBestia / 4) * 290 + 0x906A + 2792
	call pinta		;6613   ; GOSUB pinta
	ld hl,0d098h		;6616   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;6619
	ld a,(0da63h)		;661a   ; bestiaY: su Y
	ld c,018h		;661d
	add a,c			;661f
	ld (de),a			;6620   ; POKE 0xD098 (pY), bestiaY + 24
	ld hl,0906ah		;6621   ; y las patas, 24 lineas mas abajo
	ld bc,00d2ch		;6624
	add hl,bc			;6627
	ld (0d09ah),hl		;6628   ; pDibujo = 0x9D96
	call pinta		;662b   ; GOSUB pinta
	ret			;662e   ; RETURN
choca_decorado:
	ld hl,0b234h		;662f   ; cinco bytes por ficha
	ld bc,0001eh		;6632
	add hl,bc			;6635
	ex de,hl			;6636
	ld a,005h		;6637
	ld (de),a			;6639   ; POKE 0xB252, 5
	ld hl,0adc7h		;663a   ; choquesDecorado: cinco bytes por pieza del decorado: clase, Y, X, alto y ancho
	ld (0d09ah),hl		;663d   ; pDibujo = &choquesDecorado
	call busca_choque		;6640   ; GOSUB busca_choque
	ret			;6643   ; RETURN
choca_protagonista:
	ld hl,0b234h		;6644
	ld bc,0001eh		;6647
	add hl,bc			;664a
	ex de,hl			;664b
	ld a,005h		;664c
	ld (de),a			;664e   ; POKE 0xB252, 5
	ld hl,0ae17h		;664f   ; choquesProta: la ficha del protagonista
	ld (0d09ah),hl		;6652   ; pDibujo = &choquesProta
	call busca_choque		;6655   ; GOSUB busca_choque
	ret			;6658   ; RETURN
choca_enemigo:
	ld hl,0ae53h		;6659   ; enemigos: cuatro fichas de doce bytes
	ld bc,00030h		;665c
	add hl,bc			;665f
	ex de,hl			;6660
	ld a,0ffh		;6661
	ld (de),a			;6663   ; POKE 0xAE83 (finEnemigos), 255
	ld hl,0b234h		;6664   ; doce bytes por ficha
	ld bc,0001eh		;6667
	add hl,bc			;666a
	ex de,hl			;666b
	ld a,00ch		;666c
	ld (de),a			;666e   ; POKE 0xB252, 12
	ld hl,0ae53h		;666f   ; enemigos: cuatro fichas de doce bytes
	ld (0d09ah),hl		;6672   ; pDibujo = &enemigos
	call busca_choque		;6675   ; GOSUB busca_choque
	ret			;6678   ; RETURN
explosiones_juntas:
	ld a,01eh		;6679
	ld (0da89h),a		;667b   ; repartoY = 30
	ld a,028h		;667e
	ld (0da8bh),a		;6680   ; repartoX = 40
explosiones_repartidas:
	ld hl,0d098h		;6683   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ld a,(hl)			;6686
	ld c,004h		;6687
	sub c			;6689
	ld (0da95h),a		;668a   ; baseY = pY - 4
	ld hl,0d098h		;668d   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ld bc,00001h		;6690
	add hl,bc			;6693
	ld a,(hl)			;6694
	ld c,002h		;6695
	sub c			;6697
	ld (0da97h),a		;6698   ; baseX = pX - 2
	ld a,001h		;669b
	ld (0d0a6h),a		;669d   ; pAtributosFondo = 1
	ld a,(0da15h)		;66a0   ; cuantasExplosiones: las que se sueltan
	ld (0d0dah),a		;66a3   ; finH = cuantasExplosiones
explosiones_una:
	call un_byte_al_azar		;66a6   ; GOSUB un_byte_al_azar
	ld hl,0d098h		;66a9   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;66ac
	ld a,(0da33h)		;66ad   ; azar: un byte al azar
	ld hl,0da89h		;66b0   ; repartoY: entre cuanto se divide el azar de la Y
	ld c,(hl)			;66b3
	call v_divide_byte		;66b4
	ld hl,0da95h		;66b7   ; baseY: desde donde se reparten las explosiones
	ld c,(hl)			;66ba
	add a,c			;66bb
	ld (de),a			;66bc   ; POKE 0xD098 (pY), azar / repartoY + baseY
	call un_byte_al_azar		;66bd   ; GOSUB un_byte_al_azar
	ld hl,0d098h		;66c0   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ld bc,00001h		;66c3
	add hl,bc			;66c6
	ex de,hl			;66c7
	ld a,(0da33h)		;66c8   ; azar: un byte al azar
	ld hl,0da8bh		;66cb   ; repartoX: el de la X
	ld c,(hl)			;66ce
	call v_divide_byte		;66cf
	ld hl,0da97h		;66d2   ; baseX: lo mismo, la X
	ld c,(hl)			;66d5
	add a,c			;66d6
	ld (de),a			;66d7   ; POKE 0xD099 (pX), azar / repartoX + baseX
	call nueva_explosion		;66d8   ; GOSUB nueva_explosion
	ld a,(0da33h)		;66db   ; azar: un byte al azar
	ld e,a			;66de
	ld a,032h		;66df
	cp e			;66e1
	jp c,explosiones_una_1		;66e2   ; IF azar > 50 GOTO explosiones_una_1
	ld hl,(0d0aeh)		;66e5   ; L: la variable L
	ex de,hl			;66e8
	ld a,002h		;66e9
	ld (de),a			;66eb   ; POKE L, 2
explosiones_una_1:
	ld hl,0d0a6h		;66ec   ; pAtributosFondo: los del fondo; tambien hace de contador de un FOR
	inc (hl)			;66ef   ; pAtributosFondo = pAtributosFondo + 1
	ld a,(0d0dah)		;66f0   ; finH: el de H
	cp (hl)			;66f3
	jp nc,explosiones_una		;66f4   ; IF finH >= pAtributosFondo GOTO explosiones_una
	ret			;66f7   ; RETURN

; ----------------------------------------------------------------------
; Dos por pantalla, de catorce bytes. Cada una va y viene entre los topes de su propia lista, uno detras de otro
; ----------------------------------------------------------------------
mueve_plataformas:
	ld hl,00000h		;66f8
	ld (0d0b6h),hl		;66fb   ; P = 0
	ld hl,00001h		;66fe
	inc hl			;6701
	ld (0d0eah),hl		;6702   ; finP = 2
mueve_una_plataforma:
	ld hl,0000eh		;6705
	ld bc,(0d0b6h)		;6708   ; P: la variable P
	call v_multiplica		;670c
	ld bc,(0da6dh)		;670f   ; pPlataformas: las plataformas de la pantalla
	add hl,bc			;6713
	ld (0da99h),hl		;6714   ; pPlataforma = 14 * P + pPlataformas
	ld hl,0906ah		;6717   ; su dibujo, en 0xA602
	ld bc,01598h		;671a
	add hl,bc			;671d
	ld (0d09ah),hl		;671e   ; pDibujo = 0xA602
	ld hl,0d098h		;6721   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;6724
	ld hl,(0da99h)		;6725   ; pPlataforma: la que se mueve
	ld bc,00004h		;6728
	add hl,bc			;672b
	ld a,(hl)			;672c
	inc hl			;672d
	ld h,(hl)			;672e
	ld l,a			;672f
	call v_doke		;6730   ; DOKE &pY, DEEK(pPlataforma + 4)
	call pinta_con_su_color		;6733   ; GOSUB pinta_con_su_color
	ld hl,(0da99h)		;6736   ; pPlataforma: la que se mueve
	ld bc,00004h		;6739
	add hl,bc			;673c
	ld a,(hl)			;673d
	ld (0da9bh),a		;673e   ; plataformaY = PEEK(pPlataforma + 4)
	ld hl,00005h		;6741   ; y su ficha de choque: clase 1
	ld bc,(0d0b6h)		;6744   ; P: la variable P
	call v_multiplica		;6748
	ld bc,(0da29h)		;674b   ; pChoques: donde sigue la tabla de choques
	add hl,bc			;674f
	ex de,hl			;6750
	ld a,001h		;6751
	ld (de),a			;6753   ; POKE 5 * P + pChoques, 1
	inc de			;6754
	ld a,(0da9bh)		;6755   ; plataformaY: su Y
	ld (de),a			;6758   ; POKE 5 * P + pChoques + 1, plataformaY
	inc de			;6759
	ld hl,(0da99h)		;675a   ; pPlataforma: la que se mueve
	ld bc,00005h		;675d
	add hl,bc			;6760
	ld a,(hl)			;6761
	ld (de),a			;6762   ; POKE 5 * P + pChoques + 2, PEEK(pPlataforma + 5)
	inc de			;6763
	ld a,00ah		;6764
	ld (de),a			;6766   ; POKE 5 * P + pChoques + 3, 10
	inc de			;6767
	ld a,007h		;6768
	ld (de),a			;676a   ; POKE 5 * P + pChoques + 4, 7
	inc de			;676b
	ld a,0ffh		;676c
	ld (de),a			;676e   ; POKE 5 * P + pChoques + 5, 255
	inc de			;676f
	ld a,0ffh		;6770
	ld (de),a			;6772   ; POKE 5 * P + pChoques + 6, 255
	ld hl,(0da99h)		;6773   ; pPlataforma: la que se mueve
	ld bc,00002h		;6776
	add hl,bc			;6779
	ld a,(hl)			;677a
	ld (0da9dh),a		;677b   ; plataformaDY = PEEK(pPlataforma + 2)
	ld hl,(0da99h)		;677e   ; pPlataforma: la que se mueve
	ld bc,00004h		;6781
	add hl,bc			;6784
	ex de,hl			;6785
	ld a,(0da9bh)		;6786   ; plataformaY: su Y
	ld hl,0da9dh		;6789   ; plataformaDY: hacia donde va
	ld c,(hl)			;678c
	add a,c			;678d
	ld (de),a			;678e   ; POKE pPlataforma + 4, plataformaY + plataformaDY
	ld hl,(0da99h)		;678f   ; pPlataforma: la que se mueve
	ld bc,00003h		;6792
	add hl,bc			;6795
	ld a,(hl)			;6796
	ld (0da9fh),a		;6797   ; plataformaTope = PEEK(pPlataforma + 3)
	ld hl,(0da99h)		;679a   ; pPlataforma: la que se mueve
	ld bc,00004h		;679d
	add hl,bc			;67a0
	ld a,(hl)			;67a1
	ld e,a			;67a2
	ld hl,(0da99h)		;67a3   ; pPlataforma: la que se mueve
	ld bc,(0da9fh)		;67a6   ; plataformaTope: cual es su proximo tope
	add hl,bc			;67aa
	ld a,(hl)			;67ab
	cp e			;67ac
	jp nz,mueve_una_plataforma_1		;67ad   ; IF PEEK(pPlataforma + plataformaTope) <> PEEK(pPlataforma + 4) GOTO mueve_una_plataforma_1
	ld a,(0da9fh)		;67b0   ; el tope siguiente, y media vuelta
	ld c,001h		;67b3
	add a,c			;67b5
	ld (0da9fh),a		;67b6   ; plataformaTope = plataformaTope + 1
	ld a,000h		;67b9
	ld hl,0da9dh		;67bb   ; plataformaDY: hacia donde va
	ld c,(hl)			;67be
	sub c			;67bf
	ld (0da9dh),a		;67c0   ; plataformaDY = 0 - plataformaDY
	ld a,(0da9fh)		;67c3   ; plataformaTope: cual es su proximo tope
	ld e,a			;67c6
	ld a,00eh		;67c7
	cp e			;67c9
	jp nz,mueve_una_plataforma_1		;67ca   ; IF plataformaTope <> 14 GOTO mueve_una_plataforma_1
	ld a,006h		;67cd
	ld (0da9fh),a		;67cf   ; plataformaTope = 6
mueve_una_plataforma_1:
	ld hl,(0da99h)		;67d2   ; pPlataforma: la que se mueve
	ld bc,00003h		;67d5
	add hl,bc			;67d8
	ex de,hl			;67d9
	ld a,(0da9fh)		;67da   ; plataformaTope: cual es su proximo tope
	ld (de),a			;67dd   ; POKE pPlataforma + 3, plataformaTope
	ld hl,(0da99h)		;67de   ; pPlataforma: la que se mueve
	ld bc,00002h		;67e1
	add hl,bc			;67e4
	ex de,hl			;67e5
	ld a,(0da9dh)		;67e6   ; plataformaDY: hacia donde va
	ld (de),a			;67e9   ; POKE pPlataforma + 2, plataformaDY
	ld hl,(0d0b6h)		;67ea   ; P: la variable P
	inc hl			;67ed
	ld (0d0b6h),hl		;67ee   ; P = P + 1
	ld de,(0d0eah)		;67f1   ; finP: el de P
	xor a			;67f5
	sbc hl,de		;67f6
	jp c,mueve_una_plataforma		;67f8   ; IF P < finP GOTO mueve_una_plataforma
	ret			;67fb   ; RETURN
pinta_bidon:
	ld hl,0d1bch		;67fc   ; color: el color con el que se pinta
	ex de,hl			;67ff
	ld a,007h		;6800
	ld (de),a			;6802   ; POKE 0xD1BC (color), 7
	ld hl,0d098h		;6803   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;6806
	ld hl,(0d9dbh)		;6807   ; pBidon: el bidon de la pantalla; 0, no hay
	ld a,(hl)			;680a
	inc hl			;680b
	ld h,(hl)			;680c
	ld l,a			;680d
	call v_doke		;680e   ; DOKE &pY, DEEK(pBidon)
	ld hl,(0d9dbh)		;6811   ; pBidon: el bidon de la pantalla; 0, no hay
	ld bc,00004h		;6814
	add hl,bc			;6817
	ld a,(hl)			;6818
	inc hl			;6819
	ld h,(hl)			;681a
	ld l,a			;681b
	ld (0d09ah),hl		;681c   ; pDibujo = DEEK(pBidon + 4)
	call pinta		;681f   ; GOSUB pinta
	ld hl,(0d9dbh)		;6822   ; pBidon: el bidon de la pantalla; 0, no hay
	ld a,(hl)			;6825
	ld (0da2fh),a		;6826   ; filaBidon = PEEK(pBidon)
	ld hl,(0d9dbh)		;6829   ; pBidon: el bidon de la pantalla; 0, no hay
	ld bc,00001h		;682c
	add hl,bc			;682f
	ld a,(hl)			;6830
	ld c,002h		;6831
	add a,c			;6833
	ld (0da31h),a		;6834   ; columnaBidon = PEEK(pBidon + 1) + 2
	ld hl,(0d9dbh)		;6837   ; pBidon: el bidon de la pantalla; 0, no hay
	ld bc,00007h		;683a
	add hl,bc			;683d
	ld a,(hl)			;683e
	ld e,a			;683f
	ld a,002h		;6840
	cp e			;6842
	jp nz,pinta_bidon_1		;6843   ; IF PEEK(pBidon + 7) <> 2 GOTO pinta_bidon_1
	ld hl,0d098h		;6846   ; mientras esta cerrado, los colores de 0xAA35; un premio sale en blanco
	ex de,hl			;6849
	ld a,(0da2fh)		;684a   ; filaBidon: su Y, o su fila
	ld c,008h		;684d
	call v_divide_byte		;684f
	ld (de),a			;6852   ; POKE 0xD098 (pY), filaBidon / 8
	inc de			;6853
	ld a,(0da31h)		;6854   ; columnaBidon: su X, o su columna
	ld c,002h		;6857
	call v_divide_byte		;6859
	ld (de),a			;685c   ; POKE 0xD099 (pX), columnaBidon / 2
	ld hl,0aa35h		;685d
	ld (0d09ah),hl		;6860   ; pDibujo = 0xAA35
	call colorea		;6863   ; GOSUB colorea
pinta_bidon_1:
	ret			;6866   ; RETURN
mueve_canon:
	ld hl,0d1bch		;6867   ; color: el color con el que se pinta
	ex de,hl			;686a
	ld a,001h		;686b
	ld (de),a			;686d   ; POKE 0xD1BC (color), 1
	ld hl,0d098h		;686e   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;6871
	ld hl,(0d9d9h)		;6872   ; pCanon: el canon de la pantalla; 0, no hay
	ld bc,00001h		;6875
	add hl,bc			;6878
	ld a,(hl)			;6879
	inc hl			;687a
	ld h,(hl)			;687b
	ld l,a			;687c
	call v_doke		;687d   ; DOKE &pY, DEEK(pCanon + 1)
	ld hl,0a748h		;6880
	ld (0d09ah),hl		;6883   ; pDibujo = 0xA748
	call pinta		;6886   ; GOSUB pinta
	call canon_dispara		;6889   ; GOSUB canon_dispara
	ret			;688c   ; RETURN
canon_dispara:
	call mueve_tiros		;688d   ; GOSUB mueve_tiros
	call un_byte_al_azar		;6890   ; GOSUB un_byte_al_azar
	ld a,(0da33h)		;6893   ; azar: un byte al azar
	ld e,a			;6896
	ld a,050h		;6897
	cp e			;6899
	jp c,canon_dispara_1		;689a   ; IF azar > 80 GOTO canon_dispara_1
	call dispara_apuntando		;689d   ; GOSUB dispara_apuntando
canon_dispara_1:
	ret			;68a0   ; RETURN

; ----------------------------------------------------------------------
; Un tiro que va hacia el protagonista: la pendiente es la distancia en Y entre la distancia en X, retocada para que el tiro no pase de cinco
; lineas ni de dos medios caracteres por vuelta, y con un poco de azar
; ----------------------------------------------------------------------
dispara_apuntando:
	ld hl,0ae95h		;68a1   ; tiros: los de los canones: tres, de cinco bytes
	ld (0d0a2h),hl		;68a4   ; ancho = &tiros
	ld hl,0ae95h		;68a7   ; tiros: los de los canones: tres, de cinco bytes
	ld bc,0000ch		;68aa
	add hl,bc			;68ad
	inc hl			;68ae
	ld (0d0d6h),hl		;68af   ; finF = 0xAEA2
dispara_apuntando_busca:
	ld hl,(0d0a2h)		;68b2   ; ancho: lo ancho, en medios caracteres
	ld a,(hl)			;68b5
	or a			;68b6
	jp z,dispara_apuntando_busca_1		;68b7   ; IF PEEK(ancho) = 0 GOTO dispara_apuntando_busca_1
	jp dispara_apuntando_busca_8		;68ba   ; GOTO dispara_apuntando_busca_8
dispara_apuntando_busca_1:
	ld a,(0d0c6h)		;68bd   ; X: la X del protagonista
	ld c,003h		;68c0
	add a,c			;68c2
	ld (0daa1h),a		;68c3   ; blancoX = X + 3
	ld a,(0d0c8h)		;68c6   ; Y: la Y del protagonista
	ld c,00ch		;68c9
	add a,c			;68cb
	ld (0daa3h),a		;68cc   ; blancoY = Y + 12
	ld a,(0d0c8h)		;68cf   ; Y: la Y del protagonista
	ld e,a			;68d2
	ld a,070h		;68d3
	cp e			;68d5
	jp nc,dispara_apuntando_busca_2		;68d6   ; IF Y <= 112 GOTO dispara_apuntando_busca_2
	ld a,000h		;68d9
	ld (0daa3h),a		;68db   ; blancoY = 0
dispara_apuntando_busca_2:
	ld a,(0d0c6h)		;68de   ; X: la X del protagonista
	ld e,a			;68e1
	ld a,064h		;68e2
	cp e			;68e4
	jp nc,dispara_apuntando_busca_3		;68e5   ; IF X <= 100 GOTO dispara_apuntando_busca_3
	ld a,000h		;68e8
	ld (0daa1h),a		;68ea   ; blancoX = 0
dispara_apuntando_busca_3:
	ld hl,(0da5fh)		;68ed   ; pTirador: donde estan la Y y la X de quien tira
	ld bc,00001h		;68f0
	add hl,bc			;68f3
	ld a,(hl)			;68f4
	ld c,003h		;68f5
	add a,c			;68f7
	ld (0daa5h),a		;68f8   ; tiroX = PEEK(pTirador + 1) + 3
	ld hl,(0da5fh)		;68fb   ; pTirador: donde estan la Y y la X de quien tira
	ld a,(hl)			;68fe
	ld hl,0da5dh		;68ff   ; bocaY: a que altura sale el tiro
	ld c,(hl)			;6902
	add a,c			;6903
	ld (0daa7h),a		;6904   ; tiroY = PEEK(pTirador) + bocaY
	ld a,(0daa1h)		;6907   ; blancoX: a donde apunta
	ld hl,0daa5h		;690a   ; tiroX: la X del tiro
	ld c,(hl)			;690d
	sub c			;690e
	ld (0daa9h),a		;690f   ; distanciaX = blancoX - tiroX
	ld a,(0daa3h)		;6912   ; blancoY: a donde apunta
	ld hl,0daa7h		;6915   ; tiroY: su Y
	ld c,(hl)			;6918
	sub c			;6919
	ld (0daabh),a		;691a   ; distanciaY = blancoY - tiroY
	ld a,001h		;691d
	ld (0daadh),a		;691f   ; signoX = 1
	ld a,(0daa5h)		;6922   ; tiroX: la X del tiro
	ld e,a			;6925
	ld a,(0daa1h)		;6926   ; blancoX: a donde apunta
	cp e			;6929
	jp nc,dispara_apuntando_busca_4		;692a   ; IF blancoX >= tiroX GOTO dispara_apuntando_busca_4
	ld a,(0daa5h)		;692d   ; tiroX: la X del tiro
	ld hl,0daa1h		;6930   ; blancoX: a donde apunta
	ld c,(hl)			;6933
	sub c			;6934
	ld (0daa9h),a		;6935   ; distanciaX = tiroX - blancoX
	ld a,0feh		;6938
	ld (0daadh),a		;693a   ; signoX = 254
dispara_apuntando_busca_4:
	ld a,001h		;693d
	ld (0daafh),a		;693f   ; signoY = 1
	ld a,(0daa7h)		;6942   ; tiroY: su Y
	ld e,a			;6945
	ld a,(0daa3h)		;6946   ; blancoY: a donde apunta
	cp e			;6949
	jp nc,dispara_apuntando_busca_5		;694a   ; IF blancoY >= tiroY GOTO dispara_apuntando_busca_5
	ld a,(0daa7h)		;694d   ; tiroY: su Y
	ld hl,0daa3h		;6950   ; blancoY: a donde apunta
	ld c,(hl)			;6953
	sub c			;6954
	ld (0daabh),a		;6955   ; distanciaY = tiroY - blancoY
	ld a,0feh		;6958
	ld (0daafh),a		;695a   ; signoY = 254
dispara_apuntando_busca_5:
	call un_byte_al_azar		;695d   ; GOSUB un_byte_al_azar
	ld a,(0daabh)		;6960   ; distanciaY: hasta el blanco
	ld hl,0daa9h		;6963   ; distanciaX: hasta el blanco
	ld c,(hl)			;6966
	call v_divide_byte		;6967
	ld (0dab1h),a		;696a   ; tiroDY = distanciaY / distanciaX
	ld a,001h		;696d
	ld (0dab3h),a		;696f   ; tiroDX = 1
	ld a,(0dab1h)		;6972   ; tiroDY: lo que avanza por cuadro
	ld e,a			;6975
	ld a,003h		;6976
	cp e			;6978
	jp c,dispara_apuntando_busca_6		;6979   ; IF tiroDY > 3 GOTO dispara_apuntando_busca_6
	ld a,(0dab1h)		;697c   ; tiroDY: lo que avanza por cuadro
	ld c,002h		;697f
	call v_multiplica_byte		;6981
	ld (0dab1h),a		;6984   ; tiroDY = tiroDY * 2
	ld a,002h		;6987
	ld (0dab3h),a		;6989   ; tiroDX = 2
dispara_apuntando_busca_6:
	ld a,(0dab1h)		;698c   ; tiroDY: lo que avanza por cuadro
	ld e,a			;698f
	ld a,005h		;6990
	cp e			;6992
	jp nc,dispara_apuntando_busca_7		;6993   ; IF tiroDY <= 5 GOTO dispara_apuntando_busca_7
	ld a,005h		;6996
	ld (0dab1h),a		;6998   ; tiroDY = 5
	ld a,000h		;699b
	ld (0dab3h),a		;699d   ; tiroDX = 0
	ld a,(0da33h)		;69a0   ; azar: un byte al azar
	ld e,a			;69a3
	ld a,078h		;69a4
	cp e			;69a6
	jp c,dispara_apuntando_busca_7		;69a7   ; IF azar > 120 GOTO dispara_apuntando_busca_7
	ld a,001h		;69aa
	ld (0dab3h),a		;69ac   ; tiroDX = 1
dispara_apuntando_busca_7:
	ld a,(0da33h)		;69af   ; azar: un byte al azar
	ld c,064h		;69b2
	call v_divide_byte		;69b4
	ld hl,0dab1h		;69b7   ; tiroDY: lo que avanza por cuadro
	ld c,(hl)			;69ba
	add a,c			;69bb
	ld (0dab1h),a		;69bc   ; tiroDY = azar / 100 + tiroDY
	ld hl,(0d0a2h)		;69bf   ; ancho: lo ancho, en medios caracteres
	ex de,hl			;69c2
	ld a,001h		;69c3
	ld (de),a			;69c5   ; POKE ancho, 1
	inc de			;69c6
	ld a,(0daa7h)		;69c7   ; tiroY: su Y
	ld (de),a			;69ca   ; POKE ancho + 1, tiroY
	inc de			;69cb
	ld a,(0daa5h)		;69cc   ; tiroX: la X del tiro
	ld (de),a			;69cf   ; POKE ancho + 2, tiroX
	inc de			;69d0
	ld a,(0dab1h)		;69d1   ; tiroDY: lo que avanza por cuadro
	ld hl,0daafh		;69d4   ; signoY: hacia arriba o hacia abajo
	ld c,(hl)			;69d7
	call v_multiplica_byte		;69d8
	ld (de),a			;69db   ; POKE ancho + 3, tiroDY * signoY
	inc de			;69dc
	ld a,(0dab3h)		;69dd   ; tiroDX: lo que avanza por cuadro
	ld hl,0daadh		;69e0   ; signoX: hacia que lado
	ld c,(hl)			;69e3
	call v_multiplica_byte		;69e4
	ld (de),a			;69e7   ; POKE ancho + 4, tiroDX * signoX
	ld hl,0000ch		;69e8
	ld (0d098h),hl		;69eb   ; pY = 12
	ld hl,0d03fh		;69ee
	ld (0d09ah),hl		;69f1   ; pDibujo = 0xD03F
	ld a,000h		;69f4
	ld (0da17h),a		;69f6   ; ritmo = 0
	call suena_a_ritmo		;69f9   ; GOSUB suena_a_ritmo
	ret			;69fc   ; RETURN
dispara_apuntando_busca_8:
	ld hl,(0d0a2h)		;69fd   ; ancho: lo ancho, en medios caracteres
	ld bc,00004h		;6a00
	add hl,bc			;6a03
	ld (0d0a2h),hl		;6a04   ; ancho = ancho + 4
	ld hl,(0d0a2h)		;6a07   ; ancho: lo ancho, en medios caracteres
	inc hl			;6a0a
	ld (0d0a2h),hl		;6a0b   ; ancho = ancho + 1
	ld de,(0d0d6h)		;6a0e   ; finF: el de F
	xor a			;6a12
	sbc hl,de		;6a13
	jp c,dispara_apuntando_busca		;6a15   ; IF ancho < finF GOTO dispara_apuntando_busca
	ret			;6a18   ; RETURN
mueve_tiros:
	ld a,003h		;6a19
	ld (0da21h),a		;6a1b   ; claseExplosion = 3
	ld hl,0ae95h		;6a1e   ; tiros: los de los canones: tres, de cinco bytes
	ld (0d0b2h),hl		;6a21   ; N = &tiros
	ld hl,0ae95h		;6a24   ; tiros: los de los canones: tres, de cinco bytes
	ld bc,0000ch		;6a27
	add hl,bc			;6a2a
	inc hl			;6a2b
	ld (0d0e6h),hl		;6a2c   ; finN = 0xAEA2
mueve_un_tiro:
	ld hl,(0d0b2h)		;6a2f   ; N: la variable N
	ld a,(hl)			;6a32
	or a			;6a33
	jp nz,mueve_un_tiro_1		;6a34   ; IF PEEK(N) <> 0 GOTO mueve_un_tiro_1
	jp mueve_un_tiro_4		;6a37   ; GOTO mueve_un_tiro_4
mueve_un_tiro_1:
	ld hl,(0d0b2h)		;6a3a   ; N: la variable N
	ld bc,00001h		;6a3d
	add hl,bc			;6a40
	ld a,(hl)			;6a41
	ld (0daa7h),a		;6a42   ; tiroY = PEEK(N + 1)
	ld hl,(0d0b2h)		;6a45   ; N: la variable N
	ld bc,00002h		;6a48
	add hl,bc			;6a4b
	ld a,(hl)			;6a4c
	ld (0daa5h),a		;6a4d   ; tiroX = PEEK(N + 2)
	ld hl,0d098h		;6a50   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;6a53
	ld a,(0daa7h)		;6a54   ; tiroY: su Y
	ld (de),a			;6a57   ; POKE 0xD098 (pY), tiroY
	inc de			;6a58
	ld a,(0daa5h)		;6a59   ; tiroX: la X del tiro
	ld (de),a			;6a5c   ; POKE 0xD099 (pX), tiroX
	ld hl,06e5eh		;6a5d
	ld bc,005fch		;6a60
	add hl,bc			;6a63
	ld (0d09ah),hl		;6a64   ; pDibujo = 0x745A
	call pinta_con_su_color		;6a67   ; GOSUB pinta_con_su_color
	call bala_te_da		;6a6a   ; GOSUB bala_te_da
	ld hl,(0d0b2h)		;6a6d   ; N: la variable N
	ld bc,00003h		;6a70
	add hl,bc			;6a73
	ld a,(hl)			;6a74
	ld hl,0daa7h		;6a75   ; tiroY: su Y
	ld c,(hl)			;6a78
	add a,c			;6a79
	ld (0daa7h),a		;6a7a   ; tiroY = PEEK(N + 3) + tiroY
	ld hl,(0d0b2h)		;6a7d   ; N: la variable N
	ld bc,00004h		;6a80
	add hl,bc			;6a83
	ld a,(hl)			;6a84
	ld hl,0daa5h		;6a85   ; tiroX: la X del tiro
	ld c,(hl)			;6a88
	add a,c			;6a89
	ld (0daa5h),a		;6a8a   ; tiroX = PEEK(N + 4) + tiroX
	ld a,(0daa5h)		;6a8d   ; tiroX: la X del tiro
	ld e,a			;6a90
	ld a,03ch		;6a91
	cp e			;6a93
	jp nc,mueve_un_tiro_2		;6a94   ; IF tiroX <= 60 GOTO mueve_un_tiro_2
	ld hl,(0d0b2h)		;6a97   ; N: la variable N
	ex de,hl			;6a9a
	ld a,000h		;6a9b
	ld (de),a			;6a9d   ; POKE N, 0
mueve_un_tiro_2:
	ld a,(0daa7h)		;6a9e   ; tiroY: su Y
	ld e,a			;6aa1
	ld a,070h		;6aa2
	cp e			;6aa4
	jp nc,mueve_un_tiro_3		;6aa5   ; IF tiroY <= 112 GOTO mueve_un_tiro_3
	ld hl,(0d0b2h)		;6aa8   ; N: la variable N
	ex de,hl			;6aab
	ld a,000h		;6aac
	ld (de),a			;6aae   ; POKE N, 0
mueve_un_tiro_3:
	ld hl,(0d0b2h)		;6aaf   ; N: la variable N
	ld bc,00001h		;6ab2
	add hl,bc			;6ab5
	ex de,hl			;6ab6
	ld a,(0daa7h)		;6ab7   ; tiroY: su Y
	ld (de),a			;6aba   ; POKE N + 1, tiroY
	inc de			;6abb
	ld a,(0daa5h)		;6abc   ; tiroX: la X del tiro
	ld (de),a			;6abf   ; POKE N + 2, tiroX
mueve_un_tiro_4:
	ld hl,(0d0b2h)		;6ac0   ; N: la variable N
	ld bc,00004h		;6ac3
	add hl,bc			;6ac6
	ld (0d0b2h),hl		;6ac7   ; N = N + 4
	ld hl,(0d0b2h)		;6aca   ; N: la variable N
	inc hl			;6acd
	ld (0d0b2h),hl		;6ace   ; N = N + 1
	ld de,(0d0e6h)		;6ad1   ; finN: el de N
	xor a			;6ad5
	sbc hl,de		;6ad6
	jp c,mueve_un_tiro		;6ad8   ; IF N < finN GOTO mueve_un_tiro
	ret			;6adb   ; RETURN

; ----------------------------------------------------------------------
; ===== MONTA UNA PANTALLA ===== Una lista de piezas: Y, X, dibujo y clase. Si la clase pasa de 251 la pieza se repite y lleva dos bytes mas,
; cuantas veces y la clase de verdad. Los colores van en otra lista, uno por pieza
; ----------------------------------------------------------------------
monta_pantalla:
	ld a,000h		;6adc
	ld (0dab5h),a		;6ade   ; nada = 0
	ld a,(0d9b9h)		;6ae1   ; pantalla: el numero de pantalla
	ld c,003h		;6ae4
	call v_multiplica_byte		;6ae6
	ld (0dab7h),a		;6ae9   ; pantallaPor3 = pantalla * 3
	ld hl,0ab3dh		;6aec
	ld bc,(0dab7h)		;6aef   ; pantallaPor3: tres bytes por pantalla
	add hl,bc			;6af3
	ld a,(hl)			;6af4
	inc hl			;6af5
	ld h,(hl)			;6af6
	ld l,a			;6af7
	ld bc,07574h		;6af8
	add hl,bc			;6afb
	ld (0dab9h),hl		;6afc   ; pPieza = DEEK(0xAB3D + pantallaPor3) + 0x7574
	ld hl,(0dab9h)		;6aff   ; pPieza: la pieza que se pone
	ld (0dabbh),hl		;6b02   ; pPiezas = pPieza
	ld hl,0ab3dh		;6b05
	ld bc,(0dab7h)		;6b08   ; pantallaPor3: tres bytes por pantalla
	add hl,bc			;6b0c
	ld bc,00002h		;6b0d
	add hl,bc			;6b10
	ld a,(hl)			;6b11
	ld (0dabdh),a		;6b12   ; largoPiezas = PEEK(0xAB3D + pantallaPor3 + 2)
	ld hl,0adc7h		;6b15   ; choquesDecorado: cinco bytes por pieza del decorado: clase, Y, X, alto y ancho
	ld (0da29h),hl		;6b18   ; pChoques = &choquesDecorado
	ld a,(0d9b9h)		;6b1b   ; pantalla: el numero de pantalla
	ld c,002h		;6b1e
	call v_multiplica_byte		;6b20
	ld (0dabfh),a		;6b23   ; pantallaPor2 = pantalla * 2
	ld hl,0a78ah		;6b26
	ld bc,(0dabfh)		;6b29   ; pantallaPor2: dos bytes por pantalla
	add hl,bc			;6b2d
	ld a,(hl)			;6b2e
	inc hl			;6b2f
	ld h,(hl)			;6b30
	ld l,a			;6b31
	ld bc,0a7b2h		;6b32
	add hl,bc			;6b35
	ld (0dac1h),hl		;6b36   ; pColores = DEEK(0xA78A + pantallaPor2) + 0xA7B2
	ld hl,0e4a0h		;6b39   ; bufer: los puntos de la ventana, 30 bytes por linea
	ld bc,00d20h		;6b3c
	call v_llena		;6b3f   ; FILL desde &bufer, 3360 bytes
	ld hl,0d53dh		;6b42   ; todo blanco sobre negro
	ex de,hl			;6b45
	ld a,007h		;6b46
	ld (de),a			;6b48   ; POKE 0xD53D (conQueLlena), 7
	ld hl,0f1c0h		;6b49   ; atributos: los atributos de la ventana, 32 por fila
	ld bc,001c0h		;6b4c
	call v_llena		;6b4f   ; FILL desde &atributos, 448 bytes
	ld hl,0d53dh		;6b52   ; conQueLlena: el byte con el que llena la rutina de llenar
	ex de,hl			;6b55
	ld a,000h		;6b56
	ld (de),a			;6b58   ; POKE 0xD53D (conQueLlena), 0
monta_pieza:
	ld a,004h		;6b59
	ld (0dac3h),a		;6b5b   ; largoPieza = 4
	ld hl,(0dab9h)		;6b5e   ; pPieza: la pieza que se pone
	ld bc,00003h		;6b61
	add hl,bc			;6b64
	ld a,(hl)			;6b65
	ld (0dac5h),a		;6b66   ; clasePieza = PEEK(pPieza + 3)
	ld hl,(0dab9h)		;6b69   ; pPieza: la pieza que se pone
	ld bc,00002h		;6b6c
	add hl,bc			;6b6f
	ld a,(hl)			;6b70
	ld (0dac7h),a		;6b71   ; cualPieza = PEEK(pPieza + 2)
	ld hl,(0dab9h)		;6b74   ; pPieza: la pieza que se pone
	ex de,hl			;6b77
	ld hl,(0dabbh)		;6b78   ; pPiezas: la primera de la pantalla
	ld bc,(0dabdh)		;6b7b   ; largoPiezas: los bytes que ocupan
	add hl,bc			;6b7f
	xor a			;6b80
	sbc hl,de		;6b81
	jp nz,monta_pieza_pinta		;6b83   ; IF pPiezas + largoPiezas <> pPieza GOTO monta_pieza_pinta
	ld hl,08000h		;6b86   ; se acabaron
	ex de,hl			;6b89
	ld hl,0e4a0h		;6b8a   ; bufer: los puntos de la ventana, 30 bytes por linea
	ld bc,00ee0h		;6b8d
	ldir		;6b90   ; MUEVE 3808 bytes de &bufer a &fondo
	ld hl,0d53dh		;6b92   ; copia los puntos y los atributos al fondo
	ex de,hl			;6b95
	ld a,081h		;6b96
	ld (de),a			;6b98   ; POKE 0xD53D (conQueLlena), 129
	ld hl,0f1c0h		;6b99   ; y deja los atributos en 0x81: que se vuelque entero
	ld bc,001c0h		;6b9c
	call v_llena		;6b9f   ; FILL desde &atributos, 448 bytes
	ld hl,0d53dh		;6ba2   ; conQueLlena: el byte con el que llena la rutina de llenar
	ex de,hl			;6ba5
	ld a,000h		;6ba6
	ld (de),a			;6ba8   ; POKE 0xD53D (conQueLlena), 0
	ld hl,(0da29h)		;6ba9   ; pChoques: donde sigue la tabla de choques
	ex de,hl			;6bac
	ld a,0ffh		;6bad
	ld (de),a			;6baf   ; POKE pChoques, 255
	ret			;6bb0   ; RETURN
monta_pieza_pinta:
	ld a,(0dac7h)		;6bb1   ; cualPieza: dos veces el numero del dibujo
	ld (0dac9h),a		;6bb4   ; cualPiezaByte = cualPieza
	ld hl,0d098h		;6bb7   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;6bba
	ld hl,(0dab9h)		;6bbb   ; pPieza: la pieza que se pone
	ld a,(hl)			;6bbe
	inc hl			;6bbf
	ld h,(hl)			;6bc0
	ld l,a			;6bc1
	call v_doke		;6bc2   ; DOKE &pY, DEEK(pPieza)
	ld hl,(0dac7h)		;6bc5   ; cualPieza: dos veces el numero del dibujo
	ld bc,07f9ch		;6bc8
	add hl,bc			;6bcb
	ld a,(hl)			;6bcc
	inc hl			;6bcd
	ld h,(hl)			;6bce
	ld l,a			;6bcf
	ld bc,0b5a4h		;6bd0
	add hl,bc			;6bd3
	ld (0dacbh),hl		;6bd4   ; pDibujoPieza = DEEK(cualPieza + 0x7F9C) + 0xB5A4
	ld hl,(0da29h)		;6bd7   ; a la tabla de choques: clase, Y, X, alto y ancho
	ex de,hl			;6bda
	ld a,(0dac5h)		;6bdb   ; clasePieza: su clase, o como se repite
	ld (de),a			;6bde   ; POKE pChoques, clasePieza
	ld hl,(0da29h)		;6bdf   ; pChoques: donde sigue la tabla de choques
	ld bc,00001h		;6be2
	add hl,bc			;6be5
	ex de,hl			;6be6
	ld hl,(0dab9h)		;6be7   ; pPieza: la pieza que se pone
	ld a,(hl)			;6bea
	inc hl			;6beb
	ld h,(hl)			;6bec
	ld l,a			;6bed
	call v_doke		;6bee   ; DOKE pChoques + 1, DEEK(pPieza)
	ld hl,(0da29h)		;6bf1   ; pChoques: donde sigue la tabla de choques
	ld bc,00003h		;6bf4
	add hl,bc			;6bf7
	ex de,hl			;6bf8
	ld hl,(0dacbh)		;6bf9   ; pDibujoPieza: su dibujo
	ld a,(hl)			;6bfc
	inc hl			;6bfd
	ld h,(hl)			;6bfe
	ld l,a			;6bff
	call v_doke		;6c00   ; DOKE pChoques + 3, DEEK(pDibujoPieza)
	ld hl,(0da29h)		;6c03   ; pChoques: donde sigue la tabla de choques
	ld bc,00005h		;6c06
	add hl,bc			;6c09
	ld (0da29h),hl		;6c0a   ; pChoques = pChoques + 5
	ld hl,(0dac1h)		;6c0d   ; pColores: los colores de las piezas
	ld a,(hl)			;6c10
	ld (0da33h),a		;6c11   ; azar = PEEK(pColores)
	ld hl,0d1bch		;6c14   ; color: el color con el que se pinta
	ex de,hl			;6c17
	ld a,(0da33h)		;6c18   ; azar: un byte al azar
	ld (de),a			;6c1b   ; POKE 0xD1BC (color), azar
	ld hl,(0dacbh)		;6c1c   ; pDibujoPieza: su dibujo
	ld (0d09ah),hl		;6c1f   ; pDibujo = pDibujoPieza
	call pinta		;6c22   ; GOSUB pinta
	ld hl,(0dac1h)		;6c25   ; pColores: los colores de las piezas
	ld bc,00001h		;6c28
	add hl,bc			;6c2b
	ld (0dac1h),hl		;6c2c   ; pColores = pColores + 1
	ld a,(0da33h)		;6c2f   ; azar: un byte al azar
	ld e,a			;6c32
	ld a,078h		;6c33
	cp e			;6c35
	jp nc,monta_pieza_repite		;6c36   ; IF azar <= 120 GOTO monta_pieza_repite
	call tabla_de_color		;6c39   ; GOSUB tabla_de_color; un color de mas de 120 es el numero de una tabla: un atributo por caracter
	call colorea_pieza		;6c3c   ; GOSUB colorea_pieza
monta_pieza_repite:
	ld hl,(0dac5h)		;6c3f   ; clasePieza: su clase, o como se repite
	ex de,hl			;6c42
	ld hl,000fbh		;6c43
	xor a			;6c46
	sbc hl,de		;6c47
	jp nc,monta_pieza_sigue		;6c49   ; IF clasePieza <= 251 GOTO monta_pieza_sigue
	ld hl,(0dab9h)		;6c4c   ; pPieza: la pieza que se pone
	ld bc,00004h		;6c4f
	add hl,bc			;6c52
	ld a,(hl)			;6c53
	ld (0dacdh),a		;6c54   ; veces = PEEK(pPieza + 4)
	ld a,006h		;6c57
	ld (0dac3h),a		;6c59   ; largoPieza = 6
	ld hl,(0da29h)		;6c5c   ; pChoques: donde sigue la tabla de choques
	ld bc,00005h		;6c5f
	xor a			;6c62
	sbc hl,bc		;6c63
	ex de,hl			;6c65
	ld hl,(0dab9h)		;6c66   ; pPieza: la pieza que se pone
	ld bc,00005h		;6c69
	add hl,bc			;6c6c
	ld a,(hl)			;6c6d
	ld (de),a			;6c6e   ; POKE pChoques - 5, PEEK(pPieza + 5)
	call repite_pieza		;6c6f   ; GOSUB repite_pieza
monta_pieza_sigue:
	ld hl,(0dab9h)		;6c72   ; pPieza: la pieza que se pone
	ld bc,(0dac3h)		;6c75   ; largoPieza: los bytes de esta pieza
	add hl,bc			;6c79
	ld bc,00001h		;6c7a
	xor a			;6c7d
	sbc hl,bc		;6c7e
	ld a,(hl)			;6c80
	ld e,a			;6c81
	ld a,000h		;6c82
	cp e			;6c84
	jp nz,monta_pieza_sigue_1		;6c85   ; IF PEEK(pPieza + largoPieza - 1) <> 0 GOTO monta_pieza_sigue_1
	ld hl,(0da29h)		;6c88   ; clase 0: es decorado y no se choca con ella
	ld bc,00005h		;6c8b
	xor a			;6c8e
	sbc hl,bc		;6c8f
	ld (0da29h),hl		;6c91   ; pChoques = pChoques - 5
monta_pieza_sigue_1:
	ld hl,(0dab9h)		;6c94   ; pPieza: la pieza que se pone
	ld bc,(0dac3h)		;6c97   ; largoPieza: los bytes de esta pieza
	add hl,bc			;6c9b
	ld (0dab9h),hl		;6c9c   ; pPieza = pPieza + largoPieza
	jp monta_pieza		;6c9f   ; GOTO monta_pieza
tabla_de_color:
	ld hl,(0da33h)		;6ca2   ; azar: un byte al azar
	ld bc,00080h		;6ca5
	xor a			;6ca8
	sbc hl,bc		;6ca9
	ld bc,0a974h		;6cab
	add hl,bc			;6cae
	ld l,(hl)			;6caf
	ld h,000h		;6cb0
	ld bc,0a97fh		;6cb2
	add hl,bc			;6cb5
	ld (0dacfh),hl		;6cb6   ; pColorPieza = PEEK(azar - 128 + 0xA974) + 0xA97F
	ret			;6cb9   ; RETURN
colorea_pieza:
	ld hl,(0d09ah)		;6cba   ; pDibujo: el puntero: dibujo, tabla de choques o sonido
	ld (0dad1h),hl		;6cbd   ; guardaPuntero = pDibujo
	ld hl,(0d098h)		;6cc0   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ld (0dad3h),hl		;6cc3   ; guardaSitio = pY
	ld hl,0d098h		;6cc6   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ld a,(hl)			;6cc9
	ld (0dad5h),a		;6cca   ; guardaY = pY
	ld hl,0d098h		;6ccd   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;6cd0
	ld a,(0dad5h)		;6cd1   ; guardaY: mientras se pintan los colores
	ld c,008h		;6cd4
	call v_divide_byte		;6cd6
	ld (de),a			;6cd9   ; POKE 0xD098 (pY), guardaY / 8
	ld hl,0d098h		;6cda   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ld bc,00001h		;6cdd
	add hl,bc			;6ce0
	ex de,hl			;6ce1
	ld hl,0d098h		;6ce2   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ld bc,00001h		;6ce5
	add hl,bc			;6ce8
	ld a,(hl)			;6ce9
	ld c,002h		;6cea
	call v_divide_byte		;6cec
	ld c,001h		;6cef
	add a,c			;6cf1
	ld (de),a			;6cf2   ; POKE 0xD099 (pX), pX / 2 + 1
	ld hl,(0dacfh)		;6cf3   ; pColorPieza: su tabla de colores
	ld (0d09ah),hl		;6cf6   ; pDibujo = pColorPieza
	call colorea		;6cf9   ; GOSUB colorea
	ld hl,(0dad3h)		;6cfc   ; guardaSitio: mientras se pintan los colores
	ld (0d098h),hl		;6cff   ; pY = guardaSitio
	ld hl,(0dad1h)		;6d02   ; guardaPuntero: mientras se pintan los colores
	ld (0d09ah),hl		;6d05   ; pDibujo = guardaPuntero
	ret			;6d08   ; RETURN

; ----------------------------------------------------------------------
; 0xFC, hacia la derecha; 0xFD, hacia la derecha y cambiando al dibujo siguiente; 0xFE, hacia abajo; 0xFF, hacia abajo y cambiando
; ----------------------------------------------------------------------
repite_pieza:
	ld hl,00001h		;6d09
	ld (0d0aeh),hl		;6d0c   ; L = 1
	ld hl,(0dacdh)		;6d0f   ; veces: cuantas veces se repite
	ld bc,00001h		;6d12
	xor a			;6d15
	sbc hl,bc		;6d16
	inc hl			;6d18
	ld (0d0e2h),hl		;6d19   ; finL = veces - 1 + 1
repite_una:
	ld hl,(0dacbh)		;6d1c   ; pDibujoPieza: su dibujo
	ld bc,00001h		;6d1f
	add hl,bc			;6d22
	ld a,(hl)			;6d23
	ld (0dad7h),a		;6d24   ; piezaAncho = PEEK(pDibujoPieza + 1)
	ld hl,(0dacbh)		;6d27   ; pDibujoPieza: su dibujo
	ld a,(hl)			;6d2a
	ld (0dad9h),a		;6d2b   ; piezaAlto = PEEK(pDibujoPieza)
	ld hl,(0dad7h)		;6d2e   ; piezaAncho: su ancho
	ld bc,(0dad9h)		;6d31   ; piezaAlto: su alto
	call v_multiplica		;6d35
	ld bc,00002h		;6d38
	add hl,bc			;6d3b
	ld (0dadbh),hl		;6d3c   ; piezaBytes = piezaAncho * piezaAlto + 2
	ld a,(0dac5h)		;6d3f   ; clasePieza: su clase, o como se repite
	ld e,a			;6d42
	ld a,0fch		;6d43
	cp e			;6d45
	jp nz,repite_una_1		;6d46   ; IF clasePieza <> 252 GOTO repite_una_1
	ld hl,0d098h		;6d49   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ld bc,00001h		;6d4c
	add hl,bc			;6d4f
	ex de,hl			;6d50
	ld hl,0d098h		;6d51   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ld bc,00001h		;6d54
	add hl,bc			;6d57
	ld a,(hl)			;6d58
	ld hl,0dad7h		;6d59   ; piezaAncho: su ancho
	ld c,(hl)			;6d5c
	add a,c			;6d5d
	ld (de),a			;6d5e   ; POKE 0xD099 (pX), pX + piezaAncho
	ld hl,(0da29h)		;6d5f   ; pChoques: donde sigue la tabla de choques
	ld bc,00001h		;6d62
	xor a			;6d65
	sbc hl,bc		;6d66
	ex de,hl			;6d68
	ld a,(0dacdh)		;6d69   ; veces: cuantas veces se repite
	ld hl,0dad7h		;6d6c   ; piezaAncho: su ancho
	ld c,(hl)			;6d6f
	call v_multiplica_byte		;6d70
	ld (de),a			;6d73   ; POKE pChoques - 1, veces * piezaAncho
repite_una_1:
	ld a,(0dac5h)		;6d74   ; clasePieza: su clase, o como se repite
	ld e,a			;6d77
	ld a,0fdh		;6d78
	cp e			;6d7a
	jp nz,repite_una_2		;6d7b   ; IF clasePieza <> 253 GOTO repite_una_2
	ld hl,0d098h		;6d7e   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ld bc,00001h		;6d81
	add hl,bc			;6d84
	ex de,hl			;6d85
	ld hl,0d098h		;6d86   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ld bc,00001h		;6d89
	add hl,bc			;6d8c
	ld a,(hl)			;6d8d
	ld hl,0dad7h		;6d8e   ; piezaAncho: su ancho
	ld c,(hl)			;6d91
	add a,c			;6d92
	ld (de),a			;6d93   ; POKE 0xD099 (pX), pX + piezaAncho
	ld hl,(0dacbh)		;6d94   ; pDibujoPieza: su dibujo
	ld bc,(0dadbh)		;6d97   ; piezaBytes: lo que ocupa su dibujo
	add hl,bc			;6d9b
	ld (0dacbh),hl		;6d9c   ; pDibujoPieza = pDibujoPieza + piezaBytes
	ld hl,(0da29h)		;6d9f   ; pChoques: donde sigue la tabla de choques
	ld bc,00001h		;6da2
	xor a			;6da5
	sbc hl,bc		;6da6
	ex de,hl			;6da8
	ld a,(0dacdh)		;6da9   ; veces: cuantas veces se repite
	ld hl,0dad7h		;6dac   ; piezaAncho: su ancho
	ld c,(hl)			;6daf
	call v_multiplica_byte		;6db0
	ld (de),a			;6db3   ; POKE pChoques - 1, veces * piezaAncho
repite_una_2:
	ld a,(0dac5h)		;6db4   ; clasePieza: su clase, o como se repite
	ld e,a			;6db7
	ld a,0feh		;6db8
	cp e			;6dba
	jp nz,repite_una_3		;6dbb   ; IF clasePieza <> 254 GOTO repite_una_3
	ld hl,0d098h		;6dbe   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;6dc1
	ld hl,0d098h		;6dc2   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ld a,(hl)			;6dc5
	ld hl,0dad9h		;6dc6   ; piezaAlto: su alto
	ld c,(hl)			;6dc9
	add a,c			;6dca
	ld (de),a			;6dcb   ; POKE 0xD098 (pY), pY + piezaAlto
	ld hl,(0da29h)		;6dcc   ; pChoques: donde sigue la tabla de choques
	ld bc,00002h		;6dcf
	xor a			;6dd2
	sbc hl,bc		;6dd3
	ex de,hl			;6dd5
	ld a,(0dacdh)		;6dd6   ; veces: cuantas veces se repite
	ld hl,0dad9h		;6dd9   ; piezaAlto: su alto
	ld c,(hl)			;6ddc
	call v_multiplica_byte		;6ddd
	ld (de),a			;6de0   ; POKE pChoques - 2, veces * piezaAlto
repite_una_3:
	ld a,(0dac5h)		;6de1   ; clasePieza: su clase, o como se repite
	ld e,a			;6de4
	ld a,0ffh		;6de5
	cp e			;6de7
	jp nz,repite_una_4		;6de8   ; IF clasePieza <> 255 GOTO repite_una_4
	ld hl,0d098h		;6deb   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;6dee
	ld hl,0d098h		;6def   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ld a,(hl)			;6df2
	ld hl,0dad9h		;6df3   ; piezaAlto: su alto
	ld c,(hl)			;6df6
	add a,c			;6df7
	ld (de),a			;6df8   ; POKE 0xD098 (pY), pY + piezaAlto
	ld hl,(0dacbh)		;6df9   ; pDibujoPieza: su dibujo
	ld bc,(0dadbh)		;6dfc   ; piezaBytes: lo que ocupa su dibujo
	add hl,bc			;6e00
	ld (0dacbh),hl		;6e01   ; pDibujoPieza = pDibujoPieza + piezaBytes
repite_una_4:
	ld hl,(0dacbh)		;6e04   ; pDibujoPieza: su dibujo
	ld (0d09ah),hl		;6e07   ; pDibujo = pDibujoPieza
	call pinta		;6e0a   ; GOSUB pinta
	ld a,(0da33h)		;6e0d   ; azar: un byte al azar
	ld e,a			;6e10
	ld a,078h		;6e11
	cp e			;6e13
	jp nc,repite_una_5		;6e14   ; IF azar <= 120 GOTO repite_una_5
	call colorea_pieza		;6e17   ; GOSUB colorea_pieza
repite_una_5:
	ld hl,(0d0aeh)		;6e1a   ; L: la variable L
	inc hl			;6e1d
	ld (0d0aeh),hl		;6e1e   ; L = L + 1
	ld de,(0d0e2h)		;6e21   ; finL: el de L
	xor a			;6e25
	sbc hl,de		;6e26
	jp c,repite_una		;6e28   ; IF L < finL GOTO repite_una
	ret			;6e2b   ; RETURN

; ----------------------------------------------------------------------
; DATOS salidaBasic: jp 0xD178: el final del programa compilado, para volver
;   al BASIC. No se llega nunca
;   0x6e2c..0x6e2f  (3 bytes)
DATA_salidaBasic:
	defb 0c3h,078h,0d1h	; 6e2c

; ----------------------------------------------------------------------
; DATOS resto_6e2f: El final de un dibujo de otra version
;   0x6e2f..0x6e5e  (47 bytes)
DATA_resto_6e2f:
	defb 000h,0c0h,0f8h,01fh,003h,0c0h,0f8h,01fh,001h,080h,0fch,03fh,000h,000h,0feh,07fh	; 6e2f  ...........?....
	defb 000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh	; 6e3f  ................
	defb 000h,000h,0ffh,0ffh,010h,004h,000h,000h,0fch,03fh,003h,0c0h,0f0h,00fh,00fh	; 6e4f  .........?.....

; ----------------------------------------------------------------------
; DATOS dibujosProtagonista: Ocho dibujos de 24 lineas x 6 medios caracteres:
;   tres pasos y agachado, a la derecha y a la izquierda
;   0x6e5e..0x72ee  (1168 bytes)
DATA_dibujosProtagonista:
	defb 018h,006h	; 6e5e
	defb 000h,01eh,000h,0feh,000h,07fh	; 6e60
	defb 000h,02fh,000h,0fch,000h,03fh	; 6e66
	defb 001h,0b8h,000h,0f0h,000h,03fh	; 6e6c
	defb 002h,019h,000h,0e0h,000h,03fh	; 6e72
	defb 00eh,0efh,000h,0c0h,000h,03fh	; 6e78
	defb 009h,0eeh,000h,0c0h,000h,07fh	; 6e7e
	defb 00bh,051h,000h,0c0h,000h,03fh	; 6e84
	defb 007h,0bfh,080h,0e0h,000h,01bh	; 6e8a
	defb 007h,07bh,080h,0e0h,000h,000h	; 6e90
	defb 00eh,048h,004h,0c0h,000h,000h	; 6e96
	defb 007h,0b7h,0ffh,0e0h,000h,000h	; 6e9c
	defb 001h,0a0h,0b0h,0f0h,000h,000h	; 6ea2
	defb 004h,01dh,080h,0e0h,000h,000h	; 6ea8
	defb 005h,068h,040h,0e0h,000h,00fh	; 6eae
	defb 003h,07ah,0c0h,0f0h,000h,00fh	; 6eb4
	defb 000h,033h,080h,0f8h,000h,00fh	; 6eba
	defb 000h,0c1h,060h,0fch,000h,007h	; 6ec0
	defb 001h,0e0h,0f0h,0f0h,004h,003h	; 6ec6
	defb 002h,0c0h,060h,0e0h,00eh,007h	; 6ecc
	defb 007h,000h,080h,0c0h,01ch,007h	; 6ed2
	defb 00fh,000h,0e0h,080h,03ch,007h	; 6ed8
	defb 01ch,001h,0c0h,080h,0f8h,00fh	; 6ede
	defb 00eh,001h,0c0h,0c0h,0f8h,007h	; 6ee4
	defb 003h,001h,0f0h,0e0h,078h,003h	; 6eea
	defb 018h,006h,000h,000h,000h,0ffh	; 6ef0
	defb 0c0h,0ffh,000h,01eh,000h,0feh	; 6ef6
	defb 000h,07fh,000h,02fh,000h,0fch	; 6efc
	defb 000h,03fh,001h,0b8h,000h,0f0h	; 6f02
	defb 000h,03fh,002h,019h,000h,0e0h	; 6f08
	defb 000h,03fh,00eh,0efh,000h,0c0h	; 6f0e
	defb 000h,03fh,009h,0eeh,000h,0c0h	; 6f14
	defb 000h,07fh,00bh,051h,000h,0c0h	; 6f1a
	defb 000h,03fh,007h,0bfh,080h,0e0h	; 6f20
	defb 000h,01bh,007h,07bh,080h,0e0h	; 6f26
	defb 000h,000h,00eh,048h,004h,0c0h	; 6f2c
	defb 000h,000h,007h,0b7h,0ffh,0e0h	; 6f32
	defb 000h,000h,001h,0ach,0b0h,0e0h	; 6f38
	defb 000h,000h,004h,01bh,080h,0e0h	; 6f3e
	defb 000h,000h,005h,07ah,000h,0e0h	; 6f44
	defb 000h,00fh,003h,075h,000h,0f0h	; 6f4a
	defb 000h,03fh,000h,02dh,000h,0f8h	; 6f50
	defb 000h,03fh,000h,05eh,000h,0fch	; 6f56
	defb 000h,07fh,000h,0eeh,000h,0fch	; 6f5c
	defb 000h,07fh,000h,054h,000h,0feh	; 6f62
	defb 000h,0ffh,000h,038h,000h,0ffh	; 6f68
	defb 001h,0ffh,000h,070h,000h,0feh	; 6f6e
	defb 001h,0ffh,000h,03ch,000h,0ffh	; 6f74
	defb 000h,0ffh,000h,00eh,000h,0ffh	; 6f7a
	defb 080h,07fh,018h,006h,000h,01eh	; 6f80
	defb 000h,0feh,000h,07fh,000h,02fh	; 6f86
	defb 000h,0fch,000h,03fh,001h,0b8h	; 6f8c
	defb 000h,0f0h,000h,03fh,002h,019h	; 6f92
	defb 000h,0e0h,000h,03fh,00eh,0efh	; 6f98
	defb 000h,0c0h,000h,03fh,009h,0eeh	; 6f9e
	defb 000h,0c0h,000h,07fh,00bh,051h	; 6fa4
	defb 000h,0c0h,000h,03fh,007h,0bfh	; 6faa
	defb 080h,0e0h,000h,01bh,007h,07bh	; 6fb0
	defb 080h,0e0h,000h,000h,00eh,048h	; 6fb6
	defb 004h,0c0h,000h,000h,007h,0b7h	; 6fbc
	defb 0ffh,0e0h,000h,000h,001h,0a0h	; 6fc2
	defb 0b0h,0e0h,000h,000h,004h,01dh	; 6fc8
	defb 080h,0e0h,000h,000h,005h,068h	; 6fce
	defb 000h,0e0h,000h,00fh,003h,079h	; 6fd4
	defb 080h,0f0h,000h,00fh,000h,032h	; 6fda
	defb 0e0h,0f8h,000h,007h,000h,009h	; 6fe0
	defb 0f0h,0fch,080h,003h,000h,038h	; 6fe6
	defb 0f0h,0ffh,000h,003h,000h,038h	; 6fec
	defb 060h,0feh,000h,007h,000h,0d0h	; 6ff2
	defb 0c0h,0fch,000h,007h,000h,0e1h	; 6ff8
	defb 060h,0fch,000h,003h,001h,0c0h	; 6ffe
	defb 0f8h,0f8h,00ch,001h,001h,080h	; 7004
	defb 000h,0f8h,00eh,003h,003h,0e0h	; 700a
	defb 000h,0f0h,007h,007h,018h,006h	; 7010
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 7016
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 701c
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 7022
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 7028
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 702e
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 7034
	defb 000h,000h,000h,0ffh,0e1h,0ffh	; 703a
	defb 000h,000h,000h,0feh,000h,0ffh	; 7040
	defb 000h,01eh,000h,0fch,000h,07fh	; 7046
	defb 001h,0afh,000h,0f0h,000h,03fh	; 704c
	defb 002h,038h,000h,0e0h,000h,03fh	; 7052
	defb 00eh,0d9h,000h,0c0h,000h,03fh	; 7058
	defb 009h,0efh,000h,0c0h,000h,03fh	; 705e
	defb 00bh,06eh,000h,0c0h,000h,03bh	; 7064
	defb 007h,0d1h,080h,0e0h,000h,000h	; 706a
	defb 007h,038h,004h,0e0h,000h,000h	; 7070
	defb 00eh,04fh,0ffh,0c0h,000h,000h	; 7076
	defb 007h,0b5h,030h,0e0h,000h,000h	; 707c
	defb 001h,0afh,0c0h,0f0h,000h,000h	; 7082
	defb 000h,01bh,0c0h,0f8h,000h,00fh	; 7088
	defb 001h,078h,0e0h,0f8h,000h,007h	; 708e
	defb 003h,075h,0e0h,0f0h,000h,007h	; 7094
	defb 007h,0ach,0c0h,0e0h,000h,007h	; 709a
	defb 004h,0d9h,0f0h,0e0h,000h,003h	; 70a0
	defb 018h,006h,000h,078h,000h,0feh	; 70a6
	defb 000h,07fh,000h,0f4h,000h,0fch	; 70ac
	defb 000h,03fh,000h,01dh,080h,0fch	; 70b2
	defb 000h,00fh,000h,098h,040h,0fch	; 70b8
	defb 000h,007h,000h,0f7h,070h,0fch	; 70be
	defb 000h,003h,000h,077h,090h,0feh	; 70c4
	defb 000h,003h,000h,08ah,0d0h,0fch	; 70ca
	defb 000h,003h,001h,0fdh,0e0h,0d8h	; 70d0
	defb 000h,007h,001h,0deh,0e0h,000h	; 70d6
	defb 000h,007h,020h,012h,070h,000h	; 70dc
	defb 000h,003h,0ffh,0edh,0e0h,000h	; 70e2
	defb 000h,007h,00dh,005h,080h,000h	; 70e8
	defb 000h,00fh,001h,0b8h,020h,000h	; 70ee
	defb 000h,007h,002h,016h,0a0h,0f0h	; 70f4
	defb 000h,007h,003h,05eh,0c0h,0f0h	; 70fa
	defb 000h,00fh,001h,0cch,000h,0f0h	; 7100
	defb 000h,01fh,006h,083h,000h,0e0h	; 7106
	defb 000h,03fh,00fh,007h,080h,0c0h	; 710c
	defb 020h,00fh,006h,003h,040h,0e0h	; 7112
	defb 070h,007h,001h,000h,0e0h,0e0h	; 7118
	defb 038h,003h,007h,000h,0f0h,0e0h	; 711e
	defb 03ch,001h,003h,080h,038h,0f0h	; 7124
	defb 01fh,001h,003h,080h,070h,0e0h	; 712a
	defb 01fh,003h,00fh,080h,0c0h,0c0h	; 7130
	defb 01eh,007h,018h,006h,000h,000h	; 7136
	defb 000h,0ffh,003h,0ffh,000h,078h	; 713c
	defb 000h,0feh,000h,07fh,000h,0f4h	; 7142
	defb 000h,0fch,000h,03fh,000h,01dh	; 7148
	defb 080h,0fch,000h,00fh,000h,098h	; 714e
	defb 040h,0fch,000h,007h,000h,0f7h	; 7154
	defb 070h,0fch,000h,003h,000h,077h	; 715a
	defb 090h,0feh,000h,003h,000h,08ah	; 7160
	defb 0d0h,0fch,000h,003h,001h,0fdh	; 7166
	defb 0e0h,0d8h,000h,007h,001h,0deh	; 716c
	defb 0e0h,000h,000h,007h,020h,012h	; 7172
	defb 070h,000h,000h,003h,0ffh,0edh	; 7178
	defb 0e0h,000h,000h,007h,00dh,035h	; 717e
	defb 080h,000h,000h,007h,001h,0d8h	; 7184
	defb 020h,000h,000h,007h,000h,05eh	; 718a
	defb 0a0h,0f0h,000h,007h,000h,0aeh	; 7190
	defb 0c0h,0fch,000h,00fh,000h,0b4h	; 7196
	defb 000h,0fch,000h,01fh,000h,07ah	; 719c
	defb 000h,0feh,000h,03fh,000h,077h	; 71a2
	defb 000h,0feh,000h,03fh,000h,02ah	; 71a8
	defb 000h,0ffh,000h,07fh,000h,01ch	; 71ae
	defb 000h,0ffh,080h,0ffh,000h,00eh	; 71b4
	defb 000h,0ffh,080h,07fh,000h,03ch	; 71ba
	defb 000h,0ffh,000h,0ffh,000h,070h	; 71c0
	defb 000h,0feh,001h,0ffh,018h,006h	; 71c6
	defb 000h,078h,000h,0feh,000h,07fh	; 71cc
	defb 000h,0f4h,000h,0fch,000h,03fh	; 71d2
	defb 000h,01dh,080h,0fch,000h,00fh	; 71d8
	defb 000h,098h,040h,0fch,000h,007h	; 71de
	defb 000h,0f7h,070h,0fch,000h,003h	; 71e4
	defb 000h,077h,090h,0feh,000h,003h	; 71ea
	defb 000h,08ah,0d0h,0fch,000h,003h	; 71f0
	defb 001h,0fdh,0e0h,0d8h,000h,007h	; 71f6
	defb 001h,0deh,0e0h,000h,000h,007h	; 71fc
	defb 020h,012h,070h,000h,000h,003h	; 7202
	defb 0ffh,0edh,0e0h,000h,000h,007h	; 7208
	defb 00dh,005h,080h,000h,000h,007h	; 720e
	defb 001h,0b8h,020h,000h,000h,007h	; 7214
	defb 000h,016h,0a0h,0f0h,000h,007h	; 721a
	defb 001h,09eh,0c0h,0f0h,000h,00fh	; 7220
	defb 007h,04ch,000h,0e0h,000h,01fh	; 7226
	defb 00fh,090h,000h,0c0h,001h,03fh	; 722c
	defb 00fh,01ch,000h,0c0h,000h,0ffh	; 7232
	defb 006h,01ch,000h,0e0h,000h,07fh	; 7238
	defb 003h,00bh,000h,0e0h,000h,03fh	; 723e
	defb 006h,087h,000h,0c0h,000h,03fh	; 7244
	defb 01fh,003h,080h,080h,030h,01fh	; 724a
	defb 000h,001h,080h,0c0h,070h,01fh	; 7250
	defb 000h,007h,0c0h,0e0h,0e0h,00fh	; 7256
	defb 018h,006h,000h,000h,000h,0ffh	; 725c
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; 7262
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; 7268
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; 726e
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; 7274
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; 727a
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; 7280
	defb 087h,0ffh,000h,000h,000h,0ffh	; 7286
	defb 000h,07fh,000h,078h,000h,0feh	; 728c
	defb 000h,03fh,000h,0f5h,080h,0fch	; 7292
	defb 000h,00fh,000h,01ch,040h,0fch	; 7298
	defb 000h,007h,000h,09bh,070h,0fch	; 729e
	defb 000h,003h,000h,0f7h,090h,0fch	; 72a4
	defb 000h,003h,000h,076h,0d0h,0dch	; 72aa
	defb 000h,003h,001h,08bh,0e0h,000h	; 72b0
	defb 000h,007h,020h,01ch,0e0h,000h	; 72b6
	defb 000h,007h,0ffh,0f2h,070h,000h	; 72bc
	defb 000h,003h,00ch,0adh,0e0h,000h	; 72c2
	defb 000h,007h,003h,0f5h,080h,000h	; 72c8
	defb 000h,00fh,003h,0d8h,000h,0f0h	; 72ce
	defb 000h,01fh,007h,01eh,080h,0e0h	; 72d4
	defb 000h,01fh,007h,0aeh,0c0h,0e0h	; 72da
	defb 000h,00fh,003h,035h,0e0h,0e0h	; 72e0
	defb 000h,007h,00fh,09bh,020h,0c0h	; 72e6
	defb 000h,007h	; 72ec

; ----------------------------------------------------------------------
; DATOS dibujosTrepando: Dos de espaldas, trepando
;   0x72ee..0x7412  (292 bytes)
DATA_dibujosTrepando:
	defb 018h,006h	; 72ee
	defb 000h,03ch,000h,0ffh,081h,0ffh	; 72f0
	defb 000h,07eh,000h,0f7h,000h,0ffh	; 72f6
	defb 008h,07eh,000h,0c3h,000h,0ffh	; 72fc
	defb 028h,040h,000h,083h,000h,07fh	; 7302
	defb 038h,036h,080h,083h,000h,03fh	; 7308
	defb 01ch,049h,000h,0c0h,000h,03fh	; 730e
	defb 01fh,077h,040h,0c0h,000h,01fh	; 7314
	defb 00fh,077h,060h,0e0h,000h,00bh	; 731a
	defb 007h,077h,074h,0f0h,000h,001h	; 7320
	defb 001h,077h,03eh,0f8h,000h,000h	; 7326
	defb 000h,022h,01eh,0fch,000h,000h	; 732c
	defb 000h,077h,00ch,0fch,000h,021h	; 7332
	defb 001h,077h,000h,0f8h,000h,013h	; 7338
	defb 003h,077h,040h,0f0h,000h,00fh	; 733e
	defb 007h,008h,060h,0e0h,000h,007h	; 7344
	defb 007h,0c1h,0e0h,0e0h,000h,007h	; 734a
	defb 007h,000h,0f0h,0e0h,014h,003h	; 7350
	defb 002h,040h,0f0h,0f0h,00ch,003h	; 7356
	defb 001h,0c0h,060h,0f8h,00eh,007h	; 735c
	defb 001h,0c0h,0c0h,0f8h,00ch,00fh	; 7362
	defb 003h,0e1h,080h,0f0h,000h,00fh	; 7368
	defb 000h,001h,0e0h,0f8h,008h,007h	; 736e
	defb 000h,001h,0d0h,0fch,018h,003h	; 7374
	defb 000h,001h,0e0h,0ffh,0f8h,007h	; 737a
	defb 018h,006h,000h,03ch,000h,0ffh	; 7380
	defb 081h,0ffh,000h,07eh,000h,0ffh	; 7386
	defb 000h,0efh,000h,07eh,010h,0ffh	; 738c
	defb 000h,0c3h,000h,002h,014h,0feh	; 7392
	defb 000h,0c1h,001h,06ch,01ch,0fch	; 7398
	defb 000h,0c1h,000h,092h,038h,0fch	; 739e
	defb 000h,003h,002h,0eeh,0f8h,0f8h	; 73a4
	defb 000h,003h,006h,0eeh,0f0h,0d0h	; 73aa
	defb 000h,007h,02eh,0eeh,0e0h,080h	; 73b0
	defb 000h,00fh,07ch,0eeh,080h,000h	; 73b6
	defb 000h,01fh,078h,044h,000h,000h	; 73bc
	defb 000h,03fh,030h,0eeh,000h,084h	; 73c2
	defb 000h,03fh,000h,0eeh,080h,0c8h	; 73c8
	defb 000h,01fh,002h,0eeh,0c0h,0f0h	; 73ce
	defb 000h,00fh,006h,010h,0e0h,0e0h	; 73d4
	defb 000h,007h,007h,083h,0e0h,0e0h	; 73da
	defb 000h,007h,00fh,000h,0e0h,0c0h	; 73e0
	defb 028h,007h,00fh,002h,040h,0c0h	; 73e6
	defb 030h,00fh,006h,003h,080h,0e0h	; 73ec
	defb 070h,01fh,003h,003h,080h,0f0h	; 73f2
	defb 030h,01fh,001h,087h,0c0h,0f0h	; 73f8
	defb 000h,00fh,007h,080h,000h,0e0h	; 73fe
	defb 010h,01fh,00bh,080h,000h,0c0h	; 7404
	defb 018h,03fh,007h,080h,000h,0e0h	; 740a
	defb 01fh,0ffh	; 7410

; ----------------------------------------------------------------------
; DATOS dibujosDisparo: El disparo sencillo y el doble (8 x 2)
;   0x7412..0x7436  (36 bytes)
DATA_dibujosDisparo:
	defb 008h,002h	; 7412
	defb 000h,0ffh	; 7414
	defb 000h,0b3h	; 7416
	defb 00ch,040h	; 7418
	defb 0b7h,000h	; 741a
	defb 008h,040h	; 741c
	defb 000h,0f5h	; 741e
	defb 000h,0ffh	; 7420
	defb 000h,0ffh	; 7422
	defb 008h,002h	; 7424
	defb 000h,0e7h	; 7426
	defb 000h,0c3h	; 7428
	defb 018h,081h	; 742a
	defb 03ch,000h	; 742c
	defb 03ch,000h	; 742e
	defb 018h,081h	; 7430
	defb 000h,0c3h	; 7432
	defb 000h,0e7h	; 7434

; ----------------------------------------------------------------------
; DATOS dibujoBala: La bala de los que vuelan
;   0x7436..0x7448  (18 bytes)
DATA_dibujoBala:
	defb 008h,002h	; 7436
	defb 000h,0dbh	; 7438
	defb 000h,081h	; 743a
	defb 024h,000h	; 743c
	defb 018h,081h	; 743e
	defb 018h,081h	; 7440
	defb 024h,000h	; 7442
	defb 000h,081h	; 7444
	defb 000h,0dbh	; 7446

; ----------------------------------------------------------------------
; DATOS dibujoGranada: La granada
;   0x7448..0x745a  (18 bytes)
DATA_dibujoGranada:
	defb 008h,002h	; 7448
	defb 034h,000h	; 744a
	defb 000h,081h	; 744c
	defb 034h,000h	; 744e
	defb 000h,081h	; 7450
	defb 034h,000h	; 7452
	defb 000h,081h	; 7454
	defb 034h,000h	; 7456
	defb 000h,081h	; 7458

; ----------------------------------------------------------------------
; DATOS dibujoTiro: El tiro apuntado; tambien es la bala del mono (0x6E5E +
;   1496 + 36)
;   0x745a..0x746c  (18 bytes)
DATA_dibujoTiro:
	defb 008h,002h	; 745a
	defb 000h,0bdh	; 745c
	defb 042h,008h	; 745e
	defb 034h,081h	; 7460
	defb 01ch,0c1h	; 7462
	defb 038h,083h	; 7464
	defb 02ch,081h	; 7466
	defb 042h,010h	; 7468
	defb 000h,0bdh	; 746a

; ----------------------------------------------------------------------
; DATOS dibujosExplosion: Cuatro dibujos de 16 x 4: el circulo pequeno, el
;   grande y las dos estrellas. Los trozos de la granada son los dos primeros
;   0x746c..0x7574  (264 bytes)
DATA_dibujosExplosion:
	defb 010h,004h	; 746c
	defb 000h,000h,0ffh,0ffh	; 746e
	defb 000h,000h,0ffh,0ffh	; 7472
	defb 000h,000h,0ffh,0ffh	; 7476
	defb 000h,000h,0ffh,0ffh	; 747a
	defb 000h,000h,0ffh,0ffh	; 747e
	defb 000h,000h,0feh,07fh	; 7482
	defb 001h,080h,0fch,03fh	; 7486
	defb 003h,0c0h,0f8h,01fh	; 748a
	defb 003h,0c0h,0f8h,01fh	; 748e
	defb 001h,080h,0fch,03fh	; 7492
	defb 000h,000h,0feh,07fh	; 7496
	defb 000h,000h,0ffh,0ffh	; 749a
	defb 000h,000h,0ffh,0ffh	; 749e
	defb 000h,000h,0ffh,0ffh	; 74a2
	defb 000h,000h,0ffh,0ffh	; 74a6
	defb 000h,000h,0ffh,0ffh	; 74aa
	defb 010h,004h,000h,000h	; 74ae
	defb 0fch,03fh,003h,0c0h	; 74b2
	defb 0f0h,00fh,00fh,0f0h	; 74b6
	defb 0e0h,007h,01fh,0f8h	; 74ba
	defb 0c0h,003h,03fh,0fch	; 74be
	defb 080h,001h,03fh,0fch	; 74c2
	defb 080h,001h,07fh,0feh	; 74c6
	defb 000h,000h,07fh,0feh	; 74ca
	defb 000h,000h,07fh,0feh	; 74ce
	defb 000h,000h,07fh,0feh	; 74d2
	defb 000h,000h,03fh,0fch	; 74d6
	defb 080h,001h,03fh,0fch	; 74da
	defb 080h,001h,01fh,0f8h	; 74de
	defb 0c0h,003h,00fh,0f0h	; 74e2
	defb 0e0h,007h,003h,0c0h	; 74e6
	defb 0f0h,00fh,000h,000h	; 74ea
	defb 0fch,03fh,010h,004h	; 74ee
	defb 000h,000h,0ffh,0ffh	; 74f2
	defb 000h,000h,0ffh,07fh	; 74f6
	defb 000h,080h,0feh,03fh	; 74fa
	defb 000h,000h,0ffh,07fh	; 74fe
	defb 000h,080h,0fch,01fh	; 7502
	defb 002h,0a0h,0f8h,00fh	; 7506
	defb 001h,0c0h,0e4h,00bh	; 750a
	defb 01bh,0f4h,0c0h,001h	; 750e
	defb 001h,0c0h,0e4h,00bh	; 7512
	defb 002h,0a0h,0f8h,00fh	; 7516
	defb 004h,080h,0f0h,01fh	; 751a
	defb 000h,000h,0fbh,07fh	; 751e
	defb 000h,080h,0feh,03fh	; 7522
	defb 000h,000h,0ffh,07fh	; 7526
	defb 000h,000h,0ffh,0ffh	; 752a
	defb 000h,000h,0ffh,0ffh	; 752e
	defb 010h,004h,000h,080h	; 7532
	defb 0feh,07fh,000h,000h	; 7536
	defb 0ffh,07fh,000h,080h	; 753a
	defb 0f6h,037h,008h,088h	; 753e
	defb 0e2h,023h,004h,090h	; 7542
	defb 0f0h,007h,003h,060h	; 7546
	defb 0f8h,00fh,003h,0e0h	; 754a
	defb 090h,002h,06fh,0ddh	; 754e
	defb 000h,000h,003h,0e0h	; 7552
	defb 090h,002h,002h,0a0h	; 7556
	defb 0f8h,00fh,000h,090h	; 755a
	defb 0f4h,007h,008h,080h	; 755e
	defb 0e2h,02fh,000h,000h	; 7562
	defb 0f7h,07fh,000h,080h	; 7566
	defb 0feh,03fh,000h,080h	; 756a
	defb 0feh,03fh,000h,000h	; 756e
	defb 0ffh,07fh	; 7572

; ----------------------------------------------------------------------
; DATOS piezasPantallas: Las piezas de las veinte pantallas, seguidas. Cuatro
;   bytes (Y, X, dos veces el numero del dibujo, clase) o seis si se repite
;   0x7574..0x7d6d  (2041 bytes)
DATA_piezasPantallas:
	defb 000h,000h,03ah,0fdh	; 7574
	defb 002h,000h,000h,018h	; 7578
	defb 03ah,0fdh,002h,000h	; 757c
	defb 000h,030h,03ah,0fdh	; 7580
	defb 002h,000h,028h,000h	; 7584
	defb 044h,0feh,007h,001h	; 7588
	defb 060h,000h,03ah,0fdh	; 758c
	defb 002h,001h,060h,018h	; 7590
	defb 03ah,0fdh,002h,001h	; 7594
	defb 060h,030h,03ah,0fdh	; 7598
	defb 002h,001h,000h,012h	; 759c
	defb 02ah,000h,000h,02ah	; 75a0
	defb 02ah,000h,000h,022h	; 75a4
	defb 042h,000h,000h,00ah	; 75a8
	defb 042h,000h,060h,00ah	; 75ac
	defb 042h,001h,060h,022h	; 75b0
	defb 042h,001h,060h,02ah	; 75b4
	defb 02ah,001h,060h,012h	; 75b8
	defb 02ah,001h,010h,017h	; 75bc
	defb 03eh,0feh,00ah,000h	; 75c0
	defb 010h,02fh,03eh,0feh	; 75c4
	defb 00ah,000h,040h,046h	; 75c8
	defb 044h,000h,000h,064h	; 75cc
	defb 000h,000h,000h,0feh	; 75d0
	defb 042h,000h,000h,006h	; 75d4
	defb 02ah,000h,060h,0feh	; 75d8
	defb 042h,001h,060h,006h	; 75dc
	defb 02ah,001h,000h,00ch	; 75e0
	defb 03ah,0fdh,002h,000h	; 75e4
	defb 060h,00ch,03ah,0fdh	; 75e8
	defb 002h,001h,038h,036h	; 75ec
	defb 02ah,001h,038h,02eh	; 75f0
	defb 042h,001h,060h,016h	; 75f4
	defb 042h,001h,060h,01eh	; 75f8
	defb 02ah,001h,038h,024h	; 75fc
	defb 03ah,0fdh,002h,001h	; 7600
	defb 038h,022h,040h,0feh	; 7604
	defb 005h,001h,000h,016h	; 7608
	defb 042h,000h,000h,01eh	; 760c
	defb 02ah,000h,000h,024h	; 7610
	defb 03ah,0fdh,002h,000h	; 7614
	defb 000h,036h,02ah,000h	; 7618
	defb 000h,02eh,042h,000h	; 761c
	defb 010h,00bh,03eh,0feh	; 7620
	defb 00ah,000h,010h,023h	; 7624
	defb 03eh,0feh,005h,000h	; 7628
	defb 018h,046h,044h,000h	; 762c
	defb 060h,003h,014h,001h	; 7630
	defb 060h,0f8h,006h,001h	; 7634
	defb 038h,000h,03ah,0fdh	; 7638
	defb 002h,001h,000h,000h	; 763c
	defb 03ah,0fdh,002h,000h	; 7640
	defb 000h,018h,03ah,0fdh	; 7644
	defb 002h,000h,000h,030h	; 7648
	defb 03ah,0fdh,002h,000h	; 764c
	defb 000h,012h,02ah,000h	; 7650
	defb 000h,02ah,02ah,000h	; 7654
	defb 000h,022h,042h,000h	; 7658
	defb 000h,00ah,042h,000h	; 765c
	defb 010h,017h,03eh,0feh	; 7660
	defb 00ch,000h,010h,02fh	; 7664
	defb 03eh,0feh,00ch,000h	; 7668
	defb 000h,064h,044h,000h	; 766c
	defb 038h,0f8h,006h,001h	; 7670
	defb 000h,0feh,042h,000h	; 7674
	defb 000h,004h,044h,0feh	; 7678
	defb 003h,000h,010h,004h	; 767c
	defb 042h,000h,010h,00ch	; 7680
	defb 02ah,000h,058h,006h	; 7684
	defb 03ah,0fdh,002h,001h	; 7688
	defb 058h,01eh,03ah,0fdh	; 768c
	defb 002h,001h,058h,036h	; 7690
	defb 03ah,001h,010h,012h	; 7694
	defb 03ah,0fdh,002h,000h	; 7698
	defb 010h,02ah,03ah,0fdh	; 769c
	defb 002h,000h,010h,024h	; 76a0
	defb 02ah,000h,010h,01ch	; 76a4
	defb 042h,000h,010h,034h	; 76a8
	defb 042h,000h,058h,018h	; 76ac
	defb 02ah,001h,058h,000h	; 76b0
	defb 02ah,001h,058h,030h	; 76b4
	defb 02ah,001h,058h,010h	; 76b8
	defb 042h,001h,058h,028h	; 76bc
	defb 042h,001h,020h,011h	; 76c0
	defb 03eh,0feh,007h,000h	; 76c4
	defb 020h,029h,03eh,0feh	; 76c8
	defb 007h,000h,040h,030h	; 76cc
	defb 046h,000h,032h,046h	; 76d0
	defb 044h,000h,000h,064h	; 76d4
	defb 044h,000h,058h,0f8h	; 76d8
	defb 006h,001h,010h,000h	; 76dc
	defb 02ah,000h,058h,000h	; 76e0
	defb 03ch,001h,010h,006h	; 76e4
	defb 03ah,0fdh,002h,000h	; 76e8
	defb 058h,004h,042h,001h	; 76ec
	defb 058h,00ch,02ah,001h	; 76f0
	defb 010h,010h,042h,000h	; 76f4
	defb 010h,018h,02ah,000h	; 76f8
	defb 010h,01eh,03ah,0fdh	; 76fc
	defb 002h,000h,048h,012h	; 7700
	defb 03ah,0fdh,002h,001h	; 7704
	defb 048h,01ch,042h,001h	; 7708
	defb 048h,024h,02ah,001h	; 770c
	defb 048h,02ah,044h,0feh	; 7710
	defb 005h,001h,010h,028h	; 7714
	defb 042h,000h,010h,030h	; 7718
	defb 044h,0feh,002h,001h	; 771c
	defb 030h,022h,046h,000h	; 7720
	defb 020h,01dh,03eh,0feh	; 7724
	defb 005h,000h,020h,005h	; 7728
	defb 03eh,0feh,007h,000h	; 772c
	defb 058h,0f8h,006h,001h	; 7730
	defb 048h,012h,040h,0feh	; 7734
	defb 002h,001h,050h,034h	; 7738
	defb 00eh,000h,048h,034h	; 773c
	defb 008h,000h,050h,02eh	; 7740
	defb 008h,000h,068h,02ch	; 7744
	defb 006h,0fch,002h,001h	; 7748
	defb 010h,002h,000h,000h	; 774c
	defb 008h,00ch,004h,000h	; 7750
	defb 010h,016h,002h,000h	; 7754
	defb 020h,032h,000h,000h	; 7758
	defb 048h,002h,00ch,000h	; 775c
	defb 050h,0f8h,00eh,000h	; 7760
	defb 038h,002h,008h,0ffh	; 7764
	defb 002h,000h,058h,00eh	; 7768
	defb 010h,000h,040h,012h	; 776c
	defb 008h,0ffh,002h,000h	; 7770
	defb 050h,01eh,00eh,000h	; 7774
	defb 050h,02ch,010h,000h	; 7778
	defb 040h,030h,008h,000h	; 777c
	defb 030h,036h,008h,0ffh	; 7780
	defb 002h,000h,068h,0f8h	; 7784
	defb 006h,001h,068h,000h	; 7788
	defb 006h,0fch,008h,001h	; 778c
	defb 000h,064h,044h,000h	; 7790
	defb 018h,000h,004h,000h	; 7794
	defb 020h,00ah,002h,000h	; 7798
	defb 048h,00ch,00ch,000h	; 779c
	defb 050h,002h,00eh,000h	; 77a0
	defb 058h,018h,010h,000h	; 77a4
	defb 040h,004h,008h,0ffh	; 77a8
	defb 002h,000h,030h,00ch	; 77ac
	defb 008h,0ffh,002h,000h	; 77b0
	defb 058h,020h,00eh,000h	; 77b4
	defb 058h,02eh,010h,000h	; 77b8
	defb 040h,01eh,008h,000h	; 77bc
	defb 040h,038h,008h,000h	; 77c0
	defb 068h,0f8h,006h,001h	; 77c4
	defb 068h,000h,006h,0fch	; 77c8
	defb 008h,001h,000h,064h	; 77cc
	defb 044h,000h,040h,024h	; 77d0
	defb 026h,0fch,003h,001h	; 77d4
	defb 040h,020h,024h,001h	; 77d8
	defb 028h,024h,046h,000h	; 77dc
	defb 000h,064h,044h,000h	; 77e0
	defb 008h,032h,000h,000h	; 77e4
	defb 028h,03ah,008h,0ffh	; 77e8
	defb 002h,000h,048h,020h	; 77ec
	defb 00ch,000h,058h,02ch	; 77f0
	defb 010h,000h,050h,000h	; 77f4
	defb 00eh,000h,050h,00eh	; 77f8
	defb 010h,000h,030h,01eh	; 77fc
	defb 008h,0ffh,002h,000h	; 7800
	defb 040h,002h,008h,000h	; 7804
	defb 040h,016h,008h,000h	; 7808
	defb 050h,038h,008h,000h	; 780c
	defb 068h,0f8h,006h,001h	; 7810
	defb 068h,000h,006h,0fch	; 7814
	defb 008h,001h,050h,064h	; 7818
	defb 008h,000h,008h,000h	; 781c
	defb 002h,000h,040h,0f8h	; 7820
	defb 026h,001h,040h,000h	; 7824
	defb 026h,0fch,008h,001h	; 7828
	defb 018h,020h,026h,0fch	; 782c
	defb 004h,001h,018h,01ch	; 7830
	defb 024h,001h,000h,064h	; 7834
	defb 044h,000h,000h,064h	; 7838
	defb 044h,000h,010h,022h	; 783c
	defb 028h,0feh,006h,004h	; 7840
	defb 038h,006h,028h,0feh	; 7844
	defb 006h,004h,048h,00eh	; 7848
	defb 00ch,000h,050h,004h	; 784c
	defb 00eh,000h,058h,01ah	; 7850
	defb 010h,000h,038h,01ah	; 7854
	defb 008h,0ffh,002h,000h	; 7858
	defb 050h,024h,00eh,000h	; 785c
	defb 050h,032h,010h,000h	; 7860
	defb 048h,006h,008h,000h	; 7864
	defb 040h,028h,008h,000h	; 7868
	defb 04ch,064h,008h,000h	; 786c
	defb 030h,00ah,008h,0ffh	; 7870
	defb 002h,000h,04dh,064h	; 7874
	defb 008h,000h,068h,0f8h	; 7878
	defb 006h,001h,068h,000h	; 787c
	defb 006h,0fch,008h,001h	; 7880
	defb 040h,000h,026h,001h	; 7884
	defb 040h,0f8h,026h,001h	; 7888
	defb 040h,008h,020h,001h	; 788c
	defb 018h,0f8h,026h,001h	; 7890
	defb 018h,000h,026h,0fch	; 7894
	defb 005h,001h,018h,028h	; 7898
	defb 020h,001h,040h,02ch	; 789c
	defb 026h,0fch,002h,001h	; 78a0
	defb 040h,028h,024h,001h	; 78a4
	defb 000h,064h,044h,000h	; 78a8
	defb 000h,064h,044h,000h	; 78ac
	defb 000h,064h,044h,000h	; 78b0
	defb 050h,064h,044h,000h	; 78b4
	defb 050h,000h,00eh,000h	; 78b8
	defb 050h,00eh,010h,000h	; 78bc
	defb 068h,0f8h,006h,001h	; 78c0
	defb 048h,064h,008h,000h	; 78c4
	defb 030h,016h,008h,0ffh	; 78c8
	defb 002h,000h,030h,02ch	; 78cc
	defb 008h,0ffh,002h,000h	; 78d0
	defb 048h,026h,008h,000h	; 78d4
	defb 068h,000h,006h,0fch	; 78d8
	defb 003h,001h,068h,014h	; 78dc
	defb 006h,001h,068h,01ch	; 78e0
	defb 038h,001h,040h,010h	; 78e4
	defb 008h,000h,040h,0f8h	; 78e8
	defb 026h,001h,040h,000h	; 78ec
	defb 026h,0fch,005h,001h	; 78f0
	defb 040h,028h,020h,001h	; 78f4
	defb 010h,012h,000h,000h	; 78f8
	defb 008h,01ch,004h,000h	; 78fc
	defb 010h,026h,002h,000h	; 7900
	defb 048h,036h,008h,000h	; 7904
	defb 000h,064h,044h,000h	; 7908
	defb 018h,028h,000h,000h	; 790c
	defb 068h,000h,036h,001h	; 7910
	defb 068h,0f8h,02eh,001h	; 7914
	defb 048h,014h,00ch,000h	; 7918
	defb 050h,00ah,00eh,000h	; 791c
	defb 058h,020h,010h,000h	; 7920
	defb 040h,034h,008h,0ffh	; 7924
	defb 002h,000h,030h,00eh	; 7928
	defb 008h,0ffh,002h,000h	; 792c
	defb 040h,022h,008h,0ffh	; 7930
	defb 002h,000h,048h,032h	; 7934
	defb 008h,000h,048h,004h	; 7938
	defb 008h,000h,046h,064h	; 793c
	defb 008h,000h,068h,002h	; 7940
	defb 006h,0fch,008h,001h	; 7944
	defb 010h,032h,004h,000h	; 7948
	defb 018h,000h,002h,000h	; 794c
	defb 008h,014h,000h,000h	; 7950
	defb 000h,01eh,004h,000h	; 7954
	defb 008h,028h,002h,000h	; 7958
	defb 048h,004h,008h,0ffh	; 795c
	defb 002h,000h,058h,00ch	; 7960
	defb 00eh,000h,058h,01ah	; 7964
	defb 010h,000h,050h,022h	; 7968
	defb 00ch,000h,060h,030h	; 796c
	defb 010h,000h,038h,02eh	; 7970
	defb 008h,0ffh,002h,000h	; 7974
	defb 050h,036h,008h,000h	; 7978
	defb 050h,038h,008h,000h	; 797c
	defb 030h,00eh,008h,0ffh	; 7980
	defb 002h,000h,068h,0f8h	; 7984
	defb 006h,001h,068h,000h	; 7988
	defb 006h,0fch,002h,001h	; 798c
	defb 068h,00eh,006h,001h	; 7990
	defb 068h,016h,038h,001h	; 7994
	defb 058h,022h,00eh,000h	; 7998
	defb 058h,030h,010h,000h	; 799c
	defb 038h,002h,008h,0ffh	; 79a0
	defb 002h,000h,040h,024h	; 79a4
	defb 008h,0ffh,002h,000h	; 79a8
	defb 048h,008h,008h,000h	; 79ac
	defb 048h,064h,008h,000h	; 79b0
	defb 050h,034h,01eh,000h	; 79b4
	defb 040h,035h,01ah,000h	; 79b8
	defb 010h,035h,018h,000h	; 79bc
	defb 008h,035h,022h,000h	; 79c0
	defb 00ah,064h,022h,000h	; 79c4
	defb 020h,012h,000h,000h	; 79c8
	defb 018h,01ch,004h,000h	; 79cc
	defb 020h,026h,002h,000h	; 79d0
	defb 068h,010h,006h,0fch	; 79d4
	defb 002h,001h,000h,064h	; 79d8
	defb 044h,000h,068h,034h	; 79dc
	defb 006h,001h,048h,064h	; 79e0
	defb 008h,000h,048h,012h	; 79e4
	defb 00ch,000h,058h,026h	; 79e8
	defb 00eh,000h,058h,034h	; 79ec
	defb 010h,000h,029h,064h	; 79f0
	defb 036h,0fch,002h,000h	; 79f4
	defb 059h,064h,036h,0fch	; 79f8
	defb 002h,000h,045h,064h	; 79fc
	defb 008h,000h,043h,064h	; 7a00
	defb 008h,000h,017h,064h	; 7a04
	defb 006h,000h,030h,00fh	; 7a08
	defb 01ah,0feh,004h,000h	; 7a0c
	defb 030h,003h,01ah,0feh	; 7a10
	defb 004h,000h,048h,007h	; 7a14
	defb 012h,000h,040h,002h	; 7a18
	defb 01eh,000h,040h,00eh	; 7a1c
	defb 01eh,000h,028h,003h	; 7a20
	defb 022h,000h,028h,00fh	; 7a24
	defb 022h,000h,068h,0f8h	; 7a28
	defb 006h,001h,048h,022h	; 7a2c
	defb 02eh,0fch,004h,001h	; 7a30
	defb 048h,020h,036h,001h	; 7a34
	defb 050h,026h,030h,0feh	; 7a38
	defb 002h,000h,050h,020h	; 7a3c
	defb 032h,000h,050h,02ah	; 7a40
	defb 034h,000h,04fh,064h	; 7a44
	defb 036h,0feh,002h,000h	; 7a48
	defb 04fh,064h,032h,000h	; 7a4c
	defb 020h,02ch,02eh,0fch	; 7a50
	defb 002h,001h,020h,02ah	; 7a54
	defb 036h,001h,068h,000h	; 7a58
	defb 006h,0fch,009h,001h	; 7a5c
	defb 018h,030h,028h,0feh	; 7a60
	defb 006h,004h,030h,026h	; 7a64
	defb 046h,000h,000h,064h	; 7a68
	defb 036h,000h,058h,00ah	; 7a6c
	defb 00eh,000h,058h,018h	; 7a70
	defb 010h,000h,040h,038h	; 7a74
	defb 008h,0ffh,002h,000h	; 7a78
	defb 037h,064h,036h,0ffh	; 7a7c
	defb 002h,000h,060h,0feh	; 7a80
	defb 030h,000h,047h,064h	; 7a84
	defb 008h,000h,041h,064h	; 7a88
	defb 036h,000h,048h,0f8h	; 7a8c
	defb 02eh,001h,048h,000h	; 7a90
	defb 02eh,0fch,006h,001h	; 7a94
	defb 048h,030h,038h,001h	; 7a98
	defb 050h,0feh,030h,000h	; 7a9c
	defb 050h,002h,034h,000h	; 7aa0
	defb 050h,01eh,030h,0feh	; 7aa4
	defb 002h,000h,050h,018h	; 7aa8
	defb 032h,000h,050h,022h	; 7aac
	defb 034h,000h,068h,0f8h	; 7ab0
	defb 006h,001h,068h,000h	; 7ab4
	defb 006h,0fch,006h,001h	; 7ab8
	defb 068h,02eh,038h,001h	; 7abc
	defb 020h,0f8h,02eh,001h	; 7ac0
	defb 020h,000h,02eh,0fch	; 7ac4
	defb 005h,001h,020h,026h	; 7ac8
	defb 038h,001h,028h,010h	; 7acc
	defb 030h,000h,038h,010h	; 7ad0
	defb 030h,000h,028h,00ah	; 7ad4
	defb 032h,000h,028h,014h	; 7ad8
	defb 034h,000h,000h,064h	; 7adc
	defb 036h,000h,000h,064h	; 7ae0
	defb 036h,000h,040h,026h	; 7ae4
	defb 028h,0feh,005h,004h	; 7ae8
	defb 028h,038h,02eh,001h	; 7aec
	defb 028h,036h,036h,001h	; 7af0
	defb 040h,00bh,012h,0fch	; 7af4
	defb 002h,000h,050h,022h	; 7af8
	defb 00ch,000h,05ah,064h	; 7afc
	defb 036h,000h,050h,01bh	; 7b00
	defb 01ah,000h,058h,01ah	; 7b04
	defb 01eh,000h,038h,01ah	; 7b08
	defb 01eh,000h,008h,01bh	; 7b0c
	defb 018h,000h,000h,01bh	; 7b10
	defb 022h,000h,050h,004h	; 7b14
	defb 01ch,000h,038h,006h	; 7b18
	defb 01eh,000h,030h,007h	; 7b1c
	defb 022h,000h,028h,0f8h	; 7b20
	defb 02eh,001h,028h,000h	; 7b24
	defb 02eh,0fch,009h,001h	; 7b28
	defb 030h,012h,030h,0feh	; 7b2c
	defb 004h,000h,030h,00ch	; 7b30
	defb 032h,000h,030h,016h	; 7b34
	defb 034h,000h,038h,036h	; 7b38
	defb 008h,0ffh,002h,000h	; 7b3c
	defb 050h,000h,008h,000h	; 7b40
	defb 048h,064h,008h,000h	; 7b44
	defb 04ch,064h,008h,000h	; 7b48
	defb 058h,026h,02eh,0fch	; 7b4c
	defb 003h,001h,058h,024h	; 7b50
	defb 036h,001h,030h,032h	; 7b54
	defb 030h,000h,040h,032h	; 7b58
	defb 030h,000h,030h,02ch	; 7b5c
	defb 032h,000h,030h,036h	; 7b60
	defb 034h,000h,048h,032h	; 7b64
	defb 030h,000h,000h,064h	; 7b68
	defb 036h,000h,008h,032h	; 7b6c
	defb 000h,000h,000h,000h	; 7b70
	defb 004h,000h,038h,010h	; 7b74
	defb 008h,0ffh,002h,000h	; 7b78
	defb 059h,064h,036h,0fch	; 7b7c
	defb 002h,000h,033h,064h	; 7b80
	defb 036h,0fch,002h,000h	; 7b84
	defb 008h,00ah,002h,000h	; 7b88
	defb 04fh,064h,036h,000h	; 7b8c
	defb 050h,01eh,01ch,000h	; 7b90
	defb 038h,020h,01eh,000h	; 7b94
	defb 008h,021h,018h,000h	; 7b98
	defb 000h,021h,022h,000h	; 7b9c
	defb 030h,006h,030h,000h	; 7ba0
	defb 040h,006h,030h,000h	; 7ba4
	defb 058h,036h,01eh,000h	; 7ba8
	defb 028h,037h,018h,000h	; 7bac
	defb 020h,037h,022h,000h	; 7bb0
	defb 020h,064h,036h,000h	; 7bb4
	defb 058h,0f8h,02eh,001h	; 7bb8
	defb 058h,000h,02eh,0fch	; 7bbc
	defb 009h,001h,060h,014h	; 7bc0
	defb 030h,000h,060h,02eh	; 7bc4
	defb 030h,000h,060h,032h	; 7bc8
	defb 034h,000h,060h,018h	; 7bcc
	defb 034h,000h,060h,028h	; 7bd0
	defb 032h,000h,060h,00eh	; 7bd4
	defb 032h,000h,028h,0f8h	; 7bd8
	defb 02eh,001h,028h,000h	; 7bdc
	defb 02eh,0fch,002h,001h	; 7be0
	defb 028h,010h,038h,001h	; 7be4
	defb 048h,006h,030h,000h	; 7be8
	defb 030h,000h,032h,000h	; 7bec
	defb 030h,00ah,034h,000h	; 7bf0
	defb 007h,064h,036h,000h	; 7bf4
	defb 038h,064h,036h,000h	; 7bf8
	defb 02fh,064h,036h,000h	; 7bfc
	defb 038h,02ah,02eh,0fch	; 7c00
	defb 003h,001h,038h,028h	; 7c04
	defb 036h,001h,000h,064h	; 7c08
	defb 036h,000h,000h,064h	; 7c0c
	defb 036h,000h,050h,01eh	; 7c10
	defb 00ch,000h,058h,014h	; 7c14
	defb 00eh,000h,060h,02ah	; 7c18
	defb 010h,000h,050h,034h	; 7c1c
	defb 008h,000h,008h,01ah	; 7c20
	defb 000h,000h,038h,0f8h	; 7c24
	defb 02eh,001h,038h,000h	; 7c28
	defb 02eh,0fch,005h,001h	; 7c2c
	defb 038h,028h,038h,001h	; 7c30
	defb 040h,01ch,030h,0feh	; 7c34
	defb 003h,000h,040h,016h	; 7c38
	defb 032h,000h,040h,020h	; 7c3c
	defb 034h,000h,05dh,064h	; 7c40
	defb 036h,0fch,002h,000h	; 7c44
	defb 058h,0f8h,02eh,001h	; 7c48
	defb 058h,000h,02eh,0fch	; 7c4c
	defb 002h,001h,058h,010h	; 7c50
	defb 038h,001h,030h,006h	; 7c54
	defb 028h,0feh,005h,004h	; 7c58
	defb 060h,000h,030h,000h	; 7c5c
	defb 000h,024h,004h,000h	; 7c60
	defb 008h,02eh,002h,000h	; 7c64
	defb 060h,004h,034h,000h	; 7c68
	defb 030h,038h,008h,0ffh	; 7c6c
	defb 002h,000h,048h,012h	; 7c70
	defb 008h,000h,058h,000h	; 7c74
	defb 00eh,000h,058h,00eh	; 7c78
	defb 010h,000h,050h,01eh	; 7c7c
	defb 012h,0fch,002h,000h	; 7c80
	defb 038h,032h,008h,0ffh	; 7c84
	defb 002h,000h,029h,064h	; 7c88
	defb 036h,0fch,002h,000h	; 7c8c
	defb 048h,012h,008h,000h	; 7c90
	defb 035h,064h,014h,0fch	; 7c94
	defb 002h,000h,048h,064h	; 7c98
	defb 036h,0fch,002h,000h	; 7c9c
	defb 048h,018h,01ch,000h	; 7ca0
	defb 030h,01ah,01eh,000h	; 7ca4
	defb 028h,01bh,022h,000h	; 7ca8
	defb 008h,0f2h,002h,000h	; 7cac
	defb 010h,00eh,000h,000h	; 7cb0
	defb 008h,018h,004h,000h	; 7cb4
	defb 010h,022h,002h,000h	; 7cb8
	defb 058h,02ah,01eh,000h	; 7cbc
	defb 028h,02bh,018h,000h	; 7cc0
	defb 008h,02ch,016h,000h	; 7cc4
	defb 00bh,064h,014h,000h	; 7cc8
	defb 048h,064h,014h,000h	; 7ccc
	defb 030h,064h,014h,000h	; 7cd0
	defb 028h,064h,014h,000h	; 7cd4
	defb 068h,0f8h,006h,001h	; 7cd8
	defb 068h,000h,006h,0fch	; 7cdc
	defb 009h,001h,041h,064h	; 7ce0
	defb 014h,000h,048h,064h	; 7ce4
	defb 014h,000h,048h,064h	; 7ce8
	defb 014h,000h,055h,064h	; 7cec
	defb 014h,0fch,002h,000h	; 7cf0
	defb 048h,01eh,00ch,000h	; 7cf4
	defb 058h,02ah,010h,000h	; 7cf8
	defb 050h,004h,00eh,000h	; 7cfc
	defb 050h,012h,010h,000h	; 7d00
	defb 048h,038h,008h,000h	; 7d04
	defb 01bh,064h,014h,000h	; 7d08
	defb 038h,034h,008h,0ffh	; 7d0c
	defb 002h,000h,043h,064h	; 7d10
	defb 014h,000h,042h,064h	; 7d14
	defb 014h,000h,068h,0f8h	; 7d18
	defb 006h,001h,068h,000h	; 7d1c
	defb 006h,0fch,009h,001h	; 7d20
	defb 000h,064h,014h,000h	; 7d24
	defb 028h,01ch,008h,0ffh	; 7d28
	defb 002h,000h,008h,064h	; 7d2c
	defb 014h,000h,008h,064h	; 7d30
	defb 014h,0fch,002h,000h	; 7d34
	defb 010h,064h,014h,000h	; 7d38
	defb 010h,064h,014h,0fch	; 7d3c
	defb 002h,000h,058h,064h	; 7d40
	defb 014h,000h,010h,064h	; 7d44
	defb 014h,000h,008h,064h	; 7d48
	defb 014h,000h,008h,064h	; 7d4c
	defb 014h,000h,008h,064h	; 7d50
	defb 014h,000h,010h,064h	; 7d54
	defb 014h,0fch,002h,000h	; 7d58
	defb 058h,064h,014h,000h	; 7d5c
	defb 010h,064h,014h,000h	; 7d60
	defb 038h,064h,014h,000h	; 7d64
	defb 058h,064h,014h,000h	; 7d68
	defb 000h	; 7d6c

; ----------------------------------------------------------------------
; DATOS resto_7d6d: Piezas sin pantalla
;   0x7d6d..0x7d76  (9 bytes)
DATA_resto_7d6d:
	defb 064h,000h,000h,000h,064h,000h,000h,000h,000h	; 7d6d  d...d....

; ----------------------------------------------------------------------
; DATOS dondeObjetos: Donde empiezan los objetos de cada pantalla, desde
;   0x7D9E
;   0x7d76..0x7d8a  (20 bytes)
DATA_dondeObjetos:
	defb 000h,00ah,030h,056h,064h,072h,073h,081h,08bh,095h,09fh,0a0h,0c6h,0d0h,0deh,0e8h,0f2h,0fch,0fdh,0feh	; 7d76  ..0Vdrs.............

; ----------------------------------------------------------------------
; DATOS dondeEnemigos: Donde empiezan los enemigos de cada pantalla, desde
;   0xAA3F
;   0x7d8a..0x7d9e  (20 bytes)
DATA_dondeEnemigos:
	defb 000h,003h,006h,009h,00ch,00fh,01ah,029h,036h,043h,04eh,053h,05ah,061h,06ah,077h,080h,089h,094h,09dh	; 7d8a  .......)6CNSZajw....

; ----------------------------------------------------------------------
; DATOS objetos: Los objetos de las pantallas, los que se gastan. Al empezar
;   se les copia encima 0x7E9D; en la cinta, los de una version anterior
;   0x7d9e..0x7e9d  (255 bytes)
DATA_objetos:
	defb 002h,050h,02ch,010h,004h,0aah,061h,000h,002h,0ffh,002h,028h,02ch,010h,004h,0aah	; 7d9e  .P,...a....(,...
	defb 061h,000h,002h,001h,000h,001h,006h,050h,018h,054h,050h,054h,050h,054h,050h,054h	; 7dae  a......P.TPTPTPT
	defb 03ch,001h,000h,001h,006h,050h,018h,054h,050h,054h,050h,054h,050h,054h,03ch,0ffh	; 7dbe  <....P.TPTPTPT<.
	defb 002h,028h,008h,010h,004h,0aah,061h,000h,002h,001h,000h,001h,006h,068h,016h,078h	; 7dce  .(....a......h.x
	defb 06ch,082h,064h,078h,066h,078h,03ch,001h,000h,002h,006h,01eh,028h,028h,014h,03ch	; 7dde  l.dxfx<.....((.<
	defb 014h,040h,014h,028h,01eh,0ffh,002h,042h,026h,010h,004h,0aah,061h,000h,002h,0ffh	; 7dee  .@.(...B&...a...
	defb 002h,032h,016h,010h,004h,0aah,061h,000h,002h,0ffh,002h,05ah,01ch,010h,004h,0aah	; 7dfe  .2....a....Z....
	defb 061h,000h,002h,0ffh,002h,032h,02eh,010h,004h,0aah,061h,000h,002h,0ffh,002h,032h	; 7e0e  a....2....a....2
	defb 01ah,010h,004h,0aah,061h,000h,002h,0ffh,002h,00ah,020h,010h,004h,0aah,061h,000h	; 7e1e  ....a..... ...a.
	defb 002h,0ffh,002h,032h,020h,010h,004h,0aah,061h,000h,002h,0ffh,0ffh,002h,05ah,00ch	; 7e2e  ...2 ...a.....Z.
	defb 010h,004h,0aah,061h,000h,002h,001h,000h,002h,006h,028h,01eh,050h,03ch,06eh,058h	; 7e3e  ...a......(.P<nX
	defb 082h,046h,078h,046h,001h,000h,002h,006h,050h,032h,064h,050h,078h,058h,064h,050h	; 7e4e  .FxF....P2dPxXdP
	defb 06eh,028h,0ffh,002h,05ah,01eh,010h,004h,0aah,061h,000h,002h,0ffh,002h,03ah,020h	; 7e5e  n(..Z....a....: 
	defb 010h,004h,0aah,061h,000h,002h,0ffh,002h,03ah,018h,010h,004h,0aah,061h,000h,002h	; 7e6e  ...a....:....a..
	defb 0ffh,002h,04ah,026h,010h,004h,0aah,061h,000h,002h,0ffh,002h,000h,000h,000h,000h	; 7e7e  ..J&...a........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e8e  ...............

; ----------------------------------------------------------------------
; DATOS objetosOriginales: Los objetos de las pantallas. Clase 1, plataforma,
;   catorce bytes; 2, bidon, nueve; 3, canon, cuatro; 0xFF, fin de la pantalla
;   0x7e9d..0x7f9c  (255 bytes)
DATA_objetosOriginales:
	defb 002h,050h,023h,010h,004h,0b0h,0c4h,000h,002h,0ffh,002h,028h,02dh,010h,004h,0b0h	; 7e9d  .P#........(-...
	defb 0c4h,000h,002h,001h,000h,001h,006h,052h,01ah,056h,052h,054h,052h,056h,052h,054h	; 7ead  .......R.VRTRVRT
	defb 03ch,001h,000h,001h,006h,052h,01ah,056h,052h,054h,052h,056h,052h,054h,03ch,0ffh	; 7ebd  <....R.VRTRVRT<.
	defb 002h,028h,007h,010h,004h,0b0h,0c4h,000h,002h,001h,000h,002h,006h,068h,016h,078h	; 7ecd  .(...........h.x
	defb 03ch,06ch,050h,078h,028h,078h,03ch,001h,000h,002h,006h,01eh,02eh,028h,014h,05ah	; 7edd  <lPx(x<......(.Z
	defb 014h,056h,014h,02ch,01eh,0ffh,002h,048h,021h,010h,004h,0b0h,0c4h,000h,002h,003h	; 7eed  .V.,...H!.......
	defb 038h,030h,001h,0ffh,002h,038h,015h,010h,004h,0b0h,0c4h,000h,002h,003h,028h,022h	; 7efd  80...8........("
	defb 001h,0ffh,0ffh,002h,030h,02fh,010h,004h,0b0h,0c4h,000h,002h,003h,020h,024h,001h	; 7f0d  ....0/....... $.
	defb 0ffh,002h,030h,015h,010h,004h,0b0h,0c4h,000h,002h,0ffh,002h,008h,01fh,010h,004h	; 7f1d  ..0.............
	defb 0b0h,0c4h,000h,002h,0ffh,002h,030h,01fh,010h,004h,0b0h,0c4h,000h,002h,0ffh,0ffh	; 7f2d  ......0.........
	defb 002h,058h,009h,010h,004h,0b0h,0c4h,000h,002h,001h,000h,002h,006h,028h,01eh,050h	; 7f3d  .X...........(.P
	defb 03ch,06eh,058h,082h,046h,078h,046h,001h,000h,002h,006h,050h,032h,064h,050h,078h	; 7f4d  <nX.FxF....P2dPx
	defb 058h,064h,050h,06eh,028h,0ffh,002h,058h,01bh,010h,004h,0b0h,0c4h,000h,002h,0ffh	; 7f5d  XdPn(..X........
	defb 002h,038h,021h,010h,004h,0b0h,0c4h,000h,002h,003h,028h,026h,001h,0ffh,002h,038h	; 7f6d  .8!.......(&...8
	defb 019h,010h,004h,0b0h,0c4h,000h,002h,0ffh,002h,048h,027h,010h,004h,0b0h,0c4h,000h	; 7f7d  .........H'.....
	defb 002h,0ffh,002h,048h,02dh,010h,004h,0b0h,0c4h,000h,002h,0ffh,0ffh,0ffh,0ffh	; 7f8d  ...H-..........

; ----------------------------------------------------------------------
; DATOS dondePiezas: Donde esta el dibujo de cada una de las 41 piezas, desde
;   0xB5A4. Las cuatro de 0x7FE4 son los premios de los bidones
;   0x7f9c..0x7fee  (82 bytes)
DATA_dondePiezas:
	defw 00000h,000a2h,00204h,002f6h,00338h,003dah,0043ch,0067eh	; 7f9c
	defw 007d0h,008f2h,00934h,00946h,00988h,00a4ah,00a8ch,00bceh	; 7fac
	defw 00c60h,00ca2h,00cc4h,00d06h,00d88h,00dbah,00f0ch,00f4eh	; 7fbc
	defw 00f90h,00fd2h,01004h,01036h,01048h,0105ah,011ach,0122eh	; 7fcc
	defw 01240h,01252h,012d4h,012e6h,013a8h,013eah,0142ch,0148eh	; 7fdc
	defw 014d0h	; 7fec

; ----------------------------------------------------------------------
; DATOS resto_7fee: Relleno y restos
;   0x7fee..0x8000  (18 bytes)
DATA_resto_7fee:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0ceh,00bh,0e7h,050h,0ceh,00bh,0e8h,050h	; 7fee  ...........P...P
	defb 019h,016h	; 7ffe
