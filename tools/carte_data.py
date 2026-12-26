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
MAX = {}; L, coffres = [], []
def espacer(P, n, ecart):
    P = P[:]; random.shuffle(P); out = []
    for p in P:
        if len(out) >= n: break
        if all((p[-3] - q[-3]) ** 2 + (p[-2] - q[-2]) ** 2 > ecart ** 2 for q in out): out.append(p)
    return out
for k in R:
    q = par[k][:]; random.shuffle(q); autres = [p for p in q if p[0] != "foret"]; bois = [p for p in q if p[0] == "foret"]; n = MAX.get(k, int(os.environ.get('MAXI', 9999)))
    L += autres[:n] + bois[:n]
    D = dedans[k][:]; random.shuffle(D); coff = espacer(D, 5, 1500); coffres += coff + espacer([(p[1], p[2], p[3]) for p in autres], 7 - len(coff), 3000)
    L += [("militaire" if k == "militaire" else "toxique" if k == "contamine" else "maison",) + tuple(p) for p in D if p not in coff][:110]
# Les caisses : rien ne traîne par terre, tout est dedans. Chaque sorte a son genre de butin (monde.verse, Fouiller).
# Dans les maisons : valises, glacières, outils. Dehors : caisses de ravitaillement, outils près des routes, munitions chez les militaires.
CAISSES = int(os.environ.get("CAISSES", 30)); caisses = []; _hasard = random.getstate()  # le reste de la carte ne doit pas bouger
SORTES = dict(banlieue=("valise", "glaciere", "outils", "caisse"), campagne=("glaciere", "caisse", "outils", "valise"), foret=("caisse", "valise", "glaciere"), centre=("valise", "outils", "glaciere", "munitions", "caisse"),
              marais=("caisse", "glaciere", "valise"), port=("outils", "caisse", "munitions"), montagne=("caisse", "valise", "munitions"), militaire=("munitions", "caisse", "outils"), contamine=("caisse", "munitions", "outils"))
