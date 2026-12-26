; ==========================================================================
; GAME OVER - MSX (Dinamic) - dibujos, tablas y motor de la primera parte (cara A)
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
lafcfh:	equ 0x0afcf

; ----------------------------------------------------------------------
; DATOS dibujosVolador: El enemigo que vuela derecho (clase 0): seis dibujos
;   de 24 x 6, girando
;   0x906a..0x93d6  (876 bytes)
DATA_dibujosVolador:
	defb 018h,006h	; 906a
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 906c
	defb 000h,000h,000h,0ffh,0e0h,07fh	; 9072
	defb 000h,01fh,080h,0ffh,0c0h,01fh	; 9078
	defb 000h,039h,060h,0ffh,080h,00fh	; 907e
	defb 000h,038h,090h,0ffh,080h,007h	; 9084
	defb 000h,01fh,0f0h,0ffh,0c0h,007h	; 908a
	defb 000h,007h,000h,0ffh,0e0h,00fh	; 9090
	defb 000h,00fh,080h,0ffh,0c0h,03fh	; 9096
	defb 000h,03fh,080h,0ffh,080h,03fh	; 909c
	defb 000h,03dh,0c0h,0ffh,080h,01fh	; 90a2
	defb 000h,073h,0c0h,0ffh,000h,01fh	; 90a8
	defb 000h,0cfh,0c0h,0feh,000h,01ch	; 90ae
	defb 000h,0ech,083h,0feh,000h,000h	; 90b4
	defb 000h,073h,0ffh,0ffh,000h,000h	; 90ba
	defb 000h,01fh,018h,0ffh,000h,000h	; 90c0
	defb 000h,0edh,0e0h,0f0h,000h,003h	; 90c6
	defb 00fh,0ffh,0fch,080h,000h,001h	; 90cc
	defb 07fh,0fbh,0e2h,000h,000h,000h	; 90d2
	defb 075h,0ffh,082h,000h,000h,000h	; 90d8
	defb 002h,0beh,01ch,080h,000h,001h	; 90de
	defb 000h,005h,0c0h,0fch,000h,003h	; 90e4
	defb 000h,000h,000h,0ffh,0f8h,03fh	; 90ea
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 90f0
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 90f6
	defb 018h,006h,000h,000h,000h,0ffh	; 90fc
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; 9102
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; 9108
	defb 0c3h,0ffh,000h,03ch,000h,0ffh	; 910e
	defb 080h,0ffh,000h,067h,000h,0ffh	; 9114
	defb 000h,07fh,000h,062h,080h,0ffh	; 911a
	defb 000h,03fh,000h,03fh,080h,0ffh	; 9120
	defb 080h,03fh,000h,01ch,000h,0ffh	; 9126
	defb 0c0h,07fh,000h,03eh,000h,0ffh	; 912c
	defb 080h,0ffh,000h,07eh,000h,0ffh	; 9132
	defb 000h,0ffh,000h,077h,000h,0ffh	; 9138
	defb 000h,07fh,000h,0efh,000h,0feh	; 913e
	defb 000h,07fh,000h,0dfh,000h,0feh	; 9144
	defb 000h,01fh,001h,0deh,060h,0fch	; 914a
	defb 000h,00fh,000h,0e3h,0e0h,0fch	; 9150
	defb 000h,00fh,003h,03eh,000h,0f0h	; 9156
	defb 000h,01fh,00fh,0dbh,0c0h,0e0h	; 915c
	defb 000h,00fh,00fh,0ffh,030h,0e0h	; 9162
	defb 000h,007h,00ah,0fch,070h,0e0h	; 9168
	defb 000h,007h,001h,07fh,0c0h,0f0h	; 916e
	defb 000h,00fh,000h,02ch,000h,0feh	; 9174
	defb 000h,03fh,000h,000h,000h,0ffh	; 917a
	defb 0c3h,0ffh,000h,000h,000h,0ffh	; 9180
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; 9186
	defb 0ffh,0ffh,018h,006h,000h,000h	; 918c
	defb 000h,0ffh,0ffh,0ffh,000h,000h	; 9192
	defb 000h,0ffh,0ffh,0ffh,000h,000h	; 9198
	defb 000h,0ffh,0f3h,0ffh,000h,00ch	; 919e
	defb 000h,0ffh,0e1h,0ffh,000h,016h	; 91a4
	defb 000h,0ffh,0c0h,0ffh,000h,012h	; 91aa
	defb 000h,0ffh,0c0h,0ffh,000h,01eh	; 91b0
	defb 000h,0ffh,0c0h,0ffh,000h,00ch	; 91b6
	defb 000h,0ffh,0e1h,0ffh,000h,01ah	; 91bc
	defb 000h,0ffh,0c0h,0ffh,000h,01eh	; 91c2
	defb 000h,0ffh,0c0h,0ffh,000h,03fh	; 91c8
	defb 000h,0ffh,080h,07fh,000h,03fh	; 91ce
	defb 000h,0ffh,080h,07fh,000h,03eh	; 91d4
	defb 000h,0ffh,080h,0ffh,000h,03bh	; 91da
	defb 000h,0ffh,000h,07fh,000h,0b3h	; 91e0
	defb 000h,0fch,000h,07fh,003h,0dfh	; 91e6
	defb 000h,0f8h,000h,03fh,003h,0ffh	; 91ec
	defb 0c0h,0f8h,000h,01fh,003h,0deh	; 91f2
	defb 0c0h,0f8h,000h,01fh,001h,07ch	; 91f8
	defb 0c0h,0fch,000h,01fh,000h,0bfh	; 91fe
	defb 000h,0feh,000h,03fh,000h,014h	; 9204
	defb 000h,0ffh,000h,0ffh,000h,000h	; 920a
	defb 000h,0ffh,0e3h,0ffh,000h,000h	; 9210
	defb 000h,0ffh,0ffh,0ffh,000h,000h	; 9216
	defb 000h,0ffh,0ffh,0ffh,018h,006h	; 921c
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 9222
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 9228
	defb 000h,000h,000h,0ffh,0cfh,0ffh	; 922e
	defb 000h,030h,000h,0ffh,087h,0ffh	; 9234
	defb 000h,068h,000h,0ffh,003h,0ffh	; 923a
	defb 000h,048h,000h,0ffh,003h,0ffh	; 9240
	defb 000h,078h,000h,0ffh,003h,0ffh	; 9246
	defb 000h,030h,000h,0ffh,087h,0ffh	; 924c
	defb 000h,058h,000h,0ffh,003h,0ffh	; 9252
	defb 000h,078h,000h,0ffh,003h,0ffh	; 9258
	defb 000h,0fch,000h,0feh,001h,0ffh	; 925e
	defb 000h,0fch,000h,0feh,001h,0ffh	; 9264
	defb 000h,07ch,000h,0ffh,001h,0ffh	; 926a
	defb 000h,0dch,000h,0feh,000h,0ffh	; 9270
	defb 000h,0cdh,000h,0feh,000h,03fh	; 9276
	defb 000h,0fbh,0c0h,0fch,000h,01fh	; 927c
	defb 003h,0ffh,0c0h,0f8h,000h,01fh	; 9282
	defb 003h,07bh,0c0h,0f8h,000h,01fh	; 9288
	defb 003h,03eh,080h,0f8h,000h,03fh	; 928e
	defb 000h,0fdh,000h,0fch,000h,07fh	; 9294
	defb 000h,028h,000h,0ffh,000h,0ffh	; 929a
	defb 000h,000h,000h,0ffh,0c7h,0ffh	; 92a0
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 92a6
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 92ac
	defb 018h,006h,000h,000h,000h,0ffh	; 92b2
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; 92b8
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; 92be
	defb 0c3h,0ffh,000h,03ch,000h,0ffh	; 92c4
	defb 001h,0ffh,000h,0e6h,000h,0feh	; 92ca
	defb 000h,0ffh,001h,046h,000h,0fch	; 92d0
	defb 000h,0ffh,001h,0fch,000h,0fch	; 92d6
	defb 001h,0ffh,000h,038h,000h,0feh	; 92dc
	defb 003h,0ffh,000h,07ch,000h,0ffh	; 92e2
	defb 001h,0ffh,000h,07eh,000h,0ffh	; 92e8
	defb 000h,0ffh,000h,0eeh,000h,0feh	; 92ee
	defb 000h,0ffh,000h,0f7h,000h,0feh	; 92f4
	defb 000h,07fh,000h,0fbh,000h,0f8h	; 92fa
	defb 000h,07fh,006h,07bh,080h,0f0h	; 9300
	defb 000h,03fh,007h,0c7h,000h,0f0h	; 9306
	defb 000h,03fh,000h,07ch,0c0h,0f8h	; 930c
	defb 000h,00fh,003h,0dbh,0f0h,0f0h	; 9312
	defb 000h,007h,00ch,0ffh,0f0h,0e0h	; 9318
	defb 000h,007h,00eh,03fh,050h,0e0h	; 931e
	defb 000h,007h,003h,0feh,080h,0f0h	; 9324
	defb 000h,00fh,000h,034h,000h,0fch	; 932a
	defb 000h,07fh,000h,000h,000h,0ffh	; 9330
	defb 0c3h,0ffh,000h,000h,000h,0ffh	; 9336
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; 933c
	defb 0ffh,0ffh,018h,006h,000h,000h	; 9342
	defb 000h,0ffh,0ffh,0ffh,000h,000h	; 9348
	defb 000h,0feh,007h,0ffh,001h,0f8h	; 934e
	defb 000h,0f8h,003h,0ffh,006h,09ch	; 9354
	defb 000h,0f0h,001h,0ffh,009h,01ch	; 935a
	defb 000h,0e0h,001h,0ffh,00fh,0f8h	; 9360
	defb 000h,0e0h,003h,0ffh,000h,0e0h	; 9366
	defb 000h,0f0h,007h,0ffh,001h,0f0h	; 936c
	defb 000h,0fch,003h,0ffh,001h,0fch	; 9372
	defb 000h,0fch,001h,0ffh,003h,0bch	; 9378
	defb 000h,0f8h,001h,0ffh,003h,0ceh	; 937e
	defb 000h,0f8h,000h,0ffh,003h,0f3h	; 9384
	defb 000h,038h,000h,07fh,0c1h,037h	; 938a
	defb 000h,000h,000h,07fh,0ffh,0ceh	; 9390
	defb 000h,000h,000h,0ffh,018h,0f8h	; 9396
	defb 000h,000h,000h,0ffh,007h,0b7h	; 939c
	defb 000h,0c0h,000h,00fh,03fh,0ffh	; 93a2
	defb 0f0h,080h,000h,001h,047h,0dfh	; 93a8
	defb 0feh,000h,000h,000h,041h,0ffh	; 93ae
	defb 0aeh,000h,000h,000h,038h,07dh	; 93b4
	defb 040h,080h,000h,001h,003h,0a0h	; 93ba
	defb 000h,0c0h,000h,03fh,000h,000h	; 93c0
	defb 000h,0fch,01fh,0ffh,000h,000h	; 93c6
	defb 000h,0ffh,0ffh,0ffh,000h,000h	; 93cc
	defb 000h,0ffh,0ffh,0ffh	; 93d2

; ----------------------------------------------------------------------
; DATOS dibujosAleton: El que vuela con alas (clase 1): ocho de 16 x 8
;   0x93d6..0x97e6  (1040 bytes)
DATA_dibujosAleton:
	defb 010h,008h	; 93d6
	defb 0ffh,0c0h,000h,000h,000h,00fh,0ffh,0ffh	; 93d8  ........
	defb 05fh,0f0h,000h,000h,000h,003h,0ffh,0ffh	; 93e0  _.......
	defb 02ah,0bch,000h,000h,080h,001h,0c0h,0ffh	; 93e8  *.......
	defb 000h,00ch,03fh,000h,080h,000h,000h,00fh	; 93f0  ..?.....
	defb 02fh,0f3h,0e0h,0f0h,080h,000h,000h,003h	; 93f8  /.......
	defb 015h,05fh,0c8h,00ch,0c0h,000h,000h,001h	; 9400  ._......
	defb 000h,000h,0f5h,002h,0e0h,000h,000h,000h	; 9408  ........
	defb 00fh,0ffh,0ffh,0a9h,0e0h,000h,000h,000h	; 9410  ........
	defb 00bh,0fch,030h,0ffh,0e0h,000h,000h,000h	; 9418  ..0.....
	defb 01fh,0f0h,0fch,000h,0c0h,000h,003h,000h	; 9420  ........
	defb 02fh,08ch,000h,000h,080h,000h,001h,0ffh	; 9428  /.......
	defb 015h,00fh,040h,000h,0c0h,060h,01fh,0ffh	; 9430  ..@..`..
	defb 000h,000h,000h,000h,0c0h,0f0h,0bfh,0ffh	; 9438  ........
	defb 03fh,000h,000h,000h,080h,003h,0ffh,0ffh	; 9440  ?.......
	defb 03fh,0fch,000h,000h,080h,000h,06fh,0ffh	; 9448  ?.....o.
	defb 00ch,0f1h,0d0h,000h,0c0h,000h,007h,0ffh	; 9450  ........
	defb 010h,008h,02fh,0cfh,0f0h,000h,080h,000h	; 9458  ../.....
	defb 002h,0ffh,017h,0f7h,08dh,000h,0c0h,000h	; 9460  ........
	defb 000h,07fh,00ah,0b7h,000h,000h,0e0h,000h	; 9468  ........
	defb 002h,0ffh,000h,00dh,030h,000h,0f0h,000h	; 9470  ....0...
	defb 000h,0ffh,00ah,0fbh,0efh,000h,0e0h,000h	; 9478  ........
	defb 000h,00fh,000h,00fh,0c0h,0f0h,0f0h,000h	; 9480  ........
	defb 000h,007h,002h,0bfh,0d0h,008h,0f8h,000h	; 9488  ........
	defb 000h,003h,001h,0f0h,0eah,02ch,0f8h,000h	; 9490  .....,..
	defb 000h,001h,002h,0fch,03fh,05ch,0f8h,001h	; 9498  ....?\..
	defb 000h,001h,007h,0f0h,000h,0f8h,0f0h,003h	; 94a0  ........
	defb 0c0h,003h,00bh,0f0h,000h,000h,0e0h,007h	; 94a8  ........
	defb 0ffh,007h,001h,0c0h,000h,000h,0f0h,00fh	; 94b0  ........
	defb 0ffh,0ffh,00ch,030h,000h,000h,0e0h,007h	; 94b8  ...0....
	defb 0ffh,0ffh,003h,0c0h,000h,000h,0f0h,000h	; 94c0  ........
	defb 0ffh,0ffh,003h,0ffh,000h,000h,0f8h,000h	; 94c8  ........
	defb 02fh,0ffh,000h,0f0h,050h,000h,0fch,000h	; 94d0  /...P...
	defb 007h,0ffh,010h,008h,000h,002h,0c0h,000h	; 94d8  ........
	defb 0ffh,0f8h,01fh,0ffh,000h,007h,0c0h,000h	; 94e0  ........
	defb 0ffh,0f0h,00fh,0ffh,000h,00bh,0f0h,000h	; 94e8  ........
	defb 0fch,0e0h,001h,0ffh,003h,01fh,00eh,000h	; 94f0  ........
	defb 0f8h,000h,000h,07fh,000h,0cbh,0c1h,080h	; 94f8  ........
	defb 0fch,000h,010h,03fh,000h,033h,000h,000h	; 9500  ...?.3..
	defb 0ffh,000h,01eh,07fh,000h,00ch,0e0h,000h	; 9508  ........
	defb 0ffh,080h,007h,0ffh,000h,053h,098h,000h	; 9510  .....S..
	defb 0ffh,000h,001h,0ffh,000h,0bfh,046h,000h	; 9518  ......F.
	defb 0feh,000h,000h,0ffh,000h,07dh,0a1h,000h	; 9520  .....}..
	defb 0fdh,000h,000h,07fh,002h,0f8h,0d4h,080h	; 9528  ........
	defb 0f8h,000h,000h,03fh,001h,0e0h,03ah,080h	; 9530  ...?..:.
	defb 0fch,003h,000h,03fh,000h,000h,00fh,000h	; 9538  ...?....
	defb 0fch,007h,0c0h,07fh,003h,0c0h,000h,000h	; 9540  ........
	defb 0f8h,003h,0f0h,0ffh,000h,0f0h,000h,000h	; 9548  ........
	defb 0fch,001h,0ffh,0ffh,000h,004h,000h,000h	; 9550  ........
	defb 0ffh,000h,0ffh,0ffh,010h,008h,000h,018h	; 9558  ........
	defb 000h,000h,0ffh,0c3h,0ffh,0ffh,000h,008h	; 9560  ........
	defb 000h,000h,0ffh,0e3h,0ffh,0ffh,000h,008h	; 9568  ........
	defb 000h,000h,0ffh,0e3h,0fch,0ffh,000h,00ch	; 9570  ........
	defb 003h,000h,0ffh,0e1h,0d0h,03fh,000h,00ch	; 9578  .....?..
	defb 02fh,0c0h,0ffh,0e1h,080h,00fh,000h,006h	; 9580  /.......
	defb 07ch,030h,0ffh,0c0h,000h,007h,000h,03fh	; 9588  |0.....?
	defb 0b0h,020h,0ffh,080h,003h,08bh,000h,05fh	; 9590  . ....._
	defb 0c0h,004h,0fdh,000h,00fh,081h,002h,0fch	; 9598  ........
	defb 0c0h,000h,0c0h,000h,01fh,0d3h,03fh,008h	; 95a0  ......?.
	defb 040h,000h,080h,000h,01fh,0ffh,010h,00dh	; 95a8  @.......
	defb 020h,000h,0c0h,0e0h,00fh,0ffh,030h,002h	; 95b0   .....0.
	defb 090h,000h,087h,0f0h,007h,0ffh,020h,003h	; 95b8  ...... .
	defb 030h,000h,08fh,0f8h,007h,0ffh,020h,000h	; 95c0  0..... .
	defb 0c0h,000h,00fh,0fch,00fh,0ffh,0c0h,000h	; 95c8  ........
	defb 000h,000h,01fh,0ffh,03fh,0ffh,040h,000h	; 95d0  ....?.@.
	defb 000h,000h,01fh,0ffh,0ffh,0ffh,010h,008h	; 95d8  ........
	defb 000h,000h,018h,000h,0ffh,0ffh,0c3h,0ffh	; 95e0  ........
	defb 000h,000h,010h,000h,0ffh,0ffh,0c7h,0ffh	; 95e8  ........
	defb 000h,000h,010h,000h,0ffh,03fh,0c7h,0ffh	; 95f0  .....?..
	defb 000h,0c0h,030h,000h,0fch,00bh,087h,0ffh	; 95f8  ..0.....
	defb 003h,0f4h,030h,000h,0f0h,001h,087h,0ffh	; 9600  ..0.....
	defb 00ch,03eh,060h,000h,0e0h,000h,003h,0ffh	; 9608  .>`.....
	defb 004h,00dh,0fch,000h,0d1h,0c0h,001h,0ffh	; 9610  ........
	defb 020h,003h,0fah,000h,081h,0f0h,000h,0bfh	; 9618   .......
	defb 000h,003h,03fh,040h,0cbh,0f8h,000h,003h	; 9620  ..?@....
	defb 000h,002h,010h,0fch,0ffh,0f8h,000h,001h	; 9628  ........
	defb 000h,004h,0b0h,008h,0ffh,0f0h,007h,003h	; 9630  ........
	defb 000h,009h,040h,00ch,0ffh,0e0h,00fh,0e1h	; 9638  ..@.....
	defb 000h,00ch,0c0h,004h,0ffh,0e0h,01fh,0f1h	; 9640  ........
	defb 000h,003h,000h,004h,0ffh,0f0h,03fh,0f0h	; 9648  ......?.
	defb 000h,000h,000h,003h,0ffh,0fch,0ffh,0f8h	; 9650  ........
	defb 000h,000h,000h,002h,0ffh,0ffh,0ffh,0f8h	; 9658  ........
	defb 010h,008h,000h,003h,040h,000h,0ffh,0f8h	; 9660  ....@...
	defb 01fh,0ffh,000h,003h,0e0h,000h,0ffh,0f0h	; 9668  ........
	defb 00fh,0ffh,000h,00fh,0d0h,000h,0ffh,080h	; 9670  ........
	defb 007h,03fh,000h,070h,0f8h,0c0h,0feh,000h	; 9678  .?.p....
	defb 000h,01fh,001h,083h,0d3h,000h,0fch,008h	; 9680  ........
	defb 000h,03fh,000h,000h,0cch,000h,0feh,078h	; 9688  .?.....x
	defb 000h,0ffh,000h,007h,030h,000h,0ffh,0e0h	; 9690  ....0...
	defb 001h,0ffh,000h,019h,0cah,000h,0ffh,080h	; 9698  ........
	defb 000h,0ffh,000h,062h,0fdh,000h,0ffh,000h	; 96a0  ...b....
	defb 000h,07fh,000h,085h,0beh,000h,0feh,000h	; 96a8  ........
	defb 000h,0bfh,001h,02bh,01fh,040h,0fch,000h	; 96b0  ...+.@..
	defb 000h,01fh,001h,05ch,007h,080h,0fch,000h	; 96b8  ...\....
	defb 0c0h,03fh,000h,0f0h,000h,000h,0feh,003h	; 96c0  .?......
	defb 0e0h,03fh,000h,000h,003h,0c0h,0ffh,00fh	; 96c8  .?......
	defb 0c0h,01fh,000h,000h,00fh,000h,0ffh,0ffh	; 96d0  ........
	defb 080h,03fh,000h,000h,020h,000h,0ffh,0ffh	; 96d8  .?.. ...
	defb 000h,0ffh,010h,008h,000h,00fh,0f3h,0f4h	; 96e0  ........
	defb 0ffh,040h,000h,001h,000h,0b1h,0efh,0e8h	; 96e8  .@......
	defb 0feh,000h,000h,003h,000h,000h,0edh,050h	; 96f0  .......P
	defb 0ffh,040h,000h,007h,000h,00ch,0b0h,000h	; 96f8  .@......
	defb 0ffh,000h,000h,00fh,000h,0f7h,0dfh,050h	; 9700  .......P
	defb 0f0h,000h,000h,007h,00fh,003h,0f0h,000h	; 9708  ........
	defb 0e0h,000h,000h,00fh,010h,00bh,0fdh,040h	; 9710  .......@
	defb 0c0h,000h,000h,01fh,034h,057h,00fh,080h	; 9718  ....4W..
	defb 080h,000h,000h,01fh,03ah,0fch,03fh,040h	; 9720  ....:.?@
	defb 080h,000h,080h,01fh,01fh,000h,00fh,0e0h	; 9728  ........
	defb 0c0h,003h,0c0h,00fh,000h,000h,00fh,0d0h	; 9730  ........
	defb 0e0h,0ffh,0e0h,007h,000h,000h,003h,080h	; 9738  ........
	defb 0ffh,0ffh,0f0h,00fh,000h,000h,00ch,030h	; 9740  .......0
	defb 0ffh,0ffh,0e0h,007h,000h,000h,003h,0c0h	; 9748  ........
	defb 0ffh,0ffh,000h,00fh,000h,000h,0ffh,0c0h	; 9750  ........
	defb 0ffh,0f4h,000h,01fh,000h,00ah,00fh,000h	; 9758  ........
	defb 0ffh,0e0h,000h,03fh,010h,008h,000h,000h	; 9760  ...?....
	defb 003h,0ffh,0ffh,0ffh,0f0h,000h,000h,000h	; 9768  ........
	defb 00fh,0fah,0ffh,0ffh,0c0h,000h,000h,000h	; 9770  ........
	defb 03dh,054h,0ffh,003h,080h,001h,000h,0fch	; 9778  =T......
	defb 030h,000h,0f0h,000h,000h,001h,00fh,007h	; 9780  0.......
	defb 0cfh,0f4h,0c0h,000h,000h,001h,030h,013h	; 9788  ......0.
	defb 0fah,0a8h,080h,000h,000h,003h,040h,0afh	; 9790  ......@.
	defb 000h,000h,000h,000h,000h,007h,095h,0ffh	; 9798  ........
	defb 0ffh,0f0h,000h,000h,000h,007h,0ffh,00ch	; 97a0  ........
	defb 03fh,0d0h,000h,000h,000h,007h,000h,03fh	; 97a8  ?......?
	defb 00fh,0f8h,000h,0c0h,000h,003h,000h,000h	; 97b0  ........
	defb 031h,0f4h,0ffh,080h,000h,001h,000h,002h	; 97b8  1.......
	defb 0f0h,0a8h,0ffh,0f8h,006h,003h,000h,000h	; 97c0  ........
	defb 000h,000h,0ffh,0fdh,00fh,003h,000h,000h	; 97c8  ........
	defb 000h,0fch,0ffh,0ffh,0c0h,001h,000h,000h	; 97d0  ........
	defb 03fh,0fch,0ffh,0f6h,000h,001h,000h,00bh	; 97d8  ?.......
	defb 08fh,030h,0ffh,0e0h,000h,003h	; 97e0

