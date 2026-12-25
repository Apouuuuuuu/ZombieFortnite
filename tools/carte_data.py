# -*- coding: utf-8 -*-
# Génère uefn/Content/carte.verse : où peuvent traîner les objets, les coffres, les plans, les nids de boss, et la hauteur du sol.
# Lit ce que monde.py a posé (<dossier>/monde.json et monde.npz) et tools/interieurs.json, relevé dans l'éditeur (points libres dans les bâtiments).
import json, math, os, random, sys
import numpy as np
from scipy import ndimage
ici = os.path.dirname(os.path.abspath(__file__)); SRC = sys.argv[1] if len(sys.argv) > 1 else "/tmp/monde"
J = json.load(open(SRC + "/monde.json")); H = np.load(SRC + "/monde.npz")["H"]; R = J["regions"]; f = os.path.join(ici, "interieurs.json"); INT = json.load(open(f)) if os.path.exists(f) else []
random.seed(4); h = lambda x, y: float(ndimage.map_coordinates(H, [[x + 480], [y + 430]], order=1, mode="nearest")[0])
region = lambda x, y: min(R, key=lambda k: max(abs(x - R[k][0]) / R[k][2], abs(y - R[k][1]) / R[k][3]))
par = {k: [] for k in R}
for z, x, y in J["lieux"]:
    if abs(x) < 25 and abs(y) < 25 or h(x, y) < -.4 or abs(x) > 455 or abs(y) > 405: continue
    par[region(x, y)].append((z, round(x * 100), round(y * 100), round(h(x, y) * 100)))
dedans = {k: [] for k in R}
for x, y, z in INT: dedans[region(x / 100, y / 100)].append((x, y, z))
MAX = {"banlieue": 230}; L, coffres = [], []
def espacer(P, n, ecart):
    P = P[:]; random.shuffle(P); out = []
    for p in P:
        if len(out) >= n: break
        if all((p[-3] - q[-3]) ** 2 + (p[-2] - q[-2]) ** 2 > ecart ** 2 for q in out): out.append(p)
    return out
for k in R:
    q = par[k][:]; random.shuffle(q); autres = [p for p in q if p[0] != "foret"]; bois = [p for p in q if p[0] == "foret"]; n = MAX.get(k, 130)
    L += autres[:int(n * .62)] + bois[:max(int(n * .38), n - len(autres))]
    D = dedans[k][:]; random.shuffle(D); coff = espacer(D, 5, 1500); coffres += coff + espacer([(p[1], p[2], p[3]) for p in autres], 7 - len(coff), 3000)
    L += [("militaire" if k == "militaire" else "toxique" if k == "contamine" else "maison",) + tuple(p) for p in D if p not in coff][:55]
# plans : (identifiant, région, x, y en m) ; on prend le point intérieur le plus proche
PLANS = [("baliste_geante", -60, -138), ("grappin", -14, 200), ("hydroglisseur", -385, 44), ("aimant_geant", -270, 300), ("foreuse_chauffante", 60, -365), ("canon_a_impulsion", 300, -272), ("purificateur_d_air", 335, 215), ("arc_du_braconnier", -80, 140), ("batte_du_champion", 100, 140), ("hache_du_bourreau", -80, 200), ("bouclier_du_policier", -20, 200), ("fusil_des_glaces", 145, -315), ("moto_du_fantome", -250, -185), ("katana_rouge", -320, 200), ("mitrailleuse_du_bunker", 340, -290), ("tromblon_du_pirate", -235, -50)]
def proche(x, y): return min(INT, key=lambda p: (p[0] / 100 - x) ** 2 + (p[1] / 100 - y) ** 2) if INT else (round(x * 100), round(y * 100), round(h(x, y) * 100))
plans = [(i,) + tuple(proche(x, y)) for i, x, y in PLANS]
NIDS = [("boss_livreur", -128, -104), ("boss_chorale", 0, 318), ("boss_noye", -365, -40), ("boss_ferrailleur", -345, 262), ("boss_avalanche", 22, -330), ("boss_general", 395, -310), ("boss_premier", 372, 305)]
# repaires à vider (région) et disques durs à lire
NB = dict(banlieue=2, centre=3, marais=4, port=4, montagne=5, militaire=5, contamine=5, campagne=2, foret=2); repaires = []
for k in R:
    q = [p for p in par[k] if max(abs(p[1]), abs(p[2])) > 6000 and all((p[1] / 100 - x) ** 2 + (p[2] / 100 - y) ** 2 > 45 ** 2 for _, x, y in NIDS)]
    repaires += [(k, p[1], p[2], p[3]) for p in espacer(q, NB[k], 8500)]
    assert sum(r[0] == k for r in repaires) == NB[k], (k, len(q))
