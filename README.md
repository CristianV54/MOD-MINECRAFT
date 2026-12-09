# SealCraft

**SealCraft: RPG em Português.** Modpack brasileiro de RPG com combate estilo souls, chefes, dungeons e uma história contada em português.

- **Versão:** Minecraft 1.20.1 com Forge 47.4.29
- **Mods:** 119 no total (98 rodam no servidor e 21 só no jogador), mais 1 pacote de animações
- **Objetivo:** ser mais leve que o DawnCraft (305 mods) e rodar bem com 6 GB de RAM
- **Publicação:** textos da página do CurseForge e do Modrinth em `docs/PUBLICACAO.md`
- **Estado:** **história completa**, com 5 atos, 144 missões em português (contando as Caçadas), 19 chefes de história, 2 desafios lendários e dragões. Ainda não foi jogada de ponta a ponta.

**Sobre o nome:** o nome do pacote é SealCraft. O identificador interno continua `terras_partidas` (datapack, funções, tags, árvores de habilidades) para não quebrar mundos e o progresso de quem já está jogando. O jogador não vê esse identificador.

## O que já foi testado

- Um servidor dedicado ligou com todos os mods de servidor em cerca de 35 segundos, gerou o mundo e desligou sem travar.
- As 144 missões carregam sem erro, e o servidor mantém os IDs delas (o progresso dos jogadores não se perde entre atualizações).
- Todos os itens, chefes e estruturas citados nas missões existem nos mods.
- Os 4 mapas do tesouro saem preenchidos, com o X no local certo. Na semente de teste: Câmara Forjada a 450 blocos, Frostmaw a 1.950, navio do Labirinto de Gelo a 1.910 e bosque do Umvuthi a 3.200.
- **Ainda não foi testado:** abrir o jogo no PC (lado do jogador) e jogar as missões de verdade.

## Mods por categoria

**Combate e classes**
Epic Fight, Iron's Spells 'n Spellbooks, Paragliders, Simply Swords, Epic Knights, Pufferfish's Skills (árvore de habilidades), Apotheosis (itens com raridade e atributos)

**Chefes e monstros**
L_Ender's Cataclysm, Bosses'Rise, Mowzie's Mobs, Bosses of Mass Destruction, Aquamirae, Meet Your Fight, Born in Chaos, Illage and Spillage, The Undead Revamped, Mutant Monsters, Alex's Mobs, Creeper Overhaul, Friends&Foes, Deeper and Darker

**Mundo, estruturas e dimensões**
Terralith, Blue Skies (2 dimensões novas), When Dungeons Arise, Dungeons and Taverns, Towns and Towers, Structory, pacote completo do YUNG's (dungeons, minas, fortalezas e templos melhores), Lootr

**História e missões**
FTB Quests (livro de missões), Easy NPC (personagens com diálogo para contar a história)

**Montarias**
Dragon Mounts: Legacy (8 tipos de dragão), Shellback do Aquamirae, Straddler do Alex's Mobs e os cavalos normais

**Facilidades**
JEI, Jade, Xaero's Minimap e World Map, Waystones, Sophisticated Backpacks e Sophisticated Storage (mochilas e baús que podem ser melhorados), Handcrafted (móveis e decoração), Corpse, AppleSkin, Guard Villagers, Farmer's Delight

**Desempenho e visual**
Embeddium, FerriteCore, ModernFix, ImmediatelyFast, Entity Culling, Canary, Saturn, Krypton, Clumps, AI Improvements, AmbientSounds, Sound Physics Remastered

## Ato 1: O Chamado (pronto)

O livro de missões abre pelo botão do FTB Quests no inventário. O Ato 1 tem 25 missões:

1. **O Chamado**: carta do Mestre Vellan explicando a história e o combate do Epic Fight. Dá o livro da esquiva "Rolar".
2. **Escolha seu Caminho**: o jogador escolhe **uma** classe entre 5, e as outras ficam bloqueadas. O kit vai **direto para o inventário**, pela função `terras_partidas:kit/<classe>`. A função roda tanto pelo botão do Mestre Vellan quanto pela recompensa automática da missão, e tem uma trava (`tp_kit_recebido`) contra kit duplicado. Os kits:
   - **Guerreiro**: espada longa, armadura de malha completa e poções de força
   - **Tanque**: escudo, capacete, peitoral e calça de ferro, lança e a técnica Aparar
   - **Assassino**: duas adagas com Afiação I, armadura leve, 3 poções de velocidade, 4 pérolas do End e a esquiva Passo
   - **Mago**: livro de feitiços **já inscrito** com Bola de Fogo II, Míssil Mágico II, Estilhaço de Gelo e Cura, que chega **equipado no espaço do livro** (`curios replace spellbook`), roupa completa de mago andarilho, Mesa de Inscrição e pergaminhos extras. Os feitiços do livro não acabam, só gastam mana. Os pergaminhos soltos são de uso único, a não ser que sejam gravados no livro na Mesa de Inscrição.
   - **Caçador**: arco com Força II, 128 flechas, armadura de couro completa e adaga