; ----------------------------------------------------------------------
; DATOS dibujosMono: El que anda, un mono (clase 2): dos pasos por lado, 24 x
;   6
;   0x97e6..0x9a2e  (584 bytes)
DATA_dibujosMono:
	defb 018h,006h	; 97e6
	defb 000h,015h,080h,0ffh,040h,02fh	; 97e8
	defb 000h,02fh,0c0h,0feh,080h,01fh	; 97ee
	defb 000h,03fh,0c0h,0f4h,000h,01fh	; 97f4
	defb 001h,0b9h,080h,0e8h,000h,00fh	; 97fa
	defb 007h,0ffh,0c0h,0d0h,000h,01fh	; 9800
	defb 00bh,0efh,0c0h,0a0h,000h,01fh	; 9806
	defb 007h,0f0h,020h,0c0h,000h,00fh	; 980c
	defb 00fh,07fh,020h,0a0h,000h,007h	; 9812
	defb 017h,03ch,060h,0c0h,000h,00fh	; 9818
	defb 01fh,09fh,0c0h,0c0h,000h,01fh	; 981e
	defb 00fh,0bbh,0e0h,0c0h,000h,007h	; 9824
	defb 00fh,05fh,0e0h,0a0h,000h,00fh	; 982a
	defb 01fh,03fh,0f0h,0c0h,000h,007h	; 9830
	defb 01eh,05fh,030h,0c0h,000h,003h	; 9836
	defb 00fh,06fh,0b0h,0e0h,000h,007h	; 983c
	defb 00bh,01fh,0e0h,0e0h,000h,00fh	; 9842
	defb 007h,0a3h,0c0h,0f0h,000h,017h	; 9848
	defb 003h,0cch,020h,0e8h,000h,00fh	; 984e
	defb 001h,0f7h,040h,0f4h,000h,00fh	; 9854
	defb 001h,0f7h,040h,0f8h,000h,01fh	; 985a
	defb 000h,0eah,080h,0f0h,000h,03fh	; 9860
	defb 007h,005h,000h,0e0h,000h,02fh	; 9866
	defb 007h,0d3h,0d0h,0f0h,000h,005h	; 986c
	defb 003h,0fch,0f8h,0e8h,000h,003h	; 9872
	defb 018h,006h,000h,00ah,0c0h,0ffh	; 9878
	defb 000h,01fh,000h,0d7h,0e0h,0f4h	; 987e
	defb 000h,00fh,003h,0dfh,0e0h,0e8h	; 9884
	defb 000h,00fh,007h,0fch,0c0h,0d0h	; 988a
	defb 000h,017h,00bh,0ffh,0e0h,0e0h	; 9890
	defb 000h,00fh,017h,0f7h,0e0h,0c0h	; 9896
	defb 000h,007h,01fh,0b8h,010h,080h	; 989c
	defb 000h,003h,03fh,0bfh,090h,000h	; 98a2
	defb 000h,007h,02fh,07eh,030h,080h	; 98a8
	defb 000h,003h,05fh,07fh,0e0h,000h	; 98ae
	defb 000h,007h,036h,037h,0e0h,000h	; 98b4
	defb 000h,00ah,078h,0ffh,0f0h,000h	; 98ba
	defb 000h,001h,0bah,0ffh,0f6h,000h	; 98c0
	defb 000h,000h,071h,0ffh,0ffh,000h	; 98c6
	defb 000h,000h,032h,0feh,075h,000h	; 98cc
	defb 000h,000h,079h,03fh,07ah,000h	; 98d2
	defb 000h,000h,03ah,0c3h,0c0h,080h	; 98d8
	defb 000h,005h,01dh,06ch,020h,000h	; 98de
	defb 000h,00ah,03eh,0eeh,0c0h,080h	; 98e4
	defb 000h,01fh,03eh,0b6h,080h,000h	; 98ea
	defb 000h,02fh,01ch,055h,000h,080h	; 98f0
	defb 000h,05fh,001h,0a4h,000h,0c0h	; 98f6
	defb 000h,03fh,001h,0fah,0c0h,0e8h	; 98fc
	defb 000h,01fh,000h,0ffh,060h,0fch	; 9902
	defb 000h,00fh,018h,006h,003h,050h	; 9908
	defb 000h,0f8h,000h,0ffh,007h,0ebh	; 990e
	defb 000h,0f0h,000h,02fh,007h,0fbh	; 9914
	defb 0c0h,0f0h,000h,017h,003h,03fh	; 991a
	defb 0e0h,0e8h,000h,00bh,007h,0ffh	; 9920
	defb 0d0h,0f0h,000h,007h,007h,0efh	; 9926
	defb 0e8h,0e0h,000h,003h,008h,01dh	; 992c
	defb 0f8h,0c0h,000h,001h,009h,0fdh	; 9932
	defb 0fch,0e0h,000h,000h,00ch,07eh	; 9938
	defb 0f4h,0c0h,000h,001h,007h,0feh	; 993e
	defb 0fah,0e0h,000h,000h,007h,0ech	; 9944
	defb 06ch,050h,000h,000h,00fh,0ffh	; 994a
	defb 01eh,080h,000h,000h,06fh,0ffh	; 9950
	defb 05dh,000h,000h,000h,0ffh,0ffh	; 9956
	defb 08eh,000h,000h,000h,0aeh,07fh	; 995c
	defb 04ch,000h,000h,000h,05eh,0fch	; 9962
	defb 09eh,000h,000h,000h,003h,0c3h	; 9968
	defb 05ch,0a0h,000h,001h,004h,036h	; 996e
	defb 0b8h,050h,000h,000h,003h,077h	; 9974
	defb 07ch,0f8h,000h,001h,001h,06dh	; 997a
	defb 07ch,0f4h,000h,000h,000h,0aah	; 9980
	defb 038h,0fah,000h,001h,000h,025h	; 9986
	defb 080h,0fch,000h,003h,003h,05fh	; 998c
	defb 080h,0f8h,000h,017h,006h,0ffh	; 9992
	defb 000h,0f0h,000h,03fh,018h,006h	; 9998
	defb 001h,0a8h,000h,0f4h,002h,0ffh	; 999e
	defb 003h,0f4h,000h,0f8h,001h,07fh	; 99a4
	defb 003h,0fch,000h,0f8h,000h,02fh	; 99aa
	defb 001h,09dh,080h,0f0h,000h,017h	; 99b0
	defb 003h,0ffh,0e0h,0f8h,000h,00bh	; 99b6
	defb 003h,0f7h,0d0h,0f8h,000h,005h	; 99bc
	defb 004h,00fh,0e0h,0f0h,000h,003h	; 99c2
	defb 004h,0feh,0f0h,0e0h,000h,005h	; 99c8
	defb 006h,03ch,0e8h,0f0h,000h,003h	; 99ce
	defb 003h,0f9h,0f8h,0f8h,000h,003h	; 99d4
	defb 007h,0ddh,0f0h,0e0h,000h,003h	; 99da
	defb 007h,0fah,0f0h,0f0h,000h,005h	; 99e0
	defb 00fh,0fch,0f8h,0e0h,000h,003h	; 99e6
	defb 00ch,0fah,078h,0c0h,000h,003h	; 99ec
	defb 00dh,0f6h,0f0h,0e0h,000h,007h	; 99f2
	defb 007h,0f8h,0d0h,0f0h,000h,007h	; 99f8
	defb 003h,0c5h,0e0h,0e8h,000h,00fh	; 99fe
	defb 004h,033h,0c0h,0f0h,000h,017h	; 9a04
	defb 002h,0efh,080h,0f0h,000h,02fh	; 9a0a
	defb 002h,0efh,080h,0f8h,000h,01fh	; 9a10
	defb 001h,057h,000h,0fch,000h,00fh	; 9a16
	defb 000h,0a0h,0e0h,0f4h,000h,007h	; 9a1c
	defb 00bh,0cbh,0e0h,0a0h,000h,00fh	; 9a22
	defb 01fh,03fh,0c0h,0c0h,000h,017h	; 9a28

; ----------------------------------------------------------------------
; DATOS dibujosMonoSale: El mismo, saliendo del suelo
;   0x9a2e..0x9b52  (292 bytes)
DATA_dibujosMonoSale:
	defb 018h,006h	; 9a2e
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 9a30
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 9a36
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 9a3c
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 9a42
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 9a48
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 9a4e
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 9a54
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 9a5a
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 9a60
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 9a66
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 9a6c
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 9a72
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 9a78
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 9a7e
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 9a84
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 9a8a
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 9a90
	defb 000h,000h,000h,0ffh,0ffh,0ffh	; 9a96
	defb 000h,000h,000h,0ffh,0d7h,07fh	; 9a9c
	defb 000h,000h,000h,0feh,088h,0beh	; 9aa2
	defb 000h,026h,000h,0f5h,000h,055h	; 9aa8
	defb 000h,0fdh,080h,0a0h,000h,001h	; 9aae
	defb 00fh,07eh,0eah,040h,000h,000h	; 9ab4
	defb 0bah,0cfh,0ffh,000h,000h,000h	; 9aba
	defb 018h,006h,000h,000h,000h,0ffh	; 9ac0
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; 9ac6
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; 9acc
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; 9ad2
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; 9ad8
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; 9ade
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; 9ae4
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; 9aea
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; 9af0
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; 9af6
	defb 0ffh,0ffh,000h,000h,000h,0ffh	; 9afc
	defb 0bfh,0ffh,000h,000h,000h,0ffh	; 9b02
	defb 057h,07fh,000h,000h,000h,0fah	; 9b08
	defb 002h,0afh,000h,0e8h,000h,0f4h	; 9b0e
	defb 000h,017h,003h,0fch,0c0h,0e8h	; 9b14
	defb 000h,00bh,002h,0cfh,0f0h,0f0h	; 9b1a
	defb 000h,005h,00fh,0ffh,030h,0e0h	; 9b20
	defb 000h,003h,00fh,0ffh,0e8h,0e0h	; 9b26
	defb 000h,001h,007h,0feh,0fch,0e0h	; 9b2c
	defb 000h,000h,003h,0fbh,0f0h,0d0h	; 9b32
	defb 000h,001h,00ch,0deh,0f8h,0e0h	; 9b38
	defb 000h,002h,00fh,0fdh,074h,0c0h	; 9b3e
	defb 000h,001h,03bh,0feh,0f8h,000h	; 9b44
	defb 000h,000h,0d4h,0f5h,01fh,000h	; 9b4a
	defb 000h,000h	; 9b50

