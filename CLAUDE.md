# SealCraft: guia do repositório (para o Claude e para quem mexe no pacote)

Modpack brasileiro de RPG estilo souls para **Minecraft 1.20.1 + Forge 47.4.29**, com história em 5 atos
contada em português no livro de missões (FTB Quests). Publicado como zip do CurseForge em `download/`.

**Quem é o usuário:** o dono do pack, que joga e testa no PC, às vezes com um amigo (modo aliança), e
manda prints e logs. Fala português do Brasil, de forma informal. Responda em português, simples e
direto, sem jargão. Ele quer que a gente pense como jogador: não basta o comando funcionar, o que a
missão entrega tem que ser o que o mod pede para jogar.

## O que é NOSSO e o que é de terceiros

| Pasta | O que é | Nosso? |
|---|---|---|
| `pack/mods/*.pw.toml` | referência de cada mod (link e hash do CurseForge). Nenhum `.jar` no repositório | não, são mods de terceiros |
| `pack/resourcepacks/` | Fresh Animations (referência) | não |
| `pack/config/*.toml`, `pack/config/<mod>/` | ajustes de configuração de mods de terceiros (vida de chefe, dano etc.) | ajuste nosso em coisa de terceiros |
| `pack/config/ftbquests/quests/` | **as missões**. Geradas por `tools/gerar_missoes.py`, nunca edite à mão | sim (gerado) |
| `pack/config/openloader/data/terras_partidas/` | **nosso datapack**: funções, conquistas, mapas, árvores de habilidade, NPCs | sim |
| `pack/config/openloader/data/terras_partidas/data/<outro_mod>/` | sobrescritas de dados de outros mods (estruturas, raças de dragão, slot do livro de feitiços) | ajuste nosso em coisa de terceiros |
| `pack/config/openloader/resources/terras_partidas_ptbr/` | tradução PT-BR dos mods (gerada por `tools/montar_traducao.py`) | sim |
| `pack/config/openloader/resources/sealcraft_visual/` | visual do pack (tela inicial etc.) | sim |
| `pack/config/defaultoptions/` | opções e teclas padrão do jogador | sim |
| `tools/` | geradores em Python (missões, história, habilidades, tradução, placas, arte) | sim |
| `testes/` | kit genérico para rodar servidor + jogo de verdade (serve para qualquer projeto Forge) + auditoria das missões | sim |
| `arte/` | logo, ícone, skins, capas, prints | sim |
| `docs/` | `HISTORIA.md` (gerado), `AUDITORIA.md`, `PUBLICACAO.md` (textos do CurseForge/Modrinth) | sim |
| `download/` | o zip atual + `LEIA-ME.md` (instalação para o jogador) | sim |
| `README.md` | descrição completa do pack e de cada sistema | sim |

O identificador interno é `terras_partidas` (nome antigo). Não renomeie: quebraria mundos salvos.

**Este repositório é só do SealCraft.** Outro projeto (outro modpack ou um mod próprio em Java) vive em
outro repositório e outro chat. O kit `testes/` é genérico: basta copiar a pasta para o outro repositório
(ver `testes/LEIA-ME.md`, seção "Usar em outro projeto").

## Fluxo de trabalho de uma mudança

1. Edite a fonte certa: textos/missões/NPCs/funções geradas em `tools/gerar_missoes.py`;
   funções escritas à mão direto no datapack; configs de mod em `pack/config/`.
2. Gere de novo e audite:
   ```bash
   python3 -B tools/gerar_missoes.py
   python3 -B tools/gerar_historia.py
   python3 testes/auditar.py        # tem que terminar com PROBLEMAS: 0
   ```
3. Teste no jogo quando a mudança mexe em comportamento (ver `testes/LEIA-ME.md`).
4. Versão nova: troque o número em `pack/pack.toml` e `download/LEIA-ME.md` (ex.: `sed -i 's/0\.24\.6/0.24.7/g' ...`), depois
   ```bash
   cd pack && ~/go/bin/packwiz refresh && ~/go/bin/packwiz curseforge export -o ../download/SealCraft-X.Y.Z.zip
   git rm download/SealCraft-<versão_antiga>.zip
   ```
   (sem packwiz: `go install github.com/packwiz/packwiz@latest`).
