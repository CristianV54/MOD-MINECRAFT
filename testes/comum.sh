# Variáveis comuns do kit de teste. Os outros scripts fazem "source" deste arquivo.
# O kit serve para QUALQUER projeto de Minecraft Forge, não só o SealCraft:
#   - modpack do packwiz: pasta com pack.toml (padrão: <repo>/pack). Mods, configs e versões vêm de lá.
#   - mod próprio em Java: coloque o .jar em <repo>/build/libs (saída do Gradle) ou aponte MC_JARS.
#   - sem pack.toml: usa MC_VERSAO / FORGE_VERSAO (padrão 1.20.1 / 47.4.29).
# A pasta do teste fica FORA do repositório (uns 2 GB). Mude com: export MC_TESTE=/outra/pasta
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PACK="${MC_PACK:-$REPO/pack}"
JARS_EXTRAS="${MC_JARS:-$REPO/build/libs}"
BASE="${MC_TESTE:-/tmp/mc-teste}"
SERV="$BASE/servidor"
CLI="$BASE/cliente"          # arquivos do launcher (bibliotecas, assets, versões)
JOGO="$BASE/cliente/jogo"    # pasta do jogo (mods, config, saves)
TELA=":99"                   # tela virtual do Xvfb
if [ -f "$PACK/pack.toml" ]; then
  MC=$(python3 -c "import tomllib,sys;print(tomllib.load(open(sys.argv[1],'rb'))['versions']['minecraft'])" "$PACK/pack.toml")
  FORGE=$(python3 -c "import tomllib,sys;print(tomllib.load(open(sys.argv[1],'rb'))['versions']['forge'])" "$PACK/pack.toml")
else
  MC="${MC_VERSAO:-1.20.1}"
  FORGE="${FORGE_VERSAO:-47.4.29}"
fi
