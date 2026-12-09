#!/bin/bash
# Monta TUDO para testar o SealCraft: servidor Forge + jogo (cliente) com os mods e configs do pack.
# Uso: bash testes/montar.sh          (primeira vez: ~10-15 min, baixa uns 2 GB)
#      bash testes/montar.sh          (de novo: só atualiza mods e configs, rápido)
# Depois: testes/servidor.sh iniciar  e  testes/cliente.sh iniciar   (ver testes/LEIA-ME.md)
set -e
source "$(dirname "$0")/comum.sh"
mkdir -p "$SERV" "$CLI" "$BASE/mods-todos"

echo "== mods (todos, para auditoria e nomes de itens)"
python3 "$REPO/testes/baixar_mods.py" "$BASE/mods-todos" todos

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
mkdir -p "$SERV/mods"
python3 "$REPO/testes/baixar_mods.py" "$SERV/mods" server

echo "== jogo (cliente)"
python3 "$REPO/testes/montar_cliente.py" "$CLI" "$MC" "$FORGE"
mkdir -p "$JOGO/mods"
python3 "$REPO/testes/baixar_mods.py" "$JOGO/mods" client
if [ ! -f "$JOGO/options.txt" ]; then
  cp "$REPO/pack/config/defaultoptions/options.txt" "$JOGO/options.txt" 2>/dev/null || true
  # sem pausar quando a janela perde o foco, sem tela de acessibilidade, em português
  { echo "pauseOnLostFocus:false"; echo "onboardAccessibility:false"; echo "lang:pt_br"; echo "renderDistance:6"; } >> "$JOGO/options.txt"
fi

bash "$REPO/testes/servidor.sh" atualizar
echo
echo "Pronto. Pasta do teste: $BASE"
echo "Próximo passo: bash testes/servidor.sh iniciar   e depois   bash testes/cliente.sh iniciar"
