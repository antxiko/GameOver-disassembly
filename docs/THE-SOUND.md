# The sound

**The game has no music.** The MP3s come from running it and synthesising what it writes to the sound chip (`tools/sonidos.py`): they are not recorded from an MSX.

| The first part | |
|---|---|
| A shot (0xCF9D in `motor_a.asm`) | <audio controls src="audio/p1_disparo.mp3"></audio> |
| The double shot (0xCFC5) | <audio controls src="audio/p1_disparo_doble.mp3"></audio> |
| An explosion (0xCFF7) | <audio controls src="audio/p1_explosion.mp3"></audio> |
| Picking something up, or choosing a key (0xCF6B) | <audio controls src="audio/p1_coger.mp3"></audio> |
| An enemy fires (0xD03F) | <audio controls src="audio/p1_dispara_enemigo.mp3"></audio> |
| An aimed shot, by the cannon, the beast or a robot (0xD03F) | <audio controls src="audio/p1_tiro_apuntado.mp3"></audio> |
| The grenade (0xD07B) | <audio controls src="audio/p1_granada.mp3"></audio> |
| The big grenade (0xD07B) | <audio controls src="audio/p1_granada_doble.mp3"></audio> |
| The bomb (0xD07B) | <audio controls src="audio/p1_bomba.mp3"></audio> |
| The beast lands (0xD02E) | <audio controls src="audio/p1_bestia_cae.mp3"></audio> |

| The second part | |
|---|---|
| A shot (0x7135 in `motor_b.asm`) | <audio controls src="audio/p2_disparo.mp3"></audio> |
| The crescent (0x70C7) | <audio controls src="audio/p2_media_luna.mp3"></audio> |
| Choosing a key (0x70C7) | <audio controls src="audio/p2_elegir_tecla.mp3"></audio> |
| An explosion (0x718F) | <audio controls src="audio/p2_explosion.mp3"></audio> |
| Losing a life (0x718F) | <audio controls src="audio/p2_muerte.mp3"></audio> |
| Stepping on a mine (0x7117) | <audio controls src="audio/p2_mina.mp3"></audio> |
| The strider's steps (0x70B3) | <audio controls src="audio/p2_pasos.mp3"></audio> |
| The strider starts to fall (0x70B3) | <audio controls src="audio/p2_pasos_caida.mp3"></audio> |
| An enemy fires (0x7171) | <audio controls src="audio/p2_dispara_enemigo.mp3"></audio> |
| The cannon (0x7171) | <audio controls src="audio/p2_tiro_canon.mp3"></audio> |
| Picking up energy (0x7171) | <audio controls src="audio/p2_energia.mp3"></audio> |
| The last enemy fires (0x715D) | <audio controls src="audio/p2_tiro_jefe.mp3"></audio> |
| Picking up the suit (0x7081) | <audio controls src="audio/p2_traje.mp3"></audio> |
| A shot at the statue (0x7081) | <audio controls src="audio/p2_estatua.mp3"></audio> |
| The statue gives the rays (0x7081) | <audio controls src="audio/p2_rayos.mp3"></audio> |
| The last enemy falls (0x7081) | <audio controls src="audio/p2_final.mp3"></audio> |

Many are **the same sound at another speed**: fourteen effects give these twenty-six recordings.
