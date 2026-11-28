# Gerado por tools/gerar_missoes.py.
tag @s add terras_partidas_classe
tag @s add tp_classe_tanque
puffish_skills category unlock @s terras_partidas:tanque
function terras_partidas:kit/tanque
ftbquests change_progress @s complete 3BB64CCD28B4E329
ftbquests change_progress @s complete 7705A346645D703A
playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 1 1
