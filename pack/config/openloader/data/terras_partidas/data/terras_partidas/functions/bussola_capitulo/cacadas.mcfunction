# Gerado por tools/gerar_missoes.py: bússolas deste capítulo para o mundo em que o jogador está.
tellraw @s ["",{"text":"[Mestre Vellan] ","color":"gold"},{"text":"Bússolas deste ato para o mundo em que você está. Se nada aparecer, vá para o mundo do destino (mundo normal, Nether, End ou céu) e tente de novo.","color":"white"}]
execute if dimension minecraft:overworld run function terras_partidas:bussola/block_factorys_bosses_sandworm_nest
execute if dimension minecraft:overworld run function terras_partidas:bussola/mowziesmobs_monastery
execute if dimension minecraft:overworld run function terras_partidas:bussola/bosses_of_mass_destruction_lich_tower
execute if dimension minecraft:overworld run function terras_partidas:bussola/block_factorys_bosses_yeti_hideout
execute if dimension minecraft:overworld run function terras_partidas:bussola/block_factorys_bosses_dragon_tower
execute if dimension minecraft:overworld run function terras_partidas:bussola/cataclysm_cursed_pyramid
execute if dimension minecraft:overworld run function terras_partidas:bussola/cataclysm_frosted_prison
execute if dimension minecraft:overworld run function terras_partidas:bussola/block_factorys_bosses_kraken_ship
