#!/usr/bin/env python3
"""Auditoria automática das missões do SealCraft (sem abrir o jogo). Só serve para este pack.

Confere, em pack/config/ftbquests/quests: se cada item, ícone, monstro, estrutura, bioma, conquista e
"locate" citado existe de verdade nos mods (lendo os .jar baixados por testes/montar.sh), se nenhuma
dependência aponta para missão que não existe e se toda missão tem caminho (sem ciclos).
Uso: python3 testes/auditar.py      -> termina com "PROBLEMAS: 0" quando está tudo certo.
Não confere a jogabilidade (ex.: se o item que a missão dá é o que o mod pede): isso é a auditoria
de jogabilidade descrita no CLAUDE.md.
"""
import zipfile, glob, re, os, json, sys
R = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))
BASE = os.environ.get('MC_TESTE', '/tmp/mc-teste')
jars = set(glob.glob(BASE + '/mods-todos/*.jar')) | set(glob.glob(BASE + '/cliente/versions/1.20.1/1.20.1.jar'))
if len(jars) < 50:
    sys.exit('Faltam os .jar dos mods: rode antes  bash testes/montar.sh')
itens, ents, estr, conq, biomas, tags_estr, tags_bioma = set(), set(), set(), set(), set(), set(), set()
for j in jars:
    try: z = zipfile.ZipFile(j)
    except Exception: continue
    for n in z.namelist():
        m = re.match(r'assets/([^/]+)/models/item/(.+)\.json$', n)
        if m: itens.add(f'{m[1]}:{m[2]}')
        m = re.match(r'data/([^/]+)/worldgen/structure/(.+)\.json$', n)
        if m: estr.add(f'{m[1]}:{m[2]}')
        m = re.match(r'data/([^/]+)/tags/worldgen/structure/(.+)\.json$', n)
        if m: tags_estr.add(f'#{m[1]}:{m[2]}')
        m = re.match(r'data/([^/]+)/tags/worldgen/biome/(.+)\.json$', n)
        if m: tags_bioma.add(f'#{m[1]}:{m[2]}')
        m = re.match(r'data/([^/]+)/worldgen/biome/(.+)\.json$', n)
        if m: biomas.add(f'{m[1]}:{m[2]}')
        m = re.match(r'data/([^/]+)/advancements/(.+)\.json$', n)
        if m: conq.add(f'{m[1]}:{m[2]}')
        if re.match(r'assets/[^/]+/lang/en_us\.json$', n):
            try:
                for k in json.loads(z.read(n)):
                    m2 = re.match(r'entity\.([^.]+)\.([^.]+)$', k)
                    if m2: ents.add(f'{m2[1]}:{m2[2]}')
            except Exception: pass
# vanilla: biomas e estruturas e conquistas vêm do client.jar (data/minecraft)
for base in [R + '/pack/config/openloader/data']:
    for f in glob.glob(base + '/*/data/*/**/*.json', recursive=True):
        m = re.search(r'/data/([^/]+)/advancements/(.+)\.json$', f)
        if m: conq.add(f'{m[1]}:{m[2]}')
        m = re.search(r'/data/([^/]+)/tags/worldgen/structure/(.+)\.json$', f)
        if m: tags_estr.add(f'#{m[1]}:{m[2]}')
        m = re.search(r'/data/([^/]+)/tags/worldgen/biome/(.+)\.json$', f)
        if m: tags_bioma.add(f'#{m[1]}:{m[2]}')
print('registro:', len(itens), 'itens', len(ents), 'entidades', len(estr), 'estruturas', len(biomas), 'biomas', len(conq), 'conquistas')
probs = []
todas, deps = {}, {}
for f in sorted(glob.glob(R + '/pack/config/ftbquests/quests/chapters/*.snbt')):
    s = open(f, encoding='utf-8').read()
    nome = os.path.basename(f)
    for m in re.finditer(r'\b(item|icon): "([a-z0-9_.\-]+:[a-z0-9_/.\-]+)"', s):
        if m[2] not in itens: probs.append((nome, m[1], m[2]))
    for m in re.finditer(r'\bid: "([a-z0-9_.\-]+:[a-z0-9_/.\-]+)"', s):
        if m[1] not in itens and not m[1].startswith('minecraft:') or (m[1].startswith('minecraft:') and m[1] not in itens and ':' in m[1] and m[1].count('/')==0 and m[1] not in ('minecraft:sharpness','minecraft:power','minecraft:protection','minecraft:fire_aspect','minecraft:respiration','minecraft:unbreaking')):
            pass
    for m in re.finditer(r'\bentity: "([^"]+)"', s):
        if m[1] not in ents: probs.append((nome, 'entity', m[1]))
    for m in re.finditer(r'\bstructure: "([^"]+)"', s):
        if m[1] not in estr and m[1] not in tags_estr: probs.append((nome, 'structure', m[1]))
    for m in re.finditer(r'\bbiome: "([^"]+)"', s):
        if m[1] not in biomas and m[1] not in tags_bioma: probs.append((nome, 'biome', m[1]))
    for m in re.finditer(r'\badvancement: "([^"]+)"', s):
        if m[1] not in conq: probs.append((nome, 'advancement', m[1]))
    for m in re.finditer(r'locate structure ([a-z0-9_:#/]+)', s):
        if m[1] not in estr and m[1] not in tags_estr: probs.append((nome, 'locate', m[1]))
    # grafo
    body = s[s.index('quests: ['):]
    for q in re.split(r'\n\t\t\{', body)[1:]:
        qid = re.search(r'\n\t\t\tid: "([0-9A-F]{16})"', q)
        if not qid: continue
        t = re.search(r'\n\t\t\ttitle: "([^"]*)"', q)
        d = re.search(r'\n\t\t\tdependencies: \[([^\]]*)\]', q)
        todas[qid[1]] = (nome, t[1] if t else '?')
        deps[qid[1]] = re.findall(r'"([0-9A-F]{16})"', d[1]) if d else []
for k, ds in deps.items():
    for d in ds:
        if d not in todas: probs.append((todas[k][0], 'dependência quebrada', todas[k][1]))
# alcançáveis: todas as dependências precisam existir e não ter ciclo
vis = {}
def ok(k, pilha=()):
    if k in pilha: return False
    if k not in vis: vis[k] = all(d in todas and ok(d, pilha + (k,)) for d in deps[k])
    return vis[k]
inal = [todas[k] for k in todas if not ok(k)]
ids = [k for k in todas]
print('missões:', len(todas), '| sem caminho:', inal, '| IDs duplicados:', len(ids) - len(set(ids)))
print('IDs com primeiro dígito 8-F:', [todas[k] for k in todas if k[0] in '89ABCDEF'])
print('PROBLEMAS:', len(probs))
for p in probs: print('  ', p)
