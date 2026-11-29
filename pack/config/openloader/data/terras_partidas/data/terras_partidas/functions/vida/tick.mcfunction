# Regeneração fora de combate: 6 segundos (120 ticks) sem levar dano e a vida volta sozinha,
# sem gastar comida. Levar dano zera o contador.
# A Regeneração II cura a cada 25 ticks; reaplicar a cada tick reiniciaria o relógio do efeito e ele
# nunca curaria. Por isso o efeito é dado de novo só a cada 25 ticks (o contador volta para 95).
scoreboard players add @a tp_calmo 0
scoreboard players set @a[scores={tp_dano=1..}] tp_calmo 0
scoreboard players set @a[scores={tp_dano=1..}] tp_dano 0
scoreboard players add @a tp_calmo 1
execute as @a[scores={tp_calmo=120..},gamemode=!spectator,gamemode=!creative] run effect give @s minecraft:regeneration 3 1 true
scoreboard players set @a[scores={tp_calmo=120..}] tp_calmo 95
