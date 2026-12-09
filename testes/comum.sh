# Variáveis comuns do kit de teste. Os outros scripts fazem "source" deste arquivo.
# A pasta do teste fica FORA do repositório (são uns 2 GB). Mude com: export SEALCRAFT_TESTE=/outra/pasta
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BASE="${SEALCRAFT_TESTE:-/tmp/sealcraft-teste}"
SERV="$BASE/servidor"
CLI="$BASE/cliente"          # arquivos do launcher (bibliotecas, assets, versões)
JOGO="$BASE/cliente/jogo"    # pasta do jogo (mods, config, saves)
TELA=":99"                   # tela virtual do Xvfb
MC=1.20.1
FORGE=47.4.29
