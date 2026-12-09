#!/bin/bash
# O jogo (cliente) de teste, numa tela virtual (Xvfb), entrando sozinho no servidor como "Jogador".
#   bash testes/cliente.sh iniciar            abre o jogo e espera entrar no servidor (~3-6 min, é lento sem placa de vídeo)
#   bash testes/cliente.sh print arquivo.png  tira um print da tela
#   bash testes/cliente.sh mouse move 800 450 click     move e clica (veja testes/mouse.py)
#   bash testes/cliente.sh parar              fecha o jogo
# O servidor tem que estar ligado antes (testes/servidor.sh iniciar).
source "$(dirname "$0")/comum.sh"
case "$1" in
  iniciar)
    pgrep -f "Xvfb $TELA" >/dev/null || { nohup Xvfb "$TELA" -screen 0 1600x900x24 >/dev/null 2>&1 & sleep 2; }
    cd "$JOGO" || exit 1
    nohup bash -c "mapfile -t A < '$CLI/cmd.txt'; DISPLAY=$TELA LIBGL_ALWAYS_SOFTWARE=1 \"\${A[@]}\"" \
      > "$CLI/cliente.log" 2>&1 &
    for _ in $(seq 1 120); do
      if grep -q "Jogador joined" "$SERV/teste.log" 2>/dev/null; then
        # protegido para os testes (tire com: effect clear Jogador); renasce na hora se morrer
        for c in "gamerule doImmediateRespawn true" "effect give Jogador minecraft:resistance 1000000 4 true" \
                 "effect give Jogador minecraft:fire_resistance 1000000 0 true" "time set day"; do
          echo "$c" > "$SERV/fifo"; sleep 0.5
        done
        echo "Jogador entrou no servidor (protegido: Resistência V e Resistência ao Fogo)"; exit 0
      fi
      grep -qE 'Crash report|Exception in thread "main"' "$CLI/cliente.log" && { echo "o jogo travou:"; tail -30 "$CLI/cliente.log"; exit 1; }
      sleep 5
    done
    echo "o jogo não entrou em 10 min; veja $CLI/cliente.log"
    ;;
  print) DISPLAY=$TELA import -window root "${2:-print.png}" && echo "print salvo: ${2:-print.png}" ;;
  mouse) shift; DISPLAY=$TELA python3 "$REPO/testes/mouse.py" "$@" ;;
  parar) pkill -f "quickPlayMultiplayer" && echo "jogo fechado" ;;
  *) sed -n '2,7p' "$0" ;;
esac
