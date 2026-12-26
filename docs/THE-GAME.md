# The game

![the menu of the first part](imagenes/p1_menu.png)

A soldier, two planets and plenty to shoot at. The tape carries one part on each side: **Hypsis**, twenty screens in a row, and **Sckunn**, twenty-three that do not run in a line and hide a way the game does not explain.

## The keys

| | Keyboard | Joystick |
|---|---|---|
| Left and right | O and P | stick |
| Jump or climb, and crouch or go down | Q and A | stick |
| Fire | space | button |
| Grenade, or crescent in the second part | GRAPH | you choose |
| Pause | H | you choose |
| Back to the menu | ESC | you choose |

![choosing the keys](imagenes/p1_menu_teclas.gif)

![the movements](imagenes/p1_movimientos.gif)

![a ladder](imagenes/p1_escalera.gif)

![the platforms](imagenes/p1_plataformas.gif)

## Energy and lives

Three lives and a bar of energy. A bullet takes one line and bumping into an enemy, two. Falling into a pit kills.

![out of energy](imagenes/p1_muere_sin_energia.gif)

![the pit](imagenes/p1_muere_en_el_foso.gif)

## The drums

They open with three shots and what comes out **is drawn by lot** (0x4E97 in `programa_a.asm`):

| | Comes out | What it does |
|---|---|---|
| Heart | 30% | rises by itself; if you catch it, it fills the bar |
| Three grenades | 26% | three more grenades |
| Shield | 19% | some ten seconds with nothing hurting you |
| POW UP | 14% | double shot, and grenades that go off in style |
| **Bomb** | 11% | **touching it costs a life** |

![a heart](imagenes/p1_bidon_energia.gif)

![grenades](imagenes/p1_bidon_granadas.gif)

![the shield](imagenes/p1_bidon_escudo.gif)

![the double shot](imagenes/p1_bidon_disparo_doble.gif)

![the bomb](imagenes/p1_bidon_bomba.gif)

![a grenade](imagenes/p1_lanza_granada.gif)

![the grenade, with the double shot](imagenes/p1_granada_con_disparo_doble.gif)

## The code

![the end of the first part](imagenes/p1_final_clave.gif)

*At the end of the first part the hero blows up and the code for the second appears: **65535**.*

![the right code](imagenes/p2_clave_buena.gif)

![the movements, in the second part](imagenes/p2_movimientos.gif)

*All the GIFs on this site are played with the keys, without touching the memory.*
