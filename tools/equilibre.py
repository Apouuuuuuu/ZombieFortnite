# -*- coding: utf-8 -*-
# Répartit les technologies : exactement PAR_NIVEAU par niveau, sans casser l'ordre des crafts.
# (python tools/equilibre.py, réécrit les niveaux dans data.py ; demande ortools)
import re, os, collections
from ortools.sat.python import cp_model
from data import *
rows = lambda t: [l.split("|") for l in t.strip().split("\n")]
nom, voulu, tag, rec, st = [], [], [], [], []
brut = {}; alias = {}
for r in rows(RAW): brut[r[1]] = int(r[0]); alias[r[1].lower()] = alias[r[2].lower()] = ("brut", r[1])
def plus(cle, l, t, re_, s): nom.append(cle); voulu.append(int(l)); tag.append(t); rec.append(re_); st.append(s); return len(nom) - 1
T = {"COMP": COMP, "BASE": BASE, "DEF": DEF, "WEAP": WEAP, "AMMO": AMMO, "OUTFIT": OUTFIT, "TOOLS": TOOLS, "CONS": CONS, "VEH": VEH}
idx = {}
for t, x in T.items():
    for k, r in enumerate(rows(x)):
        if t == "AMMO" and r[1] not in MUNITIONS_A_PART: continue
        if t == "COMP": i = plus((t, k), r[0], "Composant", r[5], r[4]); alias[r[1].lower()] = alias[r[2].lower()] = ("i", i)
        elif t == "AMMO": i = plus((t, k), r[0], "Munition", r[4], r[3])
        elif t == "OUTFIT": i = plus((t, k), r[0], "Tenue", ", ".join(r[4:8]), r[3])
        else: i = plus((t, k), r[1], {"DEF": "Défense", "WEAP": "Arme"}.get(t, r[0]), r[5], r[4]); alias.setdefault(r[3].lower(), ("i", i))
        idx[(t, r[1] if t in ("COMP", "AMMO") else r[2] if t == "OUTFIT" else r[3])] = i
for k, t in enumerate(TIERS): alias_t = plus(("TIERS", k), t[2], "Construction", "1 " + t[1], "À la main")
N = len(nom); assert N == 80 * PAR_NIVEAU, N
FEN = 12
m = cp_model.CpModel(); ages = [a[0] for a in AGES] + [81]
L = []; W = []
for i in range(N):
    lo, hi = max(1, voulu[i] - FEN), min(80, voulu[i] + FEN)
    if voulu[i] >= 10: lo = max(lo, 10)      # rien de l'âge du fer avant la forge
    W.append((lo, hi)); L.append(m.NewIntVar(lo, hi, f"n{i}"))
B = {}
for i in range(N):
    lo, hi = W[i]
    for n in range(lo, hi + 1): B[i, n] = m.NewBoolVar(f"b{i}_{n}")
    m.AddExactlyOne(B[i, n] for n in range(lo, hi + 1)); m.Add(L[i] == sum(n * B[i, n] for n in range(lo, hi + 1)))
for n in range(1, 81):
    m.Add(sum(B[i, n] for i in range(N) if (i, n) in B) == PAR_NIVEAU)
    g = collections.defaultdict(list)
    for i in range(N):
        if (i, n) in B: g[tag[i]].append(B[i, n])
    for t, v in g.items(): m.Add(sum(v) <= (2 if t not in ("Récolte",) else 2))
def ing(s): return [alias[re.match(r"\s*\d+ (.+?)\s*$", p)[1].lower()] for p in s.split(",")]
def apres(i, s, station):
    for k, v in ing(s):
        if k == "brut": m.Add(L[i] >= brut[v])
        elif v != i: m.Add(L[i] >= L[v])
    if station != "À la main": m.Add(L[i] >= L[idx["BASE", station]])
for i in range(N): apres(i, rec[i], st[i])
for r in rows(SPECIAL):
    for k, v in ing(r[5]): m.Add((L[v] if k == "i" else brut[v]) <= int(r[0]))
    m.Add(L[idx["BASE", r[4]]] <= int(r[0]))
