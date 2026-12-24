# -*- coding: utf-8 -*-
# Génère uefn/Content/technologies.verse à partir de data.py (python tools/verse_data.py)
import os, re, unicodedata
from data import *
from check import rows, parse, items, speciales
NIVEAU_MAX = 9      # dernier niveau envoyé dans le jeu
# Ce que le jeu sait déjà faire. Le reste s'affiche avec « Bientôt ».
PRET = """Établi, Batte, Hache en pierre, Pioche en pierre, Torche, Feu de camp, Couteau en silex, Arc, Légumes grillés, Viande grillée, Bandage, Récupération,
corde, Potager, Bouclier de cuir, Soupe, Camp de bûcherons, Carrière de pierre, Collecteur d'eau, Chasseur, Pics en bois"""
PRET = [x.strip() for x in PRET.replace("\n", " ").split(",")]
def ident(s): return re.sub(r"[^a-z0-9]+", "_", unicodedata.normalize("NFD", s).encode("ascii", "ignore").decode().lower()).strip("_")
def maj(s): return s[0].upper() + s[1:]
T = [(l, int(p), n, n, st, parse(rec, 99, n), 1) for c, ty, l, p, n, st, rec, role in items]
T += [(int(r[0]), points_composant(int(r[0])), r[1], r[1], r[4], parse(r[5], 99, r[1]), int(r[3])) for r in rows(COMP)]
T += [(int(r[0]), points_munition(int(r[0])), r[1], r[1], r[3], parse(r[4], 99, r[1]), int(r[2])) for r in rows(AMMO) if r[1] in MUNITIONS_A_PART]
T += [(t[2], t[4], "Construction en " + t[0].lower(), "Construction en " + t[0].lower(), "À la main", [(3, rows(RAW)[0][1])], 1) for t in TIERS]
for r in rows(OUTFIT):
    tot = {}
    for x in r[4:8]:
        for q, k in parse(x, 99, r[2]): tot[k] = tot.get(k, 0) + q
    T.append((int(r[0]), int(r[1]), r[2], "Tenue " + r[2].lower(), r[3], [(q, k) for k, q in tot.items()], 1))
T = sorted((t for t in T if t[0] <= NIVEAU_MAX), key=lambda t: t[0])
manque = [p for p in PRET if p not in [t[2] for t in T]]; assert not manque, manque
def ligne(t):
    l, p, cle, nom, st, cout, q = t
    c = ", ".join(f'ingredient{{Id := "{ident(k)}", Nombre := {n}}}' for n, k in cout)
    return f'    techno{{Niveau := {l}, Points := {p}, Id := "{ident(cle)}", Nom := "{maj(nom)}", Station := "{"" if st == "À la main" else ident(st)}", Quantite := {q}, Pret := {"true" if cle in PRET else "false"}, Cout := array{{{c}}}}}'
noms = {ident(r[1]): maj(r[1]) for r in rows(RAW) if int(r[0]) <= NIVEAU_MAX}
for t in T: noms[ident(t[2])] = maj(t[3])
noms["fleche"] = "Flèches"
out = f'''# Généré par tools/verse_data.py à partir de tools/data.py. Ne pas modifier à la main.

techno := struct<computes>:
    Niveau:int
    Points:int
    Id:string
    Nom:string
    # Vide : se fabrique à la main.
    Station:string
    Quantite:int
    # Faux : prévu, mais pas encore dans le jeu.
    Pret:logic
    Cout:[]ingredient

NiveauMax:int = {NIVEAU_MAX}
PointsDepart:int = {POINTS_DEPART}
PointsParNiveau:int = {points_niveau(2)}

ToutesTechnos:[]techno = array:
{chr(10).join(ligne(t) for t in T)}

NomObjet(Id:string):string =
    if (Nom := NomsObjets[Id]) then Nom else Id

NomsObjets:[string]string = map:
{chr(10).join(f'    "{k}" => "{v}"' for k, v in noms.items())}
'''
f = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "uefn", "Content", "technologies.verse")
open(f, "w", encoding="utf-8").write(out); print(len(T), "technologies,", sum(t[2] in PRET for t in T), "jouables")
