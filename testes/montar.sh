#!/bin/bash
# Monta TUDO para testar: servidor Forge + jogo (cliente), com os mods e configs do projeto.
# Uso: bash testes/montar.sh     (1ª vez numa máquina: ~10-15 min, baixa uns 2 GB; de novo: rápido)
# Depois: bash testes/servidor.sh iniciar   e   bash testes/cliente.sh iniciar   (ver testes/LEIA-ME.md)
set -e
source "$(dirname "$0")/comum.sh"
echo "Minecraft $MC + Forge $FORGE | pack: $([ -f "$PACK/pack.toml" ] && echo "$PACK" || echo nenhum) | pasta: $BASE"
mkdir -p "$SERV/mods" "$CLI" "$JOGO/mods" "$BASE/mods-todos"

TEM_PACK=0; [ -d "$PACK/mods" ] && TEM_PACK=1
[ $TEM_PACK = 1 ] && { echo "== mods (todos: para ler nomes, IDs e o código dos mods)"; python3 "$REPO/testes/baixar_mods.py" "$PACK" "$BASE/mods-todos" todos; }

echo "== servidor"
if [ ! -f "$SERV/run.sh" ]; then
  curl -sSfL -o "$SERV/forge-installer.jar" \
    "https://maven.minecraftforge.net/net/minecraftforge/forge/$MC-$FORGE/forge-$MC-$FORGE-installer.jar"
  (cd "$SERV" && java -jar forge-installer.jar --installServer > forge-install.log 2>&1)
  echo "eula=true" > "$SERV/eula.txt"
  echo "-Xmx5G" > "$SERV/user_jvm_args.txt"
  cat > "$SERV/server.properties" <<PROPS
online-mode=false
allow-flight=true
level-seed=12345
view-distance=6
simulation-distance=8
spawn-protection=0
difficulty=easy
max-tick-time=60000
enable-command-block=true
PROPS
fi
[ $TEM_PACK = 1 ] && python3 "$REPO/testes/baixar_mods.py" "$PACK" "$SERV/mods" server

echo "== jogo (cliente)"
python3 "$REPO/testes/montar_cliente.py" "$CLI" "$MC" "$FORGE"
[ $TEM_PACK = 1 ] && python3 "$REPO/testes/baixar_mods.py" "$PACK" "$JOGO/mods" client
if [ ! -f "$JOGO/options.txt" ]; then
  cp "$PACK/config/defaultoptions/options.txt" "$JOGO/options.txt" 2>/dev/null || true
  # sem pausar quando a janela perde o foco, sem tela de acessibilidade, em português
  { echo "pauseOnLostFocus:false"; echo "onboardAccessibility:false"; echo "lang:pt_br"; echo "renderDistance:6"; } >> "$JOGO/options.txt"
fi

bash "$REPO/testes/servidor.sh" atualizar
echo
echo "Pronto. Próximo passo: bash testes/servidor.sh iniciar   e depois   bash testes/cliente.sh iniciar"
