# -*- coding: utf-8 -*-
# La vie de la carte : animaux, lucioles, feux, brume, neige, cendres. Écrit la liste des appareils à poser
# (python tools/ambiance.py sortie.json), que Saved/ambiance_pose.py place dans l'éditeur, dossier « Ambiance ».
import json, os, random, sys, math
ici = os.path.dirname(os.path.abspath(__file__)); random.seed(11)
SOL = json.load(open(os.path.join(ici, "sol_libre.json")))
REGIONS = {"banlieue": (0, 0, 150, 165), "centre": (0, 268, 140, 100), "marais": (-318, 0, 150, 118), "port": (-318, 268, 150, 110), "campagne": (-318, -280, 150, 120), "montagne": (0, -300, 155, 120), "militaire": (318, -280, 150, 120), "foret": (318, 0, 150, 118), "contamine": (318, 268, 150, 120)}
def region(x, y): return min(REGIONS, key=lambda k: max(abs(x - REGIONS[k][0]) / REGIONS[k][2], abs(y - REGIONS[k][1]) / REGIONS[k][3]))
# (sorte, réglage, nombre) : vfx = effet, faune = animal, lucioles, feu de camp
PLAN = {
 "banlieue": [("vfx", "Leaves", 4), ("vfx", "Small_Fire", 3), ("vfx", "Insect_Flies", 2), ("lucioles", "", 5), ("vfx", "LightFog", 2), ("feu", "", 1)],
 "campagne": [("faune", "POULE", 3), ("vfx", "DustClouds", 2), ("vfx", "Leaves", 3), ("lucioles", "", 4), ("vfx", "Insect_Flies", 2), ("feu", "", 1)],
 "foret": [("faune", "SANGLIER", 2), ("faune", "LOUP", 1), ("faune", "GRENOUILLE", 1), ("vfx", "Leaves", 4), ("vfx", "Eyes", 3), ("lucioles", "", 6), ("vfx", "LightFog", 3), ("feu", "", 1)],
 "centre": [("vfx", "Small_Fire", 5), ("vfx", "Embers", 3), ("vfx", "Ambient_Dust", 3), ("vfx", "Insect_Flies", 3), ("vfx", "Bats", 2)],
 "marais": [("vfx", "Fog", 5), ("faune", "GRENOUILLE", 3), ("vfx", "Insect_Flies", 4), ("lucioles", "", 5), ("vfx", "Eyes", 2)],
 "port": [("vfx", "Ambient_Dust", 3), ("vfx", "Small_Fire", 3), ("vfx", "SparkRain", 2), ("vfx", "Embers", 2)],
 "montagne": [("vfx", "Snow", 8), ("faune", "LOUP:NEIGE", 2), ("vfx", "LightFog", 2), ("feu", "", 1)],
 "militaire": [("vfx", "Small_Fire", 4), ("vfx", "Embers", 2), ("vfx", "SparkRain", 3), ("vfx", "Ash", 2)],
 "contamine": [("vfx", "Ash", 5), ("vfx", "Fog:VERT", 4), ("vfx", "Eyes", 2), ("vfx", "Embers", 3)],
}
out = []
for reg, liste in PLAN.items():
    cx, cy, hx, hy = REGIONS[reg]
    pts = [p for p in SOL if region(p[0] / 100, p[1] / 100) == reg and abs(p[0] / 100 - cx) < hx - 12 and abs(p[1] / 100 - cy) < hy - 12 and not (abs(p[0]) < 4200 and abs(p[1]) < 4200) and p[2] > -50]
    n = sum(k for _, _, k in liste); choisis = [random.choice(pts)]
    # Points les plus éloignés les uns des autres : toute la région est couverte.
    d = [math.hypot(p[0] - choisis[0][0], p[1] - choisis[0][1]) for p in pts]
    while len(choisis) < n:
        i = max(range(len(pts)), key=lambda k: d[k]); choisis.append(pts[i])
        d = [min(d[k], math.hypot(pts[k][0] - pts[i][0], pts[k][1] - pts[i][1])) for k in range(len(pts))]
    random.shuffle(choisis); k = 0
    for sorte, reglage, nombre in liste:
        for _ in range(nombre):
            x, y, z = choisis[k]; k += 1
            out.append({"sorte": sorte, "reglage": reglage, "region": reg, "x": x, "y": y, "z": z, "nom": f"Amb_{reg}_{sorte}_{k}"})
json.dump(out, open(sys.argv[1], "w"))
import collections; print(len(out), collections.Counter(o["sorte"] for o in out), collections.Counter(o["reglage"] for o in out if o["sorte"] == "vfx"))
