; ==========================================================================
; GAME OVER - MSX (Dinamic) - los rotulos del menu (iguales en las dos caras)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0dfea


; ----------------------------------------------------------------------
; DATOS rotuloSnatcho: SNATCHO'S, a mano: 16 lineas x 7 caracteres
;   0xdfea..0xe05c  (114 bytes)

; ----------------------------------------------------------------------
; ===== LOS ROTULOS DEL MENU ===== Los mismos en las dos caras. Vienen al principio del primer BIN y el arranque los pone aqui (en la segunda
; parte, dos bytes mas arriba). Cada uno lleva delante su alto en lineas y su ancho en caracteres; los puntos van linea a linea, sin mascara
; ----------------------------------------------------------------------
DATA_rotuloSnatcho:
	defb 010h,007h	; dfea
	defb 000h,000h,000h,000h,000h,000h,000h	; dfec
	defb 000h,0c0h,000h,000h,004h,000h,000h	; dff3
	defb 001h,020h,004h,000h,004h,000h,000h	; dffa
	defb 002h,004h,044h,000h,004h,000h,000h	; e001
	defb 002h,004h,044h,0f8h,0e4h,000h,020h	; e008
	defb 001h,006h,04ah,021h,014h,04ch,04eh	; e00f
	defb 000h,0c6h,04ah,022h,004h,052h,011h	; e016
	defb 000h,025h,04ah,022h,007h,0d1h,00ch	; e01d
	defb 000h,015h,051h,022h,004h,051h,002h	; e024
	defb 004h,014h,0d1h,021h,014h,051h,001h	; e02b
	defb 002h,024h,0d1h,020h,0e4h,04eh,011h	; e032
	defb 001h,0c4h,040h,020h,000h,000h,00eh	; e039
	defb 000h,000h,040h,020h,000h,000h,000h	; e040
	defb 000h,000h,040h,020h,000h,000h,000h	; e047
	defb 000h,000h,000h,000h,000h,000h,000h	; e04e
	defb 000h,000h,000h,000h,000h,000h,000h	; e055

