#!/usr/bin/env python3
"""Baixa os .jar dos mods listados em pack/mods/*.pw.toml (o mesmo que o CurseForge baixa).

Uso: python3 testes/baixar_mods.py <pasta_do_pack> <pasta_destino> <lado: server | client | todos>
  server  -> mods com side "server" ou "both"  (para o servidor de teste)
  client  -> mods com side "client" ou "both"  (para o jogo de teste)
  todos   -> todos (para ler nomes, IDs e o código dos mods)
Arquivos que já existem com o hash certo não são baixados de novo. Jars que não estão mais
no pack são apagados da pasta, para ela ficar igual ao pack (menos os "zz-extra-*.jar", que são
os jars do seu próprio mod copiados pelo servidor.sh atualizar).
"""
import glob
import hashlib
import os
import sys
import tomllib
import urllib.parse
import urllib.request
from concurrent.futures import ThreadPoolExecutor

UA = {"User-Agent": "mc-teste/1.0"}


def url_de(d):
    dl = d["download"]
    if "url" in dl:
        return dl["url"]
    fid = d["update"]["curseforge"]["file-id"]
    return f"https://edge.forgecdn.net/files/{fid // 1000}/{fid % 1000:03d}/{urllib.parse.quote(d['filename'])}"


def baixar(item):
    d, destino = item
    dl = d["download"]
    saida = os.path.join(destino, d["filename"])
    if os.path.exists(saida) and hashlib.new(dl["hash-format"], open(saida, "rb").read()).hexdigest() == dl["hash"]:
        return "ja"
    try:
        dados = urllib.request.urlopen(urllib.request.Request(url_de(d), headers=UA), timeout=180).read()
    except Exception as e:  # noqa: BLE001
        return f"FALHOU {d['filename']}: {e}"
    if hashlib.new(dl["hash-format"], dados).hexdigest() != dl["hash"]:
        return f"HASH ERRADO {d['filename']}"
    open(saida, "wb").write(dados)
    return "ok"


def main(pack, destino, lado):
    os.makedirs(destino, exist_ok=True)
    itens = []
    for f in sorted(glob.glob(os.path.join(pack, "mods", "*.pw.toml"))):
        d = tomllib.load(open(f, "rb"))
        s = d.get("side", "both")
        if lado == "todos" or s in ("both", lado):
            itens.append((d, destino))
    validos = {d["filename"] for d, _ in itens}
    for velho in glob.glob(os.path.join(destino, "*.jar")):
        if os.path.basename(velho) not in validos and not os.path.basename(velho).startswith("zz-extra-"):
            os.remove(velho)
    with ThreadPoolExecutor(8) as ex:
        res = list(ex.map(baixar, itens))
    for r in res:
        if r not in ("ok", "ja"):
            print(r)
    print(f"{lado}: {res.count('ok')} baixados, {res.count('ja')} já estavam, "
          f"{len(res) - res.count('ok') - res.count('ja')} com erro -> {destino}")


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2], sys.argv[3])
