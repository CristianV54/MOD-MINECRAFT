# Bússola para Fortaleza do End (mundo normal). Gerado por tools/gerar_missoes.py.
scoreboard players set @s tp_alvo_ok 0
execute in minecraft:overworld run loot give @s loot terras_partidas:alvos/betterstrongholds_stronghold
execute store success score @s tp_alvo_ok if data entity @s Inventory[{tag:{tp_alvo:"betterstrongholds_stronghold"}}].tag.Decorations[0]
execute if score @s tp_alvo_ok matches 1 store result score @s tp_alvo_x run data get entity @s Inventory[{tag:{tp_alvo:"betterstrongholds_stronghold"}}].tag.Decorations[0].x
execute if score @s tp_alvo_ok matches 1 store result score @s tp_alvo_z run data get entity @s Inventory[{tag:{tp_alvo:"betterstrongholds_stronghold"}}].tag.Decorations[0].z
clear @s minecraft:filled_map{tp_alvo:"betterstrongholds_stronghold"}
clear @s minecraft:map{tp_alvo:"betterstrongholds_stronghold"}
execute if score @s tp_alvo_ok matches 1 run summon minecraft:item ~ ~0.5 ~ {Tags:["tp_bussola_nova"],PickupDelay:0s,Item:{id:"minecraft:compass",Count:1b,tag:{LodestoneTracked:0b,LodestoneDimension:"minecraft:overworld",LodestonePos:{X:0,Y:64,Z:0},display:{Name:'{"text": "Bússola: Fortaleza do End", "color": "gold", "italic": false}',Lore:['{"text": "Aponta para: Fortaleza do End.", "color": "gray"}','{"text": "Funciona no mundo normal.", "color": "gray"}']}}}}
execute if score @s tp_alvo_ok matches 1 store result entity @e[type=minecraft:item,tag=tp_bussola_nova,limit=1,sort=nearest] Item.tag.LodestonePos.X int 1 run scoreboard players get @s tp_alvo_x
execute if score @s tp_alvo_ok matches 1 store result entity @e[type=minecraft:item,tag=tp_bussola_nova,limit=1,sort=nearest] Item.tag.LodestonePos.Z int 1 run scoreboard players get @s tp_alvo_z
tag @e[type=minecraft:item,tag=tp_bussola_nova] remove tp_bussola_nova
execute if score @s tp_alvo_ok matches 1 run tellraw @s ["",{"text":"[Mestre Vellan] ","color":"gold"},{"text":"Fortaleza do End: X ","color":"white"},{"score":{"name":"@s","objective":"tp_alvo_x"},"color":"yellow"},{"text":", Z ","color":"white"},{"score":{"name":"@s","objective":"tp_alvo_z"},"color":"yellow"},{"text":". A bússola aponta para lá (mundo normal).","color":"white"}]
execute unless score @s tp_alvo_ok matches 1 run tellraw @s ["",{"text":"[Mestre Vellan] ","color":"gold"},{"text":"Não achei Fortaleza do End perto daqui. Abra espaço no inventário e use a missão \"Bússolas de Novo\" deste ato estando no mundo normal.","color":"red"}]