; ----------------------------------------------------------------------
; DATOS rotuloGameOver: GAME OVER: 32 lineas x 28 caracteres. El menu lo pinta
;   en dos mitades, cada una de un color
;   0xe05c..0xe3de  (898 bytes)
DATA_rotuloGameOver:
	defb 020h,01ch	; e05c
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e05e  ............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e07a  ............................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e096  ............................
	defb 000h,01fh,0ffh,0ffh,0feh,003h,0feh,000h,00fh,0ffh,0ffh,0ffh,080h,000h,001h,0ffh,0e3h,0feh,000h,03fh,0f0h,0ffh,0ffh,0e0h,0ffh,0ffh,080h,000h	; e0b2  ...................?........
	defb 000h,0e0h,000h,000h,002h,002h,001h,0c0h,070h,000h,000h,000h,080h,000h,00eh,000h,01ch,002h,000h,020h,027h,000h,000h,020h,080h,000h,070h,000h	; e0ce  ........p.......... '.. ..p.
	defb 003h,01fh,0ffh,0ffh,0fdh,002h,0feh,031h,08fh,0ffh,0ffh,0fdh,000h,000h,031h,0ffh,0e2h,0fah,000h,02fh,058h,0ffh,0ffh,040h,0bfh,0ffh,08ch,000h	; e0ea  .......1......1..../X..@....
	defb 004h,0ffh,0ffh,0ffh,0fdh,002h,0ffh,0cah,07fh,0ffh,0ffh,0fdh,000h,000h,04fh,0ffh,0fch,0fdh,000h,05eh,0a7h,0ffh,0ffh,040h,0bfh,0ffh,0f2h,000h	; e106  ..............O....^...@....
	defb 00bh,0ffh,0ffh,0ffh,0feh,082h,0ffh,0f5h,0ffh,0ffh,0ffh,0fah,000h,000h,0bfh,0ffh,0feh,07dh,000h,05eh,05fh,0ffh,0feh,080h,0bfh,0ffh,0fdh,000h	; e122  .................}.^_.......
	defb 017h,0ffh,0ffh,0ffh,0feh,082h,0ffh,0fbh,0ffh,0ffh,0ffh,0fah,000h,001h,07fh,0ffh,0ffh,07eh,080h,0bfh,07fh,0ffh,0feh,080h,0bfh,0ffh,0feh,080h	; e13e  .................~..........
	defb 02fh,0ffh,0ffh,0ffh,0ffh,042h,0e1h,0ffh,0f0h,07fh,0c0h,004h,000h,001h,07fh,0ffh,0ffh,0beh,080h,0bfh,0ffh,0c0h,001h,000h,0bfh,087h,0feh,080h	; e15a  /....B......................
	defb 02fh,0ffh,0ffh,0ffh,0ffh,042h,0eeh,03fh,08fh,07fh,03fh,0fch,000h,002h,0ffh,0ffh,0ffh,0ffh,041h,07fh,0ffh,03fh,0ffh,000h,0bfh,081h,0ffh,040h	; e176  /....B.?..?.......A..?.....@
	defb 05fh,0f0h,000h,001h,0ffh,0a2h,0e9h,0ceh,071h,07eh,0c0h,000h,000h,002h,0ffh,080h,0ffh,0ffh,041h,079h,0feh,0c0h,000h,000h,0bfh,080h,0ffh,040h	; e192  _.......q~........Ay.......@
	defb 05fh,0c0h,000h,001h,0ffh,0a2h,0e8h,035h,081h,07dh,000h,000h,000h,002h,0feh,000h,03fh,0ffh,0a2h,0f5h,0fdh,000h,000h,000h,0bfh,080h,0ffh,040h	; e1ae  _......5.}......?..........@
	defb 05fh,080h,000h,003h,0ffh,0d2h,0e8h,00ah,002h,0fah,001h,0ffh,0e0h,005h,0fch,000h,01fh,0ffh,0a2h,0f6h,0fah,000h,07fh,0f8h,0bfh,083h,0ffh,040h	; e1ca  _..........................@
	defb 0bfh,080h,000h,003h,0ffh,0d2h,0e8h,004h,002h,0fah,001h,0ffh,0c0h,005h,0fch,000h,01fh,0ffh,0d5h,0eah,0fah,000h,07fh,0f0h,0bfh,08fh,0fch,0c0h	; e1e6  ............................
	defb 0bfh,003h,0ffh,0c7h,0f7h,0eah,0e8h,000h,002h,0f4h,002h,0ffh,0c0h,005h,0f8h,000h,00fh,0f7h,0d5h,0eah,0f4h,000h,0ffh,0f0h,0bfh,0bfh,0f3h,000h	; e202  ............................
	defb 095h,002h,002h,045h,034h,04ah,028h,000h,002h,064h,002h,024h,080h,004h,048h,000h,008h,010h,088h,012h,024h,000h,088h,020h,080h,048h,00ch,000h	; e21e  ...E4J(..d.$..H.....$.. .H..
	defb 081h,004h,040h,0c8h,022h,016h,008h,000h,002h,014h,004h,080h,080h,004h,008h,000h,009h,00ch,000h,012h,004h,001h,001h,060h,080h,000h,018h,000h	; e23a  ..@."..................`....
	defb 081h,005h,0b5h,049h,022h,036h,008h,000h,002h,024h,005h,057h,000h,005h,058h,000h,00ah,08ah,0a5h,022h,024h,001h,077h,0c0h,08bh,072h,0a6h,000h	; e256  ...I"6...$.W..X...."$.w..r..
	defb 0abh,00bh,0fah,0d2h,0c1h,07ah,068h,000h,002h,054h,00fh,0ffh,000h,004h,0ach,000h,015h,04ah,0f2h,0a2h,052h,003h,0ffh,0c0h,09fh,0ffh,051h,000h	; e272  .....zh..T.......J..R.....Q.
	defb 097h,08fh,0ffh,055h,0c1h,07ah,0a8h,000h,002h,0bah,000h,000h,000h,005h,07ch,000h,017h,0a9h,07dh,042h,0aah,000h,000h,000h,0afh,0ffh,0fah,080h	; e28e  ...U.z........|...}B........
	defb 04bh,080h,03fh,0ebh,080h,0bch,068h,000h,001h,05ah,000h,000h,000h,002h,0beh,000h,02fh,051h,07eh,041h,05dh,000h,000h,000h,09eh,000h,0fdh,040h	; e2aa  K.?...h..Z....../Q~A]......@
	defb 057h,0c0h,03fh,07fh,0ffh,0fch,0e8h,000h,001h,03dh,000h,000h,000h,002h,07fh,080h,0ffh,090h,0bch,081h,03eh,0c0h,000h,000h,0beh,0ffh,03fh,0a0h	; e2c6  W.?......=..........>.....?.
	defb 04fh,0f0h,03fh,0dfh,0ffh,0feh,068h,000h,001h,05eh,0c0h,000h,000h,002h,0bfh,0ffh,0ffh,050h,0bah,081h,05fh,03fh,0ffh,0ffh,09eh,080h,0dfh,0a0h	; e2e2  O.?...h..^.......P.._?......
	defb 027h,0ffh,0ffh,0ffh,0ffh,0feh,0e8h,000h,000h,0bfh,03fh,0ffh,0c0h,001h,07fh,0ffh,0ffh,0a0h,05dh,000h,0afh,0c0h,000h,000h,03eh,080h,02fh,0d0h	; e2fe  '.........?.......].....>./.
	defb 02fh,0ffh,0ffh,0ffh,0ffh,0ffh,0e8h,000h,000h,0bfh,0c0h,000h,080h,001h,07fh,0ffh,0ffh,0a0h,05dh,000h,0bfh,0ffh,0ffh,0ffh,0feh,080h,017h,0d0h	; e31a  /.................].........
	defb 017h,0ffh,0ffh,0ffh,0ffh,0ffh,0e8h,000h,000h,05fh,0ffh,0feh,080h,000h,0bfh,0ffh,0ffh,040h,02ah,000h,05fh,0ffh,0ffh,0ffh,0feh,080h,017h,0d0h	; e336  ........._.......@*._.......
	defb 009h,0ffh,0ffh,0f0h,000h,007h,0e8h,000h,000h,027h,0ffh,0fdh,000h,000h,04fh,0ffh,0fch,080h,02ah,000h,027h,0ffh,0ffh,0ffh,0feh,080h,00bh,0d0h	; e352  .........'....O...*.'.......
	defb 006h,03fh,0ffh,0f7h,0ffh,0f7h,0e8h,000h,000h,018h,07fh,0fdh,000h,000h,031h,0ffh,0e3h,000h,014h,000h,018h,0ffh,0ffh,0ffh,0feh,080h,008h,010h	; e36e  .?............1.............
	defb 001h,0c0h,000h,004h,000h,010h,008h,000h,000h,007h,080h,002h,000h,000h,00eh,000h,01ch,000h,014h,000h,007h,000h,000h,000h,000h,080h,01fh,0f0h	; e38a  ............................
	defb 000h,03fh,0ffh,0fch,000h,01fh,0f8h,000h,000h,000h,07fh,0feh,000h,000h,001h,0ffh,0e0h,000h,008h,000h,000h,0ffh,0ffh,0ffh,0ffh,080h,000h,000h	; e3a6  .?..........................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,008h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e3c2  ............................

