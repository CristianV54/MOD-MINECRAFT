# Kit de teste do SealCraft

Roda o SealCraft de verdade numa máquina Linux sem tela (como as sessões do Claude na nuvem):
um **servidor Forge** com os mods do pack e o **jogo (cliente)** numa tela virtual, que entra
sozinho no servidor com o jogador `Jogador`. Serve para testar missões, funções, NPCs e tirar prints.

Tudo fica em `/tmp/sealcraft-teste` (uns 2 GB, fora do repositório). Para usar outra pasta:
`export SEALCRAFT_TESTE=/outra/pasta`.

## Precisa ter

Java 17+ (`java`), Python 3.11+, `curl`, `Xvfb`, `import` (ImageMagick) e o módulo Python `Xlib`
(`pip install python-xlib`). Nas sessões na nuvem do Claude tudo isso já vem instalado.

## Montar (uma vez por sessão)

```bash
bash testes/montar.sh
```

Baixa: os 119 mods (`mods-todos/`, usados pela auditoria e pelo `gerar_historia.py`), instala o
servidor Forge (`servidor/`) e o jogo (`cliente/`), e copia configs, missões e datapack do repositório.
Rodar de novo é rápido: só baixa o que mudou.

## Servidor

```bash
bash testes/servidor.sh iniciar                  # liga (1-3 min) e dá op ao Jogador
bash testes/servidor.sh cmd "say oi"             # comando no console + resposta
bash testes/servidor.sh cmd "execute as Jogador at @s run function terras_partidas:ovo/ovo_fogo" 3
bash testes/servidor.sh log 50
bash testes/servidor.sh atualizar                # copia de novo o que mudou no repositório
bash testes/servidor.sh cmd reload               # recarrega o datapack sem reiniciar
bash testes/servidor.sh parar
bash testes/servidor.sh mundo-novo               # apaga o mundo (servidor parado)
```

Missões novas ou alteradas do FTB Quests precisam de `parar` + `iniciar`.
Muitos comandos precisam de um jogador online (`@p`, `{p}`, `@initiator`): ligue o cliente antes.

## Jogo (cliente)

```bash
bash testes/cliente.sh iniciar                   # 3-6 min: sem placa de vídeo, o processador desenha a tela
                                                 # o Jogador entra protegido (Resistência V); tire com: effect clear Jogador
bash testes/cliente.sh print /tmp/print.png      # print da tela (abra a imagem com a ferramenta Read)
bash testes/cliente.sh mouse move 800 450 click
bash testes/cliente.sh mouse tecla e             # abre o inventário
bash testes/cliente.sh parar
```

## Limites (importante)

- Dá para clicar e apertar teclas, mas **não dá para jogar de verdade**: o clique direito em NPC
  e em bicho falha quase sempre, e lutar contra chefe não dá.
- Por isso, para testar um botão de NPC ou uma recompensa, rode **no console o mesmo comando** que
  o botão ou a missão roda (estão em `tools/gerar_missoes.py`) e confira o efeito com
  `data get entity ...`, `tag ... list` etc.
- Cuidado com teste no ar: o jogador "voa" no criativo, e um bicho invocado ao lado cai e morre.
  Faça um chão antes: `execute at Jogador run fill ~-4 ~-1 ~-4 ~4 ~-1 ~4 minecraft:stone`.
- Acelerar coisas lentas: `gamerule randomTickSpeed 3000` (ovos chocando, plantas), `time set day`.
- O que só o jogador humano pega: a sensação do combate, a dificuldade, e coisas que dependem do
  clique (ex.: dar comida na mão de um bicho). Pergunte ao usuário.

## Auditoria automática

```bash
python3 testes/auditar.py      # tem que terminar com "PROBLEMAS: 0"
```

Confere se itens, monstros, estruturas, biomas e conquistas citados nas missões existem nos mods,
e se o caminho entre as missões está inteiro. A auditoria de **jogabilidade** está no `CLAUDE.md`.
