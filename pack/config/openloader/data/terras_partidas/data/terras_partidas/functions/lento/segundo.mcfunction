scoreboard players set #relogio tp_tempo 0
# Regeneração natural mais forte, sem efeito: toda cura vale o dobro (cura recebida +100%).
# Cada coração regenerado pela fome custa a mesma comida, então a vida sobe duas vezes mais rápido.
# O modificador tem UUID fixo: se o jogador já tem, o comando só falha em silêncio. Depois de morrer, volta sozinho.
execute as @a run attribute @s attributeslib:healing_received modifier add 5ea1c4af-7c0d-4e11-9a2b-c0de00000001 "SealCraft: cura natural" 1.0 add
# Dragões: nascem domados e crescem mais rápido.
function terras_partidas:dragao/segundo
