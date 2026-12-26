; ==========================================================================
; GAME OVER - MSX (Dinamic) - dibujos, tablas y motor de la segunda parte (cara B)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0906a


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
laff7h:	equ 0x0aff7

; ----------------------------------------------------------------------
; DATOS resto_906a: Un trozo del programa compilado (dibujar el marco) de otra
;   version
;   0x906a..0x90be  (84 bytes)
DATA_resto_906a:
	defb 02ah,098h,0d0h,022h,0bbh,0d9h,021h,008h,000h,022h,0a0h,0d0h,021h,001h,000h,022h	; 906a  *.."..!.."..!.."
	defb 0a2h,0d0h,021h,0bch,0d1h,0ebh,03eh,074h,012h,021h,000h,000h,022h,0b2h,0d0h,021h	; 907a  ..!...>t.!.."..!
	defb 01fh,000h,023h,022h,0e6h,0d0h,021h,098h,0d0h,0ebh,03eh,000h,012h,013h,03ah,0b2h	; 908a  ..#"..!...>...:.
	defb 0d0h,012h,021h,077h,0aah,001h,008h,000h,009h,022h,09ah,0d0h,0cdh,04ch,0d2h,02ah	; 909a  ..!w....."...L.*
	defb 0b2h,0d0h,023h,022h,0b2h,0d0h,0edh,05bh,0e6h,0d0h,0afh,0edh,052h,0dah,070h,042h	; 90aa  ..#"...[....R.pB
	defb 021h,008h,000h,022h	; 90ba

; ----------------------------------------------------------------------
; DATOS filaMenu: La fila de la flecha del menu
;   0x90be..0x90bf  (1 bytes)
DATA_filaMenu:
	defb 0b2h	; 90be

; ----------------------------------------------------------------------
; DATOS dibujosZancudo: El que anda con dos patas (clase 0): tres de 40 x 6
;   0x90bf..0x9395  (726 bytes)
DATA_dibujosZancudo:
	defb 028h,006h	; 90bf
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 90c1
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 90c7
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 90cd
	defb 000h,000h,000h,0fch,000h,0ffh	; 90d3
	defb 000h,000h,000h,0e0h,000h,07fh	; 90d9
	defb 003h,0ffh,000h,0c0h,000h,03fh	; 90df
	defb 01fh,0f0h,000h,080h,000h,07fh	; 90e5
	defb 02fh,000h,000h,000h,000h,0ffh	; 90eb
	defb 04ch,000h,000h,000h,00fh,0ffh	; 90f1
	defb 074h,000h,000h,000h,0ffh,0ffh	; 90f7
	defb 0ech,000h,000h,000h,0ffh,0ffh	; 90fd
	defb 0c6h,000h,000h,000h,07fh,0ffh	; 9103
	defb 087h,000h,000h,000h,03fh,0ffh	; 9109
	defb 083h,000h,000h,010h,03fh,0ffh	; 910f
	defb 003h,080h,000h,030h,01fh,0ffh	; 9115
	defb 007h,080h,000h,060h,01fh,0ffh	; 911b
	defb 005h,000h,000h,0c0h,03fh,0ffh	; 9121
	defb 011h,000h,000h,080h,03fh,0ffh	; 9127
	defb 01eh,080h,000h,080h,01fh,0ffh	; 912d
	defb 032h,0c0h,000h,000h,003h,0ffh	; 9133
	defb 024h,0e0h,000h,000h,000h,0ffh	; 9139
	defb 00fh,0fch,000h,080h,000h,07fh	; 913f
	defb 00fh,0ffh,000h,0c0h,000h,01fh	; 9145
	defb 007h,0bfh,080h,0e0h,000h,00fh	; 914b
	defb 007h,0beh,0e0h,0e0h,000h,007h	; 9151
	defb 007h,03fh,070h,0e0h,000h,003h	; 9157
	defb 002h,0ffh,058h,0f0h,000h,001h	; 915d
	defb 001h,0ffh,0bch,0f0h,000h,000h	; 9163
	defb 003h,0ffh,0bah,0f0h,000h,000h	; 9169
	defb 002h,0ffh,0a6h,0e0h,000h,000h	; 916f
	defb 005h,0ffh,09fh,0e0h,000h,000h	; 9175
	defb 003h,0ffh,0ceh,0e0h,000h,000h	; 917b
	defb 005h,0ffh,0e0h,0e0h,000h,000h	; 9181
	defb 002h,0bfh,0f0h,0f0h,000h,001h	; 9187
	defb 001h,05fh,0f0h,0f8h,000h,003h	; 918d
	defb 000h,02bh,0f8h,0fch,000h,001h	; 9193
	defb 000h,000h,0fch,0feh,000h,000h	; 9199
	defb 000h,00fh,0feh,0fch,000h,000h	; 919f
	defb 001h,0fdh,060h,0f8h,000h,000h	; 91a5
	defb 003h,020h,000h,0f0h,002h,007h	; 91ab
	defb 028h,006h,000h,000h,000h,0ffh	; 91b1
	defb 0ffh,0ffh,000h,000h,000h,0f0h	; 91b7
	defb 000h,0ffh,000h,000h,000h,0c0h	; 91bd
	defb 000h,07fh,00fh,0ffh,000h,080h	; 91c3
	defb 000h,03fh,037h,0e0h,000h,000h	; 91c9
	defb 000h,07fh,027h,000h,000h,000h	; 91cf
	defb 000h,0ffh,07eh,000h,000h,000h	; 91d5
	defb 01fh,0ffh,0d8h,000h,000h,000h	; 91db
	defb 0ffh,0ffh,0bch,000h,000h,000h	; 91e1
	defb 0ffh,0ffh,08ch,000h,000h,000h	; 91e7
	defb 0ffh,0ffh,006h,000h,000h,000h	; 91ed
	defb 07fh,0ffh,006h,000h,000h,060h	; 91f3
	defb 07fh,0ffh,007h,000h,000h,0c0h	; 91f9
	defb 03fh,0ffh,00fh,000h,000h,080h	; 91ff
	defb 03fh,0ffh,025h,000h,000h,000h	; 9205
	defb 03fh,0ffh,03dh,000h,000h,000h	; 920b
	defb 03fh,0ffh,041h,080h,000h,000h	; 9211
	defb 01fh,0ffh,01dh,080h,000h,000h	; 9217
	defb 00fh,0ffh,01fh,0c0h,000h,080h	; 921d
	defb 000h,09fh,01fh,0f0h,000h,080h	; 9223
	defb 000h,007h,00dh,0ffh,060h,0c0h	; 9229
	defb 000h,003h,00dh,0ffh,0f8h,0c0h	; 922f
	defb 000h,001h,00eh,0ffh,0bch,0c0h	; 9235
	defb 000h,000h,006h,0ffh,0d6h,0e0h	; 923b
	defb 000h,000h,007h,03fh,0eeh,0e0h	; 9241
	defb 000h,000h,003h,09fh,0eeh,0f0h	; 9247
	defb 000h,000h,001h,0bfh,0ebh,0f8h	; 924d
	defb 000h,000h,000h,097h,0f7h,0fch	; 9253
	defb 000h,000h,000h,02fh,0f6h,0feh	; 9259
	defb 000h,000h,000h,017h,0f8h,0ffh	; 925f
	defb 000h,001h,000h,00bh,0feh,0ffh	; 9265
	defb 000h,000h,000h,015h,07eh,0ffh	; 926b
	defb 080h,000h,000h,002h,0beh,0ffh	; 9271
	defb 0c0h,000h,000h,000h,01ch,0ffh	; 9277
	defb 0e0h,000h,000h,000h,018h,0ffh	; 927d
	defb 0fch,001h,000h,000h,030h,0ffh	; 9283
	defb 0e0h,003h,000h,000h,030h,0ffh	; 9289
	defb 0c0h,003h,000h,01fh,0e0h,0ffh	; 928f
	defb 080h,007h,000h,032h,000h,0ffh	; 9295
	defb 000h,00fh,000h,000h,000h,0ffh	; 929b
	defb 088h,03fh,028h,006h,000h,000h	; 92a1
	defb 000h,0c0h,000h,0ffh,00fh,0feh	; 92a7
	defb 000h,080h,000h,07fh,037h,0e0h	; 92ad
	defb 000h,000h,000h,0ffh,067h,000h	; 92b3
	defb 000h,000h,001h,0ffh,07eh,000h	; 92b9
	defb 000h,000h,01fh,0ffh,0dch,000h	; 92bf
	defb 000h,000h,0ffh,0ffh,09ch,000h	; 92c5
	defb 000h,000h,0ffh,0ffh,08ch,000h	; 92cb
	defb 000h,000h,0ffh,0ffh,00ch,000h	; 92d1
	defb 000h,000h,0ffh,0ffh,004h,000h	; 92d7
	defb 000h,040h,0ffh,0ffh,014h,000h	; 92dd
	defb 000h,080h,0ffh,0ffh,014h,000h	; 92e3
	defb 000h,080h,0ffh,0ffh,014h,000h	; 92e9
	defb 000h,080h,0ffh,0ffh,016h,000h	; 92ef
	defb 000h,000h,07fh,0ffh,066h,000h	; 92f5
	defb 000h,000h,07fh,0ffh,09ah,000h	; 92fb
	defb 000h,000h,07fh,0ffh,0aah,000h	; 9301
	defb 000h,000h,07fh,0ffh,017h,000h	; 9307
	defb 000h,000h,007h,0ffh,01fh,080h	; 930d
	defb 000h,000h,000h,07fh,01fh,0f8h	; 9313
	defb 000h,080h,000h,01fh,01bh,0ffh	; 9319
	defb 080h,080h,000h,007h,019h,0fch	; 931f
	defb 0e0h,080h,000h,001h,00ah,0ffh	; 9325
	defb 078h,0c0h,000h,000h,00dh,0ffh	; 932b
	defb 06eh,0c0h,000h,000h,004h,0ffh	; 9331
	defb 06fh,0e0h,000h,000h,002h,07fh	; 9337
	defb 05dh,0f0h,000h,000h,000h,0bfh	; 933d
	defb 0bdh,0f8h,000h,000h,000h,07fh	; 9343
	defb 0cah,0fch,000h,000h,000h,03fh	; 9349
	defb 0f0h,0fch,000h,000h,000h,057h	; 934f
	defb 0fch,0feh,000h,001h,000h,02bh	; 9355
	defb 0fch,0ffh,000h,000h,000h,005h	; 935b
	defb 00eh,0ffh,080h,000h,000h,000h	; 9361
	defb 006h,0ffh,0c0h,000h,000h,000h	; 9367
	defb 002h,0ffh,0f0h,0f0h,000h,000h	; 936d
	defb 002h,0ffh,0ffh,0f0h,000h,000h	; 9373
	defb 002h,0ffh,0ffh,0f0h,000h,000h	; 9379
	defb 001h,0ffh,0ffh,0f8h,000h,000h	; 937f
	defb 001h,0ffh,0ffh,0f8h,000h,000h	; 9385
	defb 000h,0ffh,0ffh,0fch,000h,000h	; 938b
	defb 000h,0ffh,0ffh,0feh	; 9391

