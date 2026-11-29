# Gerado por tools/gerar_missoes.py: bússolas deste capítulo para o mundo em que o jogador está.
tellraw @s ["",{"text":"[Mestre Vellan] ","color":"gold"},{"text":"Bússolas deste ato para o mundo em que você está. Se nada aparecer, vá para o mundo do destino (mundo normal, Nether, End ou céu) e tente de novo.","color":"white"}]
execute if dimension minecraft:overworld run function terras_partidas:bussola/betterstrongholds_stronghold
execute if dimension minecraft:the_end run function terras_partidas:bussola/cataclysm_ruined_citadel
execute if dimension minecraft:the_end run function terras_partidas:bussola/bosses_of_mass_destruction_obsidilith_arena
execute if dimension minecraft:overworld run function terras_partidas:bussola/cataclysm_ancient_factory
execute if dimension minecraft:the_nether run function terras_partidas:bussola/block_factorys_bosses_underworld_arena
execute if dimension minecraft:overworld run function terras_partidas:bussola/bosses_of_mass_destruction_void_blossom
execute if dimension minecraft:overworld run function terras_partidas:bussola/cataclysm_sunken_city
