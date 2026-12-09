# Kit de teste do Minecraft (Forge)

Roda o Minecraft de verdade numa máquina Linux sem tela (como as sessões do Claude na nuvem):
um **servidor Forge** e o **jogo (cliente)** numa tela virtual, que entra sozinho no servidor com o
jogador `Jogador`. Serve para testar mods, modpacks, funções e NPCs, rodar comandos e tirar prints.

Funciona para **qualquer projeto Forge**, não só o SealCraft:

| Projeto | Como o kit acha os mods e a versão |
|---|---|
| Modpack do packwiz | lê `pack/pack.toml` (versões) e `pack/mods/*.pw.toml` (baixa os mods); copia `pack/config/` |
| Mod próprio em Java | copia os `.jar` de `build/libs/` (saída do `./gradlew build`) para o servidor e o jogo |
| Nenhum dos dois | Minecraft 1.20.1 + Forge 47.4.29 puro (mude com `MC_VERSAO` e `FORGE_VERSAO`) |

Outras pastas: `export MC_PACK=/caminho/do/pack`, `export MC_JARS=/pasta/com/jars`.
Tudo é instalado em `/tmp/mc-teste` (uns 2 GB, fora do repositório); mude com `export MC_TESTE=/outra/pasta`.

## Usar em outro projeto (outro repositório)

Copie a pasta `testes/` inteira para o outro repositório (o `auditar.py` é só do SealCraft, pode apagar).
Nada mais é preciso: o `montar.sh` baixa e instala tudo sozinho. Cada sessão nova na nuvem começa
numa máquina limpa, então a primeira vez em cada sessão leva uns 10-15 minutos (sem ninguém precisar
pesquisar nada); depois disso é instantâneo.

## Precisa ter

Java 17+ (`java`), Python 3.11+, `curl`, `Xvfb`, `import` (ImageMagick) e o módulo Python `Xlib`
(`pip install python-xlib`). Nas sessões na nuvem do Claude tudo isso já vem instalado.

## Montar

```bash
bash testes/montar.sh
```

Instala o servidor Forge (`servidor/`) e o jogo (`cliente/`), baixa os mods do pack (também em
`mods-todos/`, para ler nomes, IDs e o código dos mods) e copia configs e jars do projeto.
Rodar de novo é rápido: só baixa o que mudou.

## Servidor

```bash
bash testes/servidor.sh iniciar                  # liga (1-3 min) e dá op ao Jogador
bash testes/servidor.sh cmd "say oi"             # comando no console + resposta
bash testes/servidor.sh cmd "give Jogador minecraft:diamond 5" 3   # 3 = segundos esperando a resposta
bash testes/servidor.sh log 50
bash testes/servidor.sh atualizar                # copia de novo configs e jars do projeto
bash testes/servidor.sh cmd reload               # recarrega datapacks sem reiniciar
bash testes/servidor.sh parar
bash testes/servidor.sh mundo-novo               # apaga o mundo (servidor parado)
```

Jar novo do seu mod, configs de mod e missões do FTB Quests precisam de `atualizar` + `parar` + `iniciar`
(e do cliente também, se o mod tem parte visual).
Muitos comandos precisam de um jogador online (`@p`, `@s`): ligue o cliente antes.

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
- Para testar um botão, item ou recompensa, rode **no console o mesmo comando** que ele roda e
  confira o efeito com `data get entity ...`, `tag ... list` etc.
- Cuidado com teste no ar: um bicho invocado ao lado do jogador voando cai e morre.
  Faça um chão antes: `execute at Jogador run fill ~-4 ~-1 ~-4 ~4 ~-1 ~4 minecraft:stone`.
- Acelerar coisas lentas: `gamerule randomTickSpeed 3000` (ovos chocando, plantas), `time set day`.
- Ler o código de um mod: o `.jar` está em `/tmp/mc-teste/mods-todos`; `javap -c -p` mostra as classes.
- O que só o jogador humano pega: a sensação do combate, a dificuldade e o que depende do clique
  (ex.: dar comida na mão de um bicho). Pergunte ao usuário.

## Só do SealCraft: auditoria das missões

```bash
python3 testes/auditar.py      # tem que terminar com "PROBLEMAS: 0"
```