; ----------------------------------------------------------------------
; DATOS dibujosVolador: El que vuela (clase 1): dos por lado, 24 x 8
;   0x9395..0x969d  (776 bytes)
DATA_dibujosVolador:
	defb 018h,008h	; 9395
	defb 000h,000h,000h,000h,0ffh,0ffh,0feh,003h	; 9397  ........
	defb 000h,000h,000h,078h,0ffh,0ffh,0fch,000h	; 939f  ...x....
	defb 000h,000h,001h,0feh,0ffh,0ffh,0c0h,000h	; 93a7  ........
	defb 000h,000h,001h,0ffh,0ffh,0ffh,000h,000h	; 93af  ........
	defb 000h,000h,03bh,0c7h,0ffh,0f8h,000h,000h	; 93b7  ..;.....
	defb 000h,000h,0f3h,0c3h,0ffh,0c0h,000h,000h	; 93bf  ........
	defb 000h,007h,0dfh,0e9h,0ffh,000h,000h,000h	; 93c7  ........
	defb 000h,03bh,00fh,0feh,0fch,000h,000h,000h	; 93cf  .;......
	defb 000h,0f4h,09eh,0fch,0f8h,000h,000h,000h	; 93d7  ........
	defb 003h,0aah,07fh,030h,0f0h,000h,000h,001h	; 93df  ...0....
	defb 007h,064h,0f7h,000h,0c0h,000h,000h,003h	; 93e7  .d......
	defb 00ah,037h,0f7h,000h,080h,080h,000h,00fh	; 93ef  .7......
	defb 03ch,03fh,0eeh,000h,001h,080h,000h,03fh	; 93f7  <?.....?
	defb 032h,07fh,0edh,000h,000h,000h,000h,01fh	; 93ff  2.......
	defb 0c1h,083h,0b7h,0c0h,000h,000h,000h,00fh	; 9407  ........
	defb 000h,001h,0d8h,0e0h,00ch,00ch,000h,007h	; 940f  ........
	defb 000h,011h,090h,060h,03eh,004h,000h,007h	; 9417  ...`>...
	defb 000h,019h,0c0h,0c0h,0ffh,080h,004h,00fh	; 941f  ........
	defb 000h,03fh,080h,000h,0ffh,000h,00eh,01fh	; 9427  .?......
	defb 000h,032h,080h,000h,0ffh,000h,01fh,03fh	; 942f  .2.....?
	defb 000h,021h,000h,000h,0ffh,000h,03fh,0ffh	; 9437  .!....?.
	defb 000h,040h,000h,000h,0feh,00ch,07fh,0ffh	; 943f  .@......
	defb 000h,000h,000h,000h,0ffh,01eh,0ffh,0ffh	; 9447  ........
	defb 000h,000h,000h,000h,0ffh,0bfh,0ffh,0ffh	; 944f  ........
	defb 018h,008h,000h,000h,0f0h,000h,0ffh,0c0h	; 9457  ........
	defb 001h,0ffh,000h,003h,0ach,000h,0ffh,000h	; 945f  ........
	defb 000h,087h,000h,03fh,042h,000h,0fch,000h	; 9467  ...?B...
	defb 010h,001h,000h,0fch,040h,078h,0f8h,000h	; 946f  ....@x..
	defb 00ch,000h,003h,0a0h,023h,0feh,0f0h,000h	; 9477  ....#...
	defb 000h,000h,003h,0c1h,053h,0ffh,0c0h,000h	; 947f  ....S...
	defb 000h,000h,00fh,000h,02fh,0c7h,080h,000h	; 9487  ..../...
	defb 000h,000h,03ch,004h,05fh,0c3h,000h,000h	; 948f  ..<._...
	defb 000h,000h,038h,011h,00fh,0e9h,000h,000h	; 9497  ..8.....
	defb 000h,000h,0c5h,0e4h,05fh,0feh,000h,000h	; 949f  ...._...
	defb 000h,000h,002h,01ah,0beh,0fch,000h,000h	; 94a7  ........
	defb 000h,000h,000h,005h,07fh,030h,038h,0c0h	; 94af  .....08.
	defb 000h,001h,000h,003h,0f7h,000h,0d8h,038h	; 94b7  .......8
	defb 000h,003h,003h,0c7h,0f7h,000h,080h,000h	; 94bf  ........
	defb 000h,00fh,02ch,0ffh,0eeh,000h,080h,000h	; 94c7  ..,.....
	defb 000h,03fh,030h,03fh,0edh,000h,000h,000h	; 94cf  .?0?....
	defb 000h,01fh,078h,003h,0b7h,0c0h,001h,000h	; 94d7  ..x.....
	defb 000h,00fh,060h,001h,0d8h,0e0h,003h,0c4h	; 94df  ..`.....
	defb 000h,007h,080h,009h,090h,060h,007h,0c0h	; 94e7  .....`..
	defb 000h,007h,000h,00dh,0c0h,0c0h,01fh,0c0h	; 94ef  ........
	defb 004h,00fh,000h,01fh,080h,000h,07fh,080h	; 94f7  ........
	defb 00eh,01fh,000h,01ah,080h,000h,0ffh,080h	; 94ff  ........
	defb 01fh,03fh,000h,011h,000h,000h,0ffh,080h	; 9507  .?......
	defb 03fh,0ffh,000h,020h,000h,000h,0ffh,004h	; 950f  ?.. ....
	defb 07fh,0ffh,018h,008h,000h,000h,000h,000h	; 9517  ........
	defb 0c0h,07fh,0ffh,0ffh,01eh,000h,000h,000h	; 951f  ........
	defb 000h,03fh,0ffh,0ffh,07fh,080h,000h,000h	; 9527  .?......
	defb 000h,003h,0ffh,0ffh,0ffh,080h,000h,000h	; 952f  ........
	defb 000h,000h,0ffh,0ffh,0e3h,0dch,000h,000h	; 9537  ........
	defb 000h,000h,01fh,0ffh,0c3h,0cfh,000h,000h	; 953f  ........
	defb 000h,000h,003h,0ffh,097h,0fbh,0e0h,000h	; 9547  ........
	defb 000h,000h,000h,0ffh,07fh,0f0h,0dch,000h	; 954f  ........
	defb 000h,000h,000h,03fh,03fh,079h,02fh,000h	; 9557  ...??y/.
	defb 000h,000h,000h,01fh,00ch,0feh,055h,0c0h	; 955f  ......U.
	defb 080h,000h,000h,00fh,000h,0efh,026h,0e0h	; 9567  ......&.
	defb 0c0h,000h,000h,003h,000h,0efh,0ech,050h	; 956f  .......P
	defb 0f0h,000h,001h,001h,000h,077h,0fch,03ch	; 9577  .....w.<
	defb 0fch,000h,001h,080h,000h,0b7h,0feh,04ch	; 957f  .......L
	defb 0f8h,000h,000h,000h,003h,0edh,0c1h,083h	; 9587  ........
	defb 0f0h,000h,000h,000h,007h,01bh,080h,000h	; 958f  ........
	defb 0e0h,000h,030h,030h,006h,009h,088h,000h	; 9597  ..00....
	defb 0e0h,000h,020h,07ch,003h,003h,098h,000h	; 959f  .. |....
	defb 0f0h,020h,001h,0ffh,000h,001h,0fch,000h	; 95a7  . ......
	defb 0f8h,070h,000h,0ffh,000h,001h,04ch,000h	; 95af  .p....L.
	defb 0fch,0f8h,000h,0ffh,000h,000h,084h,000h	; 95b7  ........
	defb 0ffh,0fch,000h,0ffh,000h,000h,002h,000h	; 95bf  ........
	defb 0ffh,0feh,030h,07fh,000h,000h,000h,000h	; 95c7  ..0.....
	defb 0ffh,0ffh,078h,0ffh,000h,000h,000h,000h	; 95cf  ..x.....
	defb 0ffh,0ffh,0fdh,0ffh,018h,008h,000h,00fh	; 95d7  ........
	defb 000h,000h,0ffh,080h,003h,0ffh,000h,035h	; 95df  .......5
	defb 0c0h,000h,0e1h,000h,000h,0ffh,000h,042h	; 95e7  .......B
	defb 0fch,000h,080h,008h,000h,03fh,01eh,002h	; 95ef  .....?..
	defb 03fh,000h,000h,030h,000h,01fh,07fh,0c4h	; 95f7  ?..0....
	defb 005h,0c0h,000h,000h,000h,00fh,0ffh,0cah	; 95ff  ........
	defb 083h,0c0h,000h,000h,000h,003h,0e3h,0f4h	; 9607  ........
	defb 000h,0f0h,000h,000h,000h,001h,0c3h,0fah	; 960f  ........
	defb 020h,03ch,000h,000h,000h,000h,097h,0f0h	; 9617   <......
	defb 088h,01ch,000h,000h,000h,000h,07fh,0fah	; 961f  ........
	defb 027h,0a3h,000h,000h,000h,000h,03fh,07dh	; 9627  '.....?}
	defb 058h,040h,000h,000h,000h,000h,00ch,0feh	; 962f  X@......
	defb 0a0h,000h,080h,000h,003h,01ch,000h,0efh	; 9637  ........
	defb 0c0h,000h,0c0h,000h,01ch,01bh,000h,0efh	; 963f  ........
	defb 0e3h,0c0h,0f0h,000h,000h,001h,000h,077h	; 9647  .......w
	defb 0ffh,034h,0fch,000h,000h,001h,000h,0b7h	; 964f  .4......
	defb 0fch,00ch,0f8h,000h,000h,000h,003h,0edh	; 9657  ........
	defb 0c0h,01eh,0f0h,000h,000h,080h,007h,01bh	; 965f  ........
	defb 080h,006h,0e0h,000h,023h,0c0h,006h,009h	; 9667  ....#...
	defb 090h,001h,0e0h,000h,003h,0e0h,003h,003h	; 966f  ........
	defb 0b0h,000h,0f0h,020h,003h,0f8h,000h,001h	; 9677  ... ....
	defb 0f8h,000h,0f8h,070h,001h,0feh,000h,001h	; 967f  ...p....
	defb 058h,000h,0fch,0f8h,001h,0ffh,000h,000h	; 9687  X.......
	defb 088h,000h,0ffh,0fch,001h,0ffh,000h,000h	; 968f  ........
	defb 004h,000h,0ffh,0feh,020h,0ffh	; 9697

; ----------------------------------------------------------------------
; DATOS dibujosSoldado: El que anda (clase 2): tres por lado, 32 x 6
;   0x969d..0x9b29  (1164 bytes)
DATA_dibujosSoldado:
	defb 020h,006h	; 969d
	defb 000h,0fch,000h,0fch,000h,03fh	; 969f
	defb 001h,043h,000h,0f8h,000h,01fh	; 96a5
	defb 003h,080h,0c0h,0f0h,000h,00fh	; 96ab
	defb 003h,050h,0c0h,0f0h,000h,00fh	; 96b1
	defb 001h,0ffh,000h,0f8h,000h,01fh	; 96b7
	defb 000h,01ch,000h,0fch,000h,03fh	; 96bd
	defb 000h,0ceh,000h,0fch,000h,07fh	; 96c3
	defb 000h,02fh,000h,0fch,000h,03fh	; 96c9
	defb 001h,08fh,000h,0f8h,000h,03fh	; 96cf
	defb 000h,04eh,000h,0f8h,000h,07fh	; 96d5
	defb 000h,090h,000h,0f8h,000h,03fh	; 96db
	defb 001h,0cah,080h,0f8h,000h,01fh	; 96e1
	defb 001h,013h,040h,0f8h,000h,00fh	; 96e7
	defb 000h,001h,080h,0fch,000h,01fh	; 96ed
	defb 000h,0e0h,000h,0fch,004h,03fh	; 96f3
	defb 001h,0f0h,000h,0f8h,002h,07fh	; 96f9
	defb 001h,0f0h,000h,0f8h,003h,0ffh	; 96ff
	defb 000h,0e0h,000h,0fch,007h,0ffh	; 9705
	defb 000h,010h,000h,0fch,003h,0ffh	; 970b
	defb 000h,0e0h,000h,0fch,001h,0ffh	; 9711
	defb 000h,004h,000h,0feh,000h,0ffh	; 9717
	defb 000h,030h,000h,0ffh,000h,0ffh	; 971d
	defb 000h,004h,000h,0fch,000h,0ffh	; 9723
	defb 000h,030h,000h,0f8h,001h,0ffh	; 9729
	defb 003h,000h,000h,0f0h,001h,0ffh	; 972f
	defb 000h,0d0h,000h,0f0h,003h,0ffh	; 9735
	defb 002h,000h,000h,0f0h,003h,0ffh	; 973b
	defb 000h,0d0h,000h,0f8h,003h,0ffh	; 9741
	defb 000h,000h,000h,0fch,003h,0ffh	; 9747
	defb 000h,0c0h,000h,0f8h,000h,0ffh	; 974d
	defb 003h,03ch,000h,0f0h,000h,07fh	; 9753
	defb 001h,0ffh,000h,0f8h,000h,03fh	; 9759
	defb 020h,006h,000h,0fch,000h,0fch	; 975f
	defb 000h,03fh,001h,043h,000h,0f8h	; 9765
	defb 000h,01fh,003h,080h,0c0h,0f0h	; 976b
	defb 000h,00fh,003h,050h,0c0h,0f0h	; 9771
	defb 000h,00fh,000h,0ffh,000h,0f8h	; 9777
	defb 000h,01fh,000h,02ch,000h,0f0h	; 977d
	defb 000h,03fh,001h,09eh,000h,0e0h	; 9783
	defb 000h,07fh,00eh,05fh,000h,0c0h	; 9789
	defb 000h,03fh,019h,03fh,000h,080h	; 978f
	defb 000h,00fh,004h,0feh,000h,080h	; 9795
	defb 000h,007h,019h,0feh,050h,080h	; 979b
	defb 000h,003h,000h,0fdh,068h,082h	; 97a1
	defb 000h,001h,018h,018h,030h,082h	; 97a7
	defb 000h,003h,028h,0e0h,000h,000h	; 97ad
	defb 003h,007h,01ch,010h,000h,000h	; 97b3
	defb 000h,04fh,03ch,0e0h,000h,000h	; 97b9
	defb 000h,00fh,019h,0f2h,080h,080h	; 97bf
	defb 000h,001h,001h,0f2h,090h,0c0h	; 97c5
	defb 000h,000h,000h,0edh,036h,0e4h	; 97cb
	defb 000h,000h,000h,000h,04dh,0fch	; 97d1
	defb 000h,000h,000h,0d0h,00fh,0fch	; 97d7
	defb 000h,000h,000h,000h,000h,0fch	; 97dd
	defb 003h,080h,000h,0d0h,034h,0f8h	; 97e3
	defb 003h,000h,000h,000h,000h,0f8h	; 97e9
	defb 006h,001h,003h,040h,0d0h,0f0h	; 97ef
	defb 004h,003h,000h,000h,0c0h,0f0h	; 97f5
	defb 008h,000h,003h,043h,03ch,0f0h	; 97fb
	defb 000h,000h,000h,001h,0ffh,0f0h	; 9801
	defb 008h,000h,003h,040h,000h,0f0h	; 9807
	defb 00ch,000h,003h,000h,000h,0e0h	; 980d
	defb 002h,000h,00ch,0f0h,000h,0c0h	; 9813
	defb 001h,0ffh,007h,0fch,000h,0e0h	; 9819
	defb 000h,0ffh,020h,006h,000h,0fch	; 981f
	defb 000h,0fch,000h,03fh,001h,043h	; 9825
	defb 000h,0f8h,000h,01fh,003h,080h	; 982b
	defb 0c0h,0f0h,000h,00fh,003h,050h	; 9831
	defb 0c0h,0f0h,000h,00fh,001h,0ffh	; 9837
	defb 000h,0f8h,000h,01fh,003h,08ch	; 983d
	defb 000h,0f0h,000h,03fh,001h,026h	; 9843
	defb 000h,0f8h,000h,07fh,000h,047h	; 9849
	defb 000h,0f8h,000h,003h,001h,013h	; 984f
	defb 000h,0f0h,000h,001h,005h,024h	; 9855
	defb 054h,0e0h,000h,000h,003h,08dh	; 985b
	defb 05ah,0e0h,000h,000h,005h,0e6h	; 9861
	defb 08ch,0e0h,000h,000h,002h,018h	; 9867
	defb 000h,0c0h,000h,001h,01ch,0e0h	; 986d
	defb 000h,080h,000h,073h,02ch,010h	; 9873
	defb 000h,000h,003h,0ffh,018h,0e0h	; 9879
	defb 000h,080h,001h,0ffh,001h,0f4h	; 987f
	defb 000h,0c0h,000h,07fh,001h,0f4h	; 9885
	defb 000h,0e0h,000h,03fh,000h,0e9h	; 988b
	defb 000h,0fch,000h,01fh,000h,032h	; 9891
	defb 040h,0feh,000h,00fh,000h,0c4h	; 9897
	defb 0a0h,0fch,000h,007h,000h,011h	; 989d
	defb 030h,0fch,000h,007h,000h,0e0h	; 98a3
	defb 0f0h,0f8h,004h,003h,000h,000h	; 98a9
	defb 000h,0f8h,00ch,003h,003h,040h	; 98af
	defb 0d0h,0f0h,00ch,003h,000h,000h	; 98b5
	defb 000h,0e0h,01ch,003h,00dh,000h	; 98bb
	defb 0d0h,0c0h,038h,007h,000h,000h	; 98c1
	defb 000h,080h,078h,00fh,03ch,003h	; 98c7
	defb 0c0h,000h,0f0h,00fh,030h,003h	; 98cd
	defb 000h,000h,020h,003h,0cfh,00ch	; 98d3
	defb 0f0h,000h,000h,001h,03fh,0c3h	; 98d9
	defb 0fch,080h,000h,000h,020h,006h	; 98df
	defb 000h,03fh,000h,0fch,000h,03fh	; 98e5
	defb 000h,0c2h,080h,0f8h,000h,01fh	; 98eb
	defb 003h,001h,0c0h,0f0h,000h,00fh	; 98f1
	defb 003h,00ah,0c0h,0f0h,000h,00fh	; 98f7
	defb 000h,0ffh,080h,0f8h,000h,01fh	; 98fd
	defb 000h,038h,000h,0fch,000h,03fh	; 9903
	defb 000h,073h,000h,0feh,000h,03fh	; 9909
	defb 000h,0f4h,000h,0fch,000h,03fh	; 990f
	defb 000h,0f1h,080h,0fch,000h,01fh	; 9915
	defb 000h,072h,000h,0feh,000h,01fh	; 991b
	defb 000h,009h,000h,0fch,000h,01fh	; 9921
	defb 001h,053h,080h,0f8h,000h,01fh	; 9927
	defb 002h,0c8h,080h,0f0h,000h,01fh	; 992d
	defb 001h,080h,000h,0f8h,000h,03fh	; 9933
	defb 000h,007h,000h,0fch,020h,03fh	; 9939
	defb 000h,00fh,080h,0feh,040h,01fh	; 993f
	defb 000h,00fh,080h,0ffh,0c0h,01fh	; 9945
	defb 000h,007h,000h,0ffh,0e0h,03fh	; 994b
	defb 000h,008h,000h,0ffh,0c0h,03fh	; 9951
	defb 000h,007h,000h,0ffh,080h,03fh	; 9957
	defb 000h,020h,000h,0ffh,000h,07fh	; 995d
	defb 000h,00ch,000h,0ffh,000h,0ffh	; 9963
	defb 000h,020h,000h,0ffh,000h,03fh	; 9969
	defb 000h,00ch,000h,0ffh,080h,01fh	; 996f
	defb 000h,000h,0c0h,0ffh,080h,00fh	; 9975
	defb 000h,00bh,000h,0ffh,0c0h,00fh	; 997b
	defb 000h,000h,040h,0ffh,0c0h,00fh	; 9981
	defb 000h,00bh,000h,0ffh,0c0h,01fh	; 9987
	defb 000h,000h,000h,0ffh,0c0h,03fh	; 998d
	defb 000h,003h,000h,0ffh,000h,01fh	; 9993
	defb 000h,03ch,0c0h,0feh,000h,00fh	; 9999
	defb 000h,0ffh,080h,0fch,000h,01fh	; 999f
	defb 020h,006h,000h,03fh,000h,0fch	; 99a5
	defb 000h,03fh,000h,0c2h,080h,0f8h	; 99ab
	defb 000h,01fh,003h,001h,0c0h,0f0h	; 99b1
	defb 000h,00fh,003h,00ah,0c0h,0f0h	; 99b7
	defb 000h,00fh,000h,0ffh,000h,0f8h	; 99bd
	defb 000h,01fh,000h,034h,000h,0fch	; 99c3
	defb 000h,00fh,000h,079h,080h,0feh	; 99c9
	defb 000h,007h,000h,0fah,070h,0fch	; 99cf
	defb 000h,003h,000h,0fch,098h,0f0h	; 99d5
	defb 000h,001h,000h,07fh,020h,0e0h	; 99db
	defb 000h,001h,00ah,07fh,098h,0c0h	; 99e1
	defb 000h,001h,016h,0bfh,000h,080h	; 99e7
	defb 000h,041h,00ch,018h,018h,0c0h	; 99ed
	defb 000h,041h,000h,007h,014h,0e0h	; 99f3
	defb 0c0h,000h,000h,008h,038h,0f2h	; 99f9
	defb 000h,000h,000h,007h,03ch,0f0h	; 99ff
	defb 000h,000h,001h,04fh,098h,080h	; 9a05
	defb 000h,001h,009h,04fh,080h,000h	; 9a0b
	defb 000h,003h,06ch,0b7h,000h,000h	; 9a11
	defb 000h,027h,0b2h,000h,000h,000h	; 9a17
	defb 000h,03fh,0f0h,00bh,000h,000h	; 9a1d
	defb 000h,03fh,000h,000h,000h,001h	; 9a23
	defb 0c0h,03fh,02ch,00bh,000h,000h	; 9a29
	defb 0c0h,01fh,000h,000h,000h,080h	; 9a2f
	defb 060h,01fh,00bh,002h,0c0h,0c0h	; 9a35
	defb 020h,00fh,003h,000h,000h,000h	; 9a3b
	defb 010h,00fh,03ch,0c2h,0c0h,000h	; 9a41
	defb 000h,00fh,0ffh,080h,000h,000h	; 9a47
	defb 010h,00fh,000h,002h,0c0h,000h	; 9a4d
	defb 030h,00fh,000h,000h,0c0h,000h	; 9a53
	defb 040h,007h,000h,00fh,030h,0ffh	; 9a59
	defb 080h,003h,000h,03fh,0e0h,0ffh	; 9a5f
	defb 000h,007h,020h,006h,000h,03fh	; 9a65
	defb 000h,0fch,000h,03fh,000h,0c2h	; 9a6b
	defb 080h,0f8h,000h,01fh,003h,001h	; 9a71
	defb 0c0h,0f0h,000h,00fh,003h,00ah	; 9a77
	defb 0c0h,0f0h,000h,00fh,000h,0ffh	; 9a7d
	defb 080h,0f8h,000h,01fh,000h,031h	; 9a83
	defb 0c0h,0fch,000h,00fh,000h,064h	; 9a89
	defb 080h,0feh,000h,01fh,000h,0e2h	; 9a8f
	defb 000h,0c0h,000h,01fh,000h,0c8h	; 9a95
	defb 080h,080h,000h,00fh,02ah,024h	; 9a9b
	defb 0a0h,000h,000h,007h,05ah,0b1h	; 9aa1
	defb 0c0h,000h,000h,007h,031h,067h	; 9aa7
	defb 0a0h,000h,000h,007h,000h,018h	; 9aad
	defb 040h,080h,000h,003h,000h,007h	; 9ab3
	defb 038h,0ceh,000h,001h,000h,008h	; 9ab9
	defb 034h,0ffh,0c0h,000h,000h,007h	; 9abf
	defb 018h,0ffh,080h,001h,000h,02fh	; 9ac5
	defb 080h,0feh,000h,003h,000h,02fh	; 9acb
	defb 080h,0fch,000h,007h,000h,097h	; 9ad1
	defb 000h,0f8h,000h,03fh,002h,04ch	; 9ad7
	defb 000h,0f0h,000h,07fh,005h,023h	; 9add
	defb 000h,0e0h,000h,03fh,00ch,088h	; 9ae3
	defb 000h,0e0h,000h,03fh,00fh,007h	; 9ae9
	defb 000h,0c0h,020h,01fh,000h,000h	; 9aef
	defb 000h,0c0h,030h,01fh,00bh,002h	; 9af5
	defb 0c0h,0c0h,030h,00fh,000h,000h	; 9afb
	defb 000h,0c0h,038h,007h,00bh,000h	; 9b01
	defb 0b0h,0e0h,01ch,003h,000h,000h	; 9b07
	defb 000h,0f0h,01eh,001h,003h,0c0h	; 9b0d
	defb 03ch,0f0h,00fh,000h,000h,0c0h	; 9b13
	defb 00ch,0c0h,004h,000h,00fh,030h	; 9b19
	defb 0f3h,080h,000h,000h,03fh,0c3h	; 9b1f
	defb 0fch,000h,000h,001h	; 9b25

; ----------------------------------------------------------------------
; DATOS dibujosNegros: Dos cuadros negros de 16 x 2: estan detras del soldado
;   y ninguna rutina carga su direccion
;   0x9b29..0x9b6d  (68 bytes)
DATA_dibujosNegros:
	defb 010h,002h	; 9b29
	defb 000h,000h	; 9b2b
	defb 000h,000h	; 9b2d
	defb 000h,000h	; 9b2f
	defb 000h,000h	; 9b31
	defb 000h,000h	; 9b33
	defb 000h,000h	; 9b35
	defb 000h,000h	; 9b37
	defb 000h,000h	; 9b39
	defb 000h,000h	; 9b3b
	defb 000h,000h	; 9b3d
	defb 000h,000h	; 9b3f
	defb 000h,000h	; 9b41
	defb 000h,000h	; 9b43
	defb 000h,000h	; 9b45
	defb 000h,000h	; 9b47
	defb 000h,000h	; 9b49
	defb 010h,002h	; 9b4b
	defb 000h,000h	; 9b4d
	defb 000h,000h	; 9b4f
	defb 000h,000h	; 9b51
	defb 000h,000h	; 9b53
	defb 000h,000h	; 9b55
	defb 000h,000h	; 9b57
	defb 000h,000h	; 9b59
	defb 000h,000h	; 9b5b
	defb 000h,000h	; 9b5d
	defb 000h,000h	; 9b5f
	defb 000h,000h	; 9b61
	defb 000h,000h	; 9b63
	defb 000h,000h	; 9b65
	defb 000h,000h	; 9b67
	defb 000h,000h	; 9b69
	defb 000h,000h	; 9b6b

; ----------------------------------------------------------------------
; DATOS dibujosRayos: Los rayos del secreto de la pantalla 12: dos de 16 x 8
;   0x9b6d..0x9c71  (260 bytes)
DATA_dibujosRayos:
	defb 010h,008h	; 9b6d
	defb 000h,000h,000h,000h,0d0h,0afh,0a0h,0afh	; 9b6f  ........
	defb 008h,000h,002h,000h,0a0h,007h,040h,007h	; 9b77  ......@.
	defb 007h,000h,005h,080h,0c0h,002h,000h,003h	; 9b7f  ........
	defb 008h,0e0h,018h,060h,080h,001h,000h,001h	; 9b87  ...`....
	defb 010h,018h,060h,018h,000h,000h,002h,003h	; 9b8f  ..`.....
	defb 020h,006h,080h,010h,084h,000h,005h,081h	; 9b97   .......
	defb 010h,001h,000h,020h,083h,080h,00ah,003h	; 9b9f  ... ....
	defb 008h,000h,000h,040h,081h,0d0h,014h,007h	; 9ba7  ...@....
	defb 004h,000h,000h,080h,0c0h,0e8h,0b8h,00fh	; 9baf  ........
	defb 008h,000h,000h,040h,081h,0fdh,0fch,007h	; 9bb7  ...@....
	defb 010h,000h,000h,040h,002h,0ffh,0feh,00bh	; 9bbf  ...@....
	defb 010h,000h,000h,020h,081h,0ffh,0fch,003h	; 9bc7  ... ....
	defb 008h,000h,000h,010h,0c0h,0ffh,0feh,081h	; 9bcf  ........
	defb 004h,000h,000h,008h,080h,0bfh,0ffh,001h	; 9bd7  ........
	defb 002h,000h,000h,010h,0c0h,07fh,0ffh,083h	; 9bdf  ........
	defb 000h,000h,000h,000h,0a8h,06eh,0ffh,0e3h	; 9be7  .....n..
	defb 010h,008h,000h,000h,000h,000h,0ffh,040h	; 9bef  .......@
	defb 07fh,0ffh,000h,004h,000h,000h,0eah,080h	; 9bf7  ........
	defb 0aah,0ffh,000h,01ah,000h,000h,0c0h,000h	; 9bff  ........
	defb 000h,07fh,008h,061h,082h,000h,080h,000h	; 9c07  ...a....
	defb 000h,03fh,007h,080h,065h,000h,0c0h,000h	; 9c0f  .?..e...
	defb 000h,02fh,002h,000h,018h,080h,0b0h,014h	; 9c17  ./......
	defb 000h,017h,001h,000h,000h,080h,0c0h,03ah	; 9c1f  .......:
	defb 080h,00bh,00eh,000h,000h,040h,0e0h,01fh	; 9c27  .....@..
	defb 044h,005h,010h,000h,000h,060h,0c0h,03fh	; 9c2f  D....`.?
	defb 0eah,001h,008h,000h,000h,018h,080h,07fh	; 9c37  ........
	defb 0fdh,000h,004h,000h,000h,00ch,0c0h,02fh	; 9c3f  ......./
	defb 0feh,000h,003h,000h,000h,010h,0e0h,017h	; 9c47  ........
	defb 0fdh,001h,000h,080h,000h,060h,0d0h,00fh	; 9c4f  .....`..
	defb 0f8h,002h,000h,040h,000h,080h,0e8h,017h	; 9c57  ...@....
	defb 0f4h,005h,000h,000h,001h,000h,0fch,00fh	; 9c5f  ........
	defb 0f8h,00bh,000h,000h,000h,000h,0feh,0bfh	; 9c67  ........
	defb 0f4h,05fh	; 9c6f

; ----------------------------------------------------------------------
; DATOS dibujoAscensor: La plataforma del ascensor: 8 x 10
;   0x9c71..0x9cc3  (82 bytes)
DATA_dibujoAscensor:
	defb 008h,00ah	; 9c71
	defb 03fh,0ffh,0c0h,00fh,000h,080h,000h,01fh,0e0h,07eh	; 9c73  ?........~
	defb 000h,000h,000h,000h,00fh,080h,000h,000h,000h,000h	; 9c7d  ..........
	defb 03fh,0cfh,0f0h,0ffh,0f5h,080h,000h,000h,000h,000h	; 9c87  ?.........
	defb 02ah,08eh,0a2h,0bah,0aah,080h,000h,000h,000h,000h	; 9c91  *.........
	defb 014h,04dh,014h,055h,055h,080h,000h,000h,000h,000h	; 9c9b  .M.UU.....
	defb 02ah,08eh,088h,000h,000h,080h,000h,000h,000h,000h	; 9ca5  *.........
	defb 000h,000h,001h,011h,0f0h,080h,000h,000h,000h,000h	; 9caf  ..........
	defb 003h,0ffh,0ffh,0ffh,0e0h,0fch,000h,000h,000h,01fh	; 9cb9  ..........

; ----------------------------------------------------------------------
; DATOS dibujoCanon: El canon: 8 x 6
;   0x9cc3..0x9cf5  (50 bytes)
DATA_dibujoCanon:
	defb 008h,006h	; 9cc3
	defb 000h,000h,000h,000h,000h,001h	; 9cc5
	defb 075h,000h,0deh,000h,000h,000h	; 9ccb
	defb 06ah,038h,03ch,000h,000h,001h	; 9cd1
	defb 074h,074h,05eh,000h,000h,000h	; 9cd7
	defb 07ch,07ch,03ch,000h,000h,001h	; 9cdd
	defb 010h,07ch,046h,000h,000h,000h	; 9ce3
	defb 07eh,038h,03ch,000h,000h,001h	; 9ce9
	defb 055h,000h,0d6h,000h,000h,000h	; 9cef

; ----------------------------------------------------------------------
; DATOS dibujosAlaDetras: El ultimo enemigo: el ala de detras, dos de 32 x 6
;   0x9cf5..0x9e79  (388 bytes)
DATA_dibujosAlaDetras:
	defb 020h,006h	; 9cf5
	defb 000h,003h,080h,0ffh,0a0h,00fh	; 9cf7
	defb 000h,007h,040h,0ffh,0c0h,017h	; 9cfd
	defb 000h,017h,0c0h,0fbh,000h,00bh	; 9d03
	defb 000h,03bh,080h,0f4h,000h,007h	; 9d09
	defb 000h,0e0h,050h,0b8h,000h,00fh	; 9d0f
	defb 003h,0cbh,0a0h,0c0h,000h,007h	; 9d15
	defb 007h,032h,0f0h,080h,000h,003h	; 9d1b
	defb 030h,088h,0e0h,000h,000h,001h	; 9d21
	defb 022h,042h,0f4h,000h,000h,003h	; 9d27
	defb 0c8h,00eh,0f8h,000h,000h,001h	; 9d2d
	defb 041h,0bdh,054h,000h,000h,000h	; 9d33
	defb 003h,0d8h,038h,020h,000h,001h	; 9d39
	defb 00bh,042h,03ch,060h,000h,000h	; 9d3f
	defb 00dh,084h,09ah,0c0h,000h,000h	; 9d45
	defb 01ch,022h,01fh,080h,000h,000h	; 9d4b
	defb 030h,08ah,0aeh,080h,000h,000h	; 9d51
	defb 062h,047h,0c7h,000h,000h,000h	; 9d57
	defb 08ah,02ch,082h,000h,000h,010h	; 9d5d
	defb 001h,042h,000h,010h,000h,028h	; 9d63
	defb 002h,008h,000h,060h,000h,07dh	; 9d69
	defb 007h,022h,000h,0c0h,000h,07fh	; 9d6f
	defb 00bh,080h,000h,080h,000h,0ffh	; 9d75
	defb 02eh,000h,000h,080h,015h,0ffh	; 9d7b
	defb 000h,000h,000h,000h,03fh,0ffh	; 9d81
	defb 010h,000h,000h,001h,05fh,0ffh	; 9d87
	defb 0b8h,000h,000h,002h,0ffh,0ffh	; 9d8d
	defb 040h,000h,000h,007h,0ffh,0ffh	; 9d93
	defb 080h,000h,000h,00fh,0ffh,0ffh	; 9d99
	defb 000h,000h,000h,017h,0ffh,0ffh	; 9d9f
	defb 000h,000h,000h,06fh,0ffh,0ffh	; 9da5
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 9dab
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 9db1
	defb 020h,006h,000h,01ch,000h,0f8h	; 9db7
	defb 000h,0ffh,002h,0bah,000h,0f0h	; 9dbd
	defb 000h,0ffh,005h,04ch,000h,0e0h	; 9dc3
	defb 000h,07fh,003h,0a2h,000h,0e0h	; 9dc9
	defb 000h,07fh,00ch,005h,000h,0c0h	; 9dcf
	defb 000h,03fh,00ch,08eh,000h,0c0h	; 9dd5
	defb 000h,03fh,002h,023h,040h,0c0h	; 9ddb
	defb 000h,01fh,000h,083h,080h,0e3h	; 9de1
	defb 000h,00fh,000h,0efh,040h,0f0h	; 9de7
	defb 000h,017h,002h,0bfh,080h,0f0h	; 9ded
	defb 000h,00fh,003h,015h,040h,0e0h	; 9df3
	defb 000h,007h,004h,003h,0a0h,0e0h	; 9df9
	defb 060h,00fh,000h,020h,0d0h,0f1h	; 9dff
	defb 090h,007h,000h,088h,0e0h,0f8h	; 9e05
	defb 000h,003h,000h,056h,0d0h,0f8h	; 9e0b
	defb 000h,007h,002h,0bbh,0e0h,0f0h	; 9e11
	defb 000h,003h,003h,0c0h,070h,0f0h	; 9e17
	defb 000h,007h,004h,008h,020h,0e0h	; 9e1d
	defb 000h,007h,000h,000h,000h,0f0h	; 9e23
	defb 015h,08fh,000h,000h,000h,0e8h	; 9e29
	defb 0bfh,0dfh,000h,000h,000h,0f7h	; 9e2f
	defb 07fh,0ffh,000h,000h,000h,0ffh	; 9e35
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; 9e3b
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; 9e41
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; 9e47
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; 9e4d
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; 9e53
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; 9e59
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; 9e5f
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; 9e65
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; 9e6b
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; 9e71
	defb 0ffh,0ffh	; 9e77

; ----------------------------------------------------------------------
; DATOS dibujoAlaAbierta: El ala de delante, abierta: 32 x 14
;   0x9e79..0xa03b  (450 bytes)
DATA_dibujoAlaAbierta:
	defb 020h,00eh	; 9e79
	defb 000h,000h,000h,00fh,000h,000h,000h,0ffh,0ffh,0feh,000h,000h,017h,0dfh	; 9e7b  ..............
	defb 000h,000h,000h,03eh,0cfh,000h,000h,0ffh,0ffh,0d0h,000h,000h,001h,0afh	; 9e89  ...>..........
	defb 000h,000h,001h,035h,045h,070h,000h,0ffh,0fbh,000h,000h,000h,000h,005h	; 9e97  ...5Ep........
	defb 000h,000h,008h,0b8h,080h,0aeh,000h,0ffh,0dch,000h,000h,000h,000h,001h	; 9ea5  ..............
	defb 000h,000h,05fh,00dh,000h,003h,0f0h,0ffh,0a8h,000h,000h,000h,000h,000h	; 9eb3  .._...........
	defb 000h,002h,0ach,000h,028h,080h,01ah,037h,040h,000h,000h,000h,000h,000h	; 9ec1  ....(..7@.....
	defb 000h,007h,0f0h,024h,076h,002h,060h,00ah,000h,000h,000h,000h,000h,000h	; 9ecf  ...$v.`.......
	defb 0c0h,028h,0c1h,09ah,00ah,090h,080h,000h,000h,000h,000h,000h,000h,001h	; 9edd  .(............
	defb 030h,007h,024h,021h,0a7h,061h,000h,000h,000h,000h,000h,000h,000h,017h	; 9eeb  0.$!.a........
	defb 02ch,0f3h,0dfh,0fbh,0c8h,0abh,000h,000h,000h,000h,000h,000h,000h,02fh	; 9ef9  ,............/
	defb 005h,0dch,04eh,051h,09eh,032h,000h,080h,000h,000h,000h,000h,000h,07fh	; 9f07  ..NQ.2........
	defb 00bh,0a9h,000h,000h,00fh,0c0h,000h,0c0h,000h,000h,000h,000h,000h,03fh	; 9f15  .............?
	defb 003h,044h,0c8h,042h,001h,07eh,000h,0a0h,000h,000h,000h,000h,000h,01fh	; 9f23  .D.B.~........
	defb 003h,089h,0e6h,008h,088h,023h,0c0h,0e0h,000h,000h,000h,000h,000h,00fh	; 9f31  .....#........
	defb 000h,0d0h,071h,063h,020h,081h,000h,0e0h,000h,000h,000h,000h,000h,01fh	; 9f3f  ..qc .........
	defb 002h,000h,02ch,0aah,0abh,000h,000h,0d0h,000h,000h,000h,000h,014h,03fh	; 9f4d  ..,..........?
	defb 003h,0cch,093h,017h,07ch,000h,000h,0e0h,000h,000h,000h,000h,03eh,0ffh	; 9f5b  ....|.......>.
	defb 006h,08ah,007h,0afh,0b0h,000h,000h,0c0h,000h,000h,000h,001h,07fh,0ffh	; 9f69  ..............
	defb 003h,017h,043h,055h,060h,000h,000h,0e0h,000h,000h,000h,002h,0ffh,0ffh	; 9f77  ..CU`.........
	defb 003h,03ch,080h,0e2h,0c0h,000h,000h,0f0h,000h,000h,000h,007h,0ffh,0ffh	; 9f85  .<............
	defb 005h,017h,061h,073h,000h,000h,000h,0e0h,000h,000h,000h,00fh,0ffh,0ffh	; 9f93  ..as..........
	defb 007h,02eh,0a8h,018h,080h,000h,000h,0e0h,000h,000h,000h,01fh,0ffh,0ffh	; 9fa1  ..............
	defb 007h,097h,0f4h,00fh,000h,000h,000h,0e0h,000h,000h,000h,03fh,0ffh,0ffh	; 9faf  ...........?..
	defb 002h,0beh,0e8h,085h,000h,000h,000h,0e0h,000h,000h,000h,03fh,0ffh,0ffh	; 9fbd  ...........?..
	defb 00ch,019h,057h,023h,000h,000h,000h,0c0h,000h,000h,000h,03fh,0ffh,0ffh	; 9fcb  ..W#.......?..
	defb 00eh,02fh,0e0h,0c2h,000h,000h,000h,0c0h,000h,000h,000h,07fh,0ffh,0ffh	; 9fd9  ./............
	defb 00dh,030h,040h,000h,000h,000h,000h,080h,000h,000h,000h,0bfh,0ffh,0ffh	; 9fe7  .0@...........
	defb 00ah,040h,000h,000h,000h,000h,000h,0c0h,000h,00dh,015h,0ffh,0ffh,0ffh	; 9ff5  .@............
	defb 00ch,000h,000h,000h,000h,000h,000h,0c0h,00ah,0beh,0efh,0ffh,0ffh,0ffh	; a003  ..............
	defb 01ah,000h,000h,000h,000h,000h,000h,080h,037h,0ffh,0ffh,0ffh,0ffh,0ffh	; a011  ........7.....
	defb 015h,000h,000h,000h,000h,000h,000h,080h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh	; a01f  ........?.....
	defb 00eh,000h,000h,000h,000h,000h,000h,0c0h,07fh,0ffh,0ffh,0ffh,0ffh,0ffh	; a02d  ..............

; ----------------------------------------------------------------------
; DATOS dibujoAlaCerrada: Y cerrada: 32 x 10
;   0xa03b..0xa17d  (322 bytes)
DATA_dibujoAlaCerrada:
	defb 020h,00ah	; a03b
	defb 000h,000h,000h,0e0h,000h,0ffh,0ffh,0b0h,000h,00fh	; a03d  ..........
	defb 000h,000h,003h,0d7h,000h,0ffh,0ffh,000h,000h,000h	; a047  ..........
	defb 000h,000h,013h,0b5h,030h,0ffh,0f8h,000h,000h,000h	; a051  ....0.....
	defb 000h,000h,08bh,010h,0afh,0ffh,0d0h,000h,000h,000h	; a05b  ..........
	defb 000h,005h,0f1h,0a0h,005h,0ffh,0a0h,000h,000h,000h	; a065  ..........
	defb 000h,008h,0c0h,008h,082h,0fdh,040h,000h,000h,000h	; a06f  ......@...
	defb 000h,00fh,002h,0a2h,0a0h,0dah,000h,000h,000h,008h	; a079  ..........
	defb 000h,03ch,008h,01dh,0c0h,080h,000h,000h,000h,005h	; a083  .<........
	defb 020h,013h,03ch,0c2h,030h,000h,000h,000h,000h,003h	; a08d   .<.0.....
	defb 01bh,087h,0edh,0a8h,080h,080h,000h,000h,000h,007h	; a097  ..........
	defb 00dh,051h,040h,0c7h,0c0h,080h,000h,000h,000h,007h	; a0a1  .Q@.......
	defb 006h,0a0h,008h,000h,0b0h,0c0h,000h,000h,000h,003h	; a0ab  ..........
	defb 005h,012h,022h,020h,010h,0e0h,000h,000h,000h,003h	; a0b5  .." ......
	defb 006h,024h,069h,088h,000h,0c0h,000h,000h,000h,047h	; a0bf  .$i......G
	defb 003h,04fh,017h,0a2h,000h,0e0h,000h,000h,000h,06fh	; a0c9  .O.......o
	defb 004h,00bh,0cah,0a8h,000h,0e0h,000h,000h,000h,0bfh	; a0d3  ..........
	defb 003h,0c1h,071h,070h,000h,0f0h,000h,000h,001h,07fh	; a0dd  ..qp......
	defb 002h,0c8h,01ch,028h,000h,0f0h,000h,000h,000h,0ffh	; a0e7  ...(......
	defb 000h,090h,003h,0c0h,000h,0e8h,000h,000h,001h,0ffh	; a0f1  ..........
	defb 000h,0c8h,040h,0b0h,000h,0f4h,000h,000h,002h,0ffh	; a0fb  ..@.......
	defb 001h,0ddh,012h,010h,000h,0f8h,000h,000h,001h,0ffh	; a105  ..........
	defb 001h,08ah,0a8h,088h,000h,0f0h,000h,000h,001h,0ffh	; a10f  ..........
	defb 000h,0c7h,076h,020h,000h,0ech,000h,000h,003h,0ffh	; a119  ..v ......
	defb 001h,0c9h,0d8h,000h,000h,0f0h,000h,000h,017h,0ffh	; a123  ..........
	defb 001h,066h,008h,000h,000h,0e0h,000h,000h,0bfh,0ffh	; a12d  .f........
	defb 00bh,0c8h,000h,000h,000h,0c0h,000h,023h,0ffh,0ffh	; a137  .......#..
	defb 005h,0c0h,000h,000h,000h,0a0h,001h,0f7h,0ffh,0ffh	; a141  ..........
	defb 003h,000h,000h,000h,000h,0e0h,005h,0ffh,0ffh,0ffh	; a14b  ..........
	defb 005h,0c0h,000h,000h,000h,0c0h,00bh,0ffh,0ffh,0ffh	; a155  ..........
	defb 00bh,080h,000h,000h,000h,0c0h,01fh,0ffh,0ffh,0ffh	; a15f  ..........
	defb 005h,080h,000h,000h,000h,0e0h,01fh,0ffh,0ffh,0ffh	; a169  ..........
	defb 006h,000h,000h,000h,000h,0e0h,03fh,0ffh,0ffh,0ffh	; a173  ......?...

; ----------------------------------------------------------------------
; DATOS dibujoCabeza: Su cabeza: 16 x 4
;   0xa17d..0xa1bf  (66 bytes)
DATA_dibujoCabeza:
	defb 010h,004h	; a17d
	defb 000h,000h,0f8h,003h	; a17f
	defb 003h,0f8h,0e0h,001h	; a183
	defb 00dh,0d4h,0c0h,000h	; a187
	defb 01eh,0aah,080h,000h	; a18b
	defb 017h,0dch,080h,000h	; a18f
	defb 03fh,0aah,080h,000h	; a193
	defb 036h,014h,000h,000h	; a197
	defb 03ch,022h,000h,000h	; a19b
	defb 076h,011h,000h,000h	; a19f
	defb 02bh,0a6h,000h,000h	; a1a3
	defb 015h,00fh,080h,000h	; a1a7
	defb 082h,08dh,000h,000h	; a1ab
	defb 090h,026h,000h,000h	; a1af
	defb 0e2h,070h,000h,001h	; a1b3
	defb 055h,04ch,000h,001h	; a1b7
	defb 037h,064h,080h,001h	; a1bb

; ----------------------------------------------------------------------
; DATOS dibujoCabezaAbierta: Con la boca abierta: 24 x 4
;   0xa1bf..0xa221  (98 bytes)
DATA_dibujoCabezaAbierta:
	defb 018h,004h	; a1bf
	defb 000h,000h,0f8h,007h	; a1c1
	defb 003h,0f8h,0e0h,001h	; a1c5
	defb 00dh,0d4h,0c0h,000h	; a1c9
	defb 01eh,0aah,0c0h,000h	; a1cd
	defb 017h,05ch,080h,000h	; a1d1
	defb 03fh,0aah,080h,000h	; a1d5
	defb 036h,014h,000h,000h	; a1d9
	defb 03ch,022h,000h,000h	; a1dd
	defb 076h,011h,000h,000h	; a1e1
	defb 02bh,0a6h,080h,000h	; a1e5
	defb 035h,00fh,080h,000h	; a1e9
	defb 002h,08dh,0c0h,000h	; a1ed
	defb 000h,006h,0fch,060h	; a1f1
	defb 000h,000h,0ffh,0e0h	; a1f5
	defb 000h,019h,0ffh,0c0h	; a1f9
	defb 000h,00eh,0ffh,080h	; a1fd
	defb 000h,074h,0ffh,001h	; a201
	defb 000h,028h,0eeh,003h	; a205
	defb 011h,080h,0c0h,007h	; a209
	defb 00ah,0e0h,0e0h,00fh	; a20d
	defb 006h,040h,0f0h,01fh	; a211
	defb 002h,000h,0f8h,03fh	; a215
	defb 000h,000h,0fdh,0ffh	; a219
	defb 000h,000h,0ffh,0ffh	; a21d

; ----------------------------------------------------------------------
; DATOS dibujosFuego: El fuego que le queda debajo cuando pierde el cuerpo:
;   dos de 16 x 2
;   0xa221..0xa265  (68 bytes)
DATA_dibujosFuego:
	defb 010h,002h	; a221
	defb 022h,000h	; a223
	defb 0b8h,000h	; a225
	defb 0feh,000h	; a227
	defb 0b8h,000h	; a229
	defb 072h,080h	; a22b
	defb 098h,000h	; a22d
	defb 020h,081h	; a22f
	defb 008h,001h	; a231
	defb 020h,083h	; a233
	defb 000h,083h	; a235
	defb 000h,0c7h	; a237
	defb 010h,083h	; a239
	defb 000h,087h	; a23b
	defb 000h,0cfh	; a23d
	defb 000h,0dfh	; a23f
	defb 000h,0ffh	; a241
	defb 010h,002h	; a243
	defb 088h,001h	; a245
	defb 02eh,000h	; a247
	defb 07dh,000h	; a249
	defb 0feh,000h	; a24b
	defb 0bch,000h	; a24d
	defb 07eh,000h	; a24f
	defb 018h,000h	; a251
	defb 02ah,000h	; a253
	defb 044h,010h	; a255
	defb 028h,001h	; a257
	defb 084h,000h	; a259
	defb 020h,001h	; a25b
	defb 000h,080h	; a25d
	defb 010h,081h	; a25f
	defb 000h,083h	; a261
	defb 020h,007h	; a263

; ----------------------------------------------------------------------
; DATOS dibujosCuerpo: Su cuerpo: tres de 48 x 8
;   0xa265..0xa6eb  (1158 bytes)
DATA_dibujosCuerpo:
	defb 030h,008h	; a265
	defb 000h,003h,00dh,080h,0ffh,0a0h,000h,00bh	; a267  ........
	defb 000h,00fh,0bfh,020h,0ffh,0c0h,000h,007h	; a26f  ... ....
	defb 000h,00fh,0beh,070h,0ffh,080h,000h,003h	; a277  ...p....
	defb 000h,01bh,09ch,0f8h,0ffh,000h,000h,001h	; a27f  ........
	defb 000h,01bh,0c1h,0fch,0ffh,080h,000h,000h	; a287  ........
	defb 000h,00dh,0e2h,0fah,0ffh,040h,000h,000h	; a28f  .....@..
	defb 000h,00eh,0f9h,0f0h,0ffh,080h,000h,000h	; a297  ........
	defb 000h,005h,0f9h,063h,0ffh,040h,000h,000h	; a29f  ...c.@..
	defb 000h,006h,0fch,0cdh,0ffh,0e0h,000h,000h	; a2a7  ........
	defb 000h,002h,0beh,03ah,0ffh,0d0h,000h,000h	; a2af  ...:....
	defb 000h,001h,05ch,0ceh,0ffh,0e0h,000h,000h	; a2b7  ..\.....
	defb 000h,002h,0a9h,0e7h,0ffh,0f0h,000h,000h	; a2bf  ........
	defb 000h,000h,053h,0f3h,0ffh,0e8h,000h,000h	; a2c7  ..S.....
	defb 000h,001h,08fh,0a9h,0ffh,0e0h,000h,000h	; a2cf  ........
	defb 000h,000h,03fh,0d4h,0ffh,040h,000h,000h	; a2d7  ..?..@..
	defb 000h,01ch,07eh,0a8h,0feh,080h,000h,000h	; a2df  ..~.....
	defb 000h,03fh,03dh,000h,0fdh,000h,000h,001h	; a2e7  .?=.....
	defb 000h,03eh,0a8h,020h,0feh,000h,000h,003h	; a2ef  .>. ....
	defb 000h,03dh,000h,050h,0ffh,000h,000h,001h	; a2f7  .=.P....
	defb 000h,02eh,02ah,0e8h,0feh,000h,000h,001h	; a2ff  ..*.....
	defb 000h,004h,051h,050h,0ffh,000h,000h,001h	; a307  ..QP....
	defb 000h,000h,00fh,0a0h,0ffh,080h,000h,003h	; a30f  ........
	defb 000h,000h,04dh,050h,0ffh,0d2h,000h,003h	; a317  ..MP....
	defb 000h,000h,03fh,0a0h,0ffh,0fah,000h,007h	; a31f  ..?.....
	defb 000h,000h,03dh,040h,0ffh,0fch,000h,00bh	; a327  ..=@....
	defb 000h,000h,0fah,080h,0ffh,0f8h,000h,017h	; a32f  ........
	defb 000h,000h,0fdh,000h,0ffh,0f4h,000h,03fh	; a337  .......?
	defb 000h,000h,0eah,000h,0ffh,0f8h,000h,07fh	; a33f  ........
	defb 000h,000h,014h,000h,0ffh,0f0h,000h,03fh	; a347  .......?
	defb 000h,003h,0cah,000h,0ffh,0e0h,000h,07fh	; a34f  ........
	defb 000h,000h,020h,000h,0ffh,0c0h,000h,0ffh	; a357  .. .....
	defb 000h,000h,0f4h,000h,0ffh,080h,001h,07fh	; a35f  ........
	defb 000h,00fh,0c8h,000h,0ffh,0c0h,000h,0ffh	; a367  ........
	defb 000h,000h,038h,000h,0ffh,080h,001h,0ffh	; a36f  ..8.....
	defb 000h,000h,0f0h,000h,0ffh,0c0h,002h,0bfh	; a377  ........
	defb 000h,003h,000h,000h,0ffh,0e0h,001h,017h	; a37f  ........
	defb 000h,000h,034h,040h,0ffh,0f0h,000h,003h	; a387  ..4@....
	defb 000h,000h,0e8h,088h,0ffh,0e8h,000h,001h	; a38f  ........
	defb 000h,000h,0d4h,010h,0ffh,0f4h,000h,003h	; a397  ........
	defb 000h,000h,03ah,030h,0ffh,0fah,000h,003h	; a39f  ..:0....
	defb 000h,000h,005h,030h,0ffh,0ffh,000h,003h	; a3a7  ...0....
	defb 000h,000h,00eh,0c0h,0ffh,0ffh,0c0h,007h	; a3af  ........
	defb 000h,000h,001h,0c0h,0ffh,0ffh,0c0h,00bh	; a3b7  ........
	defb 000h,000h,003h,0c0h,0ffh,0f8h,030h,007h	; a3bf  ......0.
	defb 000h,000h,007h,030h,0ffh,0d0h,000h,003h	; a3c7  ...0....
	defb 000h,003h,08fh,0b0h,0ffh,0a0h,000h,003h	; a3cf  ........
	defb 000h,00fh,0ffh,0c0h,0ffh,0c0h,000h,007h	; a3d7  ........
	defb 000h,003h,0c0h,080h,0ffh,0a0h,000h,007h	; a3df  ........
	defb 030h,008h,005h,014h,0c4h,000h,0e0h,000h	; a3e7  0.......
	defb 000h,03fh,00eh,0bbh,0ffh,000h,040h,000h	; a3ef  .?....@.
	defb 000h,013h,00dh,07bh,07fh,0c0h,080h,000h	; a3f7  ...{....
	defb 000h,001h,01fh,0edh,0bfh,0ach,080h,000h	; a3ff  ........
	defb 000h,000h,007h,0fch,0dfh,05eh,080h,000h	; a407  .....^..
	defb 000h,000h,00fh,06ah,066h,03ah,000h,000h	; a40f  ...jf:..
	defb 000h,000h,01eh,0f7h,03dh,07dh,080h,000h	; a417  ....=}..
	defb 000h,000h,00eh,0eeh,08dh,07dh,080h,000h	; a41f  .....}..
	defb 000h,000h,006h,0f7h,040h,01bh,0c0h,000h	; a427  ....@...
	defb 000h,000h,00fh,07fh,0e0h,086h,0c0h,000h	; a42f  ........
	defb 000h,000h,007h,0bdh,07ch,0e0h,0a0h,000h	; a437  ....|...
	defb 000h,000h,001h,0dfh,0b8h,0ech,0d0h,000h	; a43f  ........
	defb 000h,000h,000h,0ddh,051h,0d8h,0c0h,000h	; a447  ....Q...
	defb 000h,001h,00fh,06eh,0b1h,0d0h,080h,000h	; a44f  ...n....
	defb 000h,003h,03dh,07fh,073h,0f0h,000h,000h	; a457  ..=.s...
	defb 000h,001h,03fh,0bah,0a0h,020h,000h,000h	; a45f  ..?.. ..
	defb 000h,003h,01fh,0cfh,063h,0c0h,080h,000h	; a467  ....c...
	defb 000h,007h,00bh,002h,08fh,0e0h,0c0h,000h	; a46f  ........
	defb 000h,007h,000h,000h,00fh,0d0h,0a0h,030h	; a477  .......0
	defb 000h,003h,000h,000h,00fh,0e0h,0d0h,0d0h	; a47f  ........
	defb 000h,007h,000h,003h,033h,040h,0efh,0a0h	; a487  ....3@..
	defb 000h,00fh,000h,00ch,0f8h,000h,0ffh,000h	; a48f  ........
	defb 000h,007h,000h,036h,0d5h,040h,0feh,000h	; a497  ...6.@..
	defb 000h,00fh,000h,0f8h,0fah,080h,0fch,000h	; a49f  ........
	defb 000h,01fh,001h,054h,0d5h,000h,0f8h,000h	; a4a7  ...T....
	defb 000h,03fh,001h,0e8h,0e0h,000h,0d0h,000h	; a4af  .?......
	defb 000h,01fh,003h,054h,004h,000h,0a0h,000h	; a4b7  ...T....
	defb 000h,03fh,00bh,0c8h,0f0h,000h,040h,000h	; a4bf  .?....@.
	defb 000h,07fh,000h,060h,00eh,000h,080h,000h	; a4c7  ...`....
	defb 000h,03fh,03fh,0d3h,0fdh,000h,000h,000h	; a4cf  .??.....
	defb 000h,05fh,008h,0e1h,04eh,000h,000h,004h	; a4d7  ._..N...
	defb 000h,02fh,003h,0c0h,03ch,000h,000h,00ah	; a4df  ./..<...
	defb 000h,01fh,00ch,010h,0c1h,000h,080h,006h	; a4e7  ........
	defb 000h,03fh,000h,020h,002h,080h,0c0h,002h	; a4ef  .?. ....
	defb 000h,01fh,001h,050h,00dh,000h,0e0h,000h	; a4f7  ...P....
	defb 000h,00fh,003h,089h,03ah,080h,0f0h,000h	; a4ff  ....:...
	defb 000h,01fh,000h,0d3h,01dh,000h,0f8h,000h	; a507  ........
	defb 000h,01bh,000h,0ebh,00eh,080h,0f4h,000h	; a50f  ........
	defb 020h,011h,000h,036h,005h,044h,0fah,000h	; a517   ..6.D..
	defb 010h,000h,000h,004h,0cah,08ch,0fdh,000h	; a51f  ........
	defb 000h,000h,000h,02fh,001h,050h,0f8h,000h	; a527  .../.P..
	defb 000h,001h,000h,0feh,003h,030h,0f0h,000h	; a52f  .....0..
	defb 010h,003h,005h,078h,001h,060h,0e0h,000h	; a537  ...x.`..
	defb 0f8h,003h,00fh,080h,000h,0f0h,0c0h,001h	; a53f  ........
	defb 018h,001h,000h,000h,001h,0ech,0e0h,002h	; a547  ........
	defb 000h,000h,000h,000h,0f3h,0cch,0f0h,050h	; a54f  .......P
	defb 000h,000h,000h,003h,0fdh,0f0h,0fbh,0b0h	; a557  ........
	defb 000h,001h,000h,000h,0fch,030h,0ffh,0f8h	; a55f  .....0..
	defb 000h,003h,030h,008h,000h,033h,0f0h,000h	; a567  ..0..3..
	defb 0feh,000h,000h,02fh,000h,069h,0cah,000h	; a56f  .../.i..
	defb 0fah,000h,000h,01fh,000h,0d4h,0c4h,040h	; a577  .......@
	defb 0fch,000h,000h,00fh,000h,068h,0cbh,020h	; a57f  .....h. 
	defb 0f8h,000h,000h,007h,000h,0d1h,03fh,010h	; a587  ......?.
	defb 0f4h,000h,000h,003h,000h,063h,0f1h,090h	; a58f  .....c..
	defb 0f8h,000h,000h,003h,000h,0d3h,004h,0d0h	; a597  ........
	defb 0fch,000h,000h,007h,000h,063h,0aah,060h	; a59f  .....c.`
	defb 0feh,000h,000h,007h,000h,034h,07dh,040h	; a5a7  .....4}@
	defb 0fdh,000h,000h,00fh,000h,038h,0fah,000h	; a5af  .....8..
	defb 0f8h,000h,000h,017h,000h,003h,0f4h,000h	; a5b7  ........
	defb 0d0h,000h,000h,02fh,003h,0cfh,0a8h,000h	; a5bf  .../....
	defb 0a0h,000h,000h,05fh,00fh,04fh,050h,000h	; a5c7  ..._.OP.
	defb 0c0h,000h,000h,03fh,00fh,0a2h,0a2h,000h	; a5cf  ...?....
	defb 0c0h,000h,000h,01fh,00fh,0d1h,004h,040h	; a5d7  .......@
	defb 0c0h,000h,000h,00fh,00ah,0a0h,00ah,000h	; a5df  ........
	defb 080h,000h,000h,00fh,001h,001h,03dh,040h	; a5e7  ......=@
	defb 0c0h,000h,000h,007h,000h,002h,02ah,020h	; a5ef  ......* 
	defb 0e0h,010h,000h,007h,000h,000h,0f5h,040h	; a5f7  .......@
	defb 0f4h,050h,000h,00fh,000h,000h,0dah,000h	; a5ff  .P......
	defb 0feh,0e0h,000h,01fh,000h,004h,0f5h,000h	; a607  ........
	defb 0ffh,0c0h,000h,02fh,000h,009h,0eah,000h	; a60f  .../....
	defb 0feh,080h,000h,01fh,000h,033h,0d4h,000h	; a617  .....3..
	defb 0fdh,000h,000h,03fh,000h,023h,06ah,000h	; a61f  ...?.#j.
	defb 0f8h,000h,000h,07fh,000h,0d3h,0d4h,000h	; a627  ........
	defb 0f0h,000h,000h,0ffh,000h,086h,0a8h,000h	; a62f  ........
	defb 0e0h,000h,000h,0ffh,007h,0f3h,010h,000h	; a637  ........
	defb 0e0h,000h,000h,0ffh,000h,081h,0c0h,000h	; a63f  ........
	defb 0e0h,000h,001h,07fh,00fh,0f4h,03ch,000h	; a647  ......<.
	defb 0c0h,000h,000h,0ffh,005h,033h,0fch,000h	; a64f  .....3..
	defb 080h,000h,000h,07fh,000h,0c0h,03ch,000h	; a657  ......<.
	defb 0c0h,000h,000h,03fh,003h,000h,0f2h,000h	; a65f  ...?....
	defb 0e0h,000h,000h,01fh,000h,053h,001h,000h	; a667  .....S..
	defb 0f0h,000h,000h,02fh,000h,028h,0cah,080h	; a66f  .../.(..
	defb 0e8h,000h,000h,01fh,000h,0d4h,035h,000h	; a677  ......5.
	defb 0f0h,000h,000h,00fh,000h,0e8h,03eh,080h	; a67f  ......>.
	defb 0f8h,000h,000h,017h,000h,0d4h,00dh,040h	; a687  .......@
	defb 0fch,000h,080h,00bh,000h,06ah,00fh,080h	; a68f  .....j..
	defb 0fah,000h,040h,001h,000h,054h,003h,044h	; a697  ..@..T.D
	defb 0fch,000h,020h,000h,000h,03ah,003h,0ach	; a69f  .. ..:..
	defb 0feh,000h,030h,000h,000h,034h,080h,0d0h	; a6a7  ..0..4..
	defb 0fdh,000h,018h,000h,000h,039h,080h,03ah	; a6af  .....9.:
	defb 0feh,000h,010h,000h,000h,017h,000h,07fh	; a6b7  ........
	defb 0fdh,000h,000h,000h,000h,00eh,00ch,0ech	; a6bf  ........
	defb 0fch,000h,000h,000h,000h,02dh,037h,0d0h	; a6c7  .....-7.
	defb 0d0h,000h,000h,000h,003h,07fh,08bh,080h	; a6cf  ........
	defb 0a0h,000h,000h,003h,00dh,0d7h,000h,000h	; a6d7  ........
	defb 0c0h,000h,000h,00fh,00ah,002h,000h,000h	; a6df  ........
	defb 0c0h,000h,041h,077h	; a6e7

; ----------------------------------------------------------------------
; DATOS dibujoGranadas: El premio de cinco granadas: 16 x 6
;   0xa6eb..0xa74d  (98 bytes)
DATA_dibujoGranadas:
	defb 010h,006h	; a6eb
	defb 000h,007h,0e0h,0ffh,0e0h,00fh	; a6ed
	defb 000h,00fh,0c0h,0ffh,0c0h,01fh	; a6f3
	defb 000h,01fh,080h,0ffh,080h,03fh	; a6f9
	defb 000h,03fh,000h,0ffh,000h,00fh	; a6ff
	defb 000h,007h,0c0h,0feh,000h,01fh	; a705
	defb 000h,007h,080h,0fch,000h,03fh	; a70b
	defb 000h,007h,000h,09bh,060h,000h	; a711
	defb 000h,00eh,000h,000h,000h,000h	; a717
	defb 064h,08ch,0dfh,000h,000h,000h	; a71d
	defb 094h,099h,024h,000h,000h,000h	; a723
	defb 084h,095h,024h,020h,000h,001h	; a729
	defb 047h,0a5h,024h,010h,000h,001h	; a72f
	defb 024h,085h,024h,080h,000h,001h	; a735
	defb 014h,0a5h,024h,040h,000h,001h	; a73b
	defb 094h,0a5h,024h,000h,000h,001h	; a741
	defb 064h,098h,0c4h,000h,002h,011h	; a747

; ----------------------------------------------------------------------
; DATOS dibujoTraje: El traje: 16 x 4
;   0xa74d..0xa78f  (66 bytes)
DATA_dibujoTraje:
	defb 010h,004h	; a74d
	defb 002h,000h,028h,074h	; a74f
	defb 0d5h,08bh,000h,020h	; a753
	defb 008h,050h,022h,004h	; a757
	defb 0c0h,023h,017h,088h	; a75b
	defb 0c0h,003h,01ch,018h	; a75f
	defb 0c3h,043h,008h,010h	; a763
	defb 033h,04eh,080h,000h	; a767
	defb 038h,01ch,080h,001h	; a76b
	defb 07fh,0feh,080h,000h	; a76f
	defb 03fh,0fch,080h,001h	; a773
	defb 03ch,0beh,080h,000h	; a777
	defb 03fh,0fch,080h,001h	; a77b
	defb 0c8h,013h,000h,000h	; a77f
	defb 0e7h,0cfh,000h,000h	; a783
	defb 0ffh,0f5h,000h,000h	; a787
	defb 0cch,033h,000h,000h	; a78b

; ----------------------------------------------------------------------
; DATOS dibujosEscudo: Lo que da vueltas alrededor con el traje puesto: dos de
;   16 x 8
;   0xa78f..0xa893  (260 bytes)
DATA_dibujosEscudo:
	defb 010h,008h	; a78f
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; a791  ........
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; a799  ........
	defb 000h,000h,000h,000h,0ffh,0ffh,0feh,0ffh	; a7a1  ........
	defb 000h,000h,000h,000h,0ffh,09dh,0ddh,05fh	; a7a9  ......._
	defb 000h,040h,002h,000h,0fbh,00ah,0a8h,0bfh	; a7b1  .@......
	defb 000h,004h,017h,040h,0fdh,011h,040h,01fh	; a7b9  ...@..@.
	defb 002h,04eh,082h,000h,0f8h,000h,028h,02fh	; a7c1  .N....(/
	defb 000h,0e4h,010h,080h,0f4h,000h,044h,01fh	; a7c9  ......D.
	defb 002h,040h,039h,0c0h,0f8h,011h,000h,01fh	; a7d1  .@9.....
	defb 007h,004h,010h,080h,0f0h,021h,082h,01fh	; a7d9  .....!..
	defb 002h,000h,000h,000h,0f8h,0fbh,0cdh,03fh	; a7e1  .......?
	defb 000h,000h,000h,080h,0f4h,05fh,0eah,01fh	; a7e9  ....._..
	defb 000h,080h,001h,000h,0fah,03fh,0f4h,00fh	; a7f1  .....?..
	defb 001h,0c0h,00bh,0a0h,0fch,01fh,0e0h,00fh	; a7f9  ........
	defb 000h,080h,001h,000h,0feh,03fh,0d4h,05fh	; a801  .....?._
	defb 001h,000h,000h,000h,0fch,05fh,0fah,0bfh	; a809  ....._..
	defb 010h,008h,001h,004h,000h,080h,0fch,071h	; a811  .......q
	defb 0eeh,03fh,001h,000h,010h,080h,0f8h,03bh	; a819  .?.....;
	defb 086h,017h,000h,004h,000h,080h,0ech,050h	; a821  .......P
	defb 044h,007h,011h,01bh,013h,058h,0c0h,000h	; a829  D....X..
	defb 000h,003h,006h,0a4h,0b8h,080h,0a0h,000h	; a831  ........
	defb 000h,001h,011h,004h,010h,090h,0c0h,000h	; a839  ........
	defb 002h,007h,011h,000h,000h,010h,000h,040h	; a841  .......@
	defb 043h,040h,0adh,004h,011h,06bh,000h,0b1h	; a849  C@...k..
	defb 086h,080h,010h,000h,010h,010h,001h,0ebh	; a851  ........
	defb 0c7h,0c4h,018h,000h,000h,000h,0c0h,0ffh	; a859  ........
	defb 0efh,0e3h,000h,000h,000h,010h,0e1h,0ffh	; a861  ........
	defb 0ffh,0c1h,008h,000h,000h,020h,042h,07fh	; a869  ..... B.
	defb 0fdh,003h,0bdh,080h,002h,0d4h,000h,03fh	; a871  .......?
	defb 0f8h,001h,008h,000h,000h,020h,042h,07fh	; a879  ..... B.
	defb 0fdh,083h,000h,000h,000h,000h,0e7h,0ffh	; a881  ........
	defb 0ffh,0d7h,008h,000h,000h,020h,0c3h,0ffh	; a889  ..... ..
	defb 0ffh,08fh	; a891

; ----------------------------------------------------------------------
; DATOS dondeTablasColor: Donde empieza cada tabla de color, desde 0x7F04
;   0xa893..0xa8a2  (15 bytes)
DATA_dondeTablasColor:
	defb 000h,008h,00eh,01fh,030h,041h,04dh,05fh,06ah,072h,077h,07ch,08ah,000h,000h	; a893  ....0AM_jrw|...

; ----------------------------------------------------------------------
; DATOS dondeColores: Donde empiezan los colores de cada pantalla, desde
;   0xA8D4
;   0xa8a2..0xa8d4  (50 bytes)
DATA_dondeColores:
	defw 00000h,00017h,0002fh,0004ch,0005eh,00071h,0007ch,0008bh	; a8a2
	defw 00098h,000a9h,000bah,000cah,000d6h,000e8h,000fch,0010ch	; a8b2
	defw 0011ah,00137h,00147h,0015ah,0016ch,00181h,00195h,00000h	; a8c2
	defw 00000h	; a8d2

; ----------------------------------------------------------------------
; DATOS coloresPiezas: Un color por pieza. Hasta 0x78, un atributo para toda;
;   desde 0x80, el numero de una tabla
;   0xa8d4..0xaa77  (419 bytes)
DATA_coloresPiezas:
	defb 000h,007h,007h,006h,006h,006h,006h,006h,006h,006h,005h,005h,005h,007h,005h,08ch	; a8d4  ................
	defb 08bh,08bh,002h,004h,004h,005h,004h,007h,006h,006h,004h,006h,006h,006h,006h,006h	; a8e4  ................
	defb 08ch,08bh,08bh,08bh,08bh,08bh,004h,081h,004h,004h,004h,080h,004h,004h,004h,007h	; a8f4  ................
	defb 007h,006h,004h,006h,006h,006h,006h,006h,006h,005h,005h,005h,005h,005h,005h,004h	; a904  ................
	defb 007h,005h,08ch,08bh,002h,004h,004h,004h,081h,004h,004h,004h,007h,006h,006h,006h	; a914  ................
	defb 007h,006h,006h,006h,005h,005h,005h,005h,005h,005h,005h,005h,004h,004h,006h,007h	; a924  ................
	defb 006h,006h,006h,006h,001h,004h,081h,004h,001h,005h,005h,005h,004h,004h,089h,088h	; a934  ................
	defb 088h,089h,088h,088h,001h,001h,005h,007h,007h,002h,002h,005h,001h,001h,089h,089h	; a944  ................
	defb 088h,088h,005h,007h,007h,088h,086h,002h,085h,007h,005h,001h,001h,089h,089h,088h	; a954  ................
	defb 088h,088h,088h,005h,007h,007h,002h,005h,001h,001h,005h,005h,005h,007h,086h,089h	; a964  ................
	defb 088h,088h,088h,089h,088h,088h,088h,005h,005h,001h,001h,001h,001h,001h,001h,007h	; a974  ................
	defb 007h,005h,005h,086h,002h,002h,089h,088h,089h,088h,001h,001h,001h,089h,089h,089h	; a984  ................
	defb 088h,088h,088h,005h,005h,001h,085h,007h,086h,002h,001h,001h,001h,001h,007h,007h	; a994  ................
	defb 089h,088h,089h,088h,005h,001h,001h,082h,082h,001h,089h,088h,086h,007h,002h,083h	; a9a4  ................
	defb 083h,001h,089h,088h,086h,001h,001h,005h,001h,001h,001h,001h,001h,001h,084h,084h	; a9b4  ................
	defb 084h,084h,089h,088h,088h,088h,085h,005h,007h,007h,007h,007h,001h,084h,084h,084h	; a9c4  ................
	defb 084h,001h,089h,089h,088h,088h,088h,007h,005h,088h,088h,002h,001h,001h,084h,084h	; a9d4  ................
	defb 084h,084h,089h,088h,088h,005h,005h,005h,002h,002h,001h,001h,084h,084h,089h,005h	; a9e4  ................
	defb 088h,088h,007h,08ch,08bh,08bh,002h,002h,004h,004h,004h,004h,004h,004h,004h,004h	; a9f4  ................
	defb 004h,004h,004h,080h,005h,005h,005h,001h,001h,082h,082h,082h,082h,001h,001h,001h	; aa04  ................
	defb 001h,001h,007h,007h,002h,002h,007h,001h,082h,082h,082h,082h,001h,001h,001h,086h	; aa14  ................
	defb 089h,088h,089h,088h,089h,088h,005h,005h,002h,001h,001h,082h,082h,082h,082h,083h	; aa24  ................
	defb 083h,001h,001h,089h,088h,001h,007h,001h,089h,088h,002h,002h,001h,082h,082h,083h	; aa34  ................
	defb 083h,001h,001h,001h,089h,089h,088h,088h,089h,088h,001h,007h,007h,087h,086h,001h	; aa44  ................
	defb 002h,001h,082h,082h,082h,082h,001h,001h,001h,001h,001h,002h,002h,002h,002h,089h	; aa54  ................
	defb 088h,088h,088h,085h,007h,001h,082h,082h,082h,082h,001h,007h,007h,007h,002h,007h	; aa64  ................
	defb 000h,000h,000h	; aa74

; ----------------------------------------------------------------------
; DATOS letra: La letra: 59 caracteres, del espacio a la Z. Del ! al . y del :
;   al @ son trozos del marcador
;   0xaa77..0xac4f  (472 bytes)
DATA_letra:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; aa77  ........
	defb 000h,055h,02bh,055h,023h,055h,02bh,0ffh	; aa7f  .U+U#U+.
	defb 000h,055h,02bh,055h,02bh,055h,02bh,07fh	; aa87  .U+U+U+.
	defb 000h,06ah,040h,07ah,000h,06ah,000h,06ah	; aa8f  .j@z.j.j
	defb 060h,0f0h,0c8h,0c4h,0c4h,0c8h,0f0h,060h	; aa97  `......`
	defb 000h,000h,000h,001h,002h,00eh,009h,00bh	; aa9f  ........
	defb 000h,01eh,02fh,0b8h,019h,0efh,0eeh,051h	; aaa7  ../....Q
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; aaaf  ........
	defb 007h,007h,00eh,007h,001h,004h,005h,003h	; aab7  ........
	defb 0bfh,07bh,048h,0b7h,0ach,01bh,07ah,075h	; aabf  .{H...zu
	defb 080h,080h,004h,0ffh,0b0h,080h,000h,000h	; aac7  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; aacf  ........
	defb 02dh,05eh,0eeh,054h,038h,070h,03ch,00eh	; aad7  -^.T8p<.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; aadf  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; aae7  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; aaef  ........
	defb 000h,07ch,0e6h,0eah,0f2h,0e2h,07ch,000h	; aaf7  .|....|.
	defb 000h,038h,078h,038h,038h,038h,07ch,000h	; aaff  .8x888|.
	defb 000h,07ch,08eh,01eh,07ch,0f0h,0feh,000h	; ab07  .|..|...
	defb 000h,07ch,08eh,03ch,00eh,08eh,07ch,000h	; ab0f  .|.<..|.
	defb 000h,01ch,03ch,05ch,09ch,0feh,01ch,000h	; ab17  ..<\....
	defb 000h,0feh,0e0h,0fch,00eh,08eh,07ch,000h	; ab1f  ......|.
	defb 000h,07ch,0e0h,0fch,0e2h,0e2h,07ch,000h	; ab27  .|....|.
	defb 000h,0feh,00eh,01ch,038h,070h,070h,000h	; ab2f  ....8pp.
	defb 000h,07ch,0e2h,07ch,0e2h,0e2h,07ch,000h	; ab37  .|.|..|.
	defb 000h,07ch,08eh,08eh,07eh,00eh,07ch,000h	; ab3f  .|..~.|.
	defb 000h,008h,006h,003h,003h,001h,001h,001h	; ab47  ........
	defb 000h,000h,000h,000h,080h,0c0h,0c0h,0e0h	; ab4f  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ab57  ........
	defb 0e0h,0e0h,0f0h,0f0h,0f0h,0f0h,0e0h,0e0h	; ab5f  ........
	defb 001h,001h,001h,003h,003h,006h,008h,000h	; ab67  ........
	defb 0e0h,0c0h,0c0h,080h,000h,000h,000h,000h	; ab6f  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ab77  ........
	defb 000h,07ch,0e2h,0e2h,0feh,0e2h,0e2h,000h	; ab7f  .|......
	defb 000h,0fch,0e2h,0fch,0e2h,0e2h,0fch,000h	; ab87  ........
	defb 000h,07ch,0e2h,0e0h,0e0h,0e2h,07ch,000h	; ab8f  .|....|.
	defb 000h,0fch,0e2h,0e2h,0e2h,0e2h,0fch,000h	; ab97  ........
	defb 000h,0feh,0e0h,0f8h,0e0h,0e0h,0feh,000h	; ab9f  ........
	defb 000h,0feh,0e0h,0e0h,0f8h,0e0h,0e0h,000h	; aba7  ........
	defb 000h,07ch,0e2h,0e0h,0e6h,0e2h,07eh,000h	; abaf  .|....~.
	defb 000h,0e2h,0e2h,0feh,0e2h,0e2h,0e2h,000h	; abb7  ........
	defb 000h,07ch,038h,038h,038h,038h,07ch,000h	; abbf  .|8888|.
	defb 000h,00eh,00eh,00eh,00eh,08eh,07ch,000h	; abc7  ......|.
	defb 000h,0ech,0f0h,0e0h,0f0h,0e8h,0e6h,000h	; abcf  ........
	defb 000h,0e0h,0e0h,0e0h,0e0h,0e0h,0feh,000h	; abd7  ........
	defb 000h,0c2h,0e6h,0dah,0e2h,0e2h,0e2h,000h	; abdf  ........
	defb 000h,0c2h,0e2h,0f2h,0eah,0e6h,0e2h,000h	; abe7  ........
	defb 000h,07ch,0e2h,0e2h,0e2h,0e2h,07ch,000h	; abef  .|....|.
	defb 000h,0fch,0e2h,0e2h,0fch,0e0h,0e0h,000h	; abf7  ........
	defb 000h,07ch,0e2h,0e2h,0e2h,0eah,07ch,002h	; abff  .|....|.
	defb 000h,0fch,0e2h,0e4h,0f8h,0e4h,0e2h,000h	; ac07  ........
	defb 000h,07ch,0e2h,078h,004h,0e2h,07ch,000h	; ac0f  .|.x..|.
	defb 000h,0feh,038h,038h,038h,038h,038h,000h	; ac17  ..88888.
	defb 000h,0e2h,0e2h,0e2h,0e2h,0e2h,07ch,000h	; ac1f  ......|.
	defb 000h,0e2h,0e2h,074h,074h,038h,010h,000h	; ac27  ...tt8..
	defb 000h,0e2h,0e2h,0e2h,0dah,0e6h,0c2h,000h	; ac2f  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ac37  ........
	defb 000h,08eh,08eh,07eh,00eh,08eh,07ch,000h	; ac3f  ...~..|.
	defb 000h,0feh,08eh,01ch,038h,070h,0feh,000h	; ac47  ....8p..

; ======================================================================
; CODIGO 0xac4f..0xacfe  (175 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL SONIDO DE UN SPECTRUM ===== Una rutina de efectos que mueve el altavoz del Spectrum: escribe en el puerto 0xFE y cambia el bit 4.
; El efecto que suena va en 0xAC50, y los POKE 0 que el programa hace todavia al disparar, al coger y al morir un enemigo son lo que queda
; de pedirlos. Aqui no la llama nadie
; ----------------------------------------------------------------------
altavoz:
	ld a,000h		;ac4f   ; el efecto pedido
	and a			;ac51
	jr nz,altavoz_efecto		;ac52   ; ninguno: una espera
altavoz_espera:
	ld bc,00050h		;ac54
altavoz_espera_1:
	dec bc			;ac57
	ld a,b			;ac58
	or c			;ac59
	jr nz,altavoz_espera_1		;ac5a
	ret			;ac5c
altavoz_efecto:
	ld b,a			;ac5d
	bit 7,a		;ac5e   ; bit 7: ya esta en marcha
	jr nz,altavoz_paso		;ac60
	set 7,a		;ac62   ; si no, lo marca y busca donde empieza en la tabla
	ld (0ac50h),a		;ac64   ; escribe dentro de la instruccion de 0xAC4F
	xor a			;ac67
	ld hl,0ad01h		;ac68
altavoz_busca:
	cp (hl)			;ac6b   ; los efectos acaban en 0
	inc hl			;ac6c
	jr nz,altavoz_busca		;ac6d
	djnz altavoz_busca		;ac6f
	ld (0acffh),hl		;ac71
altavoz_paso:
	ld hl,(0acffh)		;ac74   ; por donde va
	ld a,(hl)			;ac77
	inc hl			;ac78
	ld (0acffh),hl		;ac79
	and a			;ac7c   ; un 0: se acabo
	jr nz,altavoz_orden_1		;ac7d
	ld (0ac50h),a		;ac7f   ; escribe dentro de la instruccion de 0xAC4F
	ret			;ac82
altavoz_orden_1:
	dec a			;ac83
	jr nz,altavoz_orden_2		;ac84
	ld e,019h		;ac86   ; 25 vueltas, cada vez mas cortas
	xor a			;ac88
altavoz_orden_1_1:
	out (0feh),a		;ac89   ; el altavoz del Spectrum
	xor 010h		;ac8b   ; cambia el bit 4
	ld d,e			;ac8d
altavoz_orden_1_2:
	dec d			;ac8e
	jr nz,altavoz_orden_1_2		;ac8f
	dec e			;ac91
	jr nz,altavoz_orden_1_1		;ac92
	ret			;ac94
altavoz_orden_2:
	dec a			;ac95
	jr nz,altavoz_orden_3		;ac96
	ld e,009h		;ac98   ; siempre igual de largas: un tono
	xor a			;ac9a
altavoz_orden_2_1:
	out (0feh),a		;ac9b
	xor 010h		;ac9d
	ld d,e			;ac9f
altavoz_orden_2_2:
	dec d			;aca0
	jr nz,altavoz_orden_2_2		;aca1
	dec c			;aca3
	jr nz,altavoz_orden_2_1		;aca4
	ret			;aca6
altavoz_orden_3:
	dec a			;aca7
	jr nz,altavoz_orden_4		;aca8
	ld e,005h		;acaa
	xor a			;acac
altavoz_orden_3_1:
	out (0feh),a		;acad
	ld a,r		;acaf   ; el registro R: ruido
	ld d,a			;acb1
	and 010h		;acb2
altavoz_orden_3_2:
	dec d			;acb4
	jr nz,altavoz_orden_3_2		;acb5
	dec e			;acb7
	jr nz,altavoz_orden_3_1		;acb8
	ret			;acba
altavoz_orden_4:
	dec a			;acbb
	jr nz,altavoz_orden_5		;acbc
	ld e,005h		;acbe
altavoz_orden_4_1:
	ld a,r		;acc0   ; ruido, y ratos tambien al azar
	and 010h		;acc2
	out (0feh),a		;acc4
	ld a,r		;acc6
	and 03fh		;acc8
	add a,064h		;acca
	ld d,a			;accc
altavoz_orden_4_2:
	dec d			;accd
	jr nz,altavoz_orden_4_2		;acce
	dec e			;acd0
	jr nz,altavoz_orden_4_1		;acd1
	ret			;acd3
altavoz_orden_5:
	dec a			;acd4
	jr nz,altavoz_orden_6		;acd5
	ld e,01eh		;acd7
	xor a			;acd9
	ld b,064h		;acda
altavoz_orden_5_1:
	out (0feh),a		;acdc
	xor 010h		;acde
	bit 0,b		;ace0
	jr z,altavoz_orden_5_3		;ace2
	ld d,b			;ace4
altavoz_orden_5_2:
	dec d			;ace5
	jr nz,altavoz_orden_5_2		;ace6
altavoz_orden_5_3:
	inc b			;ace8
	dec e			;ace9
	jr nz,altavoz_orden_5_1		;acea
	ret			;acec
altavoz_orden_6:
	ld e,032h		;aced
	xor a			;acef
altavoz_orden_6_1:
	out (0feh),a		;acf0
	xor 010h		;acf2
	ld d,e			;acf4
altavoz_orden_6_2:
	inc d			;acf5
	jr nz,altavoz_orden_6_2		;acf6
	dec e			;acf8
	jr nz,altavoz_orden_6_1		;acf9
	jp altavoz_orden_1_1		;acfb   ; y acaba con la orden 1

; ----------------------------------------------------------------------
; DATOS pAltavoz: Por donde va el efecto
;   0xacfe..0xad01  (3 bytes)
DATA_pAltavoz:
	defb 000h,000h,000h	; acfe

; ----------------------------------------------------------------------
; DATOS efectosAltavoz: Sus efectos: una ristra de ordenes (1 a 6) por efecto,
;   acabada en 0; relleno
;   0xad01..0xad7b  (122 bytes)
DATA_efectosAltavoz:
	defb 000h,004h,004h,003h,004h,004h,003h,001h,002h,001h,003h,004h,004h,003h,004h,004h	; ad01  ................
	defb 000h,002h,001h,002h,003h,003h,003h,000h,001h,002h,005h,000h,005h,003h,001h,002h	; ad11  ................
	defb 002h,002h,000h,004h,004h,004h,003h,003h,004h,004h,003h,005h,004h,004h,003h,004h	; ad21  ................
	defb 004h,004h,005h,004h,004h,003h,004h,004h,004h,003h,004h,004h,005h,004h,004h,004h	; ad31  ................
	defb 001h,004h,003h,004h,004h,004h,005h,001h,004h,001h,003h,004h,003h,004h,003h,001h	; ad41  ................
	defb 001h,000h,003h,003h,001h,003h,001h,002h,002h,002h,001h,003h,001h,003h,003h,000h	; ad51  ................
	defb 004h,004h,003h,004h,004h,004h,003h,004h,004h,004h,003h,004h,004h,004h,000h,005h	; ad61  ................
	defb 002h,000h,006h,002h,000h,000h,000h,000h,000h,000h	; ad71  ..........

; ----------------------------------------------------------------------
; DATOS fichas: Las fichas de la partida: enemigos, disparos, tiros, balas,
;   explosiones, choques y protagonista. En la cinta, ceros
;   0xad7b..0xaecf  (340 bytes)
DATA_fichas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ad7b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ad8b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ad9b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; adab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; adbb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; adcb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; addb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; adeb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; adfb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae0b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae1b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae2b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae3b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae4b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae5b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae6b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae7b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,05fh,03eh,001h,0b7h,028h,02dh,0dbh,01fh	; ae8b  ........_>..(-..
	defb 02fh,04fh,07bh,0feh,048h,038h,025h,0feh,04bh,028h,011h,0feh,04ah,028h,010h,0feh	; ae9b  /O{.H8%.K(..J(..
	defb 049h,028h,00fh,0feh,048h,028h,00eh,0feh,04ch,028h,00dh,0c9h,0cbh,041h,0c9h,0cbh	; aeab  I(..H(..L(...A..
	defb 049h,0c9h,0cbh,051h,0c9h,0cbh,059h,0c9h,0cbh,061h,0c9h,07bh,0cdh,05eh,0bbh,0c9h	; aebb  I..Q..Y..a.{.^..
	defb 000h,000h,000h,000h	; aecb

; ----------------------------------------------------------------------
; DATOS teclas: Los numeros de las ocho teclas (fila x 8 + bit)
;   0xaecf..0xaed7  (8 bytes)
DATA_teclas:
	defb 026h,016h,024h,025h,040h,032h,01dh,03ah	; aecf  &.$%@2.:

; ----------------------------------------------------------------------
; DATOS relleno_aed7: Relleno
;   0xaed7..0xaf2d  (86 bytes)
DATA_relleno_aed7:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aed7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aee7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aef7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af07  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; af17  ................
	defb 000h,000h,000h,000h,000h,000h	; af27

; ======================================================================
; CODIGO 0xaf2d..0xaf2f  (2 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== COLOREAR UNA PIEZA ===== Entrada: 0xD098 fila y columna en caracteres, 0xD09A la tabla (alto, ancho y un atributo por caracter)
; ----------------------------------------------------------------------
colorea:
	jr $+4		;af2d   ; salta los dos bytes que dicen donde estan los atributos

; ----------------------------------------------------------------------
; DATOS pAtributosMotor: 0xF1C0, donde estan los atributos de la ventana
;   0xaf2f..0xaf31  (2 bytes)
DATA_pAtributosMotor:
	defw 0f1c0h	; af2f

; ======================================================================
; CODIGO 0xaf31..0xaf6c  (59 bytes)
; ======================================================================


colorea_sigue:
	ld a,(0d098h)		;af31   ; la fila
	ld l,a			;af34
	ld h,000h		;af35
	add hl,hl			;af37   ; fila x 32
	add hl,hl			;af38
	add hl,hl			;af39
	add hl,hl			;af3a
	add hl,hl			;af3b
	ld de,(0af2fh)		;af3c
	add hl,de			;af40   ; 0xF1C0
	ld a,(0d099h)		;af41   ; la columna
	ld e,a			;af44
	ld d,000h		;af45
	add hl,de			;af47
	ld de,(0d09ah)		;af48   ; la tabla de colores
	ld a,(de)			;af4c   ; alto
	inc de			;af4d
	ld b,a			;af4e
	ld a,(de)			;af4f   ; ancho
	inc de			;af50
	ld (0af5dh),a		;af51   ; en el contador de cada fila
	ld c,a			;af54
	ld a,020h		;af55
	sub c			;af57   ; lo que falta hasta la fila siguiente
	ld (0af65h),a		;af58   ; escribe dentro de la instruccion de 0xAF64
colorea_fila:
	push bc			;af5b
	ld b,000h		;af5c   ; el ancho lo escribe 0xAF51
colorea_caracter:
	ld a,(de)			;af5e   ; un atributo
	ld (hl),a			;af5f   ; a los atributos
	inc de			;af60
	inc hl			;af61
	djnz colorea_caracter		;af62   ; todas las columnas
	ld bc,00000h		;af64   ; y la fila de abajo
	add hl,bc			;af67
	pop bc			;af68
	djnz colorea_fila		;af69   ; todas las filas
	ret			;af6b

; ----------------------------------------------------------------------
; DATOS relleno_af6c: Relleno
;   0xaf6c..0xaf70  (4 bytes)
DATA_relleno_af6c:
	defb 000h,000h,000h,000h	; af6c

; ======================================================================
; CODIGO 0xaf70..0xb083  (275 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== UN VOLCADO QUE NADIE LLAMA ===== Copia de un bufer a otro con LDI seguidos, y sus direcciones (0xB736-0xB742) caen ahora
; en medio de los dibujos. No hay ningun salto, llamada ni puntero a estas entradas en ninguna de las dos partes
; ----------------------------------------------------------------------
volcado_viejo:
	xor a			;af70
	jr volcado_viejo_2_1		;af71   ; salta la otra entrada
volcado_viejo_2:
	ld a,0ebh		;af73   ; 0xEB es ex de,hl: cambia el sentido de la copia
volcado_viejo_2_1:
	ld (volcado_viejo_linea_1),a		;af75   ; en los dos sitios
	ld (laff7h),a		;af78   ; escribe dentro de la instruccion de 0xAFF7
	call volcado_viejo_colores		;af7b   ; los colores
	ld hl,volcado_viejo_linea		;af7e   ; el bucle de los patrones
	ld (0affah),hl		;af81   ; escribe dentro de la instruccion de 0xAFF9
	ld a,000h		;af84   ; 0 en la cinta: la linea
	ld l,a			;af86
	ld h,000h		;af87
	add hl,hl			;af89
	ld de,(0b738h)		;af8a   ; por la tabla de lineas
	add hl,de			;af8e   ; su sitio en la tabla
	push hl			;af8f
	pop ix		;af90
	ld a,000h		;af92
	srl a		;af94   ; dos medios caracteres por byte
	ld (0aff0h),a		;af96   ; escribe dentro de la instruccion de 0xAFEF
	ld hl,0003ch		;af99   ; el paso
	ld de,(0b736h)		;af9c
	ld a,070h		;afa0   ; 0x70: 112 lineas
	jp volcado_viejo_corta		;afa2
volcado_viejo_colores:
	ld hl,volcado_viejo_linea_1		;afa5   ; el bucle de los colores
	ld (0affah),hl		;afa8   ; escribe dentro de la instruccion de 0xAFF9
	ld a,000h		;afab   ; 0 en la cinta: la linea
	or a			;afad
	rra			;afae
	rra			;afaf
	rra			;afb0
	ld l,a			;afb1   ; linea / 8
	ld h,000h		;afb2
	add hl,hl			;afb4
	add hl,hl			;afb5   ; x 32
	add hl,hl			;afb6
	add hl,hl			;afb7
	add hl,hl			;afb8
	ld a,000h		;afb9
	srl a		;afbb
	ld e,a			;afbd
	ld d,000h		;afbe
	add hl,de			;afc0
	ld de,(0b742h)		;afc1
	add hl,de			;afc5
	ex de,hl			;afc6
	ld hl,volcado_viejo_ldi		;afc7
	ld bc,00040h		;afca
	add hl,bc			;afcd   ; donde cortar la ristra de LDI
	push hl			;afce
	ld (hl),0c9h		;afcf   ; un ret en su sitio
	ex de,hl			;afd1
	ld de,(0b740h)		;afd2
	ld a,070h		;afd6   ; 112 lineas / 8: las catorce filas
	or a			;afd8
	rra			;afd9
	rra			;afda
	rra			;afdb
	jr volcado_viejo_linea_1		;afdc
volcado_viejo_corta:
	ld bc,volcado_viejo_ldi		;afde
	add hl,bc			;afe1
	push hl			;afe2
	ld (hl),0c9h		;afe3   ; el ret, segun el ancho
volcado_viejo_linea:
	ld l,(ix+000h)		;afe5   ; la direccion de la linea
	inc ix		;afe8
	ld h,(ix+000h)		;afea
	inc ix		;afed
	ld bc,00000h		;afef
	add hl,bc			;aff2
volcado_viejo_linea_1:
	ex de,hl			;aff3
	call volcado_viejo_ldi		;aff4   ; copia una linea, en un sentido o en el otro
L_AFF7:
	ex de,hl			;aff7
	dec a			;aff8
	jp nz,volcado_viejo_linea		;aff9   ; todas las lineas
	pop hl			;affc
	ld (hl),0edh		;affd   ; y repone el LDI
	ret			;afff
volcado_viejo_ldi:
	ldi		;b000   ; sesenta y seis LDI seguidos: se entra siempre por el primero y el ret puesto a mano decide cuantos
	ldi		;b002
	ldi		;b004
	ldi		;b006
	ldi		;b008
	ldi		;b00a
	ldi		;b00c
	ldi		;b00e
	ldi		;b010
	ldi		;b012
	ldi		;b014
	ldi		;b016
	ldi		;b018
	ldi		;b01a
	ldi		;b01c
	ldi		;b01e
	ldi		;b020
	ldi		;b022
	ldi		;b024
	ldi		;b026
	ldi		;b028
	ldi		;b02a
	ldi		;b02c
	ldi		;b02e
	ldi		;b030
	ldi		;b032
	ldi		;b034
	ldi		;b036
	ldi		;b038
	ldi		;b03a
	ldi		;b03c
	ldi		;b03e
	ldi		;b040
	ldi		;b042
	ldi		;b044
	ldi		;b046
	ldi		;b048
	ldi		;b04a
	ldi		;b04c
	ldi		;b04e
	ldi		;b050
	ldi		;b052
	ldi		;b054
	ldi		;b056
	ldi		;b058
	ldi		;b05a
	ldi		;b05c
	ldi		;b05e
	ldi		;b060
	ldi		;b062
	ldi		;b064
	ldi		;b066
	ldi		;b068
	ldi		;b06a
	ldi		;b06c
	ldi		;b06e
	ldi		;b070
	ldi		;b072
	ldi		;b074
	ldi		;b076
	ldi		;b078
	ldi		;b07a
	ldi		;b07c
	ldi		;b07e
	ldi		;b080
	ret			;b082

; ----------------------------------------------------------------------
; DATOS relleno_b083: Relleno
;   0xb083..0xb09c  (25 bytes)
DATA_relleno_b083:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b083  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; b093  .........

; ----------------------------------------------------------------------
; DATOS coloresMSX: El color del MSX de cada atributo: tinta en los bits 0-2,
;   papel en los 3-5 y brillo en el 6
;   0xb09c..0xb11c  (128 bytes)
DATA_coloresMSX:
	defb 011h,041h,081h,0d1h,021h,071h,0a1h,0f1h	; b09c  .A..!q..
	defb 014h,044h,084h,0d4h,024h,074h,0a4h,0f4h	; b0a4  .D..$t..
	defb 018h,048h,088h,0d8h,028h,078h,0a8h,0f8h	; b0ac  .H..(x..
	defb 01dh,04dh,08dh,0ddh,02dh,07dh,0adh,0fdh	; b0b4  .M..-}..
	defb 012h,042h,082h,0d2h,022h,072h,0a2h,0f2h	; b0bc  .B.."r..
	defb 017h,047h,087h,0d7h,027h,077h,0a7h,0f7h	; b0c4  .G..'w..
	defb 01ah,04ah,08ah,0dah,02ah,07ah,0aah,0fah	; b0cc  .J..*z..
	defb 01fh,04fh,08fh,0dfh,02fh,07fh,0afh,0ffh	; b0d4  .O../...
	defb 011h,051h,091h,0d1h,031h,071h,0b1h,0f1h	; b0dc  .Q..1q..
	defb 015h,055h,095h,0d5h,035h,075h,0b5h,0f5h	; b0e4  .U..5u..
	defb 019h,059h,099h,0d9h,039h,079h,0b9h,0f9h	; b0ec  .Y..9y..
	defb 01dh,05dh,09dh,0ddh,03dh,07dh,0bdh,0fdh	; b0f4  .]..=}..
	defb 013h,053h,093h,0d3h,033h,073h,0b3h,0f3h	; b0fc  .S..3s..
	defb 017h,057h,097h,0d7h,037h,077h,0b7h,0f7h	; b104  .W..7w..
	defb 01bh,05bh,09bh,0dbh,03bh,07bh,0bbh,0fbh	; b10c  .[..;{..
	defb 01fh,05fh,09fh,0dfh,03fh,07fh,0bfh,0ffh	; b114  ._..?...

; ----------------------------------------------------------------------
; DATOS barra: Las 32 direcciones de la VRAM de la barra de energia, de arriba
;   abajo
;   0xb11c..0xb15c  (64 bytes)
DATA_barra:
	defw 011b0h,011b1h,011b2h,011b3h,011b4h,011b5h,011b6h,011b7h	; b11c
	defw 012b0h,012b1h,012b2h,012b3h,012b4h,012b5h,012b6h,012b7h	; b12c
	defw 013b0h,013b1h,013b2h,013b3h,013b4h,013b5h,013b6h,013b7h	; b13c
	defw 014b0h,014b1h,014b2h,014b3h,014b4h,014b5h,014b6h,014b7h	; b14c

; ----------------------------------------------------------------------
; DATOS resto_b15c: La barra en las direcciones de una pantalla de Spectrum
;   (0x48A1-0x4FC1). No las lee nadie
;   0xb15c..0xb17c  (32 bytes)
DATA_resto_b15c:
	defw 048a1h,049a1h,04aa1h,04ba1h,04ca1h,04da1h,04ea1h,04fa1h	; b15c
	defw 048c1h,049c1h,04ac1h,04bc1h,04cc1h,04dc1h,04ec1h,04fc1h	; b16c

; ----------------------------------------------------------------------
; DATOS lineasBufer: La direccion de cada una de las 112 lineas del bufer. En
;   la cinta van las de otra version; 0x41DC pone las buenas
;   0xb17c..0xb25c  (224 bytes)
DATA_lineasBufer:
	defw 06ca0h,06cbeh,06cdch,06cfah,06d18h,06d36h,06d54h,06d72h	; b17c
	defw 06d90h,06daeh,06dcch,06deah,06e08h,06e26h,06e44h,06e62h	; b18c
	defw 06e80h,06e9eh,06ebch,06edah,06ef8h,06f16h,06f34h,06f52h	; b19c
	defw 06f70h,06f8eh,06fach,06fcah,06fe8h,07006h,07024h,07042h	; b1ac
	defw 07060h,0707eh,0709ch,070bah,070d8h,070f6h,07114h,07132h	; b1bc
	defw 07150h,0716eh,0718ch,071aah,071c8h,071e6h,07204h,07222h	; b1cc
	defw 07240h,0725eh,0727ch,0729ah,072b8h,072d6h,072f4h,07312h	; b1dc
	defw 07330h,0734eh,0736ch,0738ah,073a8h,073c6h,073e4h,07402h	; b1ec
	defw 07420h,0743eh,0745ch,0747ah,07498h,074b6h,074d4h,074f2h	; b1fc
	defw 07510h,0752eh,0754ch,0756ah,07588h,075a6h,075c4h,075e2h	; b20c
	defw 07600h,0761eh,0763ch,0765ah,07678h,07696h,076b4h,076d2h	; b21c
	defw 076f0h,0770eh,0772ch,0774ah,07768h,07786h,077a4h,077c2h	; b22c
	defw 077e0h,077feh,0781ch,0783ah,07858h,07876h,07894h,078b2h	; b23c
	defw 078d0h,078eeh,0790ch,0792ah,07948h,07966h,07984h,079a2h	; b24c

; ======================================================================
; CODIGO 0xb25c..0xb2c6  (106 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LOS CHOQUES ===== La caja que se prueba va en 0xD098 (Y, X) y 0xD0A0/0xD0A2 (alto y ancho); la lista, en 0xD09A: clase, Y, X, alto
; y ancho por ficha, con un 0 en las vacias y 0xFF al final. Deja en 0xD09C cual es (0xFFFF, ninguna) y en 0xD09E su ficha
; ----------------------------------------------------------------------
busca_choque:
	ld ix,(0d09ah)		;b25c   ; la lista
	ld iy,0d098h		;b260   ; la caja
	ld hl,00000h		;b264   ; el numero de orden
	ld (0d09ch),hl		;b267   ; a cual ha tocado
	jr busca_choque_ficha		;b26a   ; empieza por la 0
busca_choque_mira:
	call se_tocan		;b26c
	ld a,000h		;b26f   ; lo escribe 0xB294: 1 si se tocan
	or a			;b271
	jr z,busca_choque_otra		;b272   ; no se tocan: otra
	ld (0d09eh),ix		;b274   ; aqui esta
	ret			;b278   ; vuelve con la ficha en 0xD09E
busca_choque_otra:
	ld de,00007h		;b279   ; 7 en la cinta; el programa pone 5 (decorado) o 12 (enemigos)
	add ix,de		;b27c
busca_choque_ficha:
	ld a,(ix+000h)		;b27e   ; su clase
	cp 0ffh		;b281   ; fin de la lista
	jr z,busca_choque_nada		;b283
	or a			;b285
	jr z,busca_choque_otra		;b286   ; un hueco: otra
	inc (iy+004h)		;b288   ; una mas
	jr busca_choque_mira		;b28b
busca_choque_nada:
	ld hl,0ffffh		;b28d
	ld (0d09ch),hl		;b290   ; a cual ha tocado
	ret			;b293   ; vuelve con 0xFFFF
se_tocan:
	xor a			;b294   ; de momento, no
	ld (0b270h),a		;b295   ; escribe dentro de la instruccion de 0xB26F
	ld a,(ix+001h)		;b298   ; su Y
	sub (iy+000h)		;b29b   ; menos la de la caja
	jr nc,se_tocan_alto		;b29e   ; la ficha empieza mas abajo
	neg		;b2a0   ; en positivo
	cp (ix+003h)		;b2a2   ; cabe en el alto de la ficha?
	ret nc			;b2a5   ; no
	jr se_tocan_x		;b2a6
se_tocan_alto:
	cp (iy+008h)		;b2a8   ; empieza mas arriba: cabe en el alto de la caja?
	ret nc			;b2ab   ; no llega
se_tocan_x:
	ld a,(ix+002h)		;b2ac   ; y lo mismo con la X
	sub (iy+001h)		;b2af   ; su X
	jr nc,se_tocan_ancho		;b2b2   ; la ficha empieza mas a la derecha
	neg		;b2b4
	cp (ix+004h)		;b2b6   ; cabe en el ancho de la ficha?
	jr c,se_tocan_si		;b2b9   ; si: se tocan
	ret			;b2bb
se_tocan_ancho:
	cp (iy+00ah)		;b2bc   ; o en el de la caja
	ret nc			;b2bf   ; no llega
se_tocan_si:
	ld a,001h		;b2c0   ; se tocan
	ld (0b270h),a		;b2c2   ; escribe dentro de la instruccion de 0xB26F
	ret			;b2c5

; ----------------------------------------------------------------------
; DATOS relleno_b2c6: Relleno entre las dos busquedas
;   0xb2c6..0xb2ca  (4 bytes)
DATA_relleno_b2c6:
	defb 000h,000h,000h,000h	; b2c6

; ======================================================================
; CODIGO 0xb2ca..0xb335  (107 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; La misma busqueda con las fichas de cinco bytes y una sola clase: en la primera parte, la 4 (escaleras); en la segunda la clase la escribe
; el programa: 2, el ascensor; 8, las escaleras
; ----------------------------------------------------------------------
busca_clase:
	ld ix,(0d09ah)		;b2ca   ; la lista
	ld iy,0d098h		;b2ce   ; la caja
	ld hl,0ffffh		;b2d2   ; el numero de orden, desde -1
	ld (0d09ch),hl		;b2d5   ; a cual ha tocado
	jr busca_clase_ficha		;b2d8
busca_clase_mira:
	call se_tocan_b		;b2da
	ld a,000h		;b2dd
	or a			;b2df
	jr z,busca_clase_otra		;b2e0   ; no se tocan: otra
	ld (0d09eh),ix		;b2e2   ; aqui esta
	ret			;b2e6
busca_clase_otra:
	ld de,00005h		;b2e7   ; cinco bytes por ficha
	add ix,de		;b2ea
busca_clase_ficha:
	ld a,(ix+000h)		;b2ec   ; su clase
	cp 0ffh		;b2ef   ; fin
	jr z,busca_clase_nada		;b2f1
	cp 004h		;b2f3   ; la que se busca
	jr nz,busca_clase_otra		;b2f5   ; no es de esa clase: otra
	inc (iy+004h)		;b2f7   ; cual es
	jr busca_clase_mira		;b2fa
busca_clase_nada:
	ld hl,0ffffh		;b2fc
	ld (0d09ch),hl		;b2ff   ; a cual ha tocado
	ret			;b302
se_tocan_b:
	xor a			;b303
	ld (0b2deh),a		;b304   ; escribe dentro de la instruccion de 0xB2DD
	ld a,(ix+001h)		;b307   ; su Y
	sub (iy+000h)		;b30a   ; la Y de la caja
	jr nc,se_tocan_b_alto		;b30d   ; la ficha empieza mas abajo
	neg		;b30f
	cp (ix+003h)		;b311   ; cabe en su alto?
	ret nc			;b314
	jr se_tocan_b_x		;b315
se_tocan_b_alto:
	cp (iy+008h)		;b317   ; su alto
	ret nc			;b31a   ; no llega
se_tocan_b_x:
	ld a,(ix+002h)		;b31b   ; su X
	sub (iy+001h)		;b31e   ; su X
	jr nc,se_tocan_b_ancho		;b321   ; la ficha empieza mas a la derecha
	neg		;b323
	cp (ix+004h)		;b325   ; cabe en su ancho?
	jr c,se_tocan_b_si		;b328   ; si: se tocan
	ret			;b32a
se_tocan_b_ancho:
	cp (iy+00ah)		;b32b   ; su ancho
	ret nc			;b32e
se_tocan_b_si:
	ld a,001h		;b32f   ; se tocan
	ld (0b2deh),a		;b331   ; escribe dentro de la instruccion de 0xB2DD
	ret			;b334

; ----------------------------------------------------------------------
; DATOS relleno_b335: Relleno
;   0xb335..0xb338  (3 bytes)
DATA_relleno_b335:
	defb 000h,000h,000h	; b335

; ======================================================================
; CODIGO 0xb338..0xb33c  (4 bytes)
; ======================================================================


pinta:
	jr $+79		;b338   ; a 0xB387: pinta el dibujo de 0xD09A en 0xD098
pinta_medido:
	jr $+91		;b33a   ; con el alto y el ancho ya puestos. No la usa nadie

; ----------------------------------------------------------------------
; DATOS dibujoVars: Las cuentas del dibujo que se pinta: medidas, tabla de
;   lineas, que parte se ve y el bufer de una linea (0xB348)
;   0xb33c..0xb387  (75 bytes)
DATA_dibujoVars:
	defb 000h,000h,07ch,0b1h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b33c  ..|.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b34c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b35c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b36c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b37c  ...........

; ======================================================================
; CODIGO 0xb387..0xb5a1  (538 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== PINTAR UN DIBUJO ===== No pinta en la pantalla, sino en un bufer de 30 columnas x 112 lineas. Un dibujo es su alto en lineas, su
; ancho en medios caracteres y, por linea, ancho/2 bytes de dibujo y ancho/2 de mascara, con un 1 donde se ve el fondo. La X va tambien en
; medios caracteres: si es impar el dibujo se corre cuatro puntos
; ----------------------------------------------------------------------
pinta_dibujo:
	ld hl,(0d09ah)		;b387   ; el dibujo
	ld c,(hl)			;b38a   ; alto
	inc hl			;b38b
	ld b,(hl)			;b38c   ; ancho
	inc hl			;b38d
	ld (0d09ah),hl		;b38e   ; detras van las lineas
	ld (0b33ch),bc		;b391   ; a 0xB33C
pinta_medido_1:
	ld ix,0d098h		;b395   ; los parametros
	ld iy,0b342h		;b399   ; las cuentas de aqui
	call recorta		;b39d   ; que parte se ve
	call elige_lector		;b3a0   ; recto o corrido
	call pon_colores		;b3a3   ; los colores
	call salta_lineas		;b3a6   ; se salta lo que no se ve
	call pinta_lineas		;b3a9   ; y pinta
	ret			;b3ac
recorta:
	ld a,(0b33dh)		;b3ad   ; ancho en medios caracteres
	srl a		;b3b0   ; a caracteres
	ld c,(ix+001h)		;b3b2   ; la X
	srl c		;b3b5   ; a caracteres; el bit que sale dice si va corrido
	jr nc,recorta_x		;b3b7
	inc a			;b3b9   ; corrido ocupa uno mas
recorta_x:
	ld (iy+003h),a		;b3ba   ; a los caracteres que se ven
	bit 6,c		;b3bd   ; X negativa?
	jr z,recorta_x_1		;b3bf   ; no es negativa
	set 7,c		;b3c1   ; el bit 6 pasa a ser el signo
recorta_x_1:
	ld (iy+002h),c		;b3c3   ; la columna
	ld b,(ix+000h)		;b3c6   ; la Y
	ld (iy+000h),b		;b3c9   ; la linea
	ld a,(0b33ch)		;b3cc   ; el alto
	ld (iy+001h),a		;b3cf   ; a las lineas que se ven
	add a,b			;b3d2   ; mas el alto
	ld c,a			;b3d3   ; por donde acaba
recorta_y:
	ld a,(iy+000h)		;b3d4   ; la linea
	ld h,000h		;b3d7   ; arriba, la linea 0
	ld l,070h		;b3d9   ; abajo, la 112
	cp l			;b3db
	jr nc,recorta_arriba		;b3dc   ; empieza por encima, con la Y negativa, o por debajo
	cp h			;b3de
	jr nc,recorta_abajo		;b3df   ; empieza dentro
	ld a,c			;b3e1
	sub h			;b3e2   ; acaba antes de la linea 0: nada
	jr c,no_se_ve		;b3e3
	ld (iy+001h),a		;b3e5   ; solo lo que asoma
	ld (iy+000h),h		;b3e8   ; desde la linea 0
	jr recorta_lados		;b3eb
recorta_arriba:
	add a,(iy+001h)		;b3ed   ; Y negativa: lo que queda
	jp m,no_se_ve		;b3f0   ; nada
	cp (iy+001h)		;b3f3   ; las lineas que se ven
	jr nc,no_se_ve		;b3f6   ; tampoco
	ld (iy+001h),a		;b3f8   ; a las lineas que se ven
	xor a			;b3fb   ; desde la linea 0
	ld (iy+000h),a		;b3fc   ; a la linea
	jr recorta_y		;b3ff
recorta_abajo:
	ld a,c			;b401
	cp l			;b402   ; se pasa de la 112?
	jr c,recorta_lados		;b403   ; acaba dentro: no se corta
	ld b,(iy+000h)		;b405   ; la linea
	ld a,l			;b408   ; hasta el borde
	sub b			;b409   ; 112 menos la linea
	ld (iy+001h),a		;b40a   ; a las lineas que se ven
recorta_lados:
	ld c,(iy+003h)		;b40d   ; los caracteres
	xor a			;b410   ; ninguno se salta por la izquierda
	ld (iy+004h),a		;b411   ; a los que se saltan
	ld a,(iy+002h)		;b414   ; la columna
	ld d,a			;b417
	add a,c			;b418   ; mas el ancho
	ld e,a			;b419   ; por donde acaba
	ld a,d			;b41a
	ld h,000h		;b41b   ; la columna 0
	ld l,01eh		;b41d   ; la 30
	cp l			;b41f
	jr nc,recorta_x_negativa		;b420   ; X negativa: empieza fuera por la izquierda
	cp h			;b422
	jr nc,recorta_derecha		;b423   ; empieza dentro
	ld a,e			;b425
	sub h			;b426
	jr c,no_se_ve		;b427   ; no llega a asomar
	jr z,no_se_ve		;b429   ; tampoco
recorta_izquierda:
	ld (iy+003h),a		;b42b   ; a los caracteres que se ven
	ld a,h			;b42e   ; desde la columna 0
	ld (iy+002h),a		;b42f   ; a la columna
	sub d			;b432   ; la columna, en positivo
	ld (iy+004h),a		;b433   ; los que se saltan
	ret			;b436
recorta_x_negativa:
	add a,c			;b437
	sub h			;b438
	jp m,no_se_ve		;b439
	jr z,no_se_ve		;b43c   ; nada
	cp c			;b43e
	jr nc,no_se_ve		;b43f
	push af			;b441
	sub c			;b442
	ld d,a			;b443
	pop af			;b444
	jr recorta_izquierda		;b445
recorta_derecha:
	ld a,e			;b447
	cp l			;b448
	ret c			;b449   ; cabe entero
	ld a,l			;b44a   ; hasta la columna 30
	sub d			;b44b   ; 30 menos la columna
	ld (iy+003h),a		;b44c   ; a los caracteres que se ven
	ret			;b44f
no_se_ve:
	xor a			;b450   ; cero lineas: no se pinta
	ld (iy+001h),a		;b451   ; a las lineas que se ven
	ret			;b454
salta_lineas:
	ld a,(0d098h)		;b455   ; la Y
	sub (iy+000h)		;b458   ; menos la primera linea que se ve
	ld hl,00000h		;b45b
	jr z,salta_lineas_fin		;b45e   ; ninguna
	bit 7,a		;b460
	jr z,salta_lineas_n		;b462
	neg		;b464
salta_lineas_n:
	ld b,a			;b466
	ld a,(0b33dh)		;b467   ; el ancho: lo que ocupa cada linea
	ld e,a			;b46a
	ld d,000h		;b46b
salta_lineas_una:
	add hl,de			;b46d
	djnz salta_lineas_una		;b46e   ; por cada linea que se salta
salta_lineas_fin:
	ld de,(0d09ah)		;b470   ; el puntero
	add hl,de			;b474   ; el dibujo, desde la primera que se ve
	ld (0d09ah),hl		;b475   ; al puntero
	ret			;b478

; ----------------------------------------------------------------------
; Pone en 0xB53C la rutina que lee cada linea: 0xB592 si la X es par, 0xB56C si es impar
; ----------------------------------------------------------------------
elige_lector:
	ld a,(0b33dh)		;b479   ; el ancho
	bit 0,(ix+001h)		;b47c   ; bit 0 de la X
	jr nz,elige_corrido		;b480
	ld (0b596h),a		;b482   ; los bytes por linea
	ld hl,lee_linea		;b485
	srl a		;b488   ; los de dibujo
	ld c,a			;b48a
	jr elige_pon		;b48b
elige_corrido:
	srl a		;b48d   ; los de dibujo
	ld (0b570h),a		;b48f   ; escribe dentro de la instruccion de 0xB56F
	ld (0b57ch),a		;b492   ; y los de mascara
	inc a			;b495   ; uno mas, por lo que asoma al correrla
	ld c,a			;b496
	add a,c			;b497
	ld (0b58bh),a		;b498   ; dibujo y mascara, para rrd
	ld hl,lee_linea_corrida		;b49b
elige_pon:
	ld (0b53dh),hl		;b49e   ; el call de 0xB53C
	ld a,c			;b4a1   ; los bytes que hay del dibujo a su mascara
	ld (0b55dh),a		;b4a2   ; escribe dentro de la instruccion de 0xB55B
	ret			;b4a5

; ----------------------------------------------------------------------
; Los atributos son como los de un Spectrum: tinta en los bits 0-2 y papel en los 3-5. El dibujo cambia la tinta (y los bits 6 y 7) y respeta
; el papel; donde hay un 0x40 no toca nada
; ----------------------------------------------------------------------
pon_colores:
	ld a,(iy+001h)		;b4a6   ; las lineas que se ven
	or a			;b4a9
	ret z			;b4aa   ; no se ve
	ld a,(iy+000h)		;b4ab   ; la linea
	srl a		;b4ae
	srl a		;b4b0
	srl a		;b4b2   ; / 8
	ld l,a			;b4b4   ; la fila
	ld h,000h		;b4b5
	ld a,(ix+000h)		;b4b7   ; la Y
	and 007h		;b4ba   ; no empieza en un caracter justo?
	ld a,004h		;b4bc   ; 0x04: inc b
	jr nz,pon_colores_filas		;b4be   ; no: ocupa una fila mas
	xor a			;b4c0   ; si: un nop en vez del inc b
pon_colores_filas:
	ld (pon_colores_tinta),a		;b4c1   ; el inc b de 0xB4E8
	ld de,0f1c1h		;b4c4   ; 0xF1C1: la fila 0, columna 0 de la ventana
	add hl,hl			;b4c7
	add hl,hl			;b4c8
	add hl,hl			;b4c9
	add hl,hl			;b4ca   ; x 32
	add hl,hl			;b4cb
	add hl,de			;b4cc
	ld d,000h		;b4cd
	ld e,(iy+002h)		;b4cf   ; la columna
	add hl,de			;b4d2
	ld a,(iy+003h)		;b4d3   ; los caracteres que se ven
	ld (0b4f3h),a		;b4d6   ; el ancho, a la cuenta de 0xB4F2
	ld a,(iy+001h)		;b4d9   ; las lineas que se ven
	srl a		;b4dc   ; / 8
	srl a		;b4de
	srl a		;b4e0
	ld b,001h		;b4e2
	or a			;b4e4
	jr z,pon_colores_tinta_1		;b4e5   ; menos de ocho lineas: una fila
	ld b,a			;b4e7
pon_colores_tinta:
	inc b			;b4e8   ; inc b o nada; lo escribe 0xB4C1
pon_colores_tinta_1:
	ld a,(0d1bch)		;b4e9   ; el color que se pide
	and 0c7h		;b4ec   ; tinta y los dos bits de arriba
	ld (0b4fdh),a		;b4ee   ; escribe dentro de la instruccion de 0xB4FC
pon_colores_fila:
	push bc			;b4f1
	ld b,000h		;b4f2   ; el ancho lo escribe 0xB4D6
	push hl			;b4f4
pon_colores_caracter:
	ld a,(hl)			;b4f5
	cp 040h		;b4f6   ; 0x40: intocable
	jr z,pon_colores_sigue		;b4f8
	and 038h		;b4fa   ; su papel
	or 000h		;b4fc   ; la tinta nueva; la escribe 0xB4EE
	ld (hl),a			;b4fe
pon_colores_sigue:
	inc hl			;b4ff
	djnz pon_colores_caracter		;b500   ; todas las columnas
	pop hl			;b502   ; a la fila de abajo
	ld de,00020h		;b503
	add hl,de			;b506
	pop bc			;b507
	djnz pon_colores_fila		;b508   ; todas las filas
	ret			;b50a

; ----------------------------------------------------------------------
; IX = el sitio de la linea A en la tabla que el programa hizo al empezar: 112 direcciones
; ----------------------------------------------------------------------
linea_del_bufer:
	ld l,a			;b50b
	ld h,000h		;b50c
	ld de,(0b33eh)		;b50e   ; la tabla de lineas
	add hl,hl			;b512   ; dos bytes por linea
	add hl,de			;b513
	push hl			;b514
	pop ix		;b515
	ret			;b517
pinta_lineas:
	ld a,(iy+003h)		;b518   ; los caracteres que se ven
	ld (0b559h),a		;b51b   ; escribe dentro de la instruccion de 0xB558
	ld a,(iy+002h)		;b51e   ; los que se saltan
	ld (0b54ah),a		;b521   ; escribe dentro de la instruccion de 0xB549
	ld hl,0b348h		;b524   ; el bufer de una linea
	ld de,(0b346h)		;b527   ; lo que hay hasta su mascara
	add hl,de			;b52b
	ld (0b556h),hl		;b52c   ; escribe dentro de la instruccion de 0xB554
	ld a,(iy+000h)		;b52f   ; la linea
	call linea_del_bufer		;b532   ; IX, su sitio en la tabla de lineas
	ld a,(iy+001h)		;b535   ; las lineas que se ven
	or a			;b538
	ret z			;b539   ; nada que pintar
	ld b,a			;b53a   ; cuantas lineas
pinta_linea:
	push bc			;b53b
	call lee_linea		;b53c   ; lee la linea: 0xB592 o 0xB56C
	ld l,(ix+000h)		;b53f   ; la direccion en el bufer
	inc ix		;b542
	ld h,(ix+000h)		;b544   ; la direccion de la linea
	inc ix		;b547
	ld de,00000h		;b549   ; 0 en la cinta: la columna
	add hl,de			;b54c
	push hl			;b54d
	ld de,(0b340h)		;b54e   ; del bufer en el que se escribe al que se lee: 0, es el mismo
	add hl,de			;b552
	pop de			;b553
	ld iy,0b348h		;b554   ; el bufer de una linea
	ld b,004h		;b558   ; cuantos caracteres; lo escribe 0xB51B
pinta_byte:
	ld a,(hl)			;b55a   ; lo que habia
	and (iy+003h)		;b55b   ; lo que deja la mascara
	or (iy+000h)		;b55e   ; y encima el dibujo
	ld (de),a			;b561
	inc iy		;b562
	inc de			;b564   ; el byte siguiente
	inc hl			;b565
	djnz pinta_byte		;b566   ; todos los caracteres
	pop bc			;b568
	djnz pinta_linea		;b569   ; a la linea de abajo
	ret			;b56b
lee_linea_corrida:
	ld de,0b348h		;b56c   ; el bufer de una linea
	ld bc,00002h		;b56f   ; los bytes de dibujo; los escribe 0xB48F
	ld hl,(0d09ah)		;b572   ; el puntero
	ldir		;b575   ; el dibujo
	ld a,00fh		;b577   ; un 0 detras del dibujo y un 0xF delante de la mascara
	ld (de),a			;b579
	inc de			;b57a
	ld bc,00002h		;b57b
	ldir		;b57e   ; la mascara
	ld (0d09ah),hl		;b580   ; al puntero
	ld a,0ffh		;b583   ; y otro 0xF detras
	ld (de),a			;b585
	ld hl,0b348h		;b586   ; el bufer de una linea
	xor a			;b589   ; entra un 0 por la izquierda del dibujo
	ld b,006h		;b58a
lee_linea_corrida_1:
	rrd		;b58c   ; rrd: medio caracter a la derecha
	inc hl			;b58e
	djnz lee_linea_corrida_1		;b58f   ; todos los bytes
	ret			;b591
lee_linea:
	ld de,0b348h		;b592   ; el bufer de una linea
	ld bc,00004h		;b595   ; dibujo y mascara; lo escribe 0xB482
	ld hl,(0d09ah)		;b598   ; el puntero
	ldir		;b59b   ; y deja el puntero en la linea siguiente
	ld (0d09ah),hl		;b59d   ; al puntero
	ret			;b5a0

; ----------------------------------------------------------------------
; DATOS dibujosProtagonista: Ocho dibujos de 24 lineas x 6 medios caracteres:
;   tres pasos y agachado, a la derecha y a la izquierda
;   0xb5a1..0xba31  (1168 bytes)
DATA_dibujosProtagonista:
	defb 018h,006h	; b5a1
	defb 000h,01eh,000h,0feh,000h,07fh	; b5a3
	defb 000h,02fh,000h,0fch,000h,03fh	; b5a9
	defb 001h,0b8h,000h,0f0h,000h,03fh	; b5af
	defb 002h,019h,000h,0e0h,000h,03fh	; b5b5
	defb 00eh,0efh,000h,0c0h,000h,03fh	; b5bb
	defb 009h,0eeh,000h,0c0h,000h,07fh	; b5c1
	defb 00bh,051h,000h,0c0h,000h,03fh	; b5c7
	defb 007h,0bfh,080h,0e0h,000h,01bh	; b5cd
	defb 007h,07bh,080h,0e0h,000h,000h	; b5d3
	defb 00eh,048h,004h,0c0h,000h,000h	; b5d9
	defb 007h,0b7h,0ffh,0e0h,000h,000h	; b5df
	defb 001h,0a0h,0b0h,0f0h,000h,000h	; b5e5
	defb 004h,01dh,080h,0e0h,000h,000h	; b5eb
	defb 005h,068h,040h,0e0h,000h,00fh	; b5f1
	defb 003h,07ah,0c0h,0f0h,000h,00fh	; b5f7
	defb 000h,033h,080h,0f8h,000h,00fh	; b5fd
	defb 000h,0c1h,060h,0fch,000h,007h	; b603
	defb 001h,0e0h,0f0h,0f0h,004h,003h	; b609
	defb 002h,0c0h,060h,0e0h,00eh,007h	; b60f
	defb 007h,000h,080h,0c0h,01ch,007h	; b615
	defb 00fh,000h,0e0h,080h,03ch,007h	; b61b
	defb 01ch,001h,0c0h,080h,0f8h,00fh	; b621
	defb 00eh,001h,0c0h,0c0h,0f8h,007h	; b627
	defb 003h,001h,0f0h,0e0h,078h,003h	; b62d
	defb 018h,006h,000h,000h,000h,0ffh	; b633
	defb 0c0h,0ffh,000h,01eh,000h,0feh	; b639
	defb 000h,07fh,000h,02fh,000h,0fch	; b63f
	defb 000h,03fh,001h,0b8h,000h,0f0h	; b645
	defb 000h,03fh,002h,019h,000h,0e0h	; b64b
	defb 000h,03fh,00eh,0efh,000h,0c0h	; b651
	defb 000h,03fh,009h,0eeh,000h,0c0h	; b657
	defb 000h,07fh,00bh,051h,000h,0c0h	; b65d
	defb 000h,03fh,007h,0bfh,080h,0e0h	; b663
	defb 000h,01bh,007h,07bh,080h,0e0h	; b669
	defb 000h,000h,00eh,048h,004h,0c0h	; b66f
	defb 000h,000h,007h,0b7h,0ffh,0e0h	; b675
	defb 000h,000h,001h,0ach,0b0h,0e0h	; b67b
	defb 000h,000h,004h,01bh,080h,0e0h	; b681
	defb 000h,000h,005h,07ah,000h,0e0h	; b687
	defb 000h,00fh,003h,075h,000h,0f0h	; b68d
	defb 000h,03fh,000h,02dh,000h,0f8h	; b693
	defb 000h,03fh,000h,05eh,000h,0fch	; b699
	defb 000h,07fh,000h,0eeh,000h,0fch	; b69f
	defb 000h,07fh,000h,054h,000h,0feh	; b6a5
	defb 000h,0ffh,000h,038h,000h,0ffh	; b6ab
	defb 001h,0ffh,000h,070h,000h,0feh	; b6b1
	defb 001h,0ffh,000h,03ch,000h,0ffh	; b6b7
	defb 000h,0ffh,000h,00eh,000h,0ffh	; b6bd
	defb 080h,07fh,018h,006h,000h,01eh	; b6c3
	defb 000h,0feh,000h,07fh,000h,02fh	; b6c9
	defb 000h,0fch,000h,03fh,001h,0b8h	; b6cf
	defb 000h,0f0h,000h,03fh,002h,019h	; b6d5
	defb 000h,0e0h,000h,03fh,00eh,0efh	; b6db
	defb 000h,0c0h,000h,03fh,009h,0eeh	; b6e1
	defb 000h,0c0h,000h,07fh,00bh,051h	; b6e7
	defb 000h,0c0h,000h,03fh,007h,0bfh	; b6ed
	defb 080h,0e0h,000h,01bh,007h,07bh	; b6f3
	defb 080h,0e0h,000h,000h,00eh,048h	; b6f9
	defb 004h,0c0h,000h,000h,007h,0b7h	; b6ff
	defb 0ffh,0e0h,000h,000h,001h,0a0h	; b705
	defb 0b0h,0e0h,000h,000h,004h,01dh	; b70b
	defb 080h,0e0h,000h,000h,005h,068h	; b711
	defb 000h,0e0h,000h,00fh,003h,079h	; b717
	defb 080h,0f0h,000h,00fh,000h,032h	; b71d
	defb 0e0h,0f8h,000h,007h,000h,009h	; b723
	defb 0f0h,0fch,080h,003h,000h,038h	; b729
	defb 0f0h,0ffh,000h,003h,000h,038h	; b72f
	defb 060h,0feh,000h,007h,000h,0d0h	; b735
	defb 0c0h,0fch,000h,007h,000h,0e1h	; b73b
	defb 060h,0fch,000h,003h,001h,0c0h	; b741
	defb 0f8h,0f8h,00ch,001h,001h,080h	; b747
	defb 000h,0f8h,00eh,003h,003h,0e0h	; b74d
	defb 000h,0f0h,007h,007h,018h,006h	; b753
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; b759
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; b75f
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; b765
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; b76b
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; b771
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; b777
	defb 000h,000h,000h,0ffh,0e1h,0ffh	; b77d
	defb 000h,000h,000h,0feh,000h,0ffh	; b783
	defb 000h,01eh,000h,0fch,000h,07fh	; b789
	defb 001h,0afh,000h,0f0h,000h,03fh	; b78f
	defb 002h,038h,000h,0e0h,000h,03fh	; b795
	defb 00eh,0d9h,000h,0c0h,000h,03fh	; b79b
	defb 009h,0efh,000h,0c0h,000h,03fh	; b7a1
	defb 00bh,06eh,000h,0c0h,000h,03bh	; b7a7
	defb 007h,0d1h,080h,0e0h,000h,000h	; b7ad
	defb 007h,038h,004h,0e0h,000h,000h	; b7b3
	defb 00eh,04fh,0ffh,0c0h,000h,000h	; b7b9
	defb 007h,0b5h,030h,0e0h,000h,000h	; b7bf
	defb 001h,0afh,0c0h,0f0h,000h,000h	; b7c5
	defb 000h,01bh,0c0h,0f8h,000h,00fh	; b7cb
	defb 001h,078h,0e0h,0f8h,000h,007h	; b7d1
	defb 003h,075h,0e0h,0f0h,000h,007h	; b7d7
	defb 007h,0ach,0c0h,0e0h,000h,007h	; b7dd
	defb 004h,0d9h,0f0h,0e0h,000h,003h	; b7e3
	defb 018h,006h,000h,078h,000h,0feh	; b7e9
	defb 000h,07fh,000h,0f4h,000h,0fch	; b7ef
	defb 000h,03fh,000h,01dh,080h,0fch	; b7f5
	defb 000h,00fh,000h,098h,040h,0fch	; b7fb
	defb 000h,007h,000h,0f7h,070h,0fch	; b801
	defb 000h,003h,000h,077h,090h,0feh	; b807
	defb 000h,003h,000h,08ah,0d0h,0fch	; b80d
	defb 000h,003h,001h,0fdh,0e0h,0d8h	; b813
	defb 000h,007h,001h,0deh,0e0h,000h	; b819
	defb 000h,007h,020h,012h,070h,000h	; b81f
	defb 000h,003h,0ffh,0edh,0e0h,000h	; b825
	defb 000h,007h,00dh,005h,080h,000h	; b82b
	defb 000h,00fh,001h,0b8h,020h,000h	; b831
	defb 000h,007h,002h,016h,0a0h,0f0h	; b837
	defb 000h,007h,003h,05eh,0c0h,0f0h	; b83d
	defb 000h,00fh,001h,0cch,000h,0f0h	; b843
	defb 000h,01fh,006h,083h,000h,0e0h	; b849
	defb 000h,03fh,00fh,007h,080h,0c0h	; b84f
	defb 020h,00fh,006h,003h,040h,0e0h	; b855
	defb 070h,007h,001h,000h,0e0h,0e0h	; b85b
	defb 038h,003h,007h,000h,0f0h,0e0h	; b861
	defb 03ch,001h,003h,080h,038h,0f0h	; b867
	defb 01fh,001h,003h,080h,070h,0e0h	; b86d
	defb 01fh,003h,00fh,080h,0c0h,0c0h	; b873
	defb 01eh,007h,018h,006h,000h,000h	; b879
	defb 000h,0ffh,003h,0ffh,000h,078h	; b87f
	defb 000h,0feh,000h,07fh,000h,0f4h	; b885
	defb 000h,0fch,000h,03fh,000h,01dh	; b88b
	defb 080h,0fch,000h,00fh,000h,098h	; b891
	defb 040h,0fch,000h,007h,000h,0f7h	; b897
	defb 070h,0fch,000h,003h,000h,077h	; b89d
	defb 090h,0feh,000h,003h,000h,08ah	; b8a3
	defb 0d0h,0fch,000h,003h,001h,0fdh	; b8a9
	defb 0e0h,0d8h,000h,007h,001h,0deh	; b8af
	defb 0e0h,000h,000h,007h,020h,012h	; b8b5
	defb 070h,000h,000h,003h,0ffh,0edh	; b8bb
	defb 0e0h,000h,000h,007h,00dh,035h	; b8c1
	defb 080h,000h,000h,007h,001h,0d8h	; b8c7
	defb 020h,000h,000h,007h,000h,05eh	; b8cd
	defb 0a0h,0f0h,000h,007h,000h,0aeh	; b8d3
	defb 0c0h,0fch,000h,00fh,000h,0b4h	; b8d9
	defb 000h,0fch,000h,01fh,000h,07ah	; b8df
	defb 000h,0feh,000h,03fh,000h,077h	; b8e5
	defb 000h,0feh,000h,03fh,000h,02ah	; b8eb
	defb 000h,0ffh,000h,07fh,000h,01ch	; b8f1
	defb 000h,0ffh,080h,0ffh,000h,00eh	; b8f7
	defb 000h,0ffh,080h,07fh,000h,03ch	; b8fd
	defb 000h,0ffh,000h,0ffh,000h,070h	; b903
	defb 000h,0feh,001h,0ffh,018h,006h	; b909
	defb 000h,078h,000h,0feh,000h,07fh	; b90f
	defb 000h,0f4h,000h,0fch,000h,03fh	; b915
	defb 000h,01dh,080h,0fch,000h,00fh	; b91b
	defb 000h,098h,040h,0fch,000h,007h	; b921
	defb 000h,0f7h,070h,0fch,000h,003h	; b927
	defb 000h,077h,090h,0feh,000h,003h	; b92d
	defb 000h,08ah,0d0h,0fch,000h,003h	; b933
	defb 001h,0fdh,0e0h,0d8h,000h,007h	; b939
	defb 001h,0deh,0e0h,000h,000h,007h	; b93f
	defb 020h,012h,070h,000h,000h,003h	; b945
	defb 0ffh,0edh,0e0h,000h,000h,007h	; b94b
	defb 00dh,005h,080h,000h,000h,007h	; b951
	defb 001h,0b8h,020h,000h,000h,007h	; b957
	defb 000h,016h,0a0h,0f0h,000h,007h	; b95d
	defb 001h,09eh,0c0h,0f0h,000h,00fh	; b963
	defb 007h,04ch,000h,0e0h,000h,01fh	; b969
	defb 00fh,090h,000h,0c0h,001h,03fh	; b96f
	defb 00fh,01ch,000h,0c0h,000h,0ffh	; b975
	defb 006h,01ch,000h,0e0h,000h,07fh	; b97b
	defb 003h,00bh,000h,0e0h,000h,03fh	; b981
	defb 006h,087h,000h,0c0h,000h,03fh	; b987
	defb 01fh,003h,080h,080h,030h,01fh	; b98d
	defb 000h,001h,080h,0c0h,070h,01fh	; b993
	defb 000h,007h,0c0h,0e0h,0e0h,00fh	; b999
	defb 018h,006h,000h,000h,000h,0ffh	; b99f
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; b9a5
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; b9ab
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; b9b1
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; b9b7
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; b9bd
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; b9c3
	defb 087h,0ffh,000h,000h,000h,0ffh	; b9c9
	defb 000h,07fh,000h,078h,000h,0feh	; b9cf
	defb 000h,03fh,000h,0f5h,080h,0fch	; b9d5
	defb 000h,00fh,000h,01ch,040h,0fch	; b9db
	defb 000h,007h,000h,09bh,070h,0fch	; b9e1
	defb 000h,003h,000h,0f7h,090h,0fch	; b9e7
	defb 000h,003h,000h,076h,0d0h,0dch	; b9ed
	defb 000h,003h,001h,08bh,0e0h,000h	; b9f3
	defb 000h,007h,020h,01ch,0e0h,000h	; b9f9
	defb 000h,007h,0ffh,0f2h,070h,000h	; b9ff
	defb 000h,003h,00ch,0adh,0e0h,000h	; ba05
	defb 000h,007h,003h,0f5h,080h,000h	; ba0b
	defb 000h,00fh,003h,0d8h,000h,0f0h	; ba11
	defb 000h,01fh,007h,01eh,080h,0e0h	; ba17
	defb 000h,01fh,007h,0aeh,0c0h,0e0h	; ba1d
	defb 000h,00fh,003h,035h,0e0h,0e0h	; ba23
	defb 000h,007h,00fh,09bh,020h,0c0h	; ba29
	defb 000h,007h	; ba2f

; ----------------------------------------------------------------------
; DATOS dibujosTrepando: Dos de espaldas, trepando
;   0xba31..0xbb55  (292 bytes)
DATA_dibujosTrepando:
	defb 018h,006h	; ba31
	defb 000h,03ch,000h,0ffh,081h,0ffh	; ba33
	defb 000h,07eh,000h,0f7h,000h,0ffh	; ba39
	defb 008h,07eh,000h,0c3h,000h,0ffh	; ba3f
	defb 028h,040h,000h,083h,000h,07fh	; ba45
	defb 038h,036h,080h,083h,000h,03fh	; ba4b
	defb 01ch,049h,000h,0c0h,000h,03fh	; ba51
	defb 01fh,077h,040h,0c0h,000h,01fh	; ba57
	defb 00fh,077h,060h,0e0h,000h,00bh	; ba5d
	defb 007h,077h,074h,0f0h,000h,001h	; ba63
	defb 001h,077h,03eh,0f8h,000h,000h	; ba69
	defb 000h,022h,01eh,0fch,000h,000h	; ba6f
	defb 000h,077h,00ch,0fch,000h,021h	; ba75
	defb 001h,077h,000h,0f8h,000h,013h	; ba7b
	defb 003h,077h,040h,0f0h,000h,00fh	; ba81
	defb 007h,008h,060h,0e0h,000h,007h	; ba87
	defb 007h,0c1h,0e0h,0e0h,000h,007h	; ba8d
	defb 007h,000h,0f0h,0e0h,014h,003h	; ba93
	defb 002h,040h,0f0h,0f0h,00ch,003h	; ba99
	defb 001h,0c0h,060h,0f8h,00eh,007h	; ba9f
	defb 001h,0c0h,0c0h,0f8h,00ch,00fh	; baa5
	defb 003h,0e1h,080h,0f0h,000h,00fh	; baab
	defb 000h,001h,0e0h,0f8h,008h,007h	; bab1
	defb 000h,001h,0d0h,0fch,018h,003h	; bab7
	defb 000h,001h,0e0h,0ffh,0f8h,007h	; babd
	defb 018h,006h,000h,03ch,000h,0ffh	; bac3
	defb 081h,0ffh,000h,07eh,000h,0ffh	; bac9
	defb 000h,0efh,000h,07eh,010h,0ffh	; bacf
	defb 000h,0c3h,000h,002h,014h,0feh	; bad5
	defb 000h,0c1h,001h,06ch,01ch,0fch	; badb
	defb 000h,0c1h,000h,092h,038h,0fch	; bae1
	defb 000h,003h,002h,0eeh,0f8h,0f8h	; bae7
	defb 000h,003h,006h,0eeh,0f0h,0d0h	; baed
	defb 000h,007h,02eh,0eeh,0e0h,080h	; baf3
	defb 000h,00fh,07ch,0eeh,080h,000h	; baf9
	defb 000h,01fh,078h,044h,000h,000h	; baff
	defb 000h,03fh,030h,0eeh,000h,084h	; bb05
	defb 000h,03fh,000h,0eeh,080h,0c8h	; bb0b
	defb 000h,01fh,002h,0eeh,0c0h,0f0h	; bb11
	defb 000h,00fh,006h,010h,0e0h,0e0h	; bb17
	defb 000h,007h,007h,083h,0e0h,0e0h	; bb1d
	defb 000h,007h,00fh,000h,0e0h,0c0h	; bb23
	defb 028h,007h,00fh,002h,040h,0c0h	; bb29
	defb 030h,00fh,006h,003h,080h,0e0h	; bb2f
	defb 070h,01fh,003h,003h,080h,0f0h	; bb35
	defb 030h,01fh,001h,087h,0c0h,0f0h	; bb3b
	defb 000h,00fh,007h,080h,000h,0e0h	; bb41
	defb 010h,01fh,00bh,080h,000h,0c0h	; bb47
	defb 018h,03fh,007h,080h,000h,0e0h	; bb4d
	defb 01fh,0ffh	; bb53

; ----------------------------------------------------------------------
; DATOS dibujoDisparo: El disparo (8 x 2)
;   0xbb55..0xbb67  (18 bytes)
DATA_dibujoDisparo:
	defb 008h,002h	; bb55
	defb 000h,0e7h	; bb57
	defb 000h,0c3h	; bb59
	defb 018h,081h	; bb5b
	defb 03ch,000h	; bb5d
	defb 03ch,000h	; bb5f
	defb 018h,081h	; bb61
	defb 000h,0c3h	; bb63
	defb 000h,0e7h	; bb65

; ----------------------------------------------------------------------
; DATOS dibujosGranada: La granada, en arco, hacia cada lado: 24 x 2
;   0xbb67..0xbbcb  (100 bytes)
DATA_dibujosGranada:
	defb 018h,002h	; bb67
	defb 080h,01fh	; bb69
	defb 060h,00fh	; bb6b
	defb 030h,087h	; bb6d
	defb 038h,083h	; bb6f
	defb 01ch,0c1h	; bb71
	defb 01ch,0c1h	; bb73
	defb 01eh,0c0h	; bb75
	defb 00eh,0e0h	; bb77
	defb 00eh,0e0h	; bb79
	defb 00fh,0e0h	; bb7b
	defb 00fh,0e0h	; bb7d
	defb 00fh,0e0h	; bb7f
	defb 00fh,0e0h	; bb81
	defb 00fh,0e0h	; bb83
	defb 00fh,0e0h	; bb85
	defb 00eh,0e0h	; bb87
	defb 00eh,0e0h	; bb89
	defb 01eh,0c0h	; bb8b
	defb 01ch,0c1h	; bb8d
	defb 01ch,0c1h	; bb8f
	defb 038h,083h	; bb91
	defb 030h,087h	; bb93
	defb 060h,00fh	; bb95
	defb 080h,01fh	; bb97
	defb 018h,002h	; bb99
	defb 001h,0f8h	; bb9b
	defb 006h,0f0h	; bb9d
	defb 00ch,0e1h	; bb9f
	defb 01ch,0c1h	; bba1
	defb 038h,083h	; bba3
	defb 038h,083h	; bba5
	defb 078h,003h	; bba7
	defb 070h,007h	; bba9
	defb 070h,007h	; bbab
	defb 0f0h,007h	; bbad
	defb 0f0h,007h	; bbaf
	defb 0f0h,007h	; bbb1
	defb 0f0h,007h	; bbb3
	defb 0f0h,007h	; bbb5
	defb 0f0h,007h	; bbb7
	defb 070h,007h	; bbb9
	defb 070h,007h	; bbbb
	defb 078h,003h	; bbbd
	defb 038h,083h	; bbbf
	defb 038h,083h	; bbc1
	defb 01ch,0c1h	; bbc3
	defb 00ch,0e1h	; bbc5
	defb 006h,0f0h	; bbc7
	defb 001h,0f8h	; bbc9

; ----------------------------------------------------------------------
; DATOS dibujoBala: La bala de los que vuelan
;   0xbbcb..0xbbdd  (18 bytes)
DATA_dibujoBala:
	defb 008h,002h	; bbcb
	defb 010h,0a9h	; bbcd
	defb 04ch,001h	; bbcf
	defb 059h,000h	; bbd1
	defb 0aeh,000h	; bbd3
	defb 035h,080h	; bbd5
	defb 06eh,000h	; bbd7
	defb 09ch,001h	; bbd9
	defb 022h,0c5h	; bbdb

; ----------------------------------------------------------------------
; DATOS dibujoTiro: El tiro apuntado y la bala del soldado
;   0xbbdd..0xbbef  (18 bytes)
DATA_dibujoTiro:
	defb 008h,002h	; bbdd
	defb 000h,0bdh	; bbdf
	defb 042h,008h	; bbe1
	defb 034h,081h	; bbe3
	defb 01ch,0c1h	; bbe5
	defb 038h,083h	; bbe7
	defb 02ch,081h	; bbe9
	defb 042h,010h	; bbeb
	defb 000h,0bdh	; bbed

; ----------------------------------------------------------------------
; DATOS dibujoTiroJefe: El tiro del ultimo enemigo
;   0xbbef..0xbc31  (66 bytes)
DATA_dibujoTiroJefe:
	defb 010h,004h	; bbef
	defb 000h,000h,0f7h,07fh	; bbf1
	defb 000h,000h,0e2h,06fh	; bbf5
	defb 008h,080h,0c0h,007h	; bbf9
	defb 002h,010h,000h,001h	; bbfd
	defb 029h,0c8h,080h,000h	; bc01
	defb 01bh,072h,000h,000h	; bc05
	defb 08eh,0f8h,000h,001h	; bc09
	defb 027h,070h,000h,001h	; bc0d
	defb 04fh,0eah,080h,000h	; bc11
	defb 017h,0f8h,0c0h,000h	; bc15
	defb 00ah,0f4h,080h,001h	; bc19
	defb 027h,0e8h,000h,003h	; bc1d
	defb 049h,080h,000h,001h	; bc21
	defb 002h,020h,010h,003h	; bc25
	defb 000h,000h,0b8h,08fh	; bc29
	defb 000h,000h,0ffh,0dfh	; bc2d

; ----------------------------------------------------------------------
; DATOS dibujosExplosion: Seis dibujos de 16 x 4: el circulo pequeno, el
;   grande y las estrellas
;   0xbc31..0xbdbd  (396 bytes)
DATA_dibujosExplosion:
	defb 010h,004h	; bc31
	defb 000h,000h,0ffh,0ffh	; bc33
	defb 000h,000h,0ffh,0ffh	; bc37
	defb 000h,000h,0ffh,0ffh	; bc3b
	defb 000h,000h,0ffh,0ffh	; bc3f
	defb 000h,000h,0ffh,0ffh	; bc43
	defb 000h,000h,0feh,07fh	; bc47
	defb 001h,080h,0fch,03fh	; bc4b
	defb 003h,0c0h,0f8h,01fh	; bc4f
	defb 003h,0c0h,0f8h,01fh	; bc53
	defb 001h,080h,0fch,03fh	; bc57
	defb 000h,000h,0feh,07fh	; bc5b
	defb 000h,000h,0ffh,0ffh	; bc5f
	defb 000h,000h,0ffh,0ffh	; bc63
	defb 000h,000h,0ffh,0ffh	; bc67
	defb 000h,000h,0ffh,0ffh	; bc6b
	defb 000h,000h,0ffh,0ffh	; bc6f
	defb 010h,004h,000h,000h	; bc73
	defb 0fch,03fh,003h,0c0h	; bc77
	defb 0f0h,00fh,00fh,0f0h	; bc7b
	defb 0e0h,007h,01fh,0f8h	; bc7f
	defb 0c0h,003h,03fh,0fch	; bc83
	defb 080h,001h,03fh,0fch	; bc87
	defb 080h,001h,07fh,0feh	; bc8b
	defb 000h,000h,07fh,0feh	; bc8f
	defb 000h,000h,07fh,0feh	; bc93
	defb 000h,000h,07fh,0feh	; bc97
	defb 000h,000h,03fh,0fch	; bc9b
	defb 080h,001h,03fh,0fch	; bc9f
	defb 080h,001h,01fh,0f8h	; bca3
	defb 0c0h,003h,00fh,0f0h	; bca7
	defb 0e0h,007h,003h,0c0h	; bcab
	defb 0f0h,00fh,000h,000h	; bcaf
	defb 0fch,03fh,010h,004h	; bcb3
	defb 000h,000h,0ffh,0ffh	; bcb7
	defb 000h,000h,0ffh,07fh	; bcbb
	defb 000h,080h,0feh,03fh	; bcbf
	defb 000h,000h,0ffh,07fh	; bcc3
	defb 000h,080h,0fch,01fh	; bcc7
	defb 002h,0a0h,0f8h,00fh	; bccb
	defb 001h,0c0h,0e4h,00bh	; bccf
	defb 01bh,0f4h,0c0h,001h	; bcd3
	defb 001h,0c0h,0e4h,00bh	; bcd7
	defb 002h,0a0h,0f8h,00fh	; bcdb
	defb 004h,080h,0f0h,01fh	; bcdf
	defb 000h,000h,0fbh,07fh	; bce3
	defb 000h,080h,0feh,03fh	; bce7
	defb 000h,000h,0ffh,07fh	; bceb
	defb 000h,000h,0ffh,0ffh	; bcef
	defb 000h,000h,0ffh,0ffh	; bcf3
	defb 010h,004h,000h,080h	; bcf7
	defb 0feh,07fh,000h,000h	; bcfb
	defb 0ffh,07fh,000h,080h	; bcff
	defb 0f6h,037h,008h,088h	; bd03
	defb 0e2h,023h,004h,090h	; bd07
	defb 0f0h,007h,003h,060h	; bd0b
	defb 0f8h,00fh,003h,0e0h	; bd0f
	defb 090h,002h,06fh,0ddh	; bd13
	defb 000h,000h,003h,0e0h	; bd17
	defb 090h,002h,002h,0a0h	; bd1b
	defb 0f8h,00fh,000h,090h	; bd1f
	defb 0f4h,007h,008h,080h	; bd23
	defb 0e2h,02fh,000h,000h	; bd27
	defb 0f7h,07fh,000h,080h	; bd2b
	defb 0feh,03fh,000h,080h	; bd2f
	defb 0feh,03fh,000h,000h	; bd33
	defb 0ffh,07fh,010h,004h	; bd37
	defb 000h,000h,0ffh,0ffh	; bd3b
	defb 000h,000h,0ffh,07fh	; bd3f
	defb 000h,080h,0feh,03fh	; bd43
	defb 000h,000h,0ffh,07fh	; bd47
	defb 000h,080h,0fch,01fh	; bd4b
	defb 002h,0a0h,0f8h,00fh	; bd4f
	defb 001h,0c0h,0e4h,00bh	; bd53
	defb 01bh,0f4h,0c0h,001h	; bd57
	defb 001h,0c0h,0e4h,00bh	; bd5b
	defb 002h,0a0h,0f8h,00fh	; bd5f
	defb 004h,080h,0f0h,01fh	; bd63
	defb 000h,000h,0fbh,07fh	; bd67
	defb 000h,080h,0feh,03fh	; bd6b
	defb 000h,000h,0ffh,07fh	; bd6f
	defb 000h,000h,0ffh,0ffh	; bd73
	defb 000h,000h,0ffh,0ffh	; bd77
	defb 010h,004h,001h,000h	; bd7b
	defb 0bch,07bh,040h,004h	; bd7f
	defb 01eh,0f1h,001h,000h	; bd83
	defb 0ach,06bh,011h,010h	; bd87
	defb 0c4h,047h,00bh,0a0h	; bd8b
	defb 0e0h,00fh,003h,080h	; bd8f
	defb 0f0h,01fh,00fh,0e0h	; bd93
	defb 040h,005h,0bfh,0fah	; bd97
	defb 000h,000h,00fh,0e0h	; bd9b
	defb 040h,005h,003h,080h	; bd9f
	defb 0f0h,01fh,00bh,0a0h	; bda3
	defb 0e0h,00fh,001h,000h	; bda7
	defb 0d4h,057h,021h,008h	; bdab
	defb 08ch,063h,040h,000h	; bdaf
	defb 01eh,0f7h,001h,000h	; bdb3
	defb 0bch,07fh,001h,000h	; bdb7
	defb 0fch,07fh	; bdbb

; ----------------------------------------------------------------------
; DATOS dibujosPiezas: Los dibujos de las 39 piezas del decorado
;   0xbdbd..0xcefb  (4414 bytes)
DATA_dibujosPiezas:
	defb 010h,020h,000h,000h,000h,000h,001h,05ch,000h,000h,000h,000h,000h,000h,000h,000h	; bdbd  . .....\........
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,0f0h,000h,0bfh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdcd  ................
	defb 0ffh,0ffh,000h,000h,000h,000h,00bh,0bah,080h,000h,000h,000h,000h,000h,000h,000h	; bddd  ................
	defb 000h,000h,0ffh,0ffh,0ffh,0e9h,0a0h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bded  ................
	defb 0ffh,0ffh,000h,000h,000h,000h,007h,0f7h,040h,000h,000h,000h,000h,000h,000h,000h	; bdfd  ........@.......
	defb 000h,000h,0ffh,0ffh,0ffh,0d0h,040h,000h,00fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be0d  ......@.........
	defb 0ffh,0ffh,000h,000h,000h,00eh,01fh,0feh,080h,000h,000h,000h,000h,000h,000h,000h	; be1d  ................
	defb 000h,000h,0ffh,0ffh,0feh,080h,080h,000h,01fh,0ddh,0ddh,0ffh,0ffh,0ffh,0ffh,0ffh	; be2d  ................
	defb 0ffh,0ffh,000h,000h,000h,037h,0bfh,0ffh,040h,000h,000h,000h,000h,000h,000h,000h	; be3d  .....7..@.......
	defb 000h,000h,0fdh,0dfh,075h,000h,000h,000h,02bh,0a8h,00ah,0ffh,0ffh,0ffh,0ffh,0ffh	; be4d  ....u...+.......
	defb 0ffh,0ffh,000h,000h,000h,03eh,0cfh,0feh,080h,002h,0a0h,000h,000h,000h,000h,000h	; be5d  .....>..........
	defb 000h,000h,0eah,02eh,008h,000h,000h,000h,010h,040h,000h,05fh,07fh,0fdh,0ffh,0fdh	; be6d  .........@._....
	defb 077h,0ffh,001h,040h,0a3h,0f7h,073h,0ddh,095h,03fh,0d5h,000h,000h,000h,000h,000h	; be7d  w..@..s..?......
	defb 000h,000h,0d0h,010h,000h,000h,000h,000h,040h,000h,000h,02ah,02fh,08ah,0ffh,0f8h	; be8d  ........@..*/...
	defb 00bh,0bfh,00eh,0edh,01fh,0feh,0efh,0ffh,07bh,0ffh,0feh,080h,080h,020h,000h,002h	; be9d  ........{.... ..
	defb 0a0h,000h,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,015h,000h,077h,050h	; bead  ..............wP
	defb 000h,057h,003h,050h,000h,0ddh,0d7h,0ffh,0dfh,057h,0ffh,07fh,0d0h,075h,000h,005h	; bebd  .W.P.....W...u..
	defb 055h,000h,0f0h,000h,040h,000h,000h,000h,000h,000h,000h,000h,008h,000h,008h,0a0h	; becd  U...@...........
	defb 000h,002h,000h,000h,033h,0fbh,0bfh,0ffh,0ffh,0bfh,0ffh,0efh,083h,0feh,0b3h,02bh	; bedd  ....3..........+
	defb 0eah,0b8h,048h,0aah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; beed  ..H.............
	defb 000h,000h,000h,000h,0bdh,07fh,0dfh,0ffh,0ffh,0ffh,0fdh,0fdh,0dfh,0ffh,0ffh,0ffh	; befd  ................
	defb 0ffh,0f5h,083h,030h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf0d  ...0............
	defb 000h,000h,028h,0cdh,0fah,0ffh,0bfh,0ffh,0ffh,0ffh,0bah,0afh,0bfh,0feh,0b0h,00fh	; bf1d  ..(.............
	defb 003h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; bf2d  ................
	defb 000h,000h,0d7h,0f7h,0ffh,0ffh,0ffh,0bfh,0f5h,0ffh,0dfh,0ffh,0ffh,0d4h,000h,000h	; bf3d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,048h,0a0h	; bf4d  ..............H.
	defb 0a8h,0aah,030h,02bh,0ach,0bfh,0fdh,07eh,0aeh,0ffh,0ffh,0efh,0fah,080h,000h,000h	; bf5d  ..0+...~........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,002h,022h,06eh	; bf6d  .............."n
	defb 077h,077h,000h,000h,051h,0ffh,074h,0d5h,037h,05fh,05dh,045h,0dfh,0fch,0cch,000h	; bf7d  ww..Q.t.7_]E....
	defb 000h,000h,08ah,0c0h,000h,000h,000h,000h,000h,000h,000h,010h,000h,000h,000h,044h	; bf8d  ...............D
	defb 03fh,0ffh,000h,000h,000h,03ah,080h,028h,000h,00ah,000h,000h,02eh,0afh,0ffh,03bh	; bf9d  ?....:.(.......;
	defb 000h,000h,077h,0f7h,006h,000h,014h,007h,080h,000h,004h,02ah,000h,050h,000h,000h	; bfad  ..w........*.P..
	defb 01fh,0ffh,028h,006h,003h,0efh,000h,0e0h,000h,007h,003h,0bdh,080h,0e0h,000h,00fh	; bfbd  ..(.............
	defb 007h,07fh,040h,0e0h,000h,01fh,00dh,0beh,080h,0c0h,000h,00fh,013h,0ffh,040h,0c0h	; bfcd  ..@...........@.
	defb 000h,007h,001h,0bah,080h,080h,000h,00fh,003h,0dfh,0c0h,0c0h,000h,007h,007h,0beh	; bfdd  ................
	defb 0a0h,0e0h,000h,003h,003h,0ffh,0e0h,0e0h,000h,003h,003h,0fbh,070h,0f0h,000h,003h	; bfed  ............p...
	defb 005h,0fdh,0b8h,0e0h,000h,003h,003h,0fbh,008h,0e0h,000h,001h,003h,0feh,084h,0e0h	; bffd  ................
	defb 000h,000h,007h,0fbh,002h,0c0h,000h,000h,027h,0f6h,000h,080h,000h,039h,01fh,0ffh	; c00d  ........'....9..
	defb 000h,0c0h,000h,03fh,00fh,07dh,000h,0c0h,000h,03fh,01dh,0bbh,000h,080h,000h,01fh	; c01d  ...?.}...?......
	defb 01bh,0fdh,080h,080h,000h,03fh,032h,0fbh,000h,080h,000h,05fh,041h,0feh,080h,000h	; c02d  .....?2...._A...
	defb 000h,00fh,000h,0fbh,040h,080h,000h,007h,001h,0edh,0c0h,0f8h,000h,00fh,002h,0fbh	; c03d  ....@...........
	defb 060h,0f0h,000h,00fh,001h,07fh,090h,0e0h,000h,007h,003h,0fdh,000h,0f0h,000h,007h	; c04d  `...............
	defb 005h,0ffh,080h,0e0h,000h,03fh,003h,0bbh,000h,0f0h,000h,01fh,003h,07eh,080h,0f8h	; c05d  .....?.......~..
	defb 000h,00fh,003h,0ffh,040h,0f0h,000h,01fh,003h,07eh,080h,0e8h,000h,01fh,001h,0fbh	; c06d  ....@....~......
	defb 000h,0f0h,000h,01fh,003h,0feh,080h,0f0h,000h,00fh,003h,0bfh,000h,0e0h,000h,01fh	; c07d  ................
	defb 007h,0fdh,080h,0e0h,000h,00fh,00dh,0f7h,000h,0c0h,000h,01fh,013h,0feh,080h,0c0h	; c08d  ................
	defb 000h,01fh,001h,0bch,040h,0a0h,000h,01fh,003h,0deh,080h,0c0h,000h,00fh,003h,0bdh	; c09d  ....@...........
	defb 040h,0e0h,000h,007h,028h,004h,00fh,0c0h,080h,007h,01fh,0e0h,000h,007h,03eh,0d0h	; c0ad  @...(.........>.
	defb 080h,007h,01dh,0e0h,080h,003h,016h,0f0h,040h,003h,00fh,0a8h,080h,003h,01fh,0d8h	; c0bd  ........@.......
	defb 080h,001h,01fh,0ech,080h,001h,01dh,0c4h,080h,001h,03fh,0a2h,080h,008h,035h,0c0h	; c0cd  ..........?...5.
	defb 000h,005h,03fh,0a0h,000h,00fh,06fh,0c0h,000h,00fh,087h,0e0h,000h,007h,00dh,0c0h	; c0dd  ..?...o.........
	defb 040h,007h,00fh,0a0h,080h,00fh,00dh,0c0h,080h,007h,00eh,0e0h,0c0h,007h,00dh,0d0h	; c0ed  @...............
	defb 0c0h,007h,007h,0f0h,0e0h,003h,00fh,0d8h,0c0h,003h,007h,064h,0c0h,001h,007h,0c0h	; c0fd  ...........d....
	defb 0e0h,003h,00fh,0a0h,0e0h,00fh,00fh,0c0h,0c0h,00fh,00eh,0a0h,080h,007h,01fh,040h	; c10d  ...............@
	defb 080h,00fh,01fh,0e0h,080h,007h,037h,050h,000h,003h,04fh,0e0h,000h,007h,00fh,0e0h	; c11d  ......7P..O.....
	defb 080h,00fh,00fh,0a0h,0c0h,007h,00dh,0c0h,0c0h,003h,00eh,0a0h,0e0h,007h,00dh,0d0h	; c12d  ................
	defb 0c0h,003h,007h,0f0h,0c0h,001h,00fh,0d8h,0c0h,003h,007h,0ach,0e0h,001h,007h,0c2h	; c13d  ................
	defb 0e0h,000h,00fh,0a0h,0c0h,001h,028h,002h,03ch,080h,038h,081h,07ch,000h,05ah,000h	; c14d  ......(.<.8.|.Z.
	defb 0bch,000h,03ch,001h,03ch,080h,03ah,000h,03ch,000h,018h,081h,03ch,081h,038h,081h	; c15d  ..<.<.:.<...<.8.
	defb 03ch,001h,058h,002h,02ch,081h,01ch,041h,02ch,080h,03ah,080h,02dh,080h,038h,000h	; c16d  <.X.,..A,.:.-.8.
	defb 03ch,081h,03ch,000h,02ah,080h,03ch,081h,02ch,081h,034h,000h,07eh,000h,074h,001h	; c17d  <.<.*.<.,.4.~.t.
	defb 05eh,000h,0bch,001h,03ch,001h,03ah,080h,03ch,081h,06ah,000h,03dh,000h,028h,080h	; c18d  ^...<.:.<.j.=.(.
	defb 034h,081h,038h,083h,03ch,001h,07ch,000h,008h,008h,012h,088h,092h,008h,000h,000h	; c19d  4.8.<.|.........
	defb 000h,000h,08ah,065h,039h,055h,000h,000h,000h,000h,02dh,0a9h,0cdh,092h,000h,000h	; c1ad  ...e9U....-.....
	defb 000h,000h,01bh,076h,0dah,0bah,080h,000h,000h,000h,04eh,0edh,057h,05dh,000h,000h	; c1bd  ...v......N.W]..
	defb 000h,000h,01ch,0b9h,0bah,0ffh,0a0h,000h,000h,000h,007h,012h,095h,0e4h,0c0h,000h	; c1cd  ................
	defb 000h,000h,00bh,0edh,07bh,0fah,0a0h,000h,000h,000h,008h,008h,022h,088h,092h,008h	; c1dd  ....{......."...
	defb 000h,000h,000h,000h,0cah,065h,039h,055h,000h,000h,000h,000h,06dh,0a9h,0cdh,092h	; c1ed  .....e9U....m...
	defb 000h,000h,000h,000h,06bh,076h,0dah,0bah,000h,000h,000h,000h,0deh,0edh,057h,05dh	; c1fd  ....kv........W]
	defb 000h,000h,000h,000h,0fch,0b9h,0bah,0ffh,000h,000h,000h,000h,057h,012h,095h,0e4h	; c20d  ............W...
	defb 000h,000h,000h,000h,0bbh,0edh,07bh,0fah,000h,000h,000h,000h,008h,008h,0d3h,04dh	; c21d  ......{........M
	defb 0c4h,075h,000h,000h,000h,000h,03fh,03bh,0eeh,0bfh,000h,000h,000h,000h,0f5h,0fdh	; c22d  .u....?;........
	defb 057h,0f2h,000h,000h,000h,000h,04ch,0b0h,0eeh,0e9h,000h,000h,000h,000h,0bfh,0c7h	; c23d  W.....L.........
	defb 024h,040h,000h,000h,000h,000h,002h,002h,001h,002h,000h,000h,000h,000h,048h,030h	; c24d  $@............H0
	defb 004h,090h,000h,000h,000h,000h,0f5h,04dh,097h,055h,000h,000h,000h,000h,030h,004h	; c25d  .......M.U....0.
	defb 080h,0a2h,000h,000h,095h,045h,000h,000h,029h,0a9h,000h,000h,073h,0adh,000h,000h	; c26d  .....E..)...s...
	defb 066h,0c7h,000h,000h,033h,0d7h,000h,000h,0bah,0efh,000h,000h,071h,0ebh,000h,000h	; c27d  f...3.......q...
	defb 0f5h,06fh,000h,000h,057h,0deh,000h,000h,0e4h,05dh,000h,000h,0f6h,0afh,000h,000h	; c28d  .o..W....]......
	defb 0b3h,09eh,000h,000h,0cfh,0efh,000h,000h,0dfh,0dfh,000h,000h,037h,0ffh,000h,000h	; c29d  ............7...
	defb 0bdh,07dh,000h,000h,0d7h,0b7h,000h,000h,0efh,09ah,000h,000h,0efh,095h,000h,000h	; c2ad  .}..............
	defb 0efh,05bh,000h,000h,0dfh,0a1h,000h,000h,0efh,04bh,000h,000h,0ffh,077h,000h,000h	; c2bd  .[.......K...w..
	defb 07fh,06bh,000h,000h,0bdh,0afh,000h,000h,03eh,063h,000h,000h,0beh,00bh,000h,000h	; c2cd  .k......>c......
	defb 0dch,047h,000h,000h,08eh,0a6h,000h,000h,095h,0c2h,000h,000h,00eh,08ah,000h,000h	; c2dd  .G..............
	defb 055h,091h,000h,000h,08bh,00ah,000h,000h,066h,02ch,000h,000h,0a5h,002h,000h,000h	; c2ed  U.......f,......
	defb 0c0h,084h,000h,000h,0a4h,020h,000h,000h,04ah,050h,000h,000h,050h,02ah,000h,000h	; c2fd  ..... ..JP..P*..
	defb 000h,010h,000h,000h,008h,0a2h,000h,000h,051h,010h,000h,000h,000h,024h,000h,000h	; c30d  ........Q....$..
	defb 000h,080h,000h,000h,008h,000h,000h,000h,000h,008h,000h,000h,000h,020h,000h,000h	; c31d  ............. ..
	defb 030h,004h,000h,040h,000h,000h,064h,05ch,000h,000h,09ah,0aeh,000h,000h,04eh,0cfh	; c32d  0..@..d\......N.
	defb 000h,000h,0d4h,0efh,000h,000h,05ah,0f5h,000h,000h,095h,0e7h,000h,000h,0efh,0fbh	; c33d  ......Z.........
	defb 000h,000h,0d7h,0ffh,000h,000h,0fbh,0bbh,000h,000h,077h,079h,000h,000h,0fbh,0f5h	; c34d  ..........wy....
	defb 000h,000h,0ffh,0f9h,000h,000h,0ffh,0f3h,000h,000h,0f7h,0fbh,000h,000h,0ffh,0f3h	; c35d  ................
	defb 000h,000h,0edh,0e9h,000h,000h,0f4h,0c5h,000h,000h,0e1h,0e2h,000h,000h,0b4h,0d3h	; c36d  ................
	defb 000h,000h,051h,0e2h,000h,000h,0b8h,072h,000h,000h,018h,0b3h,000h,000h,089h,074h	; c37d  ..Q....r.......t
	defb 000h,000h,011h,0c2h,000h,000h,04bh,0e5h,000h,000h,0d3h,0dbh,000h,000h,0c2h,0e5h	; c38d  ......K.........
	defb 000h,000h,0d0h,0f2h,000h,000h,0c3h,061h,000h,000h,048h,0e2h,000h,000h,088h,064h	; c39d  .......a..H....d
	defb 000h,000h,0a4h,0c2h,000h,000h,0a1h,0c8h,000h,000h,014h,092h,000h,000h,069h,008h	; c3ad  ..............i.
	defb 000h,000h,0d4h,015h,000h,000h,0c8h,0b8h,000h,000h,061h,012h,000h,000h,008h,06ah	; c3bd  ..........a....j
	defb 000h,000h,004h,092h,000h,000h,050h,045h,000h,000h,082h,012h,000h,000h,041h,002h	; c3cd  ......PE......A.
	defb 000h,000h,000h,004h,000h,000h,010h,020h,000h,000h,000h,050h,000h,000h,000h,001h	; c3dd  ....... ...P....
	defb 000h,000h,030h,004h,000h,000h,0ffh,0fah,000h,001h,0ffh,0f8h,000h,000h,0ffh,0fch	; c3ed  ..0.............
	defb 000h,002h,0ffh,0f8h,000h,001h,0ffh,0f4h,000h,001h,0ffh,0f8h,000h,000h,0ffh,0f8h	; c3fd  ................
	defb 000h,001h,0ffh,0f8h,000h,002h,0ffh,0f0h,000h,001h,0ffh,0e8h,000h,000h,0ffh,0e0h	; c40d  ................
	defb 000h,00ah,0ffh,0e0h,000h,005h,0ffh,0d0h,000h,002h,0ffh,0e0h,000h,005h,0ffh,0e0h	; c41d  ................
	defb 000h,002h,0ffh,080h,000h,013h,0ffh,000h,000h,009h,0ffh,080h,000h,004h,0ffh,000h	; c42d  ................
	defb 000h,055h,0fdh,000h,000h,032h,0fah,000h,000h,091h,0f0h,000h,002h,062h,0f8h,000h	; c43d  .U...2.......b..
	defb 001h,0d3h,0fch,000h,000h,0a9h,0f8h,000h,002h,0d1h,0f0h,000h,001h,0b0h,0f8h,000h	; c44d  ................
	defb 001h,0f4h,0f8h,000h,000h,0e0h,0f0h,000h,000h,054h,0e0h,000h,006h,022h,0f0h,000h	; c45d  .........T..."..
	defb 002h,0a4h,0e0h,000h,002h,0a6h,0a0h,000h,014h,0a4h,0c0h,000h,02ch,08ah,080h,000h	; c46d  ............,...
	defb 019h,09ch,080h,000h,009h,058h,000h,000h,011h,08dh,000h,000h,02bh,0d8h,000h,000h	; c47d  .....X......+...
	defb 011h,08dh,000h,000h,008h,0cdh,000h,000h,054h,084h,000h,000h,038h,0c4h,000h,000h	; c48d  ........T...8...
	defb 054h,091h,000h,000h,028h,0aah,000h,000h,040h,031h,000h,000h,045h,02ah,000h,000h	; c49d  T...(...@1..E*..
	defb 008h,0c2h,000h,000h,010h,006h,018h,000h,030h,0c0h,07fh,083h,008h,000h,020h,0e0h	; c4ad  ........0..... .
	defb 07fh,085h,018h,000h,030h,0c0h,0f5h,000h,008h,00ah,0aeh,0a0h,020h,000h,057h,0dfh	; c4bd  ....0....... .W.
	defb 034h,000h,000h,000h,07ah,0b0h,030h,000h,000h,001h,018h,000h,030h,080h,000h,000h	; c4cd  4...z.0.....0...
	defb 008h,000h,060h,0e0h,000h,001h,018h,000h,040h,0c0h,0a6h,003h,018h,000h,060h,0c0h	; c4dd  ..`.....@.....`.
	defb 0ffh,001h,018h,000h,040h,0c0h,00dh,003h,01bh,0f0h,060h,080h,000h,001h,056h,0beh	; c4ed  ....@.....`...V.
	defb 0ech,000h,000h,000h,018h,00dh,06ah,080h,000h,000h,010h,000h,060h,0c0h,000h,001h	; c4fd  ......j.....`...
	defb 008h,000h,030h,0e1h,092h,003h,010h,004h,000h,000h,000h,07fh,07fh,080h,000h,000h	; c50d  ..0.............
	defb 075h,0ffh,000h,000h,02bh,00ah,080h,000h,03fh,00fh,080h,000h,03fh,00eh,080h,000h	; c51d  u...+...?...?...
	defb 03fh,00dh,080h,000h,07ch,00bh,000h,000h,079h,0c6h,000h,000h,07dh,0cch,000h,000h	; c52d  ?...|...y...}...
	defb 079h,0d9h,000h,000h,075h,0b6h,000h,000h,079h,06dh,000h,000h,074h,0cah,000h,000h	; c53d  y...u...ym..t...
	defb 069h,08dh,000h,000h,057h,04ah,000h,000h,018h,006h,000h,000h,000h,000h,000h,000h	; c54d  i...WJ..........
	defb 07fh,0ffh,05fh,000h,000h,000h,03fh,0ffh,0bfh,080h,000h,000h,035h,030h,01fh,080h	; c55d  .._...?.....50..
	defb 000h,000h,03fh,0feh,03fh,080h,000h,000h,03fh,0feh,09fh,080h,000h,000h,03fh,0feh	; c56d  ..?.?...?.....?.
	defb 002h,080h,000h,000h,07fh,0feh,05fh,000h,000h,000h,07fh,0feh,00fh,000h,000h,000h	; c57d  ......_.........
	defb 07fh,0feh,017h,000h,000h,000h,07fh,0fch,00fh,000h,000h,000h,07dh,0feh,017h,000h	; c58d  ............}...
	defb 000h,000h,07bh,07eh,00bh,000h,000h,000h,0feh,0feh,001h,000h,000h,000h,0fdh,0fch	; c59d  ..{~............
	defb 039h,000h,000h,000h,07bh,07eh,07ch,000h,000h,000h,07eh,0fch,04dh,000h,000h,000h	; c5ad  9...{~|...~.M...
	defb 07dh,0feh,00ch,000h,000h,000h,07bh,0feh,019h,000h,000h,000h,07fh,0f0h,019h,000h	; c5bd  }.....{.........
	defb 000h,000h,07fh,0e7h,031h,000h,000h,000h,07fh,0f7h,07dh,000h,000h,000h,07fh,0a7h	; c5cd  ....1.....}.....
	defb 07dh,000h,000h,000h,075h,057h,081h,000h,000h,000h,018h,002h,000h,000h,0ffh,000h	; c5dd  }...uW..........
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0c8h,000h,0ffh,000h,0ffh,000h,0ffh,000h	; c5ed  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0beh,000h,055h,000h,008h,000h	; c5fd  ............U...
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0f7h,000h,0eeh,000h,018h,002h,000h,000h	; c60d  ................
	defb 0f7h,000h,0f7h,000h,0f7h,000h,000h,000h,002h,000h,000h,000h,06ah,000h,000h,000h	; c61d  ............j...
	defb 0ffh,000h,0f7h,000h,0f7h,000h,0ffh,000h,0ffh,000h,0f7h,000h,0ffh,000h,057h,000h	; c62d  ..............W.
	defb 081h,000h,0ffh,000h,0f7h,000h,0f7h,000h,0e7h,000h,0dfh,000h,0b7h,000h,018h,002h	; c63d  ................
	defb 000h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,01bh,000h,0ffh,000h	; c64d  ................
	defb 0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; c65d  ................
	defb 0abh,000h,004h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0dfh,000h,0bfh,000h,07bh,000h	; c66d  ..............{.
	defb 018h,002h,000h,000h,0e7h,000h,0dbh,000h,0adh,000h,0a5h,000h,099h,000h,081h,000h	; c67d  ................
	defb 083h,000h,0dfh,000h,0a5h,000h,081h,000h,0a7h,000h,0d7h,000h,0adh,000h,081h,000h	; c68d  ................
	defb 0afh,000h,0d7h,000h,0a7h,000h,081h,000h,0ebh,000h,0d7h,000h,0a3h,000h,081h,000h	; c69d  ................
	defb 0e7h,000h,018h,002h,000h,000h,0ffh,000h,0feh,000h,0feh,000h,0feh,000h,0feh,000h	; c6ad  ................
	defb 01ah,000h,0feh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h	; c6bd  ................
	defb 0ffh,000h,0ffh,000h,0abh,000h,004h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0dfh,000h	; c6cd  ................
	defb 0bfh,000h,07bh,000h,010h,004h,000h,000h,007h,0ffh,070h,000h,001h,0ffh,03ch,000h	; c6dd  ..{.......p...<.
	defb 000h,0ffh,07eh,000h,000h,07fh,03eh,000h,000h,03fh,05eh,000h,000h,01fh,03eh,080h	; c6ed  ..~...>..?^...>.
	defb 000h,01fh,07eh,0c0h,000h,00fh,03eh,0e0h,000h,007h,07eh,0e0h,000h,007h,03eh,070h	; c6fd  ..~...>...~...>p
	defb 000h,003h,05eh,0f8h,000h,001h,03eh,078h,000h,001h,05eh,0fch,000h,001h,02ah,05ch	; c70d  ..^...>x..^...*\
	defb 000h,000h,054h,0ach,000h,000h,008h,002h,000h,0c7h,010h,087h,030h,087h,010h,087h	; c71d  ..T.........0...
	defb 008h,0c7h,010h,0c3h,010h,0c1h,01ch,0c1h,008h,002h,000h,0ffh,000h,0ffh,000h,0ffh	; c72d  ................
	defb 000h,000h,000h,000h,07eh,000h,07ch,000h,06ah,000h,008h,002h,000h,0ffh,000h,0f7h	; c73d  ....~.|.j.......
	defb 000h,000h,008h,000h,0feh,000h,0feh,000h,0f4h,000h,0aah,000h,010h,006h,000h,000h	; c74d  ................
	defb 000h,000h,000h,001h,07fh,0ffh,0feh,000h,000h,000h,05fh,001h,0ach,000h,000h,001h	; c75d  .........._.....
	defb 056h,081h,0feh,000h,000h,000h,07fh,039h,09ch,000h,000h,001h,07eh,0a9h,09eh,000h	; c76d  V......9....~...
	defb 000h,000h,04fh,039h,0fch,000h,000h,001h,04ah,029h,0deh,000h,000h,000h,077h,039h	; c77d  ..O9....J)....w9
	defb 0fch,000h,000h,001h,05eh,039h,0deh,000h,000h,000h,07fh,039h,0fch,000h,000h,001h	; c78d  ....^9.....9....
	defb 05eh,039h,0feh,000h,000h,000h,077h,001h,09ch,000h,000h,001h,07eh,0a1h,0feh,000h	; c79d  ^9....w.....~...
	defb 000h,000h,077h,055h,0deh,000h,000h,001h,009h,000h,020h,000h,000h,000h,008h,006h	; c7ad  ..wU...... .....
	defb 000h,000h,0e8h,0c0h,000h,003h,015h,048h,0d0h,0c0h,000h,003h,00bh,0a0h,068h,0c0h	; c7bd  .......H......h.
	defb 000h,003h,017h,0d4h,0f0h,0c0h,000h,003h,01fh,0f8h,0a8h,080h,000h,003h,000h,000h	; c7cd  ................
	defb 080h,080h,000h,000h,07bh,0ffh,0beh,080h,000h,000h,055h,054h,0d6h,080h,000h,000h	; c7dd  ....{.....UT....
	defb 008h,008h,000h,000h,000h,000h,000h,000h,000h,000h,0aah,0aah,0aah,0aah,000h,000h	; c7ed  ................
	defb 000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c7fd  ................
	defb 000h,000h,015h,0d1h,016h,055h,000h,000h,000h,000h,0aah,0aah,02ah,0aah,000h,000h	; c80d  .....U......*...
	defb 000h,000h,055h,0ffh,03fh,055h,000h,000h,000h,000h,0ffh,000h,000h,0ffh,000h,000h	; c81d  ..U.?U..........
	defb 000h,000h,008h,008h,000h,000h,000h,000h,000h,000h,000h,000h,0aah,0aah,0aah,0aah	; c82d  ................
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h	; c83d  ................
	defb 000h,000h,000h,000h,056h,055h,015h,0d1h,000h,000h,000h,000h,0aah,0aah,0aah,0aah	; c84d  ....VU..........
	defb 000h,000h,000h,000h,055h,055h,055h,055h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; c85d  ....UUUU........
	defb 000h,000h,000h,000h,008h,008h,055h,055h,055h,055h,000h,000h,000h,000h,000h,000h	; c86d  ......UUUU......
	defb 02ah,0aah,000h,000h,000h,000h,054h,0d4h,040h,000h,000h,000h,000h,000h,088h,0eah	; c87d  *.....T.@.......
	defb 08ah,0aah,000h,000h,000h,000h,014h,0d5h,017h,055h,000h,000h,000h,000h,0fch,0ffh	; c88d  .........U......
	defb 00fh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0e0h,000h,0ffh,0fch	; c89d  ................
	defb 000h,000h,000h,001h,0ffh,0ffh,008h,002h,000h,081h,07ah,000h,000h,081h,07ah,000h	; c8ad  ..........z...z.
	defb 000h,081h,07ah,000h,000h,081h,07ah,000h,008h,004h,000h,000h,0f8h,00fh,000h,000h	; c8bd  ..z...z.........
	defb 0e0h,003h,006h,090h,0c0h,001h,01fh,04ch,080h,000h,03eh,0aah,000h,000h,000h,000h	; c8cd  .......L..>.....
	defb 000h,000h,07fh,065h,000h,000h,06eh,0abh,000h,000h,010h,004h,000h,000h,080h,000h	; c8dd  ...e..n.........
	defb 03fh,0aeh,080h,000h,020h,002h,080h,000h,027h,0f8h,080h,000h,024h,0fah,080h,000h	; c8ed  ?... ...'...$...
	defb 024h,0d8h,080h,000h,02fh,0fah,080h,000h,025h,09ah,080h,000h,027h,0dah,080h,000h	; c8fd  $.../...%...'...
	defb 025h,0fah,080h,000h,02fh,0fah,080h,000h,027h,05ah,080h,000h,027h,0fah,080h,000h	; c90d  %.../...'Z..'...
	defb 020h,002h,080h,000h,03dh,07eh,080h,000h,000h,000h,080h,000h,020h,004h,017h,0ffh	; c91d   ...=~...... ...
	defb 0c0h,000h,000h,00bh,0e8h,000h,00ch,07fh,0e0h,000h,003h,0feh,0f0h,000h,000h,02fh	; c92d  .............../
	defb 0a0h,000h,05fh,0feh,000h,000h,000h,035h,0a0h,000h,01bh,0feh,0e4h,000h,000h,05bh	; c93d  .._....5.......[
	defb 0f8h,000h,005h,0ffh,0f0h,000h,000h,06eh,0f8h,000h,000h,03fh,080h,000h,05fh,0feh	; c94d  .......n...?.._.
	defb 000h,000h,000h,016h,080h,000h,006h,0ffh,0e0h,000h,000h,03fh,0fch,000h,000h,05fh	; c95d  ...........?..._
	defb 080h,000h,037h,0ffh,000h,000h,001h,057h,080h,000h,000h,00dh,080h,000h,053h,0ffh	; c96d  ..7....W......S.
	defb 000h,000h,000h,007h,080h,000h,006h,0ffh,0f0h,000h,000h,04dh,0f8h,000h,000h,027h	; c97d  ...........M...'
	defb 0c0h,000h,016h,0ffh,080h,000h,000h,0bfh,0c0h,000h,000h,007h,0c0h,000h,017h,0ffh	; c98d  ................
	defb 080h,000h,000h,005h,0c0h,000h,002h,07fh,0f8h,000h,000h,005h,0fch,000h,018h,006h	; c99d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; c9ad  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,000h,000h,000h,000h,003h,0fdh	; c9bd  ................
	defb 0c0h,000h,000h,000h,006h,0f7h,0e0h,000h,000h,000h,00fh,0aah,0f0h,000h,000h,000h	; c9cd  ................
	defb 003h,041h,010h,000h,000h,000h,07ch,0bch,063h,000h,000h,000h,066h,066h,06bh,000h	; c9dd  .A....|.c...ffk.
	defb 000h,000h,066h,066h,06bh,000h,000h,000h,07dh,066h,05dh,000h,000h,000h,062h,066h	; c9ed  ..ffk...}f]...bf
	defb 077h,000h,000h,000h,06dh,03dh,06bh,000h,000h,000h,00fh,082h,09ch,000h,000h,000h	; c9fd  w...m=k.........
	defb 00fh,0d5h,0f0h,000h,000h,000h,007h,07fh,0e0h,000h,000h,000h,003h,0fbh,0c0h,000h	; ca0d  ................
	defb 000h,000h,000h,07fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ca1d  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ca2d  ................
	defb 020h,008h,001h,000h,000h,040h,0e0h,034h,00eh,003h,006h,000h,080h,030h,0c0h,060h	; ca3d   ....@.4.....0.`
	defb 007h,001h,01ch,000h,080h,01ch,080h,070h,003h,080h,028h,003h,020h,00ah,000h,0e0h	; ca4d  .......p..(. ...
	defb 005h,040h,070h,001h,0c0h,005h,001h,0c0h,003h,0a0h,070h,00ah,0a8h,006h,003h,080h	; ca5d  .@p.......p.....
	defb 001h,0c0h,0f0h,007h,070h,007h,001h,0c0h,000h,080h,0e8h,00dh,0d8h,00eh,000h,000h	; ca6d  ....p...........
	defb 000h,000h,0f6h,014h,014h,03fh,000h,000h,000h,000h,07fh,081h,041h,07dh,000h,000h	; ca7d  .....?......A}..
	defb 000h,000h,07fh,010h,002h,0bbh,000h,000h,000h,000h,03eh,08ah,0a8h,0deh,000h,000h	; ca8d  ..........>.....
	defb 000h,000h,01fh,003h,050h,07ch,080h,000h,000h,000h,006h,020h,082h,030h,0c0h,000h	; ca9d  ....P|..... .0..
	defb 000h,001h,000h,07ch,01fh,000h,0a0h,000h,000h,001h,005h,01eh,03ch,020h,0c0h,000h	; caad  ...|........< ..
	defb 000h,003h,006h,080h,000h,0a8h,0e0h,000h,000h,001h,00fh,0e8h,08ah,074h,0c0h,000h	; cabd  .............t..
	defb 000h,000h,00fh,0b0h,001h,0ech,080h,000h,000h,000h,003h,043h,030h,0f0h,0c0h,000h	; cacd  ...........C0...
	defb 000h,001h,000h,033h,032h,000h,0e0h,000h,000h,003h,003h,0c2h,010h,0d0h,0c0h,000h	; cadd  ...32...........
	defb 000h,001h,00fh,0a2h,011h,0ech,080h,000h,000h,000h,008h,040h,000h,084h,0c0h,000h	; caed  ...........@....
	defb 000h,000h,006h,088h,004h,038h,080h,000h,000h,000h,03fh,04ch,024h,07bh,000h,000h	; cafd  .....8....?L${..
	defb 000h,000h,03bh,008h,084h,03dh,000h,000h,000h,000h,01ch,00eh,02ch,08ah,080h,000h	; cb0d  ..;..=......,...
	defb 000h,000h,000h,044h,084h,0c0h,000h,000h,000h,000h,02ah,080h,000h,0fdh,000h,000h	; cb1d  ...D......*.....
	defb 000h,000h,055h,050h,003h,0feh,000h,000h,000h,000h,0afh,0bbh,0beh,0d5h,000h,000h	; cb2d  ..UP............
	defb 000h,000h,028h,004h,00dh,034h,040h,001h,020h,0c0h,080h,001h,00ch,016h,080h,000h	; cb3d  ..(..4@. .......
	defb 023h,08ch,080h,001h,004h,050h,0c0h,001h,002h,006h,0e8h,000h,000h,0c2h,0f0h,000h	; cb4d  #....P..........
	defb 003h,02eh,0e8h,000h,004h,041h,0f0h,000h,003h,088h,0e0h,000h,004h,033h,0f0h,000h	; cb5d  .....A.......3..
	defb 003h,000h,0f0h,040h,000h,00ch,0f0h,020h,001h,083h,0f0h,060h,006h,00ch,0e0h,020h	; cb6d  ...@... ...`... 
	defb 000h,083h,0e0h,010h,007h,004h,0f0h,030h,000h,0c0h,0f8h,010h,001h,005h,0f8h,000h	; cb7d  .......0........
	defb 000h,030h,0fch,000h,000h,0c7h,0fch,000h,000h,000h,0fch,000h,000h,0d5h,0f8h,000h	; cb8d  .0..............
	defb 002h,000h,0f0h,000h,001h,04eh,0f0h,000h,004h,000h,0e0h,001h,003h,034h,0e0h,000h	; cb9d  .....N.......4..
	defb 000h,080h,0f0h,001h,000h,030h,0d0h,003h,004h,0cch,0a0h,001h,003h,050h,080h,000h	; cbad  .....0.......P..
	defb 010h,000h,000h,001h,00ch,034h,000h,0c0h,042h,000h,000h,080h,028h,00dh,001h,0c0h	; cbbd  .....4..B...(...
	defb 080h,000h,003h,0c0h,070h,00dh,003h,0a0h,00ch,000h,001h,0c0h,0b0h,01ah,003h,080h	; cbcd  ....p...........
	defb 050h,000h,003h,0c0h,010h,006h,001h,091h,008h,0f0h,000h,040h,007h,0ech,003h,0c0h	; cbdd  P..........@....
	defb 000h,000h,01dh,0b7h,054h,080h,000h,000h,02eh,022h,083h,080h,000h,018h,038h,099h	; cbed  ....T...."....8.
	defb 084h,000h,000h,000h,042h,0dfh,052h,000h,000h,000h,047h,0f7h,090h,000h,000h,000h	; cbfd  ....B.R...G.....
	defb 082h,0e1h,0c8h,000h,000h,001h,0a4h,04ch,010h,000h,000h,003h,083h,007h,040h,000h	; cc0d  .......L......@.
	defb 000h,007h,043h,0b5h,0a0h,000h,000h,007h,042h,0e2h,080h,000h,000h,00fh,024h,07bh	; cc1d  ..C.....B.....${
	defb 040h,000h,000h,00fh,01eh,0b6h,080h,080h,000h,01fh,005h,09ah,000h,0c0h,000h,03fh	; cc2d  @..............?
	defb 001h,050h,000h,0f0h,000h,0ffh,018h,00ah,080h,040h,040h,020h,003h,000h,000h,000h	; cc3d  .P.......@@ ....
	defb 000h,000h,041h,080h,080h,018h,01ch,000h,000h,000h,000h,000h,022h,000h,040h,006h	; cc4d  ..A.........".@.
	defb 060h,000h,000h,000h,000h,000h,01ch,000h,040h,007h,080h,000h,000h,000h,000h,000h	; cc5d  `.......@.......
	defb 003h,000h,080h,018h,0c0h,000h,000h,000h,000h,000h,001h,001h,000h,010h,040h,000h	; cc6d  ..............@.
	defb 000h,000h,000h,000h,000h,0c2h,000h,030h,020h,000h,000h,000h,000h,000h,000h,03eh	; cc7d  .......0 ......>
	defb 000h,0c8h,010h,000h,000h,000h,000h,000h,000h,061h,080h,084h,008h,000h,000h,000h	; cc8d  .........a......
	defb 000h,000h,020h,080h,063h,006h,010h,000h,000h,000h,000h,000h,03bh,000h,03eh,001h	; cc9d  .. .c.......;.>.
	defb 008h,000h,000h,000h,000h,000h,0c4h,000h,022h,001h,006h,000h,000h,000h,000h,000h	; ccad  ........".......
	defb 000h,000h,0c1h,001h,001h,000h,000h,000h,000h,000h,000h,003h,001h,002h,002h,000h	; ccbd  ................
	defb 000h,000h,000h,000h,000h,001h,001h,006h,004h,000h,000h,000h,000h,000h,001h,001h	; cccd  ................
	defb 0c0h,089h,00ch,000h,000h,000h,000h,000h,0c6h,0c2h,040h,048h,0f2h,000h,000h,000h	; ccdd  ..........@H....
	defb 000h,000h,038h,02ch,020h,030h,011h,000h,000h,000h,000h,000h,000h,010h,040h,020h	; cced  ..8, 0........@ 
	defb 008h,000h,000h,000h,000h,000h,000h,020h,020h,040h,008h,000h,000h,000h,000h,000h	; ccfd  .......  @......
	defb 000h,040h,013h,040h,004h,000h,000h,000h,000h,000h,000h,080h,00ch,0c0h,004h,000h	; cd0d  .@.@............
	defb 000h,000h,000h,000h,000h,080h,010h,030h,002h,000h,000h,000h,000h,000h,000h,040h	; cd1d  .......0.......@
	defb 020h,020h,001h,000h,000h,000h,000h,000h,018h,00ah,0a0h,002h,028h,006h,028h,000h	; cd2d    ..........(.(.
	defb 000h,000h,000h,000h,041h,0e1h,015h,014h,054h,000h,000h,000h,000h,000h,0a3h,0aah	; cd3d  ....A...T.......
	defb 020h,07bh,0bah,000h,000h,000h,000h,000h,017h,054h,004h,0ffh,055h,000h,000h,000h	; cd4d   {.......T..U...
	defb 000h,000h,086h,0aah,000h,0f4h,0aah,000h,000h,000h,000h,000h,01fh,055h,018h,04ah	; cd5d  .............U.J
	defb 054h,000h,000h,000h,000h,000h,01ah,0a8h,07eh,015h,0a8h,000h,000h,000h,000h,000h	; cd6d  T.......~.......
	defb 01dh,014h,0fch,041h,051h,000h,000h,000h,000h,000h,08eh,0a1h,06bh,08ah,0a7h,000h	; cd7d  ...AQ.......k...
	defb 000h,000h,000h,000h,005h,001h,0fdh,051h,017h,000h,000h,000h,000h,000h,0a0h,002h	; cd8d  .......Q........
	defb 06ah,0a8h,03ah,000h,000h,000h,000h,000h,040h,019h,075h,054h,035h,000h,000h,000h	; cd9d  j.:.....@.uT5...
	defb 000h,000h,0a8h,0feh,03eh,0a2h,0beh,000h,000h,000h,000h,000h,051h,074h,017h,054h	; cdad  ....>.......Qt.T
	defb 055h,000h,000h,000h,000h,000h,080h,0eah,08fh,0eah,09ah,000h,000h,000h,000h,000h	; cdbd  U...............
	defb 005h,0f1h,015h,0d4h,01dh,000h,000h,000h,000h,000h,003h,0aah,08eh,0aah,080h,000h	; cdcd  ................
	defb 000h,000h,000h,000h,057h,0f5h,007h,055h,064h,000h,000h,000h,000h,000h,01fh,0aah	; cddd  ....W..Ud.......
	defb 08eh,0a8h,060h,000h,000h,000h,000h,000h,05dh,055h,047h,051h,0d4h,000h,000h,000h	; cded  ..`.....]UGQ....
	defb 000h,000h,0beh,0aah,00bh,0abh,0a8h,000h,000h,000h,000h,000h,07dh,0d0h,09fh,041h	; cdfd  ............}..A
	defb 0f4h,000h,000h,000h,000h,000h,02eh,0a8h,01ah,023h,0aah,000h,000h,000h,000h,000h	; ce0d  .........#......
	defb 01dh,001h,047h,045h,0d5h,000h,000h,000h,000h,000h,030h,004h,000h,000h,05fh,0ffh	; ce1d  ..GE......0..._.
	defb 080h,000h,01fh,0ffh,000h,000h,03fh,0ffh,040h,000h,01fh,0ffh,080h,000h,02fh,0ffh	; ce2d  ......?.@...../.
	defb 080h,000h,01fh,0ffh,000h,000h,01fh,0ffh,080h,000h,01fh,0ffh,040h,000h,00fh,0ffh	; ce3d  ............@...
	defb 080h,000h,017h,0ffh,000h,000h,007h,0ffh,050h,000h,007h,0ffh,0a0h,000h,00bh,0ffh	; ce4d  ........P.......
	defb 040h,000h,007h,0ffh,0a0h,000h,007h,0ffh,040h,000h,001h,0ffh,0c8h,000h,000h,0ffh	; ce5d  @.......@.......
	defb 090h,000h,001h,0ffh,020h,000h,000h,0ffh,0aah,000h,000h,0bfh,04ch,000h,000h,05fh	; ce6d  .... .......L.._
	defb 089h,000h,000h,00fh,046h,040h,000h,01fh,0cbh,080h,000h,03fh,095h,000h,000h,01fh	; ce7d  ....F@.....?....
	defb 08bh,040h,000h,00fh,00dh,080h,000h,01fh,02fh,080h,000h,01fh,007h,000h,000h,00fh	; ce8d  .@....../.......
	defb 02ah,000h,000h,007h,044h,060h,000h,00fh,025h,040h,000h,007h,065h,040h,000h,005h	; ce9d  *...D`..%@..e@..
	defb 025h,028h,000h,003h,051h,034h,000h,001h,039h,098h,000h,001h,01ah,090h,000h,000h	; cead  %(..Q4..9.......
	defb 0b1h,088h,000h,000h,01bh,0d4h,000h,000h,0b1h,088h,000h,000h,0b3h,010h,000h,000h	; cebd  ................
	defb 021h,02ah,000h,000h,023h,01ch,000h,000h,089h,02ah,000h,000h,055h,014h,000h,000h	; cecd  !*..#....*..U...
	defb 08ch,002h,000h,000h,054h,0a2h,000h,000h,043h,010h,000h,000h,008h,002h,000h,0ffh	; cedd  ....T...C.......
	defb 000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; ceed  ..............

; ----------------------------------------------------------------------
; DATOS relleno_cefb: Relleno
;   0xcefb..0xcf19  (30 bytes)
DATA_relleno_cefb:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cefb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; cf0b  ..............

; ======================================================================
; CODIGO 0xcf19..0xd007  (238 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL VOLCADO ===== Pasa la ventana (30 x 14 caracteres) del bufer a la pantalla. Solo lo que ha cambiado: cada caracter lleva un
; atributo que dice que hacer. Menos de 0x80, recien pintado: se vuelca con ese color y queda en 0x81. 0x80, igual pero con el color del fondo.
; 0x81, estaba pintado en la vuelta anterior: se vuelca otra vez (ya sin el dibujo) y queda en 0x82. 0x82, nada
; ----------------------------------------------------------------------
vuelca_ventana:
	ld ix,(0d0a4h)		;cf19   ; los atributos de esta vuelta
	ld iy,(0d098h)		;cf1d   ; la tabla de colores
	ld hl,00000h		;cf21   ; ningun caracter volcado todavia
	ld (0cf65h),hl		;cf24   ; escribe dentro de la instruccion de 0xCF64
	ld hl,(0d0a6h)		;cf27   ; los atributos del fondo
	ld (vuelca_del_fondo+1),hl		;cf2a   ; escribe dentro de la instruccion de 0xCF92
	call vuelca_prepara		;cf2d   ; BC, la direccion en la VRAM; DE, 30
	ld (0cf55h),a		;cf30   ; 240: ocho lineas del bufer
	ld a,e			;cf33   ; las treinta columnas
	ld (vuelca_caracteres+1),a		;cf34   ; escribe dentro de la instruccion de 0xCF77
	ld a,(0d0a0h)		;cf37   ; las filas
	ld hl,(0d09ah)		;cf3a   ; los puntos
	ld (0cf52h),hl		;cf3d   ; escribe dentro de la instruccion de 0xCF51
vuelca_fila:
	push af			;cf40
	push bc			;cf41
	call vuelca_caracteres		;cf42   ; una fila de la ventana
	inc ix		;cf45
	inc ix		;cf47   ; las dos columnas del marco
	ld hl,(vuelca_del_fondo+1)		;cf49
	inc hl			;cf4c
	inc hl			;cf4d
	ld (vuelca_del_fondo+1),hl		;cf4e   ; escribe dentro de la instruccion de 0xCF92
	ld hl,00000h		;cf51
	ld bc,00000h		;cf54
	add hl,bc			;cf57   ; ocho lineas mas abajo
	ld (0cf52h),hl		;cf58   ; escribe dentro de la instruccion de 0xCF51
	pop bc			;cf5b
	inc b			;cf5c   ; 256 mas en la VRAM: la fila de abajo
	pop af			;cf5d
	dec a			;cf5e
	jr nz,vuelca_fila		;cf5f   ; las catorce filas
	ld hl,00064h		;cf61   ; si se han volcado menos de 100 caracteres
	ld bc,00000h		;cf64
	xor a			;cf67
	sbc hl,bc		;cf68   ; los que faltan
	ret c			;cf6a
	ret z			;cf6b   ; han sido cien o mas
vuelca_espera:
	ld b,032h		;cf6c   ; un rato por cada uno, para que todas las vueltas duren parecido
vuelca_espera_1:
	nop			;cf6e
	djnz vuelca_espera_1		;cf6f
	dec hl			;cf71
	ld a,h			;cf72
	or l			;cf73
	jr nz,vuelca_espera		;cf74   ; las veces que haga falta
	ret			;cf76
vuelca_caracteres:
	ld a,000h		;cf77   ; las columnas; lo escribe 0xCF34
vuelca_caracter:
	push af			;cf79
	push hl			;cf7a
	ld a,(ix+000h)		;cf7b   ; su atributo
	cp 081h		;cf7e   ; 0x81: de la vuelta anterior
	jr z,vuelca_repuesto		;cf80
	jr nc,vuelca_salta		;cf82   ; 0x82: nada que hacer
	ld (ix+000h),081h		;cf84   ; desde ahora, de la vuelta anterior
	cp 080h		;cf88   ; 0x80: con el color del fondo
	jr z,vuelca_del_fondo		;cf8a
	jr vuelca_color		;cf8c
vuelca_repuesto:
	ld (ix+000h),082h		;cf8e   ; 0x82; en la pantalla 10 el programa lo cambia por 0x81 y se vuelca siempre
vuelca_del_fondo:
	ld a,(00000h)		;cf92   ; su atributo en el fondo; la direccion la lleva 0xCF4E
vuelca_color:
	ld (0cfceh),a		;cf95   ; el atributo, como desplazamiento en la tabla de colores
	ld a,c			;cf98
	di			;cf99
	out (099h),a		;cf9a
	ld a,b			;cf9c
	or 040h		;cf9d   ; bit 6: escribir
	out (099h),a		;cf9f
	ei			;cfa1
	ld a,(hl)			;cfa2   ; ocho lineas, una cada 30 bytes
	out (098h),a		;cfa3
	add hl,de			;cfa5   ; a la linea de abajo del bufer
	ld a,(hl)			;cfa6
	out (098h),a		;cfa7
	add hl,de			;cfa9
	ld a,(hl)			;cfaa
	out (098h),a		;cfab
	add hl,de			;cfad
	ld a,(hl)			;cfae
	out (098h),a		;cfaf
	add hl,de			;cfb1
	ld a,(hl)			;cfb2
	out (098h),a		;cfb3
	add hl,de			;cfb5
	ld a,(hl)			;cfb6
	out (098h),a		;cfb7
	add hl,de			;cfb9
	ld a,(hl)			;cfba
	out (098h),a		;cfbb
	add hl,de			;cfbd
	ld a,(hl)			;cfbe
	out (098h),a		;cfbf
	ld a,c			;cfc1   ; 0x2000 mas arriba, los colores
	di			;cfc2
	out (099h),a		;cfc3
	ld a,b			;cfc5
	or 060h		;cfc6
	out (099h),a		;cfc8
	ei			;cfca
	push bc			;cfcb
	ld a,(iy+000h)		;cfcc   ; el byte de color del MSX
	ld b,008h		;cfcf
vuelca_color_linea:
	out (098h),a		;cfd1
	djnz vuelca_color_linea		;cfd3   ; las ocho lineas, del mismo color
	pop bc			;cfd5
	ld hl,(0cf65h)		;cfd6   ; cuenta uno
	inc hl			;cfd9
	ld (0cf65h),hl		;cfda   ; escribe dentro de la instruccion de 0xCF64
vuelca_salta:
	ld hl,00008h		;cfdd   ; el caracter siguiente de la VRAM
	add hl,bc			;cfe0   ; ocho bytes mas alla
	ld b,h			;cfe1
	ld c,l			;cfe2
	ld hl,(vuelca_del_fondo+1)		;cfe3
	inc hl			;cfe6
	ld (vuelca_del_fondo+1),hl		;cfe7   ; escribe dentro de la instruccion de 0xCF92
	pop hl			;cfea
	inc hl			;cfeb   ; el caracter siguiente del bufer
	inc ix		;cfec
	pop af			;cfee
	dec a			;cfef
	jr nz,vuelca_caracter		;cff0   ; todas las columnas
	ret			;cff2
vuelca_prepara:
	ld a,(0d09ch)		;cff3   ; la fila
	ld b,a			;cff6
	ld a,(0d09eh)		;cff7   ; la columna
	rlca			;cffa   ; x 8
	rlca			;cffb
	rlca			;cffc
	ld c,a			;cffd
	ld de,(0d0a2h)		;cffe   ; 30
	ld a,e			;d002
	rlca			;d003
	rlca			;d004
	rlca			;d005   ; por ocho: 240
	ret			;d006

; ----------------------------------------------------------------------
; DATOS resto_d007: Un trozo de programa que llama al MSX-DOS (call 5): no es
;   del juego
;   0xd007..0xd034  (45 bytes)
DATA_resto_d007:
	defb 0d5h,0c0h,023h,013h,010h,0f9h,0c9h,021h,000h,000h,022h,02bh,0dah,022h,02dh,0dah	; d007  ..#....!.."+."-.
	defb 0afh,032h,016h,0dah,011h,00ah,0dah,00eh,00fh,0cdh,005h,000h,0b7h,0c0h,02ah,03ch	; d017  .2............*<
	defb 0dah,011h,029h,000h,019h,0ebh,021h,01eh,0dah,001h,004h,000h,0edh	; d027  ..)...!......

; ----------------------------------------------------------------------
; DATOS entradas: La Y y la X con la que se vuelve a empezar en cada pantalla
;   0xd034..0xd062  (46 bytes)
DATA_entradas:
	defb 050h,010h	; d034
	defb 018h,010h	; d036
	defb 018h,00eh	; d038
	defb 050h,000h	; d03a
	defb 050h,018h	; d03c
	defb 050h,016h	; d03e
	defb 050h,01ah	; d040
	defb 050h,01ah	; d042
	defb 050h,012h	; d044
	defb 050h,020h	; d046
	defb 050h,014h	; d048
	defb 050h,014h	; d04a
	defb 050h,010h	; d04c
	defb 050h,012h	; d04e
	defb 050h,012h	; d050
	defb 050h,008h	; d052
	defb 050h,014h	; d054
	defb 050h,020h	; d056
	defb 020h,00ah	; d058
	defb 020h,016h	; d05a
	defb 020h,012h	; d05c
	defb 050h,00ch	; d05e
	defb 050h,000h	; d060

; ----------------------------------------------------------------------
; DATOS resto_d062: Mas restos del MSX-DOS. El byte que cae en 0xD098 es el
;   que hace que el arranque salte a la copia
;   0xd062..0xd09a  (56 bytes)
DATA_resto_d062:
	defb 00ch,02ah,04ah,0dah,042h,04bh,03eh,01ah,0edh,0b1h,020h,001h,02bh,0fdh,02ah,03ch	; d062  .*J.BK>... .+.*<
	defb 0dah,03ah,050h,0dah,0b7h,020h,014h,022h,04ah,0dah,0fdh,075h,025h,0fdh,074h,026h	; d072  .:P.. ."J..u%.t&
	defb 011h,0ffh,0c8h,0edh,052h,0c0h,0cdh,0bfh,0d0h,018h,08ah,0e5h,02ah,03ch,0dah,011h	; d082  ....R.......*<..
	defb 02dh,000h,019h,0ebh,0e1h,0e5h,001h,000h	; d092  -.......
