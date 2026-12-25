# -*- coding: utf-8 -*-
# Génère site/objets.json à partir de data.py et descriptions.py (python tools/site_data.py)
import json, math, collections, os, re, unicodedata
from data import *
from check import rows, parse, R, items, err, speciales, plans
from descriptions import DESC
assert not err, err
desc = {l.split("|")[0].lower(): l.split("|")[1] for l in DESC.strip().split("\n")}
courant = {r[0]: r[1:] for r in rows(COURANT)}
TAG = dict(Fabrication="Station", Énergie="Électricité", Production="Production", Stockage="Rangement", Vie="Confort", Décoration="Décoration",
           Sac="Équipement", Bouclier="Équipement", Récolte="Outil", Exploration="Équipement", Soin="Soin", Repas="Repas", Véhicule="Véhicule", Module="Véhicule",
           Accessoire="Accessoire d'arme", Effet="Accessoire d'arme")
def ident(s):
    s = unicodedata.normalize("NFD", s).encode("ascii", "ignore").decode().lower()
    return "o-" + re.sub(r"[^a-z0-9]+", "-", s).strip("-")
def brut(n):
    if n not in R: return collections.Counter({n: 1})
    q, ing = R[n]; c = collections.Counter()
    for k, x in ing:
        for a, b in brut(x).items(): c[a] += b * k / q
    return c
def total(ing):
    c = collections.Counter()
    for k, x in ing:
        for a, b in brut(x).items(): c[a] += b * k
    return [[math.ceil(v - 1e-9), a] for a, v in sorted(c.items(), key=lambda t: -t[1])]
def points(p): return int(p)
from jeu_data import MARCHAND_METAL, MARCHAND_VIE
def chez(n):
    if n == "noyau de boss": return ""
    for q, t in (("Gaspard", MARCHAND_METAL), ("Mona", MARCHAND_VIE)):
        if n in [x.strip() for x in t.split(",")]: return f"En vente chez {q}, le marchand de passage"
    return "En vente chez Viktor, le marchand de passage"
out = []
def ajoute(nom, tag, sous, niv, **x):
    o = dict(id=ident(("tenue " if tag == "Tenue" else "") + nom), nom=nom[0].upper() + nom[1:], cle=nom, tag=tag, sous=sous, niv=int(niv or 0), desc=desc.get(nom.lower(), ""))
    if nom in courant:
        c, t = courant[nom]; o["courant"] = int(c); x["auto"] = t
    if nom in BOUCLIERS: o["bouclier"] = BOUCLIERS[nom]
    o.update({k: v for k, v in x.items() if v not in (None, "", [])}); out.append(o)
for cat, ty, l, pt, n, st, rec, role in items:
    ing = parse(rec, 99, n)
    ajoute(n, TAG.get(ty) or {"Défenses": "Défense", "Armes": "Arme"}[cat], ty, l, points=points(pt), station=st, craft=ing, brut=total(ing), role=role)
TYP = lambda ty: TAG.get(ty) or ("Défense" if ty in ("Tourelle", "Soutien", "Mur", "Porte", "Au sol") else "Tenue" if ty == "Tenue" else "Arme")
for l, p, ty, n, st, rec, role in speciales:
    ing = parse(rec, 99, n); ajoute(n, TYP(ty), ty, l, special=p, station=st, craft=ing, brut=total(ing), role=role)
for ty, n, st, rec, role, ou in plans:
    ing = parse(rec, 99, n); ajoute(n, TYP(ty), ty, 0, plan=ou, station=st, craft=ing, brut=total(ing), role=role)
# Les pièces de chaque matière, avec leur prix et leur vie, lues dans le code du jeu.
PLUS = {"bois": ("bois", "bois"), "pierre": ("pierre", "pierres"), "ciment": ("ciment", "ciments"), "lingot_de_fer": ("lingot de fer", "lingots de fer"), "lingot_d_acier": ("lingot d'acier", "lingots d'acier"), "lingot_militaire": ("lingot militaire", "lingots militaires")}
CODE = "".join(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "uefn", "Content", x), encoding="utf-8").read() for x in ("base.verse", "donnees.verse"))
GENRES = collections.defaultdict(list)
for n, te, vie, cout in re.findall(r'genre_piece\{Id := "[^"]+", Nom := "([^"]+)", Techno := "construction_en_(\w+)".*?Vie := ([\d.]+).*?Cout := array\{(.*?)\}\}\n', CODE):
    GENRES[te].append((n, float(vie), ", ".join(f"{q} {PLUS[i][int(q) > 1]}" for i, q in re.findall(r'Id := "(\w+)", Nombre := (\d+)', cout))))
