# Classe Assassino: roda como o jogador que apertou "Escolher" no Mestre Vellan.
execute unless entity @s[tag=terras_partidas_classe] run function terras_partidas:classe/assassino_aplicar
execute if entity @s[tag=terras_partidas_classe,tag=!tp_classe_assassino] run tellraw @s {"text":"Você já escolheu a sua classe. A escolha é para sempre.","color":"red"}
execute if entity @s[tag=terras_partidas_classe,tag=!tp_classe_assassino] run advancement revoke @s only terras_partidas:classe/assassino
