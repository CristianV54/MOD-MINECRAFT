# Gerado por tools/gerar_missoes.py. Cada jogador pega um ovo só (tag tp_ovo_recebido).
execute if entity @s[tag=tp_ovo_recebido] run tellraw @s {"text":"Você já pegou o seu ovo de dragão. Cada caçador recebe um só.","color":"red"}
execute unless entity @s[tag=tp_ovo_recebido] run give @s dragonmounts:dragon_egg{ BlockEntityTag:{ Breed:"dragonmounts:forest" } } 1
execute unless entity @s[tag=tp_ovo_recebido] run give @s minecraft:moss_block 8
execute unless entity @s[tag=tp_ovo_recebido] run give @s minecraft:saddle 1
execute unless entity @s[tag=tp_ovo_recebido] run give @s minecraft:cooked_beef 16
execute unless entity @s[tag=tp_ovo_recebido] run give @s minecraft:cod 16
execute unless entity @s[tag=tp_ovo_recebido] run playsound minecraft:entity.ender_dragon.growl neutral @s ~ ~ ~ 0.4 1.6
tag @s add tp_ovo_recebido