pris = {p[1:4] for p in plans} | {tuple(c) for c in coffres}; disques = []
for k in R: disques += espacer([p for p in dedans[k] if tuple(p) not in pris], 2 if k in ("campagne", "foret") else 3, 4000)
P = 20; col = len(range(-430, 431, P)); lig = len(range(-480, 481, P)); G = [round(h(x, y) * 10) for x in range(-480, 481, P) for y in range(-430, 431, P)]
o = ["# Généré par tools/carte_data.py. Ne pas modifier à la main.", "", "using { /Verse.org/SpatialMath }", "", "endroit := struct<computes>:", "    Zone:string", "    X:float", "    Y:float", "    Z:float", "", "cache_de_plan := struct<computes>:", "    Id:string", "    X:float", "    Y:float", "    Z:float", "", "nid_de_boss := struct<computes>:", "    Id:string", "    X:float", "    Y:float", "    Z:float", "",
     "# L'axe Y de l'éditeur est l'opposé de Left.", "PositionDe(E:endroit)<transacts>:vector3 = vector3{Left := -E.Y, Up := E.Z, Forward := E.X}", "", "# Hauteur du sol tous les 20 m, en décimètres.", f"PasHauteur:float = {P}.0", f"LignesHauteur:int = {lig}", f"ColonnesHauteur:int = {col}", "Hauteurs:[]int = array{" + ", ".join(map(str, G)) + "}", "", "LieuxDeLaCarte:[]endroit = array:"]
o += [f'    endroit{{Zone := "{k}", X := {x}.0, Y := {y}.0, Z := {z}.0}}' for k, x, y, z in L]
o += ["", "CoffresDuMonde:[]endroit = array:"] + [f'    endroit{{Zone := "coffre", X := {x}.0, Y := {y}.0, Z := {z}.0}}' for x, y, z in coffres]
o += ["", "PlansDuMonde:[]cache_de_plan = array:"] + [f'    cache_de_plan{{Id := "{i}", X := {x}.0, Y := {y}.0, Z := {z}.0}}' for i, x, y, z in plans]
o += ["", "NidsDeBoss:[]nid_de_boss = array:"] + [f'    nid_de_boss{{Id := "{i}", X := {x * 100}.0, Y := {y * 100}.0, Z := {round(h(x, y) * 100)}.0}}' for i, x, y in NIDS]
o += ["", "# Zone : la région.", "RepairesDuMonde:[]endroit = array:"] + [f'    endroit{{Zone := "{k}", X := {x}.0, Y := {y}.0, Z := {z}.0}}' for k, x, y, z in repaires]
o += ["", "DisquesDuMonde:[]endroit = array:"] + [f'    endroit{{Zone := "disque", X := {x}.0, Y := {y}.0, Z := {z}.0}}' for x, y, z in disques]
open(os.path.join(ici, "..", "uefn", "Content", "carte.verse"), "w", encoding="utf-8").write("\n".join(o) + "\n"); print(len(L), "endroits,", len(coffres), "coffres", {k: (len(par[k]), len(dedans[k])) for k in R})
