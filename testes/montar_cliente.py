#!/usr/bin/env python3
"""Monta o Minecraft 1.20.1 + Forge (cliente) numa pasta, sem launcher, e gera o comando para abrir o jogo.

Uso: python3 testes/montar_cliente.py <pasta_cliente> <versão_mc> <versão_forge>
Baixa: o JSON e o .jar da versão, as bibliotecas e as texturas (assets; os sons são pulados para
economizar ~400 MB). O Forge é instalado com o instalador oficial (--installClient).
No fim escreve <pasta>/cmd.txt: um argumento por linha, com --quickPlayMultiplayer localhost:25565,
ou seja, o jogo abre e já entra no servidor de teste com o jogador "Jogador".
"""
import concurrent.futures as cf
import json
import os
import shutil
import subprocess
import sys
import urllib.request
import uuid

P, MC, FORGE = sys.argv[1:4]
JOGO = os.path.join(P, "jogo")
VFORGE = f"{MC}-forge-{FORGE}"
UA = {"User-Agent": "sealcraft-teste/1.0"}  # o maven do Forge recusa pedidos sem User-Agent


def baixar(url, dst):
    if os.path.exists(dst):
        return 0
    os.makedirs(os.path.dirname(dst), exist_ok=True)
    tmp = dst + ".part"
    with open(tmp, "wb") as f:
        f.write(urllib.request.urlopen(urllib.request.Request(url, headers=UA), timeout=180).read())
    os.replace(tmp, dst)
    return 1


def regra_ok(lib):
    for r in lib.get("rules", []):
        osn = r.get("os", {}).get("name")
        if r["action"] == "allow" and osn and osn != "linux":
            return False
        if r["action"] == "disallow" and osn == "linux":
            return False
    return True


# 1) versão vanilla
man = json.loads(urllib.request.urlopen(urllib.request.Request(
    "https://piston-meta.mojang.com/mc/game/version_manifest_v2.json", headers=UA)).read())
url_v = next(v["url"] for v in man["versions"] if v["id"] == MC)
vdir = os.path.join(P, "versions", MC)
baixar(url_v, os.path.join(vdir, f"{MC}.json"))
v = json.load(open(os.path.join(vdir, f"{MC}.json")))
baixar(v["downloads"]["client"]["url"], os.path.join(vdir, f"{MC}.jar"))

# 2) Forge (o instalador precisa de um launcher_profiles.json na pasta)
perfis = os.path.join(P, "launcher_profiles.json")
if not os.path.exists(perfis):
    json.dump({"profiles": {}}, open(perfis, "w"))
fjson = os.path.join(P, "versions", VFORGE, f"{VFORGE}.json")
if not os.path.exists(fjson):
    inst = os.path.join(P, "forge-installer.jar")
    baixar(f"https://maven.minecraftforge.net/net/minecraftforge/forge/{MC}-{FORGE}/forge-{MC}-{FORGE}-installer.jar", inst)
    subprocess.run(["java", "-jar", inst, "--installClient", P], cwd=P, check=True,
                   stdout=open(os.path.join(P, "forge-install.log"), "w"), stderr=subprocess.STDOUT)
f = json.load(open(fjson))

# 3) bibliotecas e texturas
jobs = []
for lib in v["libraries"] + f["libraries"]:
    a = lib.get("downloads", {}).get("artifact")
    if regra_ok(lib) and a and a.get("url"):
        jobs.append((a["url"], os.path.join(P, "libraries", a["path"])))
with cf.ThreadPoolExecutor(8) as ex:
    print("bibliotecas:", sum(ex.map(lambda j: baixar(*j), jobs)), "novas de", len(jobs))
ai = v["assetIndex"]
idx = os.path.join(P, "assets", "indexes", ai["id"] + ".json")
baixar(ai["url"], idx)
jobs = []
for k, o in json.load(open(idx))["objects"].items():
    if "/sounds/" in k or k.startswith("minecraft/sounds") or "music" in k:
        continue
    h = o["hash"]
    jobs.append((f"https://resources.download.minecraft.net/{h[:2]}/{h}", os.path.join(P, "assets", "objects", h[:2], h)))
with cf.ThreadPoolExecutor(16) as ex:
    print("assets:", sum(ex.map(lambda j: baixar(*j), jobs)), "novos de", len(jobs))

# 4) comando para abrir o jogo
cp, vistos = [], set()
for lib in f["libraries"] + v["libraries"]:
    a = lib.get("downloads", {}).get("artifact")
    if not regra_ok(lib) or not a:
        continue
    chave = lib["name"].rsplit(":", 1)[0] if lib["name"].count(":") == 2 else lib["name"]
    if chave in vistos:
        continue
    vistos.add(chave)
    cp.append(os.path.join(P, "libraries", a["path"]))
# O launcher oficial copia o jar do Minecraft com o nome da versão do Forge. Tem que ser esse nome:
# o Forge ignora "${version_name}.jar" no classpath (com o nome 1.20.1.jar o jogo trava ao abrir).
jar_forge = os.path.join(P, "versions", VFORGE, f"{VFORGE}.jar")
if not os.path.exists(jar_forge):
    shutil.copy(os.path.join(vdir, f"{MC}.jar"), jar_forge)
cp.append(jar_forge)
var = {"natives_directory": os.path.join(P, "natives"), "launcher_name": "x", "launcher_version": "1",
       "classpath": ":".join(cp), "library_directory": os.path.join(P, "libraries"), "classpath_separator": ":",
       "version_name": VFORGE, "auth_player_name": "Jogador", "version_type": "release", "game_directory": JOGO,
       "assets_root": os.path.join(P, "assets"), "assets_index_name": ai["id"],
       "auth_uuid": str(uuid.uuid3(uuid.NAMESPACE_DNS, "OfflinePlayer:Jogador")).replace("-", ""),
       "auth_access_token": "0", "clientid": "0", "auth_xuid": "0", "user_type": "legacy", "user_properties": "{}"}


def sub(s):
    for k, val in var.items():
        s = s.replace("${" + k + "}", val)
    return s


def plano(lista):
    out = []
    for a in lista:
        if isinstance(a, str):
            out.append(sub(a))
        elif all(r["action"] == "allow" and not r.get("features") and r.get("os", {}).get("name") in (None, "linux")
                 for r in a.get("rules", [])):
            val = a["value"]
            out += [sub(x) for x in (val if isinstance(val, list) else [val])]
    return out


jvm = plano(v["arguments"]["jvm"]) + plano(f["arguments"]["jvm"])
jogo = plano(v["arguments"]["game"]) + plano(f["arguments"]["game"])
cmd = (["java", "-Xmx6G", "-Xms2G"] + jvm + [f["mainClass"]] + jogo
       + ["--width", "1600", "--height", "900", "--quickPlayMultiplayer", "localhost:25565"])
os.makedirs(JOGO, exist_ok=True)
open(os.path.join(P, "cmd.txt"), "w").write("\n".join(cmd))
print("comando do jogo:", os.path.join(P, "cmd.txt"))