5. Commit e push na branch de trabalho. Mande o zip para o usuário e explique em português o que mudou
   e o que acontece num **mundo já existente** (missões já feitas, NPCs antigos etc.).

**Adicionar um mod:** `cd pack && ~/go/bin/packwiz curseforge add <link da página do CurseForge>`.
Confira o `side` (server/client/both) no `.pw.toml` gerado. Todos os mods têm que vir do CurseForge.

## Regras do gerador de missões (`tools/gerar_missoes.py`)

- IDs vêm de `qid("<capítulo>/quest/<chave>")`: **não troque a chave de uma missão existente**, senão o
  progresso de quem já joga se perde. Tarefas e recompensas têm ID pela posição dentro da missão.
- Missões de chefe usam `progression_mode: "flexible"`: o abate conta mesmo antes de liberar a missão.
- Recompensa de comando: `c.r_comando("/... {p} ...")`, `{p}` vira o jogador; `auto: "enabled"`.
- Missão que completa sozinha por algo do jogo: conquista invisível no datapack + `c.t_conquista(...)`
  (ex.: `advancements/primeiro_voo.json`).
- Todo chefe com tarefa de abate precisa estar no dicionário `DICAS` (o gerador confere).
- Bússolas: `escrever_bussola(...)` gera `functions/bussola/<chave>`; cada capítulo tem a missão
  repetível "Bússolas de Novo".

## Armadilhas já descobertas (não perca tempo de novo)

- **Easy NPC bloqueia `/function` nos botões.** Use `/advancement grant @initiator only terras_partidas:<x>`,
  e a recompensa da conquista roda a função. Não desligue a proteção `blockUnsafeNpcCommands`.
- **FTB Teams:** `party create/invite` só funciona digitado por um jogador de verdade (não do NPC nem do console).
- **Mowzie's Mobs** vem com `pt_br.json` quebrado, que faz o jogo ignorar o português do mod inteiro.
  O `pack.mcmeta` da tradução tem um `filter` que esconde esse arquivo.
- **Labirinto de Gelo (Aquamirae)** não gera com o Terralith pela estrutura; use a tag `#aquamirae:ice_maze`.
- **Cornelia** se cura com menos de 20 de vida e voando: `chefes/tick` dá Fraqueza e tira a levitação.
- **Dragon Mounts:** o filhote NÃO nasce domado e precisa de **peixe** (doma, faz crescer, cruza). Carne só
  cura quando ele está ferido. Nosso datapack: `dragao/segundo` dá dono ao filhote e `growth_time` 12000
  (10 min) nas raças.
- **Epic Fight:** no modo de combate (tecla R) o clique direito em NPC/bicho falha. Avise o jogador.
- O usuário **não quer dicas no chat**; conversas são pelo NPC (Mestre Vellan, Gabriel).

## Auditoria de jogabilidade (o que o usuário espera de uma "auditoria completa")

Além do `testes/auditar.py` (IDs, itens, estruturas, dependências), conferir como jogador:
- o que cada missão entrega é o que o mod realmente pede para usar (ex.: dragão pede peixe, não carne);
- cada chefe: como invocar/achar, se o jogador recebe o item ou bússola, se a dica bate com o mod;
- mecânicas que o mod esconde (domar, crescer, recarregar, consertar, durabilidade, mana);
- textos dizem a verdade sobre o que acontece no jogo, e o que muda num mundo antigo.
Leia o código/dados do mod (`.jar` em `/tmp/mc-teste/mods-todos`, `javap -c -p` para classes) em vez de supor.

## Testar no Minecraft de verdade

Tudo em `testes/LEIA-ME.md`. Resumo:
```bash
bash testes/montar.sh                 # 1ª vez ~15 min (servidor + jogo + mods em /tmp/mc-teste)
bash testes/servidor.sh iniciar
bash testes/servidor.sh cmd "give Jogador minecraft:cod 16"
bash testes/cliente.sh iniciar        # jogo numa tela virtual, entra como "Jogador"
bash testes/cliente.sh print /caminho/print.png
```
