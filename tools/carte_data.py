# -*- coding: utf-8 -*-
# Génère uefn/Content/carte.verse : les endroits libres où un objet peut traîner (tools/points.json, relevés dans l'éditeur).
import json, os
ici = os.path.dirname(os.path.abspath(__file__)); P = json.load(open(os.path.join(ici, "points.json")))
noms = {"foret": "Au pied des arbres et des buissons", "roche": "Autour des rochers", "maison": "Dans les maisons", "jardin": "Jardins et abords", "voiture": "Autour des voitures"}
o = ["# Généré par tools/carte_data.py. Ne pas modifier à la main.", "", "using { /Verse.org/SpatialMath }", "", "endroit := struct<computes>:", "    Zone:string", "    X:float", "    Y:float", "    Z:float", "",
     "# L'axe Y de l'éditeur est l'opposé de Left.", "PositionDe(E:endroit)<transacts>:vector3 = vector3{Left := -E.Y, Up := E.Z, Forward := E.X}", "", "LieuxDeLaCarte:[]endroit = array:"]
for k, v in P.items():
    o.append(f"    # {noms[k]}")
    o += [f'    endroit{{Zone := "{k}", X := {x}.0, Y := {y}.0, Z := {z}.0}}' for x, y, z in v]
open(os.path.join(ici, "..", "uefn", "Content", "carte.verse"), "w", encoding="utf-8").write("\n".join(o) + "\n"); print(sum(map(len, P.values())), "endroits")
