# -*- coding: utf-8 -*-
# Regarnit la carte sans la refaire : rejoue monde.py (mêmes graines, donc même carte), puis sème en plus,
# là où il reste de la place, loin des routes, des bâtiments et des endroits où le butin apparaît.
# python tools/remplir.py sortie.json  ->  liste des objets à poser (Saved/remplir_pose.py les place dans l'éditeur).
import json, os, sys, random
ici = os.path.dirname(os.path.abspath(__file__)); sortie = sys.argv[1]
sys.argv = ["monde.py", "/tmp/monde_remplir"]
g = {"__name__": "__main__", "__file__": os.path.join(ici, "monde.py")}
exec(compile(open(os.path.join(ici, "monde.py"), encoding="utf-8").read(), "monde.py", "exec"), g)
semer, prendre, POSES, LIEUX, CHE = g["semer"], g["prendre"], g["POSES"], g["LIEUX"], g["CHE"]
avant = len(POSES); nl = len(LIEUX)
# Les endroits du butin et des zombies restent dégagés.
for l in LIEUX: prendre(l[1], l[2], 1.0)
for x, y, z in json.load(open(os.path.join(ici, "sol_libre.json"))): prendre(x / 100, y / 100, .9)
random.seed(2026)
PIN, FEUILLU, AUTOMNE, NEIGE, MAR, MORT, BUI, ROC, ROCM, TAS, CAISSE = (g[k] for k in "PIN FEUILLU AUTOMNE NEIGE MAR MORT BUI ROC ROCM TAS CAISSE".split())
D = "Remplissage"
fait = {}
absents = set()
def s(cle, noms, *a, **k):
    absents.update(n for n in noms if n not in CHE)
    fait[cle] = fait.get(cle, 0) + semer([n for n in noms if n in CHE], *a, dossier=D, **k)
s("banlieue", FEUILLU + AUTOMNE, 60, "banlieue", 3.0); s("banlieue", BUI + ["CP_Apollo_BigBush"], 110, "banlieue", 1.3, e=(.6, 1.1), dp=.2); s("banlieue", ROC, 20, "banlieue", 2, e=(.5, 1))
s("campagne", FEUILLU + AUTOMNE, 80, "campagne", 3.2); s("campagne", BUI + ["CP_Apollo_BigBush_Orange", "CP_Apollo_BigBush_Yellow"], 110, "campagne", 1.3, e=(.6, 1.1)); s("campagne", ["Athena_Prop_Haystack_01", "Haybale_04", "Haybale_03", "Haybale_05"], 40, "campagne", 2.0, e=(1, 1.1))
s("foret", PIN, 120, "foret", 2.5, e=(.8, 1.3)); s("foret", BUI + ["CP_Apollo_BigBush"], 90, "foret", 1.2, e=(.6, 1.1)); s("foret", ROCM + ROC, 40, "foret", 2.1, e=(.6, 1.2))
s("marais", MAR, 70, "marais", 3.6, hmin=-1, enf=.3, dp=2); s("marais", BUI + ["CP_Apollo_BigBush"], 70, "marais", 1.2, e=(.6, 1), hmin=-.4); s("marais", MORT, 30, "marais", 1.8, e=(1, 1.7), hmin=-1)
s("montagne", NEIGE, 120, "montagne", 2.9, e=(.8, 1.35), pente=1.1); s("montagne", ["CP_Apollo_BigBush_Snow", "CP_Apollo_PineTree_Small", "Apollo_Winter_SnowPile_01", "Apollo_Winter_SnowPile_02"], 70, "montagne", 1.6, e=(.6, 1.1), pente=1); s("montagne", ROC + ["CP_Prop_RockPile_05"], 50, "montagne", 2.2, e=(.6, 1.3), pente=1.1)
s("centre", CAISSE + TAS + ["NeoTilted_Dumpster", "Barriers_Wood02", "Apollo_TaskForce_Barrier_01", "Athena_Prop_Utility_TrashBag_01_CP"], 100, "centre", 1.5, e=(1, 1.1), dr=.4, dp=.2)
s("port", CAISSE + TAS + ["Creative_Prop_Tire01", "Athena_Prop_Storage_Barrel_02"], 110, (-385, -205, 168, 362), 1.7, e=(1, 1.1), dr=.5, dp=.3); s("port", BUI, 40, "port", 1.2, e=(.6, 1))
s("militaire", ["Athena_Prop_Military_Crate", "MilitaryBase_Crate_01", "MilitaryBase_Metal_Crate_01", "IND_BarbedWire_01"], 90, (210, 450, -380, -195), 1.8, e=(1, 1.1), dr=.5, dp=.3); s("militaire", BUI, 70, "militaire", 1.2, e=(.6, 1)); s("militaire", PIN + MORT, 50, "militaire", 2.5); s("militaire", ROC, 40, "militaire", 2, e=(.6, 1.2))
s("contamine", MORT, 90, "contamine", 1.9, e=(1.2, 2.2)); s("contamine", TAS + ["Athena_Prop_RubblePile_03", "Storage_OilDrum_Barrel_2"], 60, "contamine", 1.6, e=(1, 1.1)); s("contamine", ROC, 40, "contamine", 2, e=(.6, 1.3))
assert len(LIEUX) == nl
neufs = [p for p in POSES[avant:] if p[0] == "O"]
json.dump([{"chemin": CHE[p[1]], "x": p[2], "y": p[3], "z": p[4], "yaw": p[5], "e": p[6], "nom": p[1]} for p in neufs], open(sortie, "w"))
print(len(neufs), fait, 'absents', sorted(absents))