; ----------------------------------------------------------------------
; DATOS rotuloSudon: MSX by P.Sudon: 16 lineas x 12 caracteres
;   0xe3de..0xe4a0  (194 bytes)
DATA_rotuloSudon:
	defb 010h,00ch	; e3de
	defb 000h,000h,000h,000h,000h,000h,01fh,081h,0f0h,000h,020h,000h	; e3e0  .......... .
	defb 000h,000h,000h,000h,004h,000h,010h,042h,008h,000h,020h,000h	; e3ec  .......B.. .
	defb 018h,0c1h,0feh,01ch,004h,000h,010h,024h,004h,000h,020h,000h	; e3f8  .......$.. .
	defb 01dh,0c7h,0ffh,038h,004h,000h,010h,024h,000h,000h,020h,000h	; e404  ...8...$.. .
	defb 03fh,0efh,003h,0f0h,007h,024h,010h,023h,000h,000h,020h,000h	; e410  ?....$.#.. .
	defb 03fh,0e7h,0f1h,0e0h,004h,0a4h,010h,0c0h,0c0h,000h,020h,000h	; e41c  ?......... .
	defb 072h,071h,0f9h,0e0h,004h,0a4h,013h,000h,031h,010h,0e7h,03ch	; e428  rq......1..<
	defb 070h,070h,07bh,0f0h,007h,01ch,01ch,000h,009h,013h,028h,0a2h	; e434  pp{.......(.
	defb 0e0h,03fh,0f7h,038h,000h,004h,010h,004h,005h,014h,028h,0a2h	; e440  .?.8......(.
	defb 0e0h,03fh,0eeh,01ch,000h,028h,010h,002h,005h,014h,028h,0a1h	; e44c  .?...(....(.
	defb 000h,000h,000h,000h,000h,010h,010h,001h,008h,094h,028h,0a1h	; e458  ..........(.
	defb 000h,000h,000h,000h,000h,000h,010h,040h,0f0h,073h,0e7h,021h	; e464  .......@.s.!
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e470  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e47c  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e488  ............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; e494  ............
