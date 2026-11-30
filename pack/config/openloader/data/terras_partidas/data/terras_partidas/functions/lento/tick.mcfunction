# Relógio: roda terras_partidas:lento/segundo uma vez por segundo (20 ticks).
scoreboard players add #relogio tp_tempo 1
execute if score #relogio tp_tempo matches 20.. run function terras_partidas:lento/segundo