for t, m, lv, pv, pt in TIERS:
    g = GENRES[{"Bois": "bois", "Pierre": "pierre", "Métal": "metal", "Acier": "acier", "Blindé": "blinde"}[t]]; assert g, t
    ajoute(f"Construction en {t.lower()}" if t != "Blindé" else "Construction blindée", "Construction", "Construction", lv, points=pt, station="À la main",
           role="Débloque toutes les pièces dans cette matière", pieces=[[n, c] for n, _, c in g], pv=int(g[0][1]))
    out[-1]["desc"] = {"Bois": "Les premiers murs, sols et escaliers, dès le début du jeu. Vite posés, vite cassés.", "Pierre": "Trois fois plus solide que le bois, et ça ne brûle pas.",
        "Métal": "Les zombies normaux mettent toute la nuit à percer un mur.", "Acier": "Fait pour les nuits du Port et de la Montagne.", "Blindé": "Le plus solide du jeu. Même un géant a du mal."}[t]
for l, n, q, st, rec, u in rows(AMMO):
    ing = parse(rec, 99, n); ajoute(n, "Munition", "Munition", l, points=points_munition(int(l)) if n in MUNITIONS_A_PART else None, station=st, craft=ing, brut=total(ing), donne=int(q), role="Pour : " + u)
for r in rows(OUTFIT):
    p = [[a, parse(b, 99, r[2])] for a, b in zip(("Casque", "Haut", "Bas", "Bottes"), r[4:8])]
    ajoute(r[2], "Tenue", "Tenue", r[0], points=points(r[1]), station=r[3], tenue=p, brut=total([i for _, x in p for i in x]), role=r[8])
    out[-1]["nom"] = "Tenue " + r[2][0].lower() + r[2][1:]
for l, n, p, q, st, rec, rem in rows(COMP):
    ing = parse(rec, 99, n); ajoute(n, "Composant", "Composant", l, points=points_composant(int(l)), station=st, craft=ing, brut=total(ing), donne=int(q), role=". ".join(x for x in (rem, chez(n)) if x), plur=p)
for l, n, p, ou in rows(RAW): ajoute(n, "À ramasser", "Matériau", l, role=". ".join(x for x in (ou, chez(n)) if x), plur=p)
ajoute("pièce", "À ramasser", "Matériau", 1, role="Zombies et coffres. Se dépense chez les marchands de passage", plur="pièces"); out[-1]["desc"] = "La monnaie du jeu. Plus la zone est dangereuse, plus les zombies en laissent."
vus = collections.Counter(o["id"] for o in out)
assert max(vus.values()) == 1, [k for k, v in vus.items() if v > 1]
connus = {o["cle"].lower() for o in out}
for o in out:
    assert o["desc"], o["nom"]
    assert o["tag"] in ("À ramasser", "Munition") or o.get("points") or o.get("special") or o.get("plan"), o["nom"]
    for q, n in o.get("craft", []) + [i for _, x in o.get("tenue", []) for i in x]: assert n.lower() in connus, (o["nom"], n)
    if o.get("station", "À la main") != "À la main": assert o["station"].lower() in connus, o["station"]
par = collections.Counter(o["niv"] for o in out if o.get("points"))
assert all(par[n] == PAR_NIVEAU for n in range(1, 81)), par
gains = [POINTS_DEPART] + [points_niveau(n) for n in range(2, 81)]
# Le nom affiché suit l'objet Fortnite prêté (noms_fortnite.py) ; « cle » garde le nom d'origine, celui des recettes.
from noms_fortnite import NOMS, DESCRIPTIONS
for o in out:
    o["desc"] = DESCRIPTIONS.get(o["nom"], o["desc"])
    o["nom"] = NOMS.get(o["nom"], o["nom"])
f = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "site", "objets.json")
open(f, "w", encoding="utf-8").write('{"gains":' + json.dumps(gains) + ',"ages":' + json.dumps(AGES, ensure_ascii=False) + ',"objets":[\n' + ",\n".join(json.dumps(o, ensure_ascii=False, separators=(",", ":")) for o in out) + "\n]}\n")
print(len(out), collections.Counter(o["tag"] for o in out), os.path.getsize(f))