for k in R:
    loin = [c for c in coffres if region(c[0] / 100, c[1] / 100) == k]
    D = [("d",) + tuple(p) for p in dedans[k] if p not in coffres]; E = [("e",) + tuple(p[1:4]) for p in par[k]]
    pris_ = [("c",) + tuple(c) for c in loin]; random.shuffle(D); random.shuffle(E); out = []
    for lot, n, ecart in ((D, CAISSES // 2, 1100), (E, CAISSES, 2600)):
        for p in lot:
            if len(out) >= n: break
            if all((p[1] - q[1]) ** 2 + (p[2] - q[2]) ** 2 > ecart ** 2 for q in out + pris_): out.append(p)
    for i, p in enumerate(out):
        S = SORTES[k] if p[0] == "d" else [x for x in SORTES[k] if x != "valise"] or SORTES[k]
        caisses.append((S[i % len(S)],) + p[1:4])
# Quelques-unes tout près du départ, pour les premières minutes.
for x, y, z_ in ((3300, 900, "caisse"), (3500, -1300, "outils"), (-3400, 1500, "valise"), (-3300, -1200, "glaciere"), (900, 3600, "caisse"), (-1200, -3500, "outils")): caisses.append((z_, x, y, round(h(x / 100, y / 100) * 100)))
random.setstate(_hasard)
# plans : (identifiant, région, x, y en m) ; on prend le point intérieur le plus proche
PLANS = [("baliste_geante", -60, -138), ("grappin", -14, 200), ("hydroglisseur", -385, 44), ("aimant_geant", -270, 300), ("foreuse_chauffante", 60, -365), ("canon_a_impulsion", 300, -272), ("purificateur_d_air", 335, 215), ("arc_du_braconnier", -80, 140), ("batte_du_champion", 100, 140), ("hache_du_bourreau", -80, 200), ("bouclier_du_policier", -20, 200), ("fusil_des_glaces", 145, -315), ("moto_du_fantome", -250, -185), ("katana_rouge", -320, 200), ("mitrailleuse_du_bunker", 340, -290), ("tromblon_du_pirate", -235, -50)]
def proche(x, y): return min(INT, key=lambda p: (p[0] / 100 - x) ** 2 + (p[1] / 100 - y) ** 2) if INT else (round(x * 100), round(y * 100), round(h(x, y) * 100))
plans = [(i,) + tuple(proche(x, y)) for i, x, y in PLANS]
NIDS = [("boss_livreur", -128, -104), ("boss_chorale", 0, 318), ("boss_noye", -365, -40), ("boss_ferrailleur", -345, 262), ("boss_avalanche", 22, -330), ("boss_general", 395, -310), ("boss_premier", 372, 305)]
# Points de sol libres, relevés dans l'éditeur (tools/sol_libre.json) : on complète chaque carré de 40 m
# jusqu'à PAR_CARRE endroits, pour qu'il y ait toujours quelque chose à ramasser près du joueur.
PAR_CARRE = int(os.environ.get('PAR_CARRE', 13)); f = os.path.join(ici, "sol_libre.json"); SOL = json.load(open(f)) if os.path.exists(f) else []
carre = lambda x, y: (int((x / 100 + 600) // 40), int((y / 100 + 600) // 40)); compte = {}
for p in L: compte[carre(p[1], p[2])] = compte.get(carre(p[1], p[2]), 0) + 1
DEFAUT = dict(banlieue="jardin", campagne="jardin", foret="foret", centre="voiture", port="voiture", marais="marais", montagne="glace", militaire="militaire", contamine="toxique")
BOIS = [(p[1], p[2]) for p in L if p[0] == "foret"]; random.shuffle(SOL); ajout = 0
def genre(x, y, z):
    k = region(x / 100, y / 100)
    if k in ("banlieue", "campagne") and abs(dist_route(x, y)) < 9: return "voiture"
    if k == "montagne" and z < 900: return "roche"
    return DEFAUT[k]
DIST = np.load(SRC + "/monde.npz")["dist"]; dist_route = lambda x, y: float(DIST[int(round(x / 100 + 480)), int(round(y / 100 + 430))])
for x, y, z in SOL:
    c = carre(x, y)
    if compte.get(c, 0) >= PAR_CARRE or (abs(x) < 3000 and abs(y) < 3000): continue
    compte[c] = compte.get(c, 0) + 1; L.append((genre(x, y, z), x, y, z)); ajout += 1
# repaires à vider (région) et disques durs à lire
NB = dict(banlieue=2, centre=3, marais=4, port=4, montagne=5, militaire=5, contamine=5, campagne=2, foret=2); repaires = []
for k in R:
    q = [p for p in par[k] if max(abs(p[1]), abs(p[2])) > 6000 and all((p[1] / 100 - x) ** 2 + (p[2] / 100 - y) ** 2 > 45 ** 2 for _, x, y in NIDS)]
    repaires += [(k, p[1], p[2], p[3]) for p in espacer(q, NB[k], 8500)]
    assert sum(r[0] == k for r in repaires) == NB[k], (k, len(q))
pris = {p[1:4] for p in plans} | {tuple(c) for c in coffres} | {c[1:4] for c in caisses}; disques = []
for k in R: disques += espacer([p for p in dedans[k] if tuple(p) not in pris], 2 if k in ("campagne", "foret") else 3, 4000)
ZONES = sorted({p[0] for p in L}); assert len(ZONES) <= 10, ZONES
P = 10; col = len(range(-430, 431, P)); lig = len(range(-480, 481, P)); G = [round(float(v) * 10) for v in ndimage.maximum_filter(H, size=7)[::P, ::P].flatten()]
o = ["# Généré par tools/carte_data.py. Ne pas modifier à la main.", "", "using { /Verse.org/SpatialMath }", "", "endroit := struct<computes>:", "    Zone:string", "    X:float", "    Y:float", "    Z:float", "", "cache_de_plan := struct<computes>:", "    Id:string", "    X:float", "    Y:float", "    Z:float", "", "nid_de_boss := struct<computes>:", "    Id:string", "    X:float", "    Y:float", "    Z:float", "",
     "# L'axe Y de l'éditeur est l'opposé de Left.", "PositionDe(E:endroit)<transacts>:vector3 = vector3{Left := -E.Y, Up := E.Z, Forward := E.X}", "", "# Hauteur du sol tous les 10 m (le point le plus haut à 3 m à la ronde, pour ne jamais tomber sous le relief), en décimètres.", f"PasHauteur:float = {P}.0", f"LignesHauteur:int = {lig}", f"ColonnesHauteur:int = {col}", "Hauteurs:[]int = array{" + ", ".join(map(str, G)) + "}", "", "# Les endroits où un objet peut apparaître, rangés par carrés de 40 m (clé : colonne * 100 + ligne).",
     "# Chacun tient dans un seul nombre : des milliers de petites fiches figent le jeu une minute au lancement.",
     "# De gauche à droite : X et Y en décimètres (+5000), Z en décimètres (+100), puis le numéro de la zone.",
     "ZonesDesLieux:[]string = array{" + ", ".join(f'"{z}"' for z in ZONES) + "}", "",
     "Deplier(V:int)<transacts>:endroit =",
     "    if (Zi := Mod[V, 10], R1 := Quotient[V, 10], Z := Mod[R1, 1000], R2 := Quotient[R1, 1000], Y := Mod[R2, 10000], X := Quotient[R2, 10000], Zone := ZonesDesLieux[Zi]):",
     "        endroit{Zone := Zone, X := (X - 5000) * 10.0, Y := (Y - 5000) * 10.0, Z := (Z - 100) * 10.0}",
     "    else:", '        endroit{Zone := "", X := 0.0, Y := 0.0, Z := 0.0}', "", "LieuxParCarre:[int][]int = map:"]
GR = {}
plie = lambda k, x, y, z: (((round(x / 10) + 5000) * 10000 + round(y / 10) + 5000) * 1000 + round(z / 10) + 100) * 10 + ZONES.index(k)
for p in L: GR.setdefault(carre(p[1], p[2])[0] * 100 + carre(p[1], p[2])[1], []).append(plie(*p))
o += [f"    {c} => array{{" + ", ".join(map(str, GR[c])) + "}" for c in sorted(GR)]
o += ["", "CoffresDuMonde:[]endroit = array:"] + [f'    endroit{{Zone := "coffre", X := {x}.0, Y := {y}.0, Z := {z}.0}}' for x, y, z in coffres] + [f'    endroit{{Zone := "{k}", X := {x}.0, Y := {y}.0, Z := {z}.0}}' for k, x, y, z in caisses]
o += ["", "PlansDuMonde:[]cache_de_plan = array:"] + [f'    cache_de_plan{{Id := "{i}", X := {x}.0, Y := {y}.0, Z := {z}.0}}' for i, x, y, z in plans]
o += ["", "NidsDeBoss:[]nid_de_boss = array:"] + [f'    nid_de_boss{{Id := "{i}", X := {x * 100}.0, Y := {y * 100}.0, Z := {round(h(x, y) * 100)}.0}}' for i, x, y in NIDS]
o += ["", "# Zone : la région.", "RepairesDuMonde:[]endroit = array:"] + [f'    endroit{{Zone := "{k}", X := {x}.0, Y := {y}.0, Z := {z}.0}}' for k, x, y, z in repaires]
o += ["", "DisquesDuMonde:[]endroit = array:"] + [f'    endroit{{Zone := "disque", X := {x}.0, Y := {y}.0, Z := {z}.0}}' for x, y, z in disques]
open(os.path.join(ici, "..", "uefn", "Content", "carte.verse"), "w", encoding="utf-8").write("\n".join(o) + "\n"); print(ajout, "points de sol ajoutés ;", len(L), "endroits,", len(coffres), "coffres,", len(caisses), "caisses", {k: (len(par[k]), len(dedans[k])) for k in R})

# Ce que tools/editeur/poser_formes.py pose dans le niveau : coffres et caisses (dans cet ordre), puis plans, nids, repaires et radios.
json.dump(dict(contenants=[("x_coffre", x, y, z) for x, y, z in coffres] + [("x_" + k, x, y, z) for k, x, y, z in caisses], plans=[(x, y, z) for i, x, y, z in plans],
     nids=[(x * 100, y * 100, round(h(x, y) * 100)) for i, x, y in NIDS], repaires=[p[1:] for p in repaires], radios=disques), open(os.path.join(ici, "monde_pose.json"), "w"))
