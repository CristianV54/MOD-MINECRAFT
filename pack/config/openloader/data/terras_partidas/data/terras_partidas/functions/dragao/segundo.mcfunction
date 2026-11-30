# Roda a cada segundo (chamada por lento/segundo).
# 1) O filhote que acabou de chocar já nasce domado pelo jogador mais perto (o Dragon Mounts não faz isso sozinho).
execute as @e[type=dragonmounts:dragon,tag=!tp_dono] at @s run function terras_partidas:dragao/domar
# 2) Filhotes crescem em 10 minutos (growth_time 12000 nas raças). Os que nasceram antes, com 1 hora pela frente, são acertados aqui.
execute as @e[type=dragonmounts:dragon] store result score @s tp_tempo run data get entity @s Age
execute as @e[type=dragonmounts:dragon,scores={tp_tempo=..-12001}] run data modify entity @s Age set value -12000
