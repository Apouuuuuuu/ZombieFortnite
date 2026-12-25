# -*- coding: utf-8 -*-
# Remplit la carte de petites scènes (scenes_liste.py), sans toucher à ce qui est déjà posé.
#   python3 tools/scenes.py /tmp/boites.json /tmp/monde  ->  tools/scenes_pose.json, que tools/editeur/poser_scenes.py pose dans l'éditeur.
# boites.json : la place prise par chaque objet du niveau, relevée dans l'éditeur (poser_scenes.py, releve()). /tmp/monde : sorti de monde.py.
# Tailles des objets : tools/scenes_mesures.json (tools/editeur/catalogue.py).
import json, math, os, random, sys, collections
import numpy as np
from scipy import ndimage
from scenes_liste import SCENES, OU, PETITS, BORDS, TAILLES
ici = os.path.dirname(os.path.abspath(__file__)); BO = json.load(open(sys.argv[1])); SRC = sys.argv[2]; M = json.load(open(os.path.join(ici, "scenes_mesures.json")))
Z = np.load(SRC + "/monde.npz"); H, DIST = Z["H"], Z["dist"]; R = json.load(open(SRC + "/monde.json"))["regions"]; random.seed(int(os.environ.get("GRAINE", 11)))
h = lambda x, y: float(ndimage.map_coordinates(H, [[x + 480], [y + 430]], order=1, mode="nearest")[0])
region = lambda x, y: min(R, key=lambda k: max(abs(x - R[k][0]) / R[k][2], abs(y - R[k][1]) / R[k][3]))
P = .5; NX, NY = int(960 / P), int(860 / P); OCC = np.zeros((NX, NY), bool)
def boite(x0, x1, y0, y1): OCC[max(0, int((x0 + 480) / P)):max(0, int(math.ceil((x1 + 480) / P))), max(0, int((y0 + 430) / P)):max(0, int(math.ceil((y1 + 430) / P)))] = True
ARBRE = ("Tree_", "Pine", "Oak", "Birch", "Willow", "_Tree"); n = 0
for c, f, x, y, z, ex, ey, ez in BO:
    if f.startswith(("Ambiance", "Reserve", "Carte/Sol", "Scenes")) or c in ("LevelBounds", "FortJumpDownLink") or z < -1500 or ex > 5000: continue
    x, y, ex, ey = x / 100, y / 100, ex / 100, ey / 100
    if any(a in c for a in ARBRE) and "Log" not in c: ex, ey = min(ex, .9), min(ey, .9)
    elif any(a in c for a in ("Bush", "Shrub", "Rock_Pile", "RockPile", "Hedge")): ex, ey = ex * .55, ey * .55
    elif "Street_Light" in c or "StreetLight" in c: ex = ey = .4
    m = .25; boite(x - ex - m, x + ex + m, y - ey - m, y + ey + m); n += 1
# Les grands volumes des bâtiments se bouchent (l'intérieur n'est pas dehors), les routes restent libres, la base aussi.
OCC = ndimage.binary_closing(OCC, iterations=3) | OCC
gx = np.arange(NX) * P - 480; gy = np.arange(NY) * P - 430; X, Y = np.meshgrid(gx, gy, indexing="ij")
D2 = ndimage.map_coordinates(DIST, [X + 480, Y + 430], order=1, mode="nearest"); H2 = ndimage.map_coordinates(H, [X + 480, Y + 430], order=1, mode="nearest"); PENTE = np.hypot(*np.gradient(ndimage.gaussian_filter(H2, 2), P))
ROUTE = D2 < .8; OCC |= (np.abs(X) < 33) & (np.abs(Y) < 33); OCC |= (np.abs(X) > 452) | (np.abs(Y) > 402)
EAU = H2 < -.25; POSES = []; faits = collections.Counter()
i_ = lambda x: int((x + 480) / P); j_ = lambda y: int((y + 430) / P)
CAISSES = [(c[1] / 100, c[2] / 100) for k in ("contenants",) for c in json.load(open(os.path.join(ici, "monde_pose.json")))[k]]
for x, y in CAISSES: boite(x - 1.3, x + 1.3, y - 1.3, y + 1.3)
def coin(nom, x, y, yaw, t):
    """La place prise au sol (x0, x1, y0, y1) et le point où poser l'objet pour que son milieu tombe en (x, y)."""
    a, b = M[nom]["min"], M[nom]["max"]
    if any(q in nom for q in ("Bush", "Grass", "RockPile", "Tree_Small", "Spooky_Tree", "RockIceChunk", "LeafPile")): t_ = .5
    else: t_ = 1
    c, s = math.cos(math.radians(yaw)), math.sin(math.radians(yaw)); mx, my = (a[0] + b[0]) / 200 * t, (a[1] + b[1]) / 200 * t; ex, ey = (b[0] - a[0]) / 200 * t * t_, (b[1] - a[1]) / 200 * t * t_
    w, l = abs(c) * ex + abs(s) * ey, abs(s) * ex + abs(c) * ey; return (x - w, x + w, y - l, y + l), (x - (c * mx - s * my), y - (s * mx + c * my))
