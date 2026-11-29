# Gerado por tools/gerar_missoes.py: bússolas deste capítulo para o mundo em que o jogador está.
tellraw @s ["",{"text":"[Mestre Vellan] ","color":"gold"},{"text":"Bússolas deste ato para o mundo em que você está. Se nada aparecer, vá para o mundo do destino (mundo normal, Nether, End ou céu) e tente de novo.","color":"white"}]
execute if dimension minecraft:overworld run function terras_partidas:bussola/covil_frostmaw
execute if dimension minecraft:overworld run function terras_partidas:bussola/bosque_umvuthana
execute if dimension minecraft:overworld run function terras_partidas:bussola/labirinto_de_gelo
