# Bússola para Masmorra do Invocador (Everbright). Gerado por tools/gerar_missoes.py.
scoreboard players set @s tp_alvo_ok 0
execute in blue_skies:everbright run loot give @s loot terras_partidas:alvos/blue_skies_everbright_blinding_dungeon
execute store success score @s tp_alvo_ok if data entity @s Inventory[{tag:{tp_alvo:"blue_skies_everbright_blinding_dungeon"}}].tag.Decorations[0]
execute if score @s tp_alvo_ok matches 1 store result score @s tp_alvo_x run data get entity @s Inventory[{tag:{tp_alvo:"blue_skies_everbright_blinding_dungeon"}}].tag.Decorations[0].x
execute if score @s tp_alvo_ok matches 1 store result score @s tp_alvo_z run data get entity @s Inventory[{tag:{tp_alvo:"blue_skies_everbright_blinding_dungeon"}}].tag.Decorations[0].z
clear @s minecraft:filled_map{tp_alvo:"blue_skies_everbright_blinding_dungeon"}
clear @s minecraft:map{tp_alvo:"blue_skies_everbright_blinding_dungeon"}
execute if score @s tp_alvo_ok matches 1 run summon minecraft:item ~ ~0.5 ~ {Tags:["tp_bussola_nova"],PickupDelay:0s,Item:{id:"minecraft:compass",Count:1b,tag:{LodestoneTracked:0b,LodestoneDimension:"blue_skies:everbright",LodestonePos:{X:0,Y:64,Z:0},display:{Name:'{"text": "Bússola: Masmorra do Invocador", "color": "gold", "italic": false}',Lore:['{"text": "Aponta para: Masmorra do Invocador.", "color": "gray"}','{"text": "Funciona no Everbright.", "color": "gray"}']}}}}
execute if score @s tp_alvo_ok matches 1 store result entity @e[type=minecraft:item,tag=tp_bussola_nova,limit=1,sort=nearest] Item.tag.LodestonePos.X int 1 run scoreboard players get @s tp_alvo_x
execute if score @s tp_alvo_ok matches 1 store result entity @e[type=minecraft:item,tag=tp_bussola_nova,limit=1,sort=nearest] Item.tag.LodestonePos.Z int 1 run scoreboard players get @s tp_alvo_z
tag @e[type=minecraft:item,tag=tp_bussola_nova] remove tp_bussola_nova
execute if score @s tp_alvo_ok matches 1 run tellraw @s ["",{"text":"[Mestre Vellan] ","color":"gold"},{"text":"Masmorra do Invocador: X ","color":"white"},{"score":{"name":"@s","objective":"tp_alvo_x"},"color":"yellow"},{"text":", Z ","color":"white"},{"score":{"name":"@s","objective":"tp_alvo_z"},"color":"yellow"},{"text":". A bússola aponta para lá (Everbright).","color":"white"}]
execute unless score @s tp_alvo_ok matches 1 run tellraw @s ["",{"text":"[Mestre Vellan] ","color":"gold"},{"text":"Não achei Masmorra do Invocador perto daqui. Abra espaço no inventário e use a missão \"Bússolas de Novo\" deste ato estando no Everbright.","color":"red"}]