; ----------------------------------------------------------------------
; DATOS dibujosCabezaBestia: La cabeza y el lomo de la bestia, con la boca
;   abierta y cerrada: 24 x 12
;   0x9b52..0x9d96  (580 bytes)
DATA_dibujosCabezaBestia:
	defb 018h,00ch	; 9b52
	defb 000h,000h,004h,000h,000h,000h,0ffh,01ch,060h,0ffh,0ffh,0ffh	; 9b54  ........`...
	defb 000h,040h,002h,000h,000h,000h,0feh,008h,020h,017h,0ffh,0ffh	; 9b60  .@...... ...
	defb 000h,083h,082h,000h,000h,000h,0fch,010h,000h,002h,0ffh,0ffh	; 9b6c  ............
	defb 000h,085h,0d2h,0e0h,000h,000h,0fch,000h,000h,000h,05fh,0ffh	; 9b78  .........._.
	defb 001h,08fh,0f6h,0fch,000h,000h,0f8h,000h,000h,000h,02fh,0ffh	; 9b84  ........../.
	defb 001h,0cbh,076h,0ffh,000h,000h,0f8h,000h,000h,000h,017h,0ffh	; 9b90  ..v.........
	defb 000h,0deh,06dh,0ffh,080h,000h,0fch,000h,000h,000h,00bh,0ffh	; 9b9c  ..m.........
	defb 000h,0f5h,0fdh,0ffh,0e0h,000h,0fch,000h,000h,000h,007h,0ffh	; 9ba8  ............
	defb 000h,0ffh,0bdh,0ffh,0f0h,000h,0fch,000h,000h,000h,003h,0ffh	; 9bb4  ............
	defb 000h,04ch,07bh,0ffh,078h,000h,0fah,000h,000h,000h,001h,07fh	; 9bc0  .L{.x.......
	defb 000h,04ch,0fbh,07fh,0bch,000h,0f4h,000h,000h,000h,000h,0bfh	; 9bcc  .L..........
	defb 001h,07fh,0e7h,0bfh,03eh,000h,0f8h,000h,000h,000h,000h,05fh	; 9bd8  ....>......_
	defb 002h,0adh,0ffh,0ffh,09eh,000h,0f0h,000h,000h,000h,000h,03fh	; 9be4  ...........?
	defb 005h,0bfh,0ffh,0ffh,0dfh,000h,0e0h,000h,000h,000h,000h,01fh	; 9bf0  ............
	defb 007h,0b2h,0ffh,0ffh,09eh,080h,0c0h,000h,000h,000h,000h,00fh	; 9bfc  ............
	defb 00dh,059h,0afh,0ffh,0cfh,000h,0c0h,000h,000h,000h,000h,01fh	; 9c08  .Y..........
	defb 00bh,010h,08fh,0ffh,0ebh,080h,0c0h,000h,000h,000h,000h,00fh	; 9c14  ............
	defb 00fh,010h,00bh,0ffh,0c7h,0c0h,080h,000h,000h,000h,000h,007h	; 9c20  ............
	defb 00bh,040h,023h,067h,0afh,080h,0c0h,000h,000h,000h,000h,00fh	; 9c2c  .@#g........
	defb 00fh,059h,0dbh,0ebh,0cfh,0c0h,080h,000h,000h,000h,000h,007h	; 9c38  .Y..........
	defb 007h,075h,0f6h,0f7h,0e7h,0a0h,0c0h,000h,000h,000h,000h,007h	; 9c44  .u..........
	defb 005h,0bbh,0feh,0f3h,0f7h,0c0h,0e0h,000h,000h,000h,000h,00bh	; 9c50  ............
	defb 003h,0bfh,0ddh,0f5h,0fbh,0a0h,0d0h,000h,000h,000h,000h,007h	; 9c5c  ............
	defb 003h,0edh,0ebh,0fah,0fdh,0d0h,0e0h,000h,000h,000h,000h,003h	; 9c68  ............
	defb 018h,00ch,000h,000h,008h,000h,000h,000h,0fch,079h,0c1h,0afh	; 9c74  .........y..
	defb 0ffh,0ffh,001h,000h,004h,000h,000h,000h,0f8h,030h,0a0h,017h	; 9c80  .........0..
	defb 0ffh,0ffh,002h,006h,004h,000h,000h,000h,0f0h,060h,000h,003h	; 9c8c  .........`..
	defb 0ffh,0ffh,002h,00bh,055h,0e0h,000h,000h,0f0h,040h,000h,000h	; 9c98  ....U....@..
	defb 0bfh,0ffh,003h,00fh,0f5h,0fch,000h,000h,0f0h,000h,000h,000h	; 9ca4  ............
	defb 07fh,0ffh,003h,017h,0edh,0ffh,000h,000h,0e0h,000h,000h,000h	; 9cb0  ............
	defb 01fh,0ffh,001h,09fh,07dh,0ffh,080h,000h,0f0h,000h,000h,000h	; 9cbc  ....}.......
	defb 00fh,0ffh,001h,0aeh,07bh,0ffh,0e0h,000h,0f8h,000h,000h,000h	; 9cc8  ....{.......
	defb 005h,0ffh,001h,0f5h,0fbh,0ffh,0f0h,000h,0f0h,000h,000h,000h	; 9cd4  ............
	defb 002h,0ffh,000h,0bfh,0bbh,0ffh,078h,000h,0f8h,000h,000h,000h	; 9ce0  ......x.....
	defb 001h,07fh,000h,0cch,07bh,07fh,0bch,000h,0f4h,000h,000h,000h	; 9cec  ....{.......
	defb 000h,0bfh,001h,04ch,0e7h,0bfh,03eh,000h,0e8h,000h,000h,000h	; 9cf8  ...L..>.....
	defb 000h,05fh,002h,0bfh,0ffh,0ffh,09eh,000h,0f0h,000h,000h,000h	; 9d04  ._..........
	defb 000h,03fh,005h,0bfh,0ffh,0ffh,0dfh,000h,0e0h,000h,000h,000h	; 9d10  .?..........
	defb 000h,01fh,007h,0adh,0ffh,0ffh,09eh,080h,0c0h,000h,000h,000h	; 9d1c  ............
	defb 000h,00fh,00dh,07fh,0efh,0ffh,0cfh,000h,080h,000h,000h,000h	; 9d28  ............
	defb 000h,02fh,00bh,031h,0cfh,0ffh,0ebh,080h,040h,000h,000h,000h	; 9d34  ./.1....@...
	defb 000h,00fh,00fh,044h,02fh,07fh,0c7h,0c0h,080h,000h,000h,000h	; 9d40  ...D/.......
	defb 000h,007h,00bh,0abh,0eeh,0e7h,0afh,080h,0c0h,000h,000h,000h	; 9d4c  ............
	defb 000h,00fh,00fh,07dh,0deh,0ebh,0cfh,0c0h,0c0h,000h,000h,000h	; 9d58  ...}........
	defb 000h,007h,007h,07bh,0feh,0f7h,0e7h,0a0h,0e0h,000h,000h,000h	; 9d64  ...{........
	defb 000h,003h,005h,0bdh,0feh,0f3h,0f7h,0c0h,0e0h,000h,000h,000h	; 9d70  ............
	defb 000h,00bh,003h,0dfh,0ddh,0f5h,0fbh,0a0h,0d0h,000h,000h,000h	; 9d7c  ............
	defb 000h,001h,003h,0e7h,0ebh,0fah,0fdh,0d0h,0e0h,000h,000h,000h	; 9d88  ............
	defb 000h,003h	; 9d94

; ----------------------------------------------------------------------
; DATOS dibujoPatasBestia: Sus patas: 48 x 12
;   0x9d96..0x9fd8  (578 bytes)
DATA_dibujoPatasBestia:
	defb 030h,00ch	; 9d96
	defb 003h,0ffh,0dfh,0dch,0f5h,0e0h,0d0h,000h,000h,000h,000h,007h	; 9d98  ............
	defb 007h,0fdh,0efh,0afh,07ah,0d0h,0e0h,000h,000h,000h,000h,003h	; 9da4  ....z.......
	defb 003h,0bah,0dfh,0deh,0bbh,060h,0f0h,000h,000h,000h,000h,005h	; 9db0  .....`......
	defb 005h,0b5h,0abh,0fdh,0bbh,070h,0e0h,000h,000h,000h,000h,003h	; 9dbc  .....p......
	defb 003h,09fh,0d5h,0ffh,0bfh,0a0h,0f0h,000h,000h,000h,000h,007h	; 9dc8  ............
	defb 007h,00bh,002h,05fh,0dfh,090h,0e0h,000h,000h,000h,000h,003h	; 9dd4  ..._........
	defb 003h,005h,0f7h,0efh,0dfh,0a0h,0d0h,020h,000h,000h,000h,005h	; 9de0  ....... ....
	defb 007h,003h,0dfh,0ffh,0efh,0b0h,0e0h,030h,000h,000h,000h,003h	; 9dec  .......0....
	defb 007h,007h,0cfh,0ffh,0d7h,0d0h,0e0h,020h,000h,000h,000h,001h	; 9df8  ....... ....
	defb 00fh,08bh,0dfh,0ffh,0e7h,0e0h,0c0h,000h,000h,000h,000h,002h	; 9e04  ............
	defb 00fh,007h,0bfh,0ffh,073h,070h,0c0h,020h,000h,000h,000h,001h	; 9e10  ....sp. ....
	defb 007h,08fh,0dfh,0ffh,0b8h,0f8h,0a0h,000h,000h,000h,000h,001h	; 9e1c  ............
	defb 00fh,017h,09fh,0ffh,0d2h,0f8h,040h,000h,000h,000h,000h,001h	; 9e28  ......@.....
	defb 00fh,08bh,0dfh,0ffh,0c9h,0ech,080h,000h,000h,000h,000h,000h	; 9e34  ............
	defb 00fh,097h,0bfh,0ffh,0d0h,0d6h,0c0h,000h,000h,000h,000h,000h	; 9e40  ............
	defb 017h,08fh,0efh,0ffh,0e5h,0e6h,080h,000h,000h,000h,000h,000h	; 9e4c  ............
	defb 03fh,0c7h,0bfh,0ffh,0c9h,0f4h,000h,000h,000h,000h,000h,000h	; 9e58  ?...........
	defb 037h,0afh,0ffh,0ffh,0a5h,0e4h,000h,000h,000h,000h,000h,000h	; 9e64  7...........
	defb 02bh,0d7h,0e7h,0ffh,04bh,0f4h,000h,000h,000h,000h,000h,000h	; 9e70  +...K.......
	defb 077h,0fbh,0c7h,0feh,08bh,0e4h,000h,000h,000h,000h,000h,000h	; 9e7c  w...........
	defb 07bh,0d9h,07fh,0ffh,01bh,0ech,000h,000h,000h,000h,000h,000h	; 9e88  {...........
	defb 03dh,0eah,0adh,0feh,09bh,0ech,000h,000h,000h,000h,000h,000h	; 9e94  =...........
	defb 03bh,0fbh,057h,075h,05bh,0ech,000h,000h,000h,000h,000h,000h	; 9ea0  ;.Wu[.......
	defb 03dh,0ebh,08ah,0aah,0dfh,0dch,000h,000h,000h,000h,000h,000h	; 9eac  =...........
	defb 03eh,0ddh,0c1h,051h,0dfh,0d8h,000h,000h,000h,000h,000h,001h	; 9eb8  >..Q........
	defb 01fh,07dh,0dah,003h,0dfh,0b8h,080h,000h,000h,000h,000h,001h	; 9ec4  .}..........
	defb 01fh,0fdh,05dh,0d9h,05fh,078h,000h,000h,000h,000h,000h,001h	; 9ed0  ..]._x......
	defb 00fh,0bdh,09ah,03ah,0dfh,0f0h,080h,000h,000h,000h,000h,003h	; 9edc  ...:........
	defb 00fh,0fdh,0ddh,075h,0bfh,0e0h,0c0h,000h,000h,000h,000h,007h	; 9ee8  ...u........
	defb 007h,0fdh,09eh,0f3h,0bfh,0e0h,0a0h,000h,000h,000h,000h,003h	; 9ef4  ............
	defb 003h,0fdh,0dfh,075h,07fh,0c0h,0d0h,000h,000h,000h,000h,007h	; 9f00  ...u........
	defb 003h,0feh,0aeh,0f2h,0ffh,080h,0e0h,000h,000h,000h,000h,00fh	; 9f0c  ............
	defb 001h,0feh,0cdh,0e6h,0ffh,080h,0f8h,000h,000h,000h,000h,017h	; 9f18  ............
	defb 000h,0feh,0eeh,0edh,0ffh,080h,0f8h,000h,000h,000h,000h,00fh	; 9f24  ............
	defb 000h,07eh,0efh,0edh,0ffh,000h,0fch,000h,000h,000h,000h,01fh	; 9f30  .~..........
	defb 000h,07fh,06eh,0ebh,0feh,000h,0feh,000h,000h,000h,000h,03fh	; 9f3c  ..n........?
	defb 000h,02fh,0a9h,067h,0fah,000h,0ffh,000h,000h,000h,000h,07fh	; 9f48  ./.g........
	defb 000h,017h,0c6h,01fh,0f4h,000h,0feh,080h,000h,000h,000h,0bfh	; 9f54  ............
	defb 000h,00fh,0feh,0ffh,0e8h,000h,0ffh,040h,000h,000h,001h,07fh	; 9f60  .......@....
	defb 000h,01fh,0feh,0ffh,0f0h,000h,0ffh,080h,000h,000h,002h,0ffh	; 9f6c  ............
	defb 000h,00fh,0fdh,0ffh,0e0h,000h,0ffh,0c0h,000h,000h,001h,07fh	; 9f78  ............
	defb 000h,017h,0fdh,0ffh,0c0h,000h,0ffh,080h,000h,000h,000h,03bh	; 9f84  ...........;
	defb 000h,00fh,0feh,0ffh,0eeh,000h,0feh,000h,000h,000h,000h,015h	; 9f90  ............
	defb 000h,025h,0bdh,0ffh,0efh,080h,0f8h,000h,000h,000h,000h,002h	; 9f9c  .%..........
	defb 001h,0ebh,0bah,0fbh,09fh,0e0h,0c0h,000h,000h,000h,000h,001h	; 9fa8  ............
	defb 007h,0b7h,0dbh,0d5h,055h,0fch,080h,000h,000h,000h,000h,000h	; 9fb4  ....U.......
	defb 03dh,041h,00dh,08bh,00ah,028h,000h,000h,000h,000h,000h,001h	; 9fc0  =A...(......
	defb 000h,000h,000h,000h,000h,000h,082h,008h,022h,000h,0a0h,003h	; 9fcc  ........"...

; ----------------------------------------------------------------------
; DATOS dibujosRobot: El robot del final: cuatro de 48 x 8
;   0x9fd8..0xa5e0  (1544 bytes)
DATA_dibujosRobot:
	defb 030h,008h	; 9fd8
	defb 000h,003h,0e0h,000h,0ffh,000h,003h,0fdh	; 9fda  ........
	defb 000h,03ch,018h,000h,0feh,000h,001h,0e0h	; 9fe2  .<......
	defb 000h,0c3h,0a8h,002h,0fch,000h,001h,0c0h	; 9fea  ........
	defb 001h,03fh,048h,018h,0f8h,000h,001h,000h	; 9ff2  .?H.....
	defb 001h,02ah,090h,020h,0f8h,000h,000h,001h	; 9ffa  .*. ....
	defb 000h,0c5h,030h,0e8h,0fch,000h,000h,001h	; a002  ..0.....
	defb 000h,030h,0cdh,0f0h,0feh,000h,000h,001h	; a00a  .0......
	defb 000h,00fh,03ah,0f8h,0ffh,000h,000h,001h	; a012  ..:.....
	defb 000h,070h,0fch,0f0h,0feh,000h,000h,001h	; a01a  .p......
	defb 000h,0ffh,03eh,018h,0fch,000h,000h,001h	; a022  ..>.....
	defb 000h,0f4h,00dh,060h,0fch,000h,000h,001h	; a02a  ...`....
	defb 000h,0f8h,0d2h,0f8h,0fch,000h,000h,001h	; a032  ........
	defb 000h,07ch,007h,078h,0feh,000h,000h,001h	; a03a  .|.x....
	defb 000h,07ah,0d2h,040h,0feh,000h,000h,000h	; a042  .z.@....
	defb 000h,03eh,001h,0d4h,0ffh,000h,000h,000h	; a04a  .>......
	defb 000h,01dh,034h,0d8h,0ffh,080h,000h,000h	; a052  ..4.....
	defb 000h,00eh,0c0h,05ch,0ffh,0c0h,000h,000h	; a05a  ...\....
	defb 000h,003h,00dh,058h,0ffh,0e0h,000h,000h	; a062  ...X....
	defb 000h,000h,0c8h,05ch,0ffh,0f0h,000h,000h	; a06a  ...\....
	defb 000h,003h,024h,05ch,0ffh,0c0h,000h,000h	; a072  ..$\....
	defb 000h,00ch,091h,01ch,0ffh,080h,000h,000h	; a07a  ........
	defb 000h,03eh,040h,000h,0ffh,000h,000h,000h	; a082  .>@.....
	defb 000h,03fh,038h,000h,0ffh,000h,000h,0e0h	; a08a  .?8.....
	defb 000h,01ch,074h,000h,0ffh,080h,000h,0ffh	; a092  ..t.....
	defb 000h,000h,07ch,000h,0ffh,0c0h,000h,0ffh	; a09a  ..|.....
	defb 000h,000h,038h,000h,0ffh,0e3h,001h,0ffh	; a0a2  ..8.....
	defb 000h,000h,000h,000h,0ffh,0feh,001h,0ffh	; a0aa  ........
	defb 000h,000h,0f4h,000h,0ffh,0fch,000h,0ffh	; a0b2  ........
	defb 000h,000h,000h,000h,0ffh,0fch,000h,0ffh	; a0ba  ........
	defb 000h,000h,0f4h,000h,0ffh,0fch,000h,0ffh	; a0c2  ........
	defb 000h,000h,000h,000h,0ffh,0f8h,001h,0ffh	; a0ca  ........
	defb 000h,003h,0d0h,000h,0ffh,0f0h,003h,0ffh	; a0d2  ........
	defb 000h,000h,000h,000h,0ffh,0f8h,007h,0ffh	; a0da  ........
	defb 000h,001h,0c0h,000h,0ffh,0f8h,007h,0ffh	; a0e2  ........
	defb 000h,003h,0a0h,000h,0ffh,0f0h,007h,0ffh	; a0ea  ........
	defb 000h,001h,0c0h,000h,0ffh,0f8h,00fh,0ffh	; a0f2  ........
	defb 000h,000h,000h,000h,0ffh,0f8h,003h,0ffh	; a0fa  ........
	defb 000h,003h,040h,000h,0ffh,0f0h,000h,0ffh	; a102  ..@.....
	defb 000h,000h,034h,000h,0ffh,0f0h,000h,07fh	; a10a  ..4.....
	defb 000h,003h,047h,000h,0ffh,0f0h,000h,03fh	; a112  ..G....?
	defb 000h,000h,00fh,080h,0ffh,0f8h,000h,01fh	; a11a  ........
	defb 000h,000h,0d7h,000h,0ffh,0fch,000h,03fh	; a122  .......?
	defb 000h,000h,00ch,000h,0ffh,0fch,000h,07fh	; a12a  ........
	defb 000h,000h,0e0h,000h,0ffh,0c0h,000h,0ffh	; a132  ........
	defb 000h,003h,0dch,000h,0ffh,000h,000h,0ffh	; a13a  ........
	defb 000h,03fh,0beh,000h,0feh,000h,000h,07fh	; a142  .?......
	defb 000h,0ffh,01ch,000h,0fch,000h,000h,0ffh	; a14a  ........
	defb 000h,0eah,0a0h,000h,0fch,000h,001h,0ffh	; a152  ........
	defb 030h,008h,000h,003h,0e0h,020h,0ffh,000h	; a15a  0.... ..
	defb 003h,08fh,000h,03ch,018h,000h,0feh,000h	; a162  ...<....
	defb 001h,01fh,000h,0c3h,0a8h,040h,0fch,000h	; a16a  .....@..
	defb 001h,01fh,001h,03fh,048h,040h,0f8h,000h	; a172  ...?H@..
	defb 001h,007h,001h,02ah,090h,000h,0f8h,000h	; a17a  ...*....
	defb 000h,003h,000h,0c5h,030h,0e8h,0fch,000h	; a182  ....0...
	defb 000h,001h,000h,030h,0c5h,0f0h,0feh,000h	; a18a  ...0....
	defb 000h,001h,000h,00fh,028h,0f8h,0ffh,000h	; a192  ....(...
	defb 000h,001h,000h,030h,0f5h,070h,0ffh,000h	; a19a  ...0.p..
	defb 000h,001h,000h,07fh,046h,018h,0feh,000h	; a1a2  ....F...
	defb 000h,001h,000h,07fh,091h,060h,0feh,000h	; a1aa  .....`..
	defb 000h,001h,000h,07fh,008h,0f8h,0feh,000h	; a1b2  ........
	defb 000h,001h,000h,07fh,032h,038h,0feh,000h	; a1ba  ....28..
	defb 000h,001h,000h,03fh,04ch,080h,0ffh,000h	; a1c2  ...?L...
	defb 000h,001h,000h,03fh,0a3h,030h,0fch,000h	; a1ca  ...?.0..
	defb 000h,003h,000h,05fh,0d4h,0e8h,0f0h,000h	; a1d2  ..._....
	defb 000h,001h,003h,02fh,0fbh,034h,0e0h,000h	; a1da  .../.4..
	defb 000h,001h,00fh,0a3h,0ffh,000h,0c0h,000h	; a1e2  ........
	defb 000h,001h,00bh,0d4h,000h,034h,0c0h,000h	; a1ea  .....4..
	defb 000h,000h,005h,083h,0fdh,040h,0e0h,000h	; a1f2  .....@..
	defb 000h,000h,002h,000h,000h,034h,0f0h,020h	; a1fa  .....4. 
	defb 000h,000h,000h,001h,0fdh,000h,0f8h,07ch	; a202  .......|
	defb 000h,000h,000h,000h,000h,00ch,0ffh,0fch	; a20a  ........
	defb 000h,000h,000h,000h,03ch,03fh,0ffh,0e0h	; a212  ....<?..
	defb 000h,000h,000h,002h,07ah,03dh,0ffh,000h	; a21a  ....z=..
	defb 000h,000h,000h,012h,07eh,01ah,0feh,000h	; a222  ....~...
	defb 000h,000h,000h,0b1h,03ch,000h,0f0h,000h	; a22a  ....<...
	defb 000h,040h,000h,088h,001h,000h,0e0h,000h	; a232  .@......
	defb 000h,025h,00dh,041h,03ch,000h,0c0h,000h	; a23a  .%.A<...
	defb 000h,01fh,01eh,008h,001h,040h,0c0h,000h	; a242  .....@..
	defb 000h,00fh,00ch,040h,00eh,000h,0c0h,000h	; a24a  ...@....
	defb 080h,00fh,000h,000h,001h,040h,0c0h,007h	; a252  .....@..
	defb 0c0h,00fh,00dh,000h,00eh,000h,0e0h,03fh	; a25a  .......?
	defb 0c0h,01fh,000h,000h,000h,000h,0e0h,03fh	; a262  .......?
	defb 0e0h,01fh,006h,080h,003h,080h,0e0h,01fh	; a26a  ........
	defb 0f0h,01fh,000h,000h,007h,0c0h,0f0h,01fh	; a272  ........
	defb 0e0h,00fh,003h,040h,003h,080h,0f0h,00fh	; a27a  ...@....
	defb 0f0h,01fh,000h,000h,000h,000h,0f0h,007h	; a282  ........
	defb 0f0h,01fh,003h,030h,003h,040h,0c0h,003h	; a28a  ...0.@..
	defb 0f0h,00fh,00eh,078h,000h,000h,000h,001h	; a292  ...x....
	defb 0f0h,00fh,03fh,030h,003h,040h,000h,003h	; a29a  ..?0.@..
	defb 0f0h,00fh,0fah,0c0h,000h,000h,000h,007h	; a2a2  ........
	defb 0f8h,003h,0d4h,000h,000h,0f0h,000h,00fh	; a2aa  ........
	defb 0fch,001h,000h,000h,000h,0cch,000h,03fh	; a2b2  .......?
	defb 0f0h,000h,000h,000h,003h,09eh,003h,0ffh	; a2ba  ........
	defb 0c0h,000h,000h,000h,00fh,0cch,0ffh,0ffh	; a2c2  ........
	defb 080h,000h,000h,000h,03fh,050h,0ffh,0ffh	; a2ca  ....?P..
	defb 000h,001h,000h,000h,03ah,080h,0ffh,0ffh	; a2d2  ....:...
	defb 000h,003h,030h,008h,000h,007h,0c0h,000h	; a2da  ..0.....
	defb 0feh,000h,007h,0e1h,000h,078h,030h,004h	; a2e2  .....x0.
	defb 0fch,000h,003h,0c0h,001h,087h,050h,010h	; a2ea  ......P.
	defb 0f8h,000h,003h,001h,002h,07eh,090h,020h	; a2f2  .....~. 
	defb 0f0h,000h,002h,003h,002h,055h,020h,020h	; a2fa  .....U  
	defb 0f0h,000h,004h,003h,001h,08ah,060h,0e8h	; a302  ......`.
	defb 0f8h,000h,004h,001h,000h,061h,091h,0f0h	; a30a  .....a..
	defb 0fch,000h,000h,001h,000h,01eh,071h,0f8h	; a312  ......q.
	defb 0feh,000h,000h,001h,000h,021h,0fdh,0f0h	; a31a  .....!..
	defb 0ffh,000h,000h,001h,000h,07fh,0feh,018h	; a322  ........
	defb 0feh,000h,000h,001h,000h,0ffh,0fch,0e0h	; a32a  ........
	defb 0fch,000h,000h,001h,000h,0f8h,0beh,078h	; a332  .......x
	defb 0fch,000h,000h,001h,000h,0f3h,01eh,0f8h	; a33a  ........
	defb 0fch,000h,000h,001h,000h,078h,05ch,040h	; a342  .....x\@
	defb 0feh,000h,000h,001h,000h,073h,00ch,0dch	; a34a  .....s..
	defb 0feh,000h,000h,001h,000h,031h,04eh,0d8h	; a352  .....1N.
	defb 0c7h,000h,000h,000h,000h,014h,09ch,0d4h	; a35a  ........
	defb 080h,000h,000h,000h,038h,04eh,03eh,058h	; a362  ....8N>X
	defb 000h,000h,000h,000h,07dh,056h,000h,0dch	; a36a  ....}V..
	defb 000h,000h,000h,000h,069h,05ah,0f5h,05ch	; a372  ....iZ.\
	defb 000h,000h,000h,000h,035h,018h,000h,01ch	; a37a  ....5...
	defb 000h,000h,000h,000h,000h,003h,0f4h,082h	; a382  ........
	defb 080h,000h,000h,000h,000h,000h,000h,01fh	; a38a  ........
	defb 0c0h,0c0h,003h,000h,000h,000h,0f0h,017h	; a392  ........
	defb 0ffh,0fch,003h,080h,000h,001h,0f8h,00eh	; a39a  ........
	defb 0ffh,0f0h,001h,0c0h,000h,001h,0f8h,000h	; a3a2  ........
	defb 0ffh,0e0h,001h,0e0h,000h,004h,0f4h,000h	; a3aa  ........
	defb 0ffh,0e0h,000h,0f1h,000h,004h,00ch,000h	; a3b2  ........
	defb 0ffh,0c0h,000h,0ffh,000h,012h,0f0h,000h	; a3ba  ........
	defb 0ffh,080h,000h,0ffh,000h,000h,006h,000h	; a3c2  ........
	defb 0ffh,080h,000h,07fh,000h,00dh,078h,000h	; a3ca  ......x.
	defb 0ffh,000h,000h,07fh,000h,040h,002h,000h	; a3d2  .....@..
	defb 0ffh,000h,000h,07fh,000h,034h,03ch,000h	; a3da  .....4<.
	defb 0feh,000h,000h,07fh,000h,000h,000h,000h	; a3e2  ........
	defb 0feh,001h,080h,07fh,000h,060h,00eh,000h	; a3ea  .....`..
	defb 0feh,003h,0c0h,03fh,000h,0d0h,01dh,000h	; a3f2  ...?....
	defb 0fch,003h,0c0h,01fh,000h,0f0h,00eh,040h	; a3fa  .......@
	defb 0fch,003h,0c0h,00fh,000h,060h,000h,040h	; a402  .....`.@
	defb 0feh,007h,0e0h,00fh,000h,000h,003h,000h	; a40a  ........
	defb 0feh,007h,0f0h,007h,000h,0d0h,000h,010h	; a412  ........
	defb 0fch,003h,0f8h,003h,000h,000h,000h,0c0h	; a41a  ........
	defb 0fch,003h,0fch,000h,000h,0d0h,000h,00ch	; a422  ........
	defb 0fch,003h,0feh,000h,000h,000h,000h,033h	; a42a  .......3
	defb 0feh,003h,0fch,000h,000h,030h,000h,0efh	; a432  .....0..
	defb 0f0h,000h,0f0h,000h,000h,0cch,003h,0f7h	; a43a  ........
	defb 0c0h,000h,060h,000h,00fh,0bfh,00fh,0b0h	; a442  ..`.....
	defb 080h,000h,000h,000h,03eh,03fh,00dh,040h	; a44a  ....>?.@
	defb 000h,000h,000h,000h,035h,04ch,000h,000h	; a452  ....5L..
	defb 000h,000h,040h,00fh,030h,008h,000h,000h	; a45a  ..@.0...
	defb 000h,000h,0ffh,0ffh,0c0h,007h,000h,000h	; a462  ........
	defb 00fh,080h,0ffh,07fh,080h,001h,000h,000h	; a46a  ........
	defb 030h,078h,0feh,007h,000h,000h,000h,080h	; a472  0x......
	defb 02bh,086h,0fch,003h,000h,000h,000h,030h	; a47a  +......0
	defb 025h,0f9h,0feh,001h,000h,000h,000h,008h	; a482  %.......
	defb 012h,0a9h,0ffh,000h,080h,000h,000h,02eh	; a48a  ........
	defb 019h,046h,0ffh,000h,000h,000h,000h,01fh	; a492  .F......
	defb 066h,018h,0ffh,000h,000h,000h,000h,03eh	; a49a  f......>
	defb 0b9h,0e0h,0ffh,000h,000h,001h,000h,01eh	; a4a2  ........
	defb 07eh,01ch,0ffh,000h,000h,000h,000h,030h	; a4aa  ~......0
	defb 0f9h,0feh,0ffh,000h,000h,000h,000h,00dh	; a4b2  ........
	defb 060h,05eh,0ffh,000h,000h,000h,000h,03eh	; a4ba  `^.....>
	defb 096h,03eh,0ffh,000h,000h,000h,000h,03dh	; a4c2  .>.....=
	defb 0c0h,07ch,0ffh,000h,000h,000h,000h,004h	; a4ca  .|......
	defb 096h,0bch,0ffh,000h,000h,000h,000h,057h	; a4d2  .......W
	defb 000h,0f8h,0feh,000h,000h,001h,000h,036h	; a4da  .......6
	defb 059h,070h,0feh,000h,000h,003h,000h,074h	; a4e2  Yp.....t
	defb 006h,0e0h,0feh,000h,000h,007h,000h,035h	; a4ea  .......5
	defb 061h,080h,0feh,000h,000h,00fh,000h,074h	; a4f2  a......t
	defb 026h,000h,0feh,000h,000h,01fh,000h,074h	; a4fa  &......t
	defb 049h,080h,0feh,000h,000h,007h,000h,071h	; a502  I......q
	defb 012h,060h,0feh,000h,000h,003h,000h,001h	; a50a  .`......
	defb 084h,0f8h,0ffh,000h,000h,001h,000h,038h	; a512  .......8
	defb 0f1h,0f8h,0ffh,000h,000h,001h,000h,070h	; a51a  .......p
	defb 008h,070h,0feh,000h,000h,003h,000h,028h	; a522  .p.....(
	defb 0e0h,000h,0ffh,000h,000h,007h,000h,011h	; a52a  ........
	defb 0f0h,000h,0ffh,000h,003h,08fh,000h,021h	; a532  .......!
	defb 0d0h,000h,0ffh,008h,003h,0ffh,000h,010h	; a53a  ........
	defb 0e0h,000h,0ffh,000h,007h,0ffh,000h,046h	; a542  .......F
	defb 000h,000h,0feh,000h,007h,0ffh,000h,001h	; a54a  ........
	defb 0a0h,000h,0ffh,020h,007h,0ffh,000h,006h	; a552  ... ....
	defb 000h,000h,0ffh,0a0h,00fh,0ffh,000h,009h	; a55a  ........
	defb 040h,000h,0ffh,0c0h,00fh,0ffh,000h,007h	; a562  @.......
	defb 000h,000h,0ffh,0e0h,00fh,0ffh,000h,000h	; a56a  ........
	defb 040h,000h,0ffh,0e0h,00fh,0ffh,000h,006h	; a572  @.......
	defb 000h,000h,0ffh,000h,01fh,0ffh,000h,00fh	; a57a  ........
	defb 000h,000h,0cch,000h,03fh,0ffh,000h,0adh	; a582  ....?...
	defb 000h,000h,080h,000h,03fh,0ffh,032h,0a6h	; a58a  ....?.2.
	defb 000h,000h,000h,000h,07fh,0ffh,06ah,050h	; a592  ......jP
	defb 000h,000h,000h,000h,0ffh,0ffh,031h,000h	; a59a  ......1.
	defb 000h,000h,000h,001h,0ffh,0ffh,00ch,000h	; a5a2  ........
	defb 000h,000h,000h,007h,0ffh,0ffh,03ch,000h	; a5aa  ......<.
	defb 000h,000h,000h,07fh,0ffh,0ffh,01eh,000h	; a5b2  ........
	defb 000h,000h,080h,07fh,0ffh,0ffh,00ah,000h	; a5ba  ........
	defb 000h,000h,0c0h,07fh,0ffh,0ffh,005h,000h	; a5c2  ........
	defb 000h,000h,0e0h,03fh,0ffh,0ffh,003h,000h	; a5ca  ...?....
	defb 000h,000h,0f0h,03fh,0ffh,0ffh,000h,000h	; a5d2  ...?....
	defb 000h,000h,0f0h,07fh,0ffh,0ffh	; a5da

; ----------------------------------------------------------------------
; DATOS dibujo_a5e0: Un dibujo de 8 x 4 que es la esquina del canon; ninguna
;   rutina carga su direccion
;   0xa5e0..0xa602  (34 bytes)
DATA_dibujo_a5e0:
	defb 008h,004h	; a5e0
	defb 000h,015h,050h,000h	; a5e2
	defb 001h,0ach,00bh,000h	; a5e6
	defb 007h,0d3h,0ddh,0e0h	; a5ea
	defb 01eh,0a7h,0aah,0b8h	; a5ee
	defb 03dh,077h,0c7h,07ch	; a5f2
	defb 03ah,0e7h,0aeh,0ach	; a5f6
	defb 07fh,073h,04fh,05eh	; a5fa
	defb 07ah,0e8h,01eh,0eeh	; a5fe

; ----------------------------------------------------------------------
; DATOS dibujoPlataforma: La plataforma que se mueve: 8 x 8
;   0xa602..0xa644  (66 bytes)
DATA_dibujoPlataforma:
	defb 008h,008h	; a602
	defb 03fh,0ffh,0ffh,0bch,080h,000h,000h,001h	; a604  ?.......
	defb 03fh,0fdh,075h,054h,080h,000h,000h,001h	; a60c  ?.uT....
	defb 000h,000h,000h,000h,080h,000h,000h,001h	; a614  ........
	defb 003h,0f3h,04fh,0c0h,0f8h,000h,000h,01fh	; a61c  ..O.....
	defb 000h,033h,04ch,000h,0fch,000h,000h,03fh	; a624  .3L....?
	defb 000h,000h,000h,000h,0ffh,0c0h,003h,0ffh	; a62c  ........
	defb 000h,003h,040h,000h,0ffh,0f8h,01fh,0ffh	; a634  ..@.....
	defb 000h,000h,000h,000h,0ffh,0f8h,01fh,0ffh	; a63c  ........

; ----------------------------------------------------------------------
; DATOS dibujosEscudo: El escudo: dos de 16 x 8 que se alternan
;   0xa644..0xa748  (260 bytes)
DATA_dibujosEscudo:
	defb 010h,008h	; a644
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; a646  ........
	defb 000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; a64e  ........
	defb 000h,000h,000h,000h,0ffh,0ffh,0feh,0ffh	; a656  ........
	defb 000h,000h,000h,000h,0ffh,09dh,0ddh,05fh	; a65e  ......._
	defb 000h,040h,002h,000h,0fbh,00ah,0a8h,0bfh	; a666  .@......
	defb 000h,004h,017h,040h,0fdh,011h,040h,01fh	; a66e  ...@..@.
	defb 002h,04eh,082h,000h,0f8h,000h,028h,02fh	; a676  .N....(/
	defb 000h,0e4h,010h,080h,0f4h,000h,044h,01fh	; a67e  ......D.
	defb 002h,040h,039h,0c0h,0f8h,011h,000h,01fh	; a686  .@9.....
	defb 007h,004h,010h,080h,0f0h,021h,082h,01fh	; a68e  .....!..
	defb 002h,000h,000h,000h,0f8h,0fbh,0cdh,03fh	; a696  .......?
	defb 000h,000h,000h,080h,0f4h,05fh,0eah,01fh	; a69e  ....._..
	defb 000h,080h,001h,000h,0fah,03fh,0f4h,00fh	; a6a6  .....?..
	defb 001h,0c0h,00bh,0a0h,0fch,01fh,0e0h,00fh	; a6ae  ........
	defb 000h,080h,001h,000h,0feh,03fh,0d4h,05fh	; a6b6  .....?._
	defb 001h,000h,000h,000h,0fch,05fh,0fah,0bfh	; a6be  ....._..
	defb 010h,008h,001h,004h,000h,080h,0fch,071h	; a6c6  .......q
	defb 0eeh,03fh,001h,000h,010h,080h,0f8h,03bh	; a6ce  .?.....;
	defb 086h,017h,000h,004h,000h,080h,0ech,050h	; a6d6  .......P
	defb 044h,007h,011h,01bh,013h,058h,0c0h,000h	; a6de  D....X..
	defb 000h,003h,006h,0a4h,0b8h,080h,0a0h,000h	; a6e6  ........
	defb 000h,001h,011h,004h,010h,090h,0c0h,000h	; a6ee  ........
	defb 002h,007h,011h,000h,000h,010h,000h,040h	; a6f6  .......@
	defb 043h,040h,0adh,004h,011h,06bh,000h,0b1h	; a6fe  C@...k..
	defb 086h,080h,010h,000h,010h,010h,001h,0ebh	; a706  ........
	defb 0c7h,0c4h,018h,000h,000h,000h,0c0h,0ffh	; a70e  ........
	defb 0efh,0e3h,000h,000h,000h,010h,0e1h,0ffh	; a716  ........
	defb 0ffh,0c1h,008h,000h,000h,020h,042h,07fh	; a71e  ..... B.
	defb 0fdh,003h,0bdh,080h,002h,0d4h,000h,03fh	; a726  .......?
	defb 0f8h,001h,008h,000h,000h,020h,042h,07fh	; a72e  ..... B.
	defb 0fdh,083h,000h,000h,000h,000h,0e7h,0ffh	; a736  ........
	defb 0ffh,0d7h,008h,000h,000h,020h,0c3h,0ffh	; a73e  ..... ..
	defb 0ffh,08fh	; a746

; ----------------------------------------------------------------------
; DATOS dibujoCanon: El canon: 8 x 8
;   0xa748..0xa78a  (66 bytes)
DATA_dibujoCanon:
	defb 008h,008h	; a748
	defb 000h,015h,050h,000h,0feh,000h,000h,0ffh	; a74a  ..P.....
	defb 001h,0ach,00bh,000h,0f8h,000h,000h,01fh	; a752  ........
	defb 007h,0d3h,0ddh,0e0h,0e0h,000h,000h,007h	; a75a  ........
	defb 01eh,0a7h,0aah,0b8h,0c0h,000h,000h,003h	; a762  ........
	defb 03dh,077h,0c7h,07ch,080h,000h,000h,001h	; a76a  =w.|....
	defb 03ah,0e7h,0aeh,0ach,080h,000h,000h,001h	; a772  :.......
	defb 07fh,073h,04fh,05eh,000h,000h,000h,000h	; a77a  .sO^....
	defb 07ah,0e8h,01eh,0eeh,000h,000h,000h,000h	; a782  z.......

; ----------------------------------------------------------------------
; DATOS dondeColores: Donde empiezan los colores de cada pantalla, desde
;   0xA7B2
;   0xa78a..0xa7b2  (40 bytes)
DATA_dondeColores:
	defw 00000h,00013h,00029h,00035h,0004ch,00063h,00073h,00086h	; a78a
	defw 0009bh,000b4h,000c7h,000d5h,000e6h,000f8h,00115h,00133h	; a79a
	defw 00150h,00175h,0018bh,001a5h	; a7aa

; ----------------------------------------------------------------------
; DATOS coloresPiezas: Un color por pieza. Hasta 0x78, un atributo para toda;
;   de 0x80 a 0x8A, el numero de una tabla
;   0xa7b2..0xa974  (450 bytes)
DATA_coloresPiezas:
	defb 001h,001h,001h,00fh,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; a7b2  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,00dh,001h	; a7c2  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; a7d2  ................
	defb 001h,001h,001h,001h,001h,001h,00dh,001h,001h,001h,001h,001h,001h,001h,001h,001h	; a7e2  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; a7f2  ................
	defb 001h,001h,001h,001h,001h,001h,001h,00dh,001h,00dh,001h,001h,001h,001h,00dh,002h	; a802  ................
	defb 004h,004h,004h,080h,082h,081h,080h,083h,002h,004h,002h,004h,084h,085h,004h,004h	; a812  ................
	defb 004h,004h,001h,082h,081h,083h,084h,002h,004h,004h,084h,085h,004h,004h,004h,004h	; a822  ................
	defb 001h,087h,005h,001h,001h,080h,004h,083h,002h,084h,085h,004h,004h,004h,004h,004h	; a832  ................
	defb 004h,004h,081h,005h,087h,087h,005h,001h,001h,086h,086h,083h,084h,002h,004h,084h	; a842  ................
	defb 085h,004h,004h,004h,004h,004h,004h,004h,087h,005h,005h,005h,087h,005h,087h,005h	; a852  ................
	defb 001h,001h,001h,001h,084h,085h,004h,004h,004h,004h,004h,004h,004h,004h,004h,005h	; a862  ................
	defb 087h,005h,080h,082h,081h,004h,001h,080h,004h,004h,083h,084h,002h,004h,004h,004h	; a872  ................
	defb 004h,004h,004h,004h,082h,081h,080h,082h,081h,004h,084h,085h,083h,002h,004h,004h	; a882  ................
	defb 004h,004h,004h,004h,004h,004h,084h,085h,004h,004h,004h,004h,089h,001h,001h,002h	; a892  ................
	defb 001h,080h,082h,081h,004h,001h,004h,004h,083h,084h,085h,001h,001h,001h,001h,001h	; a8a2  ................
	defb 001h,001h,001h,089h,089h,002h,002h,004h,006h,006h,006h,006h,006h,001h,001h,006h	; a8b2  ................
	defb 006h,004h,086h,001h,001h,084h,085h,004h,001h,006h,001h,001h,006h,006h,006h,006h	; a8c2  ................
	defb 006h,006h,006h,006h,004h,004h,004h,006h,006h,006h,006h,006h,006h,006h,001h,001h	; a8d2  ................
	defb 086h,006h,006h,001h,083h,001h,001h,089h,089h,001h,002h,088h,089h,002h,006h,006h	; a8e2  ................
	defb 006h,006h,006h,004h,004h,001h,001h,006h,006h,006h,006h,006h,006h,006h,001h,080h	; a8f2  ................
	defb 082h,004h,001h,001h,081h,001h,088h,089h,001h,002h,006h,006h,089h,001h,002h,001h	; a902  ................
	defb 006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,006h,001h,001h	; a912  ................
	defb 001h,006h,006h,001h,001h,083h,084h,002h,004h,080h,006h,006h,006h,006h,006h,006h	; a922  ................
	defb 006h,006h,006h,006h,086h,006h,082h,081h,006h,004h,004h,084h,085h,001h,004h,001h	; a932  ................
	defb 004h,001h,001h,088h,089h,002h,007h,080h,082h,081h,089h,001h,001h,001h,001h,001h	; a942  ................
	defb 001h,004h,004h,001h,001h,001h,001h,083h,002h,084h,085h,004h,001h,004h,001h,001h	; a952  ................
	defb 004h,004h,001h,004h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; a962  ................
	defb 001h,001h	; a972

; ----------------------------------------------------------------------
; DATOS dondeTablasColor: Donde empieza cada una de las once tablas, desde
;   0xA97F
;   0xa974..0xa97f  (11 bytes)
DATA_dondeTablasColor:
	defb 000h,00ch,024h,035h,05bh,072h,086h,08bh,095h,0abh,0b6h	; a974  ..$5[r.....

; ----------------------------------------------------------------------
; DATOS tablasColor: Las tablas de color: alto, ancho y un atributo por
;   caracter
;   0xa97f..0xaa3f  (192 bytes)
DATA_tablasColor:
	defb 002h,005h,007h,005h,007h,007h,007h,005h,007h,005h,005h,005h,002h,00bh,02fh,007h	; a97f  ............../.
	defb 007h,007h,007h,007h,007h,007h,02fh,005h,005h,02fh,007h,007h,007h,005h,005h,007h	; a98f  ....../../......
	defb 005h,005h,007h,007h,003h,005h,005h,005h,005h,005h,007h,02fh,007h,02fh,02fh,007h	; a99f  ..........././/.
	defb 005h,005h,005h,005h,005h,004h,009h,007h,007h,007h,007h,007h,007h,007h,007h,007h	; a9af  ................
	defb 007h,007h,017h,017h,017h,007h,007h,007h,007h,007h,007h,017h,002h,002h,002h,002h	; a9bf  ................
	defb 007h,007h,002h,002h,002h,002h,002h,002h,002h,002h,007h,003h,007h,007h,007h,007h	; a9cf  ................
	defb 007h,007h,007h,007h,007h,007h,002h,002h,002h,017h,017h,002h,002h,002h,002h,002h	; a9df  ................
	defb 002h,002h,003h,006h,007h,007h,007h,007h,007h,007h,017h,017h,007h,007h,007h,007h	; a9ef  ................
	defb 002h,002h,002h,002h,002h,002h,001h,003h,007h,007h,005h,002h,004h,005h,005h,005h	; a9ff  ................
	defb 005h,007h,005h,007h,005h,004h,005h,007h,001h,00ah,001h,001h,001h,00dh,00ah,001h	; aa0f  ................
	defb 001h,001h,00dh,00ah,001h,001h,001h,00dh,001h,001h,001h,003h,003h,001h,00dh,001h	; aa1f  ................
	defb 001h,00ah,001h,001h,00dh,001h,002h,003h,007h,017h,002h,007h,017h,002h,017h,017h	; aa2f  ................

; ----------------------------------------------------------------------
; DATOS enemigosPantallas: Los enemigos de cada pantalla: lo facil que es que
;   salgan (de 256) y su clase; los de clase 2 en adelante, tambien Y y X
;   0xaa3f..0xaadd  (158 bytes)
DATA_enemigosPantallas:
	defb 014h,000h,0ffh,014h,000h,0ffh,014h,000h,0ffh,014h,000h,0ffh,014h,000h,0ffh,00ah	; aa3f  ................
	defb 001h,007h,002h,050h,014h,00ch,002h,050h,02ah,0ffh,005h,001h,00ah,002h,050h,012h	; aa4f  ...P...P*.....P.
	defb 00ah,002h,050h,026h,003h,002h,028h,024h,0ffh,00ah,002h,000h,032h,00ah,002h,028h	; aa5f  ..P&..($....2..(
	defb 012h,003h,002h,028h,02ch,0ffh,00ch,002h,000h,014h,00ch,002h,028h,02ch,005h,002h	; aa6f  ...(,.......(,..
	defb 050h,028h,0ffh,00fh,002h,028h,01eh,014h,002h,028h,00eh,00ah,001h,0ffh,001h,004h	; aa7f  P(...(...(......
	defb 024h,02dh,0ffh,00ah,002h,050h,012h,00ah,001h,0ffh,005h,002h,050h,018h,00ah,001h	; aa8f  $-...P......P...
	defb 0ffh,00fh,002h,050h,01eh,00fh,002h,008h,02ch,0ffh,00ah,002h,050h,01eh,00ah,002h	; aa9f  ...P....,...P...
	defb 030h,010h,00ah,002h,008h,01ah,0ffh,00fh,002h,010h,028h,00fh,002h,040h,02eh,0ffh	; aaaf  0.........(..@..
	defb 00fh,002h,020h,02ch,00fh,002h,040h,024h,0ffh,014h,002h,020h,010h,014h,002h,020h	; aabf  .. ,..@$... ... 
	defb 020h,00ah,001h,0ffh,001h,005h,034h,037h,001h,005h,034h,023h,0ffh,0ffh	; aacf   .....47..4#..

; ----------------------------------------------------------------------
; DATOS resto_aadd: Relleno y restos
;   0xaadd..0xaafd  (32 bytes)
DATA_resto_aadd:
	defb 0efh,001h,09fh,020h,01eh,060h,009h,001h,0beh,020h,00dh,000h,000h,076h,061h,0f2h	; aadd  ... .`... ...va.
	defb 0f4h,00fh,02ch,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aaed  ..,.............

; ----------------------------------------------------------------------
; DATOS giros: Que dibujo toca en cada paso de la media vuelta, por clase y
;   por lado
;   0xaafd..0xab3d  (64 bytes)
DATA_giros:
	defw 00000h,00092h,00124h,001b6h,00248h,002dah,00000h,00000h	; aafd
	defw 002dah,00248h,001b6h,00124h,00092h,00000h,00000h,00000h	; ab0d
	defw 0036ch,003eeh,00470h,004f2h,00574h,005f6h,00678h,006fah	; ab1d
	defw 006fah,00678h,005f6h,00574h,004f2h,00470h,003eeh,0036ch	; ab2d

; ----------------------------------------------------------------------
; DATOS dondePiezasPantalla: Por pantalla: donde empiezan sus piezas, desde
;   0x7574, y cuantos bytes ocupan
;   0xab3d..0xab79  (60 bytes)
DATA_dondePiezasPantalla:
	defb 000h,000h,05eh	; ab3d
	defb 05eh,000h,066h	; ab40
	defb 0c4h,000h,03ch	; ab43
	defb 000h,001h,06ah	; ab46
	defb 06ah,001h,06eh	; ab49
	defb 0d8h,001h,048h	; ab4c
	defb 020h,002h,054h	; ab4f
	defb 074h,002h,062h	; ab52
	defb 0d6h,002h,06eh	; ab55
	defb 044h,003h,054h	; ab58
	defb 098h,003h,040h	; ab5b
	defb 0d8h,003h,04ch	; ab5e
	defb 024h,004h,04eh	; ab61
	defb 072h,004h,088h	; ab64
	defb 0fah,004h,086h	; ab67
	defb 080h,005h,07eh	; ab6a
	defb 0feh,005h,0a0h	; ab6d
	defb 09eh,006h,064h	; ab70
	defb 002h,007h,074h	; ab73
	defb 076h,007h,082h	; ab76

; ----------------------------------------------------------------------
; DATOS curvaSalto: Lo que sube el salto en cada vuelta: 1, 7, 13, 18, 20, 20,
;   18, 13, 7 y 0. La granada usa la misma
;   0xab79..0xab85  (12 bytes)
DATA_curvaSalto:
	defb 001h,007h,00dh,012h,014h,014h,012h,00dh,007h,000h,0f8h,0f0h	; ab79  ............

; ----------------------------------------------------------------------
; DATOS curvaBestia: Lo que sube o baja en cada vuelta el salto de la bestia y
;   el de los robots
;   0xab85..0xab8f  (10 bytes)
DATA_curvaBestia:
	defb 0f9h,0fah,0fbh,0feh,000h,002h,005h,006h,007h,000h	; ab85  ..........

; ----------------------------------------------------------------------
; DATOS dondeDibujosEnemigo: Donde empiezan los dibujos de cada clase de
;   enemigo y lado, desde 0x906A
;   0xab8f..0xab9b  (12 bytes)
DATA_dondeDibujosEnemigo:
	defw 00000h,002dah	; ab8f
	defw 0036ch,006fah	; ab93
	defw 0077ch,008a0h	; ab97

; ----------------------------------------------------------------------
; DATOS medidasEnemigo: Alto y ancho de la caja de cada clase; el segundo byte
;   tambien dice por donde sale su bala
;   0xab9b..0xaba3  (8 bytes)
DATA_medidasEnemigo:
	defb 018h,006h	; ab9b
	defb 010h,008h	; ab9d
	defb 018h,006h	; ab9f
	defb 0f0h,0f0h	; aba1

; ----------------------------------------------------------------------
; DATOS pasosExplosion: Que dibujo toca en cada paso de una explosion, por
;   color
;   0xaba3..0xabad  (10 bytes)
DATA_pasosExplosion:
	defb 000h,042h,000h,084h,0c6h,084h,000h,000h,000h,000h	; aba3  .B........

; ----------------------------------------------------------------------
; DATOS nombresTeclas: Los nombres de las ocho teclas, de siete letras: SUBIR,
;   BAJAR, IZQUIER(DA), DERECHA, DISPARO, GRANADA, PARAR y ABORTAR
;   0xabad..0xabe5  (56 bytes)
DATA_nombresTeclas:
	defb 053h,055h,042h,049h,052h,020h,020h	; abad
	defb 042h,041h,04ah,041h,052h,020h,020h	; abb4
	defb 049h,05ah,051h,055h,049h,045h,052h	; abbb
	defb 044h,045h,052h,045h,043h,048h,041h	; abc2
	defb 044h,049h,053h,050h,041h,052h,04fh	; abc9
	defb 047h,052h,041h,04eh,041h,044h,041h	; abd0
	defb 050h,041h,052h,041h,052h,020h,020h	; abd7
	defb 041h,042h,04fh,052h,054h,041h,052h	; abde

; ----------------------------------------------------------------------
; DATOS teclas: Los numeros de las ocho teclas (fila x 8 + bit). En la cinta:
;   Q, O... segun la tabla de 0xD1D0
;   0xabe5..0xabef  (10 bytes)
DATA_teclas:
	defb 026h,016h,024h,025h,040h,032h,01dh,03ah,000h,000h	; abe5  &.$%@2.:..

; ----------------------------------------------------------------------
; DATOS letra: La letra: 59 caracteres, del espacio a la Z. Del ! al . y del :
;   al @ son trozos del marcador
;   0xabef..0xadc7  (472 bytes)
DATA_letra:
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; abef  ........
	defb 000h,055h,02bh,055h,03bh,055h,02bh,0ffh	; abf7  .U+U;U+.
	defb 000h,055h,02bh,055h,02bh,055h,02bh,07fh	; abff  .U+U+U+.
	defb 000h,06ah,040h,07ah,000h,06ah,000h,06ah	; ac07  .j@z.j.j
	defb 000h,030h,028h,024h,024h,028h,030h,000h	; ac0f  .0($$(0.
	defb 000h,000h,000h,001h,002h,00eh,009h,00bh	; ac17  ........
	defb 000h,01eh,02fh,0b8h,019h,0efh,0eeh,051h	; ac1f  ../....Q
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ac27  ........
	defb 007h,007h,00eh,007h,001h,004h,005h,003h	; ac2f  ........
	defb 0bfh,07bh,048h,0b7h,0ach,01bh,07ah,075h	; ac37  .{H...zu
	defb 080h,080h,004h,0ffh,0b0h,080h,000h,000h	; ac3f  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ac47  ........
	defb 02dh,05eh,0eeh,054h,038h,070h,03ch,00eh	; ac4f  -^.T8p<.
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ac57  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ac5f  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; ac67  ........
	defb 000h,07ch,0e6h,0eah,0f2h,0e2h,07ch,000h	; ac6f  .|....|.
	defb 000h,038h,078h,038h,038h,038h,07ch,000h	; ac77  .8x888|.
	defb 000h,07ch,08eh,01eh,07ch,0f0h,0feh,000h	; ac7f  .|..|...
	defb 000h,07ch,08eh,03ch,00eh,08eh,07ch,000h	; ac87  .|.<..|.
	defb 000h,01ch,03ch,05ch,09ch,0feh,01ch,000h	; ac8f  ..<\....
	defb 000h,0feh,0e0h,0fch,00eh,08eh,07ch,000h	; ac97  ......|.
	defb 000h,07ch,0e0h,0fch,0e2h,0e2h,07ch,000h	; ac9f  .|....|.
	defb 000h,0feh,00eh,01ch,038h,070h,070h,000h	; aca7  ....8pp.
	defb 000h,07ch,0e2h,07ch,0e2h,0e2h,07ch,000h	; acaf  .|.|..|.
	defb 000h,07ch,08eh,08eh,07eh,00eh,07ch,000h	; acb7  .|..~.|.
	defb 000h,000h,006h,009h,00ch,004h,003h,004h	; acbf  ........
	defb 000h,000h,000h,000h,080h,080h,000h,080h	; acc7  ........
	defb 017h,00ah,061h,04eh,097h,0cdh,037h,050h	; accf  ..aN..7P
	defb 0e0h,0c0h,028h,0f8h,06ch,0fch,068h,094h	; acd7  ..(.l.h.
	defb 08fh,057h,0cdh,017h,060h,02fh,01ah,006h	; acdf  .W..`/..
	defb 07ch,0f4h,07ch,060h,098h,070h,0e0h,080h	; ace7  |.|`.p..
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; acef  ........
	defb 000h,07ch,0e2h,0e2h,0feh,0e2h,0e2h,000h	; acf7  .|......
	defb 000h,0fch,0e2h,0fch,0e2h,0e2h,0fch,000h	; acff  ........
	defb 000h,07ch,0e2h,0e0h,0e0h,0e2h,07ch,000h	; ad07  .|....|.
	defb 000h,0fch,0e2h,0e2h,0e2h,0e2h,0fch,000h	; ad0f  ........
	defb 000h,0feh,0e0h,0f8h,0e0h,0e0h,0feh,000h	; ad17  ........
	defb 000h,0feh,0e0h,0e0h,0f8h,0e0h,0e0h,000h	; ad1f  ........
	defb 000h,07ch,0e2h,0e0h,0e6h,0e2h,07eh,000h	; ad27  .|....~.
	defb 000h,0e2h,0e2h,0feh,0e2h,0e2h,0e2h,000h	; ad2f  ........
	defb 000h,07ch,038h,038h,038h,038h,07ch,000h	; ad37  .|8888|.
	defb 000h,00eh,00eh,00eh,00eh,08eh,07ch,000h	; ad3f  ......|.
	defb 000h,0ech,0f0h,0e0h,0f0h,0e8h,0e6h,000h	; ad47  ........
	defb 000h,0e0h,0e0h,0e0h,0e0h,0e0h,0feh,000h	; ad4f  ........
	defb 000h,0c2h,0e6h,0dah,0e2h,0e2h,0e2h,000h	; ad57  ........
	defb 000h,0c2h,0e2h,0f2h,0eah,0e6h,0e2h,000h	; ad5f  ........
	defb 000h,07ch,0e2h,0e2h,0e2h,0e2h,07ch,000h	; ad67  .|....|.
	defb 000h,0fch,0e2h,0e2h,0fch,0e0h,0e0h,000h	; ad6f  ........
	defb 000h,07ch,0e2h,0e2h,0e2h,0eah,07ch,002h	; ad77  .|....|.
	defb 000h,0fch,0e2h,0e4h,0f8h,0e4h,0e2h,000h	; ad7f  ........
	defb 000h,07ch,0e2h,078h,004h,0e2h,07ch,000h	; ad87  .|.x..|.
	defb 000h,0feh,038h,038h,038h,038h,038h,000h	; ad8f  ..88888.
	defb 000h,0e2h,0e2h,0e2h,0e2h,0e2h,07ch,000h	; ad97  ......|.
	defb 000h,0e2h,0e2h,074h,074h,038h,010h,000h	; ad9f  ...tt8..
	defb 000h,0e2h,0e2h,0e2h,0dah,0e6h,0c2h,000h	; ada7  ........
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; adaf  ........
	defb 000h,08eh,08eh,07eh,00eh,08eh,07ch,000h	; adb7  ...~..|.
	defb 000h,0feh,08eh,01ch,038h,070h,0feh,000h	; adbf  ....8p..

; ----------------------------------------------------------------------
; DATOS fichas: Las fichas de la partida: choques, protagonista, enemigos,
;   disparos, tiros, balas, explosiones y trozos. En la cinta, ceros
;   0xadc7..0xaf06  (319 bytes)
DATA_fichas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; adc7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; add7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ade7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; adf7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae07  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae17  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae27  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae37  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae47  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae57  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae67  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae77  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae87  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ae97  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aea7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aeb7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aec7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aed7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aee7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aef7  ...............

; ======================================================================
; CODIGO 0xaf06..0xaf08  (2 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== COLOREAR UNA PIEZA ===== Entrada: 0xD098 fila y columna en caracteres, 0xD09A la tabla (alto, ancho y un atributo por caracter)
; ----------------------------------------------------------------------
colorea:
	jr $+4		;af06   ; salta los dos bytes que dicen donde estan los atributos

; ----------------------------------------------------------------------
; DATOS pAtributosMotor: 0xF1C0, donde estan los atributos de la ventana
;   0xaf08..0xaf0a  (2 bytes)
DATA_pAtributosMotor:
	defw 0f1c0h	; af08

; ======================================================================
; CODIGO 0xaf0a..0xaf45  (59 bytes)
; ======================================================================


colorea_sigue:
	ld a,(0d098h)		;af0a   ; la fila
	ld l,a			;af0d
	ld h,000h		;af0e
	add hl,hl			;af10   ; fila x 32
	add hl,hl			;af11
	add hl,hl			;af12
	add hl,hl			;af13
	add hl,hl			;af14
	ld de,(0af08h)		;af15
	add hl,de			;af19   ; 0xF1C0
	ld a,(0d099h)		;af1a   ; la columna
	ld e,a			;af1d
	ld d,000h		;af1e
	add hl,de			;af20
	ld de,(0d09ah)		;af21   ; la tabla de colores
	ld a,(de)			;af25   ; alto
	inc de			;af26
	ld b,a			;af27
	ld a,(de)			;af28   ; ancho
	inc de			;af29
	ld (0af36h),a		;af2a   ; en el contador de cada fila
	ld c,a			;af2d
	ld a,020h		;af2e
	sub c			;af30   ; lo que falta hasta la fila siguiente
	ld (0af3eh),a		;af31   ; escribe dentro de la instruccion de 0xAF3D
colorea_fila:
	push bc			;af34
	ld b,000h		;af35   ; el ancho lo escribe 0xAF2A
colorea_caracter:
	ld a,(de)			;af37   ; un atributo
	ld (hl),a			;af38   ; a los atributos
	inc de			;af39
	inc hl			;af3a
	djnz colorea_caracter		;af3b   ; todas las columnas
	ld bc,00000h		;af3d   ; y la fila de abajo
	add hl,bc			;af40
	pop bc			;af41
	djnz colorea_fila		;af42   ; todas las filas
	ret			;af44

; ----------------------------------------------------------------------
; DATOS filaMenu: La fila de la flecha del menu, en 0xAF47
;   0xaf45..0xaf48  (3 bytes)
DATA_filaMenu:
	defb 000h,000h,000h	; af45

; ======================================================================
; CODIGO 0xaf48..0xb05b  (275 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== UN VOLCADO QUE NADIE LLAMA ===== Copia de un bufer a otro con LDI seguidos, y sus direcciones (0xB736-0xB742) caen ahora
; en medio de los dibujos. No hay ningun salto, llamada ni puntero a estas entradas en ninguna de las dos partes
; ----------------------------------------------------------------------
volcado_viejo:
	xor a			;af48
	jr volcado_viejo_2_1		;af49   ; salta la otra entrada
volcado_viejo_2:
	ld a,0ebh		;af4b   ; 0xEB es ex de,hl: cambia el sentido de la copia
volcado_viejo_2_1:
	ld (volcado_viejo_linea_1),a		;af4d   ; en los dos sitios
	ld (lafcfh),a		;af50   ; escribe dentro de la instruccion de 0xAFCF
	call volcado_viejo_colores		;af53   ; los colores
	ld hl,volcado_viejo_linea		;af56   ; el bucle de los patrones
	ld (0afd2h),hl		;af59   ; escribe dentro de la instruccion de 0xAFD1
	ld a,000h		;af5c   ; 0 en la cinta: la linea
	ld l,a			;af5e
	ld h,000h		;af5f
	add hl,hl			;af61
	ld de,(0b738h)		;af62   ; por la tabla de lineas
	add hl,de			;af66   ; su sitio en la tabla
	push hl			;af67
	pop ix		;af68
	ld a,000h		;af6a
	srl a		;af6c   ; dos medios caracteres por byte
	ld (0afc8h),a		;af6e   ; escribe dentro de la instruccion de 0xAFC7
	ld hl,0003ch		;af71   ; el paso
	ld de,(0b736h)		;af74
	ld a,070h		;af78   ; 0x70: 112 lineas
	jp volcado_viejo_corta		;af7a
volcado_viejo_colores:
	ld hl,volcado_viejo_linea_1		;af7d   ; el bucle de los colores
	ld (0afd2h),hl		;af80   ; escribe dentro de la instruccion de 0xAFD1
	ld a,000h		;af83   ; 0 en la cinta: la linea
	or a			;af85
	rra			;af86
	rra			;af87
	rra			;af88
	ld l,a			;af89   ; linea / 8
	ld h,000h		;af8a
	add hl,hl			;af8c
	add hl,hl			;af8d   ; x 32
	add hl,hl			;af8e
	add hl,hl			;af8f
	add hl,hl			;af90
	ld a,000h		;af91
	srl a		;af93
	ld e,a			;af95
	ld d,000h		;af96
	add hl,de			;af98
	ld de,(0b742h)		;af99
	add hl,de			;af9d
	ex de,hl			;af9e
	ld hl,volcado_viejo_ldi		;af9f
	ld bc,00040h		;afa2
	add hl,bc			;afa5   ; donde cortar la ristra de LDI
	push hl			;afa6
	ld (hl),0c9h		;afa7   ; un ret en su sitio
	ex de,hl			;afa9
	ld de,(0b740h)		;afaa
	ld a,070h		;afae   ; 112 lineas / 8: las catorce filas
	or a			;afb0
	rra			;afb1
	rra			;afb2
	rra			;afb3
	jr volcado_viejo_linea_1		;afb4
volcado_viejo_corta:
	ld bc,volcado_viejo_ldi		;afb6
	add hl,bc			;afb9
	push hl			;afba
	ld (hl),0c9h		;afbb   ; el ret, segun el ancho
volcado_viejo_linea:
	ld l,(ix+000h)		;afbd   ; la direccion de la linea
	inc ix		;afc0
	ld h,(ix+000h)		;afc2
	inc ix		;afc5
	ld bc,00000h		;afc7
	add hl,bc			;afca
volcado_viejo_linea_1:
	ex de,hl			;afcb
	call volcado_viejo_ldi		;afcc   ; copia una linea, en un sentido o en el otro
L_AFCF:
	ex de,hl			;afcf
	dec a			;afd0
	jp nz,volcado_viejo_linea		;afd1   ; todas las lineas
	pop hl			;afd4
	ld (hl),0edh		;afd5   ; y repone el LDI
	ret			;afd7
volcado_viejo_ldi:
	ldi		;afd8   ; sesenta y seis LDI seguidos: se entra siempre por el primero y el ret puesto a mano decide cuantos
	ldi		;afda
	ldi		;afdc
	ldi		;afde
	ldi		;afe0
	ldi		;afe2
	ldi		;afe4
	ldi		;afe6
	ldi		;afe8
	ldi		;afea
	ldi		;afec
	ldi		;afee
	ldi		;aff0
	ldi		;aff2
	ldi		;aff4
	ldi		;aff6
	ldi		;aff8
	ldi		;affa
	ldi		;affc
	ldi		;affe
	ldi		;b000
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
	ret			;b05a

; ----------------------------------------------------------------------
; DATOS relleno_b05b: Relleno
;   0xb05b..0xb074  (25 bytes)
DATA_relleno_b05b:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b05b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; b06b  .........

; ----------------------------------------------------------------------
; DATOS coloresMSX: El color del MSX de cada atributo: tinta en los bits 0-2,
;   papel en los 3-5 y brillo en el 6
;   0xb074..0xb0f4  (128 bytes)
DATA_coloresMSX:
	defb 011h,041h,081h,0d1h,021h,071h,0a1h,0f1h	; b074  .A..!q..
	defb 014h,044h,084h,0d4h,024h,074h,0a4h,0f4h	; b07c  .D..$t..
	defb 018h,048h,088h,0d8h,028h,078h,0a8h,0f8h	; b084  .H..(x..
	defb 01dh,04dh,08dh,0ddh,02dh,07dh,0adh,0fdh	; b08c  .M..-}..
	defb 012h,042h,082h,0d2h,022h,072h,0a2h,0f2h	; b094  .B.."r..
	defb 017h,047h,087h,0d7h,027h,077h,0a7h,0f7h	; b09c  .G..'w..
	defb 01ah,04ah,08ah,0dah,02ah,07ah,0aah,0fah	; b0a4  .J..*z..
	defb 01fh,04fh,08fh,0dfh,02fh,07fh,0afh,0ffh	; b0ac  .O../...
	defb 011h,051h,091h,0d1h,031h,071h,0b1h,0f1h	; b0b4  .Q..1q..
	defb 015h,055h,095h,0d5h,035h,075h,0b5h,0f5h	; b0bc  .U..5u..
	defb 019h,059h,099h,0d9h,039h,079h,0b9h,0f9h	; b0c4  .Y..9y..
	defb 01dh,05dh,09dh,0ddh,03dh,07dh,0bdh,0fdh	; b0cc  .]..=}..
	defb 013h,053h,093h,0d3h,033h,073h,0b3h,0f3h	; b0d4  .S..3s..
	defb 017h,057h,097h,0d7h,037h,077h,0b7h,0f7h	; b0dc  .W..7w..
	defb 01bh,05bh,09bh,0dbh,03bh,07bh,0bbh,0fbh	; b0e4  .[..;{..
	defb 01fh,05fh,09fh,0dfh,03fh,07fh,0bfh,0ffh	; b0ec  ._..?...

; ----------------------------------------------------------------------
; DATOS barra: Las 32 direcciones de la VRAM de la barra de energia, de arriba
;   abajo
;   0xb0f4..0xb134  (64 bytes)
DATA_barra:
	defw 011b0h,011b1h,011b2h,011b3h,011b4h,011b5h,011b6h,011b7h	; b0f4
	defw 012b0h,012b1h,012b2h,012b3h,012b4h,012b5h,012b6h,012b7h	; b104
	defw 013b0h,013b1h,013b2h,013b3h,013b4h,013b5h,013b6h,013b7h	; b114
	defw 014b0h,014b1h,014b2h,014b3h,014b4h,014b5h,014b6h,014b7h	; b124

; ----------------------------------------------------------------------
; DATOS resto_b134: La barra en las direcciones de una pantalla de Spectrum
;   (0x48A1-0x4FC1). No las lee nadie
;   0xb134..0xb154  (32 bytes)
DATA_resto_b134:
	defw 048a1h,049a1h,04aa1h,04ba1h,04ca1h,04da1h,04ea1h,04fa1h	; b134
	defw 048c1h,049c1h,04ac1h,04bc1h,04cc1h,04dc1h,04ec1h,04fc1h	; b144

; ----------------------------------------------------------------------
; DATOS lineasBufer: La direccion de cada una de las 112 lineas del bufer. En
;   la cinta van las de otra version (de 0x6CA0 en adelante); 0x41D9 pone las
;   buenas
;   0xb154..0xb234  (224 bytes)
DATA_lineasBufer:
	defw 06ca0h,06cbeh,06cdch,06cfah,06d18h,06d36h,06d54h,06d72h	; b154
	defw 06d90h,06daeh,06dcch,06deah,06e08h,06e26h,06e44h,06e62h	; b164
	defw 06e80h,06e9eh,06ebch,06edah,06ef8h,06f16h,06f34h,06f52h	; b174
	defw 06f70h,06f8eh,06fach,06fcah,06fe8h,07006h,07024h,07042h	; b184
	defw 07060h,0707eh,0709ch,070bah,070d8h,070f6h,07114h,07132h	; b194
	defw 07150h,0716eh,0718ch,071aah,071c8h,071e6h,07204h,07222h	; b1a4
	defw 07240h,0725eh,0727ch,0729ah,072b8h,072d6h,072f4h,07312h	; b1b4
	defw 07330h,0734eh,0736ch,0738ah,073a8h,073c6h,073e4h,07402h	; b1c4
	defw 07420h,0743eh,0745ch,0747ah,07498h,074b6h,074d4h,074f2h	; b1d4
	defw 07510h,0752eh,0754ch,0756ah,07588h,075a6h,075c4h,075e2h	; b1e4
	defw 07600h,0761eh,0763ch,0765ah,07678h,07696h,076b4h,076d2h	; b1f4
	defw 076f0h,0770eh,0772ch,0774ah,07768h,07786h,077a4h,077c2h	; b204
	defw 077e0h,077feh,0781ch,0783ah,07858h,07876h,07894h,078b2h	; b214
	defw 078d0h,078eeh,0790ch,0792ah,07948h,07966h,07984h,079a2h	; b224

; ======================================================================
; CODIGO 0xb234..0xb29e  (106 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LOS CHOQUES ===== La caja que se prueba va en 0xD098 (Y, X) y 0xD0A0/0xD0A2 (alto y ancho); la lista, en 0xD09A: clase, Y, X, alto
; y ancho por ficha, con un 0 en las vacias y 0xFF al final. Deja en 0xD09C cual es (0xFFFF, ninguna) y en 0xD09E su ficha
; ----------------------------------------------------------------------
busca_choque:
	ld ix,(0d09ah)		;b234   ; la lista
	ld iy,0d098h		;b238   ; la caja
	ld hl,00000h		;b23c   ; el numero de orden
	ld (0d09ch),hl		;b23f   ; a cual ha tocado
	jr busca_choque_ficha		;b242   ; empieza por la 0
busca_choque_mira:
	call se_tocan		;b244
	ld a,000h		;b247   ; lo escribe 0xB26C: 1 si se tocan
	or a			;b249
	jr z,busca_choque_otra		;b24a   ; no se tocan: otra
	ld (0d09eh),ix		;b24c   ; aqui esta
	ret			;b250   ; vuelve con la ficha en 0xD09E
busca_choque_otra:
	ld de,00007h		;b251   ; 7 en la cinta; el programa pone 5 (decorado) o 12 (enemigos)
	add ix,de		;b254
busca_choque_ficha:
	ld a,(ix+000h)		;b256   ; su clase
	cp 0ffh		;b259   ; fin de la lista
	jr z,busca_choque_nada		;b25b
	or a			;b25d
	jr z,busca_choque_otra		;b25e   ; un hueco: otra
	inc (iy+004h)		;b260   ; una mas
	jr busca_choque_mira		;b263
busca_choque_nada:
	ld hl,0ffffh		;b265
	ld (0d09ch),hl		;b268   ; a cual ha tocado
	ret			;b26b   ; vuelve con 0xFFFF
se_tocan:
	xor a			;b26c   ; de momento, no
	ld (0b248h),a		;b26d   ; escribe dentro de la instruccion de 0xB247
	ld a,(ix+001h)		;b270   ; su Y
	sub (iy+000h)		;b273   ; menos la de la caja
	jr nc,se_tocan_alto		;b276   ; la ficha empieza mas abajo
	neg		;b278   ; en positivo
	cp (ix+003h)		;b27a   ; cabe en el alto de la ficha?
	ret nc			;b27d   ; no
	jr se_tocan_x		;b27e
se_tocan_alto:
	cp (iy+008h)		;b280   ; empieza mas arriba: cabe en el alto de la caja?
	ret nc			;b283   ; no llega
se_tocan_x:
	ld a,(ix+002h)		;b284   ; y lo mismo con la X
	sub (iy+001h)		;b287   ; su X
	jr nc,se_tocan_ancho		;b28a   ; la ficha empieza mas a la derecha
	neg		;b28c
	cp (ix+004h)		;b28e   ; cabe en el ancho de la ficha?
	jr c,se_tocan_si		;b291   ; si: se tocan
	ret			;b293
se_tocan_ancho:
	cp (iy+00ah)		;b294   ; o en el de la caja
	ret nc			;b297   ; no llega
se_tocan_si:
	ld a,001h		;b298   ; se tocan
	ld (0b248h),a		;b29a   ; escribe dentro de la instruccion de 0xB247
	ret			;b29d

; ----------------------------------------------------------------------
; DATOS relleno_b29e: Relleno entre las dos busquedas
;   0xb29e..0xb2a2  (4 bytes)
DATA_relleno_b29e:
	defb 000h,000h,000h,000h	; b29e

; ======================================================================
; CODIGO 0xb2a2..0xb311  (111 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; La misma busqueda con las fichas de cinco bytes y una sola clase: en la primera parte, la 4 (escaleras); en la segunda la clase la escribe
; el programa: 2, el ascensor; 8, las escaleras
; ----------------------------------------------------------------------
busca_clase:
	ld ix,(0d09ah)		;b2a2   ; la lista
	ld iy,0d098h		;b2a6   ; la caja
	ld hl,0ffffh		;b2aa   ; el numero de orden, desde -1
	ld (0d09ch),hl		;b2ad   ; a cual ha tocado
	jr busca_clase_ficha		;b2b0
busca_clase_mira:
	call se_tocan_b		;b2b2
	ld a,000h		;b2b5
	or a			;b2b7
	jr z,busca_clase_otra		;b2b8   ; no se tocan: otra
	ld (0d09eh),ix		;b2ba   ; aqui esta
	ret			;b2be
busca_clase_otra:
	ld de,00005h		;b2bf   ; cinco bytes por ficha
	add ix,de		;b2c2
busca_clase_ficha:
	ld a,(ix+000h)		;b2c4   ; su clase
	cp 0ffh		;b2c7   ; fin
	jr z,busca_clase_nada		;b2c9
	cp 004h		;b2cb   ; la que se busca
	jr nz,busca_clase_otra		;b2cd   ; no es de esa clase: otra
	inc (iy+004h)		;b2cf   ; cual es
	jr busca_clase_mira		;b2d2
busca_clase_nada:
	ld hl,0ffffh		;b2d4
	ld (0d09ch),hl		;b2d7   ; a cual ha tocado
	ret			;b2da
se_tocan_b:
	xor a			;b2db
	ld (0b2b6h),a		;b2dc   ; escribe dentro de la instruccion de 0xB2B5
	ld a,(ix+001h)		;b2df   ; su Y
	sub (iy+000h)		;b2e2   ; la Y de la caja
	jr nc,se_tocan_b_alto		;b2e5   ; la ficha empieza mas abajo
	neg		;b2e7
	cp (ix+003h)		;b2e9   ; cabe en su alto?
	ret nc			;b2ec
	jr se_tocan_b_x		;b2ed
se_tocan_b_alto:
	cp (iy+008h)		;b2ef   ; su alto
	ret nc			;b2f2   ; no llega
se_tocan_b_x:
	ld a,(ix+002h)		;b2f3   ; su X
	sub (iy+001h)		;b2f6   ; su X
	jr nc,se_tocan_b_ancho		;b2f9   ; la ficha empieza mas a la derecha
	neg		;b2fb
	cp (ix+004h)		;b2fd   ; cabe en su ancho?
	jr c,se_tocan_b_si		;b300   ; si: se tocan
	ret			;b302
se_tocan_b_ancho:
	cp (iy+00ah)		;b303   ; su ancho
	ret nc			;b306
se_tocan_b_si:
	ld a,001h		;b307   ; se tocan
	ld (0b2b6h),a		;b309   ; escribe dentro de la instruccion de 0xB2B5
	ret			;b30c
pinta:
	jr $+79		;b30d   ; a 0xB35C: pinta el dibujo de 0xD09A en 0xD098
pinta_medido:
	jr $+91		;b30f   ; con el alto y el ancho ya puestos. No la usa nadie

; ----------------------------------------------------------------------
; DATOS dibujoVars: Las cuentas del dibujo que se pinta: medidas, tabla de
;   lineas, que parte se ve y el bufer de una linea (0xB31D)
;   0xb311..0xb35c  (75 bytes)
DATA_dibujoVars:
	defb 000h,000h,054h,0b1h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b311  ..T.............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b321  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b331  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b341  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b351  ...........

; ======================================================================
; CODIGO 0xb35c..0xb576  (538 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== PINTAR UN DIBUJO ===== No pinta en la pantalla, sino en un bufer de 30 columnas x 112 lineas. Un dibujo es su alto en lineas, su
; ancho en medios caracteres y, por linea, ancho/2 bytes de dibujo y ancho/2 de mascara, con un 1 donde se ve el fondo. La X va tambien en
; medios caracteres: si es impar el dibujo se corre cuatro puntos
; ----------------------------------------------------------------------
pinta_dibujo:
	ld hl,(0d09ah)		;b35c   ; el dibujo
	ld c,(hl)			;b35f   ; alto
	inc hl			;b360
	ld b,(hl)			;b361   ; ancho
	inc hl			;b362
	ld (0d09ah),hl		;b363   ; detras van las lineas
	ld (0b311h),bc		;b366   ; a 0xB311
pinta_medido_1:
	ld ix,0d098h		;b36a   ; los parametros
	ld iy,0b317h		;b36e   ; las cuentas de aqui
	call recorta		;b372   ; que parte se ve
	call elige_lector		;b375   ; recto o corrido
	call pon_colores		;b378   ; los colores
	call salta_lineas		;b37b   ; se salta lo que no se ve
	call pinta_lineas		;b37e   ; y pinta
	ret			;b381
recorta:
	ld a,(0b312h)		;b382   ; ancho en medios caracteres
	srl a		;b385   ; a caracteres
	ld c,(ix+001h)		;b387   ; la X
	srl c		;b38a   ; a caracteres; el bit que sale dice si va corrido
	jr nc,recorta_x		;b38c
	inc a			;b38e   ; corrido ocupa uno mas
recorta_x:
	ld (iy+003h),a		;b38f   ; a los caracteres que se ven
	bit 6,c		;b392   ; X negativa?
	jr z,recorta_x_1		;b394   ; no es negativa
	set 7,c		;b396   ; el bit 6 pasa a ser el signo
recorta_x_1:
	ld (iy+002h),c		;b398   ; la columna
	ld b,(ix+000h)		;b39b   ; la Y
	ld (iy+000h),b		;b39e   ; la linea
	ld a,(0b311h)		;b3a1   ; el alto
	ld (iy+001h),a		;b3a4   ; a las lineas que se ven
	add a,b			;b3a7   ; mas el alto
	ld c,a			;b3a8   ; por donde acaba
recorta_y:
	ld a,(iy+000h)		;b3a9   ; la linea
	ld h,000h		;b3ac   ; arriba, la linea 0
	ld l,070h		;b3ae   ; abajo, la 112
	cp l			;b3b0
	jr nc,recorta_arriba		;b3b1   ; empieza por encima, con la Y negativa, o por debajo
	cp h			;b3b3
	jr nc,recorta_abajo		;b3b4   ; empieza dentro
	ld a,c			;b3b6
	sub h			;b3b7   ; acaba antes de la linea 0: nada
	jr c,no_se_ve		;b3b8
	ld (iy+001h),a		;b3ba   ; solo lo que asoma
	ld (iy+000h),h		;b3bd   ; desde la linea 0
	jr recorta_lados		;b3c0
recorta_arriba:
	add a,(iy+001h)		;b3c2   ; Y negativa: lo que queda
	jp m,no_se_ve		;b3c5   ; nada
	cp (iy+001h)		;b3c8   ; las lineas que se ven
	jr nc,no_se_ve		;b3cb   ; tampoco
	ld (iy+001h),a		;b3cd   ; a las lineas que se ven
	xor a			;b3d0   ; desde la linea 0
	ld (iy+000h),a		;b3d1   ; a la linea
	jr recorta_y		;b3d4
recorta_abajo:
	ld a,c			;b3d6
	cp l			;b3d7   ; se pasa de la 112?
	jr c,recorta_lados		;b3d8   ; acaba dentro: no se corta
	ld b,(iy+000h)		;b3da   ; la linea
	ld a,l			;b3dd   ; hasta el borde
	sub b			;b3de   ; 112 menos la linea
	ld (iy+001h),a		;b3df   ; a las lineas que se ven
recorta_lados:
	ld c,(iy+003h)		;b3e2   ; los caracteres
	xor a			;b3e5   ; ninguno se salta por la izquierda
	ld (iy+004h),a		;b3e6   ; a los que se saltan
	ld a,(iy+002h)		;b3e9   ; la columna
	ld d,a			;b3ec
	add a,c			;b3ed   ; mas el ancho
	ld e,a			;b3ee   ; por donde acaba
	ld a,d			;b3ef
	ld h,000h		;b3f0   ; la columna 0
	ld l,01eh		;b3f2   ; la 30
	cp l			;b3f4
	jr nc,recorta_x_negativa		;b3f5   ; X negativa: empieza fuera por la izquierda
	cp h			;b3f7
	jr nc,recorta_derecha		;b3f8   ; empieza dentro
	ld a,e			;b3fa
	sub h			;b3fb
	jr c,no_se_ve		;b3fc   ; no llega a asomar
	jr z,no_se_ve		;b3fe   ; tampoco
recorta_izquierda:
	ld (iy+003h),a		;b400   ; a los caracteres que se ven
	ld a,h			;b403   ; desde la columna 0
	ld (iy+002h),a		;b404   ; a la columna
	sub d			;b407   ; la columna, en positivo
	ld (iy+004h),a		;b408   ; los que se saltan
	ret			;b40b
recorta_x_negativa:
	add a,c			;b40c
	sub h			;b40d
	jp m,no_se_ve		;b40e
	jr z,no_se_ve		;b411   ; nada
	cp c			;b413
	jr nc,no_se_ve		;b414
	push af			;b416
	sub c			;b417
	ld d,a			;b418
	pop af			;b419
	jr recorta_izquierda		;b41a
recorta_derecha:
	ld a,e			;b41c
	cp l			;b41d
	ret c			;b41e   ; cabe entero
	ld a,l			;b41f   ; hasta la columna 30
	sub d			;b420   ; 30 menos la columna
	ld (iy+003h),a		;b421   ; a los caracteres que se ven
	ret			;b424
no_se_ve:
	xor a			;b425   ; cero lineas: no se pinta
	ld (iy+001h),a		;b426   ; a las lineas que se ven
	ret			;b429
salta_lineas:
	ld a,(0d098h)		;b42a   ; la Y
	sub (iy+000h)		;b42d   ; menos la primera linea que se ve
	ld hl,00000h		;b430
	jr z,salta_lineas_fin		;b433   ; ninguna
	bit 7,a		;b435
	jr z,salta_lineas_n		;b437
	neg		;b439
salta_lineas_n:
	ld b,a			;b43b
	ld a,(0b312h)		;b43c   ; el ancho: lo que ocupa cada linea
	ld e,a			;b43f
	ld d,000h		;b440
salta_lineas_una:
	add hl,de			;b442
	djnz salta_lineas_una		;b443   ; por cada linea que se salta
salta_lineas_fin:
	ld de,(0d09ah)		;b445   ; el puntero
	add hl,de			;b449   ; el dibujo, desde la primera que se ve
	ld (0d09ah),hl		;b44a   ; al puntero
	ret			;b44d

; ----------------------------------------------------------------------
; Pone en 0xB511 la rutina que lee cada linea: 0xB567 si la X es par, 0xB541 si es impar
; ----------------------------------------------------------------------
elige_lector:
	ld a,(0b312h)		;b44e   ; el ancho
	bit 0,(ix+001h)		;b451   ; bit 0 de la X
	jr nz,elige_corrido		;b455
	ld (0b56bh),a		;b457   ; los bytes por linea
	ld hl,lee_linea		;b45a
	srl a		;b45d   ; los de dibujo
	ld c,a			;b45f
	jr elige_pon		;b460
elige_corrido:
	srl a		;b462   ; los de dibujo
	ld (0b545h),a		;b464   ; escribe dentro de la instruccion de 0xB544
	ld (0b551h),a		;b467   ; y los de mascara
	inc a			;b46a   ; uno mas, por lo que asoma al correrla
	ld c,a			;b46b
	add a,c			;b46c
	ld (0b560h),a		;b46d   ; dibujo y mascara, para rrd
	ld hl,lee_linea_corrida		;b470
elige_pon:
	ld (0b512h),hl		;b473   ; el call de 0xB511
	ld a,c			;b476   ; los bytes que hay del dibujo a su mascara
	ld (0b532h),a		;b477   ; escribe dentro de la instruccion de 0xB530
	ret			;b47a

; ----------------------------------------------------------------------
; Los atributos son como los de un Spectrum: tinta en los bits 0-2 y papel en los 3-5. El dibujo cambia la tinta (y los bits 6 y 7) y respeta
; el papel; donde hay un 0x40 no toca nada
; ----------------------------------------------------------------------
pon_colores:
	ld a,(iy+001h)		;b47b   ; las lineas que se ven
	or a			;b47e
	ret z			;b47f   ; no se ve
	ld a,(iy+000h)		;b480   ; la linea
	srl a		;b483
	srl a		;b485
	srl a		;b487   ; / 8
	ld l,a			;b489   ; la fila
	ld h,000h		;b48a
	ld a,(ix+000h)		;b48c   ; la Y
	and 007h		;b48f   ; no empieza en un caracter justo?
	ld a,004h		;b491   ; 0x04: inc b
	jr nz,pon_colores_filas		;b493   ; no: ocupa una fila mas
	xor a			;b495   ; si: un nop en vez del inc b
pon_colores_filas:
	ld (pon_colores_tinta),a		;b496   ; el inc b de 0xB4BD
	ld de,0f1c1h		;b499   ; 0xF1C1: la fila 0, columna 0 de la ventana
	add hl,hl			;b49c
	add hl,hl			;b49d
	add hl,hl			;b49e
	add hl,hl			;b49f   ; x 32
	add hl,hl			;b4a0
	add hl,de			;b4a1
	ld d,000h		;b4a2
	ld e,(iy+002h)		;b4a4   ; la columna
	add hl,de			;b4a7
	ld a,(iy+003h)		;b4a8   ; los caracteres que se ven
	ld (0b4c8h),a		;b4ab   ; el ancho, a la cuenta de 0xB4C7
	ld a,(iy+001h)		;b4ae   ; las lineas que se ven
	srl a		;b4b1   ; / 8
	srl a		;b4b3
	srl a		;b4b5
	ld b,001h		;b4b7
	or a			;b4b9
	jr z,pon_colores_tinta_1		;b4ba   ; menos de ocho lineas: una fila
	ld b,a			;b4bc
pon_colores_tinta:
	inc b			;b4bd   ; inc b o nada; lo escribe 0xB496
pon_colores_tinta_1:
	ld a,(0d1bch)		;b4be   ; el color que se pide
	and 0c7h		;b4c1   ; tinta y los dos bits de arriba
	ld (0b4d2h),a		;b4c3   ; escribe dentro de la instruccion de 0xB4D1
pon_colores_fila:
	push bc			;b4c6
	ld b,000h		;b4c7   ; el ancho lo escribe 0xB4AB
	push hl			;b4c9
pon_colores_caracter:
	ld a,(hl)			;b4ca
	cp 040h		;b4cb   ; 0x40: intocable
	jr z,pon_colores_sigue		;b4cd
	and 038h		;b4cf   ; su papel
	or 000h		;b4d1   ; la tinta nueva; la escribe 0xB4C3
	ld (hl),a			;b4d3
pon_colores_sigue:
	inc hl			;b4d4
	djnz pon_colores_caracter		;b4d5   ; todas las columnas
	pop hl			;b4d7   ; a la fila de abajo
	ld de,00020h		;b4d8
	add hl,de			;b4db
	pop bc			;b4dc
	djnz pon_colores_fila		;b4dd   ; todas las filas
	ret			;b4df

; ----------------------------------------------------------------------
; IX = el sitio de la linea A en la tabla que el programa hizo al empezar: 112 direcciones
; ----------------------------------------------------------------------
linea_del_bufer:
	ld l,a			;b4e0
	ld h,000h		;b4e1
	ld de,(0b313h)		;b4e3   ; la tabla de lineas
	add hl,hl			;b4e7   ; dos bytes por linea
	add hl,de			;b4e8
	push hl			;b4e9
	pop ix		;b4ea
	ret			;b4ec
pinta_lineas:
	ld a,(iy+003h)		;b4ed   ; los caracteres que se ven
	ld (0b52eh),a		;b4f0   ; escribe dentro de la instruccion de 0xB52D
	ld a,(iy+002h)		;b4f3   ; los que se saltan
	ld (0b51fh),a		;b4f6   ; escribe dentro de la instruccion de 0xB51E
	ld hl,0b31dh		;b4f9   ; el bufer de una linea
	ld de,(0b31bh)		;b4fc   ; lo que hay hasta su mascara
	add hl,de			;b500
	ld (0b52bh),hl		;b501   ; escribe dentro de la instruccion de 0xB529
	ld a,(iy+000h)		;b504   ; la linea
	call linea_del_bufer		;b507   ; IX, su sitio en la tabla de lineas
	ld a,(iy+001h)		;b50a   ; las lineas que se ven
	or a			;b50d
	ret z			;b50e   ; nada que pintar
	ld b,a			;b50f   ; cuantas lineas
pinta_linea:
	push bc			;b510
	call lee_linea		;b511   ; lee la linea: 0xB567 o 0xB541
	ld l,(ix+000h)		;b514   ; la direccion en el bufer
	inc ix		;b517
	ld h,(ix+000h)		;b519   ; la direccion de la linea
	inc ix		;b51c
	ld de,00000h		;b51e   ; 0 en la cinta: la columna
	add hl,de			;b521
	push hl			;b522
	ld de,(0b315h)		;b523   ; del bufer en el que se escribe al que se lee: 0, es el mismo
	add hl,de			;b527
	pop de			;b528
	ld iy,0b31dh		;b529   ; el bufer de una linea
	ld b,004h		;b52d   ; cuantos caracteres; lo escribe 0xB4F0
pinta_byte:
	ld a,(hl)			;b52f   ; lo que habia
	and (iy+003h)		;b530   ; lo que deja la mascara
	or (iy+000h)		;b533   ; y encima el dibujo
	ld (de),a			;b536
	inc iy		;b537
	inc de			;b539   ; el byte siguiente
	inc hl			;b53a
	djnz pinta_byte		;b53b   ; todos los caracteres
	pop bc			;b53d
	djnz pinta_linea		;b53e   ; a la linea de abajo
	ret			;b540
lee_linea_corrida:
	ld de,0b31dh		;b541   ; el bufer de una linea
	ld bc,00002h		;b544   ; los bytes de dibujo; los escribe 0xB464
	ld hl,(0d09ah)		;b547   ; el puntero
	ldir		;b54a   ; el dibujo
	ld a,00fh		;b54c   ; un 0 detras del dibujo y un 0xF delante de la mascara
	ld (de),a			;b54e
	inc de			;b54f
	ld bc,00002h		;b550
	ldir		;b553   ; la mascara
	ld (0d09ah),hl		;b555   ; al puntero
	ld a,0ffh		;b558   ; y otro 0xF detras
	ld (de),a			;b55a
	ld hl,0b31dh		;b55b   ; el bufer de una linea
	xor a			;b55e   ; entra un 0 por la izquierda del dibujo
	ld b,006h		;b55f
lee_linea_corrida_1:
	rrd		;b561   ; rrd: medio caracter a la derecha
	inc hl			;b563
	djnz lee_linea_corrida_1		;b564   ; todos los bytes
	ret			;b566
lee_linea:
	ld de,0b31dh		;b567   ; el bufer de una linea
	ld bc,00004h		;b56a   ; dibujo y mascara; lo escribe 0xB457
	ld hl,(0d09ah)		;b56d   ; el puntero
	ldir		;b570   ; y deja el puntero en la linea siguiente
	ld (0d09ah),hl		;b572   ; al puntero
	ret			;b575

; ----------------------------------------------------------------------
; DATOS resto_b576: or a / ret: no llega nadie
;   0xb576..0xb578  (2 bytes)
DATA_resto_b576:
	defb 0b7h,0c9h	; b576

; ----------------------------------------------------------------------
; DATOS caminoMuerte: Por donde sube lo que queda del protagonista: 22 parejas
;   de Y y X que se van sumando
;   0xb578..0xb5a4  (44 bytes)
DATA_caminoMuerte:
	defb 0fah,002h	; b578
	defb 0fah,002h	; b57a
	defb 0fah,002h	; b57c
	defb 0f8h,002h	; b57e
	defb 0fah,001h	; b580
	defb 0fah,001h	; b582
	defb 0f9h,001h	; b584
	defb 0fah,001h	; b586
	defb 0f9h,000h	; b588
	defb 0f9h,000h	; b58a
	defb 0fah,0feh	; b58c
	defb 0fbh,0feh	; b58e
	defb 0fdh,0fch	; b590
	defb 0ffh,0fch	; b592
	defb 000h,0fbh	; b594
	defb 003h,0fdh	; b596
	defb 007h,0fdh	; b598
	defb 00ah,0ffh	; b59a
	defb 009h,000h	; b59c
	defb 008h,003h	; b59e
	defb 003h,005h	; b5a0
	defb 0fbh,005h	; b5a2

; ----------------------------------------------------------------------
; DATOS dibujosPiezas: Los dibujos de las 41 piezas del decorado y, al final,
;   los cuatro corazones de energia (0xCA86)
;   0xb5a4..0xcb0e  (5482 bytes)
DATA_dibujosPiezas:
	defb 010h,00ah,000h,000h,000h,000h,07dh,0ffh,0ffh,0fdh,0ffh,000h,000h,000h,002h,000h	; b5a4  ......}.........
	defb 0d7h,0ffh,0ffh,0f0h,0bch,000h,000h,000h,00dh,043h,0eah,0ffh,0ffh,0e0h,010h,000h	; b5b4  .........C......
	defb 000h,000h,01fh,0afh,0fdh,0fah,0bfh,080h,000h,000h,005h,040h,07fh,0ffh,0ffh,0e0h	; b5c4  ...........@....
	defb 000h,000h,000h,000h,01fh,0bfh,0bfh,0ffh,0ffh,0c0h,000h,000h,000h,000h,0adh,005h	; b5d4  ................
	defb 057h,0d5h,07dh,000h,040h,000h,000h,000h,000h,000h,000h,000h,02ah,0d2h,0fah,0a0h	; b5e4  W.}.@.......*...
	defb 028h,000h,000h,000h,000h,001h,057h,0ffh,0ffh,0ebh,0d8h,000h,000h,000h,014h,024h	; b5f4  (.....W........$
	defb 0ffh,0ffh,0fah,000h,080h,000h,000h,005h,0fdh,057h,09fh,0fch,090h,000h,000h,000h	; b604  .........W......
	defb 003h,06ah,0ffh,0eeh,0abh,0f8h,000h,000h,000h,000h,000h,000h,055h,051h,000h,0fch	; b614  .j..........UQ..
	defb 095h,000h,000h,054h,000h,000h,000h,000h,000h,0ffh,0ffh,0aah,0aeh,0ffh,000h,000h	; b624  ...T............
	defb 000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh	; b634  ................
	defb 0ffh,0ffh,010h,016h,0ffh,020h,000h,000h,000h,000h,000h,002h,0fch,000h,000h,000h	; b644  ..... ..........
	defb 00dh,08fh,0e1h,0fch,0a0h,07fh,0e8h,000h,07fh,0ffh,0bfh,0d2h,070h,01ch,003h,055h	; b654  ............p..U
	defb 080h,017h,0ffh,0c0h,000h,000h,000h,001h,080h,0e0h,000h,015h,000h,000h,00fh,0ffh	; b664  ................
	defb 07fh,0f9h,0aah,06ah,01fh,0eah,0aah,0efh,0feh,0b0h,000h,000h,000h,000h,000h,000h	; b674  ...j............
	defb 000h,000h,000h,000h,003h,0ffh,0bfh,0ebh,075h,0fdh,07fh,0f7h,077h,0ffh,0ffh,0f4h	; b684  ........u...w...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,001h,0bfh,03fh,0fch,0ffh,0ffh	; b694  ............?...
	defb 0bfh,0ffh,0ffh,0ffh,0ffh,0eah,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b6a4  ......@.........
	defb 000h,01dh,0d7h,0ffh,07fh,0ffh,0f8h,0feh,0eeh,0feh,0feh,0ffh,0f2h,000h,000h,000h	; b6b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0ebh,0eeh,0bdh,0feh,0e6h,035h,001h,05dh	; b6c4  .............5.]
	defb 0f5h,0d2h,000h,000h,000h,000h,000h,000h,000h,010h,000h,000h,000h,00dh,057h,055h	; b6d4  ..............WU
	defb 0feh,075h,05dh,040h,000h,002h,0a0h,0a8h,000h,000h,000h,000h,000h,000h,001h,0feh	; b6e4  .u]@............
	defb 0a0h,00ah,001h,0ffh,087h,0feh,06bh,0aah,02fh,0aeh,000h,000h,000h,000h,000h,000h	; b6f4  ......k./.......
	defb 000h,000h,000h,080h,000h,000h,03dh,05fh,057h,0ffh,03fh,0f0h,015h,000h,0bfh,0ffh	; b704  ......=_W.?.....
	defb 07ah,0c0h,000h,000h,000h,000h,000h,000h,015h,000h,000h,000h,01fh,0ffh,0ffh,0ffh	; b714  z...............
	defb 05fh,08dh,040h,000h,002h,0a0h,000h,000h,000h,000h,000h,000h,000h,00dh,0bfh,0c0h	; b724  _.@.............
	defb 000h,085h,03fh,0ffh,0ffh,0ffh,03fh,0feh,0a2h,040h,000h,000h,000h,000h,000h,000h	; b734  ..?...?..@......
	defb 000h,000h,000h,008h,007h,0fdh,05fh,0ffh,0ffh,0ffh,0ffh,0ffh,057h,0ffh,055h,0f8h	; b744  ......_.....W.U.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07fh,0ffh,0ffh,0ffh	; b754  ................
	defb 0ffh,0ffh,08fh,0ffh,0eeh,0feh,0dfh,080h,000h,000h,000h,000h,000h,000h,000h,000h	; b764  ................
	defb 000h,000h,000h,000h,001h,07fh,0ffh,0ffh,057h,0fah,0bdh,057h,035h,07fh,05fh,0beh	; b774  ........W..W5._.
	defb 088h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,037h,0ffh,0ffh,002h,000h	; b784  ...........7....
	defb 000h,008h,000h,002h,000h,000h,000h,000h,000h,000h,005h,042h,0a0h,00ah,080h,0a0h	; b794  ...........B....
	defb 041h,07fh,0ffh,0ffh,018h,00ah,000h,000h,000h,000h,000h,0ffh,0ffh,0f8h,07fh,0ffh	; b7a4  A...............
	defb 000h,000h,002h,080h,000h,0ffh,0ffh,0e0h,00fh,0ffh,000h,000h,015h,050h,000h,0ffh	; b7b4  .............P..
	defb 0ffh,040h,003h,0ffh,000h,000h,0bfh,0a8h,000h,0fdh,09eh,000h,001h,0ffh,002h,061h	; b7c4  .@.............a
	defb 0ffh,0f4h,000h,0e0h,000h,000h,000h,07fh,01dh,07fh,0ffh,0eah,000h,080h,000h,000h	; b7d4  ................
	defb 000h,07fh,02bh,0bfh,0ffh,0f4h,000h,000h,000h,000h,000h,039h,0dfh,0afh,0ffh,0fah	; b7e4  ..+........9....
	defb 000h,000h,000h,000h,000h,000h,0ach,0d6h,054h,014h,002h,000h,000h,000h,000h,000h	; b7f4  ........T.......
	defb 0d1h,0ffh,0f8h,0e8h,0afh,000h,000h,000h,000h,000h,0bdh,0ffh,075h,0d5h,057h,000h	; b804  ............u.W.
	defb 000h,000h,000h,000h,07fh,0ffh,0feh,0fah,0bfh,000h,000h,000h,000h,000h,0ffh,0ffh	; b814  ................
	defb 0fdh,0edh,0ffh,000h,000h,000h,000h,000h,0fbh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; b824  ................
	defb 000h,000h,075h,0efh,0deh,0ebh,0f5h,000h,000h,000h,000h,000h,0a3h,07eh,023h,090h	; b834  ..u..........~#.
	defb 0afh,000h,000h,000h,000h,000h,0deh,0abh,0ffh,0fch,0ffh,000h,000h,000h,000h,000h	; b844  ................
	defb 0edh,0f7h,0ffh,0feh,0ffh,000h,000h,000h,000h,000h,0afh,0ffh,0ffh,0f5h,07fh,000h	; b854  ................
	defb 000h,000h,000h,000h,0d5h,0ffh,0ffh,0e8h,0ffh,000h,000h,000h,000h,000h,08fh,0ffh	; b864  ................
	defb 0f7h,075h,0dfh,020h,000h,000h,000h,000h,001h,07eh,0aah,0a9h,0bfh,070h,000h,000h	; b874  .u. .....~...p..
	defb 002h,000h,000h,014h,010h,000h,0cfh,0feh,081h,045h,057h,000h,000h,000h,000h,000h	; b884  .........EW.....
	defb 015h,0ffh,0ebh,0efh,0ffh,0a0h,008h,008h,022h,088h,092h,008h,000h,000h,000h,000h	; b894  ........".......
	defb 0cah,065h,039h,055h,000h,000h,000h,000h,06dh,0a9h,0cdh,092h,000h,000h,000h,000h	; b8a4  .e9U....m.......
	defb 06bh,076h,0dah,0bah,000h,000h,000h,000h,0deh,0edh,057h,05dh,000h,000h,000h,000h	; b8b4  kv........W]....
	defb 0fch,0b9h,0bah,0ffh,000h,000h,000h,000h,057h,012h,095h,0e4h,000h,000h,000h,000h	; b8c4  ........W.......
	defb 0bbh,0edh,07bh,0fah,000h,000h,000h,000h,028h,004h,001h,000h,0fch,07fh,000h,000h	; b8d4  ..{.....(.......
	defb 0fch,0bfh,001h,000h,0fch,07fh,001h,000h,0f8h,07fh,002h,000h,0f0h,07fh,002h,000h	; b8e4  ................
	defb 0f8h,0ffh,001h,000h,0f8h,07fh,002h,000h,0f0h,03fh,00dh,080h,0e0h,03fh,00bh,080h	; b8f4  .........?...?..
	defb 0c0h,01fh,012h,0c0h,0c0h,00fh,003h,030h,0e8h,007h,005h,000h,0f0h,00fh,002h,080h	; b904  .......0........
	defb 0f0h,03fh,007h,000h,0f0h,05fh,009h,080h,0e0h,03fh,00eh,0c0h,0e0h,01fh,00fh,040h	; b914  .?..._...?.....@
	defb 0c0h,01fh,015h,040h,0c0h,00fh,022h,0a0h,080h,00fh,007h,010h,0d0h,007h,00bh,080h	; b924  ...@..".........
	defb 0e0h,02fh,00dh,040h,0c0h,01fh,01ch,0c0h,0c0h,01fh,01fh,020h,080h,00fh,033h,0b0h	; b934  ./.@....... ..3.
	defb 080h,003h,041h,0c4h,000h,001h,00bh,080h,0a0h,02bh,006h,040h,0e0h,01fh,00fh,0c0h	; b944  ..A......+.@....
	defb 0e0h,00fh,00eh,0c0h,0c0h,007h,01bh,030h,0c0h,007h,036h,0f0h,080h,007h,04bh,088h	; b954  .......0..6...K.
	defb 000h,003h,012h,054h,080h,001h,00bh,0a0h,0e0h,00bh,01eh,0d0h,0c0h,007h,00ch,080h	; b964  ...T............
	defb 0c0h,003h,013h,050h,000h,007h,0bbh,0e8h,000h,003h,018h,004h,01dh,050h,0c0h,005h	; b974  ...P.........P..
	defb 03bh,0b0h,080h,003h,00eh,0f8h,080h,003h,03ch,0cch,080h,001h,076h,032h,000h,000h	; b984  ;.......<...v2..
	defb 08ch,0c8h,000h,001h,01fh,0d0h,040h,007h,03eh,0b8h,080h,003h,01fh,0d4h,080h,001h	; b994  ......@.>.......
	defb 04dh,081h,000h,002h,0ffh,010h,000h,001h,04bh,0a8h,000h,003h,09eh,0d4h,000h,000h	; b9a4  M.......K.......
	defb 03ch,0fbh,080h,000h,011h,0d1h,0c0h,004h,03bh,0b0h,080h,002h,03dh,028h,080h,001h	; b9b4  <.......;...=(..
	defb 02ch,0f0h,000h,003h,0c7h,09ch,000h,000h,02ch,0e3h,000h,000h,006h,040h,0c0h,004h	; b9c4  ,.......,....@..
	defb 00ah,0c0h,0e0h,007h,007h,020h,0c0h,007h,00bh,080h,0a0h,00bh,020h,012h,000h,000h	; b9d4  ..... ...... ...
	defb 000h,0fch,000h,000h,000h,000h,000h,0ffh,0ffh,0ech,000h,05fh,0ffh,0ffh,0ffh,0ffh	; b9e4  ..........._....
	defb 000h,000h,003h,0bfh,000h,000h,000h,000h,000h,0ffh,0ffh,0d0h,000h,02fh,0ffh,0ffh	; b9f4  ............./..
	defb 0ffh,0ffh,000h,000h,006h,07fh,0c0h,000h,000h,000h,000h,0ffh,0ffh,0a0h,000h,017h	; ba04  ................
	defb 0ffh,0ffh,0ffh,0ffh,000h,000h,00dh,0bfh,0e0h,000h,000h,000h,000h,0ffh,0ffh,0c0h	; ba14  ................
	defb 000h,00bh,0ffh,0ffh,0ffh,0ffh,000h,000h,00ch,0dfh,0f0h,000h,000h,000h,000h,0ffh	; ba24  ................
	defb 0ffh,080h,000h,005h,0ffh,0ffh,0ffh,0ffh,000h,000h,039h,09bh,0f0h,000h,000h,000h	; ba34  ..........9.....
	defb 000h,0ffh,0ffh,000h,000h,002h,0ffh,0ffh,0ffh,0ffh,000h,000h,03eh,0beh,0fch,000h	; ba44  ............>...
	defb 000h,000h,000h,0ffh,0feh,080h,000h,000h,07fh,0ffh,0ffh,0ffh,000h,000h,07fh,0f6h	; ba54  ................
	defb 0efh,000h,000h,000h,000h,0ffh,0fdh,000h,000h,000h,02fh,0ffh,0ffh,0ffh,000h,000h	; ba64  ........../.....
	defb 0f7h,073h,07fh,000h,000h,000h,000h,0ffh,0fah,000h,000h,000h,01fh,0ffh,0ffh,0ffh	; ba74  .s..............
	defb 000h,000h,0efh,0bdh,0bfh,0c0h,000h,000h,000h,0ffh,0fch,000h,000h,000h,00bh,0ffh	; ba84  ................
	defb 0ffh,0ffh,000h,001h,06eh,0cch,06fh,060h,000h,000h,000h,0ffh,0f8h,000h,000h,000h	; ba94  ....n.o`........
	defb 007h,0ffh,0ffh,0ffh,000h,000h,0d5h,0b1h,03fh,0b0h,000h,000h,000h,0ffh,0fch,000h	; baa4  ........?.......
	defb 000h,000h,002h,0ffh,0ffh,0ffh,000h,001h,04ah,020h,02bh,0d0h,000h,000h,000h,0ffh	; bab4  ........J +.....
	defb 0f8h,000h,000h,000h,001h,07fh,0ffh,0ffh,000h,003h,0a8h,000h,011h,09ch,000h,000h	; bac4  ................
	defb 000h,0ffh,0f0h,000h,000h,000h,000h,0bfh,0ffh,0ffh,000h,002h,0d0h,002h,002h,0d7h	; bad4  ................
	defb 000h,000h,000h,0ffh,0e8h,000h,000h,000h,000h,05fh,0ffh,0ffh,000h,005h,0e0h,080h	; bae4  ........._......
	defb 000h,0e2h,080h,000h,000h,0ffh,0f0h,000h,000h,000h,000h,03fh,0ffh,0ffh,000h,002h	; baf4  ...........?....
	defb 0a3h,0ebh,0ffh,068h,0c0h,000h,000h,0ffh,0f8h,000h,000h,000h,000h,01fh,0ffh,0ffh	; bb04  ...h............
	defb 000h,001h,080h,0efh,0ffh,0d6h,020h,000h,000h,0ffh,0f4h,000h,000h,000h,000h,00fh	; bb14  ...... .........
	defb 0ffh,0ffh,000h,005h,068h,035h,0efh,0efh,0a0h,000h,000h,0ffh,0e0h,000h,000h,000h	; bb24  ....h5..........
	defb 000h,007h,0ffh,0ffh,000h,003h,0d4h,086h,07fh,0f7h,090h,000h,000h,0ffh,0c0h,000h	; bb34  ................
	defb 000h,000h,000h,003h,0ffh,0ffh,000h,015h,060h,04ah,0bfh,0edh,0d0h,000h,000h,0ffh	; bb44  ........`J......
	defb 080h,000h,000h,000h,000h,005h,0ffh,0ffh,000h,01ah,0d0h,09bh,0bdh,0fdh,0e8h,000h	; bb54  ................
	defb 000h,0ffh,0c0h,000h,000h,000h,000h,003h,0ffh,0ffh,000h,02eh,020h,032h,0feh,0fah	; bb64  ............ 2..
	defb 0f8h,000h,000h,0ffh,080h,000h,000h,000h,000h,001h,0ffh,0ffh,000h,018h,080h,099h	; bb74  ................
	defb 0bfh,0fdh,0ech,000h,000h,0ffh,040h,000h,000h,000h,000h,000h,0ffh,0ffh,000h,021h	; bb84  ......@........!
	defb 02eh,0e6h,00fh,076h,0fch,000h,000h,0feh,080h,000h,000h,000h,000h,001h,07fh,0ffh	; bb94  ...v............
	defb 000h,049h,0cch,0cah,0cbh,0cfh,0feh,000h,000h,0ffh,000h,000h,000h,000h,000h,000h	; bba4  .I..............
	defb 0bfh,0ffh,000h,036h,082h,037h,067h,0f7h,0f3h,000h,000h,0feh,080h,000h,000h,000h	; bbb4  ...6.7g.........
	defb 000h,000h,05fh,0ffh,000h,04ah,0d0h,0bdh,0c0h,0f9h,0ddh,080h,000h,0fdh,000h,000h	; bbc4  .._..J..........
	defb 000h,000h,000h,000h,02fh,0ffh,000h,03fh,020h,0e7h,060h,03eh,0f7h,0c0h,000h,0f8h	; bbd4  ..../..? .`>....
	defb 000h,000h,000h,000h,000h,000h,017h,0ffh,002h,0ach,08ah,08bh,0a8h,08bh,0edh,0c0h	; bbe4  ................
	defb 000h,0d0h,000h,000h,000h,000h,000h,000h,002h,0ffh,005h,06eh,061h,037h,07ah,002h	; bbf4  ...........na7z.
	defb 0f2h,078h,000h,0a0h,000h,000h,000h,000h,000h,000h,000h,05fh,00ah,0bch,03ah,0aeh	; bc04  .x........._..:.
	defb 06ch,000h,0ffh,0dfh,000h,0c0h,000h,000h,000h,000h,000h,000h,000h,02fh,018h,00eh	; bc14  l............/..
	defb 000h,000h,000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,000h,000h	; bc24  ................
	defb 000h,000h,000h,000h,003h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h	; bc34  ................
	defb 000h,000h,00fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h	; bc44  ................
	defb 017h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,080h,000h,000h,000h,000h,000h,000h,06fh,0ffh	; bc54  ..............o.
	defb 0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h,000h,001h,0ffh,0ffh,0ffh,0ffh	; bc64  ................
	defb 0ffh,0ffh,0f4h,000h,000h,000h,000h,000h,000h,00ah,0dfh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc74  ................
	defb 000h,000h,000h,000h,000h,000h,000h,0fdh,0ebh,0ffh,0ffh,0ffh,0ffh,00ch,000h,000h	; bc84  ................
	defb 000h,000h,000h,000h,0f3h,02eh,095h,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h	; bc94  ................
	defb 000h,007h,0ach,001h,057h,0ffh,0ffh,0feh,080h,000h,000h,000h,000h,000h,001h,07eh	; bca4  ....W..........~
	defb 081h,020h,02fh,0ffh,0ffh,0f8h,000h,000h,000h,000h,000h,000h,005h,0d1h,02bh,0c8h	; bcb4  . /...........+.
	defb 0dah,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,000h,01fh,02ah,03fh,03eh,06eh,0ffh	; bcc4  ...........*?>n.
	defb 0ffh,0c0h,000h,000h,000h,000h,000h,000h,03ch,090h,07bh,007h,0e9h,0ffh,0ffh,080h	; bcd4  ........<.{.....
	defb 000h,000h,000h,000h,000h,000h,06bh,0c0h,027h,003h,060h,0ffh,0feh,000h,000h,000h	; bce4  ......k.'.`.....
	defb 000h,000h,000h,001h,0bfh,00bh,002h,005h,000h,0ffh,0f8h,000h,000h,000h,000h,000h	; bcf4  ................
	defb 000h,006h,06ch,0b6h,065h,02bh,0ffh,0ffh,0f0h,000h,000h,000h,000h,000h,000h,00bh	; bd04  ..l.e+..........
	defb 081h,0dfh,088h,00ch,0dfh,0ffh,0c0h,000h,000h,000h,000h,000h,000h,02fh,0a3h,063h	; bd14  ............./.c
	defb 022h,023h,07fh,0feh,000h,000h,000h,000h,000h,000h,001h,0d8h,0cdh,0c8h,003h,0cdh	; bd24  "#..............
	defb 0ffh,0fch,000h,000h,000h,000h,000h,000h,003h,073h,02fh,020h,013h,06ah,0f2h,0f0h	; bd34  .........s/ .j..
	defb 000h,000h,000h,000h,000h,000h,00ah,0d8h,098h,000h,0ach,0f7h,0d8h,000h,000h,000h	; bd44  ................
	defb 000h,000h,000h,000h,035h,0aah,022h,002h,0ffh,077h,0e2h,000h,000h,000h,000h,000h	; bd54  ....5."..w......
	defb 000h,000h,02ah,071h,008h,08fh,0c8h,08bh,0c8h,000h,000h,000h,000h,000h,000h,000h	; bd64  ..*q............
	defb 018h,00ch,000h,000h,000h,000h,000h,000h,005h,0ffh,0ffh,0ffh,0ffh,0ffh,0f0h,000h	; bd74  ................
	defb 000h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,000h,000h,000h,000h,000h	; bd84  ................
	defb 000h,05fh,0ffh,0ffh,0ffh,0ffh,0dfh,080h,000h,000h,000h,000h,000h,00ah,0ffh,0ffh	; bd94  ._..............
	defb 0ffh,0ffh,0ffh,0e0h,000h,000h,000h,000h,000h,001h,07fh,0ffh,0ffh,0ffh,0ffh,0fch	; bda4  ................
	defb 000h,000h,000h,000h,000h,000h,0bfh,0ffh,0ffh,0ffh,0feh,0ffh,000h,000h,000h,000h	; bdb4  ................
	defb 000h,000h,017h,0ffh,0ffh,0ffh,0dfh,0b5h,0c0h,000h,000h,000h,000h,000h,00bh,0ffh	; bdc4  ................
	defb 0ffh,0ffh,06bh,07bh,0f0h,000h,000h,000h,000h,000h,005h,07fh,0ffh,0ffh,0efh,0e0h	; bdd4  ..k{............
	defb 0e8h,000h,000h,000h,000h,000h,002h,0bfh,0ffh,0ffh,033h,00dh,07ch,000h,000h,000h	; bde4  ..........3.|...
	defb 000h,000h,000h,055h,0ffh,0ffh,0bdh,054h,0fbh,0a0h,000h,000h,000h,000h,000h,002h	; bdf4  ...U...T........
	defb 0ffh,0ffh,006h,0deh,0f5h,0fch,000h,000h,000h,000h,000h,000h,05fh,0ffh,001h,08fh	; be04  ............_...
	defb 050h,0ffh,000h,000h,000h,000h,000h,000h,02fh,0ffh,000h,005h,0efh,017h,0c0h,000h	; be14  P......./.......
	defb 000h,000h,000h,000h,015h,0dfh,000h,000h,035h,060h,0a0h,000h,000h,000h,000h,000h	; be24  ........5`......
	defb 000h,0afh,02ch,0b7h,0f2h,014h,05eh,000h,000h,000h,000h,000h,000h,017h,0d8h,06ch	; be34  ..,...^........l
	defb 0aeh,099h,023h,0c0h,000h,000h,000h,000h,000h,00ah,072h,02eh,07eh,01eh,010h,030h	; be44  ..#.......r.~..0
	defb 000h,000h,000h,000h,000h,001h,028h,087h,0cfh,0eeh,0bbh,08ch,000h,000h,000h,000h	; be54  ......(.........
	defb 000h,000h,037h,021h,06bh,0f3h,05eh,0b7h,000h,000h,000h,000h,000h,000h,08ah,080h	; be64  ..7!k.^.........
	defb 00fh,07bh,0c9h,04bh,000h,000h,000h,000h,000h,000h,047h,054h,080h,0ceh,0f2h,0b6h	; be74  .{.K......GT....
	defb 000h,000h,000h,000h,000h,000h,0aah,0bfh,062h,028h,088h,0bfh,000h,000h,000h,000h	; be84  ........b(......
	defb 000h,000h,008h,008h,000h,000h,000h,000h,0efh,0feh,0fdh,0fbh,010h,001h,002h,004h	; be94  ................
	defb 0c7h,0ach,078h,0f0h,018h,051h,006h,00fh,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh	; bea4  ..x..Q..........
	defb 000h,000h,000h,000h,0a2h,08ah,028h,0a2h,000h,000h,000h,000h,054h,050h,045h,014h	; beb4  ......(.....TPE.
	defb 000h,000h,000h,000h,0ebh,0afh,0beh,0bbh,000h,000h,000h,000h,000h,000h,000h,000h	; bec4  ................
	defb 000h,000h,000h,000h,008h,002h,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh,000h,0ffh	; bed4  ................
	defb 000h,0ffh,000h,0ffh,000h,0ffh,020h,002h,000h,0c7h,010h,083h,000h,0c7h,000h,0efh	; bee4  ...... .........
	defb 010h,0c7h,010h,0c7h,010h,0c3h,010h,087h,010h,0c7h,018h,083h,010h,087h,010h,083h	; bef4  ................
	defb 010h,0c7h,010h,083h,010h,045h,010h,083h,010h,0c7h,010h,0c3h,030h,087h,010h,0c7h	; bf04  .....E......0...
	defb 018h,0c3h,010h,087h,018h,083h,010h,0c7h,038h,083h,038h,083h,074h,001h,078h,001h	; bf14  ........8.8.t.x.
	defb 07ch,001h,028h,083h,030h,083h,038h,083h,030h,004h,002h,080h,000h,000h,0ffh,07eh	; bf24  |.(.0.8.0......~
	defb 000h,000h,007h,080h,000h,001h,007h,040h,0f0h,01fh,003h,080h,0f8h,03fh,003h,080h	; bf34  .......@.....?..
	defb 0f8h,03fh,003h,080h,0f8h,03fh,003h,080h,0f8h,03fh,003h,000h,0f8h,03fh,003h,080h	; bf44  .?...?...?...?..
	defb 0f8h,03fh,003h,000h,0f8h,03fh,003h,080h,0f8h,03fh,007h,0c0h,0f0h,01fh,007h,0c0h	; bf54  .?...?...?......
	defb 0f0h,01fh,000h,080h,0f8h,03fh,003h,080h,0f8h,03fh,003h,000h,0f8h,03fh,003h,080h	; bf64  .....?...?...?..
	defb 0f8h,03fh,003h,080h,0f8h,03fh,003h,080h,0f8h,03fh,003h,000h,0f8h,03fh,003h,080h	; bf74  .?...?...?...?..
	defb 0f8h,03fh,003h,000h,0f8h,037h,003h,088h,0f8h,023h,003h,008h,0f8h,023h,007h,088h	; bf84  .?...7...#...#..
	defb 0f0h,023h,003h,008h,0f8h,023h,006h,088h,0f0h,023h,003h,008h,0f8h,023h,006h,088h	; bf94  .#...#...#...#..
	defb 0f0h,023h,007h,088h,0f0h,023h,00eh,0c8h,0e0h,003h,00fh,048h,0e0h,003h,007h,0c8h	; bfa4  .#...#.....H....
	defb 0f0h,003h,00fh,044h,0e0h,001h,007h,0c8h,0f0h,003h,00fh,064h,0e0h,001h,00fh,0b8h	; bfb4  ...D.......d....
	defb 0e0h,003h,01fh,0f8h,0c0h,003h,01fh,0bch,0c0h,001h,00fh,0f8h,0e0h,003h,01fh,0bch	; bfc4  ................
	defb 0c0h,001h,03fh,0d8h,080h,003h,01fh,0b8h,0c0h,003h,03fh,0d8h,080h,003h,07fh,0fch	; bfd4  ..?.......?.....
	defb 000h,001h,07fh,0dch,000h,001h,02fh,0ech,080h,001h,010h,004h,07fh,0fah,000h,000h	; bfe4  ....../.........
	defb 07fh,0f6h,000h,000h,07ah,02ah,000h,000h,07fh,0b6h,000h,000h,07bh,0b8h,000h,000h	; bff4  ....z*......{...
	defb 03fh,034h,000h,000h,07ah,0ech,000h,000h,03fh,0f6h,000h,000h,05fh,0eeh,000h,000h	; c004  ?4..z...?..._...
	defb 03fh,0f6h,000h,000h,07fh,0fah,000h,000h,07fh,07ch,000h,000h,07fh,0fah,000h,000h	; c014  ?........|......
	defb 03fh,074h,000h,000h,05eh,0fah,000h,000h,001h,07ch,000h,000h,020h,00ah,000h,077h	; c024  ?t..^....|.. ..w
	defb 000h,0bch,000h,0ffh,000h,000h,001h,0ffh,000h,06bh,000h,0fch,000h,0feh,000h,000h	; c034  .........k......
	defb 001h,0ffh,000h,07fh,000h,0bch,000h,0fdh,000h,000h,000h,0ffh,000h,07fh,040h,0bch	; c044  ..............@.
	defb 000h,0feh,000h,000h,000h,07fh,000h,0ffh,048h,0beh,000h,0fch,000h,000h,000h,0ffh	; c054  ........H.......
	defb 000h,0ffh,000h,0feh,000h,0fah,000h,000h,000h,0ffh,000h,0dfh,040h,0feh,000h,0fch	; c064  ............@...
	defb 000h,000h,000h,0ffh,000h,0efh,000h,0deh,000h,0feh,000h,000h,000h,07fh,000h,008h	; c074  ................
	defb 048h,0feh,000h,0fch,000h,000h,000h,0ffh,000h,010h,048h,0deh,000h,0feh,000h,000h	; c084  H.........H.....
	defb 000h,07fh,000h,000h,000h,0deh,000h,0feh,000h,000h,000h,0bfh,000h,010h,080h,0deh	; c094  ................
	defb 000h,0feh,000h,000h,000h,07fh,000h,008h,000h,0feh,000h,0fch,000h,000h,000h,0ffh	; c0a4  ................
	defb 001h,010h,000h,0dfh,000h,0f8h,000h,000h,000h,07fh,001h,000h,000h,0afh,000h,0fch	; c0b4  ................
	defb 000h,000h,000h,03fh,001h,010h,000h,0cfh,000h,0f8h,000h,000h,000h,07fh,001h,020h	; c0c4  ...?........... 
	defb 008h,0efh,000h,0f4h,000h,000h,000h,07fh,001h,000h,00ch,0dfh,000h,0f8h,000h,000h	; c0d4  ................
	defb 000h,07fh,001h,020h,000h,0efh,000h,0fch,000h,000h,000h,03fh,003h,010h,008h,0cfh	; c0e4  ... .......?....
	defb 080h,0f8h,000h,000h,000h,01fh,003h,020h,000h,0efh,080h,0f0h,000h,000h,000h,03fh	; c0f4  ....... .......?
	defb 003h,010h,032h,0dfh,080h,0e8h,000h,000h,000h,01fh,003h,020h,000h,0efh,080h,0f0h	; c104  ..2........ ....
	defb 000h,000h,000h,02fh,007h,050h,001h,0f7h,0c0h,0e0h,000h,000h,000h,017h,007h,000h	; c114  .../.P..........
	defb 0ffh,0efh,0c0h,0f0h,000h,000h,000h,00fh,007h,040h,07fh,0d7h,0c0h,0e0h,000h,000h	; c124  .........@......
	defb 000h,01fh,007h,0a8h,0ffh,0efh,0c0h,0f0h,000h,000h,000h,00fh,00fh,042h,0ffh,0f7h	; c134  .............B..
	defb 0e0h,0e0h,000h,000h,000h,007h,00dh,088h,0ffh,0e7h,0e0h,0c0h,000h,000h,000h,00bh	; c144  ................
	defb 01bh,040h,0ffh,0d3h,0d0h,080h,000h,000h,000h,005h,03dh,080h,0fah,0ebh,0a8h,080h	; c154  .@........=.....
	defb 000h,000h,000h,003h,07bh,001h,0d5h,055h,054h,000h,000h,000h,000h,001h,018h,006h	; c164  ....{..UT.......
	defb 01fh,084h,0d0h,0c0h,000h,003h,00eh,000h,0b0h,080h,000h,001h,01fh,004h,0d0h,040h	; c174  ...............@
	defb 000h,003h,00eh,008h,0b0h,080h,000h,001h,01fh,004h,0d0h,0c0h,000h,003h,01fh,04ah	; c184  ...............J
	defb 0e0h,080h,000h,001h,003h,0beh,0d8h,040h,000h,002h,02ah,014h,0e8h,080h,000h,001h	; c194  .......@..*.....
	defb 01dh,000h,0d8h,080h,000h,001h,02fh,000h,0e8h,080h,000h,001h,01fh,000h,0f0h,000h	; c1a4  ....../.........
	defb 000h,001h,02fh,000h,0e8h,080h,000h,001h,01fh,00ah,050h,000h,000h,000h,03eh,040h	; c1b4  ../.......P...>@
	defb 0e8h,080h,000h,001h,01fh,000h,050h,000h,000h,000h,03fh,000h,0e8h,080h,000h,001h	; c1c4  ......P...?.....
	defb 03fh,000h,0f8h,080h,000h,000h,029h,00dh,0a8h,080h,000h,001h,03dh,008h,0e8h,000h	; c1d4  ?.....).....=...
	defb 000h,001h,01eh,004h,0d0h,080h,000h,001h,01eh,00ah,050h,040h,000h,003h,014h,08fh	; c1e4  ..........P@....
	defb 090h,080h,000h,001h,00ah,000h,0e0h,0c0h,000h,003h,015h,0a2h,0e0h,0c0h,000h,005h	; c1f4  ................
	defb 010h,004h,000h,000h,000h,01fh,0ffh,0c0h,000h,007h,0afh,0f0h,000h,003h,014h,0f8h	; c204  ................
	defb 000h,001h,028h,0bch,080h,001h,034h,05ch,080h,000h,048h,03eh,000h,000h,054h,01eh	; c214  ..(...4\..H>..T.
	defb 000h,000h,040h,02eh,000h,000h,0c0h,05eh,000h,000h,068h,02ch,000h,000h,035h,05ch	; c224  ..@....^..h,..5\
	defb 080h,001h,01ah,0b8h,080h,001h,05dh,070h,000h,003h,0ffh,0c0h,000h,007h,000h,000h	; c234  ......]p........
	defb 000h,01fh,008h,004h,000h,000h,0f0h,01fh,00bh,0e0h,0c0h,007h,037h,0b8h,080h,003h	; c244  ............7...
	defb 06fh,0cch,000h,001h,057h,0e4h,000h,001h,0efh,0e6h,000h,000h,0d5h,0d2h,000h,000h	; c254  o...W...........
	defb 0aah,0a2h,000h,000h,010h,004h,000h,000h,0f8h,000h,003h,0ffh,0e0h,000h,00fh,0f5h	; c264  ................
	defb 0c0h,000h,01fh,028h,080h,000h,03dh,014h,080h,001h,03ah,02ch,000h,001h,07ch,012h	; c274  ...(..=...:,..|.
	defb 000h,000h,078h,02ah,000h,000h,074h,002h,000h,000h,07ah,003h,000h,000h,034h,016h	; c284  ..x*..t...z...4.
	defb 000h,000h,03ah,0ach,080h,001h,01dh,058h,080h,001h,00eh,0bah,0c0h,000h,003h,0ffh	; c294  ..:....X........
	defb 0e0h,000h,000h,000h,0f8h,000h,010h,008h,000h,000h,000h,000h,000h,000h,000h,000h	; c2a4  ................
	defb 0ffh,07dh,07fh,0f7h,000h,000h,000h,000h,0bah,0aah,0abh,0aah,000h,000h,000h,000h	; c2b4  .}..............
	defb 014h,000h,015h,000h,000h,000h,000h,000h,00ah,000h,00eh,000h,0c0h,0c5h,0e0h,0cbh	; c2c4  ................
	defb 005h,000h,017h,000h,0e0h,07fh,0c0h,07fh,003h,080h,03ah,080h,0f0h,03fh,080h,03fh	; c2d4  ..........:..?.?
	defb 001h,040h,051h,040h,0b8h,015h,004h,01fh,000h,0a0h,0a0h,0a0h,000h,000h,000h,000h	; c2e4  .@Q@............
	defb 0ffh,077h,0f7h,07dh,000h,000h,000h,000h,0aah,0bah,0aah,0beh,000h,000h,000h,000h	; c2f4  .w.}............
	defb 000h,014h,000h,014h,055h,040h,055h,001h,000h,00ah,000h,00ah,000h,000h,000h,000h	; c304  ....U@U.........
	defb 0fdh,07dh,0f5h,07dh,000h,000h,000h,000h,0aah,0aah,0aah,0aah,000h,000h,000h,000h	; c314  .}.}............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,008h,006h,000h,000h,000h,083h,0ffh,0c1h	; c324  ................
	defb 034h,000h,034h,001h,0ffh,080h,000h,000h,000h,080h,000h,001h,034h,0beh,0f4h,000h	; c334  4.4.........4...
	defb 000h,000h,000h,000h,000h,080h,000h,001h,034h,000h,034h,001h,0ffh,080h,000h,000h	; c344  ........4.4.....
	defb 000h,083h,0ffh,0c1h,034h,000h,034h,001h,0ffh,080h,038h,006h,0ffh,0ffh,0ffh,000h	; c354  ....4.4...8.....
	defb 000h,000h,0c0h,0c0h,0c0h,000h,000h,000h,033h,033h,05dh,000h,000h,000h,00ch,00ch	; c364  ........33].....
	defb 0f7h,000h,000h,000h,0feh,0fah,05fh,000h,000h,000h,08ch,042h,05fh,000h,000h,000h	; c374  ......_....B_...
	defb 0c2h,009h,0d7h,000h,000h,000h,070h,007h,0dfh,000h,000h,000h,01ch,00bh,05fh,000h	; c384  ......p......._.
	defb 000h,000h,007h,03ch,0f7h,000h,000h,000h,005h,0f0h,0efh,000h,000h,000h,003h,041h	; c394  ...<...........A
	defb 0d7h,000h,000h,000h,00fh,082h,08ch,000h,000h,000h,034h,083h,00bh,000h,000h,000h	; c3a4  ..........4.....
	defb 0d0h,0c7h,01bh,000h,000h,000h,0c0h,05ah,00bh,000h,000h,000h,060h,06ch,00bh,000h	; c3b4  .......Z....`l..
	defb 000h,000h,034h,03eh,089h,000h,000h,000h,01ch,02bh,00bh,000h,000h,000h,00ch,031h	; c3c4  ..4>.....+.....1
	defb 08ah,000h,000h,000h,006h,070h,0cbh,000h,000h,000h,003h,0a0h,06dh,000h,000h,000h	; c3d4  .....p......m...
	defb 001h,050h,03bh,000h,000h,000h,000h,0c0h,0f9h,000h,000h,000h,000h,06fh,0fbh,000h	; c3e4  .P;..........o..
	defb 000h,000h,000h,035h,009h,000h,000h,000h,000h,030h,00bh,000h,000h,000h,000h,01ah	; c3f4  ...5.....0......
	defb 00ah,000h,000h,000h,000h,00dh,00bh,000h,000h,000h,000h,00eh,00dh,000h,000h,000h	; c404  ................
	defb 000h,007h,00bh,000h,000h,000h,000h,006h,089h,000h,000h,000h,000h,003h,01bh,000h	; c414  ................
	defb 000h,000h,000h,001h,089h,000h,000h,000h,000h,001h,08bh,000h,000h,000h,000h,000h	; c424  ................
	defb 0cah,000h,000h,000h,000h,000h,0cbh,000h,000h,000h,000h,000h,0cdh,000h,000h,000h	; c434  ................
	defb 000h,000h,06bh,000h,000h,000h,000h,000h,069h,000h,000h,000h,000h,000h,06bh,000h	; c444  ..k.....i.....k.
	defb 000h,000h,000h,000h,069h,000h,000h,000h,000h,000h,03bh,000h,000h,000h,000h,000h	; c454  ....i.....;.....
	defb 03ah,000h,000h,000h,000h,000h,02bh,000h,000h,000h,000h,000h,03dh,000h,000h,000h	; c464  :.....+.....=...
	defb 000h,000h,03bh,000h,000h,000h,000h,000h,019h,000h,000h,000h,000h,000h,01bh,000h	; c474  ..;.............
	defb 000h,000h,000h,000h,019h,000h,000h,000h,000h,000h,01bh,000h,000h,000h,000h,000h	; c484  ................
	defb 01ah,000h,000h,000h,000h,000h,01bh,000h,000h,000h,000h,000h,01dh,000h,000h,000h	; c494  ................
	defb 000h,000h,01bh,000h,000h,000h,000h,000h,019h,000h,000h,000h,010h,004h,07dh,09eh	; c4a4  ..............}.
	defb 000h,000h,020h,000h,080h,001h,01dh,04ch,080h,001h,02bh,0ech,080h,001h,01fh,0cch	; c4b4  .. ....L..+.....
	defb 080h,001h,03fh,04ch,080h,001h,01ah,08ch,080h,001h,020h,000h,080h,001h,07fh,0feh	; c4c4  ..?L...... .....
	defb 000h,000h,000h,00ch,080h,001h,02ah,0ach,080h,001h,01fh,0cch,080h,001h,02eh,0ach	; c4d4  ......*.........
	defb 080h,001h,03dh,00ch,080h,001h,018h,008h,080h,001h,07eh,05eh,000h,000h,008h,008h	; c4e4  ..=.......~^....
	defb 000h,000h,000h,000h,041h,083h,042h,0e1h,0beh,07ch,0bdh,01eh,000h,000h,000h,000h	; c4f4  ....A.B..|......
	defb 07dh,0ffh,0dfh,0bdh,000h,000h,000h,000h,0fah,0ffh,0bfh,0dfh,000h,000h,000h,000h	; c504  }...............
	defb 05fh,05fh,0dfh,0dfh,000h,000h,000h,000h,07fh,0afh,0abh,0beh,000h,000h,000h,000h	; c514  __..............
	defb 0ffh,055h,075h,059h,000h,000h,000h,000h,0d4h,0bdh,0cfh,0abh,000h,000h,000h,000h	; c524  .UuY............
	defb 010h,004h,055h,056h,000h,000h,0fah,03eh,000h,000h,05fh,07dh,000h,000h,0afh,0bfh	; c534  ..UV...>.._}....
	defb 000h,000h,03fh,05fh,000h,000h,02ah,076h,080h,000h,05fh,0fch,000h,001h,06fh,0fah	; c544  ..?_..*v.._...o.
	defb 000h,000h,077h,0efh,000h,000h,03eh,0bfh,080h,000h,00fh,0ffh,0c0h,000h,03ah,0aah	; c554  ..w...>.......:.
	defb 080h,000h,05fh,074h,000h,001h,03eh,07eh,080h,000h,07fh,0feh,000h,000h,03eh,0fch	; c564  .._t..>~......>.
	defb 080h,001h,008h,006h,0fch,0aeh,0bch,000h,000h,000h,005h,07fh,07fh,000h,000h,000h	; c574  ................
	defb 000h,005h,0beh,0eah,080h,000h,000h,000h,00bh,0fdh,0aah,040h,000h,000h,003h,0ffh	; c584  ...........@....
	defb 0fdh,0a0h,000h,000h,001h,0ffh,0ffh,0f4h,000h,000h,000h,0ffh,0ffh,0fah,000h,000h	; c594  ................
	defb 000h,0ffh,0ffh,0ffh,008h,006h,03dh,05fh,0fch,000h,000h,000h,0feh,0feh,000h,000h	; c5a4  ......=_........
	defb 000h,002h,07fh,0c0h,000h,000h,001h,057h,0dch,000h,000h,000h,02bh,0efh,0f0h,000h	; c5b4  .......W....+...
	defb 000h,001h,077h,0ffh,0c0h,000h,000h,00bh,0ffh,0ffh,080h,000h,000h,017h,0ffh,0ffh	; c5c4  ..w.............
	defb 080h,000h,000h,03fh,0ffh,0ffh,008h,002h,000h,0e8h,017h,0c0h,02fh,080h,01fh,0c0h	; c5d4  ...?......../...
	defb 01dh,080h,03eh,080h,059h,000h,0cah,000h,008h,002h,000h,00fh,070h,003h,07ch,001h	; c5e4  ..>.Y.......p.|.
	defb 0f8h,003h,050h,005h,07ah,000h,0f4h,001h,0ebh,000h,038h,006h,0ffh,0ffh,0ffh,000h	; c5f4  ..P.z.....8.....
	defb 000h,000h,003h,003h,003h,000h,000h,000h,0bah,0cch,0cch,000h,000h,000h,0efh,030h	; c604  ...............0
	defb 030h,000h,000h,000h,0fah,05fh,07fh,000h,000h,000h,0fah,042h,031h,000h,000h,000h	; c614  0...._.....B1...
	defb 0ebh,090h,043h,000h,000h,000h,0fbh,0e0h,00eh,000h,000h,000h,0fah,0d0h,038h,000h	; c624  ..C...........8.
	defb 000h,000h,0efh,03ch,0e0h,000h,000h,000h,0f7h,00fh,0a0h,000h,000h,000h,0ebh,082h	; c634  ...<............
	defb 0c0h,000h,000h,000h,031h,041h,0f0h,000h,000h,000h,0d0h,0c1h,02ch,000h,000h,000h	; c644  ....1A......,...
	defb 0d8h,0e3h,00bh,000h,000h,000h,0d0h,05ah,003h,000h,000h,000h,0d0h,036h,006h,000h	; c654  .......Z.....6..
	defb 000h,000h,091h,07ch,02ch,000h,000h,000h,0d0h,0d4h,038h,000h,000h,000h,051h,08ch	; c664  ...|,.....8...Q.
	defb 030h,000h,000h,000h,0d3h,00eh,060h,000h,000h,000h,0b6h,005h,0c0h,000h,000h,000h	; c674  0.....`.........
	defb 0dch,00ah,080h,000h,000h,000h,09fh,003h,000h,000h,000h,000h,0dfh,0f6h,000h,000h	; c684  ................
	defb 000h,000h,090h,0ach,000h,000h,000h,000h,0d0h,00ch,000h,000h,000h,000h,050h,058h	; c694  ..............PX
	defb 000h,000h,000h,000h,0d0h,0b0h,000h,000h,000h,000h,0b0h,070h,000h,000h,000h,000h	; c6a4  ...........p....
	defb 0d0h,0e0h,000h,000h,000h,000h,091h,060h,000h,000h,000h,000h,0d8h,0c0h,000h,000h	; c6b4  .......`........
	defb 000h,000h,091h,080h,000h,000h,000h,000h,0d1h,080h,000h,000h,000h,000h,053h,000h	; c6c4  ..............S.
	defb 000h,000h,000h,000h,0d3h,000h,000h,000h,000h,000h,0b3h,000h,000h,000h,000h,000h	; c6d4  ................
	defb 0d6h,000h,000h,000h,000h,000h,096h,000h,000h,000h,000h,000h,0d6h,000h,000h,000h	; c6e4  ................
	defb 000h,000h,096h,000h,000h,000h,000h,000h,0dch,000h,000h,000h,000h,000h,05ch,000h	; c6f4  ..............\.
	defb 000h,000h,000h,000h,0d4h,000h,000h,000h,000h,000h,0bch,000h,000h,000h,000h,000h	; c704  ................
	defb 0dch,000h,000h,000h,000h,000h,098h,000h,000h,000h,000h,000h,0d8h,000h,000h,000h	; c714  ................
	defb 000h,000h,098h,000h,000h,000h,000h,000h,0d8h,000h,000h,000h,000h,000h,058h,000h	; c724  ..............X.
	defb 000h,000h,000h,000h,0d8h,000h,000h,000h,000h,000h,0b8h,000h,000h,000h,000h,000h	; c734  ................
	defb 0d8h,000h,000h,000h,000h,000h,098h,000h,000h,000h,000h,000h,010h,008h,0ffh,0ffh	; c744  ................
	defb 0ffh,0f0h,000h,000h,000h,00fh,003h,003h,003h,000h,000h,000h,000h,00fh,0cch,0cch	; c754  ................
	defb 0cch,0c0h,000h,000h,000h,00fh,030h,030h,030h,030h,000h,000h,000h,00fh,0ffh,0ffh	; c764  ......0000......
	defb 0ffh,0f0h,000h,000h,000h,00fh,088h,0aah,0a7h,070h,000h,000h,000h,00fh,080h,005h	; c774  .........p......
	defb 0ffh,0b0h,000h,000h,000h,00fh,0c0h,01fh,0deh,000h,000h,000h,000h,00fh,0cah,0ffh	; c784  ................
	defb 000h,000h,000h,000h,021h,0ffh,065h,0e0h,000h,000h,000h,000h,0ffh,0ffh,027h,000h	; c794  ....!.e.......'.
	defb 000h,000h,000h,01fh,0ffh,0ffh,05eh,000h,000h,000h,000h,0ffh,0ffh,0ffh,038h,000h	; c7a4  ......^.......8.
	defb 000h,000h,001h,0ffh,0ffh,0ffh,060h,000h,000h,000h,007h,0ffh,0ffh,0ffh,0c0h,000h	; c7b4  ......`.........
	defb 000h,000h,01fh,0ffh,0ffh,0ffh,080h,000h,000h,000h,03fh,0ffh,0ffh,0ffh,008h,002h	; c7c4  ..........?.....
	defb 0bdh,000h,0b9h,000h,0fdh,000h,0a5h,000h,0adh,000h,0bbh,000h,0fdh,000h,0b9h,000h	; c7d4  ................
	defb 008h,002h,000h,000h,0feh,000h,07eh,000h,0aah,000h,000h,000h,0f8h,000h,070h,000h	; c7e4  ......~.......p.
	defb 0a8h,000h,010h,008h,00fh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,000h,0c0h,0c0h,0c0h	; c7f4  ................
	defb 0f0h,000h,000h,000h,003h,033h,033h,033h,0f0h,000h,000h,000h,00ch,00ch,00ch,00ch	; c804  .....333........
	defb 0f0h,000h,000h,000h,00fh,0ffh,0ffh,0ffh,0f0h,000h,000h,000h,00eh,0e5h,055h,011h	; c814  ..............U.
	defb 0f0h,000h,000h,000h,00dh,0ffh,0a0h,001h,0f0h,000h,000h,000h,000h,07bh,0f8h,003h	; c824  .............{..
	defb 0f0h,000h,000h,000h,000h,000h,0ffh,053h,0ffh,084h,000h,000h,000h,000h,007h,0a6h	; c834  .......S........
	defb 0ffh,0ffh,000h,000h,000h,000h,000h,0e4h,0ffh,0ffh,0f8h,000h,000h,000h,000h,07ah	; c844  ...............z
	defb 0ffh,0ffh,0ffh,000h,000h,000h,000h,01ch,0ffh,0ffh,0ffh,080h,000h,000h,000h,006h	; c854  ................
	defb 0ffh,0ffh,0ffh,0e0h,000h,000h,000h,003h,0ffh,0ffh,0ffh,0f8h,000h,000h,000h,001h	; c864  ................
	defb 0ffh,0ffh,0ffh,0fch,008h,002h,000h,000h,07fh,000h,07fh,000h,055h,000h,000h,000h	; c874  ............U...
	defb 01fh,000h,00eh,000h,015h,000h,018h,008h,005h,057h,0f7h,050h,000h,000h,000h,000h	; c884  .........W.P....
	defb 000h,000h,000h,000h,0f8h,000h,000h,01fh,000h,0fah,0abh,080h,0f0h,000h,000h,00fh	; c894  ................
	defb 00fh,0e7h,06fh,0f0h,0c0h,000h,000h,003h,03dh,047h,0c5h,0bch,080h,000h,000h,001h	; c8a4  ..o.....=G......
	defb 028h,0a3h,0abh,03ch,080h,000h,000h,001h,016h,053h,047h,04ch,0c0h,000h,000h,001h	; c8b4  (..<.....SGL....
	defb 00ah,023h,08ah,038h,0c0h,000h,000h,003h,017h,055h,055h,078h,0c0h,000h,000h,003h	; c8c4  .#.8.....UUx....
	defb 008h,080h,000h,0a8h,0e0h,000h,000h,003h,000h,07dh,057h,040h,0f7h,000h,000h,017h	; c8d4  .........}W@....
	defb 000h,0aah,0aah,080h,0feh,000h,000h,03fh,000h,0f0h,0c1h,0c0h,0feh,004h,014h,01fh	; c8e4  .......?........
	defb 000h,0b0h,0c1h,0c0h,0feh,006h,01ch,01fh,001h,0c0h,0c0h,0e0h,0fch,01eh,01eh,00fh	; c8f4  ................
	defb 001h,0c1h,0a0h,0a0h,0fch,01ch,01eh,00fh,003h,0c1h,0e0h,070h,0f0h,004h,004h,003h	; c904  ...........p....
	defb 00ah,0bbh,0fah,0ach,0e0h,000h,000h,001h,000h,000h,000h,000h,0f0h,000h,000h,003h	; c914  ................
	defb 00ah,0aah,0bbh,0f8h,0e0h,000h,000h,003h,015h,055h,055h,0d4h,0c0h,000h,000h,001h	; c924  .........UU.....
	defb 00ah,0e8h,0afh,078h,0e0h,000h,000h,001h,015h,015h,07eh,074h,0c0h,000h,000h,001h	; c934  ...x......~t....
	defb 02ah,0aah,0afh,0feh,080h,000h,000h,000h,010h,004h,000h,000h,0e0h,07fh,00dh,000h	; c944  *...............
	defb 0e0h,07fh,000h,000h,0e0h,07fh,00dh,000h,0e0h,07fh,000h,000h,0e0h,07fh,00dh,000h	; c954  ................
	defb 080h,007h,034h,0d0h,080h,007h,000h,000h,080h,007h,034h,0d0h,080h,007h,000h,000h	; c964  ..4.......4.....
	defb 080h,000h,034h,0ddh,000h,000h,0d3h,040h,000h,000h,000h,00dh,000h,000h,0d3h,040h	; c974  ..4....@.......@
	defb 000h,000h,000h,00dh,000h,000h,0d1h,0a0h,000h,000h,010h,004h,002h,000h,008h,070h	; c984  ...............p
	defb 0d5h,08bh,000h,020h,008h,050h,002h,000h,0c0h,023h,017h,088h,0c0h,003h,018h,018h	; c994  ... .P...#......
	defb 0c3h,043h,008h,010h,033h,04eh,080h,000h,038h,01ch,080h,001h,07fh,0feh,000h,000h	; c9a4  .C..3N..8.......
	defb 03fh,0fch,080h,001h,03ch,0beh,080h,000h,03fh,0fch,080h,001h,0c8h,013h,000h,000h	; c9b4  ?...<...?.......
	defb 0e7h,0cfh,000h,000h,0ffh,0f5h,000h,000h,0cch,033h,000h,000h,010h,006h,000h,000h	; c9c4  .........3......
	defb 000h,0e1h,0c6h,0f7h,01eh,039h,008h,0c0h,080h,063h,011h,045h,008h,0c0h,000h,063h	; c9d4  .....9...c.E...c
	defb 012h,045h,008h,0c0h,010h,063h,014h,045h,008h,0c1h,010h,003h,018h,045h,068h,0c3h	; c9e4  .E...c.E.....Eh.
	defb 010h,003h,010h,045h,098h,0c7h,000h,003h,010h,039h,008h,0c7h,080h,063h,000h,000h	; c9f4  ...E.....9...c..
	defb 000h,0edh,0c0h,077h,002h,027h,080h,0f8h,080h,03fh,002h,024h,040h,0f8h,080h,01fh	; ca04  ...w.'...?.$@...
	defb 002h,024h,080h,0f8h,080h,03fh,002h,025h,000h,0f8h,080h,07fh,002h,026h,000h,0f8h	; ca14  .$...?.%.....&..
	defb 080h,0ffh,002h,024h,000h,0f8h,001h,0ffh,001h,0c4h,000h,0fch,011h,0ffh,010h,004h	; ca24  ...$............
	defb 000h,004h,0fch,031h,003h,0c8h,070h,003h,08fh,0f0h,020h,007h,05eh,0a8h,000h,003h	; ca34  ...1..p... .^...
	defb 03fh,054h,080h,001h,03fh,08ch,080h,001h,07fh,04eh,000h,000h,07fh,0b6h,000h,000h	; ca44  ?T..?....N......
	defb 0ffh,0e6h,000h,000h,07fh,0f6h,000h,000h,03fh,0fch,080h,001h,03fh,0fch,080h,001h	; ca54  ........?...?...
	defb 017h,0f8h,0c0h,003h,02fh,0f0h,080h,007h,043h,0c8h,010h,003h,080h,004h,03ch,031h	; ca64  ..../...C.....<1
	defb 008h,002h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; ca74  ................
	defb 000h,000h,008h,004h,038h,038h,081h,003h,07eh,0fch,000h,001h,07fh,0fch,000h,001h	; ca84  ....88..~.......
	defb 07fh,0fch,000h,001h,03fh,0f8h,080h,003h,01fh,0f0h,0c0h,007h,007h,0c0h,0e0h,00fh	; ca94  ....?...........
	defb 001h,000h,0f8h,03fh,008h,004h,078h,060h,002h,00fh,0fdh,0f0h,000h,007h,0ffh,0f0h	; caa4  ...?..x`........
	defb 000h,007h,0ffh,0f0h,000h,007h,07fh,0e0h,000h,00fh,07fh,0c0h,000h,01fh,01fh,000h	; cab4  ................
	defb 080h,03fh,008h,000h,0e0h,0ffh,008h,004h,038h,038h,081h,003h,07eh,0fch,000h,001h	; cac4  .?......88..~...
	defb 07fh,0fch,000h,001h,07fh,0fch,000h,001h,03fh,0f8h,080h,003h,01fh,0f0h,0c0h,007h	; cad4  ........?.......
	defb 007h,0c0h,0e0h,00fh,001h,000h,0f8h,03fh,008h,004h,00ch,03ch,0e0h,081h,01fh,07eh	; cae4  .......?...<...~
	defb 0c0h,000h,01fh,0feh,0c0h,000h,01fh,0feh,0c0h,000h,00fh,0fch,0e0h,001h,007h,0fch	; caf4  ................
	defb 0f0h,001h,001h,0f0h,0f8h,003h,000h,020h,0feh,00fh	; cb04  ....... ..

; ======================================================================
; CODIGO 0xcb0e..0xcbfc  (238 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL VOLCADO ===== Pasa la ventana (30 x 14 caracteres) del bufer a la pantalla. Solo lo que ha cambiado: cada caracter lleva un
; atributo que dice que hacer. Menos de 0x80, recien pintado: se vuelca con ese color y queda en 0x81. 0x80, igual pero con el color del fondo.
; 0x81, estaba pintado en la vuelta anterior: se vuelca otra vez (ya sin el dibujo) y queda en 0x82. 0x82, nada
; ----------------------------------------------------------------------
vuelca_ventana:
	ld ix,(0d0a4h)		;cb0e   ; los atributos de esta vuelta
	ld iy,(0d098h)		;cb12   ; la tabla de colores
	ld hl,00000h		;cb16   ; ningun caracter volcado todavia
	ld (0cb5ah),hl		;cb19   ; escribe dentro de la instruccion de 0xCB59
	ld hl,(0d0a6h)		;cb1c   ; los atributos del fondo
	ld (vuelca_del_fondo+1),hl		;cb1f   ; escribe dentro de la instruccion de 0xCB87
	call vuelca_prepara		;cb22   ; BC, la direccion en la VRAM; DE, 30
	ld (0cb4ah),a		;cb25   ; 240: ocho lineas del bufer
	ld a,e			;cb28   ; las treinta columnas
	ld (vuelca_caracteres+1),a		;cb29   ; escribe dentro de la instruccion de 0xCB6C
	ld a,(0d0a0h)		;cb2c   ; las filas
	ld hl,(0d09ah)		;cb2f   ; los puntos
	ld (0cb47h),hl		;cb32   ; escribe dentro de la instruccion de 0xCB46
vuelca_fila:
	push af			;cb35
	push bc			;cb36
	call vuelca_caracteres		;cb37   ; una fila de la ventana
	inc ix		;cb3a
	inc ix		;cb3c   ; las dos columnas del marco
	ld hl,(vuelca_del_fondo+1)		;cb3e
	inc hl			;cb41
	inc hl			;cb42
	ld (vuelca_del_fondo+1),hl		;cb43   ; escribe dentro de la instruccion de 0xCB87
	ld hl,00000h		;cb46
	ld bc,00000h		;cb49
	add hl,bc			;cb4c   ; ocho lineas mas abajo
	ld (0cb47h),hl		;cb4d   ; escribe dentro de la instruccion de 0xCB46
	pop bc			;cb50
	inc b			;cb51   ; 256 mas en la VRAM: la fila de abajo
	pop af			;cb52
	dec a			;cb53
	jr nz,vuelca_fila		;cb54   ; las catorce filas
	ld hl,00064h		;cb56   ; si se han volcado menos de 100 caracteres
	ld bc,00000h		;cb59
	xor a			;cb5c
	sbc hl,bc		;cb5d   ; los que faltan
	ret c			;cb5f
	ret z			;cb60   ; han sido cien o mas
vuelca_espera:
	ld b,032h		;cb61   ; un rato por cada uno, para que todas las vueltas duren parecido
vuelca_espera_1:
	nop			;cb63
	djnz vuelca_espera_1		;cb64
	dec hl			;cb66
	ld a,h			;cb67
	or l			;cb68
	jr nz,vuelca_espera		;cb69   ; las veces que haga falta
	ret			;cb6b
vuelca_caracteres:
	ld a,000h		;cb6c   ; las columnas; lo escribe 0xCB29
vuelca_caracter:
	push af			;cb6e
	push hl			;cb6f
	ld a,(ix+000h)		;cb70   ; su atributo
	cp 081h		;cb73   ; 0x81: de la vuelta anterior
	jr z,vuelca_repuesto		;cb75
	jr nc,vuelca_salta		;cb77   ; 0x82: nada que hacer
	ld (ix+000h),081h		;cb79   ; desde ahora, de la vuelta anterior
	cp 080h		;cb7d   ; 0x80: con el color del fondo
	jr z,vuelca_del_fondo		;cb7f
	jr vuelca_color		;cb81
vuelca_repuesto:
	ld (ix+000h),082h		;cb83   ; 0x82; en la pantalla 10 el programa lo cambia por 0x81 y se vuelca siempre
vuelca_del_fondo:
	ld a,(00000h)		;cb87   ; su atributo en el fondo; la direccion la lleva 0xCB43
vuelca_color:
	ld (0cbc3h),a		;cb8a   ; el atributo, como desplazamiento en la tabla de colores
	ld a,c			;cb8d
	di			;cb8e
	out (099h),a		;cb8f
	ld a,b			;cb91
	or 040h		;cb92   ; bit 6: escribir
	out (099h),a		;cb94
	ei			;cb96
	ld a,(hl)			;cb97   ; ocho lineas, una cada 30 bytes
	out (098h),a		;cb98
	add hl,de			;cb9a   ; a la linea de abajo del bufer
	ld a,(hl)			;cb9b
	out (098h),a		;cb9c
	add hl,de			;cb9e
	ld a,(hl)			;cb9f
	out (098h),a		;cba0
	add hl,de			;cba2
	ld a,(hl)			;cba3
	out (098h),a		;cba4
	add hl,de			;cba6
	ld a,(hl)			;cba7
	out (098h),a		;cba8
	add hl,de			;cbaa
	ld a,(hl)			;cbab
	out (098h),a		;cbac
	add hl,de			;cbae
	ld a,(hl)			;cbaf
	out (098h),a		;cbb0
	add hl,de			;cbb2
	ld a,(hl)			;cbb3
	out (098h),a		;cbb4
	ld a,c			;cbb6   ; 0x2000 mas arriba, los colores
	di			;cbb7
	out (099h),a		;cbb8
	ld a,b			;cbba
	or 060h		;cbbb
	out (099h),a		;cbbd
	ei			;cbbf
	push bc			;cbc0
	ld a,(iy+000h)		;cbc1   ; el byte de color del MSX
	ld b,008h		;cbc4
vuelca_color_linea:
	out (098h),a		;cbc6
	djnz vuelca_color_linea		;cbc8   ; las ocho lineas, del mismo color
	pop bc			;cbca
	ld hl,(0cb5ah)		;cbcb   ; cuenta uno
	inc hl			;cbce
	ld (0cb5ah),hl		;cbcf   ; escribe dentro de la instruccion de 0xCB59
vuelca_salta:
	ld hl,00008h		;cbd2   ; el caracter siguiente de la VRAM
	add hl,bc			;cbd5   ; ocho bytes mas alla
	ld b,h			;cbd6
	ld c,l			;cbd7
	ld hl,(vuelca_del_fondo+1)		;cbd8
	inc hl			;cbdb
	ld (vuelca_del_fondo+1),hl		;cbdc   ; escribe dentro de la instruccion de 0xCB87
	pop hl			;cbdf
	inc hl			;cbe0   ; el caracter siguiente del bufer
	inc ix		;cbe1
	pop af			;cbe3
	dec a			;cbe4
	jr nz,vuelca_caracter		;cbe5   ; todas las columnas
	ret			;cbe7
vuelca_prepara:
	ld a,(0d09ch)		;cbe8   ; la fila
	ld b,a			;cbeb
	ld a,(0d09eh)		;cbec   ; la columna
	rlca			;cbef   ; x 8
	rlca			;cbf0
	rlca			;cbf1
	ld c,a			;cbf2
	ld de,(0d0a2h)		;cbf3   ; 30
	ld a,e			;cbf7
	rlca			;cbf8
	rlca			;cbf9
	rlca			;cbfa   ; por ocho: 240
	ret			;cbfb

; ----------------------------------------------------------------------
; DATOS resto_cbfc: Una copia vieja de los objetos
;   0xcbfc..0xcc58  (92 bytes)
DATA_resto_cbfc:
	defb 008h,078h,06ch,082h,064h,078h,066h,078h,03ch,001h,000h,002h,006h,01eh,028h,028h	; cbfc  .xl.dxfx<.....((
	defb 014h,03ch,014h,040h,014h,028h,01eh,0ffh,002h,042h,026h,010h,004h,0aah,061h,000h	; cc0c  .<.@.(...B&...a.
	defb 002h,0ffh,002h,032h,016h,010h,004h,0aah,061h,000h,002h,0ffh,002h,05ah,01ch,010h	; cc1c  ...2....a....Z..
	defb 004h,0aah,061h,000h,002h,0ffh,002h,032h,02eh,010h,004h,0aah,061h,000h,002h,0ffh	; cc2c  ..a....2....a...
	defb 002h,032h,01ah,010h,004h,0aah,061h,000h,002h,0ffh,002h,00ah,020h,010h,004h,0aah	; cc3c  .2....a..... ...
	defb 061h,000h,002h,0ffh,002h,032h,020h,010h,004h,0aah,061h,000h	; cc4c  a....2 ...a.

; ----------------------------------------------------------------------
; DATOS entradas: La Y y la X con la que se vuelve a empezar en cada pantalla,
;   de la 0 a la 18
;   0xcc58..0xcc7e  (38 bytes)
DATA_entradas:
	defb 03ch,004h	; cc58
	defb 048h,004h	; cc5a
	defb 020h,000h	; cc5c
	defb 040h,004h	; cc5e
	defb 040h,008h	; cc60
	defb 050h,018h	; cc62
	defb 050h,004h	; cc64
	defb 050h,000h	; cc66
	defb 050h,002h	; cc68
	defb 028h,002h	; cc6a
	defb 050h,002h	; cc6c
	defb 050h,002h	; cc6e
	defb 050h,010h	; cc70
	defb 050h,008h	; cc72
	defb 030h,008h	; cc74
	defb 010h,004h	; cc76
	defb 040h,014h	; cc78
	defb 040h,00ch	; cc7a
	defb 050h,000h	; cc7c

; ----------------------------------------------------------------------
; DATOS marcador: El marcador: siete filas de 32 caracteres. Lo que no son
;   letras son trozos del dibujo
;   0xcc7e..0xcd5e  (224 bytes)
DATA_marcador:
	defb 021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h,021h	; cc7e  !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
	defb 020h,022h,025h,026h,027h,022h,020h,050h,055h,04eh,054h,04fh,053h,020h,022h,020h,03ah,03bh,020h,022h,050h,04fh,057h,045h,052h,022h,020h,020h,020h,020h,022h,020h	; cc9e   "%&'" PUNTOS " :; "POWER"    " 
	defb 020h,022h,028h,029h,02ah,022h,020h,030h,030h,030h,030h,030h,030h,020h,022h,020h,03ch,03dh,020h,022h,020h,020h,023h,020h,020h,022h,047h,041h,04dh,045h,022h,020h	; ccbe   "()*" 000000 " <= "  #  "GAME" 
	defb 020h,022h,02bh,02ch,02dh,022h,022h,022h,022h,022h,022h,022h,022h,022h,022h,020h,03eh,03fh,020h,022h,020h,020h,023h,020h,020h,022h,04fh,056h,045h,052h,022h,020h	; ccde   "+,-"""""""""" >? "  #  "OVER" 
	defb 020h,022h,030h,030h,030h,022h,020h,050h,04ch,041h,04eh,045h,054h,020h,022h,020h,030h,030h,020h,022h,020h,020h,023h,020h,020h,022h,020h,020h,020h,020h,022h,020h	; ccfe   "000" PLANET " 00 "  #  "    " 
	defb 020h,022h,022h,022h,022h,022h,020h,048h,059h,050h,053h,049h,053h,020h,022h,022h,022h,022h,022h,022h,020h,020h,023h,020h,020h,022h,022h,022h,022h,022h,022h,020h	; cd1e   """"" HYPSIS """"""  #  """""" 
	defb 020h,020h,020h,020h,020h,022h,022h,022h,022h,022h,022h,022h,022h,022h,022h,020h,020h,020h,020h,022h,022h,022h,022h,022h,022h,022h,020h,020h,020h,020h,020h,020h	; cd3e       """"""""""    """""""      

; ----------------------------------------------------------------------
; DATOS marcadorColores: El atributo de cada uno
;   0xcd5e..0xce3e  (224 bytes)
DATA_marcadorColores:
	defb 00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh	; cd5e  ................................
	defb 007h,00dh,007h,007h,007h,00dh,007h,004h,004h,004h,004h,004h,004h,007h,00dh,007h,005h,005h,007h,00dh,007h,007h,007h,007h,007h,00dh,007h,007h,007h,007h,00dh,007h	; cd7e  ................................
	defb 007h,00dh,007h,007h,007h,00dh,007h,002h,002h,002h,002h,002h,002h,007h,00dh,007h,004h,004h,007h,00dh,007h,007h,002h,007h,007h,00dh,005h,005h,005h,005h,00dh,007h	; cd9e  ................................
	defb 007h,00dh,007h,007h,007h,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,007h,004h,004h,007h,00dh,007h,007h,002h,007h,007h,00dh,007h,007h,007h,007h,00dh,007h	; cdbe  ................................
	defb 007h,00dh,002h,002h,002h,00dh,007h,006h,006h,006h,006h,006h,006h,007h,00dh,007h,002h,002h,007h,00dh,007h,007h,002h,007h,007h,00dh,007h,007h,007h,007h,00dh,007h	; cdde  ................................
	defb 007h,00dh,00dh,00dh,00dh,00dh,007h,005h,005h,005h,005h,005h,005h,007h,00dh,00dh,00dh,00dh,00dh,00dh,007h,007h,002h,007h,007h,00dh,00dh,00dh,00dh,00dh,00dh,007h	; cdfe  ................................
	defb 007h,007h,007h,007h,007h,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,00dh,007h,007h,007h,007h,00dh,00dh,00dh,00dh,00dh,00dh,00dh,007h,007h,007h,007h,007h,007h	; ce1e  ................................

; ----------------------------------------------------------------------
; DATOS relleno_ce3e: Relleno
;   0xce3e..0xce42  (4 bytes)
DATA_relleno_ce3e:
	defb 000h,000h,018h,02eh	; ce3e

; ======================================================================
; CODIGO 0xce42..0xce46  (4 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== EL SONIDO ===== Tres voces, cada una con su ficha de ocho bytes y su efecto. La interrupcion las lleva; no hay ninguna musica
; ----------------------------------------------------------------------
s_empieza:
	jr $+7		;ce42
s_toca:
	jr $+49		;ce44

; ----------------------------------------------------------------------
; DATOS sonidoVars: Con un 1, el efecto que suena no se corta; cuadros por
;   paso; y la copia del registro 7
;   0xce46..0xce49  (3 bytes)
DATA_sonidoVars:
	defb 000h,005h,0b8h	; ce46

; ======================================================================
; CODIGO 0xce49..0xcf4f  (262 bytes)
; ======================================================================


suena_empieza:
	di			;ce49
	xor a			;ce4a
	ld (0cf4fh),a		;ce4b   ; ninguna voz en marcha
	ld (0cf57h),a		;ce4e
	ld (0cf5fh),a		;ce51
	ld a,0b8h		;ce54   ; los tonos abiertos y los ruidos cerrados
	ld (0ce48h),a		;ce56
	ld hl,suena_interrupcion		;ce59   ; la interrupcion llamara a 0xCEBF
suena_empieza_1:
	di			;ce5c
	ld (0d49bh),hl		;ce5d   ; a rutinaSonido: lo que llama la interrupcion
	ld a,007h		;ce60   ; registro 7, el mezclador
	ld c,0b8h		;ce62   ; tonos abiertos y ruidos cerrados
	call psg		;ce64
	ld a,006h		;ce67   ; el registro 6, lo grave del ruido
	ld c,01fh		;ce69   ; al maximo
	call psg		;ce6b
	jr suena_inicio		;ce6e
suena_calla:
	ld hl,0d4ach		;ce70   ; pondria en la interrupcion el ret de 0xD4AC; aqui no llega nadie
	jr suena_empieza_1		;ce73

; ----------------------------------------------------------------------
; Toca el efecto de 0xD09A en la voz de 0xD098: 0, 1 o 2
; ----------------------------------------------------------------------
suena:
	ld a,(0d098h)		;ce75   ; la Y, o el valor
	cp 001h		;ce78
	jr z,suena_voz_b		;ce7a   ; es la 1
	jr c,suena_1		;ce7c   ; es la 0
	ld iy,0cf5fh		;ce7e   ; la tercera voz
	jr suena_pon		;ce82
suena_1:
	ld iy,0cf4fh		;ce84   ; la primera
	jr suena_pon		;ce88
suena_voz_b:
	ld iy,0cf57h		;ce8a   ; la segunda
suena_pon:
	ld a,(0ce46h)		;ce8e   ; que no se corte?
	or a			;ce91
	jr z,suena_ya		;ce92
	call voz_con_efecto		;ce94
	ret nz			;ce97   ; y se vuelve sin tocar nada
suena_ya:
	ld hl,(0d09ah)		;ce98   ; el puntero
	di			;ce9b
	ld (iy+000h),001h		;ce9c   ; en marcha
	ld (iy+001h),000h		;cea0   ; sin espera
	ld (iy+002h),l		;cea4   ; por donde va
	ld (iy+003h),h		;cea7   ; a por donde va el efecto
	ei			;ceaa
	ret			;ceab
suena_inicio:
	call 00090h		;ceac   ; BIOS GICINI - Initialises PSG and sets initial value for the PLAY statement | GICINI
	ei			;ceaf
	ret			;ceb0
silencio:
	ld c,000h		;ceb1   ; no llega nadie
	jp psg		;ceb3
voz_con_efecto:
	ld l,(iy+002h)		;ceb6   ; por donde va el efecto
	ld h,(iy+003h)		;ceb9   ; por donde va el efecto
	ld a,h			;cebc
	or l			;cebd
	ret			;cebe

; ----------------------------------------------------------------------
; Una vez por cuadro. Cada paso del efecto son dos bytes: el volumen (bits 4-7), 1 si ademas del tono lleva ruido (bit 2), los dos bits
; altos del periodo (0-1) y los ocho bajos; 0xFF acaba. Las mascaras del ruido (0xCF53) estan cruzadas: la primera voz abre el ruido del
; canal C y la tercera el del A; solo la segunda abre el suyo. La mina de la segunda parte pide un efecto con ruido en la primera voz, y ese ruido no se oye
; ----------------------------------------------------------------------
suena_interrupcion:
	ld iy,0cf4fh		;cebf
	ld b,003h		;cec3   ; tres voces
suena_una:
	push bc			;cec5
	ld a,(iy+000h)		;cec6   ; en marcha?
	or a			;cec9
	jr z,suena_otra		;ceca   ; nada: la voz siguiente
	ld a,(iy+001h)		;cecc   ; cuadros que faltan
	or a			;cecf
	jr z,suena_paso		;ced0
	dec (iy+001h)		;ced2   ; la espera
	jr suena_otra		;ced5   ; todavia no le toca
suena_paso:
	ld a,(0ce47h)		;ced7   ; el ritmo
	ld (iy+001h),a		;ceda   ; a la espera
	ld l,(iy+002h)		;cedd   ; por donde va
	ld h,(iy+003h)		;cee0   ; por donde va el efecto
	ld a,(hl)			;cee3   ; el primer byte del paso
	cp 0ffh		;cee4   ; fin del efecto?
	jr nz,suena_ruido		;cee6   ; no
	ld (iy+000h),000h		;cee8   ; a en marcha
	ld a,(0ce48h)		;ceec
	or (iy+005h)		;ceef   ; cierra su ruido en el mezclador
	ld c,a			;cef2
	ld (0ce48h),a		;cef3
	ld a,007h		;cef6
	call psg		;cef8
	ld c,000h		;cefb   ; y volumen 0
	jr suena_escribe_1		;cefd
suena_ruido:
	ld d,a			;ceff
	ld a,(0ce48h)		;cf00
	bit 2,d		;cf03   ; bit 2: con ruido?
	jr z,suena_sin_ruido		;cf05   ; no
	and (iy+004h)		;cf07   ; si: lo abre
	jr suena_escribe		;cf0a
suena_sin_ruido:
	or (iy+005h)		;cf0c   ; lo cierra
suena_escribe:
	ld c,a			;cf0f
	ld (0ce48h),a		;cf10
	ld a,007h		;cf13
	call psg		;cf15   ; al registro 7
	inc hl			;cf18
	ld c,(hl)			;cf19   ; el byte bajo del periodo
	inc hl			;cf1a
	ld (iy+002h),l		;cf1b   ; a por donde va el efecto
	ld (iy+003h),h		;cf1e   ; a por donde va el efecto
	ld a,(iy+006h)		;cf21   ; el registro de esa voz
	push af			;cf24
	call psg		;cf25   ; lo grave, los ocho bits bajos
	ld a,d			;cf28
	and 003h		;cf29   ; los dos bits altos
	ld c,a			;cf2b
	pop af			;cf2c
	inc a			;cf2d
	call psg		;cf2e   ; y los dos altos, en el registro siguiente
	ld c,d			;cf31
	srl c		;cf32
	srl c		;cf34   ; el volumen
	srl c		;cf36
	srl c		;cf38   ; el volumen, en los cuatro bits de arriba
suena_escribe_1:
	call psg_volumen		;cf3a
suena_otra:
	ld de,00008h		;cf3d   ; la voz siguiente
	add iy,de		;cf40
	pop bc			;cf42
	djnz suena_una		;cf43   ; las tres voces
	ret			;cf45
psg_volumen:
	ld a,(iy+007h)		;cf46   ; el registro del volumen de esa voz
psg:
	ld e,c			;cf49
	call 00093h		;cf4a   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	di			;cf4d
	ret			;cf4e

; ----------------------------------------------------------------------
; DATOS voces: Las tres voces, de ocho bytes: en marcha, espera, por donde va,
;   mascaras del ruido, registro del periodo y del volumen
;   0xcf4f..0xcf67  (24 bytes)
DATA_voces:
	defb 000h,000h,000h,000h,098h,0a0h,000h,008h	; cf4f  ........
	defb 000h,000h,000h,000h,0a8h,090h,002h,009h	; cf57  ........
	defb 000h,000h,000h,000h,0b0h,088h,004h,00ah	; cf5f  ........

; ----------------------------------------------------------------------
; DATOS resto_cf67: Restos
;   0xcf67..0xcf6b  (4 bytes)
DATA_resto_cf67:
	defb 0d6h,00ch,04dh,047h	; cf67

; ----------------------------------------------------------------------
; DATOS efectoCoger: Efecto: coger algo y elegir tecla
;   0xcf6b..0xcf9d  (50 bytes)
DATA_efectoCoger:
	defb 0f0h,02ch,0f0h,02eh,0f0h,030h,0f0h,032h,0e0h,02ch,0e0h,02eh,0e0h,030h,0e0h,032h	; cf6b  .,...0.2.,...0.2
	defb 0c0h,02ch,0c0h,02eh,0c0h,030h,0c0h,032h,0a0h,02ch,0a0h,02eh,0a0h,030h,0a0h,032h	; cf7b  .,...0.2.,...0.2
	defb 080h,02ch,080h,02eh,080h,030h,080h,032h,060h,02ch,060h,02eh,060h,030h,000h,000h	; cf8b  .,...0.2`,`.`0..
	defb 0ffh,000h	; cf9b

; ----------------------------------------------------------------------
; DATOS efectoDisparo: Efecto: el disparo sencillo
;   0xcf9d..0xcfc5  (40 bytes)
DATA_efectoDisparo:
	defb 0d0h,021h,0d0h,031h,0d0h,018h,0c0h,024h,0c0h,01eh,0c0h,025h,0b0h,029h,0b0h,01dh	; cf9d  .!.1...$...%.)..
	defb 0b0h,024h,0a0h,028h,0a0h,017h,0a0h,01ah,090h,028h,090h,01ah,090h,01ch,080h,01fh	; cfad  .$.(.....(......
	defb 070h,02ah,060h,025h,000h,000h,0ffh,000h	; cfbd  p*`%....

; ----------------------------------------------------------------------
; DATOS efectoDisparoDoble: Efecto: el disparo doble
;   0xcfc5..0xcff7  (50 bytes)
DATA_efectoDisparoDoble:
	defb 0e0h,07dh,0c0h,078h,0e0h,073h,0c0h,06eh,0a0h,069h,0c0h,064h,0e0h,07dh,0c0h,078h	; cfc5  .}.x.s.n.i.d.}.x
	defb 0e0h,073h,0c0h,06eh,0a0h,069h,0c0h,064h,0e0h,05fh,0c0h,05ah,0a0h,055h,080h,050h	; cfd5  .s.n.i.d._.Z.U.P
	defb 0a0h,04bh,0c0h,046h,0e0h,041h,0c0h,03ch,0a0h,037h,080h,032h,060h,02dh,000h,000h	; cfe5  .K.F.A.<.7.2`-..
	defb 0ffh,000h	; cff5

; ----------------------------------------------------------------------
; DATOS efectoExplosion: Efecto: un enemigo que muere, o una bala que da
;   0xcff7..0xd02e  (55 bytes)
DATA_efectoExplosion:
	defb 057h,084h,067h,03eh,076h,0f8h,086h,0b2h,096h,06ch,0a6h,026h,0b5h,0e0h,0c5h,09ah	; cff7  W.g>v....l.&....
	defb 0d5h,054h,0e5h,00eh,0f4h,0c8h,0e4h,0e6h,0d5h,004h,0c5h,022h,0b5h,040h,0a5h,05eh	; d007  .T.........".@.^
	defb 095h,07ch,085h,09ah,075h,0b8h,065h,0d6h,055h,0f4h,046h,012h,036h,030h,026h,04eh	; d017  .|..u.e.U.F.60&N
	defb 016h,06ch,000h,000h,0ffh,000h,000h	; d027

; ----------------------------------------------------------------------
; DATOS efectoPisada: Efecto: la bestia cae
;   0xd02e..0xd03f  (17 bytes)
DATA_efectoPisada:
	defb 0f7h,020h,0f7h,01fh,0f7h,01eh,0f7h,01dh,0d7h,009h,0b6h,0f5h,096h,0e1h,000h,000h	; d02e  . ..............
	defb 0ffh	; d03e

; ----------------------------------------------------------------------
; DATOS efectoTiro: Efecto: dispara un enemigo
;   0xd03f..0xd05d  (30 bytes)
DATA_efectoTiro:
	defb 0f0h,014h,0e0h,016h,0d0h,018h,0c0h,01ah,0e0h,01ch,0d0h,01eh,0c0h,020h,0b0h,022h	; d03f  ............. ."
	defb 0a0h,024h,090h,020h,080h,01ch,070h,018h,000h,000h,0ffh,000h,000h,000h	; d04f  .$. ..p.......

; ----------------------------------------------------------------------
; DATOS efectoSinUso: Un efecto que esta igual en las dos partes; ninguna de
;   las dos pide su direccion
;   0xd05d..0xd07b  (30 bytes)
DATA_efectoSinUso:
	defb 0a4h,034h,0a4h,038h,094h,03ch,094h,040h,084h,044h,084h,048h,074h,04ch,074h,050h	; d05d  .4.8.<.@.D.HtLtP
	defb 064h,050h,054h,054h,045h,020h,035h,024h,025h,028h,000h,000h,0b5h,000h	; d06d  dPTTE 5$%(....

; ----------------------------------------------------------------------
; DATOS efectoGranada: Efecto: la granada y la bomba
;   0xd07b..0xd09a  (31 bytes)
DATA_efectoGranada:
	defb 0e5h,090h,0f5h,0f4h,0e5h,0d6h,0d5h,0b8h,0c5h,09ah,0b5h,07ch,0a5h,05eh,095h,040h	; d07b  ...........|.^.@
	defb 085h,022h,075h,004h,064h,0e6h,044h,0e6h,024h,0e6h,000h,000h,0ffh,001h,000h	; d08b  ."u.d.D.$......
