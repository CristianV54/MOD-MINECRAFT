# Gerado por tools/gerar_missoes.py: bússolas deste capítulo para o mundo em que o jogador está.
tellraw @s ["",{"text":"[Mestre Vellan] ","color":"gold"},{"text":"Bússolas deste ato para o mundo em que você está. Se nada aparecer, vá para o mundo do destino (mundo normal, Nether, End ou céu) e tente de novo.","color":"white"}]
execute if dimension minecraft:overworld run function terras_partidas:bussola/casa_do_guardiao
execute if dimension blue_skies:everbright run function terras_partidas:bussola/blue_skies_everbright_blinding_dungeon
execute if dimension blue_skies:everbright run function terras_partidas:bussola/blue_skies_nature_dungeon
execute if dimension blue_skies:everdawn run function terras_partidas:bussola/blue_skies_everdawn_blinding_dungeon
execute if dimension blue_skies:everdawn run function terras_partidas:bussola/blue_skies_poison_dungeon