def libre(b, seuil=.08):
    z = OCC[i_(b[0]):i_(b[1]) + 1, j_(b[2]):j_(b[3]) + 1]; return z.size and z.mean() <= seuil
def poser(nom, x, y, yaw, t, dossier, force=False):
    b, (px, py) = coin(nom, x, y, yaw, t)
    if not force and not libre(b): return False
    # L'objet se pose sur le point le plus bas de son contour, un peu enfoncé : rien ne flotte dans une pente.
    zs = [h(u, v) for u in (b[0], x, b[1]) for v in (b[2], y, b[3])]; bas, moy = min(zs), h(x, y)
    if max(zs) - bas > 1.6: return False
    z = (bas + moy) / 2 - M[nom]["min"][2] / 100 * t - .03
    boite(*b); POSES.append((nom, round(px * 100), round(py * 100), round(z * 100), round(yaw) % 360, round(t, 2), dossier)); return True
def scene(cle, cx, cy, a):
    r, L = SCENES[cle]; c, s = math.cos(math.radians(a)), math.sin(math.radians(a)); avant = len(POSES); ok = 0; q = int((r + 8) / P); z = slice(max(0, i_(cx) - q), i_(cx) + q), slice(max(0, j_(cy) - q), j_(cy) + q); garde = OCC[z].copy()
    for nom, x, y, yaw, t in L:
        n = random.choice(nom.split("|")); jx, jy = random.gauss(0, .15), random.gauss(0, .15)
        ok += poser(n, cx + c * (x + jx) - s * (y + jy), cy + s * (x + jx) + c * (y + jy), a + yaw + random.gauss(0, 6), t * random.uniform(.96, 1.06), "Scenes/" + cle)
    # Une scène trop incomplète ne ressemble à rien : on l'enlève.
    if ok < max(2, len(L) * .6): del POSES[avant:]; OCC[z] = garde; return False
    faits[cle] += 1; return True
