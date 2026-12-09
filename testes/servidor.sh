#!/bin/bash
# Servidor de teste. Os comandos vão para o console por um "fifo" (um cano de texto).
#   bash testes/servidor.sh atualizar        copia configs do pack e os .jar do seu mod (build/libs) para o teste
#   bash testes/servidor.sh iniciar          liga e espera ficar pronto (~1-3 min)
#   bash testes/servidor.sh cmd "comando" [segundos]   roda um comando no console e mostra a resposta
#   bash testes/servidor.sh log [linhas]     últimas linhas do log
#   bash testes/servidor.sh parar            desliga
#   bash testes/servidor.sh mundo-novo       apaga o mundo (com o servidor parado)
# Dica: datapack recarrega sem reiniciar com:  servidor.sh atualizar && servidor.sh cmd reload
#       (mod em .jar novo, missões do FTB Quests e configs de mod precisam de parar + iniciar)
source "$(dirname "$0")/comum.sh"
LOG="$SERV/teste.log"
FIFO="$SERV/fifo"

copiar_config() {  # $1 = pasta de destino (servidor ou jogo)
  # configs do pack: cada pasta é trocada inteira (assim arquivos apagados no repositório somem no teste)
  if [ -d "$PACK/config" ]; then
    mkdir -p "$1/config"
    for item in "$PACK/config"/*; do rm -rf "$1/config/$(basename "$item")"; cp -r "$item" "$1/config/"; done
  fi
  [ -d "$PACK/defaultconfigs" ] && { mkdir -p "$1/defaultconfigs"; cp -r "$PACK/defaultconfigs/." "$1/defaultconfigs/"; }
  # jars do seu próprio mod (ex.: build/libs do Gradle), com o prefixo zz-extra-
  mkdir -p "$1/mods"; rm -f "$1/mods"/zz-extra-*.jar
  for j in "$JARS_EXTRAS"/*.jar; do
    [ -f "$j" ] || continue
    case "$j" in *-sources.jar|*-javadoc.jar|*-slim.jar|*-dev.jar) continue ;; esac
    cp "$j" "$1/mods/zz-extra-$(basename "$j")"; echo "mod extra: $(basename "$j")"
  done
}

rodando() { pgrep -f "unix_args.txt nogui" >/dev/null; }

case "$1" in
  atualizar)
    copiar_config "$SERV"
    [ -d "$JOGO" ] && copiar_config "$JOGO"
    echo "configs e mods extras copiados para o servidor e o jogo"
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
