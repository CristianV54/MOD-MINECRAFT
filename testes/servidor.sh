#!/bin/bash
# Servidor de teste do SealCraft. Os comandos vão para o console por um "fifo" (um cano de texto).
#   bash testes/servidor.sh atualizar        copia configs, missões e datapack do repositório (servidor parado ou não)
#   bash testes/servidor.sh iniciar          liga e espera ficar pronto (~1-3 min)
#   bash testes/servidor.sh cmd "comando" [segundos]   roda um comando no console e mostra a resposta
#   bash testes/servidor.sh log [linhas]     últimas linhas do log
#   bash testes/servidor.sh parar            desliga
#   bash testes/servidor.sh mundo-novo       apaga o mundo (com o servidor parado)
# Dica: o datapack recarrega sem reiniciar com:  servidor.sh atualizar && servidor.sh cmd reload
#       (missões novas do FTB Quests precisam reiniciar o servidor)
source "$(dirname "$0")/comum.sh"
LOG="$SERV/teste.log"
FIFO="$SERV/fifo"

copiar_config() {  # $1 = pasta de destino (servidor ou jogo)
  mkdir -p "$1/config" "$1/defaultconfigs"
  rm -rf "$1/config/ftbquests/quests" "$1/config/openloader"
  cp -r "$REPO/pack/config/." "$1/config/"
  cp -r "$REPO/pack/defaultconfigs/." "$1/defaultconfigs/" 2>/dev/null || true
}

rodando() { pgrep -f "unix_args.txt nogui" >/dev/null; }

case "$1" in
  atualizar)
    copiar_config "$SERV"
    [ -d "$JOGO" ] && copiar_config "$JOGO"
    echo "configs, missões e datapack copiados para o servidor e o jogo"
    ;;
  iniciar)
    if rodando; then echo "o servidor já está ligado"; exit 0; fi
    cd "$SERV" || exit 1
    rm -f "$FIFO" "$LOG"; mkfifo "$FIFO"
    nohup sleep infinity > "$FIFO" 2>/dev/null &          # mantém o cano aberto
    nohup bash -c "./run.sh nogui < '$FIFO' > '$LOG' 2>&1" >/dev/null 2>&1 &
    for _ in $(seq 1 120); do
      grep -qE 'Done \(' "$LOG" 2>/dev/null && break
      grep -qE 'Crash report|Failed to start' "$LOG" 2>/dev/null && { echo "o servidor travou:"; tail -30 "$LOG"; exit 1; }
      sleep 5
    done
    grep -E 'Done \(|Loaded .* quests' "$LOG"
    echo "op Jogador" > "$FIFO"
    ;;
  cmd)
    rodando || { echo "o servidor está desligado"; exit 1; }
    antes=$(wc -l < "$LOG")
    echo "$2" > "$FIFO"; sleep "${3:-2}"
    tail -n +"$((antes + 1))" "$LOG" | grep -v "Can't keep up"
    ;;
  log) tail -n "${2:-40}" "$LOG" ;;
  parar)
    rodando && echo "stop" > "$FIFO"
    for _ in $(seq 1 30); do rodando || break; sleep 2; done
    pkill -f "sleep infinity" 2>/dev/null; echo "servidor desligado"
    ;;
  mundo-novo)
    rodando && { echo "desligue o servidor antes"; exit 1; }
    rm -rf "$SERV/world" && echo "mundo apagado: o próximo 'iniciar' cria um novo"
    ;;
  *) sed -n '2,10p' "$0" ;;
esac