# ---------- les scènes ----------
VOULU = int(os.environ.get("SCENES", 75)); total = 0; centres = []
for k in R:
    cx, cy, hx, hy = R[k]; poids = [(a, float(b)) for a, b in (w.split() for w in OU[k].split(","))]; quota = VOULU; essais = 0; sac = []
    while quota > 0 and essais < 40000:
        essais += 1
        if not sac: sac = [a for a, b in poids for _ in range(int(b))]; random.shuffle(sac)
        cle = sac[-1]; r = SCENES[cle][0]
        if essais % 700 == 0: sac.pop(); continue
        x, y = random.uniform(cx - hx, cx + hx), random.uniform(cy - hy, cy + hy); i, j = i_(x), j_(y)
        if not (0 < i < NX and 0 < j < NY) or region(x, y) != k: continue
        q = int(r / P); z = slice(max(0, i - q), i + q), slice(max(0, j - q), j + q)
        if OCC[z].mean() > .30 or ROUTE[z].mean() > .08 or PENTE[z].mean() > .22 or EAU[z].mean() > (.35 if cle in ("peche", "quai") else .02): continue
        if any((x - u) ** 2 + (y - v) ** 2 < (r + w + 2.5) ** 2 or c == cle and (x - u) ** 2 + (y - v) ** 2 < 45 ** 2 for u, v, w, c in centres): continue
        # La scène regarde la route la plus proche quand il y en a une à côté.
        g = np.array([DIST[min(959, int(x + 482)), int(y + 430)] - DIST[max(0, int(x + 478)), int(y + 430)], DIST[int(x + 480), min(859, int(y + 432))] - DIST[int(x + 480), max(0, int(y + 428))]])
        a = math.degrees(math.atan2(g[1], g[0])) - 90 if DIST[int(x + 480), int(y + 430)] < 25 and np.hypot(*g) > .5 else random.uniform(0, 360)
        if scene(cle, x, y, a): centres.append((x, y, r, cle)); quota -= 1; total += 1; sac.pop()
    print(k, "scènes", VOULU - quota)
# ---------- le bord des routes ----------
nb = 0
for k in R:
    L = BORDS[k].split(); cx, cy, hx, hy = R[k]; pris = []; n_ = 0
    for _ in range(9000):
        if n_ >= int(os.environ.get("BORDS", 45)): break
        x, y = random.uniform(cx - hx, cx + hx), random.uniform(cy - hy, cy + hy)
        if not (0 < i_(x) < NX - 1 and 0 < j_(y) < NY - 1): continue
        d = D2[i_(x), j_(y)]
        if not 1.2 < d < 2.6 or region(x, y) != k or any((x - u) ** 2 + (y - v) ** 2 < 11 ** 2 for u, v in pris): continue
        g = DIST[min(959, int(x + 482)), int(y + 430)] - DIST[max(0, int(x + 478)), int(y + 430)], DIST[int(x + 480), min(859, int(y + 432))] - DIST[int(x + 480), max(0, int(y + 428))]
        if poser(random.choice(L), x, y, math.degrees(math.atan2(g[1], g[0])) + 90, 1, "Scenes/bords"): pris.append((x, y)); n_ += 1; nb += 1
# ---------- entre les scènes : on vise les endroits les plus vides ----------
np_ = 0; PAR = int(os.environ.get("PETITS", 420))
for k in R:
    L = PETITS[k].split(); cx, cy, hx, hy = R[k]; m = (np.abs(X - cx) < hx) & (np.abs(Y - cy) < hy); faits_k = 0
    for tour in range(6):
        E = ndimage.distance_transform_edt(~(OCC | ROUTE | EAU | (PENTE > .6))) * P; pts = np.argwhere(m & (E > 2.4)); 
        if not len(pts): break
        for i, j in pts[np.random.default_rng(tour + 5).permutation(len(pts))[:PAR]]:
            if faits_k >= PAR: break
            if OCC[max(0, i - 4):i + 5, max(0, j - 4):j + 5].any(): continue
            x, y = float(gx[i]), float(gy[j]); n_om = random.choice(L)
            if region(x, y) == k and poser(n_om, x, y, random.uniform(0, 360), random.uniform(.85, 1.2) * TAILLES.get(n_om, 1), "Scenes/semis"): faits_k += 1; np_ += 1
json.dump(dict(chemins={n: M[n]["p"] for n in {p[0] for p in POSES}}, poses=POSES), open(os.path.join(ici, "scenes_pose.json"), "w"))
print(len(POSES), "objets,", total, "scènes,", nb, "au bord des routes,", np_, "semés,", len({p[0] for p in POSES}), "modèles différents"); print(dict(faits))
V = ndimage.distance_transform_edt(~OCC) * P; dehors = ~(ROUTE | EAU | (PENTE > .8) | (np.abs(X) > 440) | (np.abs(Y) > 390)); print("place vide autour d'un point au hasard : %.1f m en moyenne, %.1f m au pire (1 sur 100)" % (V[dehors].mean(), np.percentile(V[dehors], 99)))
