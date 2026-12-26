; ==========================================================================
; GAME OVER - MSX (Dinamic) - el programa de la segunda parte (cara B)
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
colorea:	equ 0x0af2d
busca_choque:	equ 0x0b25c
busca_clase:	equ 0x0b2ca
pinta:	equ 0x0b338
vuelca_ventana:	equ 0x0cf19
v_multiplica:	equ 0x0d16c
v_multiplica_byte:	equ 0x0d16f
v_divide_byte:	equ 0x0d175
v_vuelve_al_basic:	equ 0x0d178
v_inkey:	equ 0x0d17b
v_azar:	equ 0x0d17e
v_borde:	equ 0x0d181
v_llena:	equ 0x0d184
v_cls:	equ 0x0d187
v_input_numero:	equ 0x0d18d
v_doke:	equ 0x0d193
v_pausa:	equ 0x0d196
v_print:	equ 0x0d199
v_print_numero:	equ 0x0d19c
v_print_byte:	equ 0x0d19f
pinta_pieza_lib:	equ 0x0d24c
vpoke:	equ 0x0d334
arranca:	equ 0x0d358

; ======================================================================
; CODIGO 0x41a0..0x50f5  (3925 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL PROGRAMA DE LA SEGUNDA PARTE =====
; Escrito en BASIC y pasado por un compilador, como el de la primera, del que sale: muchas rutinas son las mismas con otras direcciones. Los
; comentarios con una sentencia (`vidas = vidas - 1`, `IF ... GOTO ...`) son la traduccion de vuelta, hecha por tools/basic.py; los nombres son de
; este desensamblado. Las variables de A a Z estan en orden desde 0xD098: la X es 0xD0C6 y la Y, 0xD0C8, y son las del protagonista.
; .
; Arranca dos veces, las dos en 0x8FC0: con el primer BIN se copia a la RAM de la pagina 1 y vuelve al BASIC; con el segundo, salta a la copia.
; Aqui, ademas, si 0xD098 pasa de 2 ni siquiera prepara la biblioteca
; ----------------------------------------------------------------------
inicio:
	ld a,(0d098h)		;41a0   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ld e,a			;41a3
	ld a,002h		;41a4
	cp e			;41a6
	jp c,instala		;41a7   ; IF pY > 2 GOTO instala
	call arranca		;41aa   ; GOSUB arranca   (a=2)
	ld a,(0d098h)		;41ad   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	or a			;41b0
	jp nz,instala		;41b1   ; IF pY <> 0 GOTO instala
	ld hl,inicio		;41b4
	ex de,hl			;41b7
	ld hl,08fc0h		;41b8
	ld bc,03e60h		;41bb
	ldir		;41be   ; MUEVE 15968 bytes de 0x8FC0 a 0x41A0
	jp v_vuelve_al_basic		;41c0   ; GOTO v_vuelve_al_basic; y el BASIC carga el segundo BIN
instala:
	ld hl,0dfech		;41c3
	ex de,hl			;41c6
	ld hl,08b0ah		;41c7
	ld bc,004b6h		;41ca
	ldir		;41cd   ; MUEVE 1206 bytes de 0x8B0A a 0xDFEC; los rotulos del menu, a 0xDFEC
	ld hl,00000h		;41cf
	ld (0d0b2h),hl		;41d2   ; N = 0
	ld hl,0006fh		;41d5
	inc hl			;41d8
	ld (0d0e6h),hl		;41d9   ; finN = 112
tabla_de_lineas:
	ld hl,0b17ch		;41dc   ; 0xB17C: la direccion de cada una de las 112 lineas del bufer
	ld bc,(0d0b2h)		;41df   ; N: la variable N
	add hl,bc			;41e3
	ld bc,(0d0b2h)		;41e4   ; N: la variable N
	add hl,bc			;41e8
	ex de,hl			;41e9
	ld hl,(0d0b2h)		;41ea   ; N: la variable N
	ld bc,0001eh		;41ed
	call v_multiplica		;41f0
	ld bc,0e4a0h		;41f3   ; bufer: los puntos de la ventana, 30 bytes por linea
	add hl,bc			;41f6
	call v_doke		;41f7   ; DOKE 0xB17C + N + N, N * 30 + &bufer
	ld hl,(0d0b2h)		;41fa   ; N: la variable N
	inc hl			;41fd
	ld (0d0b2h),hl		;41fe   ; N = N + 1
	ld de,(0d0e6h)		;4201   ; finN: el de N
	xor a			;4205
	sbc hl,de		;4206
	jp c,tabla_de_lineas		;4208   ; IF N < finN GOTO tabla_de_lineas
	ld a,001h		;420b   ; hace falta la clave
	ld (0d9b7h),a		;420d   ; faltaClave = 1
	ld hl,0ffffh		;4210   ; 0xFFFF: 65535
	ld (0d9b9h),hl		;4213   ; clave = 0xFFFF
	ld hl,090beh		;4216   ; filaMarca: la fila de la flecha del menu
	ex de,hl			;4219
	ld a,00ah		;421a
	ld (de),a			;421c   ; POKE 0x90BE (filaMarca), 10
	call s_empieza		;421d   ; GOSUB s_empieza; el sonido, en la interrupcion
al_menu:
	ld a,000h		;4220
	call v_borde		;4222   ; BORDER 0
	ld hl,0d1cch		;4225   ; pLetras: donde empieza la letra
	ex de,hl			;4228
	ld hl,0aa77h		;4229
	ld bc,00100h		;422c
	xor a			;422f
	sbc hl,bc		;4230
	call v_doke		;4232   ; DOKE &pLetras, 0xAA77 - 256
	jp menu		;4235   ; GOTO menu

; ----------------------------------------------------------------------
; ===== EMPIEZA UNA PARTIDA ===== Variables a cero (tambien `faltaClave`), el marco, el marcador y los objetos como venian
; ----------------------------------------------------------------------
partida_nueva:
	call borra_pantalla		;4238   ; GOSUB borra_pantalla
	ld hl,(0d9bbh)		;423b   ; guardada: una palabra que se salva al borrar las variables; nada mas la usa
	ld (0d098h),hl		;423e   ; pY = guardada
	ld hl,0d9b7h		;4241   ; faltaClave: todavia no se ha dado la clave
	ld bc,00154h		;4244
	call v_llena		;4247   ; FILL desde &faltaClave, 340 bytes
	ld hl,(0d098h)		;424a   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ld (0d9bbh),hl		;424d   ; guardada = pY
	ld hl,00008h		;4250
	ld (0d0a0h),hl		;4253   ; alto = 8
	ld hl,00001h		;4256
	ld (0d0a2h),hl		;4259   ; ancho = 1
	ld hl,0d1bch		;425c   ; color: el color con el que se pinta
	ex de,hl			;425f
	ld a,074h		;4260
	ld (de),a			;4262   ; POKE 0xD1BC (color), 116
	ld hl,00000h		;4263
	ld (0d0b2h),hl		;4266   ; N = 0
	ld hl,0001fh		;4269
	inc hl			;426c
	ld (0d0e6h),hl		;426d   ; finN = 32
marco_arriba:
	ld hl,0d098h		;4270   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;4273
	ld a,000h		;4274
	ld (de),a			;4276   ; POKE 0xD098 (pY), 0
	inc de			;4277
	ld a,(0d0b2h)		;4278   ; N: la variable N
	ld (de),a			;427b   ; POKE 0xD099 (pX), N
	ld hl,0aa77h		;427c
	ld bc,00008h		;427f
	add hl,bc			;4282
	ld (0d09ah),hl		;4283   ; pDibujo = 0xAA7F
	call pinta_pieza_lib		;4286   ; GOSUB pinta_pieza_lib   (a=N, hl=0xAA7F, bc=8)
	ld hl,(0d0b2h)		;4289   ; N: la variable N
	inc hl			;428c
	ld (0d0b2h),hl		;428d   ; N = N + 1
	ld de,(0d0e6h)		;4290   ; finN: el de N
	xor a			;4294
	sbc hl,de		;4295
	jp c,marco_arriba		;4297   ; IF N < finN GOTO marco_arriba
	ld hl,00008h		;429a
	ld (0d0b2h),hl		;429d   ; N = 8
	ld hl,00072h		;42a0
	inc hl			;42a3
	ld (0d0e6h),hl		;42a4   ; finN = 115
marco_lados:
	ld hl,0d098h		;42a7   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;42aa
	ld a,(0d0b2h)		;42ab   ; N: la variable N
	ld (de),a			;42ae   ; POKE 0xD098 (pY), N
	inc de			;42af
	ld a,000h		;42b0
	ld (de),a			;42b2   ; POKE 0xD099 (pX), 0
	ld hl,0aa77h		;42b3
	ld bc,00008h		;42b6
	add hl,bc			;42b9
	ld (0d09ah),hl		;42ba   ; pDibujo = 0xAA7F
	call pinta_pieza_lib		;42bd   ; GOSUB pinta_pieza_lib   (a=0, hl=0xAA7F, bc=8)
	ld hl,0d098h		;42c0   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;42c3
	ld a,(0d0b2h)		;42c4   ; N: la variable N
	ld (de),a			;42c7   ; POKE 0xD098 (pY), N
	inc de			;42c8
	ld a,01fh		;42c9
	ld (de),a			;42cb   ; POKE 0xD099 (pX), 31
	ld hl,0aa77h		;42cc
	ld bc,00008h		;42cf
	add hl,bc			;42d2
	ld (0d09ah),hl		;42d3   ; pDibujo = 0xAA7F
	call pinta_pieza_lib		;42d6   ; GOSUB pinta_pieza_lib   (a=31, hl=0xAA7F, bc=8)
	ld hl,(0d0b2h)		;42d9   ; N: la variable N
	ld bc,00007h		;42dc
	add hl,bc			;42df
	ld (0d0b2h),hl		;42e0   ; N = N + 7
	ld hl,(0d0b2h)		;42e3   ; N: la variable N
	inc hl			;42e6
	ld (0d0b2h),hl		;42e7   ; N = N + 1
	ld de,(0d0e6h)		;42ea   ; finN: el de N
	xor a			;42ee
	sbc hl,de		;42ef
	jp c,marco_lados		;42f1   ; IF N < finN GOTO marco_lados
	ld hl,0d1bch		;42f4   ; color: el color con el que se pinta
	ex de,hl			;42f7
	ld a,007h		;42f8
	ld (de),a			;42fa   ; POKE 0xD1BC (color), 7
	call pinta_marcador		;42fb   ; GOSUB pinta_marcador
	ld hl,00000h		;42fe
	ld (0d9bdh),hl		;4301   ; pantalla = 0
	ld a,003h		;4304
	ld (0d9bfh),a		;4306   ; vidas = 3
	ld a,003h		;4309
	ld (0d9c1h),a		;430b   ; sinUso = 3
	ld a,019h		;430e
	ld (0d9c3h),a		;4310   ; granadas = 25
	ld hl,07d4dh		;4313
	ex de,hl			;4316
	ld hl,07cach		;4317
	ld bc,0009fh		;431a
	ldir		;431d   ; MUEVE 159 bytes de 0x7CAC a 0x7D4D; los objetos se gastan durante la partida: se copian de los originales
nueva_vida:
	ld a,(0d9bfh)		;431f   ; vidas: las que quedan
	or a			;4322
	jp nz,coloca		;4323   ; IF vidas <> 0 GOTO coloca
	jp menu		;4326   ; GOTO menu
coloca:
	call pinta_vidas		;4329   ; GOSUB pinta_vidas
	call pinta_granadas		;432c   ; GOSUB pinta_granadas
	call llena_energia		;432f   ; GOSUB llena_energia
	ld a,000h		;4332
	ld (0d9c5h),a		;4334   ; traje = 0
	ld a,000h		;4337
	ld (0d9c7h),a		;4339   ; muriendo = 0
	ld a,000h		;433c
	ld (0d9c9h),a		;433e   ; sinUso2 = 0
	ld a,000h		;4341
	ld (0d9cbh),a		;4343   ; escudo = 0
	ld a,004h		;4346
	ld (0d9cdh),a		;4348   ; altoArma = 4
	ld a,006h		;434b
	ld (0d9cfh),a		;434d   ; delante = 6
	ld a,000h		;4350
	ld (0d9d1h),a		;4352   ; salto = 0
	ld hl,00000h		;4355
	ld (0d9d3h),hl		;4358   ; paso = 0
	ld hl,00000h		;435b
	ld (0d9d5h),hl		;435e   ; lado = 0
	ld hl,(0d9bdh)		;4361   ; pantalla: el numero de pantalla
	ld bc,(0d9bdh)		;4364   ; pantalla: el numero de pantalla
	add hl,bc			;4368
	ld bc,0d034h		;4369
	add hl,bc			;436c
	ld (0d0c6h),hl		;436d   ; X = pantalla + pantalla + 0xD034
	ld hl,(0d0c6h)		;4370   ; su Y y su X en esa pantalla: 0xD034, dos bytes por pantalla
	ld a,(hl)			;4373
	ld (0d0c8h),a		;4374   ; Y = PEEK(X)
	ld hl,(0d0c6h)		;4377   ; X: la X del protagonista
	ld bc,00001h		;437a
	add hl,bc			;437d
	ld a,(hl)			;437e
	ld (0d0c6h),a		;437f   ; X = PEEK(X + 1)
	ld hl,0ad7bh		;4382   ; enemigosDeAntes: los enemigos de la pantalla que se deja
	ld bc,00064h		;4385
	call v_llena		;4388   ; FILL desde &enemigosDeAntes, 100 bytes

; ----------------------------------------------------------------------
; ===== ENTRA EN UNA PANTALLA =====
; ----------------------------------------------------------------------
entra_en_pantalla:
	ld hl,0addfh		;438b   ; disparos: tres, de cuatro bytes
	ld bc,0005ah		;438e
	call v_llena		;4391   ; FILL desde &disparos, 90 bytes
	ld hl,00000h		;4394
	ld (0d9d7h),hl		;4397   ; pCanon = 0
	ld hl,00000h		;439a
	ld (0d9d9h),hl		;439d   ; pPremio = 0
	ld a,000h		;43a0
	ld (0d9dbh),a		;43a2   ; hayAscensor = 0
	ld a,000h		;43a5
	ld (0d9ddh),a		;43a7   ; cuantosEnemigos = 0
	ld a,000h		;43aa
	ld (0d9dfh),a		;43ac   ; sinUso3 = 0
	call monta_pantalla		;43af   ; GOSUB monta_pantalla
	call cambia_enemigos		;43b2   ; GOSUB cambia_enemigos
	ld a,(0d9e3h)		;43b5   ; pantallaAnterior: de la que se viene
	ld (0d9e1h),a		;43b8   ; pantallaPenultima = pantallaAnterior
	call lee_objetos		;43bb   ; GOSUB lee_objetos
	ld a,(0d9bdh)		;43be   ; pantalla: el numero de pantalla
	ld e,a			;43c1
	ld a,016h		;43c2
	cp e			;43c4
	jp nz,bucle		;43c5   ; IF pantalla <> 22 GOTO bucle
	ld a,000h		;43c8   ; en la ultima se entra siempre por el borde izquierdo
	ld (0d0c6h),a		;43ca   ; X = 0

; ----------------------------------------------------------------------
; ===== EL BUCLE DE LA PARTIDA =====
; Una vuelta: repone el fondo en el bufer, mueve y pinta todo encima y lo vuelca. No espera a la pantalla
; ----------------------------------------------------------------------
bucle:
	call repone_fondo		;43cd   ; GOSUB repone_fondo
	ld a,(0d9dbh)		;43d0   ; hayAscensor: hay un ascensor en la pantalla
	or a			;43d3
	jp z,bucle_suelo		;43d4   ; IF hayAscensor = 0 GOTO bucle_suelo
	call mueve_ascensor		;43d7   ; GOSUB mueve_ascensor
bucle_suelo:
	ld a,(0d9e5h)		;43da   ; trepando: esta en una escalera
	or a			;43dd
	jp nz,bucle_vivo		;43de   ; IF trepando <> 0 GOTO bucle_vivo
	call cae		;43e1   ; GOSUB cae
bucle_vivo:
	ld a,(0d9c7h)		;43e4   ; muriendo: cuadros desde que ha muerto; 0, vivo
	or a			;43e7
	jp z,mira_derecha		;43e8   ; IF muriendo = 0 GOTO mira_derecha
	jp muriendose		;43eb   ; GOTO muriendose
mira_derecha:
	ld a,000h		;43ee
	ld (0d9e7h),a		;43f0   ; dx = 0
	ld hl,0aecfh		;43f3   ; teclaArriba: las teclas elegidas, por numero: arriba
	ld bc,00003h		;43f6
	add hl,bc			;43f9
	ld a,(hl)			;43fa
	call v_inkey		;43fb
	ld hl,0d9e5h		;43fe   ; trepando: esta en una escalera
	ld c,(hl)			;4401
	or c			;4402
	or a			;4403
	jp nz,mira_izquierda		;4404   ; IF (INKEY(teclaDerecha) OR trepando) <> 0 GOTO mira_izquierda
	ld a,002h		;4407
	ld (0d9e7h),a		;4409   ; dx = 2
	ld hl,00000h		;440c
	ld (0d9e9h),hl		;440f   ; ladoNuevo = 0
	call anda		;4412   ; GOSUB anda
mira_izquierda:
	ld hl,0aecfh		;4415   ; teclaArriba: las teclas elegidas, por numero: arriba
	ld bc,00002h		;4418
	add hl,bc			;441b
	ld a,(hl)			;441c
	call v_inkey		;441d
	ld hl,0d9e5h		;4420   ; trepando: esta en una escalera
	ld c,(hl)			;4423
	or c			;4424
	or a			;4425
	jp nz,mira_disparo		;4426   ; IF (INKEY(teclaIzquierda) OR trepando) <> 0 GOTO mira_disparo
	ld a,0feh		;4429
	ld (0d9e7h),a		;442b   ; dx = 254
	ld hl,00248h		;442e
	ld (0d9e9h),hl		;4431   ; ladoNuevo = 584
	call anda		;4434   ; GOSUB anda
mira_disparo:
	ld hl,0aecfh		;4437   ; teclaArriba: las teclas elegidas, por numero: arriba
	ld bc,00004h		;443a
	add hl,bc			;443d
	ld a,(hl)			;443e
	call v_inkey		;443f
	or a			;4442
	jp nz,mira_salida_derecha		;4443   ; IF INKEY(teclaDisparo) <> 0 GOTO mira_salida_derecha
	ld a,(0d9ebh)		;4446   ; disparoPulsado: la tecla de disparo sigue apretada
	ld hl,0d9e5h		;4449   ; trepando: esta en una escalera
	ld c,(hl)			;444c
	or c			;444d
	or a			;444e
	jp nz,mira_salida_derecha		;444f   ; IF (disparoPulsado OR trepando) <> 0 GOTO mira_salida_derecha
	ld a,000h		;4452
	ld (0d9edh),a		;4454   ; dibujoGranada = 0
	ld a,000h		;4457
	ld (0d9efh),a		;4459   ; subeGranada = 0
	call dispara		;445c   ; GOSUB dispara
	ld hl,00000h		;445f   ; un resto: aqui se escribia que efecto sonaba. La direccion 0 es de la ROM, asi que no hace nada
	ex de,hl			;4462
	ld a,004h		;4463
	ld (de),a			;4465   ; POKE 0x0000, 4

; ----------------------------------------------------------------------
; Como en la primera parte, por la derecha se pasa a la pantalla siguiente y por la izquierda a la anterior. Ademas hay ascensores y un salto
; al agua
; ----------------------------------------------------------------------
mira_salida_derecha:
	ld a,(0d9bdh)		;4466   ; pantalla: el numero de pantalla
	ld (0d9e3h),a		;4469   ; pantallaAnterior = pantalla
	ld a,(0d0c6h)		;446c   ; X: la X del protagonista
	ld e,a			;446f
	ld a,039h		;4470
	cp e			;4472
	jp nc,mira_salida_izquierda		;4473   ; IF X <= 57 GOTO mira_salida_izquierda
	ld a,(0d0c6h)		;4476   ; X: la X del protagonista
	ld e,a			;4479
	ld a,080h		;447a
	cp e			;447c
	jp c,mira_salida_izquierda		;447d   ; IF X > 128 GOTO mira_salida_izquierda
	ld a,0feh		;4480
	ld (0d0c6h),a		;4482   ; X = 254
	ld a,(0d9bdh)		;4485   ; pantalla: el numero de pantalla
	ld c,001h		;4488
	add a,c			;448a
	ld (0d9bdh),a		;448b   ; pantalla = pantalla + 1
	jp entra_en_pantalla		;448e   ; GOTO entra_en_pantalla
mira_salida_izquierda:
	ld a,(0d0c6h)		;4491   ; X: la X del protagonista
	ld e,a			;4494
	ld a,0fdh		;4495
	cp e			;4497
	jp c,mira_arriba		;4498   ; IF X > 253 GOTO mira_arriba
	ld a,(0d0c6h)		;449b   ; X: la X del protagonista
	ld e,a			;449e
	ld a,080h		;449f
	cp e			;44a1
	jp nc,mira_arriba		;44a2   ; IF X <= 128 GOTO mira_arriba
	ld a,038h		;44a5
	ld (0d0c6h),a		;44a7   ; X = 56
	ld a,(0d9bdh)		;44aa   ; pantalla: el numero de pantalla
	ld c,001h		;44ad
	sub c			;44af
	ld (0d9bdh),a		;44b0   ; pantalla = pantalla - 1
	jp entra_en_pantalla		;44b3   ; GOTO entra_en_pantalla
mira_arriba:
	ld hl,0aecfh		;44b6   ; teclaArriba: las teclas elegidas, por numero: arriba
	ld a,(hl)			;44b9
	call v_inkey		;44ba
	ld hl,0d9d1h		;44bd   ; salto: por donde va el salto; 0, no salta
	ld c,(hl)			;44c0
	or c			;44c1
	or a			;44c2
	jp nz,mira_granada		;44c3   ; IF (INKEY(teclaArriba) OR salto) <> 0 GOTO mira_granada
	ld a,0fch		;44c6
	ld (0d9f1h),a		;44c8   ; dyEscalera = 252
	ld a,000h		;44cb
	ld (0d9f3h),a		;44cd   ; miraEscalera = 0
	ld hl,00010h		;44d0
	ld (0d0a0h),hl		;44d3   ; alto = 16
	call sube_o_baja		;44d6   ; GOSUB sube_o_baja
mira_granada:
	ld hl,0aecfh		;44d9   ; teclaArriba: las teclas elegidas, por numero: arriba
	ld bc,00005h		;44dc
	add hl,bc			;44df
	ld a,(hl)			;44e0
	call v_inkey		;44e1
	or a			;44e4
	jp nz,mira_abajo		;44e5   ; IF INKEY(teclaGranada) <> 0 GOTO mira_abajo
	ld a,(0d9f5h)		;44e8   ; granadaPulsada: la tecla de granada sigue apretada
	ld hl,0d9e5h		;44eb   ; trepando: esta en una escalera
	ld c,(hl)			;44ee
	or c			;44ef
	or a			;44f0
	jp nz,mira_abajo		;44f1   ; IF (granadaPulsada OR trepando) <> 0 GOTO mira_abajo
	ld a,(0d9c3h)		;44f4   ; granadas: las que quedan
	or a			;44f7
	jp z,mira_abajo		;44f8   ; IF granadas = 0 GOTO mira_abajo
	call prepara_disparo		;44fb   ; GOSUB prepara_disparo
	ld a,008h		;44fe   ; la granada sale ocho lineas mas arriba que un disparo y ocupa su sitio en la lista
	ld (0d9efh),a		;4500   ; subeGranada = 8
	ld a,(0d9f7h)		;4503   ; dibujoGranadaLado: su dibujo segun el lado
	ld (0d9edh),a		;4506   ; dibujoGranada = dibujoGranadaLado
	call dispara		;4509   ; GOSUB dispara
	ld a,(0d9c3h)		;450c   ; granadas: las que quedan
	ld c,001h		;450f
	sub c			;4511
	ld (0d9c3h),a		;4512   ; granadas = granadas - 1
	call pinta_granadas		;4515   ; GOSUB pinta_granadas
	ld hl,00000h		;4518   ; otro resto: escribe en la ROM
	ex de,hl			;451b
	ld a,006h		;451c
	ld (de),a			;451e   ; POKE 0x0000, 6
mira_abajo:
	ld a,008h		;451f
	ld (0d9cdh),a		;4521   ; altoArma = 8
	ld a,000h		;4524
	ld (0d9f9h),a		;4526   ; agachado = 0
	ld hl,(0d9d3h)		;4529   ; paso: el dibujo del paso
	ld (0d9fbh),hl		;452c   ; dibujoPaso = paso
	ld hl,0aecfh		;452f   ; teclaArriba: las teclas elegidas, por numero: arriba
	ld bc,00001h		;4532
	add hl,bc			;4535
	ld a,(hl)			;4536
	call v_inkey		;4537
	ld hl,0d9d1h		;453a   ; salto: por donde va el salto; 0, no salta
	ld c,(hl)			;453d
	or c			;453e
	or a			;453f
	jp nz,mira_si_suelta		;4540   ; IF (INKEY(teclaAbajo) OR salto) <> 0 GOTO mira_si_suelta
	ld a,004h		;4543
	ld (0d9f1h),a		;4545   ; dyEscalera = 4
	ld a,010h		;4548
	ld (0d9f3h),a		;454a   ; miraEscalera = 16
	ld hl,00008h		;454d
	ld (0d0a0h),hl		;4550   ; alto = 8
	call sube_o_baja		;4553   ; GOSUB sube_o_baja
mira_si_suelta:
	ld a,000h		;4556
	ld (0d9ebh),a		;4558   ; disparoPulsado = 0
	ld hl,0aecfh		;455b   ; teclaArriba: las teclas elegidas, por numero: arriba
	ld bc,00004h		;455e
	add hl,bc			;4561
	ld a,(hl)			;4562
	call v_inkey		;4563
	or a			;4566
	jp nz,mira_si_suelta_granada		;4567   ; IF INKEY(teclaDisparo) <> 0 GOTO mira_si_suelta_granada
	ld a,001h		;456a
	ld (0d9ebh),a		;456c   ; disparoPulsado = 1
mira_si_suelta_granada:
	ld a,000h		;456f
	ld (0d9f5h),a		;4571   ; granadaPulsada = 0
	ld hl,0aecfh		;4574   ; teclaArriba: las teclas elegidas, por numero: arriba
	ld bc,00005h		;4577
	add hl,bc			;457a
	ld a,(hl)			;457b
	call v_inkey		;457c
	or a			;457f
	jp nz,mira_foso		;4580   ; IF INKEY(teclaGranada) <> 0 GOTO mira_foso
	ld a,001h		;4583
	ld (0d9f5h),a		;4585   ; granadaPulsada = 1
mira_foso:
	ld a,(0d0c8h)		;4588   ; Y: la Y del protagonista
	ld e,a			;458b
	ld a,054h		;458c
	cp e			;458e
	jp nc,mira_golpes		;458f   ; IF Y <= 84 GOTO mira_golpes
	ld a,(0d0c8h)		;4592   ; Y: la Y del protagonista
	ld e,a			;4595
	ld a,0b4h		;4596
	cp e			;4598
	jp c,mira_golpes		;4599   ; IF Y > 180 GOTO mira_golpes
	ld a,(0d9fdh)		;459c   ; enAscensor: va subido en el ascensor
	or a			;459f
	jp nz,mira_golpes		;45a0   ; IF enAscensor <> 0 GOTO mira_golpes
	call cae_al_foso		;45a3   ; GOSUB cae_al_foso; por debajo de la linea 84, y sin ascensor, se cae
mira_golpes:
	ld a,(0d9ffh)		;45a6   ; golpes: los rombos de energia por quitar
	or a			;45a9
	jp z,mira_salto		;45aa   ; IF golpes = 0 GOTO mira_salto
	call baja_energia		;45ad   ; GOSUB baja_energia
mira_salto:
	ld a,(0d9d1h)		;45b0   ; salto: por donde va el salto; 0, no salta
	or a			;45b3
	jp z,mira_abortar		;45b4   ; IF salto = 0 GOTO mira_abortar
	call salta		;45b7   ; GOSUB salta
mira_abortar:
	ld hl,0aecfh		;45ba   ; teclaArriba: las teclas elegidas, por numero: arriba
	ld bc,00007h		;45bd
	add hl,bc			;45c0
	ld a,(hl)			;45c1
	call v_inkey		;45c2
	or a			;45c5
	jp nz,mira_canon		;45c6   ; IF INKEY(teclaAbortar) <> 0 GOTO mira_canon
	jp al_menu		;45c9   ; GOTO al_menu
mira_canon:
	ld hl,(0d9d7h)		;45cc   ; pCanon: el canon de la pantalla; 0, no hay
	ld a,h			;45cf
	or l			;45d0
	jp z,mira_premio		;45d1   ; IF pCanon = 0 GOTO mira_premio
	call mueve_canon		;45d4   ; GOSUB mueve_canon
mira_premio:
	ld hl,(0d9d9h)		;45d7   ; pPremio: el objeto de la pantalla; 0, no hay
	ld a,h			;45da
	or l			;45db
	jp z,mira_jefe		;45dc   ; IF pPremio = 0 GOTO mira_jefe
	call pinta_premio		;45df   ; GOSUB pinta_premio
mira_jefe:
	ld hl,(0da01h)		;45e2   ; pJefe: los dibujos del ultimo enemigo; 0, no esta
	ld a,h			;45e5
	or l			;45e6
	jp z,mira_pausa		;45e7   ; IF pJefe = 0 GOTO mira_pausa
	call mueve_jefe		;45ea   ; GOSUB mueve_jefe
mira_pausa:
	ld hl,0aecfh		;45ed   ; teclaArriba: las teclas elegidas, por numero: arriba
	ld bc,00006h		;45f0
	add hl,bc			;45f3
	ld a,(hl)			;45f4
	call v_inkey		;45f5
	or a			;45f8
	jp nz,pinta_lo_suyo		;45f9   ; IF INKEY(teclaPausa) <> 0 GOTO pinta_lo_suyo
	ld a,000h		;45fc
	call v_pausa		;45fe   ; PAUSE 0
pinta_lo_suyo:
	ld a,008h		;4601
	ld hl,0d9f9h		;4603   ; agachado: esta agachado
	ld c,(hl)			;4606
	call v_multiplica_byte		;4607
	ld (0da03h),a		;460a   ; agachadoAlto = 8 * agachado
	ld hl,0d098h		;460d   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;4610
	ld a,(0d0c8h)		;4611   ; Y: la Y del protagonista
	ld (de),a			;4614   ; POKE 0xD098 (pY), Y
	inc de			;4615
	ld a,(0d0c6h)		;4616   ; X: la X del protagonista
	ld (de),a			;4619   ; POKE 0xD099 (pX), X
	ld hl,0ae89h		;461a   ; su caja: 21 lineas de alto (13 agachado) y 4 medios caracteres de ancho
	ex de,hl			;461d
	ld a,001h		;461e
	ld (de),a			;4620   ; POKE 0xAE89 (choquesProta), 1
	inc de			;4621
	ld a,(0da03h)		;4622   ; agachadoAlto: lo que baja al agacharse
	ld hl,0d0c8h		;4625   ; Y: la Y del protagonista
	ld c,(hl)			;4628
	add a,c			;4629
	ld c,001h		;462a
	add a,c			;462c
	ld (de),a			;462d   ; POKE 0xAE8A, agachadoAlto + Y + 1
	inc de			;462e
	ld a,(0d0c6h)		;462f   ; X: la X del protagonista
	ld c,001h		;4632
	add a,c			;4634
	ld (de),a			;4635   ; POKE 0xAE8B, X + 1
	inc de			;4636
	ld a,015h		;4637
	ld hl,0da03h		;4639   ; agachadoAlto: lo que baja al agacharse
	ld c,(hl)			;463c
	sub c			;463d
	ld (de),a			;463e   ; POKE 0xAE8C, 21 - agachadoAlto
	inc de			;463f
	ld a,004h		;4640
	ld (de),a			;4642   ; POKE 0xAE8D, 4
	inc de			;4643
	ld a,0ffh		;4644
	ld (de),a			;4646   ; POKE 0xAE8E, 255
	ld a,(0d9cbh)		;4647   ; escudo: el dibujo de lo que lleva alrededor; 0, nada
	or a			;464a
	jp z,pinta_protagonista		;464b   ; IF escudo = 0 GOTO pinta_protagonista
	ld a,(0da05h)		;464e   ; cuentaEscudo: cuadros desde el ultimo cambio
	ld c,001h		;4651
	add a,c			;4653
	ld (0da05h),a		;4654   ; cuentaEscudo = cuentaEscudo + 1
	ld a,(0da05h)		;4657   ; cuentaEscudo: cuadros desde el ultimo cambio
	ld e,a			;465a
	ld a,(0da07h)		;465b   ; ritmoEscudo: cada cuantos cambia
	cp e			;465e
	jp nz,pinta_protagonista		;465f   ; IF ritmoEscudo <> cuentaEscudo GOTO pinta_protagonista
	ld hl,0d098h		;4662   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;4665
	ld a,008h		;4666
	ld hl,0d9f9h		;4668   ; agachado: esta agachado
	ld c,(hl)			;466b
	call v_multiplica_byte		;466c
	ld hl,0d0c8h		;466f   ; Y: la Y del protagonista
	ld c,(hl)			;4672
	add a,c			;4673
	ld c,006h		;4674
	sub c			;4676
	ld (de),a			;4677   ; POKE 0xD098 (pY), 8 * agachado + Y - 6
	inc de			;4678
	ld a,(0d0c6h)		;4679   ; X: la X del protagonista
	ld c,001h		;467c
	sub c			;467e
	ld (de),a			;467f   ; POKE 0xD099 (pX), X - 1
	ld hl,(0d9cbh)		;4680   ; escudo: el dibujo de lo que lleva alrededor; 0, nada
	ld bc,00082h		;4683
	call v_multiplica		;4686
	ld bc,(0da09h)		;4689   ; pEscudo: sus dibujos
	add hl,bc			;468d
	ld (0d09ah),hl		;468e   ; pDibujo = escudo * 130 + pEscudo
	ld hl,0d1bch		;4691   ; color: el color con el que se pinta
	ex de,hl			;4694
	ld a,080h		;4695
	ld (de),a			;4697   ; POKE 0xD1BC (color), 128
	call pinta		;4698   ; GOSUB pinta
	ld a,000h		;469b
	ld (0da05h),a		;469d   ; cuentaEscudo = 0
	ld a,(0d9cbh)		;46a0   ; escudo: el dibujo de lo que lleva alrededor; 0, nada
	ld c,001h		;46a3
	add a,c			;46a5
	ld (0d9cbh),a		;46a6   ; escudo = escudo + 1
	ld a,(0d9cbh)		;46a9   ; escudo: el dibujo de lo que lleva alrededor; 0, nada
	ld e,a			;46ac
	ld a,003h		;46ad
	cp e			;46af
	jp nz,pinta_protagonista		;46b0   ; IF escudo <> 3 GOTO pinta_protagonista
	ld a,001h		;46b3
	ld (0d9cbh),a		;46b5   ; escudo = 1
	ld a,(0da0bh)		;46b8   ; vueltasEscudo: las que lleva
	ld c,001h		;46bb
	add a,c			;46bd
	ld (0da0bh),a		;46be   ; vueltasEscudo = vueltasEscudo + 1
	ld a,(0da0bh)		;46c1   ; cien giros por marcha, y a la cuarta se acaba
	ld e,a			;46c4
	ld a,064h		;46c5
	cp e			;46c7
	jp nz,pinta_protagonista		;46c8   ; IF vueltasEscudo <> 100 GOTO pinta_protagonista
	ld a,000h		;46cb
	ld (0da0bh),a		;46cd   ; vueltasEscudo = 0
	ld a,(0da07h)		;46d0   ; ritmoEscudo: cada cuantos cambia
	ld c,001h		;46d3
	add a,c			;46d5
	ld (0da07h),a		;46d6   ; ritmoEscudo = ritmoEscudo + 1
	ld a,(0da07h)		;46d9   ; ritmoEscudo: cada cuantos cambia
	ld e,a			;46dc
	ld a,004h		;46dd
	cp e			;46df
	jp nz,pinta_protagonista		;46e0   ; IF ritmoEscudo <> 4 GOTO pinta_protagonista
	ld a,000h		;46e3
	ld (0d9cbh),a		;46e5   ; escudo = 0
pinta_protagonista:
	call mueve_explosiones		;46e8   ; GOSUB mueve_explosiones
	ld hl,0d1bch		;46eb   ; color: el color con el que se pinta
	ex de,hl			;46ee
	ld a,007h		;46ef
	ld (de),a			;46f1   ; POKE 0xD1BC (color), 7
	ld hl,0d098h		;46f2   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;46f5
	ld a,(0d0c8h)		;46f6   ; Y: la Y del protagonista
	ld (de),a			;46f9   ; POKE 0xD098 (pY), Y
	inc de			;46fa
	ld a,(0d0c6h)		;46fb   ; X: la X del protagonista
	ld (de),a			;46fe   ; POKE 0xD099 (pX), X
	ld hl,0b5a1h		;46ff   ; 0xB5A1 + el paso + el lado
	ld bc,(0d9fbh)		;4702   ; dibujoPaso: el paso que se pinta
	add hl,bc			;4706
	ld bc,(0d9d5h)		;4707   ; lado: los dibujos de cada lado: 0, derecha; 584, izquierda; 1168, trepando
	add hl,bc			;470b
	ld (0d09ah),hl		;470c   ; pDibujo = 0xB5A1 + dibujoPaso + lado
	call pinta		;470f   ; GOSUB pinta
	call mueve_balas		;4712   ; GOSUB mueve_balas
	call mueve_enemigos		;4715   ; GOSUB mueve_enemigos
	call mueve_disparos		;4718   ; GOSUB mueve_disparos
	ld a,(0da0dh)		;471b   ; el marcador y el dado de los enemigos, una vuelta de cada cinco
	ld c,001h		;471e
	add a,c			;4720
	ld (0da0dh),a		;4721   ; turnoMarcador = turnoMarcador + 1
	ld a,(0da0dh)		;4724   ; turnoMarcador: los puntos se escriben una vez de cada cinco
	ld e,a			;4727
	ld a,005h		;4728
	cp e			;472a
	jp nz,cierra_vuelta		;472b   ; IF turnoMarcador <> 5 GOTO cierra_vuelta
	call saca_enemigos		;472e   ; GOSUB saca_enemigos
	ld a,000h		;4731
	ld (0da0dh),a		;4733   ; turnoMarcador = 0
cierra_vuelta:
	call vuelca		;4736   ; GOSUB vuelca
	jp bucle		;4739   ; GOTO bucle

; ----------------------------------------------------------------------
; Tres dibujos de 146 bytes por lado; los otros dos lados van a 584 (izquierda) y 1168 (trepando)
; ----------------------------------------------------------------------
anda:
	ld hl,(0d9e9h)		;473c   ; ladoNuevo: hacia donde mira si anda
	ld (0d9d5h),hl		;473f   ; lado = ladoNuevo
	ld a,(0d9d1h)		;4742   ; salto: por donde va el salto; 0, no salta
	ld hl,0d9f9h		;4745   ; agachado: esta agachado
	ld c,(hl)			;4748
	or c			;4749
	ld hl,0da0fh		;474a   ; cayendo: no pisa nada
	ld c,(hl)			;474d
	or c			;474e
	or a			;474f
	jp nz,anda_si_puede		;4750   ; IF ((salto OR agachado) OR cayendo) <> 0 GOTO anda_si_puede
	ld hl,(0d9d3h)		;4753   ; paso: el dibujo del paso
	ld bc,00092h		;4756
	add hl,bc			;4759
	ld (0d9d3h),hl		;475a   ; paso = paso + 146
	ld hl,(0d9d3h)		;475d   ; paso: el dibujo del paso
	ex de,hl			;4760
	ld hl,0012ch		;4761
	xor a			;4764
	sbc hl,de		;4765
	jp nc,anda_si_puede		;4767   ; IF paso <= 300 GOTO anda_si_puede
	ld hl,00000h		;476a
	ld (0d9d3h),hl		;476d   ; paso = 0
anda_si_puede:
	ld a,(0d9d1h)		;4770   ; salto: por donde va el salto; 0, no salta
	or a			;4773
	jp nz,anda_si_puede_1		;4774   ; IF salto <> 0 GOTO anda_si_puede_1
	call mira_delante		;4777   ; GOSUB mira_delante
	ld a,(0da0fh)		;477a   ; cayendo: no pisa nada
	ld hl,0d9f9h		;477d   ; agachado: esta agachado
	ld c,(hl)			;4780
	or c			;4781
	ld hl,0da11h		;4782   ; tropieza: hay algo solido delante
	ld c,(hl)			;4785
	or c			;4786
	or a			;4787
	jp nz,anda_si_puede_1		;4788   ; IF ((cayendo OR agachado) OR tropieza) <> 0 GOTO anda_si_puede_1
	ld a,(0d0c6h)		;478b   ; X: la X del protagonista
	ld hl,0d9e7h		;478e   ; dx: lo que anda en este cuadro
	ld c,(hl)			;4791
	add a,c			;4792
	ld (0d0c6h),a		;4793   ; X = X + dx
anda_si_puede_1:
	ret			;4796   ; RETURN

; ----------------------------------------------------------------------
; El salto dura diez vueltas y sube lo que diga la tabla de 0x7C4E: hasta 20 lineas
; ----------------------------------------------------------------------
salta:
	ld hl,07c4eh		;4797
	ld bc,(0d9d1h)		;479a   ; salto: por donde va el salto; 0, no salta
	add hl,bc			;479e
	ld a,(hl)			;479f
	ld (0da13h),a		;47a0   ; alturaSalto = PEEK(0x7C4E + salto)
	ld a,(0da15h)		;47a3   ; saltoDesdeY: la Y de la que salta
	ld hl,0da13h		;47a6   ; alturaSalto: lo que sube en este paso
	ld c,(hl)			;47a9
	sub c			;47aa
	ld (0d0c8h),a		;47ab   ; Y = saltoDesdeY - alturaSalto
	ld a,(0d9d1h)		;47ae   ; salto: por donde va el salto; 0, no salta
	ld c,001h		;47b1
	add a,c			;47b3
	ld (0d9d1h),a		;47b4   ; salto = salto + 1
	ld a,(0d9d1h)		;47b7   ; salto: por donde va el salto; 0, no salta
	ld e,a			;47ba
	ld a,00ah		;47bb
	cp e			;47bd
	jp nz,salta_y_avanza		;47be   ; IF salto <> 10 GOTO salta_y_avanza
	ld a,000h		;47c1
	ld (0d9d1h),a		;47c3   ; salto = 0
salta_y_avanza:
	ld a,(0d9d1h)		;47c6   ; salto: por donde va el salto; 0, no salta
	ld e,a			;47c9
	ld a,004h		;47ca
	cp e			;47cc
	jp c,salta_y_avanza_1		;47cd   ; IF salto > 4 GOTO salta_y_avanza_1
	call mira_techo		;47d0   ; GOSUB mira_techo
salta_y_avanza_1:
	ld a,(0da17h)		;47d3   ; saltoDX: hacia donde salta
	ld (0d9e7h),a		;47d6   ; dx = saltoDX
	call mira_delante		;47d9   ; GOSUB mira_delante
	ld a,(0da11h)		;47dc   ; tropieza: hay algo solido delante
	or a			;47df
	jp nz,salta_y_avanza_2		;47e0   ; IF tropieza <> 0 GOTO salta_y_avanza_2
	ld a,(0d0c6h)		;47e3   ; X: la X del protagonista
	ld hl,0da17h		;47e6   ; saltoDX: hacia donde salta
	ld c,(hl)			;47e9
	add a,c			;47ea
	ld (0d0c6h),a		;47eb   ; X = X + saltoDX
salta_y_avanza_2:
	ret			;47ee   ; RETURN

; ----------------------------------------------------------------------
; Mira si pisa algo, en las tres lineas de debajo de los pies. Primero, el ascensor (clase 2); luego, lo solido
; ----------------------------------------------------------------------
cae:
	ld a,000h		;47ef
	ld (0d9fdh),a		;47f1   ; enAscensor = 0
	ld a,001h		;47f4
	ld (0da0fh),a		;47f6   ; cayendo = 1
	ld hl,0d098h		;47f9   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;47fc
	ld a,(0d0c8h)		;47fd   ; Y: la Y del protagonista
	ld c,018h		;4800
	add a,c			;4802
	ld (de),a			;4803   ; POKE 0xD098 (pY), Y + 24
	inc de			;4804
	ld a,(0d0c6h)		;4805   ; X: la X del protagonista
	ld (de),a			;4808   ; POKE 0xD099 (pX), X
	ld hl,00003h		;4809
	ld (0d0a0h),hl		;480c   ; alto = 3
	ld hl,00006h		;480f
	ld (0d0a2h),hl		;4812   ; ancho = 6
	ld hl,0ae39h		;4815   ; choquesDecorado: cinco bytes por pieza del decorado: clase, Y, X, alto y ancho
	ld (0d09ah),hl		;4818   ; pDibujo = &choquesDecorado
	ld hl,0b2cah		;481b   ; que busque la clase 2
	ld bc,0002ah		;481e
	add hl,bc			;4821
	ex de,hl			;4822
	ld a,002h		;4823
	ld (de),a			;4825   ; POKE 0xB2F4, 2
	call busca_clase		;4826   ; GOSUB busca_clase
	ld a,(0d09ch)		;4829   ; choque: 0xFFFF: no toca nada; si no, el numero de orden de lo que toca
	ld e,a			;482c
	ld a,0ffh		;482d
	cp e			;482f
	jp z,cae_sin_ascensor		;4830   ; IF choque = 255 GOTO cae_sin_ascensor
	jp monta_en_ascensor		;4833   ; GOTO monta_en_ascensor
cae_sin_ascensor:
	call choca_decorado		;4836   ; GOSUB choca_decorado
	ld a,(0d09ch)		;4839   ; choque: 0xFFFF: no toca nada; si no, el numero de orden de lo que toca
	ld e,a			;483c
	ld a,0ffh		;483d
	cp e			;483f
	jp nz,cae_mira		;4840   ; IF choque <> 255 GOTO cae_mira
	ld a,(0d0c8h)		;4843   ; Y: la Y del protagonista
	ld c,004h		;4846
	add a,c			;4848
	ld (0d0c8h),a		;4849   ; Y = Y + 4
	ret			;484c   ; RETURN
cae_mira:
	ld hl,(0d09eh)		;484d   ; pChoque: la ficha de lo que ha tocado
	ld a,(hl)			;4850
	ld (0da19h),a		;4851   ; claseTocada = PEEK(pChoque)
	ld a,(0da19h)		;4854   ; claseTocada: la clase de lo que toca
	ld e,a			;4857
	ld a,003h		;4858
	cp e			;485a
	jp c,cae_sobre		;485b   ; IF claseTocada > 3 GOTO cae_sobre
	ld hl,(0d09eh)		;485e   ; clases 0 a 3: suelo
	ld bc,00001h		;4861
	add hl,bc			;4864
	ld a,(hl)			;4865
	ld c,018h		;4866
	sub c			;4868
	ld (0d0c8h),a		;4869   ; Y = PEEK(pChoque + 1) - 24
	ld a,000h		;486c
	ld (0da0fh),a		;486e   ; cayendo = 0
	ld a,000h		;4871
	ld (0d9d1h),a		;4873   ; salto = 0
	ret			;4876   ; RETURN
cae_sobre:
	call pisa_mina		;4877   ; GOSUB pisa_mina
	ld a,(0d0c8h)		;487a   ; Y: la Y del protagonista
	ld c,004h		;487d
	add a,c			;487f
	ld (0d0c8h),a		;4880   ; Y = Y + 4
	ret			;4883   ; RETURN
mira_delante:
	ld a,0feh		;4884
	ld (0d9cfh),a		;4886   ; delante = 254
	ld a,(0d9e7h)		;4889   ; dx: lo que anda en este cuadro
	ld e,a			;488c
	ld a,002h		;488d
	cp e			;488f
	jp nz,mira_delante_1		;4890   ; IF dx <> 2 GOTO mira_delante_1
	ld a,006h		;4893
	ld (0d9cfh),a		;4895   ; delante = 6
mira_delante_1:
	ld hl,0d098h		;4898   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;489b
	ld a,(0d0c8h)		;489c   ; Y: la Y del protagonista
	ld c,004h		;489f
	add a,c			;48a1
	ld (de),a			;48a2   ; POKE 0xD098 (pY), Y + 4
	inc de			;48a3
	ld a,(0d0c6h)		;48a4   ; X: la X del protagonista
	ld hl,0d9cfh		;48a7   ; delante: donde se mira el choque de lado
	ld c,(hl)			;48aa
	add a,c			;48ab
	ld (de),a			;48ac   ; POKE 0xD099 (pX), X + delante
	ld hl,00010h		;48ad
	ld (0d0a0h),hl		;48b0   ; alto = 16
	ld hl,00002h		;48b3
	ld (0d0a2h),hl		;48b6   ; ancho = 2
	call choca_decorado		;48b9   ; GOSUB choca_decorado
	ld a,000h		;48bc
	ld (0da11h),a		;48be   ; tropieza = 0
	ld a,(0d09ch)		;48c1   ; choque: 0xFFFF: no toca nada; si no, el numero de orden de lo que toca
	ld e,a			;48c4
	ld a,0ffh		;48c5
	cp e			;48c7
	jp z,mira_delante_2		;48c8   ; IF choque = 255 GOTO mira_delante_2
	call choca_de_lado		;48cb   ; GOSUB choca_de_lado
mira_delante_2:
	ret			;48ce   ; RETURN
choca_de_lado:
	ld hl,(0d09eh)		;48cf   ; pChoque: la ficha de lo que ha tocado
	ld a,(hl)			;48d2
	ld (0da19h),a		;48d3   ; claseTocada = PEEK(pChoque)
	ld a,(0da19h)		;48d6   ; claseTocada: la clase de lo que toca
	ld e,a			;48d9
	ld a,003h		;48da
	cp e			;48dc
	jp c,choca_con_roca		;48dd   ; IF claseTocada > 3 GOTO choca_con_roca
	ld a,(0d9c7h)		;48e0   ; muriendo: cuadros desde que ha muerto; 0, vivo
	or a			;48e3
	jp nz,choca_con_roca		;48e4   ; IF muriendo <> 0 GOTO choca_con_roca
	ld a,001h		;48e7
	ld (0da11h),a		;48e9   ; tropieza = 1
	ret			;48ec   ; RETURN
choca_con_roca:
	ld a,(0da19h)		;48ed   ; claseTocada: la clase de lo que toca
	ld e,a			;48f0
	ld a,00ah		;48f1
	cp e			;48f3
	jp nz,choca_con_pinchos		;48f4   ; IF claseTocada <> 10 GOTO choca_con_pinchos
	ld a,(0d9cbh)		;48f7   ; escudo: el dibujo de lo que lleva alrededor; 0, nada
	or a			;48fa
	jp nz,choca_con_pinchos		;48fb   ; IF escudo <> 0 GOTO choca_con_pinchos
	ld a,001h		;48fe   ; la clase 10 solo deja pasar si se lleva algo alrededor
	ld (0da11h),a		;4900   ; tropieza = 1
	ld hl,00000h		;4903
	ex de,hl			;4906
	ld a,009h		;4907
	ld (de),a			;4909   ; POKE 0x0000, 9
	ret			;490a   ; RETURN
choca_con_pinchos:
	ld a,(0da19h)		;490b   ; claseTocada: la clase de lo que toca
	ld e,a			;490e
	ld a,00bh		;490f
	cp e			;4911
	jp nz,pisa_mina		;4912   ; IF claseTocada <> 11 GOTO pisa_mina
	ld a,(0d0c6h)		;4915   ; X: la X del protagonista
	ld e,a			;4918
	ld a,033h		;4919
	cp e			;491b
	jp nc,pisa_mina		;491c   ; IF X <= 51 GOTO pisa_mina
	ld a,0fbh		;491f   ; la clase 11 lo lanza hacia atras
	ld (0da17h),a		;4921   ; saltoDX = 251
	ld a,001h		;4924
	ld (0d9d1h),a		;4926   ; salto = 1
	ld a,(0d0c8h)		;4929   ; Y: la Y del protagonista
	ld (0da15h),a		;492c   ; saltoDesdeY = Y
	ret			;492f   ; RETURN

; ----------------------------------------------------------------------
; Clase 9: la mina. Explota, lo lanza de un salto y le cuesta una vida
; ----------------------------------------------------------------------
pisa_mina:
	ld a,(0da19h)		;4930   ; claseTocada: la clase de lo que toca
	ld e,a			;4933
	ld a,009h		;4934
	cp e			;4936
	jp nz,coge		;4937   ; IF claseTocada <> 9 GOTO coge
	ld a,(0d9c7h)		;493a   ; muriendo: cuadros desde que ha muerto; 0, vivo
	or a			;493d
	jp nz,coge		;493e   ; IF muriendo <> 0 GOTO coge
	ld hl,(0d09eh)		;4941   ; pChoque: la ficha de lo que ha tocado
	ld bc,00001h		;4944
	add hl,bc			;4947
	ld a,(hl)			;4948
	ld (0da1bh),a		;4949   ; minaY = PEEK(pChoque + 1)
	ld hl,0d098h		;494c   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;494f
	ld a,(0da1bh)		;4950   ; minaY: la Y de la mina que pisa
	ld c,012h		;4953
	sub c			;4955
	ld (de),a			;4956   ; POKE 0xD098 (pY), minaY - 18
	inc de			;4957
	ld hl,(0d09eh)		;4958   ; pChoque: la ficha de lo que ha tocado
	ld bc,00002h		;495b
	add hl,bc			;495e
	ld a,(hl)			;495f
	ld c,001h		;4960
	sub c			;4962
	ld (de),a			;4963   ; POKE 0xD099 (pX), PEEK(pChoque + 2) - 1
	ld a,000h		;4964
	ld (0da1dh),a		;4966   ; claseExplosion = 0
	ld a,008h		;4969
	ld (0da1fh),a		;496b   ; cuantasExplosiones = 8
	call explosiones_juntas		;496e   ; GOSUB explosiones_juntas
	ld a,000h		;4971
	ld hl,0d9e7h		;4973   ; dx: lo que anda en este cuadro
	ld c,(hl)			;4976
	sub c			;4977
	ld (0da17h),a		;4978   ; saltoDX = 0 - dx
	ld a,(0da1bh)		;497b   ; minaY: la Y de la mina que pisa
	ld c,018h		;497e
	sub c			;4980
	ld (0da15h),a		;4981   ; saltoDesdeY = minaY - 24
	ld a,001h		;4984
	ld (0d9d1h),a		;4986   ; salto = 1
	call muere		;4989   ; GOSUB muere
	ld hl,00000h		;498c   ; el efecto lleva ruido, pero en esta voz se abre el del canal C y no se oye (0xCF53 en la primera parte, aqui 0x706D)
	ld (0d098h),hl		;498f   ; pY = 0
	ld hl,07117h		;4992
	ld (0d09ah),hl		;4995   ; pDibujo = 0x7117
	ld a,001h		;4998
	ld (0da21h),a		;499a   ; ritmo = 1
	call suena_a_ritmo		;499d   ; GOSUB suena_a_ritmo

; ----------------------------------------------------------------------
; Clase 4, energia; 6, cinco granadas; 7, el traje
; ----------------------------------------------------------------------
coge:
	ld a,(0da19h)		;49a0   ; claseTocada: la clase de lo que toca
	ld e,a			;49a3
	ld a,004h		;49a4
	cp e			;49a6
	jp nz,coge_granadas		;49a7   ; IF claseTocada <> 4 GOTO coge_granadas
	call llena_energia		;49aa   ; GOSUB llena_energia
	ld a,000h		;49ad
	ld (0d9d1h),a		;49af   ; salto = 0
	ld hl,00002h		;49b2
	ld (0d098h),hl		;49b5   ; pY = 2
	ld hl,07171h		;49b8
	ld (0d09ah),hl		;49bb   ; pDibujo = 0x7171
	ld a,003h		;49be
	ld (0da21h),a		;49c0   ; ritmo = 3
	call suena_a_ritmo		;49c3   ; GOSUB suena_a_ritmo
	ret			;49c6   ; RETURN
coge_granadas:
	ld a,(0da19h)		;49c7   ; claseTocada: la clase de lo que toca
	ld e,a			;49ca
	ld a,006h		;49cb
	cp e			;49cd
	jp nz,coge_traje		;49ce   ; IF claseTocada <> 6 GOTO coge_traje
	ld a,(0d9c3h)		;49d1   ; granadas: las que quedan
	ld c,005h		;49d4
	add a,c			;49d6
	ld (0d9c3h),a		;49d7   ; granadas = granadas + 5
	call pinta_granadas		;49da   ; GOSUB pinta_granadas
	ld hl,(0da23h)		;49dd   ; pChoques: donde sigue la tabla de choques
	ex de,hl			;49e0
	ld a,0ffh		;49e1
	ld (de),a			;49e3   ; POKE pChoques, 255
	ld hl,(0da25h)		;49e4   ; pObjeto: el objeto de la pantalla
	ex de,hl			;49e7
	ld a,0ffh		;49e8
	ld (de),a			;49ea   ; POKE pObjeto, 255
	ld hl,00000h		;49eb
	ld (0d9d9h),hl		;49ee   ; pPremio = 0
	ld hl,00000h		;49f1   ; otro resto: escribe en la ROM
	ex de,hl			;49f4
	ld a,009h		;49f5
	ld (de),a			;49f7   ; POKE 0x0000, 9

; ----------------------------------------------------------------------
; El traje le da vueltas alrededor y, mientras se tiene, caer al agua no mata: lleva a la pantalla 21
; ----------------------------------------------------------------------
coge_traje:
	ld a,(0da19h)		;49f8   ; claseTocada: la clase de lo que toca
	ld e,a			;49fb
	ld a,007h		;49fc
	cp e			;49fe
	jp nz,coge_fin		;49ff   ; IF claseTocada <> 7 GOTO coge_fin
	ld hl,0a6ebh		;4a02
	ld bc,00022h		;4a05
	add hl,bc			;4a08
	ld (0da09h),hl		;4a09   ; pEscudo = 0xA70D
	ld a,001h		;4a0c
	ld (0d9cbh),a		;4a0e   ; escudo = 1
	ld a,001h		;4a11
	ld (0da07h),a		;4a13   ; ritmoEscudo = 1
	ld a,000h		;4a16
	ld (0da0bh),a		;4a18   ; vueltasEscudo = 0
	ld a,000h		;4a1b
	ld (0da05h),a		;4a1d   ; cuentaEscudo = 0
	ld hl,(0da25h)		;4a20   ; pObjeto: el objeto de la pantalla
	ex de,hl			;4a23
	ld a,0ffh		;4a24
	ld (de),a			;4a26   ; POKE pObjeto, 255
	ld hl,(0da23h)		;4a27   ; pChoques: donde sigue la tabla de choques
	ex de,hl			;4a2a
	ld a,0ffh		;4a2b
	ld (de),a			;4a2d   ; POKE pChoques, 255
	ld hl,00000h		;4a2e
	ld (0d9d9h),hl		;4a31   ; pPremio = 0
	ld a,001h		;4a34   ; al perder una vida se pone a 0 (0x4332), y el objeto ya no esta: sin otro traje no hay manera de llegar a la 21
	ld (0d9c5h),a		;4a36   ; traje = 1
	ld hl,00000h		;4a39
	ld (0d098h),hl		;4a3c   ; pY = 0
	ld hl,07081h		;4a3f
	ld (0d09ah),hl		;4a42   ; pDibujo = 0x7081
	ld a,002h		;4a45
	ld (0da21h),a		;4a47   ; ritmo = 2
	call suena_a_ritmo		;4a4a   ; GOSUB suena_a_ritmo
coge_fin:
	ret			;4a4d   ; RETURN

; ----------------------------------------------------------------------
; La barra de energia: cuatro caracteres pintados de arriba abajo en la columna 22, con color 0x81
; ----------------------------------------------------------------------
llena_energia:
	ld hl,0d1bch		;4a4e   ; color: el color con el que se pinta
	ex de,hl			;4a51
	ld a,081h		;4a52
	ld (de),a			;4a54   ; POKE 0xD1BC (color), 129
	ld hl,0b11ch		;4a55
	ld (0da27h),hl		;4a58   ; pBarra = 0xB11C
	ld a,000h		;4a5b
	ld (0d9ffh),a		;4a5d   ; golpes = 0
	ld hl,00008h		;4a60
	ld (0d0a0h),hl		;4a63   ; alto = 8
	ld hl,00001h		;4a66
	ld (0d0a2h),hl		;4a69   ; ancho = 1
	ld hl,00088h		;4a6c
	ld (0d0b2h),hl		;4a6f   ; N = 136
	ld hl,000a0h		;4a72
	inc hl			;4a75
	ld (0d0e6h),hl		;4a76   ; finN = 161
llena_energia_1:
	ld hl,0d098h		;4a79   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;4a7c
	ld a,(0d0b2h)		;4a7d   ; N: la variable N
	ld (de),a			;4a80   ; POKE 0xD098 (pY), N
	inc de			;4a81
	ld a,016h		;4a82
	ld (de),a			;4a84   ; POKE 0xD099 (pX), 22
	ld hl,0aa77h		;4a85
	ld bc,00018h		;4a88
	add hl,bc			;4a8b
	ld (0d09ah),hl		;4a8c   ; pDibujo = 0xAA8F
	call pinta_pieza_lib		;4a8f   ; GOSUB pinta_pieza_lib   (a=22, hl=0xAA8F, bc=24)
	ld hl,(0d0b2h)		;4a92   ; N: la variable N
	ld bc,00007h		;4a95
	add hl,bc			;4a98
	ld (0d0b2h),hl		;4a99   ; N = N + 7
	ld hl,(0d0b2h)		;4a9c   ; N: la variable N
	inc hl			;4a9f
	ld (0d0b2h),hl		;4aa0   ; N = N + 1
	ld de,(0d0e6h)		;4aa3   ; finN: el de N
	xor a			;4aa7
	sbc hl,de		;4aa8
	jp c,llena_energia_1		;4aaa   ; IF N < finN GOTO llena_energia_1
	ret			;4aad   ; RETURN
mira_techo:
	ld hl,0d098h		;4aae   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;4ab1
	ld a,(0d0c8h)		;4ab2   ; Y: la Y del protagonista
	ld (de),a			;4ab5   ; POKE 0xD098 (pY), Y
	inc de			;4ab6
	ld a,(0d0c6h)		;4ab7   ; X: la X del protagonista
	ld (de),a			;4aba   ; POKE 0xD099 (pX), X
	ld hl,00004h		;4abb
	ld (0d0a0h),hl		;4abe   ; alto = 4
	ld hl,00006h		;4ac1
	ld (0d0a2h),hl		;4ac4   ; ancho = 6
	call choca_decorado		;4ac7   ; GOSUB choca_decorado
	ld a,(0d09ch)		;4aca   ; choque: 0xFFFF: no toca nada; si no, el numero de orden de lo que toca
	ld e,a			;4acd
	ld a,0ffh		;4ace
	cp e			;4ad0
	jp z,mira_techo_1		;4ad1   ; IF choque = 255 GOTO mira_techo_1
	ld hl,(0d09eh)		;4ad4   ; pChoque: la ficha de lo que ha tocado
	ld a,(hl)			;4ad7
	ld (0da19h),a		;4ad8   ; claseTocada = PEEK(pChoque)
	call coge		;4adb   ; GOSUB coge
mira_techo_1:
	ret			;4ade   ; RETURN
sube_o_baja:
	ld a,(0d9e5h)		;4adf   ; trepando: esta en una escalera
	or a			;4ae2
	jp z,sube_o_baja_1		;4ae3   ; IF trepando = 0 GOTO sube_o_baja_1
	jp trepa		;4ae6   ; GOTO trepa
sube_o_baja_1:
	ld a,(0da0fh)		;4ae9   ; cayendo: no pisa nada
	or a			;4aec
	jp z,sube_o_baja_2		;4aed   ; IF cayendo = 0 GOTO sube_o_baja_2
	ret			;4af0   ; RETURN
sube_o_baja_2:
	ld hl,0b2cah		;4af1   ; las escaleras son aqui la clase 8
	ld bc,0002ah		;4af4
	add hl,bc			;4af7
	ex de,hl			;4af8
	ld a,008h		;4af9
	ld (de),a			;4afb   ; POKE 0xB2F4, 8
	ld a,(0d9f1h)		;4afc   ; dyEscalera: hacia donde trepa
	ld e,a			;4aff
	ld a,004h		;4b00
	cp e			;4b02
	jp nz,sube_o_baja_3		;4b03   ; IF dyEscalera <> 4 GOTO sube_o_baja_3
	ld a,018h		;4b06
	ld (0d9f3h),a		;4b08   ; miraEscalera = 24
	call busca_escalera		;4b0b   ; GOSUB busca_escalera
	ld a,(0d09ch)		;4b0e   ; choque: 0xFFFF: no toca nada; si no, el numero de orden de lo que toca
	ld e,a			;4b11
	ld a,0ffh		;4b12
	cp e			;4b14
	jp nz,sube_o_baja_3		;4b15   ; IF choque <> 255 GOTO sube_o_baja_3
	jp se_agacha		;4b18   ; GOTO se_agacha
sube_o_baja_3:
	ld a,000h		;4b1b
	ld (0d9e5h),a		;4b1d   ; trepando = 0
	call busca_escalera		;4b20   ; GOSUB busca_escalera
	ld a,(0d09ch)		;4b23   ; choque: 0xFFFF: no toca nada; si no, el numero de orden de lo que toca
	ld e,a			;4b26
	ld a,0ffh		;4b27
	cp e			;4b29
	jp z,se_agacha		;4b2a   ; IF choque = 255 GOTO se_agacha
	ld a,001h		;4b2d
	ld (0d9e5h),a		;4b2f   ; trepando = 1
	ld hl,(0d9d5h)		;4b32   ; lado: los dibujos de cada lado: 0, derecha; 584, izquierda; 1168, trepando
	ld (0da29h),hl		;4b35   ; ladoGuardado = lado
	ld hl,00000h		;4b38
	ld (0d9d3h),hl		;4b3b   ; paso = 0
	ld hl,00000h		;4b3e
	ld (0d9fbh),hl		;4b41   ; dibujoPaso = 0
	ld hl,00490h		;4b44
	ld (0d9d5h),hl		;4b47   ; lado = 1168
	ld hl,(0d09eh)		;4b4a   ; se pone a la X de la escalera
	ld bc,00002h		;4b4d
	add hl,bc			;4b50
	ld a,(hl)			;4b51
	ld (0d0c6h),a		;4b52   ; X = PEEK(pChoque + 2)
	ret			;4b55   ; RETURN
se_agacha:
	ld a,(0d9f1h)		;4b56   ; dyEscalera: hacia donde trepa
	ld e,a			;4b59
	ld a,004h		;4b5a
	cp e			;4b5c
	jp nz,salta_empieza		;4b5d   ; IF dyEscalera <> 4 GOTO salta_empieza
	ld a,010h		;4b60
	ld (0d9cdh),a		;4b62   ; altoArma = 16
	ld a,001h		;4b65
	ld (0d9f9h),a		;4b67   ; agachado = 1
	ld hl,001b6h		;4b6a
	ld (0d9fbh),hl		;4b6d   ; dibujoPaso = 438
	ret			;4b70   ; RETURN
salta_empieza:
	ld a,(0d0c8h)		;4b71   ; Y: la Y del protagonista
	ld (0da15h),a		;4b74   ; saltoDesdeY = Y
	ld a,(0d9e7h)		;4b77   ; dx: lo que anda en este cuadro
	ld (0da17h),a		;4b7a   ; saltoDX = dx
	ld a,001h		;4b7d
	ld (0d9d1h),a		;4b7f   ; salto = 1
	ret			;4b82   ; RETURN
busca_escalera:
	ld hl,0d098h		;4b83   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;4b86
	ld a,(0d0c8h)		;4b87   ; Y: la Y del protagonista
	ld hl,0d9f3h		;4b8a   ; miraEscalera: a que altura busca la escalera
	ld c,(hl)			;4b8d
	add a,c			;4b8e
	ld (de),a			;4b8f   ; POKE 0xD098 (pY), Y + miraEscalera
	inc de			;4b90
	ld a,(0d0c6h)		;4b91   ; X: la X del protagonista
	ld (de),a			;4b94   ; POKE 0xD099 (pX), X
	ld hl,00006h		;4b95
	ld (0d0a2h),hl		;4b98   ; ancho = 6
	ld hl,0ae39h		;4b9b   ; choquesDecorado: cinco bytes por pieza del decorado: clase, Y, X, alto y ancho
	ld (0d09ah),hl		;4b9e   ; pDibujo = &choquesDecorado
	call busca_clase		;4ba1   ; GOSUB busca_clase
	ret			;4ba4   ; RETURN
trepa:
	ld a,(0d0c8h)		;4ba5   ; Y: la Y del protagonista
	ld hl,0d9f1h		;4ba8   ; dyEscalera: hacia donde trepa
	ld c,(hl)			;4bab
	add a,c			;4bac
	ld (0d0c8h),a		;4bad   ; Y = Y + dyEscalera
	ld hl,(0d9d3h)		;4bb0   ; paso: el dibujo del paso
	ld bc,00092h		;4bb3
	add hl,bc			;4bb6
	ld (0d9d3h),hl		;4bb7   ; paso = paso + 146
	ld hl,(0d9d3h)		;4bba   ; paso: el dibujo del paso
	ex de,hl			;4bbd
	ld hl,00124h		;4bbe
	xor a			;4bc1
	sbc hl,de		;4bc2
	jp nz,trepa_1		;4bc4   ; IF paso <> 292 GOTO trepa_1
	ld hl,00000h		;4bc7
	ld (0d9d3h),hl		;4bca   ; paso = 0
trepa_1:
	ld a,(0d9f1h)		;4bcd   ; dyEscalera: hacia donde trepa
	ld e,a			;4bd0
	ld a,004h		;4bd1
	cp e			;4bd3
	jp nz,trepa_2		;4bd4   ; IF dyEscalera <> 4 GOTO trepa_2
	ld a,018h		;4bd7
	ld (0d9f3h),a		;4bd9   ; miraEscalera = 24
trepa_2:
	call busca_escalera		;4bdc   ; GOSUB busca_escalera
	ld a,(0d09ch)		;4bdf   ; choque: 0xFFFF: no toca nada; si no, el numero de orden de lo que toca
	ld e,a			;4be2
	ld a,0ffh		;4be3
	cp e			;4be5
	jp nz,trepa_3		;4be6   ; IF choque <> 255 GOTO trepa_3
	ld a,000h		;4be9
	ld (0d9e5h),a		;4beb   ; trepando = 0
	ld hl,(0da29h)		;4bee   ; ladoGuardado: hacia donde miraba antes de trepar
	ld (0d9d5h),hl		;4bf1   ; lado = ladoGuardado
trepa_3:
	ret			;4bf4   ; RETURN

; ----------------------------------------------------------------------
; Tres sitios, para disparos y granadas: con las granadas en el aire se dispara menos
; ----------------------------------------------------------------------
dispara:
	ld hl,0addfh		;4bf5   ; disparos: tres, de cuatro bytes
	ld (0d0b2h),hl		;4bf8   ; N = &disparos
	ld hl,0000bh		;4bfb
	ld bc,0addfh		;4bfe   ; disparos: tres, de cuatro bytes
	add hl,bc			;4c01
	inc hl			;4c02
	ld (0d0e6h),hl		;4c03   ; finN = 0xADEB
dispara_busca:
	ld hl,(0d0b2h)		;4c06   ; N: la variable N
	ld a,(hl)			;4c09
	or a			;4c0a
	jp nz,dispara_busca_1		;4c0b   ; IF PEEK(N) <> 0 GOTO dispara_busca_1
	call prepara_disparo		;4c0e   ; GOSUB prepara_disparo
	ld hl,(0d0b2h)		;4c11   ; N: la variable N
	ex de,hl			;4c14
	ld a,(0da2bh)		;4c15   ; disparoDesdeDX: hacia donde sale el disparo
	ld (de),a			;4c18   ; POKE N, disparoDesdeDX
	inc de			;4c19
	ld a,(0d0c8h)		;4c1a   ; Y: la Y del protagonista
	ld hl,0d9cdh		;4c1d   ; altoArma: a que altura del cuerpo sale el disparo
	ld c,(hl)			;4c20
	add a,c			;4c21
	ld hl,0d9efh		;4c22   ; subeGranada: lo que sale mas arriba que un disparo
	ld c,(hl)			;4c25
	sub c			;4c26
	ld (de),a			;4c27   ; POKE N + 1, Y + altoArma - subeGranada
	inc de			;4c28
	ld a,(0d0c6h)		;4c29   ; X: la X del protagonista
	ld hl,0da2dh		;4c2c   ; disparoDesdeX: por que lado
	ld c,(hl)			;4c2f
	add a,c			;4c30
	ld (de),a			;4c31   ; POKE N + 2, X + disparoDesdeX
	inc de			;4c32
	ld a,(0d9edh)		;4c33   ; dibujoGranada: 0, un disparo; si no, el dibujo de la granada
	ld (de),a			;4c36   ; POKE N + 3, dibujoGranada
	ret			;4c37   ; RETURN
dispara_busca_1:
	ld hl,(0d0b2h)		;4c38   ; N: la variable N
	ld bc,00003h		;4c3b
	add hl,bc			;4c3e
	ld (0d0b2h),hl		;4c3f   ; N = N + 3
	ld hl,(0d0b2h)		;4c42   ; N: la variable N
	inc hl			;4c45
	ld (0d0b2h),hl		;4c46   ; N = N + 1
	ld de,(0d0e6h)		;4c49   ; finN: el de N
	xor a			;4c4d
	sbc hl,de		;4c4e
	jp c,dispara_busca		;4c50   ; IF N < finN GOTO dispara_busca
	ret			;4c53   ; RETURN
prepara_disparo:
	ld a,044h		;4c54
	ld (0d9f7h),a		;4c56   ; dibujoGranadaLado = 68
	ld a,0fch		;4c59
	ld (0da2bh),a		;4c5b   ; disparoDesdeDX = 252
	ld a,0feh		;4c5e
	ld (0da2dh),a		;4c60   ; disparoDesdeX = 254
	ld hl,(0d9d5h)		;4c63   ; lado: los dibujos de cada lado: 0, derecha; 584, izquierda; 1168, trepando
	ld a,h			;4c66
	or l			;4c67
	jp nz,prepara_sonido		;4c68   ; IF lado <> 0 GOTO prepara_sonido
	ld a,006h		;4c6b
	ld (0da2dh),a		;4c6d   ; disparoDesdeX = 6
	ld a,012h		;4c70
	ld (0d9f7h),a		;4c72   ; dibujoGranadaLado = 18
	ld a,004h		;4c75
	ld (0da2bh),a		;4c77   ; disparoDesdeDX = 4
prepara_sonido:
	ld hl,00000h		;4c7a
	ld (0d098h),hl		;4c7d   ; pY = 0
	ld hl,07135h		;4c80
	ld (0d09ah),hl		;4c83   ; pDibujo = 0x7135
	ld a,000h		;4c86
	ld (0da21h),a		;4c88   ; ritmo = 0
	ld a,(0d9edh)		;4c8b   ; dibujoGranada: 0, un disparo; si no, el dibujo de la granada
	or a			;4c8e
	jp z,prepara_sonido_1		;4c8f   ; IF dibujoGranada = 0 GOTO prepara_sonido_1
	ld hl,070c7h		;4c92
	ld (0d09ah),hl		;4c95   ; pDibujo = 0x70C7
prepara_sonido_1:
	call suena_a_ritmo		;4c98   ; GOSUB suena_a_ritmo
	ret			;4c9b   ; RETURN
mueve_disparos:
	ld hl,0d1bch		;4c9c   ; color: el color con el que se pinta
	ex de,hl			;4c9f
	ld a,006h		;4ca0
	ld (de),a			;4ca2   ; POKE 0xD1BC (color), 6
	ld a,000h		;4ca3
	ld (0da1dh),a		;4ca5   ; claseExplosion = 0
	ld hl,0addfh		;4ca8   ; disparos: tres, de cuatro bytes
	ld (0d0b2h),hl		;4cab   ; N = &disparos
	ld hl,0000bh		;4cae
	ld bc,0addfh		;4cb1   ; disparos: tres, de cuatro bytes
	add hl,bc			;4cb4
	inc hl			;4cb5
	ld (0d0e6h),hl		;4cb6   ; finN = 0xADEB
mueve_un_disparo:
	ld hl,(0d0b2h)		;4cb9   ; N: la variable N
	ld a,(hl)			;4cbc
	ld (0da2fh),a		;4cbd   ; disparoDX = PEEK(N)
	ld a,(0da2fh)		;4cc0   ; disparoDX: hacia donde va el que se mueve
	or a			;4cc3
	jp nz,mueve_un_disparo_1		;4cc4   ; IF disparoDX <> 0 GOTO mueve_un_disparo_1
	jp mueve_disparo_avanza_1		;4cc7   ; GOTO mueve_disparo_avanza_1
mueve_un_disparo_1:
	ld hl,(0d0b2h)		;4cca   ; N: la variable N
	ld bc,00003h		;4ccd
	add hl,bc			;4cd0
	ld a,(hl)			;4cd1
	ld (0d9f7h),a		;4cd2   ; dibujoGranadaLado = PEEK(N + 3)
	ld hl,0d098h		;4cd5   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;4cd8
	ld hl,(0d0b2h)		;4cd9   ; N: la variable N
	ld bc,00001h		;4cdc
	add hl,bc			;4cdf
	ld a,(hl)			;4ce0
	inc hl			;4ce1
	ld h,(hl)			;4ce2
	ld l,a			;4ce3
	call v_doke		;4ce4   ; DOKE &pY, DEEK(N + 1)
	ld hl,0b5a1h		;4ce7
	ld bc,005b4h		;4cea
	add hl,bc			;4ced
	ld bc,(0d9f7h)		;4cee   ; dibujoGranadaLado: su dibujo segun el lado
	add hl,bc			;4cf2
	ld (0d09ah),hl		;4cf3   ; pDibujo = 0xBB55 + dibujoGranadaLado
	call pinta		;4cf6   ; GOSUB pinta
	ld hl,00005h		;4cf9
	ld (0d0a0h),hl		;4cfc   ; alto = 5
	ld hl,00004h		;4cff
	ld (0d0a2h),hl		;4d02   ; ancho = 4
	ld a,(0d9f7h)		;4d05   ; la granada atraviesa el decorado: solo mira los enemigos
	or a			;4d08
	jp z,mueve_un_disparo_2		;4d09   ; IF dibujoGranadaLado = 0 GOTO mueve_un_disparo_2
	ld hl,00018h		;4d0c
	ld (0d0a0h),hl		;4d0f   ; alto = 24
	jp mueve_disparo_enemigo		;4d12   ; GOTO mueve_disparo_enemigo
mueve_un_disparo_2:
	call choca_decorado		;4d15   ; GOSUB choca_decorado
	ld a,(0d09ch)		;4d18   ; choque: 0xFFFF: no toca nada; si no, el numero de orden de lo que toca
	ld e,a			;4d1b
	ld a,0ffh		;4d1c
	cp e			;4d1e
	jp z,mueve_disparo_enemigo		;4d1f   ; IF choque = 255 GOTO mueve_disparo_enemigo
	call decorado_tocado		;4d22   ; GOSUB decorado_tocado
	call estatua_tocada		;4d25   ; GOSUB estatua_tocada
mueve_disparo_enemigo:
	call choca_enemigo		;4d28   ; GOSUB choca_enemigo
	ld a,(0d09ch)		;4d2b   ; choque: 0xFFFF: no toca nada; si no, el numero de orden de lo que toca
	ld e,a			;4d2e
	ld a,0ffh		;4d2f
	cp e			;4d31
	jp z,mueve_disparo_avanza		;4d32   ; IF choque = 255 GOTO mueve_disparo_avanza
	ld a,001h		;4d35
	ld (0da31h),a		;4d37   ; esDisparo = 1
	call enemigo_tocado		;4d3a   ; GOSUB enemigo_tocado
mueve_disparo_avanza:
	ld hl,(0d0b2h)		;4d3d   ; N: la variable N
	ld bc,00002h		;4d40
	add hl,bc			;4d43
	ex de,hl			;4d44
	ld hl,(0d0b2h)		;4d45   ; N: la variable N
	ld bc,00002h		;4d48
	add hl,bc			;4d4b
	ld a,(hl)			;4d4c
	ld hl,0da2fh		;4d4d   ; disparoDX: hacia donde va el que se mueve
	ld c,(hl)			;4d50
	add a,c			;4d51
	ld (de),a			;4d52   ; POKE N + 2, PEEK(N + 2) + disparoDX
	ld hl,(0d0b2h)		;4d53   ; N: la variable N
	ld bc,00002h		;4d56
	add hl,bc			;4d59
	ld a,(hl)			;4d5a
	ld e,a			;4d5b
	ld a,03ch		;4d5c
	cp e			;4d5e
	jp nc,mueve_disparo_avanza_1		;4d5f   ; IF PEEK(N + 2) <= 60 GOTO mueve_disparo_avanza_1
	ld hl,(0d0b2h)		;4d62   ; N: la variable N
	ex de,hl			;4d65
	ld a,000h		;4d66
	ld (de),a			;4d68   ; POKE N, 0
mueve_disparo_avanza_1:
	ld hl,(0d0b2h)		;4d69   ; N: la variable N
	ld bc,00003h		;4d6c
	add hl,bc			;4d6f
	ld (0d0b2h),hl		;4d70   ; N = N + 3
	ld hl,(0d0b2h)		;4d73   ; N: la variable N
	inc hl			;4d76
	ld (0d0b2h),hl		;4d77   ; N = N + 1
	ld de,(0d0e6h)		;4d7a   ; finN: el de N
	xor a			;4d7e
	sbc hl,de		;4d7f
	jp c,mueve_un_disparo		;4d81   ; IF N < finN GOTO mueve_un_disparo
	ret			;4d84   ; RETURN
enemigo_tocado:
	ld hl,(0d09eh)		;4d85   ; los que estan naciendo no se tocan
	ld bc,00009h		;4d88
	add hl,bc			;4d8b
	ld a,(hl)			;4d8c
	ld e,a			;4d8d
	ld a,005h		;4d8e
	cp e			;4d90
	jp c,enemigo_tocado_1		;4d91   ; IF PEEK(pChoque + 9) > 5 GOTO enemigo_tocado_1
	ret			;4d94   ; RETURN
enemigo_tocado_1:
	ld a,004h		;4d95
	ld (0da1fh),a		;4d97   ; cuantasExplosiones = 4
	ld a,(0d9f7h)		;4d9a   ; dibujoGranadaLado: su dibujo segun el lado
	or a			;4d9d
	jp nz,enemigo_tocado_granada		;4d9e   ; IF dibujoGranadaLado <> 0 GOTO enemigo_tocado_granada
	ld hl,(0d0b2h)		;4da1   ; N: la variable N
	ex de,hl			;4da4
	ld a,000h		;4da5
	ld (de),a			;4da7   ; POKE N, 0
	ld a,000h		;4da8
	ld (0da1dh),a		;4daa   ; claseExplosion = 0
	call nueva_explosion		;4dad   ; GOSUB nueva_explosion
	ld hl,00000h		;4db0
	ex de,hl			;4db3
	ld a,006h		;4db4
	ld (de),a			;4db6   ; POKE 0x0000, 6
	call enemigo_golpeado		;4db7   ; GOSUB enemigo_golpeado
	ret			;4dba   ; RETURN
enemigo_tocado_granada:
	ld a,003h		;4dbb
	ld (0da1dh),a		;4dbd   ; claseExplosion = 3
	call nueva_explosion		;4dc0   ; GOSUB nueva_explosion
	call enemigo_muere		;4dc3   ; GOSUB enemigo_muere; una granada lo mata de una vez, aguante lo que aguante; y sigue adelante
	ret			;4dc6   ; RETURN

; ----------------------------------------------------------------------
; ===== EL SECRETO DE LA PANTALLA 12 ===== La estatua con cuernos del piso de arriba (clase 3) cuenta los disparos que recibe. Al llegar a cuarenta, el
; protagonista se queda con unos rayos alrededor (0x9AEB)
; ----------------------------------------------------------------------
estatua_tocada:
	ld hl,(0d09eh)		;4dc7   ; pChoque: la ficha de lo que ha tocado
	ld a,(hl)			;4dca
	ld e,a			;4dcb
	ld a,003h		;4dcc
	cp e			;4dce
	jp nz,estatua_tocada_1		;4dcf   ; IF PEEK(pChoque) <> 3 GOTO estatua_tocada_1
	call un_byte_al_azar		;4dd2   ; GOSUB un_byte_al_azar; un trozo salta de un color al azar
	ld a,(0da33h)		;4dd5   ; azar: un byte al azar
	ld c,080h		;4dd8
	call v_divide_byte		;4dda
	ld c,001h		;4ddd
	add a,c			;4ddf
	ld c,003h		;4de0
	call v_multiplica_byte		;4de2
	ld (0da1dh),a		;4de5   ; claseExplosion = (azar / 128 + 1) * 3
	ld hl,(0d09eh)		;4de8   ; pChoque: la ficha de lo que ha tocado
	ld bc,00001h		;4deb
	add hl,bc			;4dee
	ld a,(hl)			;4def
	ld (0da35h),a		;4df0   ; tocadoY = PEEK(pChoque + 1)
	ld hl,(0d09eh)		;4df3   ; pChoque: la ficha de lo que ha tocado
	ld bc,00002h		;4df6
	add hl,bc			;4df9
	ld a,(hl)			;4dfa
	ld (0da37h),a		;4dfb   ; tocadoX = PEEK(pChoque + 2)
	ld hl,0d098h		;4dfe   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;4e01
	ld a,(0da35h)		;4e02   ; tocadoY: la Y de lo que toca
	ld c,007h		;4e05
	add a,c			;4e07
	ld (de),a			;4e08   ; POKE 0xD098 (pY), tocadoY + 7
	inc de			;4e09
	ld a,(0da37h)		;4e0a   ; tocadoX: su X
	ld c,001h		;4e0d
	add a,c			;4e0f
	ld (de),a			;4e10   ; POKE 0xD099 (pX), tocadoX + 1
	call nueva_explosion		;4e11   ; GOSUB nueva_explosion
	ld hl,0d098h		;4e14   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ld bc,00001h		;4e17
	add hl,bc			;4e1a
	ex de,hl			;4e1b
	ld a,(0da37h)		;4e1c   ; tocadoX: su X
	ld c,003h		;4e1f
	add a,c			;4e21
	ld (de),a			;4e22   ; POKE 0xD099 (pX), tocadoX + 3
	call nueva_explosion		;4e23   ; GOSUB nueva_explosion
	ld a,(0da39h)		;4e26   ; disparosEstatua: los que ha recibido la estatua de la pantalla 12
	ld c,001h		;4e29
	add a,c			;4e2b
	ld (0da39h),a		;4e2c   ; disparosEstatua = disparosEstatua + 1
	call suena_coger		;4e2f   ; GOSUB suena_coger
	ld a,(0da39h)		;4e32   ; igual a cuarenta, no mas de cuarenta: el contador sigue subiendo y hasta que da la vuelta (256 disparos mas) no hay otros rayos
	ld e,a			;4e35
	ld a,028h		;4e36
	cp e			;4e38
	jp nz,estatua_tocada_1		;4e39   ; IF disparosEstatua <> 40 GOTO estatua_tocada_1
	ld hl,090bfh		;4e3c
	ld bc,00a2ch		;4e3f
	add hl,bc			;4e42
	ld (0da09h),hl		;4e43   ; pEscudo = 0x9AEB
	ld a,000h		;4e46
	ld (0da05h),a		;4e48   ; cuentaEscudo = 0
	ld a,001h		;4e4b
	ld (0d9cbh),a		;4e4d   ; escudo = 1
	ld a,001h		;4e50
	ld (0da07h),a		;4e52   ; ritmoEscudo = 1
	ld a,000h		;4e55
	ld (0da0bh),a		;4e57   ; vueltasEscudo = 0
	call suena_coger_lento		;4e5a   ; GOSUB suena_coger_lento
estatua_tocada_1:
	ret			;4e5d   ; RETURN
suena_coger:
	ld a,000h		;4e5e
	ld (0da21h),a		;4e60   ; ritmo = 0
suena_coger_1:
	ld hl,00000h		;4e63
	ld (0d098h),hl		;4e66   ; pY = 0
	ld hl,07081h		;4e69
	ld (0d09ah),hl		;4e6c   ; pDibujo = 0x7081
	call suena_a_ritmo		;4e6f   ; GOSUB suena_a_ritmo
	ret			;4e72   ; RETURN
suena_coger_lento:
	ld a,003h		;4e73
	ld (0da21h),a		;4e75   ; ritmo = 3
	jp suena_coger_1		;4e78   ; GOTO suena_coger_1

; ----------------------------------------------------------------------
; Cada enemigo aguanta tantos disparos como su clase mas uno
; ----------------------------------------------------------------------
enemigo_golpeado:
	ld hl,(0d09eh)		;4e7b   ; pChoque: la ficha de lo que ha tocado
	ld a,(hl)			;4e7e
	ld (0da19h),a		;4e7f   ; claseTocada = PEEK(pChoque)
	ld a,(0da01h)		;4e82   ; pJefe: los dibujos del ultimo enemigo; 0, no esta
	or a			;4e85
	jp z,enemigo_golpeado_1		;4e86   ; IF pJefe = 0 GOTO enemigo_golpeado_1
	jp jefe_tocado		;4e89   ; GOTO jefe_tocado
enemigo_golpeado_1:
	ld hl,(0d09eh)		;4e8c   ; pChoque: la ficha de lo que ha tocado
	ld bc,00005h		;4e8f
	add hl,bc			;4e92
	ld a,(hl)			;4e93
	ld (0da3bh),a		;4e94   ; claseEnemigo = PEEK(pChoque + 5)
	ld hl,(0d09eh)		;4e97   ; pChoque: la ficha de lo que ha tocado
	ld bc,0000bh		;4e9a
	add hl,bc			;4e9d
	ld a,(hl)			;4e9e
	ld c,001h		;4e9f
	add a,c			;4ea1
	ld (0da3dh),a		;4ea2   ; golpesEnemigo = PEEK(pChoque + 11) + 1
	ld a,(0da3dh)		;4ea5   ; golpesEnemigo: los que lleva
	ld e,a			;4ea8
	ld a,(0da3bh)		;4ea9   ; claseEnemigo: su clase
	ld c,001h		;4eac
	add a,c			;4eae
	cp e			;4eaf
	jp nz,enemigo_aguanta		;4eb0   ; IF claseEnemigo + 1 <> golpesEnemigo GOTO enemigo_aguanta
	jp enemigo_muere		;4eb3   ; GOTO enemigo_muere
enemigo_aguanta:
	ld hl,(0d09eh)		;4eb6   ; pChoque: la ficha de lo que ha tocado
	ld bc,0000bh		;4eb9
	add hl,bc			;4ebc
	ex de,hl			;4ebd
	ld a,(0da3dh)		;4ebe   ; golpesEnemigo: los que lleva
	ld (de),a			;4ec1   ; POKE pChoque + 11, golpesEnemigo
	ret			;4ec2   ; RETURN
canon_tocado:
	ld hl,(0d9d7h)		;4ec3   ; pCanon: el canon de la pantalla; 0, no hay
	ld bc,00005h		;4ec6
	add hl,bc			;4ec9
	ld a,(hl)			;4eca
	ld c,001h		;4ecb
	add a,c			;4ecd
	ld (0da3dh),a		;4ece   ; golpesEnemigo = PEEK(pCanon + 5) + 1
	ld hl,(0d9d7h)		;4ed1   ; pCanon: el canon de la pantalla; 0, no hay
	ld bc,00005h		;4ed4
	add hl,bc			;4ed7
	ex de,hl			;4ed8
	ld a,(0da3dh)		;4ed9   ; golpesEnemigo: los que lleva
	ld (de),a			;4edc   ; POKE pCanon + 5, golpesEnemigo
	ld a,(0da3dh)		;4edd   ; al decimo disparo
	ld e,a			;4ee0
	ld a,00ah		;4ee1
	cp e			;4ee3
	jp nz,canon_tocado_1		;4ee4   ; IF golpesEnemigo <> 10 GOTO canon_tocado_1
	ld hl,(0d9d7h)		;4ee7   ; pCanon: el canon de la pantalla; 0, no hay
	ex de,hl			;4eea
	ld a,0ffh		;4eeb
	ld (de),a			;4eed   ; POKE pCanon, 255
	ld hl,(0da23h)		;4eee   ; pChoques: donde sigue la tabla de choques
	ex de,hl			;4ef1
	ld a,0ffh		;4ef2
	ld (de),a			;4ef4   ; POKE pChoques, 255
	ld a,000h		;4ef5
	ld (0da1dh),a		;4ef7   ; claseExplosion = 0
	ld a,008h		;4efa
	ld (0da1fh),a		;4efc   ; cuantasExplosiones = 8
	ld hl,(0da3fh)		;4eff   ; 500, que se ven como 5000 puntos
	ld bc,001f4h		;4f02
	add hl,bc			;4f05
	ld (0da3fh),hl		;4f06   ; puntos = puntos + 500
	ld hl,0d098h		;4f09   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;4f0c
	ld hl,(0d9d7h)		;4f0d   ; pCanon: el canon de la pantalla; 0, no hay
	ld bc,00001h		;4f10
	add hl,bc			;4f13
	ld a,(hl)			;4f14
	ld c,008h		;4f15
	sub c			;4f17
	ld (de),a			;4f18   ; POKE 0xD098 (pY), PEEK(pCanon + 1) - 8
	inc de			;4f19
	ld hl,(0d9d7h)		;4f1a   ; pCanon: el canon de la pantalla; 0, no hay
	ld bc,00002h		;4f1d
	add hl,bc			;4f20
	ld a,(hl)			;4f21
	ld c,002h		;4f22
	sub c			;4f24
	ld (de),a			;4f25   ; POKE 0xD099 (pX), PEEK(pCanon + 2) - 2
	ld hl,00000h		;4f26
	ld (0d9d7h),hl		;4f29   ; pCanon = 0
	ld a,012h		;4f2c
	ld (0da41h),a		;4f2e   ; repartoY = 18
	ld a,019h		;4f31
	ld (0da43h),a		;4f33   ; repartoX = 25
	call explosiones_repartidas		;4f36   ; GOSUB explosiones_repartidas
	ld hl,00000h		;4f39
	ex de,hl			;4f3c
	ld a,006h		;4f3d
	ld (de),a			;4f3f   ; POKE 0x0000, 6
canon_tocado_1:
	ret			;4f40   ; RETURN
decorado_tocado:
	ld hl,(0d09eh)		;4f41   ; pChoque: la ficha de lo que ha tocado
	ld a,(hl)			;4f44
	ld (0da45h),a		;4f45   ; claseGolpeada = PEEK(pChoque)
	ld a,(0da45h)		;4f48   ; claseGolpeada: la clase de lo que toca el disparo
	ld e,a			;4f4b
	ld a,005h		;4f4c
	cp e			;4f4e
	jp nz,decorado_tocado_otro		;4f4f   ; IF claseGolpeada <> 5 GOTO decorado_tocado_otro
	call canon_tocado		;4f52   ; GOSUB canon_tocado
	jp disparo_acaba		;4f55   ; GOTO disparo_acaba
decorado_tocado_otro:
	ld a,(0da45h)		;4f58   ; claseGolpeada: la clase de lo que toca el disparo
	ld e,a			;4f5b
	ld a,003h		;4f5c
	cp e			;4f5e
	jp nc,disparo_acaba		;4f5f   ; IF claseGolpeada <= 3 GOTO disparo_acaba
	ret			;4f62   ; RETURN
disparo_acaba:
	ld hl,(0d0b2h)		;4f63   ; N: la variable N
	ex de,hl			;4f66
	ld a,000h		;4f67
	ld (de),a			;4f69   ; POKE N, 0
	call nueva_explosion		;4f6a   ; GOSUB nueva_explosion
	ret			;4f6d   ; RETURN
un_byte_al_azar:
	call v_azar		;4f6e
	ld (0da33h),a		;4f71   ; azar = RND
	ret			;4f74   ; RETURN
enemigo_muere:
	ld a,(0da01h)		;4f75   ; pJefe: los dibujos del ultimo enemigo; 0, no esta
	or a			;4f78
	jp z,enemigo_muere_1		;4f79   ; IF pJefe = 0 GOTO enemigo_muere_1
	jp jefe_tocado		;4f7c   ; GOTO jefe_tocado; si esta el jefe, el golpe es suyo
enemigo_muere_1:
	ld hl,(0d09eh)		;4f7f   ; los puntos: la clase, mas uno. Se ven con un cero detras
	ld bc,00005h		;4f82
	add hl,bc			;4f85
	ld l,(hl)			;4f86
	ld h,000h		;4f87
	ld bc,(0da3fh)		;4f89   ; puntos: la puntuacion, sin el cero de detras
	add hl,bc			;4f8d
	ld bc,00001h		;4f8e
	add hl,bc			;4f91
	ld (0da3fh),hl		;4f92   ; puntos = PEEK(pChoque + 5) + puntos + 1
	ld hl,(0d09eh)		;4f95   ; pChoque: la ficha de lo que ha tocado
	ex de,hl			;4f98
	ld a,000h		;4f99
	ld (de),a			;4f9b   ; POKE pChoque, 0
	ld a,(0d9ddh)		;4f9c   ; cuantosEnemigos: los que hay en la pantalla
	ld c,001h		;4f9f
	sub c			;4fa1
	ld (0d9ddh),a		;4fa2   ; cuantosEnemigos = cuantosEnemigos - 1
	ld hl,0d098h		;4fa5   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;4fa8
	ld hl,(0d09eh)		;4fa9   ; pChoque: la ficha de lo que ha tocado
	ld bc,00001h		;4fac
	add hl,bc			;4faf
	ld a,(hl)			;4fb0
	inc hl			;4fb1
	ld h,(hl)			;4fb2
	ld l,a			;4fb3
	call v_doke		;4fb4   ; DOKE &pY, DEEK(pChoque + 1)
	call explosiones_muerte		;4fb7   ; GOSUB explosiones_muerte
	ld hl,00001h		;4fba
	ld (0d098h),hl		;4fbd   ; pY = 1
	ld hl,0718fh		;4fc0
	ld (0d09ah),hl		;4fc3   ; pDibujo = 0x718F
	ld a,000h		;4fc6
	ld (0da21h),a		;4fc8   ; ritmo = 0
	call suena_a_ritmo		;4fcb   ; GOSUB suena_a_ritmo
	ret			;4fce   ; RETURN
nueva_explosion:
	ld hl,0ae0bh		;4fcf   ; explosiones: diez, de cuatro bytes
	ld (0d0aeh),hl		;4fd2   ; L = &explosiones
	ld hl,0ae0bh		;4fd5   ; explosiones: diez, de cuatro bytes
	ld bc,00025h		;4fd8
	add hl,bc			;4fdb
	inc hl			;4fdc
	ld (0d0e2h),hl		;4fdd   ; finL = 0xAE31
nueva_explosion_busca:
	ld hl,(0d0aeh)		;4fe0   ; L: la variable L
	ld a,(hl)			;4fe3
	or a			;4fe4
	jp z,nueva_explosion_busca_1		;4fe5   ; IF PEEK(L) = 0 GOTO nueva_explosion_busca_1
	jp nueva_explosion_busca_2		;4fe8   ; GOTO nueva_explosion_busca_2
nueva_explosion_busca_1:
	ld hl,(0d0aeh)		;4feb   ; L: la variable L
	ex de,hl			;4fee
	ld a,001h		;4fef
	ld (de),a			;4ff1   ; POKE L, 1
	ld hl,(0d0aeh)		;4ff2   ; L: la variable L
	ld bc,00001h		;4ff5
	add hl,bc			;4ff8
	ex de,hl			;4ff9
	ld hl,0d098h		;4ffa   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ld a,(hl)			;4ffd
	inc hl			;4ffe
	ld h,(hl)			;4fff
	ld l,a			;5000
	call v_doke		;5001   ; DOKE L + 1, pY
	ld hl,(0d0aeh)		;5004   ; L: la variable L
	ld bc,00003h		;5007
	add hl,bc			;500a
	ex de,hl			;500b
	ld a,002h		;500c
	ld hl,0da1dh		;500e   ; claseExplosion: el color de la explosion
	ld c,(hl)			;5011
	call v_multiplica_byte		;5012
	ld (de),a			;5015   ; POKE L + 3, 2 * claseExplosion
	ret			;5016   ; RETURN
nueva_explosion_busca_2:
	ld hl,(0d0aeh)		;5017   ; L: la variable L
	ld bc,00003h		;501a
	add hl,bc			;501d
	ld (0d0aeh),hl		;501e   ; L = L + 3
	ld hl,(0d0aeh)		;5021   ; L: la variable L
	inc hl			;5024
	ld (0d0aeh),hl		;5025   ; L = L + 1
	ld de,(0d0e2h)		;5028   ; finL: el de L
	xor a			;502c
	sbc hl,de		;502d
	jp c,nueva_explosion_busca		;502f   ; IF L < finL GOTO nueva_explosion_busca
	ret			;5032   ; RETURN
mueve_explosiones:
	ld hl,0ae0bh		;5033   ; explosiones: diez, de cuatro bytes
	ld (0d0aeh),hl		;5036   ; L = &explosiones
	ld hl,0ae0bh		;5039   ; explosiones: diez, de cuatro bytes
	ld bc,00025h		;503c
	add hl,bc			;503f
	inc hl			;5040
	ld (0d0e2h),hl		;5041   ; finL = 0xAE31
mueve_una_explosion:
	ld hl,(0d0aeh)		;5044   ; L: la variable L
	ld a,(hl)			;5047
	or a			;5048
	jp nz,mueve_una_explosion_1		;5049   ; IF PEEK(L) <> 0 GOTO mueve_una_explosion_1
	jp mueve_una_explosion_3		;504c   ; GOTO mueve_una_explosion_3
mueve_una_explosion_1:
	ld hl,(0d0aeh)		;504f   ; L: la variable L
	ld bc,00003h		;5052
	add hl,bc			;5055
	ld a,(hl)			;5056
	ld (0da47h),a		;5057   ; colorExplosion = PEEK(L + 3)
	ld hl,(0d0aeh)		;505a   ; L: la variable L
	ld a,(hl)			;505d
	ld (0da49h),a		;505e   ; pasoExplosion = PEEK(L)
	ld hl,0d098h		;5061   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;5064
	ld hl,(0d0aeh)		;5065   ; L: la variable L
	ld bc,00001h		;5068
	add hl,bc			;506b
	ld a,(hl)			;506c
	inc hl			;506d
	ld h,(hl)			;506e
	ld l,a			;506f
	call v_doke		;5070   ; DOKE &pY, DEEK(L + 1)
	ld hl,07c7ah		;5073   ; la tabla de 0x7C7A: que dibujo toca en cada paso
	ld bc,(0da49h)		;5076   ; pasoExplosion: por donde va
	add hl,bc			;507a
	ld bc,(0da47h)		;507b   ; colorExplosion: el de la que se pinta
	add hl,bc			;507f
	ld bc,00001h		;5080
	xor a			;5083
	sbc hl,bc		;5084
	ld a,(hl)			;5086
	inc hl			;5087
	ld h,(hl)			;5088
	ld l,a			;5089
	ld bc,0b5a1h		;508a
	add hl,bc			;508d
	ld bc,00690h		;508e
	add hl,bc			;5091
	ld (0d09ah),hl		;5092   ; pDibujo = DEEK(0x7C7A + pasoExplosion + colorExplosion - 1) + 0xB5A1 + 1680
	call pinta_con_su_color		;5095   ; GOSUB pinta_con_su_color
	ld a,(0da49h)		;5098   ; pasoExplosion: por donde va
	ld c,002h		;509b
	add a,c			;509d
	ld (0da49h),a		;509e   ; pasoExplosion = pasoExplosion + 2
	ld a,(0da49h)		;50a1   ; pasoExplosion: por donde va
	ld e,a			;50a4
	ld a,007h		;50a5
	cp e			;50a7
	jp nz,mueve_una_explosion_2		;50a8   ; IF pasoExplosion <> 7 GOTO mueve_una_explosion_2
	ld a,000h		;50ab
	ld (0da49h),a		;50ad   ; pasoExplosion = 0
mueve_una_explosion_2:
	ld hl,(0d0aeh)		;50b0   ; L: la variable L
	ex de,hl			;50b3
	ld a,(0da49h)		;50b4   ; pasoExplosion: por donde va
	ld (de),a			;50b7   ; POKE L, pasoExplosion
mueve_una_explosion_3:
	ld hl,(0d0aeh)		;50b8   ; L: la variable L
	ld bc,00003h		;50bb
	add hl,bc			;50be
	ld (0d0aeh),hl		;50bf   ; L = L + 3
	ld hl,(0d0aeh)		;50c2   ; L: la variable L
	inc hl			;50c5
	ld (0d0aeh),hl		;50c6   ; L = L + 1
	ld de,(0d0e2h)		;50c9   ; finL: el de L
	xor a			;50cd
	sbc hl,de		;50ce
	jp c,mueve_una_explosion		;50d0   ; IF L < finL GOTO mueve_una_explosion
	ret			;50d3   ; RETURN

; ----------------------------------------------------------------------
; ===== ENEMIGOS ===== Escribe los puntos y tira un dado por cada enemigo de la lista de la pantalla (0x7E14). Nunca hay mas de cuatro
; ----------------------------------------------------------------------
saca_enemigos:
	ld hl,0d1bch		;50d4   ; color: el color con el que se pinta
	ex de,hl			;50d7
	ld a,081h		;50d8
	ld (de),a			;50da   ; POKE 0xD1BC (color), 129
	ld hl,0d1b1h		;50db   ; cerosDelante: 0, los numeros sin ceros delante; 1, con ellos
	ex de,hl			;50de
	ld a,001h		;50df
	ld (de),a			;50e1   ; POKE 0xD1B1 (cerosDelante), 1
	ld a,011h		;50e2
	ld e,a			;50e4
	ld a,007h		;50e5
	ld d,a			;50e7
	ld (04102h),de		;50e8   ; LOCATE columna 7, fila 17
	ld hl,(0da3fh)		;50ec   ; puntos: la puntuacion, sin el cero de detras
	call v_print_numero		;50ef   ; PRINT puntos
	call v_print		;50f2   ; PRINT "0"

; ----------------------------------------------------------------------
; DATOS textoCeroPuntos: El cero de detras de los puntos: no lo lleva la
;   variable
;   0x50f5..0x50f7  (2 bytes)
DATA_textoCeroPuntos:
	defb 030h,000h	; 50f5

; ======================================================================
; CODIGO 0x50f7..0x5325  (558 bytes)
; ======================================================================


	ld hl,07dfbh		;50f7
	ld bc,(0d9bdh)		;50fa   ; pantalla: el numero de pantalla
	add hl,bc			;50fe
	ld l,(hl)			;50ff
	ld h,000h		;5100
	ld bc,07e14h		;5102
	add hl,bc			;5105
	ld (0da4bh),hl		;5106   ; pSalidas = PEEK(0x7DFB + pantalla) + 0x7E14
	ld a,(0d9ddh)		;5109   ; cuantosEnemigos: los que hay en la pantalla
	ld e,a			;510c
	ld a,004h		;510d
	cp e			;510f
	jp nz,saca_uno		;5110   ; IF cuantosEnemigos <> 4 GOTO saca_uno
	ret			;5113   ; RETURN
saca_uno:
	ld hl,(0da4bh)		;5114   ; pSalidas: los enemigos que pueden salir en la pantalla
	ld bc,00001h		;5117
	add hl,bc			;511a
	ld a,(hl)			;511b
	ld (0da3bh),a		;511c   ; claseEnemigo = PEEK(pSalidas + 1)
	ld hl,(0da4bh)		;511f   ; pSalidas: los enemigos que pueden salir en la pantalla
	ld a,(hl)			;5122
	ld (0da4dh),a		;5123   ; prisaEnemigo = PEEK(pSalidas)
	ld a,(0da4dh)		;5126   ; prisaEnemigo: lo facil que es que salga
	ld e,a			;5129
	ld a,0ffh		;512a
	cp e			;512c
	jp nz,saca_uno_1		;512d   ; IF prisaEnemigo <> 255 GOTO saca_uno_1
	ret			;5130   ; RETURN
saca_uno_1:
	ld a,(0da4dh)		;5131   ; prisaEnemigo: lo facil que es que salga
	ld c,01ah		;5134
	add a,c			;5136
	ld (0da4dh),a		;5137   ; prisaEnemigo = prisaEnemigo + 26
	ld a,(0da4fh)		;513a   ; alEntrar: se acaba de entrar en la pantalla
	or a			;513d
	jp z,saca_uno_2		;513e   ; IF alEntrar = 0 GOTO saca_uno_2
	ld a,(0da4dh)		;5141   ; prisaEnemigo: lo facil que es que salga
	ld c,064h		;5144
	add a,c			;5146
	ld (0da4dh),a		;5147   ; prisaEnemigo = prisaEnemigo + 100
	call enemigos_fijos		;514a   ; GOSUB enemigos_fijos
saca_uno_2:
	ld a,(0da3bh)		;514d   ; claseEnemigo: su clase
	ld e,a			;5150
	ld a,002h		;5151
	cp e			;5153
	jp nc,saca_uno_3		;5154   ; IF claseEnemigo <= 2 GOTO saca_uno_3
	jp saca_otro		;5157   ; GOTO saca_otro
saca_uno_3:
	call un_byte_al_azar		;515a   ; GOSUB un_byte_al_azar
	ld a,(0da33h)		;515d   ; azar: un byte al azar
	ld e,a			;5160
	ld a,(0da4dh)		;5161   ; prisaEnemigo: lo facil que es que salga
	cp e			;5164
	jp c,saca_otro		;5165   ; IF prisaEnemigo < azar GOTO saca_otro
	jp busca_sitio_enemigo		;5168   ; GOTO busca_sitio_enemigo
saca_otro:
	ld hl,(0da4bh)		;516b   ; pSalidas: los enemigos que pueden salir en la pantalla
	ld bc,00004h		;516e
	add hl,bc			;5171
	ld (0da4bh),hl		;5172   ; pSalidas = pSalidas + 4
	jp saca_uno		;5175   ; GOTO saca_uno

; ----------------------------------------------------------------------
; El ultimo enemigo, en la pantalla 22
; ----------------------------------------------------------------------
enemigos_fijos:
	ld a,(0da3bh)		;5178   ; claseEnemigo: su clase
	ld e,a			;517b
	ld a,004h		;517c
	cp e			;517e
	jp nz,enemigos_fijos_1		;517f   ; IF claseEnemigo <> 4 GOTO enemigos_fijos_1
	ld a,016h		;5182
	ld (0da51h),a		;5184   ; escalaTiro = 22
	ld hl,09cf5h		;5187
	ld (0da01h),hl		;518a   ; pJefe = 0x9CF5
	ld a,001h		;518d
	ld (0da53h),a		;518f   ; cuerpoJefe = 1
	ld a,018h		;5192
	ld (0da55h),a		;5194   ; jefeY = 24
	ld a,050h		;5197
	ld (0da57h),a		;5199   ; jefeX = 80
	ld a,001h		;519c
	ld (0da59h),a		;519e   ; jefeTiembla = 1
	ld a,013h		;51a1
	ld (0da5bh),a		;51a3   ; dibujoTiro = 19
	ld a,000h		;51a6
	ld (0da5dh),a		;51a8   ; esperaJefe = 0
	ld hl,0adadh		;51ab   ; y su ficha, ya en marcha
	ld bc,00009h		;51ae
	add hl,bc			;51b1
	ex de,hl			;51b2
	ld a,00ah		;51b3
	ld (de),a			;51b5   ; POKE 0xADB6, 10
	call jefe_empieza		;51b6   ; GOSUB jefe_empieza
enemigos_fijos_1:
	ret			;51b9   ; RETURN

; ----------------------------------------------------------------------
; Si se vuelve a entrar despues de morir, el jefe sigue por donde iba: con alas, o ya sin ellas
; ----------------------------------------------------------------------
jefe_empieza:
	ld a,(0da5fh)		;51ba   ; faseJefe: que hace
	ld e,a			;51bd
	ld a,004h		;51be
	cp e			;51c0
	jp c,jefe_empieza_1		;51c1   ; IF faseJefe > 4 GOTO jefe_empieza_1
	ld a,000h		;51c4
	ld (0da5fh),a		;51c6   ; faseJefe = 0
	ld a,001h		;51c9
	ld (0da61h),a		;51cb   ; alasJefe = 1
	ld a,001h		;51ce
	ld (0da63h),a		;51d0   ; bajoJefe = 1
jefe_empieza_1:
	ld a,(0da5fh)		;51d3   ; faseJefe: que hace
	ld e,a			;51d6
	ld a,004h		;51d7
	cp e			;51d9
	jp nc,jefe_empieza_2		;51da   ; IF faseJefe <= 4 GOTO jefe_empieza_2
	ld a,(0da5fh)		;51dd   ; faseJefe: que hace
	ld e,a			;51e0
	ld a,011h		;51e1
	cp e			;51e3
	jp c,jefe_empieza_2		;51e4   ; IF faseJefe > 17 GOTO jefe_empieza_2
	ld a,005h		;51e7
	ld (0da5fh),a		;51e9   ; faseJefe = 5
	ld a,001h		;51ec
	ld (0da63h),a		;51ee   ; bajoJefe = 1
jefe_empieza_2:
	ret			;51f1   ; RETURN
enemigo_nuevo:
	call sitio_enemigo		;51f2   ; GOSUB sitio_enemigo
	ld hl,(0d0ach)		;51f5   ; K: la variable K de un FOR
	ex de,hl			;51f8
	ld a,003h		;51f9
	ld (de),a			;51fb   ; POKE K, 3
	inc de			;51fc
	ld a,(0da65h)		;51fd   ; enemigoY: su Y
	ld (de),a			;5200   ; POKE K + 1, enemigoY
	inc de			;5201
	ld a,(0da67h)		;5202   ; enemigoX: su X
	ld (de),a			;5205   ; POKE K + 2, enemigoX
	inc de			;5206
	ld a,000h		;5207
	ld (de),a			;5209   ; POKE K + 3, 0
	inc de			;520a
	ld a,000h		;520b
	ld (de),a			;520d   ; POKE K + 4, 0
	inc de			;520e
	ld a,(0da3bh)		;520f   ; claseEnemigo: su clase
	ld (de),a			;5212   ; POKE K + 5, claseEnemigo
	inc de			;5213
	ld a,(0da69h)		;5214   ; enemigoDX: hacia donde va
	ld (de),a			;5217   ; POKE K + 6, enemigoDX
	inc de			;5218
	ld a,000h		;5219
	ld (de),a			;521b   ; POKE K + 7, 0
	inc de			;521c
	ld a,0ffh		;521d
	ld (de),a			;521f   ; POKE K + 8, 255
	ld a,(0d9ddh)		;5220   ; cuantosEnemigos: los que hay en la pantalla
	ld c,001h		;5223
	add a,c			;5225
	ld (0d9ddh),a		;5226   ; cuantosEnemigos = cuantosEnemigos + 1
	ld hl,(0d0ach)		;5229   ; K: la variable K de un FOR
	ld bc,00003h		;522c
	add hl,bc			;522f
	ex de,hl			;5230
	ld hl,(0da3bh)		;5231   ; claseEnemigo: su clase
	ld bc,00002h		;5234
	call v_multiplica		;5237
	ld bc,07c70h		;523a
	add hl,bc			;523d
	ld a,(hl)			;523e
	inc hl			;523f
	ld h,(hl)			;5240
	ld l,a			;5241
	call v_doke		;5242   ; DOKE K + 3, DEEK(claseEnemigo * 2 + 0x7C70)
	jp saca_otro		;5245   ; GOTO saca_otro

; ----------------------------------------------------------------------
; ===== EL OBJETO DE LA PANTALLA ===== Uno como mucho: 2, ascensor; 5, canon; 6, granadas; 7, traje; 0xFF, ninguno
; ----------------------------------------------------------------------
lee_objetos:
	ld hl,07c8eh		;5248
	ld bc,(0d9bdh)		;524b   ; pantalla: el numero de pantalla
	add hl,bc			;524f
	ld l,(hl)			;5250
	ld h,000h		;5251
	ld bc,07d4dh		;5253
	add hl,bc			;5256
	ld (0da25h),hl		;5257   ; pObjeto = PEEK(0x7C8E + pantalla) + 0x7D4D
	ld hl,(0da25h)		;525a   ; pObjeto: el objeto de la pantalla
	ld a,(hl)			;525d
	ld (0da6bh),a		;525e   ; claseObjeto = PEEK(pObjeto)
	ld a,(0da6bh)		;5261   ; claseObjeto: su clase
	ld e,a			;5264
	ld a,0ffh		;5265
	cp e			;5267
	jp nz,objeto_ascensor		;5268   ; IF claseObjeto <> 255 GOTO objeto_ascensor
	ret			;526b   ; RETURN
objeto_ascensor:
	ld a,(0da6bh)		;526c   ; claseObjeto: su clase
	ld e,a			;526f
	ld a,002h		;5270
	cp e			;5272
	jp nz,objeto_premio		;5273   ; IF claseObjeto <> 2 GOTO objeto_premio
	ld a,001h		;5276
	ld (0d9dbh),a		;5278   ; hayAscensor = 1
	ld hl,(0da25h)		;527b   ; pObjeto: el objeto de la pantalla
	ld (0da6dh),hl		;527e   ; pAscensor = pObjeto
	ld hl,(0da23h)		;5281   ; pChoques: donde sigue la tabla de choques
	ld bc,00005h		;5284
	add hl,bc			;5287
	ex de,hl			;5288
	ld a,0ffh		;5289
	ld (de),a			;528b   ; POKE pChoques + 5, 255
	ld a,(0d9fdh)		;528c   ; enAscensor: va subido en el ascensor
	or a			;528f
	jp z,objeto_premio		;5290   ; IF enAscensor = 0 GOTO objeto_premio
	ld hl,(0da6dh)		;5293   ; si ha venido en el, sigue desde el extremo por el que llega
	ld bc,00007h		;5296
	add hl,bc			;5299
	ex de,hl			;529a
	ld hl,(0da6dh)		;529b   ; pAscensor: el ascensor de la pantalla
	ld bc,0000dh		;529e
	add hl,bc			;52a1
	ld a,(hl)			;52a2
	ld (de),a			;52a3   ; POKE pAscensor + 7, PEEK(pAscensor + 13)
	ld hl,(0da6dh)		;52a4   ; pAscensor: el ascensor de la pantalla
	ld bc,00001h		;52a7
	add hl,bc			;52aa
	ex de,hl			;52ab
	ld hl,(0da6dh)		;52ac   ; pAscensor: el ascensor de la pantalla
	ld bc,0000eh		;52af
	add hl,bc			;52b2
	ld a,(hl)			;52b3
	ld (de),a			;52b4   ; POKE pAscensor + 1, PEEK(pAscensor + 14)
	ld hl,(0da6dh)		;52b5   ; pAscensor: el ascensor de la pantalla
	ld bc,00006h		;52b8
	add hl,bc			;52bb
	ex de,hl			;52bc
	ld hl,(0da6dh)		;52bd   ; pAscensor: el ascensor de la pantalla
	ld bc,0000fh		;52c0
	add hl,bc			;52c3
	ld a,(hl)			;52c4
	ld (de),a			;52c5   ; POKE pAscensor + 6, PEEK(pAscensor + 15)
	ld hl,(0da6dh)		;52c6   ; pAscensor: el ascensor de la pantalla
	ld bc,00005h		;52c9
	add hl,bc			;52cc
	ex de,hl			;52cd
	ld a,000h		;52ce
	ld (de),a			;52d0   ; POKE pAscensor + 5, 0
objeto_premio:
	ld a,(0da6bh)		;52d1   ; claseObjeto: su clase
	ld e,a			;52d4
	ld a,005h		;52d5
	cp e			;52d7
	jp nc,objeto_canon		;52d8   ; IF claseObjeto <= 5 GOTO objeto_canon
	ld hl,(0da23h)		;52db   ; pChoques: donde sigue la tabla de choques
	ex de,hl			;52de
	ld hl,(0da25h)		;52df   ; pObjeto: el objeto de la pantalla
	ld bc,00005h		;52e2
	ldir		;52e5   ; MUEVE 5 bytes de pObjeto a pChoques
	ld hl,(0da23h)		;52e7   ; pChoques: donde sigue la tabla de choques
	ld bc,00005h		;52ea
	add hl,bc			;52ed
	ex de,hl			;52ee
	ld a,0ffh		;52ef
	ld (de),a			;52f1   ; POKE pChoques + 5, 255
	ld hl,(0da25h)		;52f2   ; pObjeto: el objeto de la pantalla
	ld (0d9d9h),hl		;52f5   ; pPremio = pObjeto
objeto_canon:
	ld a,(0da6bh)		;52f8   ; claseObjeto: su clase
	ld e,a			;52fb
	ld a,005h		;52fc
	cp e			;52fe
	jp nz,objeto_canon_1		;52ff   ; IF claseObjeto <> 5 GOTO objeto_canon_1
	ld hl,(0da23h)		;5302   ; pChoques: donde sigue la tabla de choques
	ex de,hl			;5305
	ld hl,(0da25h)		;5306   ; pObjeto: el objeto de la pantalla
	ld bc,00005h		;5309
	ldir		;530c   ; MUEVE 5 bytes de pObjeto a pChoques
	ld hl,(0da23h)		;530e   ; pChoques: donde sigue la tabla de choques
	ld bc,00005h		;5311
	add hl,bc			;5314
	ex de,hl			;5315
	ld a,0ffh		;5316
	ld (de),a			;5318   ; POKE pChoques + 5, 255
	ld hl,(0da25h)		;5319   ; pObjeto: el objeto de la pantalla
	ld (0d9d7h),hl		;531c   ; pCanon = pObjeto
	ld a,001h		;531f
	ld (0da5bh),a		;5321   ; dibujoTiro = 1
objeto_canon_1:
	ret			;5324   ; RETURN

; ----------------------------------------------------------------------
; DATOS salto_5325: Un GOTO detras de un RETURN: el objeto que no era de
;   ninguna clase volvia a leerse. No se llega nunca
;   0x5325..0x5328  (3 bytes)
DATA_salto_5325:
	defb 0c3h,05ah,052h	; 5325

; ======================================================================
; CODIGO 0x5328..0x5a0f  (1767 bytes)
; ======================================================================


busca_sitio_enemigo:
	ld hl,0adadh		;5328   ; enemigos: cuatro fichas de doce bytes
	ld (0d0ach),hl		;532b   ; K = &enemigos
	ld hl,0adadh		;532e   ; enemigos: cuatro fichas de doce bytes
	ld bc,00024h		;5331
	add hl,bc			;5334
	inc hl			;5335
	ld (0d0e0h),hl		;5336   ; finK = 0xADD2
busca_sitio_enemigo_1:
	ld hl,(0d0ach)		;5339   ; K: la variable K de un FOR
	ld a,(hl)			;533c
	or a			;533d
	jp nz,busca_sitio_enemigo_1_1		;533e   ; IF PEEK(K) <> 0 GOTO busca_sitio_enemigo_1_1
	jp enemigo_nuevo		;5341   ; GOTO enemigo_nuevo
busca_sitio_enemigo_1_1:
	ld hl,(0d0ach)		;5344   ; K: la variable K de un FOR
	ld bc,0000bh		;5347
	add hl,bc			;534a
	ld (0d0ach),hl		;534b   ; K = K + 11
	ld hl,(0d0ach)		;534e   ; K: la variable K de un FOR
	inc hl			;5351
	ld (0d0ach),hl		;5352   ; K = K + 1
	ld de,(0d0e0h)		;5355   ; finK: el de K
	xor a			;5359
	sbc hl,de		;535a
	jp c,busca_sitio_enemigo_1		;535c   ; IF K < finK GOTO busca_sitio_enemigo_1
	jp saca_otro		;535f   ; GOTO saca_otro

; ----------------------------------------------------------------------
; Siempre del mismo sitio, desde un borde. Los que salen por el derecho van hacia la izquierda; si salen por el medio, nacen entre explosiones
; ----------------------------------------------------------------------
sitio_enemigo:
	ld a,000h		;5362
	ld (0da6fh),a		;5364   ; estado = 0
	ld a,002h		;5367
	ld (0da69h),a		;5369   ; enemigoDX = 2
	ld a,(0da3bh)		;536c   ; claseEnemigo: su clase
	ld e,a			;536f
	ld a,002h		;5370
	cp e			;5372
	jp nz,sitio_enemigo_1		;5373   ; IF claseEnemigo <> 2 GOTO sitio_enemigo_1
	ld a,001h		;5376
	ld (0da69h),a		;5378   ; enemigoDX = 1
sitio_enemigo_1:
	ld hl,(0da4bh)		;537b   ; pSalidas: los enemigos que pueden salir en la pantalla
	ld bc,00002h		;537e
	add hl,bc			;5381
	ld a,(hl)			;5382
	ld (0da65h),a		;5383   ; enemigoY = PEEK(pSalidas + 2)
	ld hl,(0da4bh)		;5386   ; pSalidas: los enemigos que pueden salir en la pantalla
	ld bc,00003h		;5389
	add hl,bc			;538c
	ld a,(hl)			;538d
	ld (0da67h),a		;538e   ; enemigoX = PEEK(pSalidas + 3)
	ld a,(0da67h)		;5391   ; enemigoX: su X
	ld e,a			;5394
	ld a,03ah		;5395
	cp e			;5397
	jp nc,sitio_enemigo_2		;5398   ; IF enemigoX <= 58 GOTO sitio_enemigo_2
	ld a,008h		;539b
	ld (0da6fh),a		;539d   ; estado = 8
sitio_enemigo_2:
	ld a,(0da67h)		;53a0   ; enemigoX: su X
	ld e,a			;53a3
	ld a,03ah		;53a4
	cp e			;53a6
	jp nc,sitio_enemigo_3		;53a7   ; IF enemigoX <= 58 GOTO sitio_enemigo_3
	ld a,(0da67h)		;53aa   ; enemigoX: su X
	ld e,a			;53ad
	ld a,096h		;53ae
	cp e			;53b0
	jp c,sitio_enemigo_3		;53b1   ; IF enemigoX > 150 GOTO sitio_enemigo_3
	ld a,000h		;53b4
	ld hl,0da69h		;53b6   ; enemigoDX: hacia donde va
	ld c,(hl)			;53b9
	sub c			;53ba
	ld (0da69h),a		;53bb   ; enemigoDX = 0 - enemigoDX
	jp sitio_enemigo_4		;53be   ; GOTO sitio_enemigo_4
sitio_enemigo_3:
	ld a,(0da3bh)		;53c1   ; claseEnemigo: su clase
	or a			;53c4
	jp nz,sitio_enemigo_4		;53c5   ; IF claseEnemigo <> 0 GOTO sitio_enemigo_4
	ld a,0feh		;53c8
	ld (0da69h),a		;53ca   ; enemigoDX = 254
sitio_enemigo_4:
	ld a,(0da4fh)		;53cd   ; alEntrar: se acaba de entrar en la pantalla
	or a			;53d0
	jp z,sitio_enemigo_5		;53d1   ; IF alEntrar = 0 GOTO sitio_enemigo_5
	ld a,008h		;53d4
	ld (0da6fh),a		;53d6   ; estado = 8
sitio_enemigo_5:
	ld hl,(0d0ach)		;53d9   ; K: la variable K de un FOR
	ld bc,00009h		;53dc
	add hl,bc			;53df
	ex de,hl			;53e0
	ld a,(0da6fh)		;53e1   ; estado: el estado del enemigo
	ld (de),a			;53e4   ; POKE K + 9, estado
	inc de			;53e5
	ld a,000h		;53e6
	ld (de),a			;53e8   ; POKE K + 10, 0
	inc de			;53e9
	ld a,000h		;53ea
	ld (de),a			;53ec   ; POKE K + 11, 0
	ret			;53ed   ; RETURN
mueve_enemigos:
	ld hl,(0da01h)		;53ee   ; pJefe: los dibujos del ultimo enemigo; 0, no esta
	ld a,h			;53f1
	or l			;53f2
	jp z,mueve_enemigos_1		;53f3   ; IF pJefe = 0 GOTO mueve_enemigos_1
	ret			;53f6   ; RETURN; con el jefe en pantalla no hay otros
mueve_enemigos_1:
	ld a,001h		;53f7
	ld (0da71h),a		;53f9   ; suenaPaso = 1
	ld hl,0adadh		;53fc   ; enemigos: cuatro fichas de doce bytes
	ld (0d0ach),hl		;53ff   ; K = &enemigos
	ld hl,0adadh		;5402   ; enemigos: cuatro fichas de doce bytes
	ld bc,00024h		;5405
	add hl,bc			;5408
	inc hl			;5409
	ld (0d0e0h),hl		;540a   ; finK = 0xADD2
mueve_un_enemigo:
	ld hl,(0d0ach)		;540d   ; K: la variable K de un FOR
	ld a,(hl)			;5410
	ld e,a			;5411
	ld a,002h		;5412
	cp e			;5414
	jp c,mueve_enemigo_nace		;5415   ; IF PEEK(K) > 2 GOTO mueve_enemigo_nace
	jp pinta_enemigo_2		;5418   ; GOTO pinta_enemigo_2
mueve_enemigo_nace:
	ld hl,(0d0ach)		;541b   ; K: la variable K de un FOR
	ld bc,00009h		;541e
	add hl,bc			;5421
	ld a,(hl)			;5422
	ld (0da6fh),a		;5423   ; estado = PEEK(K + 9)
	ld hl,(0d0ach)		;5426   ; K: la variable K de un FOR
	ld bc,00008h		;5429
	add hl,bc			;542c
	ld a,(hl)			;542d
	ld (0da73h),a		;542e   ; caida = PEEK(K + 8)
	ld a,(0da6fh)		;5431   ; estado: el estado del enemigo
	ld e,a			;5434
	ld a,005h		;5435
	cp e			;5437
	jp c,mueve_enemigo_lee		;5438   ; IF estado > 5 GOTO mueve_enemigo_lee
	ld a,003h		;543b
	ld (0da1dh),a		;543d   ; claseExplosion = 3
	ld hl,0d098h		;5440   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;5443
	ld hl,(0d0ach)		;5444   ; K: la variable K de un FOR
	ld bc,00001h		;5447
	add hl,bc			;544a
	ld a,(hl)			;544b
	inc hl			;544c
	ld h,(hl)			;544d
	ld l,a			;544e
	call v_doke		;544f   ; DOKE &pY, DEEK(K + 1)
	ld a,002h		;5452
	ld (0da1fh),a		;5454   ; cuantasExplosiones = 2
	ld a,00ah		;5457
	ld (0da41h),a		;5459   ; repartoY = 10
	ld a,028h		;545c
	ld (0da43h),a		;545e   ; repartoX = 40
	call explosiones_repartidas		;5461   ; GOSUB explosiones_repartidas
	ld a,(0da6fh)		;5464   ; estado: el estado del enemigo
	ld c,001h		;5467
	add a,c			;5469
	ld (0da6fh),a		;546a   ; estado = estado + 1
	jp pinta_enemigo_1		;546d   ; GOTO pinta_enemigo_1
mueve_enemigo_lee:
	ld hl,(0d0ach)		;5470   ; K: la variable K de un FOR
	ld bc,00006h		;5473
	add hl,bc			;5476
	ld a,(hl)			;5477
	ld (0da69h),a		;5478   ; enemigoDX = PEEK(K + 6)
	ld hl,(0d0ach)		;547b   ; K: la variable K de un FOR
	ld bc,00007h		;547e
	add hl,bc			;5481
	ld a,(hl)			;5482
	ld (0da75h),a		;5483   ; pasoEnemigo = PEEK(K + 7)
	ld hl,(0d0ach)		;5486   ; K: la variable K de un FOR
	ld bc,00001h		;5489
	add hl,bc			;548c
	ld a,(hl)			;548d
	ld (0da65h),a		;548e   ; enemigoY = PEEK(K + 1)
	ld hl,(0d0ach)		;5491   ; K: la variable K de un FOR
	ld bc,00002h		;5494
	add hl,bc			;5497
	ld a,(hl)			;5498
	ld hl,0da69h		;5499   ; enemigoDX: hacia donde va
	ld c,(hl)			;549c
	add a,c			;549d
	ld (0da67h),a		;549e   ; enemigoX = PEEK(K + 2) + enemigoDX
	ld hl,(0d0ach)		;54a1   ; K: la variable K de un FOR
	ld bc,00005h		;54a4
	add hl,bc			;54a7
	ld a,(hl)			;54a8
	ld (0da3bh),a		;54a9   ; claseEnemigo = PEEK(K + 5)
	ld a,(0da3bh)		;54ac   ; claseEnemigo: su clase
	or a			;54af
	jp nz,mueve_enemigo_clase		;54b0   ; IF claseEnemigo <> 0 GOTO mueve_enemigo_clase
	jp mueve_zancudo		;54b3   ; GOTO mueve_zancudo
mueve_enemigo_clase:
	call elige_dibujo		;54b6   ; GOSUB elige_dibujo
	ld a,000h		;54b9
	ld (0da77h),a		;54bb   ; dibujoBala = 0
	ld a,(0da3bh)		;54be   ; claseEnemigo: su clase
	ld e,a			;54c1
	ld a,002h		;54c2
	cp e			;54c4
	jp nz,mueve_enemigo_clase_1		;54c5   ; IF claseEnemigo <> 2 GOTO mueve_enemigo_clase_1
	ld a,012h		;54c8
	ld (0da77h),a		;54ca   ; dibujoBala = 18
mueve_enemigo_clase_1:
	call un_byte_al_azar		;54cd   ; GOSUB un_byte_al_azar
	ld a,(0da33h)		;54d0   ; azar: un byte al azar
	ld e,a			;54d3
	ld a,014h		;54d4
	cp e			;54d6
	jp c,mueve_enemigo_fuera		;54d7   ; IF azar > 20 GOTO mueve_enemigo_fuera
	call enemigo_dispara		;54da   ; GOSUB enemigo_dispara
mueve_enemigo_fuera:
	ld a,(0da67h)		;54dd   ; enemigoX: su X
	ld e,a			;54e0
	ld a,03bh		;54e1
	cp e			;54e3
	jp nc,pinta_enemigo		;54e4   ; IF enemigoX <= 59 GOTO pinta_enemigo
	ld a,(0da67h)		;54e7   ; enemigoX: su X
	ld e,a			;54ea
	ld a,0fah		;54eb
	cp e			;54ed
	jp c,pinta_enemigo		;54ee   ; IF enemigoX > 250 GOTO pinta_enemigo
	ld hl,(0d0ach)		;54f1   ; K: la variable K de un FOR
	ex de,hl			;54f4
	ld a,000h		;54f5
	ld (de),a			;54f7   ; POKE K, 0
	ld a,(0d9ddh)		;54f8   ; cuantosEnemigos: los que hay en la pantalla
	ld c,001h		;54fb
	sub c			;54fd
	ld (0d9ddh),a		;54fe   ; cuantosEnemigos = cuantosEnemigos - 1
pinta_enemigo:
	ld hl,0d098h		;5501   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;5504
	ld a,(0da65h)		;5505   ; enemigoY: su Y
	ld (de),a			;5508   ; POKE 0xD098 (pY), enemigoY
	inc de			;5509
	ld a,(0da67h)		;550a   ; enemigoX: su X
	ld (de),a			;550d   ; POKE 0xD099 (pX), enemigoX
	ld hl,(0da79h)		;550e   ; pEnemigo: su dibujo
	ld (0d09ah),hl		;5511   ; pDibujo = pEnemigo
	call pinta		;5514   ; GOSUB pinta
	ld hl,(0da79h)		;5517   ; pEnemigo: su dibujo
	ld l,(hl)			;551a
	ld h,000h		;551b
	ld (0d0a0h),hl		;551d   ; alto = PEEK(pEnemigo)
	ld hl,(0da79h)		;5520   ; pEnemigo: su dibujo
	ld bc,00001h		;5523
	add hl,bc			;5526
	ld l,(hl)			;5527
	ld h,000h		;5528
	ld (0d0a2h),hl		;552a   ; ancho = PEEK(pEnemigo + 1)
	call choca_con_el		;552d   ; GOSUB choca_con_el
	ld hl,(0d0ach)		;5530   ; K: la variable K de un FOR
	ld bc,00001h		;5533
	add hl,bc			;5536
	ex de,hl			;5537
	ld a,(0da65h)		;5538   ; enemigoY: su Y
	ld (de),a			;553b   ; POKE K + 1, enemigoY
	inc de			;553c
	ld a,(0da67h)		;553d   ; enemigoX: su X
	ld (de),a			;5540   ; POKE K + 2, enemigoX
	ld hl,(0d0ach)		;5541   ; K: la variable K de un FOR
	ld bc,00006h		;5544
	add hl,bc			;5547
	ex de,hl			;5548
	ld a,(0da69h)		;5549   ; enemigoDX: hacia donde va
	ld (de),a			;554c   ; POKE K + 6, enemigoDX
	inc de			;554d
	ld a,(0da75h)		;554e   ; pasoEnemigo: su paso
	ld (de),a			;5551   ; POKE K + 7, pasoEnemigo
	inc de			;5552
	ld a,(0da73h)		;5553   ; caida: por donde va la caida del zancudo
	ld (de),a			;5556   ; POKE K + 8, caida
pinta_enemigo_1:
	ld hl,(0d0ach)		;5557   ; K: la variable K de un FOR
	ld bc,00009h		;555a
	add hl,bc			;555d
	ex de,hl			;555e
	ld a,(0da6fh)		;555f   ; estado: el estado del enemigo
	ld (de),a			;5562   ; POKE K + 9, estado
pinta_enemigo_2:
	ld hl,(0d0ach)		;5563   ; K: la variable K de un FOR
	ld bc,0000bh		;5566
	add hl,bc			;5569
	ld (0d0ach),hl		;556a   ; K = K + 11
	ld hl,(0d0ach)		;556d   ; K: la variable K de un FOR
	inc hl			;5570
	ld (0d0ach),hl		;5571   ; K = K + 1
	ld de,(0d0e0h)		;5574   ; finK: el de K
	xor a			;5578
	sbc hl,de		;5579
	jp c,mueve_un_enemigo		;557b   ; IF K < finK GOTO mueve_un_enemigo
	ret			;557e   ; RETURN
choca_con_el:
	call choca_protagonista		;557f   ; GOSUB choca_protagonista
	ld a,(0d09ch)		;5582   ; choque: 0xFFFF: no toca nada; si no, el numero de orden de lo que toca
	ld e,a			;5585
	ld a,0ffh		;5586
	cp e			;5588
	jp nz,choca_con_el_1		;5589   ; IF choque <> 255 GOTO choca_con_el_1
	ret			;558c   ; RETURN
choca_con_el_1:
	ld a,(0da6fh)		;558d   ; estado: el estado del enemigo
	ld e,a			;5590
	ld a,004h		;5591
	cp e			;5593
	jp nc,choca_con_el_1_1		;5594   ; IF estado <= 4 GOTO choca_con_el_1_1
	ld hl,(0d0ach)		;5597   ; K: la variable K de un FOR
	ld (0d09eh),hl		;559a   ; pChoque = K
	ld a,005h		;559d
	ld (0da1fh),a		;559f   ; cuantasExplosiones = 5
	ld a,000h		;55a2
	ld (0da31h),a		;55a4   ; esDisparo = 0
	call golpe_doble		;55a7   ; GOSUB golpe_doble; tocar a un enemigo cuesta dos rombos, y el enemigo muere
	call enemigo_muere		;55aa   ; GOSUB enemigo_muere
	ld hl,00000h		;55ad   ; otro resto: escribe en la ROM
	ex de,hl			;55b0
	ld a,006h		;55b1
	ld (de),a			;55b3   ; POKE 0x0000, 6
choca_con_el_1_1:
	ld a,(0da3bh)		;55b4   ; claseEnemigo: su clase
	ld e,a			;55b7
	ld a,005h		;55b8
	cp e			;55ba
	jp nz,choca_con_el_1_2		;55bb   ; IF claseEnemigo <> 5 GOTO choca_con_el_1_2
	call te_toca		;55be   ; GOSUB te_toca
choca_con_el_1_2:
	ret			;55c1   ; RETURN
te_toca:
	ld a,(0d09ch)		;55c2   ; choque: 0xFFFF: no toca nada; si no, el numero de orden de lo que toca
	ld e,a			;55c5
	ld a,0ffh		;55c6
	cp e			;55c8
	jp z,te_toca_1		;55c9   ; IF choque = 255 GOTO te_toca_1
	ld hl,0d098h		;55cc   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;55cf
	ld a,(0d0c8h)		;55d0   ; Y: la Y del protagonista
	ld (de),a			;55d3   ; POKE 0xD098 (pY), Y
	inc de			;55d4
	ld a,(0d0c6h)		;55d5   ; X: la X del protagonista
	ld (de),a			;55d8   ; POKE 0xD099 (pX), X
	ld a,003h		;55d9
	ld (0da1fh),a		;55db   ; cuantasExplosiones = 3
	ld a,003h		;55de
	ld (0da1dh),a		;55e0   ; claseExplosion = 3
	call golpe_doble		;55e3   ; GOSUB golpe_doble
	call explosiones_juntas		;55e6   ; GOSUB explosiones_juntas
te_toca_1:
	ret			;55e9   ; RETURN

; ----------------------------------------------------------------------
; Clase 0, el zancudo: anda con dos patas. Si no pisa nada cae, y sus pasos suenan
; ----------------------------------------------------------------------
mueve_zancudo:
	ld hl,0d1bch		;55ea   ; color: el color con el que se pinta
	ex de,hl			;55ed
	ld a,004h		;55ee
	ld (de),a			;55f0   ; POKE 0xD1BC (color), 4
	ld hl,00002h		;55f1
	ld (0d0a0h),hl		;55f4   ; alto = 2
	ld hl,00002h		;55f7
	ld (0d0a2h),hl		;55fa   ; ancho = 2
	ld hl,0d098h		;55fd   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;5600
	ld a,(0da65h)		;5601   ; enemigoY: su Y
	ld c,028h		;5604
	add a,c			;5606
	ld (de),a			;5607   ; POKE 0xD098 (pY), enemigoY + 40
	inc de			;5608
	ld a,(0da67h)		;5609   ; enemigoX: su X
	ld c,004h		;560c
	add a,c			;560e
	ld (de),a			;560f   ; POKE 0xD099 (pX), enemigoX + 4
	call choca_decorado		;5610   ; GOSUB choca_decorado
	ld a,(0d09ch)		;5613   ; choque: 0xFFFF: no toca nada; si no, el numero de orden de lo que toca
	ld e,a			;5616
	ld a,0ffh		;5617
	cp e			;5619
	jp nz,zancudo_pisa		;561a   ; IF choque <> 255 GOTO zancudo_pisa
	call zancudo_cae		;561d   ; GOSUB zancudo_cae
	ld a,002h		;5620
	ld (0da75h),a		;5622   ; pasoEnemigo = 2
	call zancudo_dibujo		;5625   ; GOSUB zancudo_dibujo
	jp mueve_enemigo_fuera		;5628   ; GOTO mueve_enemigo_fuera
zancudo_pisa:
	call zancudo_dibujo		;562b   ; GOSUB zancudo_dibujo
	ld a,(0da75h)		;562e   ; pasoEnemigo: su paso
	ld c,001h		;5631
	add a,c			;5633
	ld (0da75h),a		;5634   ; pasoEnemigo = pasoEnemigo + 1
	ld a,(0da75h)		;5637   ; pasoEnemigo: su paso
	ld e,a			;563a
	ld a,003h		;563b
	cp e			;563d
	jp nz,zancudo_pisa_1		;563e   ; IF pasoEnemigo <> 3 GOTO zancudo_pisa_1
	ld a,000h		;5641
	ld (0da75h),a		;5643   ; pasoEnemigo = 0
zancudo_pisa_1:
	ld a,(0da71h)		;5646   ; suenaPaso: falta sonar el paso en este cuadro
	or a			;5649
	jp z,zancudo_sigue		;564a   ; IF suenaPaso = 0 GOTO zancudo_sigue
	ld a,(0da7bh)		;564d   ; turnoPaso: uno de cada tres pasos suena
	ld c,001h		;5650
	add a,c			;5652
	ld (0da7bh),a		;5653   ; turnoPaso = turnoPaso + 1
	ld a,000h		;5656
	ld (0da71h),a		;5658   ; suenaPaso = 0
	ld a,(0da7bh)		;565b   ; turnoPaso: uno de cada tres pasos suena
	ld e,a			;565e
	ld a,003h		;565f
	cp e			;5661
	jp nz,zancudo_sigue		;5662   ; IF turnoPaso <> 3 GOTO zancudo_sigue
	ld a,000h		;5665
	ld (0da7bh),a		;5667   ; turnoPaso = 0
	ld hl,00002h		;566a
	ld (0d098h),hl		;566d   ; pY = 2
	ld hl,070b3h		;5670
	ld (0d09ah),hl		;5673   ; pDibujo = 0x70B3
	ld a,001h		;5676
	ld (0da21h),a		;5678   ; ritmo = 1
	call suena_a_ritmo		;567b   ; GOSUB suena_a_ritmo
zancudo_sigue:
	jp mueve_enemigo_fuera		;567e   ; GOTO mueve_enemigo_fuera
zancudo_cae:
	ld a,(0da73h)		;5681   ; caida: por donde va la caida del zancudo
	or a			;5684
	jp nz,zancudo_cae_2		;5685   ; IF caida <> 0 GOTO zancudo_cae_2
	ld a,001h		;5688
	ld (0da73h),a		;568a   ; caida = 1
	ld hl,00002h		;568d
	ld (0d098h),hl		;5690   ; pY = 2
	ld hl,070b3h		;5693
	ld (0d09ah),hl		;5696   ; pDibujo = 0x70B3
	ld a,003h		;5699
	ld (0da21h),a		;569b   ; ritmo = 3
	call suena_a_ritmo		;569e   ; GOSUB suena_a_ritmo
	ret			;56a1   ; RETURN
zancudo_cae_2:
	ld a,(0da73h)		;56a2   ; caida: por donde va la caida del zancudo
	ld e,a			;56a5
	ld a,004h		;56a6
	cp e			;56a8
	jp nz,zancudo_cae_1		;56a9   ; IF caida <> 4 GOTO zancudo_cae_1
	ld a,(0da65h)		;56ac   ; enemigoY: su Y
	ld c,006h		;56af
	add a,c			;56b1
	ld (0da65h),a		;56b2   ; enemigoY = enemigoY + 6
	ret			;56b5   ; RETURN
zancudo_cae_1:
	ld a,000h		;56b6
	ld hl,0da73h		;56b8   ; caida: por donde va la caida del zancudo
	ld c,(hl)			;56bb
	sub c			;56bc
	ld c,002h		;56bd
	call v_multiplica_byte		;56bf
	ld c,008h		;56c2
	add a,c			;56c4
	ld (0da7dh),a		;56c5   ; bajaZancudo = (0 - caida) * 2 + 8
	ld a,(0da65h)		;56c8   ; enemigoY: su Y
	ld hl,0da7dh		;56cb   ; bajaZancudo: lo que baja en este cuadro
	ld c,(hl)			;56ce
	sub c			;56cf
	ld (0da65h),a		;56d0   ; enemigoY = enemigoY - bajaZancudo
	ld a,(0da73h)		;56d3   ; caida: por donde va la caida del zancudo
	ld c,001h		;56d6
	add a,c			;56d8
	ld (0da73h),a		;56d9   ; caida = caida + 1
	ret			;56dc   ; RETURN
zancudo_dibujo:
	ld hl,(0da75h)		;56dd   ; tres dibujos de 242 bytes
	ld bc,000f2h		;56e0
	call v_multiplica		;56e3
	ld bc,090bfh		;56e6
	add hl,bc			;56e9
	ld (0da79h),hl		;56ea   ; pEnemigo = pasoEnemigo * 242 + 0x90BF
	ret			;56ed   ; RETURN

; ----------------------------------------------------------------------
; Clases 1 (vuela, dos dibujos por lado) y 2 (anda, tres por lado): 194 bytes cada uno
; ----------------------------------------------------------------------
elige_dibujo:
	ld a,(0da3bh)		;56ee   ; claseEnemigo: su clase
	ld c,001h		;56f1
	sub c			;56f3
	ld c,004h		;56f4
	call v_multiplica_byte		;56f6
	ld (0da7fh),a		;56f9   ; cualDibujos = (claseEnemigo - 1) * 4
	ld a,(0da69h)		;56fc   ; enemigoDX: hacia donde va
	ld e,a			;56ff
	ld a,078h		;5700
	cp e			;5702
	jp nc,elige_dibujo_2		;5703   ; IF enemigoDX <= 120 GOTO elige_dibujo_2
	ld a,(0da7fh)		;5706   ; cualDibujos: que dibujos le tocan
	ld c,002h		;5709
	add a,c			;570b
	ld (0da7fh),a		;570c   ; cualDibujos = cualDibujos + 2
elige_dibujo_2:
	ld hl,07c68h		;570f   ; por donde empiezan, en 0x7C68
	ld bc,(0da7fh)		;5712   ; cualDibujos: que dibujos le tocan
	add hl,bc			;5716
	ld a,(hl)			;5717
	inc hl			;5718
	ld h,(hl)			;5719
	ld l,a			;571a
	ld (0da81h),hl		;571b   ; dibujosEnemigo = DEEK(0x7C68 + cualDibujos)
	ld hl,000c2h		;571e
	ld bc,(0da75h)		;5721   ; pasoEnemigo: su paso
	call v_multiplica		;5725
	ld bc,(0da81h)		;5728   ; dibujosEnemigo: donde empiezan
	add hl,bc			;572c
	ld bc,090bfh		;572d
	add hl,bc			;5730
	ld (0da79h),hl		;5731   ; pEnemigo = 194 * pasoEnemigo + dibujosEnemigo + 0x90BF
	ld a,(0da75h)		;5734   ; pasoEnemigo: su paso
	ld c,001h		;5737
	add a,c			;5739
	ld (0da75h),a		;573a   ; pasoEnemigo = pasoEnemigo + 1
	ld a,(0da75h)		;573d   ; pasoEnemigo: su paso
	ld e,a			;5740
	ld a,(0da3bh)		;5741   ; claseEnemigo: su clase
	ld c,001h		;5744
	add a,c			;5746
	cp e			;5747
	jp nz,elige_dibujo_3		;5748   ; IF claseEnemigo + 1 <> pasoEnemigo GOTO elige_dibujo_3
	ld a,000h		;574b
	ld (0da75h),a		;574d   ; pasoEnemigo = 0
elige_dibujo_3:
	ld hl,0d1bch		;5750   ; color: el color con el que se pinta
	ex de,hl			;5753
	ld a,007h		;5754
	ld (de),a			;5756   ; POKE 0xD1BC (color), 7
	ld a,(0da3bh)		;5757   ; claseEnemigo: su clase
	ld e,a			;575a
	ld a,001h		;575b
	cp e			;575d
	jp nz,elige_dibujo_1		;575e   ; IF claseEnemigo <> 1 GOTO elige_dibujo_1
	ld hl,0d1bch		;5761   ; color: el color con el que se pinta
	ex de,hl			;5764
	ld a,004h		;5765
	ld (de),a			;5767   ; POKE 0xD1BC (color), 4
elige_dibujo_1:
	ld a,(0da67h)		;5768   ; enemigoX: su X
	ld e,a			;576b
	ld a,037h		;576c
	cp e			;576e
	jp nc,mira_delante_enemigo		;576f   ; IF enemigoX <= 55 GOTO mira_delante_enemigo
	ret			;5772   ; RETURN
mira_delante_enemigo:
	ld a,(0da3bh)		;5773   ; claseEnemigo: su clase
	ld e,a			;5776
	ld a,001h		;5777
	cp e			;5779
	jp nz,mira_delante_enemigo_1		;577a   ; IF claseEnemigo <> 1 GOTO mira_delante_enemigo_1
	call persigue		;577d   ; GOSUB persigue
	jp media_vuelta_al_azar		;5780   ; GOTO media_vuelta_al_azar
mira_delante_enemigo_1:
	ld a,003h		;5783   ; el que anda se para al borde del suelo
	ld hl,0da69h		;5785   ; enemigoDX: hacia donde va
	ld c,(hl)			;5788
	call v_multiplica_byte		;5789
	ld (0da83h),a		;578c   ; delanteEnemigo = 3 * enemigoDX
	ld hl,0d098h		;578f   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;5792
	ld a,(0da65h)		;5793   ; enemigoY: su Y
	ld c,020h		;5796
	add a,c			;5798
	ld (de),a			;5799   ; POKE 0xD098 (pY), enemigoY + 32
	inc de			;579a
	ld a,(0da67h)		;579b   ; enemigoX: su X
	ld c,003h		;579e
	add a,c			;57a0
	ld hl,0da83h		;57a1   ; delanteEnemigo: donde mira si puede seguir
	ld c,(hl)			;57a4
	add a,c			;57a5
	ld (de),a			;57a6   ; POKE 0xD099 (pX), enemigoX + 3 + delanteEnemigo
	ld hl,00002h		;57a7
	ld (0d0a0h),hl		;57aa   ; alto = 2
	ld hl,00002h		;57ad
	ld (0d0a2h),hl		;57b0   ; ancho = 2
	call choca_decorado		;57b3   ; GOSUB choca_decorado
	ld a,(0d09ch)		;57b6   ; choque: 0xFFFF: no toca nada; si no, el numero de orden de lo que toca
	ld e,a			;57b9
	ld a,0ffh		;57ba
	cp e			;57bc
	jp nz,media_vuelta_al_azar		;57bd   ; IF choque <> 255 GOTO media_vuelta_al_azar
	call un_paso_atras		;57c0   ; GOSUB un_paso_atras
	ld a,000h		;57c3
	ld hl,0da69h		;57c5   ; enemigoDX: hacia donde va
	ld c,(hl)			;57c8
	sub c			;57c9
	ld (0da69h),a		;57ca   ; enemigoDX = 0 - enemigoDX
media_vuelta_al_azar:
	ld a,(0da33h)		;57cd   ; azar: un byte al azar
	ld e,a			;57d0
	ld a,0f0h		;57d1
	cp e			;57d3
	jp nc,media_vuelta_al_azar_1		;57d4   ; IF azar <= 240 GOTO media_vuelta_al_azar_1
	ld a,000h		;57d7
	ld hl,0da69h		;57d9   ; enemigoDX: hacia donde va
	ld c,(hl)			;57dc
	sub c			;57dd
	ld (0da69h),a		;57de   ; enemigoDX = 0 - enemigoDX
media_vuelta_al_azar_1:
	ret			;57e1   ; RETURN
un_paso_atras:
	ld a,(0da67h)		;57e2   ; enemigoX: su X
	ld hl,0da69h		;57e5   ; enemigoDX: hacia donde va
	ld c,(hl)			;57e8
	sub c			;57e9
	ld (0da67h),a		;57ea   ; enemigoX = enemigoX - enemigoDX
	ret			;57ed   ; RETURN
persigue:
	ld a,(0da65h)		;57ee   ; dos lineas por vuelta, hacia la altura del protagonista
	ld c,002h		;57f1
	sub c			;57f3
	ld (0da65h),a		;57f4   ; enemigoY = enemigoY - 2
	ld a,(0da65h)		;57f7   ; enemigoY: su Y
	ld e,a			;57fa
	ld a,(0d0c8h)		;57fb   ; Y: la Y del protagonista
	ld c,00ch		;57fe
	sub c			;5800
	cp e			;5801
	jp c,persigue_1		;5802   ; IF Y - 12 < enemigoY GOTO persigue_1
	ld a,(0da65h)		;5805   ; enemigoY: su Y
	ld c,004h		;5808
	add a,c			;580a
	ld (0da65h),a		;580b   ; enemigoY = enemigoY + 4
persigue_1:
	ret			;580e   ; RETURN
enemigo_dispara:
	ld hl,0adffh		;580f   ; balas: las de los enemigos: tres, de cuatro bytes
	ld (0d0b2h),hl		;5812   ; N = &balas
	ld hl,0adffh		;5815   ; balas: las de los enemigos: tres, de cuatro bytes
	ld bc,00008h		;5818
	add hl,bc			;581b
	inc hl			;581c
	ld (0d0e6h),hl		;581d   ; finN = 0xAE08
enemigo_dispara_busca:
	ld hl,(0d0b2h)		;5820   ; N: la variable N
	ld a,(hl)			;5823
	or a			;5824
	jp nz,enemigo_dispara_busca_1		;5825   ; IF PEEK(N) <> 0 GOTO enemigo_dispara_busca_1
	call un_byte_al_azar		;5828   ; GOSUB un_byte_al_azar
	ld hl,(0d0b2h)		;582b   ; N: la variable N
	ex de,hl			;582e
	ld a,(0da33h)		;582f   ; azar: un byte al azar
	ld c,080h		;5832
	call v_divide_byte		;5834
	ld c,002h		;5837
	add a,c			;5839
	ld hl,0da69h		;583a   ; enemigoDX: hacia donde va
	ld c,(hl)			;583d
	call v_multiplica_byte		;583e
	ld (de),a			;5841   ; POKE N, (azar / 128 + 2) * enemigoDX
	inc de			;5842
	ld a,(0da65h)		;5843   ; enemigoY: su Y
	ld c,008h		;5846
	add a,c			;5848
	ld (de),a			;5849   ; POKE N + 1, enemigoY + 8
	inc de			;584a
	ld hl,(0da3bh)		;584b   ; claseEnemigo: su clase
	ld bc,00002h		;584e
	call v_multiplica		;5851
	ld bc,07c70h		;5854
	add hl,bc			;5857
	ld bc,00001h		;5858
	add hl,bc			;585b
	ld a,(hl)			;585c
	ld hl,0da67h		;585d   ; enemigoX: su X
	ld c,(hl)			;5860
	add a,c			;5861
	ld (de),a			;5862   ; POKE N + 2, PEEK(claseEnemigo * 2 + 0x7C70 + 1) + enemigoX
	inc de			;5863
	ld a,(0da77h)		;5864   ; dibujoBala: el de su bala
	ld (de),a			;5867   ; POKE N + 3, dibujoBala
	call enemigo_dispara_lado		;5868   ; GOSUB enemigo_dispara_lado
	ld hl,00002h		;586b
	ld (0d098h),hl		;586e   ; pY = 2
	ld hl,07171h		;5871
	ld (0d09ah),hl		;5874   ; pDibujo = 0x7171
	ld a,001h		;5877
	ld (0da21h),a		;5879   ; ritmo = 1
	call suena_a_ritmo		;587c   ; GOSUB suena_a_ritmo
	ret			;587f   ; RETURN
enemigo_dispara_busca_1:
	ld hl,(0d0b2h)		;5880   ; N: la variable N
	ld bc,00003h		;5883
	add hl,bc			;5886
	ld (0d0b2h),hl		;5887   ; N = N + 3
	ld hl,(0d0b2h)		;588a   ; N: la variable N
	inc hl			;588d
	ld (0d0b2h),hl		;588e   ; N = N + 1
	ld de,(0d0e6h)		;5891   ; finN: el de N
	xor a			;5895
	sbc hl,de		;5896
	jp c,enemigo_dispara_busca		;5898   ; IF N < finN GOTO enemigo_dispara_busca
	ret			;589b   ; RETURN
enemigo_dispara_lado:
	ld a,(0da69h)		;589c   ; enemigoDX: hacia donde va
	ld e,a			;589f
	ld a,0f0h		;58a0
	cp e			;58a2
	jp nc,enemigo_dispara_lado_1		;58a3   ; IF enemigoDX <= 240 GOTO enemigo_dispara_lado_1
	ld hl,(0d0b2h)		;58a6   ; N: la variable N
	ld bc,00002h		;58a9
	add hl,bc			;58ac
	ex de,hl			;58ad
	ld a,(0da67h)		;58ae   ; enemigoX: su X
	ld (de),a			;58b1   ; POKE N + 2, enemigoX
enemigo_dispara_lado_1:
	ret			;58b2   ; RETURN
mueve_balas:
	ld hl,0d1bch		;58b3   ; color: el color con el que se pinta
	ex de,hl			;58b6
	ld a,002h		;58b7
	ld (de),a			;58b9   ; POKE 0xD1BC (color), 2
	ld a,003h		;58ba
	ld (0da1dh),a		;58bc   ; claseExplosion = 3
	ld hl,0adffh		;58bf   ; balas: las de los enemigos: tres, de cuatro bytes
	ld (0d0b2h),hl		;58c2   ; N = &balas
	ld hl,0adffh		;58c5   ; balas: las de los enemigos: tres, de cuatro bytes
	ld bc,00008h		;58c8
	add hl,bc			;58cb
	inc hl			;58cc
	ld (0d0e6h),hl		;58cd   ; finN = 0xAE08
mueve_una_bala:
	ld hl,(0d0b2h)		;58d0   ; N: la variable N
	ld a,(hl)			;58d3
	ld (0da85h),a		;58d4   ; balaDX = PEEK(N)
	ld a,(0da85h)		;58d7   ; balaDX: hacia donde va la bala
	or a			;58da
	jp nz,mueve_una_bala_1		;58db   ; IF balaDX <> 0 GOTO mueve_una_bala_1
	jp mueve_una_bala_2		;58de   ; GOTO mueve_una_bala_2
mueve_una_bala_1:
	ld hl,0d098h		;58e1   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;58e4
	ld hl,(0d0b2h)		;58e5   ; N: la variable N
	ld bc,00001h		;58e8
	add hl,bc			;58eb
	ld a,(hl)			;58ec
	inc hl			;58ed
	ld h,(hl)			;58ee
	ld l,a			;58ef
	call v_doke		;58f0   ; DOKE &pY, DEEK(N + 1)
	ld hl,(0d0b2h)		;58f3   ; N: la variable N
	ld bc,00003h		;58f6
	add hl,bc			;58f9
	ld l,(hl)			;58fa
	ld h,000h		;58fb
	ld bc,0b5a1h		;58fd
	add hl,bc			;5900
	ld bc,0062ah		;5901
	add hl,bc			;5904
	ld (0d09ah),hl		;5905   ; pDibujo = PEEK(N + 3) + 0xB5A1 + 1578
	call pinta		;5908   ; GOSUB pinta
	call bala_te_da		;590b   ; GOSUB bala_te_da
	ld hl,(0d0b2h)		;590e   ; N: la variable N
	ld bc,00002h		;5911
	add hl,bc			;5914
	ld a,(hl)			;5915
	ld (0da87h),a		;5916   ; balaX = PEEK(N + 2)
	ld a,(0da87h)		;5919   ; balaX: su X
	ld hl,0da85h		;591c   ; balaDX: hacia donde va la bala
	ld c,(hl)			;591f
	add a,c			;5920
	ld (0da87h),a		;5921   ; balaX = balaX + balaDX
	ld hl,(0d0b2h)		;5924   ; N: la variable N
	ld bc,00002h		;5927
	add hl,bc			;592a
	ex de,hl			;592b
	ld a,(0da87h)		;592c   ; balaX: su X
	ld (de),a			;592f   ; POKE N + 2, balaX
	ld a,(0da87h)		;5930   ; balaX: su X
	ld e,a			;5933
	ld a,03ch		;5934
	cp e			;5936
	jp nc,mueve_una_bala_2		;5937   ; IF balaX <= 60 GOTO mueve_una_bala_2
	ld hl,(0d0b2h)		;593a   ; N: la variable N
	ex de,hl			;593d
	ld a,000h		;593e
	ld (de),a			;5940   ; POKE N, 0
mueve_una_bala_2:
	ld hl,(0d0b2h)		;5941   ; N: la variable N
	ld bc,00003h		;5944
	add hl,bc			;5947
	ld (0d0b2h),hl		;5948   ; N = N + 3
	ld hl,(0d0b2h)		;594b   ; N: la variable N
	inc hl			;594e
	ld (0d0b2h),hl		;594f   ; N = N + 1
	ld de,(0d0e6h)		;5952   ; finN: el de N
	xor a			;5956
	sbc hl,de		;5957
	jp c,mueve_una_bala		;5959   ; IF N < finN GOTO mueve_una_bala
	ret			;595c   ; RETURN
bala_te_da:
	ld hl,00008h		;595d
	ld (0d0a0h),hl		;5960   ; alto = 8
	ld hl,00003h		;5963
	ld (0d0a2h),hl		;5966   ; ancho = 3
	call choca_protagonista		;5969   ; GOSUB choca_protagonista
	ld a,(0d09ch)		;596c   ; choque: 0xFFFF: no toca nada; si no, el numero de orden de lo que toca
	ld e,a			;596f
	ld a,0ffh		;5970
	cp e			;5972
	jp z,bala_te_da_1		;5973   ; IF choque = 255 GOTO bala_te_da_1
	call nueva_explosion		;5976   ; GOSUB nueva_explosion
	ld hl,(0d0b2h)		;5979   ; N: la variable N
	ex de,hl			;597c
	ld a,000h		;597d
	ld (de),a			;597f   ; POKE N, 0
	call golpe		;5980   ; GOSUB golpe; un rombo
	ld hl,00001h		;5983
	ld (0d098h),hl		;5986   ; pY = 1
	ld hl,0718fh		;5989
	ld (0d09ah),hl		;598c   ; pDibujo = 0x718F
	ld a,000h		;598f
	ld (0da21h),a		;5991   ; ritmo = 0
	call suena_a_ritmo		;5994   ; GOSUB suena_a_ritmo
	ld hl,(0da01h)		;5997   ; pJefe: los dibujos del ultimo enemigo; 0, no esta
	ld a,h			;599a
	or l			;599b
	jp z,bala_te_da_1		;599c   ; IF pJefe = 0 GOTO bala_te_da_1
	call golpe		;599f   ; GOSUB golpe; y otro si es del jefe
bala_te_da_1:
	ret			;59a2   ; RETURN
repone_fondo:
	ld hl,0e4a0h		;59a3   ; 3360 bytes: los puntos de la ventana sin nada encima
	ex de,hl			;59a6
	ld hl,08000h		;59a7   ; fondo: la copia de los puntos sin nada que se mueva
	ld bc,00d20h		;59aa
	ldir		;59ad   ; MUEVE 3360 bytes de &fondo a &bufer
	ret			;59af   ; RETURN
vuelca:
	ld hl,0b09ch		;59b0
	ld (0d098h),hl		;59b3   ; pY = 0xB09C
	ld hl,0e4a0h		;59b6   ; bufer: los puntos de la ventana, 30 bytes por linea
	ld (0d09ah),hl		;59b9   ; pDibujo = &bufer
	ld hl,00001h		;59bc
	ld (0d09ch),hl		;59bf   ; choque = 1
	ld hl,00001h		;59c2
	ld (0d09eh),hl		;59c5   ; pChoque = 1
	ld hl,0000eh		;59c8
	ld (0d0a0h),hl		;59cb   ; alto = 14
	ld hl,0001eh		;59ce
	ld (0d0a2h),hl		;59d1   ; ancho = 30
	ld hl,0f1c0h		;59d4   ; atributos: los atributos de la ventana, 32 por fila
	ld bc,00001h		;59d7
	add hl,bc			;59da
	ld (0d0a4h),hl		;59db   ; pAtributos = 0xF1C1
	ld hl,08d20h		;59de   ; fondoAtributos: la copia de sus atributos
	ld bc,00001h		;59e1
	add hl,bc			;59e4
	ld (0d0a6h),hl		;59e5   ; pAtributosFondo = 0x8D21
	call vuelca_ventana		;59e8   ; GOSUB vuelca_ventana
	ret			;59eb   ; RETURN
suena_a_ritmo:
	ld hl,06f61h		;59ec   ; ritmoSonido: cuadros que dura cada paso de un efecto
	ex de,hl			;59ef
	ld a,(0da21h)		;59f0   ; ritmo: el ritmo del efecto que se pide
	ld (de),a			;59f3   ; POKE 0x6F61 (ritmoSonido), ritmo
	call s_toca		;59f4   ; GOSUB s_toca
	ret			;59f7   ; RETURN

; ----------------------------------------------------------------------
; ===== EL MENU ===== Hasta que no se da la clave, "3 JUGAR" no hace nada y sale una cuarta linea
; ----------------------------------------------------------------------
menu:
	call borra_pantalla		;59f8   ; GOSUB borra_pantalla
	ld hl,0d1bch		;59fb   ; color: el color con el que se pinta
	ex de,hl			;59fe
	ld a,071h		;59ff
	ld (de),a			;5a01   ; POKE 0xD1BC (color), 113
	ld a,00ah		;5a02
	ld e,a			;5a04
	ld a,00bh		;5a05
	ld d,a			;5a07
	ld (04102h),de		;5a08   ; LOCATE columna 11, fila 10
	call v_print		;5a0c   ; PRINT "1 TECLADO"

; ----------------------------------------------------------------------
; DATOS texto_5a0f: El texto, hasta el 0: "1 TECLADO"
;   0x5a0f..0x5a19  (10 bytes)
DATA_texto_5a0f:
	defb 031h,020h,054h,045h,043h,04ch,041h,044h,04fh,000h	; 5a0f  1 TECLADO.

; ======================================================================
; CODIGO 0x5a19..0x5a26  (13 bytes)
; ======================================================================


	ld a,00ch		;5a19
	ld e,a			;5a1b
	ld a,00bh		;5a1c
	ld d,a			;5a1e
	ld (04102h),de		;5a1f   ; LOCATE columna 11, fila 12
	call v_print		;5a23   ; PRINT "2 JOYSTICK"

; ----------------------------------------------------------------------
; DATOS texto_5a26: El texto, hasta el 0: "2 JOYSTICK"
;   0x5a26..0x5a31  (11 bytes)
DATA_texto_5a26:
	defb 032h,020h,04ah,04fh,059h,053h,054h,049h,043h,04bh,000h	; 5a26  2 JOYSTICK.

; ======================================================================
; CODIGO 0x5a31..0x5a3e  (13 bytes)
; ======================================================================


	ld a,00eh		;5a31
	ld e,a			;5a33
	ld a,00bh		;5a34
	ld d,a			;5a36
	ld (04102h),de		;5a37   ; LOCATE columna 11, fila 14
	call v_print		;5a3b   ; PRINT "3 JUGAR"

; ----------------------------------------------------------------------
; DATOS texto_5a3e: El texto, hasta el 0: "3 JUGAR"
;   0x5a3e..0x5a46  (8 bytes)
DATA_texto_5a3e:
	defb 033h,020h,04ah,055h,047h,041h,052h,000h	; 5a3e  3 JUGAR.

; ======================================================================
; CODIGO 0x5a46..0x5a5a  (20 bytes)
; ======================================================================


	ld a,(0d9b7h)		;5a46   ; faltaClave: todavia no se ha dado la clave
	or a			;5a49
	jp z,menu_rotulos		;5a4a   ; IF faltaClave = 0 GOTO menu_rotulos
	ld a,010h		;5a4d
	ld e,a			;5a4f
	ld a,00bh		;5a50
	ld d,a			;5a52
	ld (04102h),de		;5a53   ; LOCATE columna 11, fila 16
	call v_print		;5a57   ; PRINT "4 CLAVE DE ACCESO"

; ----------------------------------------------------------------------
; DATOS texto_5a5a: El texto, hasta el 0: "4 CLAVE DE ACCESO"
;   0x5a5a..0x5a6c  (18 bytes)
DATA_texto_5a5a:
	defb 034h,020h,043h,04ch,041h,056h,045h,020h,044h,045h,020h,041h,043h,043h,045h,053h	; 5a5a  4 CLAVE DE ACCES
	defb 04fh,000h	; 5a6a

; ======================================================================
; CODIGO 0x5a6c..0x5a80  (20 bytes)
; ======================================================================


menu_rotulos:
	ld hl,0d1bch		;5a6c   ; color: el color con el que se pinta
	ex de,hl			;5a6f
	ld a,020h		;5a70
	ld (de),a			;5a72   ; POKE 0xD1BC (color), 32
	ld a,017h		;5a73
	ld e,a			;5a75
	ld a,002h		;5a76
	ld d,a			;5a78
	ld (04102h),de		;5a79   ; LOCATE columna 2, fila 23
	call v_print		;5a7d   ; PRINT "COPYRIGHT DINAMIC SOFT 1988"

; ----------------------------------------------------------------------
; DATOS texto_5a80: El texto, hasta el 0: "COPYRIGHT DINAMIC SOFT 1988"
;   0x5a80..0x5a9c  (28 bytes)
DATA_texto_5a80:
	defb 043h,04fh,050h,059h,052h,049h,047h,048h,054h,020h,044h,049h,04eh,041h,04dh,049h	; 5a80  COPYRIGHT DINAMI
	defb 043h,020h,053h,04fh,046h,054h,020h,031h,039h,038h,038h,000h	; 5a90  C SOFT 1988.

; ======================================================================
; CODIGO 0x5a9c..0x5b61  (197 bytes)
; ======================================================================


	ld a,00dh		;5a9c   ; un salto de linea, que con el cursor abajo vuelve arriba
	rst 18h			;5a9e   ; PRINT CHR$(13)
	ld hl,0d1bch		;5a9f   ; color: el color con el que se pinta
	ex de,hl			;5aa2
	ld a,0a1h		;5aa3
	ld (de),a			;5aa5   ; POKE 0xD1BC (color), 161
	ld hl,0d098h		;5aa6   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;5aa9
	ld a,000h		;5aaa
	ld (de),a			;5aac   ; POKE 0xD098 (pY), 0
	inc de			;5aad
	ld a,00ch		;5aae
	ld (de),a			;5ab0   ; POKE 0xD099 (pX), 12
	ld hl,0dfech		;5ab1
	ld bc,00002h		;5ab4
	add hl,bc			;5ab7
	ld (0d09ah),hl		;5ab8   ; pDibujo = 0xDFEE
	ld hl,00010h		;5abb
	ld (0d0a0h),hl		;5abe   ; alto = 16
	ld hl,00007h		;5ac1
	ld (0d0a2h),hl		;5ac4   ; ancho = 7
	call pinta_pieza_lib		;5ac7   ; GOSUB pinta_pieza_lib   (a=12, hl=7, bc=2)
	ld hl,0d1bch		;5aca   ; color: el color con el que se pinta
	ex de,hl			;5acd
	ld a,0f0h		;5ace
	ld (de),a			;5ad0   ; POKE 0xD1BC (color), 240
	ld hl,0d098h		;5ad1   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;5ad4
	ld a,010h		;5ad5
	ld (de),a			;5ad7   ; POKE 0xD098 (pY), 16
	inc de			;5ad8
	ld a,002h		;5ad9
	ld (de),a			;5adb   ; POKE 0xD099 (pX), 2
	ld hl,0dfech		;5adc
	ld bc,00074h		;5adf
	add hl,bc			;5ae2
	ld (0d09ah),hl		;5ae3   ; pDibujo = 0xE060
	ld hl,00010h		;5ae6
	ld (0d0a0h),hl		;5ae9   ; alto = 16
	ld hl,0001ch		;5aec
	ld (0d0a2h),hl		;5aef   ; ancho = 28
	call pinta_pieza_lib		;5af2   ; GOSUB pinta_pieza_lib   (a=2, hl=28, bc=116)
	ld hl,0d1bch		;5af5   ; color: el color con el que se pinta
	ex de,hl			;5af8
	ld a,071h		;5af9
	ld (de),a			;5afb   ; POKE 0xD1BC (color), 113
	ld hl,0d098h		;5afc   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;5aff
	ld a,020h		;5b00
	ld (de),a			;5b02   ; POKE 0xD098 (pY), 32
	inc de			;5b03
	ld a,002h		;5b04
	ld (de),a			;5b06   ; POKE 0xD099 (pX), 2
	ld hl,0dfech		;5b07
	ld bc,00234h		;5b0a
	add hl,bc			;5b0d
	ld (0d09ah),hl		;5b0e   ; pDibujo = 0xE220
	ld hl,00010h		;5b11
	ld (0d0a0h),hl		;5b14   ; alto = 16
	ld hl,0001ch		;5b17
	ld (0d0a2h),hl		;5b1a   ; ancho = 28
	call pinta_pieza_lib		;5b1d   ; GOSUB pinta_pieza_lib   (a=2, hl=28, bc=564)
	ld hl,0d1bch		;5b20   ; color: el color con el que se pinta
	ex de,hl			;5b23
	ld a,081h		;5b24
	ld (de),a			;5b26   ; POKE 0xD1BC (color), 129
	ld hl,0d098h		;5b27   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;5b2a
	ld a,038h		;5b2b
	ld (de),a			;5b2d   ; POKE 0xD098 (pY), 56
	inc de			;5b2e
	ld a,00ah		;5b2f
	ld (de),a			;5b31   ; POKE 0xD099 (pX), 10
	ld hl,0dfech		;5b32
	ld bc,003f6h		;5b35
	add hl,bc			;5b38
	ld (0d09ah),hl		;5b39   ; pDibujo = 0xE3E2
	ld hl,00010h		;5b3c
	ld (0d0a0h),hl		;5b3f   ; alto = 16
	ld hl,0000ch		;5b42
	ld (0d0a2h),hl		;5b45   ; ancho = 12
	call pinta_pieza_lib		;5b48   ; GOSUB pinta_pieza_lib   (a=10, hl=12, bc=1014)
menu_tecla:
	ld hl,0d1bch		;5b4b   ; color: el color con el que se pinta
	ex de,hl			;5b4e
	ld a,081h		;5b4f
	ld (de),a			;5b51   ; POKE 0xD1BC (color), 129
	ld hl,090beh		;5b52   ; filaMarca: la fila de la flecha del menu
	ld a,(hl)			;5b55
	ld e,a			;5b56
	ld a,00ch		;5b57
	ld d,a			;5b59
	ld (04102h),de		;5b5a   ; LOCATE columna 12, fila filaMarca
	call v_print		;5b5e   ; PRINT "$"

; ----------------------------------------------------------------------
; DATOS texto_5b61: El texto, hasta el 0: "$"
;   0x5b61..0x5b63  (2 bytes)
DATA_texto_5b61:
	defb 024h,000h	; 5b61

; ======================================================================
; CODIGO 0x5b63..0x5bea  (135 bytes)
; ======================================================================


	ld a,001h		;5b63
	call v_inkey		;5b65
	or a			;5b68
	jp nz,menu_joystick		;5b69   ; IF INKEY(1) <> 0 GOTO menu_joystick
	call borra_flecha		;5b6c   ; GOSUB borra_flecha
	ld hl,00000h		;5b6f
	ld (0d0b2h),hl		;5b72   ; N = 0
	call elige_teclas		;5b75   ; GOSUB elige_teclas
	ld hl,090beh		;5b78   ; filaMarca: la fila de la flecha del menu
	ex de,hl			;5b7b
	ld a,00ah		;5b7c
	ld (de),a			;5b7e   ; POKE 0x90BE (filaMarca), 10
menu_joystick:
	ld a,002h		;5b7f
	call v_inkey		;5b81
	or a			;5b84
	jp nz,menu_jugar		;5b85   ; IF INKEY(2) <> 0 GOTO menu_jugar
	ld hl,0aecfh		;5b88   ; los numeros de la palanca y el boton del mando 1
	ex de,hl			;5b8b
	ld a,04dh		;5b8c
	ld (de),a			;5b8e   ; POKE 0xAECF (teclaArriba), 77
	inc de			;5b8f
	ld a,04eh		;5b90
	ld (de),a			;5b92   ; POKE 0xAED0 (teclaAbajo), 78
	inc de			;5b93
	ld a,04ch		;5b94
	ld (de),a			;5b96   ; POKE 0xAED1 (teclaIzquierda), 76
	inc de			;5b97
	ld a,04fh		;5b98
	ld (de),a			;5b9a   ; POKE 0xAED2 (teclaDerecha), 79
	inc de			;5b9b
	ld a,048h		;5b9c
	ld (de),a			;5b9e   ; POKE 0xAED3 (teclaDisparo), 72
	call borra_flecha		;5b9f   ; GOSUB borra_flecha
	ld hl,00005h		;5ba2
	ld (0d0b2h),hl		;5ba5   ; N = 5
	call elige_teclas		;5ba8   ; GOSUB elige_teclas
	ld hl,090beh		;5bab   ; filaMarca: la fila de la flecha del menu
	ex de,hl			;5bae
	ld a,00ch		;5baf
	ld (de),a			;5bb1   ; POKE 0x90BE (filaMarca), 12
menu_jugar:
	ld a,(0d9b7h)		;5bb2   ; faltaClave: todavia no se ha dado la clave
	or a			;5bb5
	jp nz,menu_clave		;5bb6   ; IF faltaClave <> 0 GOTO menu_clave
	ld a,003h		;5bb9
	call v_inkey		;5bbb
	or a			;5bbe
	jp nz,menu_clave		;5bbf   ; IF INKEY(3) <> 0 GOTO menu_clave
	jp partida_nueva		;5bc2   ; GOTO partida_nueva
menu_clave:
	ld a,(0d9b7h)		;5bc5   ; faltaClave: todavia no se ha dado la clave
	or a			;5bc8
	jp z,menu_otra		;5bc9   ; IF faltaClave = 0 GOTO menu_otra
	ld a,004h		;5bcc
	call v_inkey		;5bce
	or a			;5bd1
	jp nz,menu_otra		;5bd2   ; IF INKEY(4) <> 0 GOTO menu_otra
	call pide_clave		;5bd5   ; GOSUB pide_clave
menu_otra:
	jp menu_tecla		;5bd8   ; GOTO menu_tecla
borra_flecha:
	ld hl,090beh		;5bdb   ; filaMarca: la fila de la flecha del menu
	ld a,(hl)			;5bde
	ld e,a			;5bdf
	ld a,00ch		;5be0
	ld d,a			;5be2
	ld (04102h),de		;5be3   ; LOCATE columna 12, fila filaMarca
	call v_print		;5be7   ; PRINT " "

; ----------------------------------------------------------------------
; DATOS texto_5bea: El texto, hasta el 0: 1 espacios
;   0x5bea..0x5bec  (2 bytes)
DATA_texto_5bea:
	defb 020h,000h	; 5bea

; ======================================================================
; CODIGO 0x5bec..0x5c01  (21 bytes)
; ======================================================================


	ret			;5bec   ; RETURN

; ----------------------------------------------------------------------
; ===== LA CLAVE ===== Lee un numero con el INPUT de la biblioteca y lo compara, entero, con 65535. El INPUT guarda dieciseis bits: -1 y,
; con el & delante, FFFF, dan lo mismo y tambien valen
; ----------------------------------------------------------------------
pide_clave:
	ld hl,0d1bch		;5bed   ; color: el color con el que se pinta
	ex de,hl			;5bf0
	ld a,0a1h		;5bf1
	ld (de),a			;5bf3   ; POKE 0xD1BC (color), 161
	ld a,012h		;5bf4
	ld e,a			;5bf6
	ld a,002h		;5bf7
	ld d,a			;5bf9
	ld (04102h),de		;5bfa   ; LOCATE columna 2, fila 18
	call v_print		;5bfe   ; PRINT "INTRODUCE LA CLAVE "

; ----------------------------------------------------------------------
; DATOS texto_5c01: El texto, hasta el 0: "INTRODUCE LA CLAVE "
;   0x5c01..0x5c15  (20 bytes)
DATA_texto_5c01:
	defb 049h,04eh,054h,052h,04fh,044h,055h,043h,045h,020h,04ch,041h,020h,043h,04ch,041h	; 5c01  INTRODUCE LA CLA
	defb 056h,045h,020h,000h	; 5c11

; ======================================================================
; CODIGO 0x5c15..0x5c3d  (40 bytes)
; ======================================================================


	call v_input_numero		;5c15   ; GOSUB v_input_numero
	ld (0da89h),hl		;5c18   ; tecleada = ?
	ld hl,(0da89h)		;5c1b   ; son iguales?
	ex de,hl			;5c1e
	ld hl,(0d9b9h)		;5c1f   ; clave: la clave buena: 65535
	xor a			;5c22
	sbc hl,de		;5c23
	jp nz,clave_mala		;5c25   ; IF clave <> tecleada GOTO clave_mala
	ld a,000h		;5c28   ; ya se puede jugar
	ld (0d9b7h),a		;5c2a   ; faltaClave = 0
	call borra_clave		;5c2d   ; GOSUB borra_clave
	ld a,014h		;5c30
	ld e,a			;5c32
	ld a,008h		;5c33
	ld d,a			;5c35
	ld (04102h),de		;5c36   ; LOCATE columna 8, fila 20
	call v_print		;5c3a   ; PRINT " ACCESO PERMITIDO "

; ----------------------------------------------------------------------
; DATOS texto_5c3d: El texto, hasta el 0: " ACCESO PERMITIDO "
;   0x5c3d..0x5c50  (19 bytes)
DATA_texto_5c3d:
	defb 020h,041h,043h,043h,045h,053h,04fh,020h,050h,045h,052h,04dh,049h,054h,049h,044h	; 5c3d   ACCESO PERMITID
	defb 04fh,020h,000h	; 5c4d

; ======================================================================
; CODIGO 0x5c50..0x5c62  (18 bytes)
; ======================================================================


	ld a,000h		;5c50
	call v_pausa		;5c52   ; PAUSE 0
	ld a,010h		;5c55
	ld e,a			;5c57
	ld a,00ah		;5c58
	ld d,a			;5c5a
	ld (04102h),de		;5c5b   ; LOCATE columna 10, fila 16
	call v_print		;5c5f   ; PRINT "                           "

; ----------------------------------------------------------------------
; DATOS texto_5c62: El texto, hasta el 0: 27 espacios
;   0x5c62..0x5c7e  (28 bytes)
DATA_texto_5c62:
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 5c62                  
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,000h	; 5c72             .

; ======================================================================
; CODIGO 0x5c7e..0x5c91  (19 bytes)
; ======================================================================


	jp borra_clave		;5c7e   ; GOTO borra_clave
clave_mala:
	call borra_clave		;5c81   ; GOSUB borra_clave
	ld a,014h		;5c84
	ld e,a			;5c86
	ld a,008h		;5c87
	ld d,a			;5c89
	ld (04102h),de		;5c8a   ; LOCATE columna 8, fila 20
	call v_print		;5c8e   ; PRINT "ACCESO  DENEGADO"

; ----------------------------------------------------------------------
; DATOS texto_5c91: El texto, hasta el 0: "ACCESO  DENEGADO"
;   0x5c91..0x5ca2  (17 bytes)
DATA_texto_5c91:
	defb 041h,043h,043h,045h,053h,04fh,020h,020h,044h,045h,04eh,045h,047h,041h,044h,04fh	; 5c91  ACCESO  DENEGADO
	defb 000h	; 5ca1

; ======================================================================
; CODIGO 0x5ca2..0x5cb7  (21 bytes)
; ======================================================================


	ld a,000h		;5ca2
	call v_pausa		;5ca4   ; PAUSE 0
	jp borra_clave		;5ca7   ; GOTO borra_clave
borra_clave:
	ld a,012h		;5caa
	ld e,a			;5cac
	ld a,002h		;5cad
	ld d,a			;5caf
	ld (04102h),de		;5cb0   ; LOCATE columna 2, fila 18
	call v_print		;5cb4   ; PRINT "                                     "

; ----------------------------------------------------------------------
; DATOS texto_5cb7: El texto, hasta el 0: 37 espacios
;   0x5cb7..0x5cdd  (38 bytes)
DATA_texto_5cb7:
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 5cb7                  
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; 5cc7                  
	defb 020h,020h,020h,020h,020h,000h	; 5cd7

; ======================================================================
; CODIGO 0x5cdd..0x5d38  (91 bytes)
; ======================================================================


	ret			;5cdd   ; RETURN

; ----------------------------------------------------------------------
; Pide las ocho teclas (desde la N) con sus nombres, de siete letras
; ----------------------------------------------------------------------
elige_teclas:
	ld hl,0d1bch		;5cde   ; color: el color con el que se pinta
	ex de,hl			;5ce1
	ld a,0a1h		;5ce2
	ld (de),a			;5ce4   ; POKE 0xD1BC (color), 161
	ld hl,(0d0b2h)		;5ce5   ; N: la variable N
	ld (0d0b2h),hl		;5ce8   ; N = N
	ld hl,00007h		;5ceb
	inc hl			;5cee
	ld (0d0e6h),hl		;5cef   ; finN = 8
elige_una_tecla:
	ld hl,00000h		;5cf2
	ld (0d0b0h),hl		;5cf5   ; M = 0
	ld hl,00006h		;5cf8
	inc hl			;5cfb
	ld (0d0e4h),hl		;5cfc   ; finM = 7
elige_letra:
	ld hl,(0d0b2h)		;5cff   ; N: la variable N
	ld bc,00007h		;5d02
	call v_multiplica		;5d05
	ld bc,07bd0h		;5d08
	add hl,bc			;5d0b
	ld bc,(0d0b0h)		;5d0c   ; M: la variable M
	add hl,bc			;5d10
	ld a,(hl)			;5d11
	ld (0d098h),a		;5d12   ; pY = PEEK(N * 7 + 0x7BD0 + M)
	ld a,012h		;5d15
	ld e,a			;5d17
	ld a,00dh		;5d18
	ld hl,0d0b0h		;5d1a   ; M: la variable M
	ld c,(hl)			;5d1d
	add a,c			;5d1e
	ld d,a			;5d1f
	ld (04102h),de		;5d20   ; LOCATE columna 13 + M, fila 18
	ld a,(0d098h)		;5d24   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	rst 18h			;5d27   ; PRINT CHR$(pY)
	ld hl,(0d0b2h)		;5d28   ; IZQUIERDA tiene nueve letras: las dos ultimas van aparte
	ex de,hl			;5d2b
	ld hl,00002h		;5d2c
	xor a			;5d2f
	sbc hl,de		;5d30
	jp nz,elige_letra_1		;5d32   ; IF N <> 2 GOTO elige_letra_1
	call v_print		;5d35   ; PRINT "DA"

; ----------------------------------------------------------------------
; DATOS texto_5d38: El texto, hasta el 0: "DA"
;   0x5d38..0x5d3b  (3 bytes)
DATA_texto_5d38:
	defb 044h,041h,000h	; 5d38

; ======================================================================
; CODIGO 0x5d3b..0x5d3e  (3 bytes)
; ======================================================================


elige_letra_1:
	call v_print		;5d3b   ; PRINT "  "

; ----------------------------------------------------------------------
; DATOS texto_5d3e: El texto, hasta el 0: 2 espacios
;   0x5d3e..0x5d41  (3 bytes)
DATA_texto_5d3e:
	defb 020h,020h,000h	; 5d3e

; ======================================================================
; CODIGO 0x5d41..0x5d97  (86 bytes)
; ======================================================================


	ld hl,(0d0b0h)		;5d41   ; M: la variable M
	inc hl			;5d44
	ld (0d0b0h),hl		;5d45   ; M = M + 1
	ld de,(0d0e4h)		;5d48   ; finM: el de M
	xor a			;5d4c
	sbc hl,de		;5d4d
	jp c,elige_letra		;5d4f   ; IF M < finM GOTO elige_letra
	ld a,000h		;5d52
	call v_pausa		;5d54   ; PAUSE 0
	ld hl,0aecfh		;5d57   ; teclaArriba: las teclas elegidas, por numero: arriba
	ld bc,(0d0b2h)		;5d5a   ; N: la variable N
	add hl,bc			;5d5e
	ex de,hl			;5d5f
	ld hl,0410fh		;5d60   ; teclaPulsada: el numero de la ultima tecla
	ld a,(hl)			;5d63
	ld (de),a			;5d64   ; POKE &teclaArriba + N, teclaPulsada
	ld hl,00000h		;5d65
	ld (0d098h),hl		;5d68   ; pY = 0
	ld hl,070c7h		;5d6b
	ld (0d09ah),hl		;5d6e   ; pDibujo = 0x70C7
	ld a,001h		;5d71
	ld (0da21h),a		;5d73   ; ritmo = 1
	call suena_a_ritmo		;5d76   ; GOSUB suena_a_ritmo
	ld hl,(0d0b2h)		;5d79   ; N: la variable N
	inc hl			;5d7c
	ld (0d0b2h),hl		;5d7d   ; N = N + 1
	ld de,(0d0e6h)		;5d80   ; finN: el de N
	xor a			;5d84
	sbc hl,de		;5d85
	jp c,elige_una_tecla		;5d87   ; IF N < finN GOTO elige_una_tecla
	ld a,012h		;5d8a
	ld e,a			;5d8c
	ld a,00dh		;5d8d
	ld d,a			;5d8f
	ld (04102h),de		;5d90   ; LOCATE columna 13, fila 18
	call v_print		;5d94   ; PRINT "             "

; ----------------------------------------------------------------------
; DATOS texto_5d97: El texto, hasta el 0: 13 espacios
;   0x5d97..0x5da5  (14 bytes)
DATA_texto_5d97:
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,000h	; 5d97               .

; ======================================================================
; CODIGO 0x5da5..0x5dcb  (38 bytes)
; ======================================================================


	ret			;5da5   ; RETURN
pinta_granadas:
	ld hl,0d1bch		;5da6   ; color: el color con el que se pinta
	ex de,hl			;5da9
	ld a,081h		;5daa
	ld (de),a			;5dac   ; POKE 0xD1BC (color), 129
	ld hl,0d1b1h		;5dad   ; cerosDelante: 0, los numeros sin ceros delante; 1, con ellos
	ex de,hl			;5db0
	ld a,000h		;5db1
	ld (de),a			;5db3   ; POKE 0xD1B1 (cerosDelante), 0
	ld a,(0d9c3h)		;5db4   ; granadas: las que quedan
	ld e,a			;5db7
	ld a,009h		;5db8
	cp e			;5dba
	jp c,pinta_granadas_1		;5dbb   ; IF granadas > 9 GOTO pinta_granadas_1
	ld a,013h		;5dbe
	ld e,a			;5dc0
	ld a,010h		;5dc1
	ld d,a			;5dc3
	ld (04102h),de		;5dc4   ; LOCATE columna 16, fila 19
	call v_print		;5dc8   ; PRINT "0"

; ----------------------------------------------------------------------
; DATOS texto_5dcb: El texto, hasta el 0: "0"
;   0x5dcb..0x5dcd  (2 bytes)
DATA_texto_5dcb:
	defb 030h,000h	; 5dcb

; ======================================================================
; CODIGO 0x5dcd..0x5e00  (51 bytes)
; ======================================================================


	ld a,(0d9c3h)		;5dcd   ; granadas: las que quedan
	call v_print_byte		;5dd0   ; PRINT granadas
	ret			;5dd3   ; RETURN
pinta_granadas_1:
	ld a,013h		;5dd4
	ld e,a			;5dd6
	ld a,010h		;5dd7
	ld d,a			;5dd9
	ld (04102h),de		;5dda   ; LOCATE columna 16, fila 19
	ld a,(0d9c3h)		;5dde   ; granadas: las que quedan
	call v_print_byte		;5de1   ; PRINT granadas
	ret			;5de4   ; RETURN
pinta_vidas:
	ld hl,0d1bch		;5de5   ; color: el color con el que se pinta
	ex de,hl			;5de8
	ld a,081h		;5de9
	ld (de),a			;5deb   ; POKE 0xD1BC (color), 129
	ld hl,0d1b1h		;5dec   ; cerosDelante: 0, los numeros sin ceros delante; 1, con ellos
	ex de,hl			;5def
	ld a,000h		;5df0
	ld (de),a			;5df2   ; POKE 0xD1B1 (cerosDelante), 0
	ld a,013h		;5df3
	ld e,a			;5df5
	ld a,002h		;5df6
	ld d,a			;5df8
	ld (04102h),de		;5df9   ; LOCATE columna 2, fila 19
	call v_print		;5dfd   ; PRINT "00"

; ----------------------------------------------------------------------
; DATOS texto_5e00: El texto, hasta el 0: "00"
;   0x5e00..0x5e03  (3 bytes)
DATA_texto_5e00:
	defb 030h,030h,000h	; 5e00

; ======================================================================
; CODIGO 0x5e03..0x5e74  (113 bytes)
; ======================================================================


	ld a,(0d9bfh)		;5e03   ; vidas: las que quedan
	ld c,001h		;5e06
	sub c			;5e08
	call v_print_byte		;5e09   ; PRINT vidas - 1
	ret			;5e0c   ; RETURN

; ----------------------------------------------------------------------
; 224 caracteres del marcador (0x7A0E) y, detras, el atributo de cada uno, que se pasa a color del MSX con la tabla de 0xB09C
; ----------------------------------------------------------------------
pinta_marcador:
	ld hl,07a0eh		;5e0d
	ld (0da8bh),hl		;5e10   ; pMarcador = 0x7A0E
	ld a,00fh		;5e13
	ld e,a			;5e15
	ld a,000h		;5e16
	ld d,a			;5e18
	ld (04102h),de		;5e19   ; LOCATE columna 0, fila 15
	ld a,000h		;5e1d
	ld (0d09eh),a		;5e1f   ; pChoque = 0
	ld a,0dfh		;5e22
	ld (0d0d2h),a		;5e24   ; finD = 223
pinta_marcador_uno:
	ld hl,(0da8bh)		;5e27   ; pMarcador: por donde va el marcador
	ld bc,000e0h		;5e2a
	add hl,bc			;5e2d
	ld l,(hl)			;5e2e
	ld h,000h		;5e2f
	ld (0d0b2h),hl		;5e31   ; N = PEEK(pMarcador + 224)
	ld hl,0d1bch		;5e34   ; color: el color con el que se pinta
	ex de,hl			;5e37
	ld hl,0b09ch		;5e38
	ld bc,(0d0b2h)		;5e3b   ; N: la variable N
	add hl,bc			;5e3f
	ld a,(hl)			;5e40
	ld (de),a			;5e41   ; POKE 0xD1BC (color), PEEK(0xB09C + N)
	ld hl,(0da8bh)		;5e42   ; pMarcador: por donde va el marcador
	ld a,(hl)			;5e45
	rst 18h			;5e46   ; PRINT CHR$(PEEK(pMarcador))
	ld hl,(0da8bh)		;5e47   ; pMarcador: por donde va el marcador
	ld bc,00001h		;5e4a
	add hl,bc			;5e4d
	ld (0da8bh),hl		;5e4e   ; pMarcador = pMarcador + 1
	ld hl,0d09eh		;5e51   ; pChoque: la ficha de lo que ha tocado
	inc (hl)			;5e54   ; pChoque = pChoque + 1
	ld a,(0d0d2h)		;5e55   ; finD: hasta donde llega el FOR de D
	cp (hl)			;5e58
	jp nc,pinta_marcador_uno		;5e59   ; IF finD >= pChoque GOTO pinta_marcador_uno
	ret			;5e5c   ; RETURN

; ----------------------------------------------------------------------
; ===== EL FINAL ===== Al caer el ultimo enemigo sale GAME  OVER y, con una tecla, el menu. No hay mas
; ----------------------------------------------------------------------
game_over:
	call borra_pantalla		;5e5d   ; GOSUB borra_pantalla
	ld hl,0d1bch		;5e60   ; color: el color con el que se pinta
	ex de,hl			;5e63
	ld a,041h		;5e64
	ld (de),a			;5e66   ; POKE 0xD1BC (color), 65
	ld a,00ah		;5e67
	ld e,a			;5e69
	ld a,00bh		;5e6a
	ld d,a			;5e6c
	ld (04102h),de		;5e6d   ; LOCATE columna 11, fila 10
	call v_print		;5e71   ; PRINT "GAME  OVER"

; ----------------------------------------------------------------------
; DATOS texto_5e74: El texto, hasta el 0: "GAME  OVER"
;   0x5e74..0x5e7f  (11 bytes)
DATA_texto_5e74:
	defb 047h,041h,04dh,045h,020h,020h,04fh,056h,045h,052h,000h	; 5e74  GAME  OVER.

; ======================================================================
; CODIGO 0x5e7f..0x648e  (1551 bytes)
; ======================================================================


	ld a,000h		;5e7f
	call v_pausa		;5e81   ; PAUSE 0
	jp al_menu		;5e84   ; GOTO al_menu

; ----------------------------------------------------------------------
; Los enemigos de la pantalla que se deja se guardan. Si se vuelve a ella nada mas salir, siguen donde estaban
; ----------------------------------------------------------------------
cambia_enemigos:
	ld a,(0d9e1h)		;5e87   ; pantallaPenultima: la de hace dos
	ld e,a			;5e8a
	ld a,(0d9bdh)		;5e8b   ; pantalla: el numero de pantalla
	cp e			;5e8e
	jp nz,cambia_enemigos_limpia		;5e8f   ; IF pantalla <> pantallaPenultima GOTO cambia_enemigos_limpia
	ld hl,0adadh		;5e92   ; enemigos: cuatro fichas de doce bytes
	ld (0d0b2h),hl		;5e95   ; N = &enemigos
	ld hl,0adadh		;5e98   ; enemigos: cuatro fichas de doce bytes
	ld bc,0002fh		;5e9b
	add hl,bc			;5e9e
	inc hl			;5e9f
	ld (0d0e6h),hl		;5ea0   ; finN = &finEnemigos
cambia_enemigos_uno:
	ld hl,(0d0b2h)		;5ea3   ; escribe una palabra, no un byte: pisa tambien la X, que se vuelve a poner despues
	ld l,(hl)			;5ea6
	ld h,000h		;5ea7
	ld (0d098h),hl		;5ea9   ; pY = PEEK(N)
	ld hl,(0d0b2h)		;5eac   ; N: la variable N
	ex de,hl			;5eaf
	ld hl,(0d0b2h)		;5eb0   ; N: la variable N
	ld bc,00032h		;5eb3
	xor a			;5eb6
	sbc hl,bc		;5eb7
	ld a,(hl)			;5eb9
	ld (de),a			;5eba   ; POKE N, PEEK(N - 50)
	ld hl,(0d0b2h)		;5ebb   ; N: la variable N
	ld bc,00032h		;5ebe
	xor a			;5ec1
	sbc hl,bc		;5ec2
	ex de,hl			;5ec4
	ld a,(0d098h)		;5ec5   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ld (de),a			;5ec8   ; POKE N - 50, pY
	ld hl,(0d0b2h)		;5ec9   ; N: la variable N
	inc hl			;5ecc
	ld (0d0b2h),hl		;5ecd   ; N = N + 1
	ld de,(0d0e6h)		;5ed0   ; finN: el de N
	xor a			;5ed4
	sbc hl,de		;5ed5
	jp c,cambia_enemigos_uno		;5ed7   ; IF N < finN GOTO cambia_enemigos_uno
	ret			;5eda   ; RETURN
cambia_enemigos_limpia:
	ld hl,0ad7bh		;5edb   ; enemigosDeAntes: los enemigos de la pantalla que se deja
	ex de,hl			;5ede
	ld hl,0adadh		;5edf   ; enemigos: cuatro fichas de doce bytes
	ld bc,00032h		;5ee2
	ldir		;5ee5   ; MUEVE 50 bytes de &enemigos a &enemigosDeAntes
	ld hl,0adadh		;5ee7   ; enemigos: cuatro fichas de doce bytes
	ld bc,00032h		;5eea
	call v_llena		;5eed   ; FILL desde &enemigos, 50 bytes
	ld a,001h		;5ef0
	ld (0da4fh),a		;5ef2   ; alEntrar = 1
	call saca_enemigos		;5ef5   ; GOSUB saca_enemigos
	ld a,000h		;5ef8
	ld (0da4fh),a		;5efa   ; alEntrar = 0
	ret			;5efd   ; RETURN

; ----------------------------------------------------------------------
; Borra una linea de la barra por cada golpe: 32 lineas en total. En la ultima, muere
; ----------------------------------------------------------------------
baja_energia:
	ld hl,(0da27h)		;5efe   ; pBarra: por donde va la barra de energia
	ld a,(hl)			;5f01
	inc hl			;5f02
	ld h,(hl)			;5f03
	ld l,a			;5f04
	ld (0d09ah),hl		;5f05   ; pDibujo = DEEK(pBarra)
	ld hl,00000h		;5f08
	ld (0d098h),hl		;5f0b   ; pY = 0
	call vpoke		;5f0e   ; GOSUB vpoke   (a=PEEK(pBarra), hl=0)
	ld hl,(0da27h)		;5f11   ; pBarra: por donde va la barra de energia
	ld bc,00002h		;5f14
	add hl,bc			;5f17
	ld (0da27h),hl		;5f18   ; pBarra = pBarra + 2
	ld a,(0d9ffh)		;5f1b   ; golpes: los rombos de energia por quitar
	ld c,001h		;5f1e
	sub c			;5f20
	ld (0d9ffh),a		;5f21   ; golpes = golpes - 1
	ld hl,(0da27h)		;5f24   ; pBarra: por donde va la barra de energia
	ex de,hl			;5f27
	ld hl,0b11ch		;5f28
	ld bc,00040h		;5f2b
	add hl,bc			;5f2e
	xor a			;5f2f
	sbc hl,de		;5f30
	jp nz,baja_energia_1		;5f32   ; IF pBarra <> 0xB15C GOTO baja_energia_1
	call muere		;5f35   ; GOSUB muere
baja_energia_1:
	ret			;5f38   ; RETURN
muere:
	ld a,001h		;5f39
	ld (0d9c7h),a		;5f3b   ; muriendo = 1
	ld a,(0d9bfh)		;5f3e   ; vidas: las que quedan
	ld c,001h		;5f41
	sub c			;5f43
	ld (0d9bfh),a		;5f44   ; vidas = vidas - 1
	ld hl,00001h		;5f47
	ld (0d098h),hl		;5f4a   ; pY = 1
	ld hl,0718fh		;5f4d
	ld (0d09ah),hl		;5f50   ; pDibujo = 0x718F
	ld a,006h		;5f53
	ld (0da21h),a		;5f55   ; ritmo = 6
	call suena_a_ritmo		;5f58   ; GOSUB suena_a_ritmo
	ret			;5f5b   ; RETURN
cae_al_foso:
	ld a,(0d9c5h)		;5f5c   ; traje: lleva el que deja bajar al agua
	or a			;5f5f
	jp nz,cae_al_agua		;5f60   ; IF traje <> 0 GOTO cae_al_agua
	jp muere		;5f63   ; GOTO muere; sin el traje, muere
cae_al_agua:
	ld a,(0d0c8h)		;5f66   ; Y: la Y del protagonista
	ld c,002h		;5f69
	add a,c			;5f6b
	ld (0d0c8h),a		;5f6c   ; Y = Y + 2
	ld a,(0d0c8h)		;5f6f   ; mientras se hunde, dos rombos por vuelta
	ld e,a			;5f72
	ld a,06eh		;5f73
	cp e			;5f75
	jp nc,golpe_doble		;5f76   ; IF Y <= 110 GOTO golpe_doble
	ld a,015h		;5f79   ; y de la linea 110 para abajo, a la pantalla 21, arriba a la izquierda; se queda sin lo que lleva alrededor
	ld (0d9bdh),a		;5f7b   ; pantalla = 21
	ld a,008h		;5f7e
	ld (0d0c8h),a		;5f80   ; Y = 8
	ld a,00ah		;5f83
	ld (0d0c6h),a		;5f85   ; X = 10
	ld a,000h		;5f88
	ld (0d9cbh),a		;5f8a   ; escudo = 0
	jp entra_en_pantalla		;5f8d   ; GOTO entra_en_pantalla
golpe_doble:
	ld a,(0d9ffh)		;5f90   ; golpes: los rombos de energia por quitar
	ld c,001h		;5f93
	add a,c			;5f95
	ld (0d9ffh),a		;5f96   ; golpes = golpes + 1
golpe:
	ld a,(0d9ffh)		;5f99   ; golpes: los rombos de energia por quitar
	ld c,001h		;5f9c
	add a,c			;5f9e
	ld (0d9ffh),a		;5f9f   ; golpes = golpes + 1
	ret			;5fa2   ; RETURN
muriendose:
	ld a,003h		;5fa3
	ld (0da1dh),a		;5fa5   ; claseExplosion = 3
	ld a,(0d9c7h)		;5fa8   ; muriendo: cuadros desde que ha muerto; 0, vivo
	ld c,001h		;5fab
	add a,c			;5fad
	ld (0d9c7h),a		;5fae   ; muriendo = muriendo + 1
	ld a,(0d9c7h)		;5fb1   ; muriendo: cuadros desde que ha muerto; 0, vivo
	ld e,a			;5fb4
	ld a,01eh		;5fb5
	cp e			;5fb7
	jp nz,muriendose_1		;5fb8   ; IF muriendo <> 30 GOTO muriendose_1
	jp nueva_vida		;5fbb   ; GOTO nueva_vida
muriendose_1:
	ld a,00fh		;5fbe
	ld (0da41h),a		;5fc0   ; repartoY = 15
	ld a,028h		;5fc3
	ld (0da43h),a		;5fc5   ; repartoX = 40
	ld a,(0d9c7h)		;5fc8   ; muriendo: cuadros desde que ha muerto; 0, vivo
	ld c,003h		;5fcb
	call v_divide_byte		;5fcd
	ld (0da1fh),a		;5fd0   ; cuantasExplosiones = muriendo / 3
	ld hl,0d098h		;5fd3   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;5fd6
	ld a,(0d0c8h)		;5fd7   ; Y: la Y del protagonista
	ld (de),a			;5fda   ; POKE 0xD098 (pY), Y
	inc de			;5fdb
	ld a,(0d0c6h)		;5fdc   ; X: la X del protagonista
	ld (de),a			;5fdf   ; POKE 0xD099 (pX), X
	call explosiones_repartidas		;5fe0   ; GOSUB explosiones_repartidas
	jp mira_salto		;5fe3   ; GOTO mira_salto
borra_pantalla:
	ld hl,0d1bch		;5fe6   ; color: el color con el que se pinta
	ex de,hl			;5fe9
	ld a,0e1h		;5fea
	ld (de),a			;5fec   ; POKE 0xD1BC (color), 225
	call v_cls		;5fed   ; GOSUB v_cls   (a=225)
	ret			;5ff0   ; RETURN

; ----------------------------------------------------------------------
; ===== EL ULTIMO ENEMIGO ===== Va de derecha a izquierda, baja a buscarte y dispara apuntando. A los treinta golpes se queda sin alas, a los
; sesenta sin cuerpo (queda la cabeza con un fuego debajo) y a los cien se acaba el juego
; ----------------------------------------------------------------------
mueve_jefe:
	ld hl,0d1bch		;5ff1   ; color: el color con el que se pinta
	ex de,hl			;5ff4
	ld a,007h		;5ff5
	ld (de),a			;5ff7   ; POKE 0xD1BC (color), 7
	ld a,003h		;5ff8
	ld (0da1dh),a		;5ffa   ; claseExplosion = 3
	ld a,(0da55h)		;5ffd   ; jefeY: la Y del ultimo enemigo
	ld c,001h		;6000
	add a,c			;6002
	ld (0da55h),a		;6003   ; jefeY = jefeY + 1
	ld a,000h		;6006
	ld hl,0da59h		;6008   ; jefeTiembla: 1 o -1: sube y baja una linea
	ld c,(hl)			;600b
	sub c			;600c
	ld (0da59h),a		;600d   ; jefeTiembla = 0 - jefeTiembla
	ld a,(0da59h)		;6010   ; jefeTiembla: 1 o -1: sube y baja una linea
	ld e,a			;6013
	ld a,001h		;6014
	cp e			;6016
	jp nz,jefe_pinta		;6017   ; IF jefeTiembla <> 1 GOTO jefe_pinta
	ld a,(0da55h)		;601a   ; jefeY: la Y del ultimo enemigo
	ld c,002h		;601d
	sub c			;601f
	ld (0da55h),a		;6020   ; jefeY = jefeY - 2
jefe_pinta:
	ld a,(0da61h)		;6023   ; alasJefe: el dibujo de lo que lleva a los lados; 0, ya no las tiene
	or a			;6026
	jp z,jefe_pinta_bajo		;6027   ; IF alasJefe = 0 GOTO jefe_pinta_bajo
	call pinta_alas		;602a   ; GOSUB pinta_alas
jefe_pinta_bajo:
	ld a,(0da63h)		;602d   ; bajoJefe: el dibujo de la parte de abajo; 0, ya no la tiene
	or a			;6030
	jp z,jefe_pinta_cuerpo		;6031   ; IF bajoJefe = 0 GOTO jefe_pinta_cuerpo
	call pinta_cuerpo		;6034   ; GOSUB pinta_cuerpo
jefe_pinta_cuerpo:
	call mueve_tiros		;6037   ; GOSUB mueve_tiros; sus tiros
	ld a,(0da8dh)		;603a   ; abreBoca: cuadros que le quedan con la boca abierta
	or a			;603d
	jp z,jefe_pinta_cabeza		;603e   ; IF abreBoca = 0 GOTO jefe_pinta_cabeza
	ld a,043h		;6041   ; con la boca abierta mientras dispara
	ld (0da53h),a		;6043   ; cuerpoJefe = 67
	ld a,(0da8dh)		;6046   ; abreBoca: cuadros que le quedan con la boca abierta
	ld c,001h		;6049
	sub c			;604b
	ld (0da8dh),a		;604c   ; abreBoca = abreBoca - 1
jefe_pinta_cabeza:
	ld a,(0da53h)		;604f   ; cuerpoJefe: el dibujo del cuerpo
	or a			;6052
	jp z,jefe_fases		;6053   ; IF cuerpoJefe = 0 GOTO jefe_fases
	call pinta_cabeza		;6056   ; GOSUB pinta_cabeza
jefe_fases:
	ld a,(0da63h)		;6059   ; bajoJefe: el dibujo de la parte de abajo; 0, ya no la tiene
	or a			;605c
	jp nz,jefe_fase_alas		;605d   ; IF bajoJefe <> 0 GOTO jefe_fase_alas
	call pinta_fuego		;6060   ; GOSUB pinta_fuego
	jp jefe_fase_18		;6063   ; GOTO jefe_fase_18
jefe_fase_alas:
	ld a,(0da61h)		;6066   ; alasJefe: el dibujo de lo que lleva a los lados; 0, ya no las tiene
	or a			;6069
	jp nz,jefe_fase_0		;606a   ; IF alasJefe <> 0 GOTO jefe_fase_0
	call jefe_baja		;606d   ; GOSUB jefe_baja
	jp jefe_fase_5		;6070   ; GOTO jefe_fase_5
jefe_fase_0:
	ld a,(0da5fh)		;6073   ; faseJefe: que hace
	or a			;6076
	jp nz,jefe_fase_1		;6077   ; IF faseJefe <> 0 GOTO jefe_fase_1
	ld a,(0da57h)		;607a   ; jefeX: su X
	ld c,001h		;607d
	sub c			;607f
	ld (0da57h),a		;6080   ; jefeX = jefeX - 1
	ld a,(0da57h)		;6083   ; jefeX: su X
	ld e,a			;6086
	ld a,02ah		;6087
	cp e			;6089
	jp nz,jefe_fase_1		;608a   ; IF jefeX <> 42 GOTO jefe_fase_1
	ld a,001h		;608d
	ld (0da5fh),a		;608f   ; faseJefe = 1
jefe_fase_1:
	ld a,(0da5fh)		;6092   ; faseJefe: que hace
	ld e,a			;6095
	ld a,001h		;6096
	cp e			;6098
	jp nz,jefe_fase_2		;6099   ; IF faseJefe <> 1 GOTO jefe_fase_2
	ld a,(0da5dh)		;609c   ; esperaJefe: cuadros que lleva quieto
	ld c,001h		;609f
	add a,c			;60a1
	ld (0da5dh),a		;60a2   ; esperaJefe = esperaJefe + 1
	ld a,(0da5dh)		;60a5   ; esperaJefe: cuadros que lleva quieto
	ld e,a			;60a8
	ld a,01eh		;60a9
	cp e			;60ab
	jp nz,jefe_fase_2		;60ac   ; IF esperaJefe <> 30 GOTO jefe_fase_2
	ld a,002h		;60af
	ld (0da5fh),a		;60b1   ; faseJefe = 2
jefe_fase_2:
	ld a,(0da5fh)		;60b4   ; faseJefe: que hace
	ld e,a			;60b7
	ld a,002h		;60b8
	cp e			;60ba
	jp nz,jefe_fase_3		;60bb   ; IF faseJefe <> 2 GOTO jefe_fase_3
	call jefe_se_acerca		;60be   ; GOSUB jefe_se_acerca
jefe_fase_3:
	ld a,(0da5fh)		;60c1   ; faseJefe: que hace
	ld e,a			;60c4
	ld a,003h		;60c5
	cp e			;60c7
	jp nz,jefe_fase_4		;60c8   ; IF faseJefe <> 3 GOTO jefe_fase_4
	ld a,(0da57h)		;60cb   ; jefeX: su X
	ld c,002h		;60ce
	add a,c			;60d0
	ld (0da57h),a		;60d1   ; jefeX = jefeX + 2
	ld a,(0da57h)		;60d4   ; jefeX: su X
	ld e,a			;60d7
	ld a,028h		;60d8
	cp e			;60da
	jp nc,jefe_fase_4		;60db   ; IF jefeX <= 40 GOTO jefe_fase_4
	ld a,004h		;60de
	ld (0da5fh),a		;60e0   ; faseJefe = 4
jefe_fase_4:
	ld a,(0da5fh)		;60e3   ; faseJefe: que hace
	ld e,a			;60e6
	ld a,004h		;60e7
	cp e			;60e9
	jp nz,jefe_fase_5		;60ea   ; IF faseJefe <> 4 GOTO jefe_fase_5
	ld a,(0da55h)		;60ed   ; jefeY: la Y del ultimo enemigo
	ld c,002h		;60f0
	sub c			;60f2
	ld (0da55h),a		;60f3   ; jefeY = jefeY - 2
	ld a,(0da55h)		;60f6   ; arriba del todo: otra vez
	ld e,a			;60f9
	ld a,018h		;60fa
	cp e			;60fc
	jp c,jefe_fase_5		;60fd   ; IF jefeY > 24 GOTO jefe_fase_5
	ld a,002h		;6100
	ld (0da5fh),a		;6102   ; faseJefe = 2
	ld a,(0da8fh)		;6105   ; tras los treinta golpes, se le van las alas entre explosiones
	or a			;6108
	jp z,jefe_fase_5		;6109   ; IF sinAlas = 0 GOTO jefe_fase_5
	ld a,000h		;610c
	ld (0da61h),a		;610e   ; alasJefe = 0
	ld a,005h		;6111
	ld (0da5fh),a		;6113   ; faseJefe = 5
	ld a,00ah		;6116
	ld (0da91h),a		;6118   ; jefeRepartoY = 10
	ld a,014h		;611b
	ld (0da93h),a		;611d   ; jefeRepartoX = 20
	ld a,0f0h		;6120
	ld (0da95h),a		;6122   ; jefeBaja = 240
	ld a,001h		;6125
	ld (0da97h),a		;6127   ; revienta = 1
jefe_fase_5:
	ld a,(0da5fh)		;612a   ; faseJefe: que hace
	ld e,a			;612d
	ld a,005h		;612e
	cp e			;6130
	jp nz,jefe_fase_6		;6131   ; IF faseJefe <> 5 GOTO jefe_fase_6
	call jefe_se_acerca		;6134   ; GOSUB jefe_se_acerca
jefe_fase_6:
	ld a,(0da5fh)		;6137   ; faseJefe: que hace
	ld e,a			;613a
	ld a,005h		;613b
	cp e			;613d
	jp nc,jefe_fase_18		;613e   ; IF faseJefe <= 5 GOTO jefe_fase_18
	call jefe_salta		;6141   ; GOSUB jefe_salta
jefe_fase_18:
	ld a,(0da5fh)		;6144   ; faseJefe: que hace
	ld e,a			;6147
	ld a,012h		;6148
	cp e			;614a
	jp nz,jefe_fase_19		;614b   ; IF faseJefe <> 18 GOTO jefe_fase_19
	call jefe_a_tu_altura		;614e   ; GOSUB jefe_a_tu_altura
	call jefe_a_tu_lado		;6151   ; GOSUB jefe_a_tu_lado
	call jefe_cambia		;6154   ; GOSUB jefe_cambia
jefe_fase_19:
	ld a,(0da5fh)		;6157   ; faseJefe: que hace
	ld e,a			;615a
	ld a,013h		;615b
	cp e			;615d
	jp nz,jefe_fase_20		;615e   ; IF faseJefe <> 19 GOTO jefe_fase_20
	call jefe_se_va		;6161   ; GOSUB jefe_se_va
	call jefe_cambia		;6164   ; GOSUB jefe_cambia
jefe_fase_20:
	ld a,(0da5fh)		;6167   ; faseJefe: que hace
	ld e,a			;616a
	ld a,013h		;616b
	cp e			;616d
	jp nc,jefe_revienta		;616e   ; IF faseJefe <= 19 GOTO jefe_revienta
	call jefe_da_un_salto		;6171   ; GOSUB jefe_da_un_salto
jefe_revienta:
	ld a,(0da97h)		;6174   ; revienta: por donde van; 0, no hay
	or a			;6177
	jp z,jefe_dispara		;6178   ; IF revienta = 0 GOTO jefe_dispara
	ld hl,0d098h		;617b   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;617e
	ld a,(0da55h)		;617f   ; jefeY: la Y del ultimo enemigo
	ld hl,0da95h		;6182   ; jefeBaja: a que altura salen
	ld c,(hl)			;6185
	add a,c			;6186
	ld (de),a			;6187   ; POKE 0xD098 (pY), jefeY + jefeBaja
	inc de			;6188
	ld a,(0da57h)		;6189   ; jefeX: su X
	ld c,001h		;618c
	add a,c			;618e
	ld (de),a			;618f   ; POKE 0xD099 (pX), jefeX + 1
	ld a,(0da91h)		;6190   ; jefeRepartoY: el de sus explosiones
	ld (0da41h),a		;6193   ; repartoY = jefeRepartoY
	ld a,(0da93h)		;6196   ; jefeRepartoX: el de sus explosiones
	ld (0da43h),a		;6199   ; repartoX = jefeRepartoX
	ld a,008h		;619c
	ld (0da1fh),a		;619e   ; cuantasExplosiones = 8
	ld a,003h		;61a1
	ld (0da1dh),a		;61a3   ; claseExplosion = 3
	call explosiones_repartidas		;61a6   ; GOSUB explosiones_repartidas
	ld a,(0da97h)		;61a9   ; revienta: por donde van; 0, no hay
	ld c,001h		;61ac
	add a,c			;61ae
	ld (0da97h),a		;61af   ; revienta = revienta + 1
	ld a,(0da97h)		;61b2   ; revienta: por donde van; 0, no hay
	ld e,a			;61b5
	ld a,007h		;61b6
	cp e			;61b8
	jp nz,jefe_dispara		;61b9   ; IF revienta <> 7 GOTO jefe_dispara
	ld a,000h		;61bc   ; seis vueltas por tanda
	ld (0da97h),a		;61be   ; revienta = 0
	ld a,(0da99h)		;61c1   ; jefeMuerto: ha recibido cien golpes
	or a			;61c4
	jp z,jefe_dispara		;61c5   ; IF jefeMuerto = 0 GOTO jefe_dispara
	ld a,(0da9bh)		;61c8   ; vecesRevienta: las tandas de explosiones del final
	ld c,001h		;61cb
	add a,c			;61cd
	ld (0da9bh),a		;61ce   ; vecesRevienta = vecesRevienta + 1
	ld a,001h		;61d1
	ld (0da97h),a		;61d3   ; revienta = 1
	ld a,(0da9bh)		;61d6   ; y siete tandas al morir
	ld e,a			;61d9
	ld a,007h		;61da
	cp e			;61dc
	jp nz,jefe_dispara		;61dd   ; IF vecesRevienta <> 7 GOTO jefe_dispara
	ld hl,00002h		;61e0
	ld (0d098h),hl		;61e3   ; pY = 2
	ld hl,07081h		;61e6
	ld (0d09ah),hl		;61e9   ; pDibujo = 0x7081
	ld a,003h		;61ec
	ld (0da21h),a		;61ee   ; ritmo = 3
	call suena_a_ritmo		;61f1   ; GOSUB suena_a_ritmo
	jp game_over		;61f4   ; GOTO game_over
jefe_dispara:
	ld a,(0da99h)		;61f7   ; jefeMuerto: ha recibido cien golpes
	or a			;61fa
	jp nz,jefe_fin		;61fb   ; IF jefeMuerto <> 0 GOTO jefe_fin
	call un_byte_al_azar		;61fe   ; GOSUB un_byte_al_azar
	ld a,(0da33h)		;6201   ; azar: un byte al azar
	ld e,a			;6204
	ld a,028h		;6205
	cp e			;6207
	jp c,jefe_fin		;6208   ; IF azar > 40 GOTO jefe_fin
	ld a,043h		;620b
	ld (0da53h),a		;620d   ; cuerpoJefe = 67
	ld a,003h		;6210
	ld (0da8dh),a		;6212   ; abreBoca = 3
	ld a,(0da55h)		;6215   ; jefeY: la Y del ultimo enemigo
	ld c,00ah		;6218
	add a,c			;621a
	ld (0da9dh),a		;621b   ; tiroY = jefeY + 10
	ld a,(0da57h)		;621e   ; jefeX: su X
	ld (0da9fh),a		;6221   ; tiroX = jefeX
	call dispara_desde		;6224   ; GOSUB dispara_desde
jefe_fin:
	ret			;6227   ; RETURN
jefe_se_acerca:
	ld a,(0da57h)		;6228   ; jefeX: su X
	ld c,001h		;622b
	sub c			;622d
	ld (0da57h),a		;622e   ; jefeX = jefeX - 1
	ld a,(0da33h)		;6231   ; azar: un byte al azar
	ld c,023h		;6234
	call v_divide_byte		;6236
	ld hl,0d0c6h		;6239   ; X: la X del protagonista
	ld c,(hl)			;623c
	add a,c			;623d
	ld c,002h		;623e
	add a,c			;6240
	ld e,a			;6241
	ld a,(0da57h)		;6242   ; jefeX: su X
	cp e			;6245
	jp nc,jefe_se_acerca_1		;6246   ; IF jefeX >= azar / 35 + X + 2 GOTO jefe_se_acerca_1
	ld a,(0da5fh)		;6249   ; faseJefe: que hace
	ld c,001h		;624c
	add a,c			;624e
	ld (0da5fh),a		;624f   ; faseJefe = faseJefe + 1
jefe_se_acerca_1:
	ld a,(0da55h)		;6252   ; jefeY: la Y del ultimo enemigo
	ld e,a			;6255
	ld a,024h		;6256
	cp e			;6258
	jp c,jefe_se_acerca_1_1		;6259   ; IF jefeY > 36 GOTO jefe_se_acerca_1_1
	ld a,(0da55h)		;625c   ; jefeY: la Y del ultimo enemigo
	ld c,003h		;625f
	add a,c			;6261
	ld (0da55h),a		;6262   ; jefeY = jefeY + 3
jefe_se_acerca_1_1:
	ret			;6265   ; RETURN
jefe_baja:
	ld a,(0da55h)		;6266   ; jefeY: la Y del ultimo enemigo
	ld e,a			;6269
	ld a,026h		;626a
	cp e			;626c
	jp c,jefe_en_el_suelo		;626d   ; IF jefeY > 38 GOTO jefe_en_el_suelo
	ld a,(0da55h)		;6270   ; jefeY: la Y del ultimo enemigo
	ld c,002h		;6273
	add a,c			;6275
	ld (0da55h),a		;6276   ; jefeY = jefeY + 2
	ld a,003h		;6279
	ld (0da63h),a		;627b   ; bajoJefe = 3
	ret			;627e   ; RETURN
jefe_en_el_suelo:
	ld a,(0da5fh)		;627f   ; faseJefe: que hace
	ld e,a			;6282
	ld a,004h		;6283
	cp e			;6285
	jp c,jefe_en_el_suelo_1		;6286   ; IF faseJefe > 4 GOTO jefe_en_el_suelo_1
	ld a,005h		;6289
	ld (0da5fh),a		;628b   ; faseJefe = 5
jefe_en_el_suelo_1:
	ret			;628e   ; RETURN
jefe_salta:
	ld hl,07c5ah		;628f   ; la curva de 0x7C5A
	ld bc,(0da5fh)		;6292   ; faseJefe: que hace
	add hl,bc			;6296
	ld bc,00006h		;6297
	xor a			;629a
	sbc hl,bc		;629b
	ld a,(hl)			;629d
	ld hl,0da55h		;629e   ; jefeY: la Y del ultimo enemigo
	ld c,(hl)			;62a1
	add a,c			;62a2
	ld c,004h		;62a3
	sub c			;62a5
	ld (0da55h),a		;62a6   ; jefeY = PEEK(0x7C5A + faseJefe - 6) + jefeY - 4
	ld a,(0da57h)		;62a9   ; jefeX: su X
	ld c,003h		;62ac
	add a,c			;62ae
	ld (0da57h),a		;62af   ; jefeX = jefeX + 3
	ld a,002h		;62b2
	ld (0da63h),a		;62b4   ; bajoJefe = 2
	ld a,(0da5fh)		;62b7   ; faseJefe: que hace
	ld c,001h		;62ba
	add a,c			;62bc
	ld (0da5fh),a		;62bd   ; faseJefe = faseJefe + 1
	ld a,(0da5fh)		;62c0   ; faseJefe: que hace
	ld e,a			;62c3
	ld a,010h		;62c4
	cp e			;62c6
	jp nz,jefe_salta_1		;62c7   ; IF faseJefe <> 16 GOTO jefe_salta_1
	ld a,028h		;62ca
	ld (0da55h),a		;62cc   ; jefeY = 40
	ld a,005h		;62cf
	ld (0da5fh),a		;62d1   ; faseJefe = 5
jefe_salta_1:
	ret			;62d4   ; RETURN
jefe_a_tu_altura:
	ld a,(0da55h)		;62d5   ; jefeY: la Y del ultimo enemigo
	ld e,a			;62d8
	ld a,(0d0c8h)		;62d9   ; Y: la Y del protagonista
	cp e			;62dc
	jp c,jefe_a_tu_altura_1		;62dd   ; IF Y < jefeY GOTO jefe_a_tu_altura_1
	ld a,(0da55h)		;62e0   ; jefeY: la Y del ultimo enemigo
	ld c,003h		;62e3
	add a,c			;62e5
	ld (0da55h),a		;62e6   ; jefeY = jefeY + 3
	ret			;62e9   ; RETURN
jefe_a_tu_altura_1:
	ld a,(0d0c8h)		;62ea   ; Y: la Y del protagonista
	ld c,002h		;62ed
	add a,c			;62ef
	ld (0da55h),a		;62f0   ; jefeY = Y + 2
	ret			;62f3   ; RETURN
jefe_a_tu_lado:
	ld a,(0da57h)		;62f4   ; jefeX: su X
	ld e,a			;62f7
	ld a,(0d0c6h)		;62f8   ; X: la X del protagonista
	ld c,00ah		;62fb
	add a,c			;62fd
	cp e			;62fe
	jp nc,jefe_a_tu_lado_1		;62ff   ; IF X + 10 >= jefeX GOTO jefe_a_tu_lado_1
	ld a,(0da57h)		;6302   ; jefeX: su X
	ld c,002h		;6305
	sub c			;6307
	ld (0da57h),a		;6308   ; jefeX = jefeX - 2
	ret			;630b   ; RETURN
jefe_a_tu_lado_1:
	ld a,(0d0c6h)		;630c   ; X: la X del protagonista
	ld c,00ah		;630f
	add a,c			;6311
	ld (0da57h),a		;6312   ; jefeX = X + 10
	ret			;6315   ; RETURN
jefe_se_va:
	ld a,(0da57h)		;6316   ; jefeX: su X
	ld e,a			;6319
	ld a,032h		;631a
	cp e			;631c
	jp nc,jefe_se_va_1		;631d   ; IF jefeX <= 50 GOTO jefe_se_va_1
	ret			;6320   ; RETURN
jefe_se_va_1:
	ld a,(0da57h)		;6321   ; jefeX: su X
	ld c,002h		;6324
	add a,c			;6326
	ld (0da57h),a		;6327   ; jefeX = jefeX + 2
	ld a,(0da55h)		;632a   ; jefeY: la Y del ultimo enemigo
	ld c,002h		;632d
	sub c			;632f
	ld (0da55h),a		;6330   ; jefeY = jefeY - 2
	ret			;6333   ; RETURN
jefe_cambia:
	call un_byte_al_azar		;6334   ; GOSUB un_byte_al_azar
	ld a,(0da33h)		;6337   ; azar: un byte al azar
	ld e,a			;633a
	ld a,014h		;633b
	cp e			;633d
	jp c,jefe_cambia_1		;633e   ; IF azar > 20 GOTO jefe_cambia_1
	call un_byte_al_azar		;6341   ; GOSUB un_byte_al_azar
	ld a,(0da33h)		;6344   ; azar: un byte al azar
	ld c,056h		;6347
	call v_divide_byte		;6349
	ld c,012h		;634c
	add a,c			;634e
	ld (0da5fh),a		;634f   ; faseJefe = azar / 86 + 18
jefe_cambia_1:
	ret			;6352   ; RETURN
jefe_da_un_salto:
	ld hl,07c5ah		;6353
	ld bc,(0da5fh)		;6356   ; faseJefe: que hace
	add hl,bc			;635a
	ld bc,00014h		;635b
	xor a			;635e
	sbc hl,bc		;635f
	ld a,(hl)			;6361
	ld hl,0da55h		;6362   ; jefeY: la Y del ultimo enemigo
	ld c,(hl)			;6365
	add a,c			;6366
	ld (0da55h),a		;6367   ; jefeY = PEEK(0x7C5A + faseJefe - 20) + jefeY
	ld a,(0da57h)		;636a   ; jefeX: su X
	ld c,001h		;636d
	add a,c			;636f
	ld (0da57h),a		;6370   ; jefeX = jefeX + 1
	ld a,(0da5fh)		;6373   ; faseJefe: que hace
	ld c,001h		;6376
	add a,c			;6378
	ld (0da5fh),a		;6379   ; faseJefe = faseJefe + 1
	ld a,(0da5fh)		;637c   ; faseJefe: que hace
	ld e,a			;637f
	ld a,01fh		;6380
	cp e			;6382
	jp nz,jefe_da_un_salto_1		;6383   ; IF faseJefe <> 31 GOTO jefe_da_un_salto_1
	ld a,012h		;6386
	ld (0da5fh),a		;6388   ; faseJefe = 18
jefe_da_un_salto_1:
	ret			;638b   ; RETURN
jefe_tocado:
	ld a,(0daa1h)		;638c   ; golpesJefe: los que lleva
	ld c,001h		;638f
	add a,c			;6391
	ld (0daa1h),a		;6392   ; golpesJefe = golpesJefe + 1
	ld a,(0daa1h)		;6395   ; golpesJefe: los que lleva
	ld e,a			;6398
	ld a,01eh		;6399
	cp e			;639b
	jp nz,jefe_tocado_60		;639c   ; IF golpesJefe <> 30 GOTO jefe_tocado_60
	ld a,001h		;639f   ; treinta: pierde las alas
	ld (0da8fh),a		;63a1   ; sinAlas = 1
jefe_tocado_60:
	ld a,(0daa1h)		;63a4   ; golpesJefe: los que lleva
	ld e,a			;63a7
	ld a,03ch		;63a8
	cp e			;63aa
	jp nz,jefe_tocado_100		;63ab   ; IF golpesJefe <> 60 GOTO jefe_tocado_100
	ld a,000h		;63ae   ; sesenta: pierde el cuerpo
	ld (0da63h),a		;63b0   ; bajoJefe = 0
	ld a,012h		;63b3
	ld (0da5fh),a		;63b5   ; faseJefe = 18
	ld a,003h		;63b8
	ld (0da91h),a		;63ba   ; jefeRepartoY = 3
	ld a,023h		;63bd
	ld (0da93h),a		;63bf   ; jefeRepartoX = 35
	ld a,008h		;63c2
	ld (0da95h),a		;63c4   ; jefeBaja = 8
	ld a,001h		;63c7
	ld (0da97h),a		;63c9   ; revienta = 1
jefe_tocado_100:
	ld a,(0daa1h)		;63cc   ; golpesJefe: los que lleva
	ld e,a			;63cf
	ld a,064h		;63d0
	cp e			;63d2
	jp nz,jefe_tocado_puntos		;63d3   ; IF golpesJefe <> 100 GOTO jefe_tocado_puntos
	ld a,001h		;63d6   ; cien: se acabo
	ld (0da99h),a		;63d8   ; jefeMuerto = 1
	ld a,014h		;63db
	ld (0da91h),a		;63dd   ; jefeRepartoY = 20
	ld a,028h		;63e0
	ld (0da93h),a		;63e2   ; jefeRepartoX = 40
	ld a,000h		;63e5
	ld (0da95h),a		;63e7   ; jefeBaja = 0
	ld a,001h		;63ea
	ld (0da97h),a		;63ec   ; revienta = 1
jefe_tocado_puntos:
	ld hl,(0daa3h)		;63ef   ; cien puntos por golpe, pero en una variable que no se escribe en ningun sitio: el marcador no los suma
	ld bc,00064h		;63f2
	add hl,bc			;63f5
	ld (0daa3h),hl		;63f6   ; puntosPerdidos = puntosPerdidos + 100
	ret			;63f9   ; RETURN
pinta_cabeza:
	ld hl,0d098h		;63fa   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;63fd
	ld a,(0da55h)		;63fe   ; jefeY: la Y del ultimo enemigo
	ld c,001h		;6401
	add a,c			;6403
	ld (de),a			;6404   ; POKE 0xD098 (pY), jefeY + 1
	inc de			;6405
	ld a,(0da57h)		;6406   ; jefeX: su X
	ld (de),a			;6409   ; POKE 0xD099 (pX), jefeX
	ld hl,(0da53h)		;640a   ; 1, la boca cerrada (0xA17D); 67, abierta (0xA1BF)
	ld bc,(0da01h)		;640d   ; pJefe: los dibujos del ultimo enemigo; 0, no esta
	add hl,bc			;6411
	ld bc,00487h		;6412
	add hl,bc			;6415
	ld (0d09ah),hl		;6416   ; pDibujo = cuerpoJefe + pJefe + 1159
	call pinta		;6419   ; GOSUB pinta
	ld a,(0da63h)		;641c   ; bajoJefe: el dibujo de la parte de abajo; 0, ya no la tiene
	or a			;641f
	jp nz,pinta_cabeza_1		;6420   ; IF bajoJefe <> 0 GOTO pinta_cabeza_1
	ld hl,0adadh		;6423   ; y la caja con la que se choca
	ex de,hl			;6426
	ld a,008h		;6427
	ld (de),a			;6429   ; POKE 0xADAD (enemigos), 8
	inc de			;642a
	ld a,(0da55h)		;642b   ; jefeY: la Y del ultimo enemigo
	ld (de),a			;642e   ; POKE 0xADAE, jefeY
	inc de			;642f
	ld a,(0da57h)		;6430   ; jefeX: su X
	ld (de),a			;6433   ; POKE 0xADAF, jefeX
	inc de			;6434
	ld a,010h		;6435
	ld (de),a			;6437   ; POKE 0xADB0, 16
	inc de			;6438
	ld a,005h		;6439
	ld (de),a			;643b   ; POKE 0xADB1, 5
pinta_cabeza_1:
	ld a,001h		;643c
	ld (0da53h),a		;643e   ; cuerpoJefe = 1
	ret			;6441   ; RETURN
pinta_fuego:
	ld hl,0d1bch		;6442   ; color: el color con el que se pinta
	ex de,hl			;6445
	ld a,006h		;6446
	ld (de),a			;6448   ; POKE 0xD1BC (color), 6
	ld hl,0d098h		;6449   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;644c
	ld a,(0da55h)		;644d   ; jefeY: la Y del ultimo enemigo
	ld c,012h		;6450
	add a,c			;6452
	ld (de),a			;6453   ; POKE 0xD098 (pY), jefeY + 18
	inc de			;6454
	ld a,(0da57h)		;6455   ; jefeX: su X
	ld c,002h		;6458
	add a,c			;645a
	ld (de),a			;645b   ; POKE 0xD099 (pX), jefeX + 2
	ld hl,00022h		;645c
	ld bc,(0daa5h)		;645f   ; pasoCola: el paso de lo que cuelga cuando no hay parte de abajo
	call v_multiplica		;6463
	ld bc,(0da01h)		;6466   ; pJefe: los dibujos del ultimo enemigo; 0, no esta
	add hl,bc			;646a
	ld bc,0052ch		;646b
	add hl,bc			;646e
	ld (0d09ah),hl		;646f   ; pDibujo = 34 * pasoCola + pJefe + 1324
	call pinta		;6472   ; GOSUB pinta
	ld a,(0daa5h)		;6475   ; pasoCola: el paso de lo que cuelga cuando no hay parte de abajo
	ld c,001h		;6478
	add a,c			;647a
	ld (0daa5h),a		;647b   ; pasoCola = pasoCola + 1
	ld a,(0daa5h)		;647e   ; pasoCola: el paso de lo que cuelga cuando no hay parte de abajo
	ld e,a			;6481
	ld a,002h		;6482
	cp e			;6484
	jp nz,pinta_fuego_1		;6485   ; IF pasoCola <> 2 GOTO pinta_fuego_1
	ld a,000h		;6488
	ld (0daa5h),a		;648a   ; pasoCola = 0
pinta_fuego_1:
	ret			;648d   ; RETURN

; ----------------------------------------------------------------------
; DATOS ret_648e: Un ret de mas que deja el compilador
;   0x648e..0x648f  (1 bytes)
DATA_ret_648e:
	defb 0c9h	; 648e

; ======================================================================
; CODIGO 0x648f..0x6eee  (2655 bytes)
; ======================================================================


pinta_cuerpo:
	ld a,(0da61h)		;648f   ; alasJefe: el dibujo de lo que lleva a los lados; 0, ya no las tiene
	or a			;6492
	jp z,pinta_cuerpo_1		;6493   ; IF alasJefe = 0 GOTO pinta_cuerpo_1
	ld a,002h		;6496
	ld (0da63h),a		;6498   ; bajoJefe = 2
pinta_cuerpo_1:
	ld hl,0d098h		;649b   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;649e
	ld a,(0da55h)		;649f   ; jefeY: la Y del ultimo enemigo
	ld c,00fh		;64a2
	add a,c			;64a4
	ld (de),a			;64a5   ; POKE 0xD098 (pY), jefeY + 15
	inc de			;64a6
	ld a,(0da57h)		;64a7   ; jefeX: su X
	ld (de),a			;64aa   ; POKE 0xD099 (pX), jefeX
	ld hl,(0da63h)		;64ab   ; tres dibujos de 386 bytes
	ld bc,00182h		;64ae
	call v_multiplica		;64b1
	ld bc,(0da01h)		;64b4   ; pJefe: los dibujos del ultimo enemigo; 0, no esta
	add hl,bc			;64b8
	ld bc,003eeh		;64b9
	add hl,bc			;64bc
	ld (0d09ah),hl		;64bd   ; pDibujo = bajoJefe * 386 + pJefe + 1006
	call pinta		;64c0   ; GOSUB pinta
	ld a,(0daa7h)		;64c3   ; pasoBajo: su paso
	ld c,001h		;64c6
	add a,c			;64c8
	ld (0daa7h),a		;64c9   ; pasoBajo = pasoBajo + 1
	ld a,(0daa7h)		;64cc   ; pasoBajo: su paso
	ld e,a			;64cf
	ld a,002h		;64d0
	cp e			;64d2
	jp nz,pinta_cuerpo_2		;64d3   ; IF pasoBajo <> 2 GOTO pinta_cuerpo_2
	ld a,000h		;64d6
	ld (0daa7h),a		;64d8   ; pasoBajo = 0
	ld a,(0da63h)		;64db   ; bajoJefe: el dibujo de la parte de abajo; 0, ya no la tiene
	ld c,001h		;64de
	add a,c			;64e0
	ld (0da63h),a		;64e1   ; bajoJefe = bajoJefe + 1
	ld a,(0da63h)		;64e4   ; bajoJefe: el dibujo de la parte de abajo; 0, ya no la tiene
	ld e,a			;64e7
	ld a,004h		;64e8
	cp e			;64ea
	jp nz,pinta_cuerpo_2		;64eb   ; IF bajoJefe <> 4 GOTO pinta_cuerpo_2
	ld a,001h		;64ee
	ld (0da63h),a		;64f0   ; bajoJefe = 1
pinta_cuerpo_2:
	ld hl,0adadh		;64f3   ; enemigos: cuatro fichas de doce bytes
	ex de,hl			;64f6
	ld a,008h		;64f7
	ld (de),a			;64f9   ; POKE 0xADAD (enemigos), 8
	inc de			;64fa
	ld a,(0da55h)		;64fb   ; jefeY: la Y del ultimo enemigo
	ld (de),a			;64fe   ; POKE 0xADAE, jefeY
	inc de			;64ff
	ld a,(0da57h)		;6500   ; jefeX: su X
	ld (de),a			;6503   ; POKE 0xADAF, jefeX
	inc de			;6504
	ld a,03fh		;6505
	ld (de),a			;6507   ; POKE 0xADB0, 63
	inc de			;6508
	ld a,008h		;6509
	ld (de),a			;650b   ; POKE 0xADB1, 8
	ret			;650c   ; RETURN
pinta_alas:
	ld hl,0d098h		;650d   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;6510
	ld a,(0da55h)		;6511   ; jefeY: la Y del ultimo enemigo
	ld c,00bh		;6514
	sub c			;6516
	ld (de),a			;6517   ; POKE 0xD098 (pY), jefeY - 11
	inc de			;6518
	ld a,(0da57h)		;6519   ; jefeX: su X
	ld c,004h		;651c
	sub c			;651e
	ld (de),a			;651f   ; POKE 0xD099 (pX), jefeX - 4
	ld hl,(0da61h)		;6520   ; el ala de detras, 194 bytes
	ld bc,000c2h		;6523
	call v_multiplica		;6526
	ld bc,(0da01h)		;6529   ; pJefe: los dibujos del ultimo enemigo; 0, no esta
	add hl,bc			;652d
	ld bc,000c2h		;652e
	xor a			;6531
	sbc hl,bc		;6532
	ld (0d09ah),hl		;6534   ; pDibujo = alasJefe * 194 + pJefe - 194
	call pinta		;6537   ; GOSUB pinta
	ld hl,0d098h		;653a   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;653d
	ld a,(0da55h)		;653e   ; jefeY: la Y del ultimo enemigo
	ld c,00dh		;6541
	sub c			;6543
	ld (de),a			;6544   ; POKE 0xD098 (pY), jefeY - 13
	inc de			;6545
	ld a,(0da57h)		;6546   ; jefeX: su X
	ld c,004h		;6549
	add a,c			;654b
	ld (de),a			;654c   ; POKE 0xD099 (pX), jefeX + 4
	ld hl,001c2h		;654d   ; y la de delante: 450 en el primer dibujo
	ld bc,(0da61h)		;6550   ; alasJefe: el dibujo de lo que lleva a los lados; 0, ya no las tiene
	call v_multiplica		;6554
	ld bc,(0da01h)		;6557   ; pJefe: los dibujos del ultimo enemigo; 0, no esta
	add hl,bc			;655b
	ld bc,0003eh		;655c
	xor a			;655f
	sbc hl,bc		;6560
	ld (0d09ah),hl		;6562   ; pDibujo = 450 * alasJefe + pJefe - 62
	call pinta		;6565   ; GOSUB pinta
	ld a,(0da61h)		;6568   ; alasJefe: el dibujo de lo que lleva a los lados; 0, ya no las tiene
	ld c,001h		;656b
	add a,c			;656d
	ld (0da61h),a		;656e   ; alasJefe = alasJefe + 1
	ld a,(0da61h)		;6571   ; alasJefe: el dibujo de lo que lleva a los lados; 0, ya no las tiene
	ld e,a			;6574
	ld a,003h		;6575
	cp e			;6577
	jp nz,pinta_alas_1		;6578   ; IF alasJefe <> 3 GOTO pinta_alas_1
	ld a,001h		;657b
	ld (0da61h),a		;657d   ; alasJefe = 1
pinta_alas_1:
	ret			;6580   ; RETURN
choca_decorado:
	ld hl,0b25ch		;6581
	ld bc,0001eh		;6584
	add hl,bc			;6587
	ex de,hl			;6588
	ld a,005h		;6589
	ld (de),a			;658b   ; POKE 0xB27A, 5
	ld hl,0ae39h		;658c   ; choquesDecorado: cinco bytes por pieza del decorado: clase, Y, X, alto y ancho
	ld (0d09ah),hl		;658f   ; pDibujo = &choquesDecorado
	call busca_choque		;6592   ; GOSUB busca_choque
	ret			;6595   ; RETURN
choca_protagonista:
	ld hl,0b25ch		;6596
	ld bc,0001eh		;6599
	add hl,bc			;659c
	ex de,hl			;659d
	ld a,005h		;659e
	ld (de),a			;65a0   ; POKE 0xB27A, 5
	ld hl,0ae89h		;65a1   ; choquesProta: la ficha del protagonista
	ld (0d09ah),hl		;65a4   ; pDibujo = &choquesProta
	call busca_choque		;65a7   ; GOSUB busca_choque
	ret			;65aa   ; RETURN
choca_enemigo:
	ld hl,0adadh		;65ab   ; enemigos: cuatro fichas de doce bytes
	ld bc,00030h		;65ae
	add hl,bc			;65b1
	ex de,hl			;65b2
	ld a,0ffh		;65b3
	ld (de),a			;65b5   ; POKE 0xADDD (finEnemigos), 255
	ld hl,0b25ch		;65b6
	ld bc,0001eh		;65b9
	add hl,bc			;65bc
	ex de,hl			;65bd
	ld a,00ch		;65be
	ld (de),a			;65c0   ; POKE 0xB27A, 12
	ld hl,0adadh		;65c1   ; enemigos: cuatro fichas de doce bytes
	ld (0d09ah),hl		;65c4   ; pDibujo = &enemigos
	call busca_choque		;65c7   ; GOSUB busca_choque
	ret			;65ca   ; RETURN
explosiones_muerte:
	ld a,006h		;65cb
	ld (0da1dh),a		;65cd   ; claseExplosion = 6
	ld hl,(0d09eh)		;65d0   ; pChoque: la ficha de lo que ha tocado
	ld bc,00005h		;65d3
	add hl,bc			;65d6
	ld a,(hl)			;65d7
	ld e,a			;65d8
	ld a,002h		;65d9
	cp e			;65db
	jp nz,explosiones_muerte_1		;65dc   ; IF PEEK(pChoque + 5) <> 2 GOTO explosiones_muerte_1
	ld a,000h		;65df
	ld (0da1dh),a		;65e1   ; claseExplosion = 0
explosiones_muerte_1:
	ld a,(0da31h)		;65e4   ; esDisparo: el golpe viene de un disparo
	or a			;65e7
	jp nz,explosiones_juntas		;65e8   ; IF esDisparo <> 0 GOTO explosiones_juntas
	ld a,003h		;65eb
	ld (0da1dh),a		;65ed   ; claseExplosion = 3
explosiones_juntas:
	ld a,00ah		;65f0
	ld (0da41h),a		;65f2   ; repartoY = 10
	ld a,028h		;65f5
	ld (0da43h),a		;65f7   ; repartoX = 40
explosiones_repartidas:
	ld hl,0d098h		;65fa   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ld a,(hl)			;65fd
	ld c,004h		;65fe
	sub c			;6600
	ld (0daa9h),a		;6601   ; baseY = pY - 4
	ld hl,0d098h		;6604   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ld bc,00001h		;6607
	add hl,bc			;660a
	ld a,(hl)			;660b
	ld c,002h		;660c
	sub c			;660e
	ld (0daabh),a		;660f   ; baseX = pX - 2
	ld a,001h		;6612
	ld (0d0a6h),a		;6614   ; pAtributosFondo = 1
	ld a,(0da1fh)		;6617   ; cuantasExplosiones: las que se sueltan
	ld (0d0dah),a		;661a   ; finH = cuantasExplosiones
explosiones_una:
	call un_byte_al_azar		;661d   ; GOSUB un_byte_al_azar
	ld hl,0d098h		;6620   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;6623
	ld a,(0da33h)		;6624   ; azar: un byte al azar
	ld hl,0da41h		;6627   ; repartoY: entre cuanto se divide el azar de la Y
	ld c,(hl)			;662a
	call v_divide_byte		;662b
	ld hl,0daa9h		;662e   ; baseY: desde donde se reparten las explosiones
	ld c,(hl)			;6631
	add a,c			;6632
	ld (de),a			;6633   ; POKE 0xD098 (pY), azar / repartoY + baseY
	call un_byte_al_azar		;6634   ; GOSUB un_byte_al_azar
	ld hl,0d098h		;6637   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ld bc,00001h		;663a
	add hl,bc			;663d
	ex de,hl			;663e
	ld a,(0da33h)		;663f   ; azar: un byte al azar
	ld hl,0da43h		;6642   ; repartoX: el de la X
	ld c,(hl)			;6645
	call v_divide_byte		;6646
	ld hl,0daabh		;6649   ; baseX: lo mismo, la X
	ld c,(hl)			;664c
	add a,c			;664d
	ld (de),a			;664e   ; POKE 0xD099 (pX), azar / repartoX + baseX
	call nueva_explosion		;664f   ; GOSUB nueva_explosion
	ld a,(0da33h)		;6652   ; azar: un byte al azar
	ld e,a			;6655
	ld a,032h		;6656
	cp e			;6658
	jp c,explosiones_una_1		;6659   ; IF azar > 50 GOTO explosiones_una_1
	ld hl,(0d0aeh)		;665c   ; L: la variable L
	ex de,hl			;665f
	ld a,003h		;6660
	ld (de),a			;6662   ; POKE L, 3
explosiones_una_1:
	ld hl,0d0a6h		;6663   ; pAtributosFondo: los del fondo; tambien hace de contador de un FOR
	inc (hl)			;6666   ; pAtributosFondo = pAtributosFondo + 1
	ld a,(0d0dah)		;6667   ; finH: el de H
	cp (hl)			;666a
	jp nc,explosiones_una		;666b   ; IF finH >= pAtributosFondo GOTO explosiones_una
	ret			;666e   ; RETURN

; ----------------------------------------------------------------------
; ===== LOS ASCENSORES ===== Dieciseis bytes: clase, Y, X, alto, ancho, cuadros parado, hacia donde va, su proximo tope (8 a 11), cuatro topes,
; la pantalla a la que lleva y por donde sigue al llegar. Van y vienen entre los topes y se paran cuarenta vueltas en cada uno
; ----------------------------------------------------------------------
mueve_ascensor:
	ld hl,(0da6dh)		;666f   ; pAscensor: el ascensor de la pantalla
	ld bc,00005h		;6672
	add hl,bc			;6675
	ld a,(hl)			;6676
	ld (0daadh),a		;6677   ; esperaAscensor = PEEK(pAscensor + 5)
	ld hl,(0da6dh)		;667a   ; pAscensor: el ascensor de la pantalla
	ld bc,00001h		;667d
	add hl,bc			;6680
	ld a,(hl)			;6681
	ld (0daafh),a		;6682   ; ascensorY = PEEK(pAscensor + 1)
	ld hl,(0da23h)		;6685   ; su ficha de choque
	ex de,hl			;6688
	ld hl,(0da6dh)		;6689   ; pAscensor: el ascensor de la pantalla
	ld bc,00005h		;668c
	ldir		;668f   ; MUEVE 5 bytes de pAscensor a pChoques
	ld hl,090bfh		;6691   ; la plataforma, 0x9C71
	ld bc,00bb2h		;6694
	add hl,bc			;6697
	ld (0d09ah),hl		;6698   ; pDibujo = 0x9C71
	ld hl,0d098h		;669b   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;669e
	ld hl,(0da6dh)		;669f   ; pAscensor: el ascensor de la pantalla
	ld bc,00001h		;66a2
	add hl,bc			;66a5
	ld a,(hl)			;66a6
	inc hl			;66a7
	ld h,(hl)			;66a8
	ld l,a			;66a9
	call v_doke		;66aa   ; DOKE &pY, DEEK(pAscensor + 1)
	call pinta_con_su_color		;66ad   ; GOSUB pinta_con_su_color
	ld hl,0bdbdh		;66b0   ; y su techo, 32 lineas mas arriba (0xC871)
	ld bc,00ab4h		;66b3
	add hl,bc			;66b6
	ld (0d09ah),hl		;66b7   ; pDibujo = 0xC871
	ld hl,0d098h		;66ba   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;66bd
	ld a,(0daafh)		;66be   ; ascensorY: su Y
	ld c,020h		;66c1
	sub c			;66c3
	ld (de),a			;66c4   ; POKE 0xD098 (pY), ascensorY - 32
	inc de			;66c5
	ld hl,(0da6dh)		;66c6   ; pAscensor: el ascensor de la pantalla
	ld bc,00002h		;66c9
	add hl,bc			;66cc
	ld a,(hl)			;66cd
	ld c,001h		;66ce
	add a,c			;66d0
	ld (de),a			;66d1   ; POKE 0xD099 (pX), PEEK(pAscensor + 2) + 1
	call pinta_con_su_color		;66d2   ; GOSUB pinta_con_su_color
	ld a,(0daadh)		;66d5   ; esperaAscensor: cuadros que lleva parado
	or a			;66d8
	jp z,ascensor_anda		;66d9   ; IF esperaAscensor = 0 GOTO ascensor_anda
	ld a,(0daadh)		;66dc   ; esperaAscensor: cuadros que lleva parado
	ld c,001h		;66df
	add a,c			;66e1
	ld (0daadh),a		;66e2   ; esperaAscensor = esperaAscensor + 1
	ld a,(0daadh)		;66e5   ; esperaAscensor: cuadros que lleva parado
	ld e,a			;66e8
	ld a,028h		;66e9
	cp e			;66eb
	jp c,ascensor_anda		;66ec   ; IF esperaAscensor > 40 GOTO ascensor_anda
	jp ascensor_espera		;66ef   ; GOTO ascensor_espera
ascensor_anda:
	ld a,000h		;66f2
	ld (0daadh),a		;66f4   ; esperaAscensor = 0
	ld hl,(0da6dh)		;66f7   ; pAscensor: el ascensor de la pantalla
	ld bc,00006h		;66fa
	add hl,bc			;66fd
	ld a,(hl)			;66fe
	ld (0dab1h),a		;66ff   ; ascensorDY = PEEK(pAscensor + 6)
	ld a,(0daafh)		;6702   ; ascensorY: su Y
	ld hl,0dab1h		;6705   ; ascensorDY: hacia donde va
	ld c,(hl)			;6708
	add a,c			;6709
	ld (0daafh),a		;670a   ; ascensorY = ascensorY + ascensorDY
	ld hl,(0da6dh)		;670d   ; pAscensor: el ascensor de la pantalla
	ld bc,00007h		;6710
	add hl,bc			;6713
	ld a,(hl)			;6714
	ld (0dab3h),a		;6715   ; ascensorTope = PEEK(pAscensor + 7)
	ld hl,(0da6dh)		;6718   ; pAscensor: el ascensor de la pantalla
	ld bc,(0dab3h)		;671b   ; ascensorTope: cual es su proximo tope
	add hl,bc			;671f
	ld a,(hl)			;6720
	ld (0dab5h),a		;6721   ; topeY = PEEK(pAscensor + ascensorTope)
	ld a,(0dab5h)		;6724   ; topeY: la Y de ese tope
	ld e,a			;6727
	ld a,(0daafh)		;6728   ; ascensorY: su Y
	cp e			;672b
	jp nz,ascensor_guarda		;672c   ; IF ascensorY <> topeY GOTO ascensor_guarda
	ld a,001h		;672f
	ld (0daadh),a		;6731   ; esperaAscensor = 1
	ld a,(0dab3h)		;6734   ; ascensorTope: cual es su proximo tope
	ld c,001h		;6737
	add a,c			;6739
	ld (0dab3h),a		;673a   ; ascensorTope = ascensorTope + 1
	call ascensor_tope		;673d   ; GOSUB ascensor_tope
ascensor_guarda:
	ld hl,(0da6dh)		;6740   ; pAscensor: el ascensor de la pantalla
	ld bc,00007h		;6743
	add hl,bc			;6746
	ex de,hl			;6747
	ld a,(0dab3h)		;6748   ; ascensorTope: cual es su proximo tope
	ld (de),a			;674b   ; POKE pAscensor + 7, ascensorTope
	ld hl,(0da6dh)		;674c   ; pAscensor: el ascensor de la pantalla
	ld bc,00006h		;674f
	add hl,bc			;6752
	ex de,hl			;6753
	ld a,(0dab1h)		;6754   ; ascensorDY: hacia donde va
	ld (de),a			;6757   ; POKE pAscensor + 6, ascensorDY
	ld hl,(0da6dh)		;6758   ; pAscensor: el ascensor de la pantalla
	ld bc,00001h		;675b
	add hl,bc			;675e
	ex de,hl			;675f
	ld a,(0daafh)		;6760   ; ascensorY: su Y
	ld (de),a			;6763   ; POKE pAscensor + 1, ascensorY
	ld a,(0daafh)		;6764   ; con la plataforma en la linea 8 pasa a la pantalla de arriba
	ld e,a			;6767
	ld a,008h		;6768
	cp e			;676a
	jp nz,ascensor_abajo		;676b   ; IF ascensorY <> 8 GOTO ascensor_abajo
	ld a,(0d9fdh)		;676e   ; enAscensor: va subido en el ascensor
	or a			;6771
	jp z,ascensor_abajo		;6772   ; IF enAscensor = 0 GOTO ascensor_abajo
	ld a,058h		;6775
	ld (0d0c8h),a		;6777   ; Y = 88
	ld hl,(0da6dh)		;677a   ; pAscensor: el ascensor de la pantalla
	ld bc,0000ch		;677d
	add hl,bc			;6780
	ld a,(hl)			;6781
	ld (0d9bdh),a		;6782   ; pantalla = PEEK(pAscensor + 12)
	jp entra_en_pantalla		;6785   ; GOTO entra_en_pantalla
ascensor_abajo:
	ld a,(0daafh)		;6788   ; y en la 124, a la de abajo
	ld e,a			;678b
	ld a,07ch		;678c
	cp e			;678e
	jp nz,ascensor_espera		;678f   ; IF ascensorY <> 124 GOTO ascensor_espera
	ld a,(0d9fdh)		;6792   ; enAscensor: va subido en el ascensor
	or a			;6795
	jp z,ascensor_espera		;6796   ; IF enAscensor = 0 GOTO ascensor_espera
	ld a,0f4h		;6799
	ld (0d0c8h),a		;679b   ; Y = 244
	ld hl,(0da6dh)		;679e   ; pAscensor: el ascensor de la pantalla
	ld bc,0000ch		;67a1
	add hl,bc			;67a4
	ld a,(hl)			;67a5
	ld (0d9bdh),a		;67a6   ; pantalla = PEEK(pAscensor + 12)
	jp entra_en_pantalla		;67a9   ; GOTO entra_en_pantalla
ascensor_espera:
	ld hl,(0da6dh)		;67ac   ; pAscensor: el ascensor de la pantalla
	ld bc,00005h		;67af
	add hl,bc			;67b2
	ex de,hl			;67b3
	ld a,(0daadh)		;67b4   ; esperaAscensor: cuadros que lleva parado
	ld (de),a			;67b7   ; POKE pAscensor + 5, esperaAscensor
	ret			;67b8   ; RETURN
ascensor_tope:
	ld a,(0dab3h)		;67b9   ; ascensorTope: cual es su proximo tope
	ld e,a			;67bc
	ld a,00bh		;67bd
	cp e			;67bf
	jp nz,ascensor_tope_1		;67c0   ; IF ascensorTope <> 11 GOTO ascensor_tope_1
	jp ascensor_media_vuelta		;67c3   ; GOTO ascensor_media_vuelta
ascensor_tope_1:
	ld a,(0dab3h)		;67c6   ; ascensorTope: cual es su proximo tope
	ld e,a			;67c9
	ld a,009h		;67ca
	cp e			;67cc
	jp nz,ascensor_tope_2		;67cd   ; IF ascensorTope <> 9 GOTO ascensor_tope_2
	ld a,0feh		;67d0
	ld (0dab1h),a		;67d2   ; ascensorDY = 254
ascensor_tope_2:
	ld a,(0dab3h)		;67d5   ; ascensorTope: cual es su proximo tope
	ld e,a			;67d8
	ld a,00ch		;67d9
	cp e			;67db
	jp nz,ascensor_tope_2_1		;67dc   ; IF ascensorTope <> 12 GOTO ascensor_tope_2_1
	ld a,008h		;67df
	ld (0dab3h),a		;67e1   ; ascensorTope = 8
ascensor_tope_2_1:
	ret			;67e4   ; RETURN
ascensor_media_vuelta:
	ld a,000h		;67e5
	ld hl,0dab1h		;67e7   ; ascensorDY: hacia donde va
	ld c,(hl)			;67ea
	sub c			;67eb
	ld (0dab1h),a		;67ec   ; ascensorDY = 0 - ascensorDY
	ret			;67ef   ; RETURN
monta_en_ascensor:
	ld hl,(0da6dh)		;67f0   ; mientras anda lo lleva en medio; parado es un suelo como otro cualquiera
	ld bc,00005h		;67f3
	add hl,bc			;67f6
	ld a,(hl)			;67f7
	or a			;67f8
	jp nz,no_monta		;67f9   ; IF PEEK(pAscensor + 5) <> 0 GOTO no_monta
	ld hl,(0da23h)		;67fc   ; pChoques: donde sigue la tabla de choques
	ld bc,00001h		;67ff
	add hl,bc			;6802
	ld a,(hl)			;6803
	ld c,018h		;6804
	sub c			;6806
	ld (0d0c8h),a		;6807   ; Y = PEEK(pChoques + 1) - 24
	ld hl,(0da23h)		;680a   ; pChoques: donde sigue la tabla de choques
	ld bc,00002h		;680d
	add hl,bc			;6810
	ld a,(hl)			;6811
	ld c,002h		;6812
	add a,c			;6814
	ld (0d0c6h),a		;6815   ; X = PEEK(pChoques + 2) + 2
	ld a,000h		;6818
	ld (0d9d1h),a		;681a   ; salto = 0
	ld a,001h		;681d
	ld (0d9fdh),a		;681f   ; enAscensor = 1
	ret			;6822   ; RETURN
no_monta:
	jp cae_sin_ascensor		;6823   ; GOTO cae_sin_ascensor
pinta_con_su_color:
	ld hl,0d1bch		;6826   ; color: el color con el que se pinta
	ex de,hl			;6829
	ld a,080h		;682a
	ld (de),a			;682c   ; POKE 0xD1BC (color), 128
	call pinta		;682d   ; GOSUB pinta
	ret			;6830   ; RETURN
mueve_canon:
	ld hl,0d098h		;6831   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;6834
	ld hl,(0d9d7h)		;6835   ; pCanon: el canon de la pantalla; 0, no hay
	ld bc,00001h		;6838
	add hl,bc			;683b
	ld a,(hl)			;683c
	inc hl			;683d
	ld h,(hl)			;683e
	ld l,a			;683f
	call v_doke		;6840   ; DOKE &pY, DEEK(pCanon + 1)
	ld hl,090bfh		;6843
	ld bc,00c04h		;6846
	add hl,bc			;6849
	ld (0d09ah),hl		;684a   ; pDibujo = 0x9CC3
	ld hl,0d1bch		;684d   ; color: el color con el que se pinta
	ex de,hl			;6850
	ld a,080h		;6851
	ld (de),a			;6853   ; POKE 0xD1BC (color), 128
	call pinta		;6854   ; GOSUB pinta
	call mueve_tiros		;6857   ; GOSUB mueve_tiros
	call un_byte_al_azar		;685a   ; GOSUB un_byte_al_azar
	ld a,(0da33h)		;685d   ; azar: un byte al azar
	ld e,a			;6860
	ld a,046h		;6861
	cp e			;6863
	jp c,mueve_canon_1		;6864   ; IF azar > 70 GOTO mueve_canon_1
	call dispara_apuntando		;6867   ; GOSUB dispara_apuntando
mueve_canon_1:
	ret			;686a   ; RETURN
pinta_premio:
	ld hl,0d1bch		;686b   ; color: el color con el que se pinta
	ex de,hl			;686e
	ld a,007h		;686f
	ld (de),a			;6871   ; POKE 0xD1BC (color), 7
	ld hl,0d098h		;6872   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;6875
	ld hl,(0d9d9h)		;6876   ; pPremio: el objeto de la pantalla; 0, no hay
	ld bc,00001h		;6879
	add hl,bc			;687c
	ld a,(hl)			;687d
	inc hl			;687e
	ld h,(hl)			;687f
	ld l,a			;6880
	call v_doke		;6881   ; DOKE &pY, DEEK(pPremio + 1)
	ld hl,(0d9d9h)		;6884   ; 98 bytes: el de granadas (0xA6EB) y el del traje (0xA74D)
	ld l,(hl)			;6887
	ld h,000h		;6888
	ld bc,00006h		;688a
	xor a			;688d
	sbc hl,bc		;688e
	ld bc,00062h		;6890
	call v_multiplica		;6893
	ld bc,0a6ebh		;6896
	add hl,bc			;6899
	ld (0d09ah),hl		;689a   ; pDibujo = (PEEK(pPremio) - 6) * 98 + 0xA6EB
	call pinta		;689d   ; GOSUB pinta
	ret			;68a0   ; RETURN
dispara_apuntando:
	ld hl,(0d9d7h)		;68a1   ; pCanon: el canon de la pantalla; 0, no hay
	ld bc,00002h		;68a4
	add hl,bc			;68a7
	ld a,(hl)			;68a8
	ld c,002h		;68a9
	add a,c			;68ab
	ld (0da9fh),a		;68ac   ; tiroX = PEEK(pCanon + 2) + 2
	ld hl,(0d9d7h)		;68af   ; pCanon: el canon de la pantalla; 0, no hay
	ld bc,00001h		;68b2
	add hl,bc			;68b5
	ld a,(hl)			;68b6
	ld (0da9dh),a		;68b7   ; tiroY = PEEK(pCanon + 1)

; ----------------------------------------------------------------------
; Un tiro que va hacia el protagonista, como en la primera parte
; ----------------------------------------------------------------------
dispara_desde:
	ld hl,0adefh		;68ba   ; tiros: los que van apuntados: tres, de cinco bytes
	ld (0d0a2h),hl		;68bd   ; ancho = &tiros
	ld hl,0adefh		;68c0   ; tiros: los que van apuntados: tres, de cinco bytes
	ld bc,0000ch		;68c3
	add hl,bc			;68c6
	inc hl			;68c7
	ld (0d0d6h),hl		;68c8   ; finF = 0xADFC
dispara_apuntando_busca:
	ld hl,(0d0a2h)		;68cb   ; ancho: lo ancho, en medios caracteres
	ld a,(hl)			;68ce
	or a			;68cf
	jp z,dispara_apuntando_busca_1		;68d0   ; IF PEEK(ancho) = 0 GOTO dispara_apuntando_busca_1
	jp dispara_apuntando_busca_8		;68d3   ; GOTO dispara_apuntando_busca_8
dispara_apuntando_busca_1:
	ld a,(0d0c6h)		;68d6   ; X: la X del protagonista
	ld c,003h		;68d9
	add a,c			;68db
	ld (0dab7h),a		;68dc   ; blancoX = X + 3
	ld a,(0d0c8h)		;68df   ; Y: la Y del protagonista
	ld c,010h		;68e2
	add a,c			;68e4
	ld (0dab9h),a		;68e5   ; blancoY = Y + 16
	ld a,(0d0c8h)		;68e8   ; Y: la Y del protagonista
	ld e,a			;68eb
	ld a,070h		;68ec
	cp e			;68ee
	jp nc,dispara_apuntando_busca_2		;68ef   ; IF Y <= 112 GOTO dispara_apuntando_busca_2
	ld a,000h		;68f2
	ld (0dab9h),a		;68f4   ; blancoY = 0
dispara_apuntando_busca_2:
	ld a,(0d0c6h)		;68f7   ; X: la X del protagonista
	ld e,a			;68fa
	ld a,064h		;68fb
	cp e			;68fd
	jp nc,dispara_apuntando_busca_3		;68fe   ; IF X <= 100 GOTO dispara_apuntando_busca_3
	ld a,000h		;6901
	ld (0dab7h),a		;6903   ; blancoX = 0
dispara_apuntando_busca_3:
	ld a,(0dab7h)		;6906   ; blancoX: a donde apunta
	ld hl,0da9fh		;6909   ; tiroX: su X
	ld c,(hl)			;690c
	sub c			;690d
	ld (0dabbh),a		;690e   ; distanciaX = blancoX - tiroX
	ld a,(0dab9h)		;6911   ; blancoY: a donde apunta
	ld hl,0da9dh		;6914   ; tiroY: la Y del tiro
	ld c,(hl)			;6917
	sub c			;6918
	ld (0dabdh),a		;6919   ; distanciaY = blancoY - tiroY
	ld a,001h		;691c
	ld (0dabfh),a		;691e   ; signoX = 1
	ld a,(0da9fh)		;6921   ; tiroX: su X
	ld e,a			;6924
	ld a,(0dab7h)		;6925   ; blancoX: a donde apunta
	cp e			;6928
	jp nc,dispara_apuntando_busca_4		;6929   ; IF blancoX >= tiroX GOTO dispara_apuntando_busca_4
	ld a,(0da9fh)		;692c   ; tiroX: su X
	ld hl,0dab7h		;692f   ; blancoX: a donde apunta
	ld c,(hl)			;6932
	sub c			;6933
	ld (0dabbh),a		;6934   ; distanciaX = tiroX - blancoX
	ld a,0feh		;6937
	ld (0dabfh),a		;6939   ; signoX = 254
dispara_apuntando_busca_4:
	ld a,001h		;693c
	ld (0dac1h),a		;693e   ; signoY = 1
	ld a,(0da9dh)		;6941   ; tiroY: la Y del tiro
	ld e,a			;6944
	ld a,(0dab9h)		;6945   ; blancoY: a donde apunta
	cp e			;6948
	jp nc,dispara_apuntando_busca_5		;6949   ; IF blancoY >= tiroY GOTO dispara_apuntando_busca_5
	ld a,(0da9dh)		;694c   ; tiroY: la Y del tiro
	ld hl,0dab9h		;694f   ; blancoY: a donde apunta
	ld c,(hl)			;6952
	sub c			;6953
	ld (0dabdh),a		;6954   ; distanciaY = tiroY - blancoY
	ld a,0feh		;6957
	ld (0dac1h),a		;6959   ; signoY = 254
dispara_apuntando_busca_5:
	call un_byte_al_azar		;695c   ; GOSUB un_byte_al_azar
	ld a,(0dabdh)		;695f   ; distanciaY: hasta el blanco
	ld hl,0dabbh		;6962   ; distanciaX: hasta el blanco
	ld c,(hl)			;6965
	call v_divide_byte		;6966
	ld (0dac3h),a		;6969   ; tiroDY = distanciaY / distanciaX
	ld a,001h		;696c
	ld (0dac5h),a		;696e   ; tiroDX = 1
	ld a,(0dac3h)		;6971   ; tiroDY: lo que avanza por cuadro
	ld e,a			;6974
	ld a,003h		;6975
	cp e			;6977
	jp c,dispara_apuntando_busca_6		;6978   ; IF tiroDY > 3 GOTO dispara_apuntando_busca_6
	ld a,(0dac3h)		;697b   ; tiroDY: lo que avanza por cuadro
	ld c,002h		;697e
	call v_multiplica_byte		;6980
	ld (0dac3h),a		;6983   ; tiroDY = tiroDY * 2
	ld a,002h		;6986
	ld (0dac5h),a		;6988   ; tiroDX = 2
dispara_apuntando_busca_6:
	ld a,(0dac3h)		;698b   ; tiroDY: lo que avanza por cuadro
	ld e,a			;698e
	ld a,005h		;698f
	cp e			;6991
	jp nc,dispara_apuntando_busca_7		;6992   ; IF tiroDY <= 5 GOTO dispara_apuntando_busca_7
	ld a,005h		;6995
	ld (0dac3h),a		;6997   ; tiroDY = 5
	ld a,001h		;699a
	ld (0dac5h),a		;699c   ; tiroDX = 1
	ld hl,(0da01h)		;699f   ; pJefe: los dibujos del ultimo enemigo; 0, no esta
	ld a,h			;69a2
	or l			;69a3
	jp nz,dispara_apuntando_busca_7		;69a4   ; IF pJefe <> 0 GOTO dispara_apuntando_busca_7
	ld a,(0da33h)		;69a7   ; azar: un byte al azar
	ld c,080h		;69aa
	call v_divide_byte		;69ac
	ld (0dac5h),a		;69af   ; tiroDX = azar / 128
dispara_apuntando_busca_7:
	ld a,(0da33h)		;69b2   ; azar: un byte al azar
	ld c,064h		;69b5
	call v_divide_byte		;69b7
	ld hl,0dac3h		;69ba   ; tiroDY: lo que avanza por cuadro
	ld c,(hl)			;69bd
	add a,c			;69be
	ld (0dac3h),a		;69bf   ; tiroDY = azar / 100 + tiroDY
	ld hl,(0d0a2h)		;69c2   ; ancho: lo ancho, en medios caracteres
	ex de,hl			;69c5
	ld a,(0da5bh)		;69c6   ; dibujoTiro: el del tiro apuntado, y a la vez que esta en marcha
	ld (de),a			;69c9   ; POKE ancho, dibujoTiro
	inc de			;69ca
	ld a,(0da9dh)		;69cb   ; tiroY: la Y del tiro
	ld (de),a			;69ce   ; POKE ancho + 1, tiroY
	inc de			;69cf
	ld a,(0da9fh)		;69d0   ; tiroX: su X
	ld (de),a			;69d3   ; POKE ancho + 2, tiroX
	inc de			;69d4
	ld a,(0dac3h)		;69d5   ; tiroDY: lo que avanza por cuadro
	ld hl,0dac1h		;69d8   ; signoY: hacia arriba o hacia abajo
	ld c,(hl)			;69db
	call v_multiplica_byte		;69dc
	ld (de),a			;69df   ; POKE ancho + 3, tiroDY * signoY
	inc de			;69e0
	ld a,(0dac5h)		;69e1   ; tiroDX: lo que avanza por cuadro
	ld hl,0dabfh		;69e4   ; signoX: hacia que lado
	ld c,(hl)			;69e7
	call v_multiplica_byte		;69e8
	ld (de),a			;69eb   ; POKE ancho + 4, tiroDX * signoX
	call suena_tiro		;69ec   ; GOSUB suena_tiro
	ret			;69ef   ; RETURN
dispara_apuntando_busca_8:
	ld hl,(0d0a2h)		;69f0   ; ancho: lo ancho, en medios caracteres
	ld bc,00004h		;69f3
	add hl,bc			;69f6
	ld (0d0a2h),hl		;69f7   ; ancho = ancho + 4
	ld hl,(0d0a2h)		;69fa   ; ancho: lo ancho, en medios caracteres
	inc hl			;69fd
	ld (0d0a2h),hl		;69fe   ; ancho = ancho + 1
	ld de,(0d0d6h)		;6a01   ; finF: el de F
	xor a			;6a05
	sbc hl,de		;6a06
	jp c,dispara_apuntando_busca		;6a08   ; IF ancho < finF GOTO dispara_apuntando_busca
	ret			;6a0b   ; RETURN
suena_tiro:
	ld a,(0da01h)		;6a0c   ; pJefe: los dibujos del ultimo enemigo; 0, no esta
	or a			;6a0f
	jp z,suena_tiro_canon		;6a10   ; IF pJefe = 0 GOTO suena_tiro_canon
	ld hl,00001h		;6a13
	ld (0d098h),hl		;6a16   ; pY = 1
	ld hl,0715dh		;6a19
	ld (0d09ah),hl		;6a1c   ; pDibujo = 0x715D
	ld a,000h		;6a1f
	ld (0da21h),a		;6a21   ; ritmo = 0
	call suena_a_ritmo		;6a24   ; GOSUB suena_a_ritmo
	ret			;6a27   ; RETURN
suena_tiro_canon:
	ld hl,00002h		;6a28
	ld (0d098h),hl		;6a2b   ; pY = 2
	ld hl,07171h		;6a2e
	ld (0d09ah),hl		;6a31   ; pDibujo = 0x7171
	ld a,000h		;6a34
	ld (0da21h),a		;6a36   ; ritmo = 0
	call suena_a_ritmo		;6a39   ; GOSUB suena_a_ritmo
	ret			;6a3c   ; RETURN
mueve_tiros:
	ld hl,0adefh		;6a3d   ; tiros: los que van apuntados: tres, de cinco bytes
	ld (0d0b2h),hl		;6a40   ; N = &tiros
	ld hl,0adefh		;6a43   ; tiros: los que van apuntados: tres, de cinco bytes
	ld bc,0000ch		;6a46
	add hl,bc			;6a49
	inc hl			;6a4a
	ld (0d0e6h),hl		;6a4b   ; finN = 0xADFC
mueve_un_tiro:
	ld hl,(0d0b2h)		;6a4e   ; N: la variable N
	ld a,(hl)			;6a51
	ld (0dac7h),a		;6a52   ; dibujoDelTiro = PEEK(N)
	ld a,(0dac7h)		;6a55   ; dibujoDelTiro: el que se pinta
	or a			;6a58
	jp nz,mueve_un_tiro_1		;6a59   ; IF dibujoDelTiro <> 0 GOTO mueve_un_tiro_1
	jp mueve_un_tiro_4		;6a5c   ; GOTO mueve_un_tiro_4
mueve_un_tiro_1:
	ld hl,(0d0b2h)		;6a5f   ; N: la variable N
	ld bc,00001h		;6a62
	add hl,bc			;6a65
	ld a,(hl)			;6a66
	ld (0da9dh),a		;6a67   ; tiroY = PEEK(N + 1)
	ld hl,(0d0b2h)		;6a6a   ; N: la variable N
	ld bc,00002h		;6a6d
	add hl,bc			;6a70
	ld a,(hl)			;6a71
	ld (0da9fh),a		;6a72   ; tiroX = PEEK(N + 2)
	ld hl,0d098h		;6a75   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;6a78
	ld a,(0da9dh)		;6a79   ; tiroY: la Y del tiro
	ld (de),a			;6a7c   ; POKE 0xD098 (pY), tiroY
	inc de			;6a7d
	ld a,(0da9fh)		;6a7e   ; tiroX: su X
	ld (de),a			;6a81   ; POKE 0xD099 (pX), tiroX
	ld hl,0b5a1h		;6a82
	ld bc,(0dac7h)		;6a85   ; dibujoDelTiro: el que se pinta
	add hl,bc			;6a89
	ld bc,0063bh		;6a8a
	add hl,bc			;6a8d
	ld (0d09ah),hl		;6a8e   ; pDibujo = 0xB5A1 + dibujoDelTiro + 1595
	ld hl,0d1bch		;6a91   ; color: el color con el que se pinta
	ex de,hl			;6a94
	ld a,005h		;6a95
	ld (de),a			;6a97   ; POKE 0xD1BC (color), 5
	call pinta		;6a98   ; GOSUB pinta
	ld hl,0d1bch		;6a9b   ; color: el color con el que se pinta
	ex de,hl			;6a9e
	ld a,007h		;6a9f
	ld (de),a			;6aa1   ; POKE 0xD1BC (color), 7
	call bala_te_da		;6aa2   ; GOSUB bala_te_da
	ld hl,(0d0b2h)		;6aa5   ; N: la variable N
	ld bc,00003h		;6aa8
	add hl,bc			;6aab
	ld a,(hl)			;6aac
	ld hl,0da9dh		;6aad   ; tiroY: la Y del tiro
	ld c,(hl)			;6ab0
	add a,c			;6ab1
	ld (0da9dh),a		;6ab2   ; tiroY = PEEK(N + 3) + tiroY
	ld hl,(0d0b2h)		;6ab5   ; N: la variable N
	ld bc,00004h		;6ab8
	add hl,bc			;6abb
	ld a,(hl)			;6abc
	ld hl,0da9fh		;6abd   ; tiroX: su X
	ld c,(hl)			;6ac0
	add a,c			;6ac1
	ld (0da9fh),a		;6ac2   ; tiroX = PEEK(N + 4) + tiroX
	ld a,(0da9fh)		;6ac5   ; tiroX: su X
	ld e,a			;6ac8
	ld a,03ch		;6ac9
	cp e			;6acb
	jp nc,mueve_un_tiro_2		;6acc   ; IF tiroX <= 60 GOTO mueve_un_tiro_2
	ld hl,(0d0b2h)		;6acf   ; N: la variable N
	ex de,hl			;6ad2
	ld a,000h		;6ad3
	ld (de),a			;6ad5   ; POKE N, 0
mueve_un_tiro_2:
	ld a,(0da9dh)		;6ad6   ; tiroY: la Y del tiro
	ld e,a			;6ad9
	ld a,070h		;6ada
	cp e			;6adc
	jp nc,mueve_un_tiro_3		;6add   ; IF tiroY <= 112 GOTO mueve_un_tiro_3
	ld hl,(0d0b2h)		;6ae0   ; N: la variable N
	ex de,hl			;6ae3
	ld a,000h		;6ae4
	ld (de),a			;6ae6   ; POKE N, 0
mueve_un_tiro_3:
	ld hl,(0d0b2h)		;6ae7   ; N: la variable N
	ld bc,00001h		;6aea
	add hl,bc			;6aed
	ex de,hl			;6aee
	ld a,(0da9dh)		;6aef   ; tiroY: la Y del tiro
	ld (de),a			;6af2   ; POKE N + 1, tiroY
	inc de			;6af3
	ld a,(0da9fh)		;6af4   ; tiroX: su X
	ld (de),a			;6af7   ; POKE N + 2, tiroX
mueve_un_tiro_4:
	ld hl,(0d0b2h)		;6af8   ; N: la variable N
	ld bc,00004h		;6afb
	add hl,bc			;6afe
	ld (0d0b2h),hl		;6aff   ; N = N + 4
	ld hl,(0d0b2h)		;6b02   ; N: la variable N
	inc hl			;6b05
	ld (0d0b2h),hl		;6b06   ; N = N + 1
	ld de,(0d0e6h)		;6b09   ; finN: el de N
	xor a			;6b0d
	sbc hl,de		;6b0e
	jp c,mueve_un_tiro		;6b10   ; IF N < finN GOTO mueve_un_tiro
	ret			;6b13   ; RETURN

; ----------------------------------------------------------------------
; ===== MONTA UNA PANTALLA ===== Una lista de piezas: Y, X, dibujo y clase. Si la clase pasa de 251 la pieza se repite y lleva dos bytes mas,
; cuantas veces y la clase de verdad. Los colores van en otra lista, uno por pieza
; ----------------------------------------------------------------------
monta_pantalla:
	ld a,000h		;6b14
	ld (0dac9h),a		;6b16   ; nada = 0
	ld a,(0d9bdh)		;6b19   ; pantalla: el numero de pantalla
	ld c,003h		;6b1c
	call v_multiplica_byte		;6b1e
	ld (0dacbh),a		;6b21   ; pantallaPor3 = pantalla * 3
	ld hl,07c08h		;6b24
	ld bc,(0dacbh)		;6b27   ; pantallaPor3: tres bytes por pantalla
	add hl,bc			;6b2b
	ld a,(hl)			;6b2c
	inc hl			;6b2d
	ld h,(hl)			;6b2e
	ld l,a			;6b2f
	ld bc,071c6h		;6b30
	add hl,bc			;6b33
	ld (0dacdh),hl		;6b34   ; pPieza = DEEK(0x7C08 + pantallaPor3) + 0x71C6
	ld hl,(0dacdh)		;6b37   ; pPieza: la pieza que se pone
	ld (0dacfh),hl		;6b3a   ; pPiezas = pPieza
	ld hl,07c08h		;6b3d
	ld bc,(0dacbh)		;6b40   ; pantallaPor3: tres bytes por pantalla
	add hl,bc			;6b44
	ld bc,00002h		;6b45
	add hl,bc			;6b48
	ld a,(hl)			;6b49
	ld (0dad1h),a		;6b4a   ; largoPiezas = PEEK(0x7C08 + pantallaPor3 + 2)
	ld hl,0ae39h		;6b4d   ; choquesDecorado: cinco bytes por pieza del decorado: clase, Y, X, alto y ancho
	ld (0da23h),hl		;6b50   ; pChoques = &choquesDecorado
	ld a,(0d9bdh)		;6b53   ; pantalla: el numero de pantalla
	ld c,002h		;6b56
	call v_multiplica_byte		;6b58
	ld (0dad3h),a		;6b5b   ; pantallaPor2 = pantalla * 2
	ld hl,0a8a2h		;6b5e
	ld bc,(0dad3h)		;6b61   ; pantallaPor2: dos bytes por pantalla
	add hl,bc			;6b65
	ld a,(hl)			;6b66
	inc hl			;6b67
	ld h,(hl)			;6b68
	ld l,a			;6b69
	ld bc,0a8d4h		;6b6a
	add hl,bc			;6b6d
	ld (0dad5h),hl		;6b6e   ; pColores = DEEK(0xA8A2 + pantallaPor2) + 0xA8D4
	ld hl,0e4a0h		;6b71   ; bufer: los puntos de la ventana, 30 bytes por linea
	ld bc,00d20h		;6b74
	call v_llena		;6b77   ; FILL desde &bufer, 3360 bytes
	ld hl,0d53dh		;6b7a   ; conQueLlena: el byte con el que llena la rutina de llenar
	ex de,hl			;6b7d
	ld a,007h		;6b7e
	ld (de),a			;6b80   ; POKE 0xD53D (conQueLlena), 7
	ld hl,0f1c0h		;6b81   ; atributos: los atributos de la ventana, 32 por fila
	ld bc,001c0h		;6b84
	call v_llena		;6b87   ; FILL desde &atributos, 448 bytes
	ld hl,0d53dh		;6b8a   ; conQueLlena: el byte con el que llena la rutina de llenar
	ex de,hl			;6b8d
	ld a,000h		;6b8e
	ld (de),a			;6b90   ; POKE 0xD53D (conQueLlena), 0
monta_pieza:
	ld a,004h		;6b91
	ld (0dad7h),a		;6b93   ; largoPieza = 4
	ld hl,(0dacdh)		;6b96   ; pPieza: la pieza que se pone
	ld bc,00003h		;6b99
	add hl,bc			;6b9c
	ld a,(hl)			;6b9d
	ld (0dad9h),a		;6b9e   ; clasePieza = PEEK(pPieza + 3)
	ld hl,(0dacdh)		;6ba1   ; pPieza: la pieza que se pone
	ld bc,00002h		;6ba4
	add hl,bc			;6ba7
	ld a,(hl)			;6ba8
	ld (0dadbh),a		;6ba9   ; cualPieza = PEEK(pPieza + 2)
	ld hl,(0dacdh)		;6bac   ; pPieza: la pieza que se pone
	ex de,hl			;6baf
	ld hl,(0dacfh)		;6bb0   ; pPiezas: la primera de la pantalla
	ld bc,(0dad1h)		;6bb3   ; largoPiezas: los bytes que ocupan
	add hl,bc			;6bb7
	xor a			;6bb8
	sbc hl,de		;6bb9
	jp nz,monta_pieza_pinta		;6bbb   ; IF pPiezas + largoPiezas <> pPieza GOTO monta_pieza_pinta
	ld hl,0f1c0h		;6bbe   ; las columnas de los lados del marco, en magenta
	ld (0d0b2h),hl		;6bc1   ; N = &atributos
	ld hl,0f1c0h		;6bc4   ; atributos: los atributos de la ventana, 32 por fila
	ld bc,001bfh		;6bc7
	add hl,bc			;6bca
	inc hl			;6bcb
	ld (0d0e6h),hl		;6bcc   ; finN = 0xF380
monta_lados:
	ld hl,(0d0b2h)		;6bcf   ; N: la variable N
	ex de,hl			;6bd2
	ld a,00dh		;6bd3
	ld (de),a			;6bd5   ; POKE N, 13
	ld hl,(0d0b2h)		;6bd6   ; N: la variable N
	ld bc,0001fh		;6bd9
	add hl,bc			;6bdc
	ex de,hl			;6bdd
	ld a,00dh		;6bde
	ld (de),a			;6be0   ; POKE N + 31, 13
	ld hl,(0d0b2h)		;6be1   ; N: la variable N
	ld bc,0001fh		;6be4
	add hl,bc			;6be7
	ld (0d0b2h),hl		;6be8   ; N = N + 31
	ld hl,(0d0b2h)		;6beb   ; N: la variable N
	inc hl			;6bee
	ld (0d0b2h),hl		;6bef   ; N = N + 1
	ld de,(0d0e6h)		;6bf2   ; finN: el de N
	xor a			;6bf6
	sbc hl,de		;6bf7
	jp c,monta_lados		;6bf9   ; IF N < finN GOTO monta_lados
	ld hl,08000h		;6bfc   ; copia los puntos y los atributos al fondo
	ex de,hl			;6bff
	ld hl,0e4a0h		;6c00   ; bufer: los puntos de la ventana, 30 bytes por linea
	ld bc,00ee0h		;6c03
	ldir		;6c06   ; MUEVE 3808 bytes de &bufer a &fondo
	ld hl,0d53dh		;6c08   ; conQueLlena: el byte con el que llena la rutina de llenar
	ex de,hl			;6c0b
	ld a,081h		;6c0c
	ld (de),a			;6c0e   ; POKE 0xD53D (conQueLlena), 129
	ld hl,0f1c0h		;6c0f   ; atributos: los atributos de la ventana, 32 por fila
	ld bc,001c0h		;6c12
	call v_llena		;6c15   ; FILL desde &atributos, 448 bytes
	ld hl,0d53dh		;6c18   ; conQueLlena: el byte con el que llena la rutina de llenar
	ex de,hl			;6c1b
	ld a,000h		;6c1c
	ld (de),a			;6c1e   ; POKE 0xD53D (conQueLlena), 0
	ld hl,(0da23h)		;6c1f   ; y una pared de 8 lineas en la 104, por fuera del borde izquierdo
	ex de,hl			;6c22
	ld a,001h		;6c23
	ld (de),a			;6c25   ; POKE pChoques, 1
	inc de			;6c26
	ld a,068h		;6c27
	ld (de),a			;6c29   ; POKE pChoques + 1, 104
	inc de			;6c2a
	ld a,0f8h		;6c2b
	ld (de),a			;6c2d   ; POKE pChoques + 2, 248
	inc de			;6c2e
	ld a,008h		;6c2f
	ld (de),a			;6c31   ; POKE pChoques + 3, 8
	inc de			;6c32
	ld a,008h		;6c33
	ld (de),a			;6c35   ; POKE pChoques + 4, 8
	ld hl,(0da23h)		;6c36   ; pChoques: donde sigue la tabla de choques
	ld bc,00005h		;6c39
	add hl,bc			;6c3c
	ld (0da23h),hl		;6c3d   ; pChoques = pChoques + 5
	ld hl,(0da23h)		;6c40   ; pChoques: donde sigue la tabla de choques
	ex de,hl			;6c43
	ld a,0ffh		;6c44
	ld (de),a			;6c46   ; POKE pChoques, 255
	ret			;6c47   ; RETURN
monta_pieza_pinta:
	ld a,(0dadbh)		;6c48   ; cualPieza: dos veces el numero del dibujo
	ld (0daddh),a		;6c4b   ; cualPiezaByte = cualPieza
	ld hl,0d098h		;6c4e   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;6c51
	ld hl,(0dacdh)		;6c52   ; pPieza: la pieza que se pone
	ld a,(hl)			;6c55
	inc hl			;6c56
	ld h,(hl)			;6c57
	ld l,a			;6c58
	call v_doke		;6c59   ; DOKE &pY, DEEK(pPieza)
	ld hl,(0dadbh)		;6c5c   ; cualPieza: dos veces el numero del dibujo
	ld bc,07f9ch		;6c5f
	add hl,bc			;6c62
	ld a,(hl)			;6c63
	inc hl			;6c64
	ld h,(hl)			;6c65
	ld l,a			;6c66
	ld bc,0bdbdh		;6c67
	add hl,bc			;6c6a
	ld (0dadfh),hl		;6c6b   ; pDibujoPieza = DEEK(cualPieza + 0x7F9C) + 0xBDBD
	ld hl,(0da23h)		;6c6e   ; a la tabla de choques: clase, Y, X, alto y ancho
	ex de,hl			;6c71
	ld a,(0dad9h)		;6c72   ; clasePieza: su clase, o como se repite
	ld (de),a			;6c75   ; POKE pChoques, clasePieza
	ld hl,(0da23h)		;6c76   ; pChoques: donde sigue la tabla de choques
	ld bc,00001h		;6c79
	add hl,bc			;6c7c
	ex de,hl			;6c7d
	ld hl,(0dacdh)		;6c7e   ; pPieza: la pieza que se pone
	ld a,(hl)			;6c81
	inc hl			;6c82
	ld h,(hl)			;6c83
	ld l,a			;6c84
	call v_doke		;6c85   ; DOKE pChoques + 1, DEEK(pPieza)
	ld hl,(0da23h)		;6c88   ; pChoques: donde sigue la tabla de choques
	ld bc,00003h		;6c8b
	add hl,bc			;6c8e
	ex de,hl			;6c8f
	ld hl,(0dadfh)		;6c90   ; pDibujoPieza: su dibujo
	ld a,(hl)			;6c93
	inc hl			;6c94
	ld h,(hl)			;6c95
	ld l,a			;6c96
	call v_doke		;6c97   ; DOKE pChoques + 3, DEEK(pDibujoPieza)
	ld hl,(0da23h)		;6c9a   ; pChoques: donde sigue la tabla de choques
	ld bc,00005h		;6c9d
	add hl,bc			;6ca0
	ld (0da23h),hl		;6ca1   ; pChoques = pChoques + 5
	ld a,(0dad9h)		;6ca4   ; clasePieza: su clase, o como se repite
	ld e,a			;6ca7
	ld a,009h		;6ca8
	cp e			;6caa
	jp nz,monta_pieza_color		;6cab   ; IF clasePieza <> 9 GOTO monta_pieza_color
	ld hl,(0da23h)		;6cae   ; la mina: una caja mas pequena que su dibujo
	ld bc,00004h		;6cb1
	xor a			;6cb4
	sbc hl,bc		;6cb5
	ex de,hl			;6cb7
	ld hl,(0dacdh)		;6cb8   ; pPieza: la pieza que se pone
	ld a,(hl)			;6cbb
	ld c,003h		;6cbc
	add a,c			;6cbe
	ld (de),a			;6cbf   ; POKE pChoques - 4, PEEK(pPieza) + 3
	inc de			;6cc0
	ld hl,(0dacdh)		;6cc1   ; pPieza: la pieza que se pone
	ld bc,00001h		;6cc4
	add hl,bc			;6cc7
	ld a,(hl)			;6cc8
	ld c,001h		;6cc9
	add a,c			;6ccb
	ld (de),a			;6ccc   ; POKE pChoques - 4 + 1, PEEK(pPieza + 1) + 1
	inc de			;6ccd
	ld a,005h		;6cce
	ld (de),a			;6cd0   ; POKE pChoques - 4 + 2, 5
	inc de			;6cd1
	ld a,002h		;6cd2
	ld (de),a			;6cd4   ; POKE pChoques - 4 + 3, 2
monta_pieza_color:
	ld hl,(0dad5h)		;6cd5   ; pColores: los colores de las piezas
	ld a,(hl)			;6cd8
	ld (0da33h),a		;6cd9   ; azar = PEEK(pColores)
	ld hl,0d1bch		;6cdc   ; color: el color con el que se pinta
	ex de,hl			;6cdf
	ld a,(0da33h)		;6ce0   ; azar: un byte al azar
	ld (de),a			;6ce3   ; POKE 0xD1BC (color), azar
	ld hl,(0dadfh)		;6ce4   ; pDibujoPieza: su dibujo
	ld (0d09ah),hl		;6ce7   ; pDibujo = pDibujoPieza
	call pinta		;6cea   ; GOSUB pinta
	ld hl,(0dad5h)		;6ced   ; pColores: los colores de las piezas
	ld bc,00001h		;6cf0
	add hl,bc			;6cf3
	ld (0dad5h),hl		;6cf4   ; pColores = pColores + 1
	ld a,(0da33h)		;6cf7   ; azar: un byte al azar
	ld e,a			;6cfa
	ld a,078h		;6cfb
	cp e			;6cfd
	jp nc,monta_pieza_repite		;6cfe   ; IF azar <= 120 GOTO monta_pieza_repite
	call tabla_de_color		;6d01   ; GOSUB tabla_de_color; un color de mas de 120 es el numero de una tabla: un atributo por caracter
	call colorea_pieza		;6d04   ; GOSUB colorea_pieza
monta_pieza_repite:
	ld hl,(0dad9h)		;6d07   ; clasePieza: su clase, o como se repite
	ex de,hl			;6d0a
	ld hl,000fbh		;6d0b
	xor a			;6d0e
	sbc hl,de		;6d0f
	jp nc,monta_pieza_sigue		;6d11   ; IF clasePieza <= 251 GOTO monta_pieza_sigue
	ld hl,(0dacdh)		;6d14   ; pPieza: la pieza que se pone
	ld bc,00004h		;6d17
	add hl,bc			;6d1a
	ld a,(hl)			;6d1b
	ld (0dae1h),a		;6d1c   ; veces = PEEK(pPieza + 4)
	ld a,006h		;6d1f
	ld (0dad7h),a		;6d21   ; largoPieza = 6
	ld hl,(0da23h)		;6d24   ; pChoques: donde sigue la tabla de choques
	ld bc,00005h		;6d27
	xor a			;6d2a
	sbc hl,bc		;6d2b
	ex de,hl			;6d2d
	ld hl,(0dacdh)		;6d2e   ; pPieza: la pieza que se pone
	ld bc,00005h		;6d31
	add hl,bc			;6d34
	ld a,(hl)			;6d35
	ld (de),a			;6d36   ; POKE pChoques - 5, PEEK(pPieza + 5)
	call repite_pieza		;6d37   ; GOSUB repite_pieza
monta_pieza_sigue:
	ld hl,(0dacdh)		;6d3a   ; pPieza: la pieza que se pone
	ld bc,(0dad7h)		;6d3d   ; largoPieza: los bytes de esta pieza
	add hl,bc			;6d41
	ld bc,00001h		;6d42
	xor a			;6d45
	sbc hl,bc		;6d46
	ld a,(hl)			;6d48
	ld e,a			;6d49
	ld a,000h		;6d4a
	cp e			;6d4c
	jp nz,monta_pieza_sigue_1		;6d4d   ; IF PEEK(pPieza + largoPieza - 1) <> 0 GOTO monta_pieza_sigue_1
	ld hl,(0da23h)		;6d50   ; pChoques: donde sigue la tabla de choques
	ld bc,00005h		;6d53
	xor a			;6d56
	sbc hl,bc		;6d57
	ld (0da23h),hl		;6d59   ; pChoques = pChoques - 5
monta_pieza_sigue_1:
	ld hl,(0dacdh)		;6d5c   ; pPieza: la pieza que se pone
	ld bc,(0dad7h)		;6d5f   ; largoPieza: los bytes de esta pieza
	add hl,bc			;6d63
	ld (0dacdh),hl		;6d64   ; pPieza = pPieza + largoPieza
	jp monta_pieza		;6d67   ; GOTO monta_pieza
tabla_de_color:
	ld hl,(0da33h)		;6d6a   ; azar: un byte al azar
	ld bc,00080h		;6d6d
	xor a			;6d70
	sbc hl,bc		;6d71
	ld bc,0a893h		;6d73
	add hl,bc			;6d76
	ld l,(hl)			;6d77
	ld h,000h		;6d78
	ld bc,07f04h		;6d7a
	add hl,bc			;6d7d
	ld (0dae3h),hl		;6d7e   ; pColorPieza = PEEK(azar - 128 + 0xA893) + 0x7F04
	ret			;6d81   ; RETURN
colorea_pieza:
	ld hl,(0d09ah)		;6d82   ; pDibujo: el puntero: dibujo, tabla de choques o sonido
	ld (0dae5h),hl		;6d85   ; guardaPuntero = pDibujo
	ld hl,(0d098h)		;6d88   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ld (0dae7h),hl		;6d8b   ; guardaSitio = pY
	ld hl,0d098h		;6d8e   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;6d91
	ld hl,0d098h		;6d92   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ld a,(hl)			;6d95
	ld c,008h		;6d96
	call v_divide_byte		;6d98
	ld (de),a			;6d9b   ; POKE 0xD098 (pY), pY / 8
	ld hl,0d098h		;6d9c   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ld bc,00001h		;6d9f
	add hl,bc			;6da2
	ex de,hl			;6da3
	ld hl,0d098h		;6da4   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ld bc,00001h		;6da7
	add hl,bc			;6daa
	ld a,(hl)			;6dab
	ld c,002h		;6dac
	call v_divide_byte		;6dae
	ld c,001h		;6db1
	add a,c			;6db3
	ld (de),a			;6db4   ; POKE 0xD099 (pX), pX / 2 + 1
	ld hl,(0dae3h)		;6db5   ; pColorPieza: su tabla de colores
	ld (0d09ah),hl		;6db8   ; pDibujo = pColorPieza
	call colorea		;6dbb   ; GOSUB colorea
	ld hl,(0dae7h)		;6dbe   ; guardaSitio: mientras se pintan los colores
	ld (0d098h),hl		;6dc1   ; pY = guardaSitio
	ld hl,(0dae5h)		;6dc4   ; guardaPuntero: mientras se pintan los colores
	ld (0d09ah),hl		;6dc7   ; pDibujo = guardaPuntero
	ret			;6dca   ; RETURN

; ----------------------------------------------------------------------
; 0xFC, hacia la derecha; 0xFD, hacia la derecha y cambiando al dibujo siguiente; 0xFE, hacia abajo; 0xFF, hacia abajo y cambiando
; ----------------------------------------------------------------------
repite_pieza:
	ld hl,00001h		;6dcb
	ld (0d0aeh),hl		;6dce   ; L = 1
	ld hl,(0dae1h)		;6dd1   ; veces: cuantas veces se repite
	ld bc,00001h		;6dd4
	xor a			;6dd7
	sbc hl,bc		;6dd8
	inc hl			;6dda
	ld (0d0e2h),hl		;6ddb   ; finL = veces - 1 + 1
repite_una:
	ld hl,(0dadfh)		;6dde   ; pDibujoPieza: su dibujo
	ld bc,00001h		;6de1
	add hl,bc			;6de4
	ld a,(hl)			;6de5
	ld (0dae9h),a		;6de6   ; piezaAncho = PEEK(pDibujoPieza + 1)
	ld hl,(0dadfh)		;6de9   ; pDibujoPieza: su dibujo
	ld a,(hl)			;6dec
	ld (0daebh),a		;6ded   ; piezaAlto = PEEK(pDibujoPieza)
	ld hl,(0dae9h)		;6df0   ; piezaAncho: su ancho
	ld bc,(0daebh)		;6df3   ; piezaAlto: su alto
	call v_multiplica		;6df7
	ld bc,00002h		;6dfa
	add hl,bc			;6dfd
	ld (0daedh),hl		;6dfe   ; piezaBytes = piezaAncho * piezaAlto + 2
	ld a,(0dad9h)		;6e01   ; clasePieza: su clase, o como se repite
	ld e,a			;6e04
	ld a,0fch		;6e05
	cp e			;6e07
	jp nz,repite_una_1		;6e08   ; IF clasePieza <> 252 GOTO repite_una_1
	ld hl,0d098h		;6e0b   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ld bc,00001h		;6e0e
	add hl,bc			;6e11
	ex de,hl			;6e12
	ld hl,0d098h		;6e13   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ld bc,00001h		;6e16
	add hl,bc			;6e19
	ld a,(hl)			;6e1a
	ld hl,0dae9h		;6e1b   ; piezaAncho: su ancho
	ld c,(hl)			;6e1e
	add a,c			;6e1f
	ld (de),a			;6e20   ; POKE 0xD099 (pX), pX + piezaAncho
	ld hl,(0da23h)		;6e21   ; pChoques: donde sigue la tabla de choques
	ld bc,00001h		;6e24
	xor a			;6e27
	sbc hl,bc		;6e28
	ex de,hl			;6e2a
	ld a,(0dae1h)		;6e2b   ; veces: cuantas veces se repite
	ld hl,0dae9h		;6e2e   ; piezaAncho: su ancho
	ld c,(hl)			;6e31
	call v_multiplica_byte		;6e32
	ld (de),a			;6e35   ; POKE pChoques - 1, veces * piezaAncho
repite_una_1:
	ld a,(0dad9h)		;6e36   ; clasePieza: su clase, o como se repite
	ld e,a			;6e39
	ld a,0fdh		;6e3a
	cp e			;6e3c
	jp nz,repite_una_2		;6e3d   ; IF clasePieza <> 253 GOTO repite_una_2
	ld hl,0d098h		;6e40   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ld bc,00001h		;6e43
	add hl,bc			;6e46
	ex de,hl			;6e47
	ld hl,0d098h		;6e48   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ld bc,00001h		;6e4b
	add hl,bc			;6e4e
	ld a,(hl)			;6e4f
	ld hl,0dae9h		;6e50   ; piezaAncho: su ancho
	ld c,(hl)			;6e53
	add a,c			;6e54
	ld (de),a			;6e55   ; POKE 0xD099 (pX), pX + piezaAncho
	ld hl,(0dadfh)		;6e56   ; pDibujoPieza: su dibujo
	ld bc,(0daedh)		;6e59   ; piezaBytes: lo que ocupa su dibujo
	add hl,bc			;6e5d
	ld (0dadfh),hl		;6e5e   ; pDibujoPieza = pDibujoPieza + piezaBytes
	ld hl,(0da23h)		;6e61   ; pChoques: donde sigue la tabla de choques
	ld bc,00001h		;6e64
	xor a			;6e67
	sbc hl,bc		;6e68
	ex de,hl			;6e6a
	ld a,(0dae1h)		;6e6b   ; veces: cuantas veces se repite
	ld hl,0dae9h		;6e6e   ; piezaAncho: su ancho
	ld c,(hl)			;6e71
	call v_multiplica_byte		;6e72
	ld (de),a			;6e75   ; POKE pChoques - 1, veces * piezaAncho
repite_una_2:
	ld a,(0dad9h)		;6e76   ; clasePieza: su clase, o como se repite
	ld e,a			;6e79
	ld a,0feh		;6e7a
	cp e			;6e7c
	jp nz,repite_una_3		;6e7d   ; IF clasePieza <> 254 GOTO repite_una_3
	ld hl,0d098h		;6e80   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;6e83
	ld hl,0d098h		;6e84   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ld a,(hl)			;6e87
	ld hl,0daebh		;6e88   ; piezaAlto: su alto
	ld c,(hl)			;6e8b
	add a,c			;6e8c
	ld (de),a			;6e8d   ; POKE 0xD098 (pY), pY + piezaAlto
	ld hl,(0da23h)		;6e8e   ; pChoques: donde sigue la tabla de choques
	ld bc,00002h		;6e91
	xor a			;6e94
	sbc hl,bc		;6e95
	ex de,hl			;6e97
	ld a,(0dae1h)		;6e98   ; veces: cuantas veces se repite
	ld hl,0daebh		;6e9b   ; piezaAlto: su alto
	ld c,(hl)			;6e9e
	call v_multiplica_byte		;6e9f
	ld (de),a			;6ea2   ; POKE pChoques - 2, veces * piezaAlto
repite_una_3:
	ld a,(0dad9h)		;6ea3   ; clasePieza: su clase, o como se repite
	ld e,a			;6ea6
	ld a,0ffh		;6ea7
	cp e			;6ea9
	jp nz,repite_una_4		;6eaa   ; IF clasePieza <> 255 GOTO repite_una_4
	ld hl,0d098h		;6ead   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ex de,hl			;6eb0
	ld hl,0d098h		;6eb1   ; pY: la Y del dibujo o del choque (en lineas), el valor de VPOKE o el canal de sonido
	ld a,(hl)			;6eb4
	ld hl,0daebh		;6eb5   ; piezaAlto: su alto
	ld c,(hl)			;6eb8
	add a,c			;6eb9
	ld (de),a			;6eba   ; POKE 0xD098 (pY), pY + piezaAlto
	ld hl,(0dadfh)		;6ebb   ; pDibujoPieza: su dibujo
	ld bc,(0daedh)		;6ebe   ; piezaBytes: lo que ocupa su dibujo
	add hl,bc			;6ec2
	ld (0dadfh),hl		;6ec3   ; pDibujoPieza = pDibujoPieza + piezaBytes
repite_una_4:
	ld hl,(0dadfh)		;6ec6   ; pDibujoPieza: su dibujo
	ld (0d09ah),hl		;6ec9   ; pDibujo = pDibujoPieza
	call pinta		;6ecc   ; GOSUB pinta
	ld a,(0da33h)		;6ecf   ; azar: un byte al azar
	ld e,a			;6ed2
	ld a,078h		;6ed3
	cp e			;6ed5
	jp nc,repite_una_5		;6ed6   ; IF azar <= 120 GOTO repite_una_5
	call colorea_pieza		;6ed9   ; GOSUB colorea_pieza
repite_una_5:
	ld hl,(0d0aeh)		;6edc   ; L: la variable L
	inc hl			;6edf
	ld (0d0aeh),hl		;6ee0   ; L = L + 1
	ld de,(0d0e2h)		;6ee3   ; finL: el de L
	xor a			;6ee7
	sbc hl,de		;6ee8
	jp c,repite_una		;6eea   ; IF L < finL GOTO repite_una
	ret			;6eed   ; RETURN

; ----------------------------------------------------------------------
; DATOS resto_6eee: El final de otra version del programa (el jp 0xD178 de
;   volver al BASIC) y un trozo de dibujo
;   0x6eee..0x6f5c  (110 bytes)
DATA_resto_6eee:
	defb 0c9h,0c3h,078h,0d1h,0aeh,0d0h,023h,022h,0aeh,0d0h,0edh,05bh,0e2h,0d0h,0afh,0edh	; 6eee  ..x...#"...[....
	defb 052h,0dah,0f3h,06dh,0c9h,0c9h,0c3h,078h,0d1h,02ah,000h,03fh,002h,019h,000h,0e0h	; 6efe  R..m...x.*.?....
	defb 000h,03fh,00eh,0efh,000h,0c0h,000h,03fh,009h,0eeh,000h,0c0h,000h,07fh,00bh,051h	; 6f0e  .?.....?.......Q
	defb 000h,0c0h,000h,03fh,007h,0bfh,080h,0e0h,000h,01bh,007h,07bh,080h,0e0h,000h,000h	; 6f1e  ...?.......{....
	defb 00eh,048h,004h,0c0h,000h,000h,007h,0b7h,0ffh,0e0h,000h,000h,001h,0ach,0b0h,0e0h	; 6f2e  .H..............
	defb 000h,000h,004h,01bh,080h,0e0h,000h,000h,005h,07ah,000h,0e0h,000h,00fh,003h,075h	; 6f3e  .........z.....u
	defb 000h,0f0h,000h,03fh,000h,02dh,000h,0f8h,000h,03fh,000h,05eh,018h,02eh	; 6f4e  ...?.-...?.^..

; ======================================================================
; CODIGO 0x6f5c..0x6f60  (4 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL SONIDO ===== Tres voces, cada una con su ficha de ocho bytes y su efecto. La interrupcion las lleva; no hay ninguna musica
; ----------------------------------------------------------------------
s_empieza:
	jr $+7		;6f5c
s_toca:
	jr $+49		;6f5e

; ----------------------------------------------------------------------
; DATOS sonidoVars: Con un 1, el efecto que suena no se corta; cuadros por
;   paso; y la copia del registro 7
;   0x6f60..0x6f63  (3 bytes)
DATA_6F60:
	defb 000h,005h,0b8h	; 6f60

; ======================================================================
; CODIGO 0x6f63..0x7069  (262 bytes)
; ======================================================================


suena_empieza:
	di			;6f63
	xor a			;6f64
	ld (07069h),a		;6f65   ; ninguna voz en marcha
	ld (07071h),a		;6f68
	ld (07079h),a		;6f6b
	ld a,0b8h		;6f6e   ; los tonos abiertos y los ruidos cerrados
	ld (06f62h),a		;6f70
	ld hl,suena_interrupcion		;6f73   ; la interrupcion llamara a 0x6FD9
suena_empieza_1:
	di			;6f76
	ld (0d49bh),hl		;6f77   ; a rutinaSonido: lo que llama la interrupcion
	ld a,007h		;6f7a   ; registro 7, el mezclador
	ld c,0b8h		;6f7c   ; tonos abiertos y ruidos cerrados
	call psg		;6f7e
	ld a,006h		;6f81   ; el registro 6, lo grave del ruido
	ld c,01fh		;6f83   ; al maximo
	call psg		;6f85
	jr suena_inicio		;6f88
suena_calla:
	ld hl,0d4ach		;6f8a   ; pondria en la interrupcion el ret de 0xD4AC; aqui no llega nadie
	jr suena_empieza_1		;6f8d

; ----------------------------------------------------------------------
; Toca el efecto de 0xD09A en la voz de 0xD098: 0, 1 o 2
; ----------------------------------------------------------------------
suena:
	ld a,(0d098h)		;6f8f   ; la Y, o el valor
	cp 001h		;6f92
	jr z,suena_voz_b		;6f94   ; es la 1
	jr c,suena_1		;6f96   ; es la 0
	ld iy,07079h		;6f98   ; la tercera voz
	jr suena_pon		;6f9c
suena_1:
	ld iy,07069h		;6f9e   ; la primera
	jr suena_pon		;6fa2
suena_voz_b:
	ld iy,07071h		;6fa4   ; la segunda
suena_pon:
	ld a,(06f60h)		;6fa8   ; que no se corte?
	or a			;6fab
	jr z,suena_ya		;6fac
	call voz_con_efecto		;6fae
	ret nz			;6fb1   ; y se vuelve sin tocar nada
suena_ya:
	ld hl,(0d09ah)		;6fb2   ; el puntero
	di			;6fb5
	ld (iy+000h),001h		;6fb6   ; en marcha
	ld (iy+001h),000h		;6fba   ; sin espera
	ld (iy+002h),l		;6fbe   ; por donde va
	ld (iy+003h),h		;6fc1   ; a por donde va el efecto
	ei			;6fc4
	ret			;6fc5
suena_inicio:
	call 00090h		;6fc6   ; BIOS GICINI - Initialises PSG and sets initial value for the PLAY statement | GICINI
	ei			;6fc9
	ret			;6fca
silencio:
	ld c,000h		;6fcb   ; no llega nadie
	jp psg		;6fcd
voz_con_efecto:
	ld l,(iy+002h)		;6fd0   ; por donde va el efecto
	ld h,(iy+003h)		;6fd3   ; por donde va el efecto
	ld a,h			;6fd6
	or l			;6fd7
	ret			;6fd8

; ----------------------------------------------------------------------
; Una vez por cuadro. Cada paso del efecto son dos bytes: el volumen (bits 4-7), 1 si ademas del tono lleva ruido (bit 2), los dos bits
; altos del periodo (0-1) y los ocho bajos; 0xFF acaba. Las mascaras del ruido (0x706D) estan cruzadas: la primera voz abre el ruido del
; canal C y la tercera el del A; solo la segunda abre el suyo. La mina de la segunda parte pide un efecto con ruido en la primera voz, y ese ruido no se oye
; ----------------------------------------------------------------------
suena_interrupcion:
	ld iy,07069h		;6fd9
	ld b,003h		;6fdd   ; tres voces
suena_una:
	push bc			;6fdf
	ld a,(iy+000h)		;6fe0   ; en marcha?
	or a			;6fe3
	jr z,suena_otra		;6fe4   ; nada: la voz siguiente
	ld a,(iy+001h)		;6fe6   ; cuadros que faltan
	or a			;6fe9
	jr z,suena_paso		;6fea
	dec (iy+001h)		;6fec   ; la espera
	jr suena_otra		;6fef   ; todavia no le toca
suena_paso:
	ld a,(06f61h)		;6ff1   ; el ritmo
	ld (iy+001h),a		;6ff4   ; a la espera
	ld l,(iy+002h)		;6ff7   ; por donde va
	ld h,(iy+003h)		;6ffa   ; por donde va el efecto
	ld a,(hl)			;6ffd   ; el primer byte del paso
	cp 0ffh		;6ffe   ; fin del efecto?
	jr nz,suena_ruido		;7000   ; no
	ld (iy+000h),000h		;7002   ; a en marcha
	ld a,(06f62h)		;7006
	or (iy+005h)		;7009   ; cierra su ruido en el mezclador
	ld c,a			;700c
	ld (06f62h),a		;700d
	ld a,007h		;7010
	call psg		;7012
	ld c,000h		;7015   ; y volumen 0
	jr suena_escribe_1		;7017
suena_ruido:
	ld d,a			;7019
	ld a,(06f62h)		;701a
	bit 2,d		;701d   ; bit 2: con ruido?
	jr z,suena_sin_ruido		;701f   ; no
	and (iy+004h)		;7021   ; si: lo abre
	jr suena_escribe		;7024
suena_sin_ruido:
	or (iy+005h)		;7026   ; lo cierra
suena_escribe:
	ld c,a			;7029
	ld (06f62h),a		;702a
	ld a,007h		;702d
	call psg		;702f   ; al registro 7
	inc hl			;7032
	ld c,(hl)			;7033   ; el byte bajo del periodo
	inc hl			;7034
	ld (iy+002h),l		;7035   ; a por donde va el efecto
	ld (iy+003h),h		;7038   ; a por donde va el efecto
	ld a,(iy+006h)		;703b   ; el registro de esa voz
	push af			;703e
	call psg		;703f   ; lo grave, los ocho bits bajos
	ld a,d			;7042
	and 003h		;7043   ; los dos bits altos
	ld c,a			;7045
	pop af			;7046
	inc a			;7047
	call psg		;7048   ; y los dos altos, en el registro siguiente
	ld c,d			;704b
	srl c		;704c
	srl c		;704e   ; el volumen
	srl c		;7050
	srl c		;7052   ; el volumen, en los cuatro bits de arriba
suena_escribe_1:
	call psg_volumen		;7054
suena_otra:
	ld de,00008h		;7057   ; la voz siguiente
	add iy,de		;705a
	pop bc			;705c
	djnz suena_una		;705d   ; las tres voces
	ret			;705f
psg_volumen:
	ld a,(iy+007h)		;7060   ; el registro del volumen de esa voz
psg:
	ld e,c			;7063
	call 00093h		;7064   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	di			;7067
	ret			;7068

; ----------------------------------------------------------------------
; DATOS voces: Las tres voces, de ocho bytes: en marcha, espera, por donde va,
;   mascaras del ruido, registro del periodo y del volumen
;   0x7069..0x7081  (24 bytes)
DATA_voces:
	defb 000h,000h,000h,000h,098h,0a0h,000h,008h	; 7069  ........
	defb 000h,000h,000h,000h,0a8h,090h,002h,009h	; 7071  ........
	defb 000h,000h,000h,000h,0b0h,088h,004h,00ah	; 7079  ........

; ----------------------------------------------------------------------
; DATOS efectoCoger: Efecto: coger el traje, la estatua de la pantalla 12 y el
;   final
;   0x7081..0x70b3  (50 bytes)
DATA_efectoCoger:
	defb 0f0h,02ch,0f0h,02eh,0f0h,030h,0f0h,032h,0e0h,02ch,0e0h,02eh,0e0h,030h,0e0h,032h	; 7081  .,...0.2.,...0.2
	defb 0c0h,02ch,0c0h,02eh,0c0h,030h,0c0h,032h,0a0h,02ch,0a0h,02eh,0a0h,030h,0a0h,032h	; 7091  .,...0.2.,...0.2
	defb 080h,02ch,080h,02eh,080h,030h,080h,032h,060h,02ch,060h,02eh,060h,030h,000h,000h	; 70a1  .,...0.2`,`.`0..
	defb 0ffh,000h	; 70b1

; ----------------------------------------------------------------------
; DATOS efectoPasos: Efecto: los pasos del zancudo
;   0x70b3..0x70c7  (20 bytes)
DATA_efectoPasos:
	defb 000h,041h,0f0h,046h,0d0h,03ch,0a0h,032h,080h,028h,070h,01eh,060h,014h,050h,00ah	; 70b3  .A.F.<.2.(p.`.P.
	defb 000h,000h,0ffh,000h	; 70c3

; ----------------------------------------------------------------------
; DATOS efectoGranada: Efecto: lanzar una granada y elegir tecla
;   0x70c7..0x70f9  (50 bytes)
DATA_efectoGranada:
	defb 0e0h,07dh,0c0h,078h,0e0h,073h,0c0h,06eh,0a0h,069h,0c0h,064h,0e0h,07dh,0c0h,078h	; 70c7  .}.x.s.n.i.d.}.x
	defb 0e0h,073h,0c0h,06eh,0a0h,069h,0c0h,064h,0e0h,05fh,0c0h,05ah,0a0h,055h,080h,050h	; 70d7  .s.n.i.d._.Z.U.P
	defb 0a0h,04bh,0c0h,046h,0e0h,041h,0c0h,03ch,0a0h,037h,080h,032h,060h,02dh,000h,000h	; 70e7  .K.F.A.<.7.2`-..
	defb 0ffh,000h	; 70f7

; ----------------------------------------------------------------------
; DATOS efectoSinUso: Un efecto que esta igual en las dos partes; ninguna de
;   las dos pide su direccion
;   0x70f9..0x7117  (30 bytes)
DATA_efectoSinUso:
	defb 0a4h,034h,0a4h,038h,094h,03ch,094h,040h,084h,044h,084h,048h,074h,04ch,074h,050h	; 70f9  .4.8.<.@.D.HtLtP
	defb 064h,050h,054h,054h,045h,020h,035h,024h,000h,000h,0ffh,000h,000h,000h	; 7109  dPTTE 5$......

; ----------------------------------------------------------------------
; DATOS efectoMina: Efecto: la mina
;   0x7117..0x7135  (30 bytes)
DATA_efectoMina:
	defb 0e5h,090h,0f5h,0f4h,0e5h,0d6h,0d5h,0b8h,0c5h,09ah,0b5h,07ch,0a5h,05eh,095h,040h	; 7117  ...........|.^.@
	defb 085h,022h,075h,004h,064h,0e6h,044h,0e6h,024h,0e6h,000h,000h,0ffh,000h	; 7127  ."u.d.D.$.....

; ----------------------------------------------------------------------
; DATOS efectoDisparo: Efecto: el disparo
;   0x7135..0x715d  (40 bytes)
DATA_efectoDisparo:
	defb 0d0h,021h,0d0h,031h,0d0h,018h,0c0h,024h,0c0h,01eh,0c0h,025h,0b0h,029h,0b0h,01dh	; 7135  .!.1...$...%.)..
	defb 0b0h,024h,0a0h,028h,0a0h,017h,0a0h,01ah,090h,028h,090h,01ah,090h,01ch,080h,01fh	; 7145  .$.(.....(......
	defb 070h,02ah,060h,025h,000h,000h,0ffh,000h	; 7155  p*`%....

; ----------------------------------------------------------------------
; DATOS efectoTiroJefe: Efecto: dispara el ultimo enemigo
;   0x715d..0x7171  (20 bytes)
DATA_efectoTiroJefe:
	defb 0a7h,0e8h,0d5h,0dch,0fdh,0c4h,0e4h,001h,0d4h,002h,0c4h,003h,0b4h,004h,000h,000h	; 715d  ................
	defb 0ffh,000h,000h,000h	; 716d

; ----------------------------------------------------------------------
; DATOS efectoTiro: Efecto: dispara un enemigo, y coger energia
;   0x7171..0x718f  (30 bytes)
DATA_efectoTiro:
	defb 0f0h,014h,0e0h,016h,0d0h,018h,0c0h,01ah,0e0h,01ch,0d0h,01eh,0c0h,020h,0b0h,022h	; 7171  ............. ."
	defb 0a0h,024h,090h,020h,080h,01ch,070h,018h,000h,000h,0ffh,000h,000h,000h	; 7181  .$. ..p.......

; ----------------------------------------------------------------------
; DATOS efectoExplosion: Efecto: un enemigo que muere, una bala que da y morir
;   0x718f..0x71c6  (55 bytes)
DATA_efectoExplosion:
	defb 057h,084h,067h,03eh,076h,0f8h,086h,0b2h,096h,06ch,0a6h,026h,0b5h,0e0h,0c5h,09ah	; 718f  W.g>v....l.&....
	defb 0d5h,054h,0e5h,00eh,0f4h,0c8h,0e4h,0e6h,0d5h,004h,0c5h,022h,0b5h,040h,0a5h,05eh	; 719f  .T.........".@.^
	defb 095h,07ch,085h,09ah,075h,0b8h,065h,0d6h,055h,0f4h,046h,012h,036h,030h,026h,04eh	; 71af  .|..u.e.U.F.60&N
	defb 016h,06ch,000h,000h,0ffh,000h,000h	; 71bf

; ----------------------------------------------------------------------
; DATOS piezasPantallas: Las piezas de las veintitres pantallas, seguidas.
;   Cuatro bytes (Y, X, dos veces el numero del dibujo, clase) o seis si se
;   repite
;   0x71c6..0x7a08  (2114 bytes)
DATA_piezasPantallas:
	defb 000h,0feh,026h,0feh,00dh,001h,01ah,0f4h,000h,000h,008h,020h,000h,000h,000h,00eh	; 71c6  ..&........ ....
	defb 006h,0feh,003h,000h,000h,01ch,006h,0feh,003h,000h,000h,02eh,006h,0feh,003h,000h	; 71d6  ................
	defb 000h,034h,006h,0feh,003h,000h,000h,02ah,004h,0feh,003h,000h,000h,006h,004h,0feh	; 71e6  .4.....*........
	defb 003h,000h,000h,016h,004h,0feh,003h,000h,058h,012h,016h,000h,050h,016h,018h,0fdh	; 71f6  ........X...P...
	defb 005h,000h,050h,024h,01ah,0fdh,004h,000h,048h,01ah,026h,000h,048h,020h,028h,000h	; 7206  ..P$....H.&.H (.
	defb 038h,028h,010h,0fch,006h,000h,038h,02ch,00eh,000h,038h,036h,00eh,000h,038h,024h	; 7216  8(....8,..86..8$
	defb 012h,000h,030h,027h,008h,0fch,003h,001h,030h,028h,00ah,0fch,003h,000h,050h,01ch	; 7226  ..0'....0(....P.
	defb 04ch,0fch,001h,000h,068h,000h,00ah,0fch,008h,001h,000h,012h,000h,000h,000h,004h	; 7236  L...h...........
	defb 006h,0feh,001h,000h,000h,032h,006h,0feh,001h,000h,030h,0f0h,008h,0fch,002h,001h	; 7246  .....2....0.....
	defb 000h,022h,004h,0feh,001h,000h,000h,02ah,004h,0feh,001h,000h,000h,00ah,004h,0feh	; 7256  .".....*........
	defb 001h,000h,000h,016h,004h,0feh,001h,000h,000h,038h,002h,0feh,001h,000h,038h,000h	; 7266  .........8....8.
	defb 010h,0fch,00fh,000h,038h,004h,00eh,000h,038h,00ch,00eh,0fch,001h,000h,038h,01ah	; 7276  ....8...8.....8.
	defb 00eh,0fch,001h,000h,038h,030h,00eh,0fch,002h,000h,038h,028h,00eh,000h,068h,000h	; 7286  ....80....8(..h.
	defb 008h,0fch,003h,001h,068h,018h,00ch,0fch,004h,000h,068h,038h,008h,0fch,001h,001h	; 7296  ....h.....h8....
	defb 030h,000h,008h,0fch,009h,001h,030h,000h,00ah,0fch,008h,000h,028h,00eh,014h,0feh	; 72a6  0.....0.....(...
	defb 004h,008h,068h,0fah,00ah,0fch,004h,000h,068h,0fah,00ah,0fch,004h,000h,068h,036h	; 72b6  ..h.....h.....h6
	defb 00ah,0fch,001h,000h,018h,01ah,000h,000h,000h,02ah,000h,000h,000h,0fch,002h,0feh	; 72c6  .........*......
	defb 001h,000h,030h,001h,008h,0fch,002h,001h,000h,030h,004h,0feh,003h,000h,000h,008h	; 72d6  ..0......0......
	defb 002h,0feh,002h,000h,000h,01eh,006h,0feh,003h,000h,000h,02ch,006h,0feh,003h,000h	; 72e6  ...........,....
	defb 000h,038h,006h,0feh,003h,000h,000h,024h,002h,0feh,003h,000h,050h,012h,018h,0fdh	; 72f6  .8.....$....P...
	defb 005h,000h,050h,020h,01ah,0fdh,004h,000h,050h,028h,01eh,000h,050h,02ah,01eh,0fdh	; 7306  ..P ....P(..P*..
	defb 003h,000h,058h,030h,024h,000h,048h,01ah,026h,000h,068h,000h,008h,001h,048h,01ch	; 7316  ..X0$.H.&.h...H.
	defb 028h,000h,048h,02ah,028h,000h,038h,000h,010h,0fch,005h,000h,038h,00ah,00eh,000h	; 7326  (.H*(.8.....8...
	defb 038h,014h,04ah,000h,030h,0fbh,008h,0fch,003h,001h,030h,0fdh,00ah,0fch,003h,000h	; 7336  8.J.0.....0.....
	defb 068h,014h,008h,0fch,002h,001h,068h,008h,00ch,000h,068h,010h,008h,0fch,006h,001h	; 7346  h.....h...h.....
	defb 068h,001h,00ah,000h,068h,00fh,00ah,0fch,006h,000h,018h,01ah,000h,000h,000h,030h	; 7356  h...h..........0
	defb 006h,0feh,003h,000h,000h,00ch,006h,0feh,003h,000h,000h,028h,004h,0feh,003h,000h	; 7366  ...........(....
	defb 01bh,040h,000h,000h,000h,034h,002h,0feh,003h,000h,000h,01ch,002h,0feh,003h,000h	; 7376  .@...4..........
	defb 000h,004h,002h,0feh,003h,000h,058h,01ah,016h,000h,050h,01eh,018h,0fdh,005h,000h	; 7386  ......X...P.....
	defb 050h,02ch,01ah,0fdh,004h,000h,050h,034h,01eh,0fdh,002h,000h,050h,038h,01ah,0fdh	; 7396  P,....P4....P8..
	defb 001h,000h,048h,022h,026h,000h,048h,02ch,028h,000h,048h,032h,028h,000h,068h,000h	; 73a6  ..H"&.H,(.H2(.h.
	defb 008h,0fch,009h,001h,068h,000h,00ah,0fch,008h,000h,000h,000h,006h,0feh,004h,000h	; 73b6  ....h...........
	defb 008h,004h,000h,000h,000h,01eh,004h,0feh,003h,000h,000h,008h,004h,0feh,003h,000h	; 73c6  ................
	defb 000h,00eh,002h,0feh,003h,000h,000h,000h,002h,0feh,003h,000h,000h,02ch,030h,0fch	; 73d6  .............,0.
	defb 002h,001h,068h,000h,008h,0fch,002h,001h,068h,010h,00ch,000h,068h,018h,008h,0fch	; 73e6  ..h.....h...h...
	defb 002h,001h,068h,028h,032h,0fch,003h,001h,050h,000h,01eh,0fdh,003h,000h,058h,006h	; 73f6  ..h(2...P.....X.
	defb 024h,000h,048h,004h,02ah,000h,068h,0f9h,00ah,0fch,003h,000h,068h,017h,00ah,0fch	; 7406  $.H.*.h.....h...
	defb 002h,000h,008h,032h,02eh,0feh,00ch,000h,018h,032h,02ch,000h,040h,032h,02ch,000h	; 7416  ...2.....2,.@2,.
	defb 008h,00eh,02eh,0feh,00ch,000h,010h,00eh,02ch,000h,040h,00eh,02ch,000h,000h,000h	; 7426  ........,.@.,...
	defb 030h,0fch,008h,000h,068h,000h,032h,0fch,009h,001h,018h,022h,03ah,000h,038h,02ch	; 7436  0...h.2....":.8,
	defb 036h,0feh,007h,000h,038h,032h,036h,0feh,007h,000h,060h,004h,038h,009h,060h,01eh	; 7446  6...826...`.8.`.
	defb 038h,009h,027h,040h,03ah,000h,000h,000h,030h,0fch,008h,000h,068h,000h,032h,0fch	; 7456  8.'@:...0...h.2.
	defb 009h,001h,008h,00ch,02eh,0feh,00ch,000h,008h,02ch,02eh,0feh,00ch,000h,020h,00ch	; 7466  .........,.... .
	defb 02ch,000h,048h,00ch,02ch,000h,018h,002h,03ah,000h,00fh,040h,03ah,000h,04fh,040h	; 7476  ,.H.,...:..@:.O@
	defb 03ah,000h,030h,02ch,02ch,000h,048h,010h,040h,000h,060h,024h,038h,009h,008h,02ah	; 7486  :.0,,.H.@.`$8..*
	defb 042h,000h,030h,028h,044h,000h,018h,01eh,03ah,000h,000h,000h,030h,0fch,008h,000h	; 7496  B.0(D...:...0...
	defb 068h,000h,032h,0fch,009h,001h,008h,00ch,02eh,0feh,00ch,000h,008h,034h,02eh,0feh	; 74a6  h.2..........4..
	defb 00ch,000h,030h,00ch,02ch,000h,050h,00ch,02ch,000h,018h,034h,02ch,000h,040h,034h	; 74b6  ..0.,.P.,..4,.@4
	defb 02ch,000h,010h,040h,03ah,000h,000h,026h,036h,0feh,00dh,000h,000h,02ch,036h,0feh	; 74c6  ,..@:..&6....,6.
	defb 00dh,000h,060h,016h,038h,009h,020h,01ch,03ah,000h,000h,000h,030h,0fch,008h,001h	; 74d6  ..`.8. .:...0...
	defb 068h,000h,032h,0fch,009h,001h,008h,039h,02eh,0feh,006h,001h,010h,039h,02ch,000h	; 74e6  h.2....9.....9,.
	defb 038h,039h,02ch,000h,048h,038h,03ch,00bh,048h,01ah,040h,000h,008h,028h,02eh,0feh	; 74f6  89,.H8<.H.@..(..
	defb 00ch,000h,018h,028h,02ch,000h,030h,028h,02ch,000h,050h,028h,02ch,000h,008h,008h	; 7506  ...(,.0(,.P(,...
	defb 02eh,0feh,00ch,000h,010h,008h,02ch,000h,030h,008h,02ch,000h,050h,008h,02ch,000h	; 7516  ......,.0.,.P.,.
	defb 010h,032h,03ah,000h,010h,018h,03ah,000h,000h,000h,030h,0fch,008h,000h,038h,000h	; 7526  .2:...:...0...8.
	defb 032h,0fch,008h,001h,068h,000h,032h,0fch,008h,001h,008h,0fch,02eh,0feh,00ch,001h	; 7536  2...h.2.........
	defb 018h,0fch,02ch,000h,048h,0fch,02ch,000h,000h,006h,036h,0feh,00dh,000h,000h,00ch	; 7546  ..,.H.,...6.....
	defb 036h,0feh,00dh,000h,010h,012h,03ah,000h,010h,02ah,03ah,000h,018h,022h,040h,000h	; 7556  6.....:..*:.."@.
	defb 030h,016h,038h,009h,060h,02ah,038h,009h,040h,018h,02eh,0feh,005h,000h,050h,018h	; 7566  0.8.`*8.@.....P.
	defb 02ch,000h,008h,034h,02eh,0feh,006h,000h,018h,034h,02ch,000h,000h,000h,030h,0fch	; 7576  ,..4.....4,...0.
	defb 008h,001h,038h,000h,032h,0fch,009h,001h,068h,000h,032h,0fch,009h,001h,008h,00ch	; 7586  ..8.2...h.2.....
	defb 02eh,0feh,006h,000h,008h,02ch,02eh,0feh,006h,000h,040h,01ch,02eh,0feh,005h,000h	; 7596  .....,....@.....
	defb 048h,01ch,02ch,000h,018h,00ch,02ch,000h,010h,02ch,02ch,000h,010h,040h,03ah,000h	; 75a6  H.,...,..,,..@:.
	defb 010h,040h,03ah,000h,038h,0f8h,008h,001h,000h,01ch,042h,000h,024h,01ah,044h,000h	; 75b6  .@:.8.....B.$.D.
	defb 048h,02ch,040h,000h,060h,00ah,038h,009h,000h,000h,030h,0fch,008h,001h,038h,000h	; 75c6  H,@.`.8...0...8.
	defb 032h,0fch,002h,001h,038h,01eh,032h,0fch,004h,001h,068h,000h,032h,0fch,009h,001h	; 75d6  2...8.2...h.2...
	defb 040h,026h,036h,0feh,006h,000h,040h,02ch,036h,0feh,006h,000h,008h,02ch,02eh,0feh	; 75e6  @&6...@,6....,..
	defb 006h,000h,018h,02ch,02ch,000h,040h,008h,02eh,0feh,005h,000h,048h,008h,02ch,000h	; 75f6  ...,,.@.....H.,.
	defb 010h,022h,03ah,000h,038h,0f8h,008h,001h,000h,000h,030h,0fch,008h,001h,008h,01eh	; 7606  .":.8.....0.....
	defb 046h,0fch,003h,000h,020h,01eh,046h,0fch,003h,000h,038h,01ah,032h,0fch,005h,001h	; 7616  F... .F...8.2...
	defb 008h,01ch,02eh,0feh,006h,000h,018h,01ch,02ch,000h,018h,030h,040h,003h,010h,028h	; 7626  ........,..0@..(
	defb 03ah,000h,030h,020h,038h,009h,040h,020h,046h,0fch,003h,000h,058h,020h,046h,0fch	; 7636  :.0 8.@ F...X F.
	defb 003h,000h,068h,000h,032h,0fch,009h,001h,040h,01ch,02eh,0feh,005h,000h,048h,01ch	; 7646  ..h.2...@.....H.
	defb 02ch,000h,048h,030h,040h,001h,038h,000h,032h,001h,038h,0f8h,032h,0fch,002h,001h	; 7656  ,.H0@.8.2.8.2...
	defb 010h,00eh,03ah,000h,000h,000h,030h,0fch,008h,001h,008h,0fch,02eh,0feh,00ch,001h	; 7666  ..:...0.........
	defb 010h,0fch,02ch,000h,028h,0fch,02ch,000h,048h,0fch,02ch,000h,068h,000h,032h,0fch	; 7676  ..,.(.,.H.,.h.2.
	defb 008h,001h,008h,028h,048h,0fch,001h,000h,020h,028h,048h,0fch,001h,000h,038h,028h	; 7686  ...(H... (H...8(
	defb 048h,0fch,001h,000h,050h,028h,048h,0fch,001h,000h,008h,024h,02eh,0feh,00ch,000h	; 7696  H...P(H....$....
	defb 018h,024h,02ch,000h,030h,024h,02ch,000h,050h,024h,02ch,000h,008h,01ch,042h,000h	; 76a6  .$,.0$,.P$,...B.
	defb 022h,01ch,042h,000h,049h,01ah,044h,00ah,018h,032h,03ah,000h,038h,006h,036h,0feh	; 76b6  ".B.I.D..2:.8.6.
	defb 007h,000h,038h,00ch,036h,0feh,007h,000h,000h,000h,030h,0fch,008h,000h,008h,000h	; 76c6  ..8.6.....0.....
	defb 048h,0fch,006h,000h,020h,000h,048h,0fch,006h,000h,038h,000h,048h,0fch,006h,000h	; 76d6  H... .H...8.H...
	defb 050h,000h,048h,0fch,006h,000h,068h,000h,032h,0fch,009h,001h,008h,00ch,02eh,0feh	; 76e6  P.H...h.2.......
	defb 00ch,000h,008h,02ch,02eh,0feh,00ch,000h,010h,00ch,02ch,000h,050h,00ch,02ch,000h	; 76f6  ...,......,.P.,.
	defb 030h,00ch,02ch,000h,018h,01eh,03ah,000h,018h,002h,03ah,000h,018h,02ch,02ch,000h	; 7706  0.,...:...:..,,.
	defb 040h,02ch,02ch,000h,060h,01eh,038h,009h,000h,000h,030h,0fch,008h,000h,068h,000h	; 7716  @,,.`.8...0...h.
	defb 032h,0fch,009h,001h,008h,000h,048h,0fch,006h,000h,020h,000h,048h,0fch,006h,000h	; 7726  2.....H... .H...
	defb 038h,000h,048h,0fch,006h,000h,050h,000h,048h,0fch,006h,000h,008h,01ch,02eh,0feh	; 7736  8.H...P.H.......
	defb 00ch,000h,018h,01ch,02ch,000h,050h,01ch,02ch,000h,030h,040h,03ah,000h,010h,02eh	; 7746  ....,.P.,.0@:...
	defb 03ah,000h,010h,00ah,03ah,000h,060h,014h,038h,009h,060h,028h,038h,009h,000h,000h	; 7756  :...:.`.8.`(8...
	defb 030h,0fch,008h,000h,068h,000h,032h,0fch,009h,001h,008h,000h,048h,0feh,004h,000h	; 7766  0...h.2.....H...
	defb 008h,00ah,048h,0feh,004h,000h,008h,00eh,02eh,0feh,00ch,000h,030h,040h,03ah,000h	; 7776  ..H.........0@:.
	defb 048h,00eh,02ch,000h,010h,00eh,02ch,000h,010h,004h,03ah,000h,038h,01eh,010h,0fch	; 7786  H.,...,...:.8...
	defb 005h,000h,038h,022h,00eh,000h,038h,02ah,00eh,000h,038h,032h,04ah,000h,038h,01ah	; 7796  ..8"..8*..82J.8.
	defb 012h,000h,030h,01dh,008h,0fch,002h,001h,030h,02bh,008h,001h,030h,01eh,00ah,000h	; 77a6  ..0.....0+..0...
	defb 030h,024h,00ah,000h,030h,02ah,00ah,000h,060h,020h,008h,0fch,001h,000h,060h,018h	; 77b6  0$..0*..` ....`.
	defb 00ah,000h,060h,030h,00ah,000h,060h,01eh,00ah,0fch,001h,000h,060h,01ch,00ah,000h	; 77c6  ..`0..`.....`...
	defb 060h,02bh,00ah,000h,028h,028h,014h,0feh,004h,008h,008h,03ah,02eh,0feh,00ch,001h	; 77d6  `+..((.....:....
	defb 018h,03ah,02ch,000h,048h,03ah,02ch,000h,000h,000h,030h,0fch,008h,001h,068h,000h	; 77e6  .:,.H:,...0...h.
	defb 030h,0fch,008h,001h,008h,000h,046h,0fch,006h,000h,020h,000h,046h,0fch,006h,000h	; 77f6  0.....F... .F...
	defb 038h,000h,046h,0fch,006h,000h,050h,000h,046h,0fch,006h,000h,008h,0fch,02eh,0feh	; 7806  8.F...P.F.......
	defb 00ch,001h,010h,0fch,02ch,000h,030h,0fch,02ch,000h,058h,0fch,02ch,000h,038h,018h	; 7816  ....,.0.,.X.,.8.
	defb 032h,0fch,005h,001h,000h,02ch,036h,0feh,00dh,000h,000h,032h,036h,0feh,00dh,000h	; 7826  2....,6....26...
	defb 030h,020h,038h,009h,060h,010h,038h,009h,018h,00ah,03ah,000h,000h,000h,030h,0fch	; 7836  0 8.`.8...:...0.
	defb 008h,001h,008h,000h,046h,0fch,006h,000h,020h,000h,046h,0fch,006h,000h,038h,000h	; 7846  ....F... .F...8.
	defb 046h,0fch,006h,000h,050h,000h,046h,0fch,006h,000h,038h,000h,032h,0fch,002h,001h	; 7856  F...P.F...8.2...
	defb 038h,020h,032h,0fch,004h,001h,068h,000h,032h,0fch,009h,001h,048h,030h,040h,000h	; 7866  8 2...h.2...H0@.
	defb 040h,024h,02eh,0feh,005h,000h,050h,024h,02ch,000h,008h,030h,02eh,0feh,006h,000h	; 7876  @$....P$,..0....
	defb 018h,030h,02ch,000h,008h,004h,02eh,0feh,006h,000h,018h,004h,02ch,000h,010h,028h	; 7886  .0,.........,..(
	defb 03ah,000h,010h,010h,03ah,000h,030h,026h,038h,009h,038h,0f8h,008h,001h,000h,000h	; 7896  :...:.0&8.8.....
	defb 030h,0fch,008h,001h,008h,000h,046h,0fch,006h,000h,020h,000h,046h,0fch,006h,000h	; 78a6  0.....F... .F...
	defb 038h,000h,046h,0fch,003h,000h,050h,000h,046h,0fch,003h,000h,038h,01eh,046h,0fch	; 78b6  8.F...P.F...8.F.
	defb 003h,000h,050h,01eh,046h,0fch,003h,000h,038h,000h,032h,0fch,009h,001h,068h,000h	; 78c6  ..P.F...8.2...h.
	defb 032h,0fch,009h,001h,040h,01ah,02eh,0feh,005h,001h,050h,01ah,02ch,000h,048h,02ch	; 78d6  2...@.....P.,.H,
	defb 03ah,000h,010h,00ah,03ah,000h,038h,0f8h,008h,001h,008h,02ah,02eh,0feh,006h,000h	; 78e6  :...:.8....*....
	defb 018h,02ah,02ch,000h,060h,00ch,038h,009h,030h,022h,038h,009h,000h,000h,030h,0fch	; 78f6  .*,.`.8.0"8...0.
	defb 008h,001h,008h,000h,046h,0fch,006h,000h,020h,000h,046h,0fch,006h,000h,038h,000h	; 7906  ....F... .F...8.
	defb 046h,0fch,006h,000h,050h,000h,046h,0fch,006h,000h,038h,000h,032h,0fch,003h,001h	; 7916  F...P.F...8.2...
	defb 068h,000h,032h,0fch,009h,001h,030h,028h,032h,0fch,003h,001h,008h,038h,02eh,0feh	; 7926  h.2...0(2....8..
	defb 005h,001h,038h,038h,02eh,0feh,006h,001h,048h,038h,02ch,000h,010h,038h,02ch,000h	; 7936  ..88....H8,..8,.
	defb 008h,00ch,02eh,0feh,006h,000h,018h,00ch,02ch,000h,040h,030h,03ah,000h,048h,008h	; 7946  ........,.@0:.H.
	defb 03ah,000h,010h,01ch,03ah,000h,008h,030h,03eh,004h,048h,028h,040h,000h,038h,0f8h	; 7956  :...:..0>.H(@.8.
	defb 008h,001h,060h,01ah,038h,009h,000h,000h,032h,0fch,008h,000h,008h,000h,046h,0fch	; 7966  ..`.8...2.....F.
	defb 006h,000h,020h,000h,046h,0fch,006h,000h,038h,000h,046h,0fch,006h,000h,050h,000h	; 7976  .. .F...8.F...P.
	defb 046h,0fch,006h,000h,008h,0fch,02eh,0feh,00ch,001h,010h,0fch,02ch,000h,028h,0fch	; 7986  F...........,.(.
	defb 02ch,000h,048h,0fch,02ch,000h,068h,000h,030h,0fch,008h,001h,060h,018h,038h,009h	; 7996  ,.H.,.h.0...`.8.
	defb 060h,030h,038h,009h,010h,010h,03ah,000h,010h,034h,03ah,000h,008h,024h,02eh,0feh	; 79a6  `08...:..4:..$..
	defb 00ch,000h,018h,024h,02ch,000h,030h,024h,02ch,000h,050h,024h,02ch,000h,008h,01ch	; 79b6  ...$,.0$,.P$,...
	defb 042h,000h,030h,01ah,044h,000h,000h,000h,030h,0fch,008h,000h,008h,000h,046h,0fch	; 79c6  B.0.D...0.....F.
	defb 006h,000h,020h,000h,046h,0fch,006h,000h,038h,000h,046h,0fch,006h,000h,050h,000h	; 79d6  .. .F...8.F...P.
	defb 046h,0fch,006h,000h,068h,000h,032h,0fch,009h,001h,008h,03ch,036h,0feh,00dh,001h	; 79e6  F...h.2....<6...
	defb 018h,00ah,03ah,000h,018h,026h,03ah,000h,060h,034h,038h,009h,008h,0fch,036h,0feh	; 79f6  ..:..&:.`48...6.
	defb 00dh,001h	; 7a06

; ----------------------------------------------------------------------
; DATOS relleno_7a08: Relleno
;   0x7a08..0x7a0e  (6 bytes)
DATA_relleno_7a08:
	defb 000h,000h,000h,000h,000h,000h	; 7a08

; ----------------------------------------------------------------------
; DATOS marcador: El marcador: siete filas de 32 caracteres. Lo que no son
;   letras son trozos del dibujo
;   0x7a0e..0x7aee  (224 bytes)
DATA_marcador:
	defb 021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h	; 7a0e  !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
	defb 020h,022h,025h,026h,027h,022h,020h,050h,055h,04eh,054h,04fh,053h,020h,022h,020h,03ah,03bh,020h,022h,050h,04fh,057h,045h,052h,022h,020h,020h,020h,020h,022h,020h	; 7a2e   "%&'" PUNTOS " :; "POWER"    " 
	defb 020h,022h,028h,029h,02ah,022h,020h,030h,030h,030h,030h,030h,030h,020h,022h,020h,03ch,03dh,020h,022h,020h,020h,023h,020h,020h,022h,047h,041h,04dh,045h,022h,020h	; 7a4e   "()*" 000000 " <= "  #  "GAME" 
	defb 020h,022h,02bh,02ch,02dh,022h,022h,022h,022h,022h,022h,022h,022h,022h,022h,020h,03eh,03fh,020h,022h,020h,020h,023h,020h,020h,022h,04fh,056h,045h,052h,022h,020h	; 7a6e   "+,-"""""""""" >? "  #  "OVER" 
	defb 020h,022h,030h,030h,030h,022h,020h,050h,04ch,041h,04eh,045h,054h,020h,022h,020h,030h,030h,020h,022h,020h,020h,023h,020h,020h,022h,020h,020h,020h,020h,022h,020h	; 7a8e   "000" PLANET " 00 "  #  "    " 
	defb 020h,022h,022h,022h,022h,022h,020h,053h,043h,04bh,055h,04eh,04eh,020h,022h,022h,022h,022h,022h,022h,020h,020h,023h,020h,020h,022h,022h,022h,022h,022h,022h,020h	; 7aae   """"" SCKUNN """"""  #  """""" 
	defb 020h,020h,020h,020h,020h,022h,022h,022h,022h,022h,022h,022h,022h,022h,022h,020h,020h,020h,020h,022h,022h,022h,022h,022h,022h,022h,020h,020h,020h,020h,020h,020h	; 7ace       """"""""""    """""""      

; ----------------------------------------------------------------------
; DATOS marcadorColores: El atributo de cada uno
;   0x7aee..0x7bd0  (226 bytes)
DATA_marcadorColores:
	defb 00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh	; 7aee  ................................
	defb 007h,00dh,007h,007h,007h,00dh,007h,004h,004h,004h,004h,004h,004h,007h,00dh,007h,007h,007h,007h,00dh,007h,007h,007h,007h,007h,00dh,007h,007h,007h,007h,00dh,007h	; 7b0e  ................................
	defb 007h,00dh,007h,007h,007h,00dh,007h,002h,002h,002h,002h,002h,002h,007h,00dh,007h,007h,007h,007h,00dh,007h,007h,002h,007h,007h,00dh,005h,005h,005h,005h,00dh,007h	; 7b2e  ................................
	defb 007h,00dh,007h,007h,007h,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,007h,007h,007h,007h,00dh,007h,007h,002h,007h,007h,00dh,007h,007h,007h,007h,00dh,007h	; 7b4e  ................................
	defb 007h,00dh,002h,002h,002h,00dh,007h,006h,006h,006h,006h,006h,006h,007h,00dh,007h,002h,002h,007h,00dh,007h,007h,002h,007h,007h,00dh,007h,007h,007h,007h,00dh,007h	; 7b6e  ................................
	defb 007h,00dh,00dh,00dh,00dh,00dh,007h,005h,005h,005h,005h,005h,005h,007h,00dh,00dh,00dh,00dh,00dh,00dh,007h,007h,002h,007h,007h,00dh,00dh,00dh,00dh,00dh,00dh,007h	; 7b8e  ................................
	defb 007h,007h,007h,007h,007h,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,007h,007h,007h,007h,00dh,00dh,00dh,00dh,00dh,00dh,00dh,007h,007h,007h,007h,007h,007h	; 7bae  ................................
	defb 000h,000h	; 7bce

; ----------------------------------------------------------------------
; DATOS nombresTeclas: Los nombres de las ocho teclas, de siete letras: SUBIR,
;   BAJAR, IZQUIER(DA), DERECHA, DISPARO, GRANADA, PARAR y ABORTAR
;   0x7bd0..0x7c08  (56 bytes)
DATA_nombresTeclas:
	defb 053h,055h,042h,049h,052h,020h,020h	; 7bd0
	defb 042h,041h,04ah,041h,052h,020h,020h	; 7bd7
	defb 049h,05ah,051h,055h,049h,045h,052h	; 7bde
	defb 044h,045h,052h,045h,043h,048h,041h	; 7be5
	defb 044h,049h,053h,050h,041h,052h,04fh	; 7bec
	defb 047h,052h,041h,04eh,041h,044h,041h	; 7bf3
	defb 050h,041h,052h,041h,052h,020h,020h	; 7bfa
	defb 041h,042h,04fh,052h,054h,041h,052h	; 7c01

; ----------------------------------------------------------------------
; DATOS dondePiezasPantalla: Por pantalla: donde empiezan sus piezas, desde
;   0x71C6, y cuantos bytes ocupan
;   0x7c08..0x7c4e  (70 bytes)
DATA_dondePiezasPantalla:
	defb 000h,000h,07ah	; 7c08
	defb 07ah,000h,08ah	; 7c0b
	defb 004h,001h,096h	; 7c0e
	defb 09ah,001h,060h	; 7c11
	defb 0fah,001h,066h	; 7c14
	defb 060h,002h,036h	; 7c17
	defb 096h,002h,044h	; 7c1a
	defb 0dah,002h,040h	; 7c1d
	defb 01ah,003h,04eh	; 7c20
	defb 068h,003h,054h	; 7c23
	defb 0bch,003h,04ch	; 7c26
	defb 008h,004h,040h	; 7c29
	defb 048h,004h,05ch	; 7c2c
	defb 0a4h,004h,064h	; 7c2f
	defb 008h,005h,050h	; 7c32
	defb 058h,005h,046h	; 7c35
	defb 09eh,005h,08ah	; 7c38
	defb 028h,006h,054h	; 7c3b
	defb 07ch,006h,062h	; 7c3e
	defb 0deh,006h,05eh	; 7c41
	defb 03ch,007h,06ah	; 7c44
	defb 0a6h,007h,060h	; 7c47
	defb 006h,008h,03ch	; 7c4a
	defb 000h	; 7c4d

; ----------------------------------------------------------------------
; DATOS curvaSalto: Lo que sube el salto en cada vuelta: 1, 7, 13, 18, 20, 20,
;   18, 13, 7 y 0
;   0x7c4e..0x7c5a  (12 bytes)
DATA_curvaSalto:
	defb 001h,007h,00dh,012h,014h,014h,012h,00dh,007h,000h,0f8h,0f0h	; 7c4e  ............

; ----------------------------------------------------------------------
; DATOS curvaJefe: Lo que sube o baja en cada vuelta el salto del ultimo
;   enemigo
;   0x7c5a..0x7c68  (14 bytes)
DATA_curvaJefe:
	defb 0f9h,0fah,0fbh,0feh,000h,002h,005h,006h,007h,000h,000h,000h,000h,000h	; 7c5a  ..............

; ----------------------------------------------------------------------
; DATOS dondeDibujosEnemigo: Donde empiezan los dibujos de las clases 1 y 2,
;   por lado, desde 0x90BF
;   0x7c68..0x7c70  (8 bytes)
DATA_dondeDibujosEnemigo:
	defw 002d6h,0045ah	; 7c68
	defw 005deh,00824h	; 7c6c

; ----------------------------------------------------------------------
; DATOS medidasEnemigo: Alto y ancho de la caja de cada clase; el segundo byte
;   tambien dice por donde sale su bala
;   0x7c70..0x7c7a  (10 bytes)
DATA_medidasEnemigo:
	defb 028h,006h	; 7c70
	defb 018h,008h	; 7c72
	defb 020h,006h	; 7c74
	defb 049h,045h	; 7c76
	defb 000h,000h	; 7c78

; ----------------------------------------------------------------------
; DATOS pasosExplosion: Que dibujo toca en cada paso de una explosion, por
;   color
;   0x7c7a..0x7c8e  (20 bytes)
DATA_pasosExplosion:
	defw 00000h,00042h	; 7c7a
	defw 00000h,00084h	; 7c7e
	defw 000c6h,00084h	; 7c82
	defw 00108h,0014ah	; 7c86
	defw 00108h,00000h	; 7c8a

; ----------------------------------------------------------------------
; DATOS dondeObjetos: Donde empieza el objeto de cada pantalla, desde 0x7D4D,
;   y relleno
;   0x7c8e..0x7cac  (30 bytes)
DATA_dondeObjetos:
	defb 000h,006h,007h,008h,009h,00ah,01bh,01ch,02dh,033h,044h,04ah,05bh,05ch,06dh,06eh	; 7c8e  ........-3DJ[\mn
	defb 075h,07bh,08ch,08dh,094h,095h,09ch,09dh,028h,000h,000h,000h,000h,000h	; 7c9e  u{......(.....

; ----------------------------------------------------------------------
; DATOS objetosOriginales: Los objetos de las pantallas: 2, ascensor,
;   dieciseis bytes; 5, canon; 6, granadas; 7, traje; 0xFF, nada
;   0x7cac..0x7d4d  (161 bytes)
DATA_objetosOriginales:
	defb 006h,020h,02eh,010h,005h,0ffh,0ffh,0ffh,0ffh,0ffh,002h,070h,02bh,008h,009h,000h	; 7cac  . .........p+...
	defb 0feh,00ah,094h,090h,068h,090h,011h,00ah,070h,0feh,0ffh,0ffh,002h,0f4h,025h,008h	; 7cbc  ....h...p.....%.
	defb 009h,000h,002h,008h,068h,0f0h,0eeh,0f0h,00bh,008h,00ch,002h,0ffh,006h,058h,032h	; 7ccc  ....h.........X2
	defb 010h,005h,0ffh,002h,0f0h,005h,008h,009h,000h,002h,00bh,068h,038h,0f0h,038h,00dh	; 7cdc  ...........h8.8.
	defb 00bh,00ch,002h,0ffh,006h,028h,028h,010h,005h,0ffh,002h,070h,025h,008h,009h,000h	; 7cec  .....((....p%...
	defb 0feh,00ah,094h,090h,068h,090h,007h,00ah,070h,0feh,0ffh,0ffh,002h,070h,005h,008h	; 7cfc  ....h...p....p..
	defb 009h,000h,0feh,00ah,094h,090h,068h,090h,009h,00ah,070h,0feh,0ffh,0ffh,005h,018h	; 7d0c  ......h...p.....
	defb 01ch,008h,008h,000h,0ffh,007h,020h,020h,010h,004h,0ffh,002h,0f0h,02bh,008h,009h	; 7d1c  ......  .....+..
	defb 000h,002h,00bh,068h,038h,0f0h,038h,005h,00bh,00ch,002h,0ffh,0ffh,005h,018h,02ah	; 7d2c  ...h8.8........*
	defb 008h,008h,000h,0ffh,0ffh,005h,050h,024h,008h,008h,000h,0ffh,0ffh,0ffh,000h,002h	; 7d3c  ......P$........
	defb 006h	; 7d4c

; ----------------------------------------------------------------------
; DATOS objetos: Los que se gastan en la partida. Al empezar se les copia
;   encima 0x7CAC
;   0x7d4d..0x7dfb  (174 bytes)
DATA_objetos:
	defb 022h,02dh,010h,005h,0ffh,0ffh,0ffh,0ffh,0ffh,002h,070h,02bh,008h,009h,000h,0feh	; 7d4d  "-........p+....
	defb 00ah,094h,090h,068h,090h,011h,00ah,070h,0feh,0ffh,0ffh,002h,0f4h,025h,008h,009h	; 7d5d  ...h...p.....%..
	defb 000h,002h,008h,068h,0f0h,0eeh,0f0h,00bh,008h,00ch,002h,0ffh,006h,05ah,032h,010h	; 7d6d  ...h.........Z2.
	defb 005h,0ffh,002h,0f0h,005h,008h,009h,000h,002h,00bh,068h,038h,0f0h,038h,00dh,00bh	; 7d7d  ..........h8.8..
	defb 00ch,002h,0ffh,006h,02ah,028h,010h,005h,0ffh,002h,070h,025h,008h,009h,000h,0feh	; 7d8d  ....*(....p%....
	defb 00ah,094h,090h,068h,090h,007h,00ah,070h,0feh,0ffh,0ffh,002h,070h,005h,008h,009h	; 7d9d  ...h...p....p...
	defb 000h,0feh,00ah,094h,090h,068h,090h,009h,00ah,070h,0feh,0ffh,0ffh,005h,018h,01dh	; 7dad  .....h...p......
	defb 008h,008h,000h,0ffh,007h,024h,020h,010h,004h,0ffh,002h,0f0h,02bh,008h,009h,000h	; 7dbd  .....$ .....+...
	defb 002h,00bh,068h,038h,0f0h,038h,005h,00bh,00ch,002h,0ffh,0ffh,005h,018h,02ah,008h	; 7dcd  ..h8.8........*.
	defb 008h,000h,0ffh,0ffh,005h,050h,024h,008h,008h,000h,0ffh,0ffh,0ffh,000h,002h,000h	; 7ddd  .....P$.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7ded  ..............

; ----------------------------------------------------------------------
; DATOS dondeEnemigos: Donde empiezan los enemigos de cada pantalla, desde
;   0x7E14, y relleno
;   0x7dfb..0x7e14  (25 bytes)
DATA_dondeEnemigos:
	defb 000h,009h,012h,01bh,024h,02dh,036h,03bh,044h,049h,052h,05fh,06ch,075h,07ah,07fh	; 7dfb  ....$-6;DIR_luz.
	defb 088h,089h,092h,09fh,0a8h,0b1h,0b2h,000h,000h	; 7e0b  .........

; ----------------------------------------------------------------------
; DATOS enemigosPantallas: Los enemigos de cada pantalla: lo facil que es que
;   salgan (de 256, sin contar 26 que se le suman), su clase, Y y X
;   0x7e14..0x7ecb  (183 bytes)
DATA_enemigosPantallas:
	defb 023h,000h,00ah,03bh,0ffh,000h,040h,03bh,0ffh,028h,000h,00ah,026h,0ffh,000h,040h	; 7e14  #..;..@;.(..&..@
	defb 03bh,0ffh,0ffh,000h,040h,01eh,01eh,000h,040h,03bh,0ffh,01eh,000h,040h,014h,01eh	; 7e24  ;...@...@;...@..
	defb 000h,040h,03bh,0ffh,01eh,000h,040h,022h,028h,001h,01eh,03bh,0ffh,014h,001h,01eh	; 7e34  .@;...@"(..;....
	defb 0fbh,014h,001h,032h,03bh,0ffh,028h,001h,032h,01eh,0ffh,014h,001h,01eh,019h,014h	; 7e44  ...2;.(.2.......
	defb 001h,032h,03bh,0ffh,023h,001h,028h,0fbh,0ffh,019h,002h,018h,03bh,019h,002h,048h	; 7e54  .2;.#.(.....;..H
	defb 03bh,0ffh,014h,002h,018h,0fbh,014h,002h,018h,03bh,014h,002h,048h,03bh,0ffh,014h	; 7e64  ;........;..H;..
	defb 001h,010h,019h,014h,002h,018h,03bh,014h,002h,048h,03bh,0ffh,019h,001h,010h,00ah	; 7e74  ......;..H;.....
	defb 019h,002h,048h,0fbh,0ffh,023h,001h,010h,02dh,0ffh,01eh,001h,01eh,0fbh,0ffh,014h	; 7e84  ..H..#..-.......
	defb 001h,019h,0fbh,014h,001h,019h,03bh,0ffh,0ffh,019h,002h,018h,03bh,019h,002h,048h	; 7e94  ......;.....;..H
	defb 03bh,0ffh,014h,002h,018h,0fbh,00fh,002h,018h,03bh,019h,002h,048h,03bh,0ffh,014h	; 7ea4  ;........;..H;..
	defb 002h,018h,0fbh,014h,002h,018h,03bh,0ffh,014h,002h,018h,0fbh,014h,002h,048h,0fbh	; 7eb4  ......;.......H.
	defb 0ffh,0ffh,00ah,004h,00ah,00ah,0ffh	; 7ec4

; ----------------------------------------------------------------------
; DATOS resto_7ecb: Relleno y restos
;   0x7ecb..0x7f04  (57 bytes)
DATA_resto_7ecb:
	defb 0ffh,000h,000h,074h,069h,061h,0f4h,0f5h,00fh,0f6h,012h,001h,0a1h,020h,002h,000h	; 7ecb  ...tia....... ..
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7edb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7eeb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7efb  .........

; ----------------------------------------------------------------------
; DATOS tablasColor: Las tablas de color: alto, ancho y un atributo por
;   caracter
;   0x7f04..0x7f9c  (152 bytes)
DATA_tablasColor:
	defb 002h,003h,006h,007h,006h,006h,006h,006h,001h,004h,00dh,00dh,00fh,00dh,003h,005h	; 7f04  ................
	defb 007h,005h,005h,007h,005h,005h,005h,007h,005h,005h,005h,005h,005h,005h,005h,003h	; 7f14  ................
	defb 005h,003h,002h,002h,003h,002h,002h,002h,003h,002h,002h,002h,002h,002h,003h,002h	; 7f24  ................
	defb 003h,005h,006h,006h,006h,004h,006h,006h,004h,006h,006h,006h,004h,006h,006h,006h	; 7f34  ................
	defb 006h,005h,002h,007h,005h,005h,007h,005h,005h,007h,005h,005h,007h,004h,004h,007h	; 7f44  ................
	defb 002h,002h,007h,007h,006h,006h,007h,004h,004h,005h,004h,004h,005h,007h,004h,003h	; 7f54  ................
	defb 003h,002h,002h,002h,032h,032h,032h,002h,002h,002h,002h,003h,005h,00ah,001h,005h	; 7f64  ....222.........
	defb 00ah,001h,001h,003h,005h,00dh,001h,001h,003h,005h,002h,001h,006h,002h,022h,022h	; 7f74  ..............""
	defb 022h,022h,022h,002h,002h,002h,002h,002h,002h,002h,006h,002h,022h,022h,022h,002h	; 7f84  """.........""".
	defb 002h,002h,002h,002h,002h,002h,002h,002h	; 7f94  ........

; ----------------------------------------------------------------------
; DATOS dondePiezas: Donde esta el dibujo de cada una de las 39 piezas, desde
;   0xBDBD
;   0x7f9c..0x7fea  (78 bytes)
DATA_dondePiezas:
	defw 00000h,00202h,002f4h,00396h,003e8h,0042ah,0046ch,004aeh	; 7f9c
	defw 00570h,00632h,006f4h,00756h,00798h,0082ah,0085ch,0088eh	; 7fac
	defw 008c0h,008f2h,00924h,00966h,00978h,0098ah,0099ch,009feh	; 7fbc
	defw 00a30h,00a72h,00ab4h,00af6h,00b08h,00b2ah,00b6ch,00beeh	; 7fcc
	defw 00c80h,00d82h,00e24h,00e86h,00f78h,0106ah,0112ch	; 7fdc

; ----------------------------------------------------------------------
; DATOS resto_7fea: Un trozo de letra
;   0x7fea..0x8000  (22 bytes)
DATA_resto_7fea:
	defb 042h,042h,07eh,042h,042h,000h,000h,07ch,042h,07ch,042h,042h,07ch,000h,000h,03ch	; 7fea  BB~BB..|B|BB|..<
	defb 042h,040h,040h,042h,03ch,000h	; 7ffa
