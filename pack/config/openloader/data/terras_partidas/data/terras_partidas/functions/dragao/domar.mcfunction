# Dá dono ao dragão que ainda não tem: o jogador mais perto (até 24 blocos). Com dono, o jogo já trata como domado.
execute unless data entity @s Owner if entity @p[distance=..24] run data modify entity @s Owner set from entity @p[distance=..24] UUID
execute if data entity @s Owner run tellraw @p[distance=..24] {"text":"Seu filhote de dragão já nasceu domado por você. Ele cresce em uns 10 minutos.","color":"green"}
execute if data entity @s Owner run tag @s add tp_dono