# repères du jeu : la bonne tenue à l'entrée des régions, le courant avant les machines électriques, l'essence avec la raffinerie
b_ = lambda n: L[idx["BASE", n]]
m.Add(L[idx["OUTFIT", "Grand froid"]] <= 46); m.Add(L[idx["OUTFIT", "Filtrante"]] <= 70); m.Add(L[idx["OUTFIT", "Isolante"]] <= 31); m.Add(b_("Chauffage électrique") <= 47)
m.Add(L[idx["COMP", "essence"]] == b_("Raffinerie")); m.Add(b_("Pompe à pétrole") <= b_("Raffinerie") + 1); m.Add(b_("Pompe à pétrole") >= b_("Raffinerie"))
for r in rows(COURANT):
    for t in ("BASE", "DEF"):
        if int(r[1]) < 0 and (t, r[0]) in idx: m.Add(L[idx[t, r[0]]] >= b_("Générateur à manivelle"))
# une arme arrive avec sa première munition, et une munition jamais avant son arme
low = {k[1].lower(): v for k, v in idx.items() if k[0] in ("WEAP", "DEF", "VEH")}
prem = {}   # la première munition d'une arme : ses matériaux et sa station doivent exister quand l'arme arrive
for r in rows(AMMO):
    us = [low.get(u.lower(), low.get(u.lower() + " niv. 1")) for u in r[5].split(", ")]; assert None not in us, r
    if r[1] in MUNITIONS_A_PART: apres(idx["AMMO", r[1]], r[4], r[3]); continue
    for u in us:
        if u not in prem or int(r[0]) < int(prem[u][0]): prem[u] = r
for u, r in prem.items():
    for k, v in ing(r[4]):
        if k == "brut": m.Add(L[u] >= brut[v])
        else: m.Add(L[u] >= L[v])
    if r[3] != "À la main": m.Add(L[u] >= L[idx["BASE", r[3]]])
ec = []
for i in range(N):
    e = m.NewIntVar(0, 80, ""); m.AddAbsEquality(e, L[i] - voulu[i]); q = m.NewIntVar(0, 6400, ""); m.AddMultiplicationEquality(q, [e, e]); ec += [q]
m.Minimize(sum(ec)); s = cp_model.CpSolver(); s.parameters.max_time_in_seconds = 100; s.parameters.num_workers = 4
R = s.Solve(m); print(s.StatusName(R), s.ObjectiveValue() if R in (2, 4) else "")
assert R in (cp_model.OPTIMAL, cp_model.FEASIBLE)
f = os.path.join(os.path.dirname(os.path.abspath(__file__)), "data.py"); src = open(f, encoding="utf-8").read()
new = collections.defaultdict(dict)
for i, (t, k) in enumerate(nom): new[t][k] = s.Value(L[i])
for k, r in enumerate(rows(AMMO)):
    if r[1] in MUNITIONS_A_PART: continue
    new["AMMO"][k] = min(s.Value(L[low.get(u.lower(), low.get(u.lower() + " niv. 1"))]) for u in r[5].split(", "))
for t in T:
    a = src.index("\n" + t + ' = """\n') + len("\n" + t + ' = """\n'); b = src.index('\n"""', a); x = [l.split("|") for l in src[a:b].split("\n")]; c = 0 if t in ("COMP", "AMMO", "OUTFIT") else 1
    for k, r in enumerate(x): r[c] = str(new[t][k])
    if c == 0: x.sort(key=lambda r: int(r[0]))
    else:
        o = []; [o.append(r[0]) for r in x if r[0] not in o]; x.sort(key=lambda r: (o.index(r[0]), int(r[1])))
    src = src[:a] + "\n".join("|".join(r) for r in x) + src[b:]
for k, t in enumerate(TIERS): src = src.replace(f'("{t[0]}", "{t[1]}", {t[2]},', f'("{t[0]}", "{t[1]}", {new["TIERS"][k]},')
open(f, "w", encoding="utf-8").write(src)
d = sorted(((abs(s.Value(L[i]) - voulu[i]), nom[i], voulu[i], s.Value(L[i])) for i in range(N)), key=lambda x: -x[0]); print("plus grands écarts", d[:6])