3. **Trilha de sobrevivência**: ferramentas de ferro, mochila, dormir numa cama e achar uma vila.
4. **Trilha de combate**: derrotar 10 zumbis e 10 esqueletos.
5. **Os três chefes**, cada um guardando um Fragmento do Selo:
   - **Swampjaw** (Meet Your Fight): o Mestre entrega a Isca Fóssil, que invoca o chefe.
   - **Bellringer** (Meet Your Fight): exige um peitoral de ferro e dá o Sino Assombrado.
   - **Cavaleiro Forjado** (Mowzie's Mobs): o Mestre entrega um **mapa do tesouro** até a Câmara Forjada, no subsolo.

   Cada chefe também dá um livro de habilidade do Epic Fight: **Pulo Fantasma** (pulo duplo), **Técnico** e **Mestre da Espada**.
6. **Relatório ao Mestre**: fecha o ato e dá o planador (Paraglider) pra explorar o Ato 2.

Se o jogador perder a luta, as missões opcionais "Mais uma Isca" e "Outro Sino" trocam ossos ou ouro por outro item de invocação.

## Ato 2: Terras Selvagens (pronto)

Começa depois do relatório do Ato 1. São 30 missões (contando a linha do dragão e do Gabriel) divididas em quatro frentes, que podem ser feitas em qualquer ordem. Em três delas o Mestre entrega um **mapa do tesouro** com o X no local do chefe, como no DawnCraft.

| Frente | Como chegar | Chefe | Habilidade ganha |
|---|---|---|---|
| Gelo Eterno | Mapa até o covil, num bioma de neve | Frostmaw (Mowzie's) | Hipervitalidade |
| Savanas Queimadas | Mapa até o bosque dos Umvuthana | Umvuthi (Mowzie's) | Salto Devastador |
| Mar Congelado | Mapa até o Labirinto de Gelo, depois a Concha-Corneta | Capitã Cornelia (Aquamirae) | Ataque Meteoro |
| Mesa da Fortuna | Peitoral de diamante dá a Aposta do Diabo | Dame Fortuna (Meet Your Fight) | Ladrão de Fôlego |

Também tem missões de apoio (mochila de ferro, mesa de encantamento, Waystone própria), uma missão extra contra a Mãe do Labirinto e missões repetíveis pra trocar recursos por outro item de invocação. O relatório final dá obsidiana e isqueiro, preparando o Nether do Ato 3.

**Gabriel e o ovo de dragão:** logo depois do **relatório do Ato 1** (para o jogador ter o dragão nas viagens longas do Ato 2; no Ato 3 o Nether é apertado para voar), o Mestre apresenta o **Gabriel, o Guardião dos Dragões** (homenagem a um amigo do autor). A missão "O Guardião dos Dragões" faz o Gabriel aparecer ao lado do jogador, e "Fale com o Gabriel" completa quando o jogador aperta "Estou pronto" na conversa (conquista invisível `terras_partidas:falou_gabriel`). Aí o Gabriel entrega o ovo, e o jogador escolhe **um** entre Fogo, Gelo, Água e Floresta (mod Dragon Mounts: Legacy). Cada ovo vem com blocos do habitat dele, porque o ambiente em volta pode mudar o tipo do dragão, e com sela e carne. O filhote nasce domado pelo jogador mais perto e cresce em 10 minutos (`growth_time` 12000 nas raças, em `data/dragonmounts/dragonmounts/dragon_breeds/`, e a função `dragao/segundo`); o ovo vem com 16 bifes (curar) e 16 peixes (crescer mais rápido e cruzar). A missão "Primeiro Voo" completa sozinha quando o jogador voa montado no dragão (conquista invisível `terras_partidas:primeiro_voo`, gatilho de tick com o jogador montado em `dragonmounts:dragon` fora do chão).

## Ato 3: Abismo e Fogo (pronto)

Começa depois do relatório do Ato 2, no Nether. São 19 missões. No Nether os mapas ficam ilegíveis por causa do teto, então as missões rodam um `/locate` e **mandam as coordenadas no chat** do jogador.

| Frente | Local | Chefe | Habilidade ganha |
|---|---|---|---|
| Forja das Almas | Coordenadas no chat | Monstruosidade de Netherita (Cataclysm) | Resistência |
| Arena Ardente | Coordenadas no chat, depois Cinzas Flamejantes no Altar de Fogo | Ignis (Cataclysm) | Berserker |
| Mão de Ferro | Coordenadas no chat | Manopla do Nether (BOMD) | Fuga de Emergência |
| Chefe final | 3 crânios de esqueleto wither + 4 areias das almas | Wither | Colheita da Morte |

Também tem a fortaleza (com coordenadas), varas de blaze e uma missão extra de netherita. O relatório final anuncia o Ato 4, nas dimensões do Blue Skies.

**Ajustes no mundo para o Ato 3** (no datapack): a Forja das Almas e a Arena Ardente ficam mais perto umas das outras, e a Arena pode nascer em mais biomas do Nether. Na semente de teste, as distâncias ficaram assim:
- **Forja:** caiu de 1.273 para 527 blocos.
- **Arena:** caiu de 1.318 para 782 blocos.
- **Manopla:** 463 blocos (não mudou).
- **Fortaleza:** 1.011 blocos (não mudou).

**Atenção:** o YUNG's Better Fortresses substitui a fortaleza normal. Por isso, missões que procuram fortaleza precisam usar `betterfortresses:fortress`, e não `minecraft:fortress`.

## Ato 4: Além do Céu (pronto)

Começa depois do relatório do Ato 3. São 22 missões nas duas dimensões do Blue Skies. Os quatro chefes são os guardiões originais do Selo, enlouquecidos pelos fragmentos.

**Como entrar:**
- O Mestre entrega um **mapa até a Casa do Guardião do Portal**, o **Isqueiro Zeal** e 16 tijolos de cada tipo.
- O portal tem a mesma moldura do portal do Nether. Pelo código do mod:
  - **Tijolo de Pedra Turquesa** leva ao **Everbright**.
  - **Tijolo de Pedra Lunar** leva ao **Everdawn**.

**Como funciona cada masmorra:** coordenadas no chat, entrar na masmorra, achar a chave num baú, usar a chave na pedra-chave e derrotar o chefe.

| Mundo | Masmorra | Chefe | Habilidade ganha |
|---|---|---|---|
| Everbright | Masmorra Ofuscante | Summoner | Revelação |
| Everbright | Masmorra da Natureza | Starlit Crusher | Força Proibida |
| Everdawn | Masmorra Ofuscante | Alchemist | Pele Adaptativa |
| Everdawn | Masmorra do Veneno | Arachnarch | Vingança |

O relatório final dá 12 olhos do Ender e anuncia o Ato 5, no End. Na semente de teste:
- **Casa do Guardião:** cerca de 1.060 blocos do spawn.
- **Masmorras:** 1.470, 742, 637 e 2.050 blocos dentro das dimensões.

Com o dragão do Ato 2 essas viagens ficam bem mais rápidas.

## Ato 5: O Fim do Selo (pronto)

Começa depois do relatório do Ato 4. São 26 missões: a jornada até o End, dois guardiões do vazio e o chefe final. Depois do final ficam dois desafios lendários opcionais.

| Etapa | Local | Chefe | Habilidade ganha |
|---|---|---|---|
| O Vazio | Fortaleza do End (coordenadas no chat) | Dragão do Ender | Guarda de Impacto |
| Primeiro guardião | Cidadela Arruinada no End (aparece perto do Altar do Vazio) | Guardião do Ender (Cataclysm) | Viciado em Adrenalina |
| Segundo guardião | Arena de Obsidiana no End (Olhos do Ender nos altares) | Obsidilith (BOMD) | Quebra-Ossos |
| Chefe final | Fábrica Antiga no subsolo (acorda com a Estrela do Nether do Wither) | O Arauto / The Harbinger (Cataclysm) | Catarse |
| Desafio lendário | Cavernas verdes | Void Blossom (BOMD) | - |
| Desafio lendário | Cidade Afundada no oceano (Sacrifício Abissal no Altar do Abismo) | O Leviatã (Cataclysm) | - |

Na semente de teste, as distâncias ficaram assim:
- **Fortaleza do End:** 1.488 blocos.
- **Cidadela:** 1.488 blocos, no End.
- **Arena de Obsidiana:** 2.154 blocos, no End.
- **Fábrica Antiga:** 1.329 blocos.
- **Flor do Vazio:** 910 blocos.
- **Cidade Afundada:** 5.543 blocos. É longe, mas é opcional e fica pra depois do final.

**Atenção:** o YUNG's Better Strongholds substitui a fortaleza do End. O ID certo é `betterstrongholds:stronghold`.

## Árvores de habilidades

A tecla **K** abre o **Pufferfish's Skills**, com uma aba para cada árvore.

### Árvores gerais (para todo mundo)

Liberadas desde o começo, para qualquer classe. Cada uma tem um nível próprio e sobe com uma atividade diferente. Cada nível dá 1 ponto, até o nível 50.

| Árvore | Como sobe | Ramos |
|---|---|---|
| **Combate** | Matando monstros | Golpes (dano), Agilidade (velocidade de ataque, alcance), Sangue (roubo de vida, repulsão), Impacto (atordoar, perfurar armadura), Fúria (crítico) |
| **Mineração** | Quebrando blocos. Minérios valem muito mais que pedra. | Picareta (velocidade de mineração), Alcance (alcance de blocos, subir degraus), Sorte, Sabedoria (experiência extra), Couro de Mineiro (armadura) |
| **Vida** | Comendo e sobrevivendo a dano | Coração (vida), Couro (armadura e resistência), Viajante (velocidade, nado, degraus), Cura (cura recebida, escudo de cura extra), Fôlego |

- **Formato:** uma habilidade inicial e 5 ramos de 8 habilidades. As 7 primeiras de cada ramo custam 1 ponto e são fracas. A última, o ápice, custa 3 pontos e é mais forte.
- **Tamanho:** 41 habilidades e 51 pontos para completar cada árvore.
- **Ritmo:** a experiência por nível é `40 + nível x 25` (Combate) e `25 + nível x 15` (Mineração e Vida).

### Árvores das classes

Cada classe tem uma árvore própria, que fica trancada até o jogador escolher a classe no Ato 1.
- **Formato:** uma habilidade inicial e 6 ramos de 7 habilidades. As 6 primeiras de cada ramo custam 1 ponto. O ápice custa 3 pontos e é mais forte.
- **Tamanho:** 43 habilidades e 55 pontos pra completar cada árvore.
- **Pontos:**
  - **Monstros:** matar dá experiência (XP que o monstro solta + vida máxima / 10). Cada nível vale 1 ponto, até o nível 30. A experiência por nível é `60 + nível x 35`, umas 3 vezes mais lenta que na primeira versão.
  - **Chefes:** cada chefe derrotado dá **+1 ponto**, num total de 31 chefes (história e Caçadas).
  - **Começo:** a árvore começa com 1 ponto, pra comprar a habilidade inicial.
  - **Conta:** dá uns 62 pontos no jogo inteiro para uma árvore de 55, então ela só fica completa perto do fim.
- **Por que mudou (versão 0.22.0):** a primeira versão tinha 13 habilidades por classe, e o Mago, que mata muitos monstros de uma vez, completava tudo cedo. Agora são mais habilidades, cada uma mais fraca.

| Classe | Habilidade inicial | Ramos |
|---|---|---|
| Guerreiro | +1 de dano | Força, Vigor, Ritmo, Couraça, Impacto, Fúria (o ápice acerta +1 inimigo por golpe) |
| Tanque | +4 de vida | Couraça, Firmeza, Vitalidade, Bastião (resistência a magia), Revide, Resistência (fôlego) |
| Assassino | +5% de velocidade | Lâmina (crítico), Sombra (esquiva), Fôlego, Ponto Fraco (ignorar armadura), Passos, Duas Lâminas |
| Mago | +25 de mana | Poder, Reserva (mana máxima), Fluxo (recuperação de mana), Pressa (recarga e conjuração), Elementos (uma escola de magia por habilidade), Guardião (resistência a magia, vida, invocações) |
| Caçador | +10% de dano de flecha | Pontaria, Corda, Rastreador, Olho de Águia (dano crítico, dano pela vida do alvo), Faro (sorte e experiência), Faca de Caça |

As árvores são geradas pelo script `tools/gerar_habilidades.py`, onde ficam todos os nomes e valores. O resultado vai pro datapack em `puffish_skills/`.

## Tradução dos mods (PT-BR)

O pacote de recursos `pack/config/openloader/resources/terras_partidas_ptbr/` traz **11.488 textos traduzidos em 76 mods**. Com o português que os próprios mods já tinham, **100% dos textos** do pacote estão em português. Ele inclui itens, mobs, chefes, conquistas, dicas e as telas do JEI, FTB Quests, mapas do Xaero, Waystones e mochilas.
- **Ativação:** o Open Loader carrega o pacote sozinho, como obrigatório e no topo da lista. O jogador não precisa ativar nada, só jogar com o Minecraft em português.
- **Só o que faltava:** cada arquivo traz só os textos que o mod não tinha em português. O que o mod já trazia continua valendo.
- **Mowzie's Mobs:** o `pt_br.json` do próprio mod está com erro de sintaxe. Quando isso acontece, o Minecraft pula o português do mod inteiro, **inclusive o do nosso pacote** (o log mostra `Skipped language file: mowziesmobs:lang/pt_br.json`). Até a versão 0.23.5 o Frostmaw, o Cristal de Gelo e os outros itens do mod ficavam em inglês por isso. Agora o `pack.mcmeta` do nosso pacote de tradução tem um `filter` que esconde o arquivo quebrado do mod. O nosso arquivo leva as 230 traduções boas que existiam nele mais as que faltavam.
- **Ajustes por cima do mod:** `tools/traducao_ajustes.json` corrige nomes que vinham ruins no português do mod, como "Acendedor zeloso" virando "Isqueiro Zeal". Também deixa as chaves das masmorras iguais aos nomes usados nas missões.
- **Termos:** os nomes de itens do Minecraft seguem o português oficial do jogo. Os chefes com nome próprio ficam no original (Ignis, Frostmaw, Swampjaw...).
- **Telas técnicas:** também estão traduzidas, incluindo o editor de NPC, ModernFix, Entity Model/Texture Features, Fzzy Config e Structure Gel.
- **Como editar:** mude direto o `assets/<mod>/lang/pt_br.json` do pacote.
- **Placas das estruturas:** o texto de uma placa fica gravado dentro do arquivo da estrutura, então não passa pela tradução normal. O script `tools/traduzir_placas.py` copia as estruturas que têm placa em inglês para o datapack, com o texto em português. São 74 placas em 10 estruturas, a maioria nomes de quadros do Dungeons Arise. Placas com números de quebra-cabeça e nomes próprios ficam como estão.
- **Inventory Profiles Next:** os 192 textos que faltavam no português do mod (trocas com aldeões, configurações) estão em `tools/traducao_ajustes.json`.

## Chifre de Concha (Capitã Cornelia)

O chifre só chama a capitã dentro do "Labirinto de Gelo" e com água aberta perto (o oceano de lá é congelado). O Labirinto de Gelo é a tag de bioma `#aquamirae:ice_maze`, que inclui `minecraft:deep_frozen_ocean`. Como o Terralith substitui a geração do mundo normal, o bioma próprio `aquamirae:ice_maze` não aparece: na prática, o Labirinto é o **Oceano Congelado Profundo** (`/locate biome minecraft:deep_frozen_ocean`). Quando falha, aparece "Nada aconteceu" e o chifre não é gasto. O pacote leva `pack/config/obscuria/aquamirae-common.toml` com o raio de busca de água em **32 blocos** (o padrão do mod é 12), para não precisar estar colado num buraco no gelo.

**Capitã Cornelia sem cura:** pelo código do Aquamirae, quando a vida dela chega em 20 ou menos ela se cura sozinha (0,1 por tick), a não ser que esteja com Fraqueza, e na fúria ela flutua e se cura a cada golpe. A função `terras_partidas:chefes/tick` (na tag `minecraft:tick`) dá Fraqueza o tempo todo a ela e tira a levitação, então a vida só desce. Testado: com 15 de vida, ela ganha só 2 pontos uma vez (no instante em que entra na fúria) e para aí. O pacote também baixa a vida dela de 300 para **200** e a armadura de 16 para **10** (`captain_cornelia_attributes` em `pack/config/obscuria/aquamirae-common.toml`), porque ela chega no Ato 2. A missão do Chifre de Concha ainda dá 3 Poções de Fraqueza arremessáveis, que servem para outros monstros.

## Regeneração natural mais forte

A vida do Minecraft normal volta devagar e custa caro: cada coração regenerado gasta umas 2 barras de comida. A função `terras_partidas:lento/segundo` (chamada uma vez por segundo pelo relógio `lento/tick`) dá a todo jogador um modificador de **cura recebida +100%** (`attributeslib:healing_received`, UUID fixo). Assim, cada cura da fome vale o dobro: dois corações pelas mesmas 2 barras, e a vida sobe duas vezes mais rápido. Não é efeito, não aparece ícone. O modificador volta sozinho depois da morte. Ele também dobra a cura de poções e feitiços de cura.

## Chefes do começo mais justos para quem luta de perto

Os chefes dos Atos 1 e 2 foram pensados para quem ataca de longe. Para Guerreiro, Tanque e Assassino terem chance, o pacote baixa o dano deles:
- **Meet Your Fight** (`pack/config/meetyourfight-common.toml`): Swampjaw com mordida 0,7 e explosão 1,75 (padrão 2,5), Bellringer com dano 0,7, Dame Fortuna com dano 0,6 e vida 0,85.
- **Mowzie's Mobs** (`pack/config/mowziesmobs-common.toml`): ataque do Frostmaw e do Umvuthi em 0,75, do Cavaleiro Forjado e dos guerreiros Umvuthana em 0,8.
- **Capitã Cornelia:** ver acima (sem cura, 200 de vida e 10 de armadura).

## Bússolas para os destinos

- **Bússolas de Novo:** cada ato tem uma missão repetível que entrega de novo as bússolas daquele ato que funcionam no mundo em que o jogador está (`functions/bussola_capitulo/<ato>.mcfunction`). Serve para quando o inventário estava cheio, a busca falhou ou a bússola se perdeu, porque as recompensas normais não se repetem.

- **Chefe não depende de "chegar no lugar":** a missão de cada chefe depende da missão que dá a direção (mapa, bússola ou coordenadas), não da missão de entrar na estrutura. Antes, quem matava o chefe sem a missão de chegada ter contado perdia o abate (a missão do chefe ainda estava trancada). As missões de chegada e as de achar a chave das masmorras viraram opcionais.

Toda missão que manda o jogador para um lugar dá uma **bússola magnetizada** que aponta direto para ele, além das coordenadas no chat. Quem não sabe ler mapa só precisa seguir a agulha.
- **Como funciona:** a função `terras_partidas:bussola/<destino>` gera um mapa de exploração (o mesmo cálculo do `/locate`), lê as coordenadas do X dentro dele e cria uma bússola de magnetita apontando para lá. É a mesma bússola que aponta para um bloco de magnetita, só que sem o bloco.
- **Missões de mapa** (Câmara Forjada, Covil do Frostmaw, Bosque dos Umvuthana, Labirinto de Gelo e Casa do Guardião): o jogador fica com o mapa e ganha a bússola.
- **Missões de coordenadas** (Nether, céu, End, Lendários e Caçadas): a bússola substitui o antigo `/locate`.
- **Dimensão:** a bússola só aponta no mundo do destino. Por isso a recompensa das missões do Nether, por exemplo, precisa ser pega dentro do Nether.
- **Arquivos:** as funções ficam em `functions/bussola/`, os mapas temporários em `loot_tables/alvos/` e as tags de estrutura em `tags/worldgen/structure/alvo/`, todos gerados pelo `tools/gerar_missoes.py`.

## Livro de feitiços não cai na morte

O espaço do livro de feitiços (do Curios, criado pelo Iron's Spells) tem a regra `ALWAYS_KEEP` em `pack/config/openloader/data/terras_partidas/data/irons_spellbooks/curios/slots/spellbook.json`. Quem morre volta com o livro equipado e os feitiços dele. O resto dos itens vai para o corpo (mod Corpse), como sempre. Um livro guardado no inventário comum, fora desse espaço, cai normalmente.

## Jogar com amigos (aliança)

O pacote funciona em mundo aberto para a rede (LAN) ou com host. Cada jogador ganha o seu Mestre Vellan na primeira entrada.
- **Sem aliança:** cada um tem o próprio livro de missões, mas uma missão de chefe só conta para quem deu o último golpe.
- **Com aliança (time do FTB Teams):** o livro é um só, e as mortes de chefe contam para todos.
  - **Criar e convidar:** pela tela de time do FTB Teams (botão de time no canto do inventário) ou pelo chat, com `/ftbteams party create` e `/ftbteams party invite NomeDoAmigo`. O amigo aceita o convite no chat. A conversa "Jogar com amigos" do Mestre Vellan explica esse caminho.
  - **Por que o Mestre não cria a aliança sozinho:** o FTB Teams só aceita os comandos de time vindos do próprio jogador. Testado: rodados por um NPC ou pelo console, `party create` e `party invite` dão "argumento incorreto".
  - **Progresso:** o FTB Quests copia para a aliança o progresso de **quem criou**. Quem entra passa a usar o da aliança.
- **Por jogador mesmo na aliança:**
  - **Classe:** o botão "Escolher" do Mestre dá a conquista invisível `terras_partidas:classe/<classe>` só para quem clicou. A função dela entrega as tags, libera a árvore, dá o kit e completa as missões. A missão da classe no livro completa quando alguém do time vira aquela classe, e as cinco ficam abertas para cada um escolher a sua.
  - **Ovo de dragão:** a recompensa de cada ovo roda `terras_partidas:ovo/<ovo>`, que entrega um ovo só por jogador (tag `tp_ovo_recebido`).
  - **Árvores de habilidade, falas do Mestre e do Gabriel e o final:** já eram de cada jogador.

## Gabriel, o Guardião dos Dragões

Homenagem a um amigo do autor do pacote. É um NPC do Easy NPC com a aparência pronta de cavaleiro (`KNIGHT_02`), nome em azul, espada e escudo. Sério e corajoso, ele guarda os últimos ovos de dragão da Ordem.
- **Quando aparece:** na missão "O Guardião dos Dragões", no fim do Ato 2. A recompensa automática roda `terras_partidas:gabriel/aparecer`, que usa o mesmo jeito do Mestre Vellan para não nascer enterrado.
- **Conversa:**
  - **Primeira fala:** ele se apresenta e pergunta se o jogador está pronto.
  - **"Estou pronto":** dá a conquista que completa "Fale com o Gabriel", marca a tag `terras_partidas_gabriel` e abre a explicação de como escolher o ovo.
  - **Depois do Primeiro Voo:** a recompensa da missão marca `terras_partidas_voou` e ele passa a dizer que está orgulhoso.
  - **Botões sempre disponíveis:** "Como cuidar de um dragão" e "Quem é você?".
- **Chamar de novo:** a missão repetível "Chamar o Gabriel" (função `terras_partidas:rechamar_gabriel`).
- **Arquivos:** o preset `easy_npc/preset/humanoid/gabriel.npc.snbt` é gerado pelo script de missões. A conquista fica em `advancements/falou_gabriel.json`.

## Mestre Vellan no mundo

O Mestre Vellan é um NPC do Easy NPC que **aparece 3 blocos na frente do jogador** (ou 2, ou no lugar do próprio jogador, se tiver bloco no caminho; ver `functions/vellan/aparecer.mcfunction`) uns 3 segundos depois de ele entrar no mundo pela primeira vez, com o título "SealCraft" na tela. Uma conquista invisível (`terras_partidas:primeira_entrada`) dispara as funções em `functions/boas_vindas/`.
- **Escolha de classe:** a primeira conversa é a tela de escolha de classe. Cada classe tem uma página de prós e contras e um botão "Escolher" que:
  - marca como completas as missões "O Chamado", "Escolha seu Caminho" e a da classe;
  - libera a árvore de habilidades;
  - entrega o kit: ao completar a missão da classe, a recompensa automática dela roda a função do kit. O botão não chama a função direto porque o Easy NPC bloqueia `function` em comandos de NPC.
- **Pelo livro também funciona:** escolher a classe pelo livro de missões marca a mesma tag (`terras_partidas_classe`), então o Mestre pula a escolha.
- **Conversa:** clique direito nele. A fala muda conforme o ato do jogador, porque cada relatório de ato marca o jogador com a tag `terras_partidas_atoN` (e `terras_partidas_fim` no final).
- **Botões:** abrir o livro de missões, a história do Selo, dicas de combate e despedida.
- **Chamar de novo:** a missão repetível "Chamar o Mestre", no Ato 1, traz ele até o jogador. Se ele estiver perto, só muda de lugar.
- **Arquivos:**
  - **Preset:** `pack/config/openloader/data/terras_partidas/data/terras_partidas/easy_npc/preset/humanoid/mestre_vellan.npc.snbt`, gerado pelo script de missões.
  - **Funções:** `terras_partidas:chamar_vellan` e `terras_partidas:rechamar_vellan`, no mesmo datapack.
- **Por que a invocação passa por uma entidade auxiliar:** se o jogador invocar o preset direto, o Easy NPC trata como importação de um jogador comum e corta o diálogo com comandos e o "olhar pro jogador".
- **Configuração:** `pack/config/easy_npc/security.cfg` libera só o comando `ftbquests` para o botão do livro.

## Tela inicial e teclas

- **Tela inicial:** o pacote de recursos `pack/config/openloader/resources/sealcraft_visual/` troca o logo do Aquamirae (embaixo do "MINECRAFT") pelo logo **SEALCRAFT** e as frases amarelas por 36 frases em português. O logo e o ícone quadrado (`arte/`) são gerados por `tools/gerar_arte.py`.
- **Tutorial do Minecraft desligado:** `tutorialStep:none` no `pack/config/defaultoptions/options.txt`, para não aparecerem as dicas "Destrua a árvore" e parecidas no canto da tela.
- **Teclas padrão:** o mod Default Options aplica `pack/config/defaultoptions/keybindings.txt` só na primeira vez que o jogo abre, sem mexer no que o jogador mudar depois.
  - **R:** modo de combate (Epic Fight).
  - **K:** árvores de habilidades.
  - **J:** tela de habilidades do Epic Fight.
  - **Magia:** **V** lança o feitiço escolhido, **Z** abre a roda de feitiços e **Ctrl + rolar o mouse** troca de feitiço. Antes, a roda ficava no R e o modificador no Alt, junto com o modo de combate e a esquiva.

## Chefe final: Helvar, o Cavaleiro do Submundo (Bosses'Rise)

O Arauto (do Cataclysm) era o **carcereiro**: o núcleo dele mantinha trancada a arena onde os sete guardiões prenderam **Helvar**, um cavaleiro que vendeu a alma ao submundo. Com o núcleo arrancado, o jogador precisa entrar antes que ele saia.

- **Missões, no fim do Ato 5:**
  1. A Porta do Submundo: dá as coordenadas da arena.
  2. A Arena do Submundo: a estrutura `block_factorys_bosses:underworld_arena`, no Nether, enterrada perto de Y 31. A recompensa é a **chave da porta**, que a Ordem guardou.
  3. Derrotar Helvar.
  4. O Selo Restaurado: o jogador volta ao Mestre Vellan e aperta "Restaurar o Selo" na conversa.
- **Por que a chave vem da missão:** no mod, a chave só cai com 3% de chance dos esqueletos da arena e 5% nos baús raros. O "gerador de desafio" que daria a chave só existe na versão 1.21 do mod. Sem a missão, o jogador ficaria uns 30 abates na sorte antes do chefe final. A missão repetível "Outra Chave da Arena" troca 8 lingotes de ouro e 16 areias das almas por outra chave.
- **Vida do Helvar:** o mod usa 280 por padrão, menos que o Arauto (390). O arquivo `pack/defaultconfigs/block_factorys_bosses-server.toml` sobe para **450 de vida e 12 de armadura**. O Forge copia esse arquivo para cada mundo novo.
- **O chefe:** uns 8 blocos de altura (colisão de 3 x 5,3). Ele se apresenta, faz combos de espada, abre fendas que disparam fogo e **finge que morre e volta** com fogos-fátuos.
- **O final:** não tem luta nem cerimônia extra. Derrotar o Helvar marca o jogador com a tag `terras_partidas_helvar`, e o Mestre Vellan passa a oferecer o botão "Restaurar o Selo". O botão:
  - dá a conquista invisível `terras_partidas:selo_restaurado`, que completa a missão final;
  - toca o som do sinalizador e mostra o título "O Selo foi restaurado";
  - abre a fala em que o Mestre revela que é o sétimo guardião.
  Assim o jogador coloca o último pedaço com a própria mão, em vez de o Selo se refazer sozinho.
- **Imagens:** `arte/chefes_bossesrise/` tem o Helvar, o Ashlord e o Kraken desenhados com o modelo e a textura originais do mod.

## Caçadas (capítulo opcional)

São 9 chefes fora da história, liberados depois do Ato 2 e em ordem de dificuldade. Cada um tem uma missão que mostra as coordenadas no chat (ou dá o item que invoca o chefe) e outra de derrotar, que dá XP, 4 diamantes, 1 fragmento de netherita e +1 ponto de habilidade.

| Chefe (vida) | Mod | Onde | Distância no teste | Recomendado | Deixa |
|---|---|---|---|---|---|
| Sirok, a Minhoca de Areia (200) | Bosses'Rise | desertos | ~2.500 | Ato 2 | Manopla de Sirok |
| Tongbi, o Escultor (140) | Mowzie's | monastério nas montanhas | ~3.200 | Ato 2 | Cajado do Escultor e roupas do Geomante |
| O Lich da Noite (300) | Bosses of Mass Destruction | Torre do Lich, biomas frios | ~1.800 | Ato 3 | Ânima Antiga |
| Skor, o Yeti (250) | Bosses'Rise | Planícies Nevadas | ~1.100 | Ato 3 | Manopla de Skor |
| Rosalyne, Lâmina do Crepúsculo (500) | Meet Your Fight | onde usar a Chave do Crepúsculo (a missão dá a chave) | - | Ato 4 | Flor Violeta |
| Ashlord, o Dragão Infernal (250 + 2ª forma) | Bosses'Rise | torre em planícies, selvas e pântanos | ~2.600 | Ato 4 | ossos de dragão |
| O Remanescente Antigo (450) | Cataclysm | Pirâmide Amaldiçoada (pincel na areia suspeita) | ~6.500 | Ato 5 | Tempestade de Areia na Garrafa |
| Maledictus (420) | Cataclysm | Prisão Congelada (redstone na Lápide Amaldiçoada) | ~2.200 | depois da história | lingote de Cursium |
| Nerakyss, o Kraken (500) | Bosses'Rise | navio no oceano profundo | ~2.500 | depois da história | dente do kraken |

- **Mestre Caçador:** quem derrotar os 9 ganha a Lâmina do Mestre Caçador (netherita com Afiação V, Saque III, Inquebrável III e Remendo), +3 pontos em cada árvore geral, 50 níveis de XP e o título `[Mestre Caçador]` no nome (função `terras_partidas:mestre_cacador`).
- **Torre do Lich:** o mod gera uma a cada 100 chunks (a mais próxima ficava a 3.800 blocos). O datapack muda para 48 chunks.
- **Monastério do Escultor:** só nascia em picos entre as alturas 120 e 200, e as montanhas do Terralith passam disso (ficava a 9.900 blocos). `pack/config/mowziesmobs-common.toml` aceita qualquer montanha entre 90 e 256 (256 é o máximo que o mod aceita).
- **Pirâmide Amaldiçoada:** continua longe (~6.500 blocos) mesmo com os desertos do Terralith na lista, porque a posição é decidida por uma regra interna do Cataclysm. A missão avisa para ir de dragão.
- **Desertos do Terralith:** a minhoca só nascia no deserto comum, que o Terralith deixa raro (a mais próxima ficava a 13.000 blocos). O datapack acrescenta os desertos do Terralith em `block_factorys_bosses/tags/worldgen/biome/sandworm_nest.json`.
- **Rolamento do mod:** o Bosses'Rise tem uma esquiva própria (tecla Z, a mesma da roda de feitiços, e um contador de "cargas" com duas setas verdes ao lado da barra de itens). O Epic Fight já tem esquiva (Alt), então o rolamento fica desligado (`defaultconfigs/block_factorys_bosses-server.toml`), a tecla fica sem uso e o contador fica escondido (`config/block_factorys_bosses-client.toml`).
- **Tradução:** os 308 textos do mod estão em `tools/traducao_ajustes.json` e no pacote PT-BR.

## Equilíbrio dos monstros

O script `tools/gerar_equilibrio.py` deixa o começo do jogo mais justo:
- **Monstros dos mods:** o Born in Chaos e o The Undead Revamped colocavam ~850 de peso de nascimento em **todos** os biomas, inclusive Nether e End, contra ~515 dos monstros normais. Só ~37% dos monstros eram os normais. O script sobrescreve os arquivos de nascimento dos dois mods no datapack: peso x 0,35 (de 851 para 298) e só no mundo normal.
- **Bomber (Undead Revamped):** a explosão dava 1000 de dano (morte na hora). Agora dá 24.
- **Mutantes:** de 5% para 1,5% do nascimento do monstro normal.
- **Apotheosis:** monstros com equipamento de elite de 7,5% para 4%, e chefes aleatórios mais raros (chance de 1,8% para 0,8% e no mínimo 10 minutos entre um e outro).
- **Missão "Como Ficar Mais Forte" (Ato 1):** explica o modo de combate, a esquiva, a defesa, as árvores de habilidades e o que evitar. Dá 1 ponto nas árvores de Combate e Vida e um escudo.

## Layout do livro de missões

As posições das missões são calculadas pelo gerador (`organizar()` em `tools/gerar_missoes.py`), sempre no mesmo padrão, como texto num livro:
- **Sentido:** o começo de cada ato fica em cima à esquerda, maior e com o subtítulo "Comece aqui", e a história segue para a direita. As missões de cada frente ficam numa linha própria.
- **Ato longo** (mais de 10 etapas, hoje só o Ato 5): quebra para a linha de baixo, mas só num ponto de passagem, uma etapa com uma única missão por onde toda a história passa. Assim nenhuma ligação atravessa a tela.
- **Caçadas:** posições próprias, numa grade de 3 por 3 com cada mapa ao lado da sua fera e o Mestre Caçador no fim. As linhas do início e das feras até o Mestre ficam escondidas.

## Visual e inventário

- **Sem shaders:** o Oculus e o Complementary Reimagined saíram na versão 0.21.0. O shader derrubava o jogo em placas de vídeo integradas (Intel Iris Xe) e ainda deixava o Embeddium instável.
- **Organizar o inventário:** o **Inventory Profiles Next** (com a biblioteca libIPN) põe botões de organizar ao lado do inventário e dos baús. Com o inventário aberto, a tecla **R** também organiza. Os dois mods são só do lado do jogador.
- **Aviso de "recursos experimentais":** o Minecraft mostra esse aviso em todo mundo com geração de terreno de mods (Terralith, dimensões, estruturas). Não é erro. O mod Experimental Settings Disabler esconde o aviso.
- **Fresh Animations:** pacote de recursos que anima os monstros e animais normais (piscar, respirar, andar de verdade). Fica ativo por padrão (`pack/config/defaultoptions/options.txt`) e pode ser tirado em **Opções > Pacotes de recursos**.
- **O Fresh Animations é só do lado do jogador.** O servidor não baixa.

## A história

> Há trezentos anos, sete guardiões criaram o **Selo**, um cristal que prendia um mal antigo. O Selo se partiu, os fragmentos caíram pelo mundo e corromperam criaturas poderosas. O **Mestre Vellan**, da Ordem dos Caçadores, recruta o jogador para recuperar os 19 fragmentos.

A história vai se revelando ato por ato:
- **Atos 1 a 3:** o jogador recupera fragmentos no mundo normal e no Nether, até despertar o Wither.
- **Ato 4:** descobre que os guardiões originais nunca morreram, mas enlouqueceram nos mundos acima das nuvens.
- **Ato 5:** descobre que o mal antigo era uma máquina de guerra, o Arauto, cujo núcleo virou o último fragmento. Derrotar o Arauto completa o Selo.

| Ato | Missões | Fragmentos | Chefes |
|---|---|---|---|
| 1. O Chamado | 23 | 3 | Swampjaw, Bellringer, Cavaleiro Forjado |
| 2. Terras Selvagens | 26 | 4 | Frostmaw, Umvuthi, Capitã Cornelia, Dame Fortuna |
| 3. Abismo e Fogo | 18 | 4 | Monstruosidade de Netherita, Ignis, Manopla do Nether, Wither |
| 4. Além do Céu | 21 | 4 | Summoner, Starlit Crusher, Alchemist, Arachnarch |
| 5. O Fim do Selo | 20 | 4 | Dragão do Ender, Guardião do Ender, Obsidilith, O Arauto |

## Próximos passos

1. Jogar no PC de ponta a ponta e ajustar o que pesar, bugar ou ficar desequilibrado.
2. Auditoria de jogabilidade: conferir, mod por mod, se o que cada missão entrega é o que o mod pede.
3. Configurar dificuldade, drops e o bloqueio de progressão.

## Para quem mexe no pacote

**Mapa do repositório e passo a passo de trabalho:** `CLAUDE.md`. **Testar no Minecraft de verdade (servidor + jogo numa tela virtual):** `testes/LEIA-ME.md`.

O pacote é gerenciado com o [packwiz](https://packwiz.infra.link/), e cada mod é um arquivo `.pw.toml` em `pack/mods/`.

Adicionar um mod pelo link do CurseForge:

```bash
cd pack && packwiz curseforge add https://www.curseforge.com/minecraft/mc-mods/NOME-DO-MOD
```

Gerar o arquivo `.zip` para importar no app do CurseForge:

```bash
cd pack && packwiz curseforge export
```

**Missões:** são geradas pelo script `tools/gerar_missoes.py`, onde ficam todos os textos. Para mudar uma missão, edite o script e rode:

```bash
python3 tools/gerar_missoes.py
```

Não edite as missões pelo modo de edição dentro do jogo: o script sobrescreve essas mudanças na próxima vez que rodar.

**Ajustes de mundo:** ficam no datapack `pack/config/openloader/data/terras_partidas/`, carregado pelo mod Open Loader. Ele libera as estruturas do Mowzie's Mobs (chefes) nos biomas do Terralith, define os mapas do tesouro (`loot_tables/mapas/`) que as missões entregam e aproxima as estruturas de chefe do Cataclysm no Nether.

**Todos os mods vêm do CurseForge** (desde a 0.16.0): o zip exportado só tem referências, sem nenhum `.jar` dentro, que é o que o CurseForge exige para aprovar um modpack. Alguns mods não são achados pelo nome no `packwiz curseforge add`. Nesse caso, use o link da página, por exemplo `https://www.curseforge.com/minecraft/mc-mods/illage-and-spillage-finally-ported`.
