# El sonido

**El juego no tiene música.** Los MP3 salen de ejecutarlo y sintetizar lo que escribe en el chip de sonido (`tools/sonidos.py`): no están grabados de un MSX.

| La primera parte | |
|---|---|
| Un disparo (0xCF9D de `motor_a.asm`) | <audio controls src="../audio/p1_disparo.mp3"></audio> |
| El disparo doble (0xCFC5) | <audio controls src="../audio/p1_disparo_doble.mp3"></audio> |
| Una explosión (0xCFF7) | <audio controls src="../audio/p1_explosion.mp3"></audio> |
| Coger algo, o elegir una tecla (0xCF6B) | <audio controls src="../audio/p1_coger.mp3"></audio> |
| Dispara un enemigo (0xD03F) | <audio controls src="../audio/p1_dispara_enemigo.mp3"></audio> |
| Un tiro apuntado, del cañón, la bestia o un robot (0xD03F) | <audio controls src="../audio/p1_tiro_apuntado.mp3"></audio> |
| La granada (0xD07B) | <audio controls src="../audio/p1_granada.mp3"></audio> |
| La granada grande (0xD07B) | <audio controls src="../audio/p1_granada_doble.mp3"></audio> |
| La bomba (0xD07B) | <audio controls src="../audio/p1_bomba.mp3"></audio> |
| La bestia cae al suelo (0xD02E) | <audio controls src="../audio/p1_bestia_cae.mp3"></audio> |

| La segunda parte | |
|---|---|
| Un disparo (0x7135 de `motor_b.asm`) | <audio controls src="../audio/p2_disparo.mp3"></audio> |
| La media luna (0x70C7) | <audio controls src="../audio/p2_media_luna.mp3"></audio> |
| Elegir una tecla (0x70C7) | <audio controls src="../audio/p2_elegir_tecla.mp3"></audio> |
| Una explosión (0x718F) | <audio controls src="../audio/p2_explosion.mp3"></audio> |
| Perder una vida (0x718F) | <audio controls src="../audio/p2_muerte.mp3"></audio> |
| Pisar una mina (0x7117) | <audio controls src="../audio/p2_mina.mp3"></audio> |
| Los pasos del zancudo (0x70B3) | <audio controls src="../audio/p2_pasos.mp3"></audio> |
| El zancudo echa a caer (0x70B3) | <audio controls src="../audio/p2_pasos_caida.mp3"></audio> |
| Dispara un enemigo (0x7171) | <audio controls src="../audio/p2_dispara_enemigo.mp3"></audio> |
| El cañón (0x7171) | <audio controls src="../audio/p2_tiro_canon.mp3"></audio> |
| Coger energía (0x7171) | <audio controls src="../audio/p2_energia.mp3"></audio> |
| Dispara el último enemigo (0x715D) | <audio controls src="../audio/p2_tiro_jefe.mp3"></audio> |
| Coger el traje (0x7081) | <audio controls src="../audio/p2_traje.mp3"></audio> |
| Un disparo en la estatua (0x7081) | <audio controls src="../audio/p2_estatua.mp3"></audio> |
| La estatua da los rayos (0x7081) | <audio controls src="../audio/p2_rayos.mp3"></audio> |
| Cae el último enemigo (0x7081) | <audio controls src="../audio/p2_final.mp3"></audio> |

Muchos son **el mismo sonido a otra velocidad**: con catorce efectos salen estas veintiséis grabaciones.
