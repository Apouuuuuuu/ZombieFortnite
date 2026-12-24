# -*- coding: utf-8 -*-
# Dessine la grande carte : relief, couleurs, routes, bâtiments et décor des sept régions.
# Mètres de l'éditeur : X vers le nord, Y vers l'est. Lit tools/mesures.json (taille des objets Fortnite).
# Écrit <sortie>/monde.npz (relief et couleurs, pour monde_mesh.py) et <sortie>/monde.json (ce qui se pose).
import json, math, os, random, sys
import numpy as np
from scipy import ndimage
ici = os.path.dirname(os.path.abspath(__file__)); SORTIE = sys.argv[1] if len(sys.argv) > 1 else "/tmp/monde"
MES = json.load(open(os.path.join(ici, "mesures.json"))); CHE = json.load(open(os.path.join(ici, "chemins.json")))
X0, X1, Y0, Y1 = -480, 480, -430, 430; NX, NY = X1 - X0 + 1, Y1 - Y0 + 1
random.seed(7); rng = np.random.default_rng(7)
gx, gy = np.meshgrid(np.arange(X0, X1 + 1), np.arange(Y0, Y1 + 1), indexing="ij")
def bruit(taille, graine):
    r = np.random.default_rng(graine); g = r.normal(size=(NX // taille + 4, NY // taille + 4)); z = ndimage.zoom(g, taille, order=3)[:NX, :NY]; return z / z.std()
def doux(x): x = np.clip(x, 0, 1); return x * x * (3 - 2 * x)
def dedans(cx, cy, hx, hy, bord): return doux(1 - np.maximum(np.abs(gx - cx) - hx, np.abs(gy - cy) - hy) / bord)
REGIONS = {"banlieue": (0, 0, 150, 165), "centre": (0, 268, 140, 100), "marais": (-318, 0, 150, 118), "port": (-318, 268, 150, 110), "campagne": (-318, -280, 150, 120), "montagne": (0, -300, 155, 120), "militaire": (318, -280, 150, 120), "foret": (318, 0, 150, 118), "contamine": (318, 268, 150, 120)}
def region(x, y):
    return min(REGIONS, key=lambda k: max(abs(x - REGIONS[k][0]) / REGIONS[k][2], abs(y - REGIONS[k][1]) / REGIONS[k][3]))
# ---------- relief de départ ----------
H = 1.6 * bruit(60, 1) + .5 * bruit(22, 2) + 1.5
H += dedans(318, 0, 110, 90, 60) * (3 + 3.5 * bruit(45, 3))
H += dedans(-318, -280, 110, 90, 60) * (1.5 + 2.0 * bruit(55, 4))
d = np.hypot((gx - 10) / 1.25, gy + 345); H += 44 * np.exp(-(d / 62) ** 2) + dedans(0, -310, 110, 70, 60) * (7 + 2.5 * bruit(30, 5))
def plat(cx, cy, hx, hy, z, bord):
    global H
    m = dedans(cx, cy, hx, hy, bord); H = H * (1 - m) + z * m
plat(0, 0, 122, 100, 0, 40); plat(0, 0, 130, 160, 0, 30); plat(0, 268, 140, 96, 1.0, 40); plat(-300, 268, 95, 100, .8, 35); plat(318, -280, 125, 95, 3.0, 40); plat(318, 268, 120, 95, 1.5, 40)
m = dedans(-318, 0, 120, 90, 45); H = H * (1 - m) + m * (-.25 + .75 * bruit(16, 6) + .3 * bruit(40, 8))
# le lac de la forêt, la mer du port, le cratère de la zone contaminée
lac = np.hypot((gx - 352) / 1.3, gy - 38); H = np.where(lac < 45, H * doux((lac - 28) / 17) + -1.6 * (1 - doux((lac - 28) / 17)), H)
mer = doux((-398 - gx + 5 * bruit(30, 9)) / 14) * doux((gy - 120) / 40); mer = np.maximum(mer, doux((-388 - gx) / 3) * ((gy > 185) & (gy < 352))); H = H * (1 - mer) + -1.5 * mer
crat = np.hypot(gx - 392, gy - 330); H += np.where(crat < 40, -6 * doux(1 - crat / 26) + 3.5 * np.exp(-((crat - 28) / 6) ** 2), 0)
# ---------- routes ----------
ROUTES = []  # (points, largeur, sorte)
def route(pts, l=8, s="route"): ROUTES.append((pts, l, s))
for s in (-1, 1): route([(-115, s * 52), (115, s * 52)], 8, "vieille"); route([(s * 78, -52), (s * 78, 52)], 8, "vieille")
route([(115, 52), (140, 56), (148, 80), (148, 128)]); route([(-115, 52), (-140, 56), (-148, 80), (-148, 128)]); route([(115, -52), (140, -56), (148, -80), (148, -128)]); route([(-115, -52), (-140, -56), (-148, -80), (-148, -128)])
route([(-148, 128), (148, 128)]); route([(-148, -128), (148, -128)])
for y in (182, 268, 354): route([(-120, y), (120, y)], 9, "ville")
for x in (-120, -40, 40, 120): route([(x, 182), (x, 354)], 9, "ville")
route([(148, 128), (146, 155), (120, 182)]); route([(-148, 128), (-146, 155), (-120, 182)])
route([(-120, 268), (-200, 268)]); route([(-200, 268), (-300, 268), (-372, 268)], 9, "ville"); route([(-300, 172), (-300, 360)], 9, "ville"); route([(-300, 172), (-290, 130), (-255, 105), (-200, 60), (-140, 56)])
route([(120, 268), (200, 268), (300, 268)]); route([(300, 268), (300, 180), (290, 130), (250, 100), (200, 60), (140, 56)]); route([(300, 268), (300, 350)])
route([(140, -56), (200, -60), (230, -30), (270, -20), (330, -28), (400, -10), (420, 40), (400, 90), (330, 100), (290, 130)], 6, "terre")
route([(-140, -56), (-190, -50), (-220, -10), (-260, 10), (-310, -5), (-360, 20), (-420, 10)], 5, "terre"); route([(-310, -5), (-325, 45), (-300, 80), (-290, 130)], 5, "terre"); route([(-310, -5), (-320, -60), (-300, -110), (-300, -170)], 5, "terre")
route([(-148, -128), (-180, -160), (-230, -180), (-300, -185), (-400, -190)]); route([(-300, -185), (-300, -260), (-280, -330), (-300, -385)], 6, "terre"); route([(-300, -260), (-370, -270), (-430, -262)], 6, "terre"); route([(-300, -262), (-230, -262), (-190, -290)], 6, "terre")
route([(148, -128), (170, -170), (200, -215), (250, -240), (318, -240), (430, -240)]); route([(318, -240), (318, -360)]); route([(318, -360), (430, -360), (430, -240)])
route([(60, -128), (70, -170), (40, -205), (-40, -215), (-100, -235), (-110, -280), (-70, -300)], 6, "terre"); route([(40, -205), (100, -235), (120, -290), (95, -335), (60, -350)], 6, "terre")
def points(pts, pas=2.0):
    # Arrondit les virages, puis un point tous les 2 m.
    p = [np.array(q, float) for q in pts]
    for _ in range(3 if len(p) > 2 else 0):
        n = [p[0]]
        for a, b in zip(p, p[1:]): n += [a * .75 + b * .25, a * .25 + b * .75]
        p = n + [p[-1]]
    out = [p[0]]
    for a, b in zip(p, p[1:]):
        L = np.linalg.norm(b - a); k = max(1, int(round(L / pas))); out += [a + (b - a) * (i + 1) / k for i in range(k)]
    return np.array(out)
def lire(C, x, y): return ndimage.map_coordinates(C, [np.atleast_1d(np.asarray(x, float)) - X0, np.atleast_1d(np.asarray(y, float)) - Y0], order=1, mode="nearest")
AXES = [(points(p), l, s) for p, l, s in ROUTES]
dist = np.full((NX, NY), 999.0); poids = np.zeros((NX, NY)); cible = np.zeros((NX, NY)); H0 = ndimage.gaussian_filter(H, 6)
for P, l, s in AXES:
    z = lire(H0, P[:, 0], P[:, 1]); z = ndimage.gaussian_filter1d(z, 9, mode="nearest") if len(z) > 6 else z
    if s in ("terre",) : z = np.maximum(z, .35)
    if s == "vieille": z = z * 0
    masq = np.ones((NX, NY), bool); val = np.zeros((NX, NY)); ix = np.clip(np.round(P[:, 0]).astype(int) - X0, 0, NX - 1); iy = np.clip(np.round(P[:, 1]).astype(int) - Y0, 0, NY - 1)
    masq[ix, iy] = False; val[ix, iy] = z; D, (a, b) = ndimage.distance_transform_edt(masq, return_indices=True); D = D - l / 2
    w = doux(1 - (D - 3.5) / 10) + 1e-6; w2 = w ** 3; cible += w2 * val[a, b]; poids = poids + w2; dist = np.minimum(dist, D)
R = doux(1 - (dist - 3.5) / 10); H = H * (1 - R) + (cible / np.maximum(poids, 1e-9)) * R
# ---------- bâtiments ----------
POSES = []; PADS = []; occupe = dist < 1.5; murs = np.zeros((NX, NY), bool); interieurs = []
DIRS = {"S": (0, -1, 0), "N": (1, 0, 90), "E": (0, 1, 180), "O": (-1, 0, 270)}  # où regarde la façade
def bat(nom, x, y, f, marge=2.5, z=None, dossier=None):
    """Pose un bâtiment entier, milieu de la façade en (x, y)."""
    n, mi, ma = MES[nom][:3]; dx, dy, yaw = DIRS[f]; t = math.radians(yaw); c, s = round(math.cos(t)), round(math.sin(t))
    px, py = (mi[0] + ma[0]) / 200, mi[1] / 100; ox, oy = x - (c * px - s * py), y - (s * px + c * py)
    coins = [(ox + c * a / 100 - s * b / 100, oy + s * a / 100 + c * b / 100) for a in (mi[0], ma[0]) for b in (mi[1], ma[1])]
    x0, x1, y0, y1 = min(q[0] for q in coins), max(q[0] for q in coins), min(q[1] for q in coins), max(q[1] for q in coins)
    if z is None: z = float(lire(H, x + dx * 2, y + dy * 2)[0])
    global H_
    PADS.append((x0 - marge, x1 + marge, y0 - marge, y1 + marge, z)); interieurs.append((x0, x1, y0, y1, z, region((x0 + x1) / 2, (y0 + y1) / 2)))
    a, b, c2, d2 = (max(0, int(x0 - marge) - X0), int(x1 + marge) - X0 + 1, max(0, int(y0 - marge) - Y0), int(y1 + marge) - Y0 + 1)
    e, g, h, k = int(x0) - X0 + 1, int(x1) - X0, int(y0) - Y0 + 1, int(y1) - Y0; n1, n2 = int(murs[e:g, h:k].sum()), int((dist[e:g, h:k] < .3).sum())
    if n1 or n2: CHOCS.append((nom, round(x), round(y), n1, n2))
    murs[e:g, h:k] = True; occupe[a:b, c2:d2] = True
    POSES.append(["P", nom, round(ox * 100), round(oy * 100), round(z * 100), yaw, 1, dossier or f"Carte/{region(x, y)}/Batiments"])
CHOCS = []
def rangee(noms, axe, v, u0, u1, f, recul):
    """Aligne des bâtiments le long d'une rue. axe 'x' : la rue suit X à Y = v."""
    L = [(MES[n][2][0] - MES[n][1][0]) / 100 for n in noms]; jeu = (u1 - u0 - sum(L)) / (len(noms) + 1); u = u0 + jeu
    if jeu < 0: print("trop serré", noms, round(jeu, 1))
    dx, dy, _ = DIRS[f]
    for n, l in zip(noms, L):
        m = u + l / 2; u += l + jeu; bat(n, *((m, v - dy * recul) if axe == "x" else (v - dx * recul, m)), f)
# Les maisons déjà en place autour de la base restent où elles sont.
for x0, x1, y0, y1 in ((-116, 116, 58, 93), (-116, 116, -93, -58), (82, 116, -46, 46), (-116, -82, -46, 46)): PADS.append((x0, x1, y0, y1, 0)); murs[x0 - X0:x1 - X0, y0 - Y0:y1 - Y0] = True; occupe[x0 - X0:x1 - X0, y0 - Y0:y1 - Y0] = True
PP = "019_PG_PleasantPark_"; T_ = "019_PG_Tilted_"; F_ = "019_PG_Factories_"; A_ = "019_PG_Arctic_"; C_ = "CP_Cabins_"; W_ = "CP_WeepingWoods_"; G_ = "019_PG_Farmstead_"
rangee([PP + "S_House_l", PP + "M_House_y", "CP_SweatySands_M_Duplex_a", PP + "M_House_q", PP + "S_House_l", PP + "M_House_g"], "x", 128, -140, 140, "S", 9)
rangee([PP + "M_House_q", PP + "S_House_l", C_ + "S_Cottage", PP + "M_House_g", PP + "S_House_l", PP + "M_House_y"], "x", -128, -140, 55, "E", 9) if False else None
rangee([PP + "M_House_g", PP + "S_House_l", PP + "M_House_y", PP + "S_House_l"], "x", -128, -140, 45, "E", 9); bat(PP + "S_GasStation_a", 105, -137, "E")
# Centre-ville : six îlots
for x0, sud, nord in ((-120, ["CP_BlackMonday_L_CityHall_a", T_ + "M_Apartment_e"], ["019_PG_RetailRows_M_BassShop", "CP_SweatySands_M_Duplex_a", "019_PG_RetailRows_M_BassShop"]), (-40, ["CP_BlackMonday_L_PDStation_a", "CP_SweatySands_M_Apartments_a"], ["CP_ParadisePalms_L_Hotel_a", ]), (40, ["CP_ParadisePalms_M_Dealership_a", T_ + "M_Apartment_e"], [T_ + "S_ClockTower_a", "CP_NeoTilted_M_Construction_a"])):
    rangee(sud, "x", 182, x0 + 7, x0 + 73, "S", 8); rangee(nord, "x", 268, x0 + 7, x0 + 73, "E", 8)
for x0, sud, nord in ((-120, [T_ + "M_Apartment_e", "019_PG_RetailRows_M_BassShop"], [T_ + "M_Apartment_e", "CP_SweatySands_M_Apartments_a"]), (-40, ["CP_BlackMonday_XL_CorpBuilding_a"], [T_ + "M_Park_b_G"]), (40, ["CP_SweatySands_M_Apartments_a", "019_PG_RetailRows_M_BassShop"], ["CP_ParadisePalms_L_Hotel_a"])):
    rangee(sud, "x", 268, x0 + 7, x0 + 73, "S", 8); rangee(nord, "x", 354, x0 + 7, x0 + 73, "E", 8)
rangee(["CP_SweatySands_M_Skate_a"], "x", 354, -40, 40, "S", 9); rangee(["019_PG_WVillage_L_Church_A"], "x", 354, -110, -50, "S", 9); rangee([T_ + "M_Apartment_e", "CP_SweatySands_M_Duplex_a"], "x", 354, 45, 115, "S", 9)
# Port industriel
bat(F_ + "M_Factory_b", -291, 200, "O"); bat(F_ + "M_Factory_g", -291, 240, "O"); bat("CP_Dusty_M_Depot_a", -291, 300, "O"); bat("CP_Dusty_M_Depot_b", -291, 340, "O"); bat("CP_MovieSet_M_Warehouse_a", -309, 200, "N"); bat(F_ + "M_Factory_e", -309, 246, "N"); bat("CP_Dusty_M_Depot_c", -309, 296, "N"); bat("CP_JunkJunction_S_LoadingDock_a", -309, 338, "N"); bat("CP_JunkJunction_S_Garage_a", -230, 259, "E"); bat("CP_OilRig_M_RigHouse_b", -225, 277, "S")
bat("CP_Lighthouse_M_KeepersHouse_a", -348, 150, "E", z=1.2); bat("CP_CraggyCliffs_S_ClockTower_a", -372, 140, "E", z=1.2)
bat("CP_Lighthouse_S_Dock_a", -388, 215, "N", z=.6); bat("CP_Pirates_M_Dock", -388, 330, "N", z=.6) if False else None
# Marais
bat("CP_WoodHouse_S_Shack_a", -245, 25, "S", z=.7); bat("CP_WoodHouse_S_Stilt_a", -285, -20, "E", z=.5); bat("CP_WoodHouse_S_Shack_b", -345, -12, "E", z=.6); bat("CP_WoodHouse_M_Shack_a", -385, 34, "S", z=.7); bat("CP_WoodHouse_S_Stilt_b", -400, -8, "E", z=.6); bat("CP_HH_M_GrimRuins_a", -290, 40, "O", z=.6); bat("CP_HH_S_AbandonedDwelling_a", -335, 70, "N", z=.6); bat("CP_HH_S_AbandonedDwelling_a", -345, -70, "N", z=.7); bat("CP_WoodHouse_S_Shack_a", -280, -75, "O", z=.7); bat("CP_Pirates_S_Pirate_Hut_a", -430, -50, "N", z=.8)
bat("CP_WoodHouse_S_Shack_b", -420, 70, "S", z=.7); bat("CP_Pirates_M_Shop", -235, -40, "E", z=.7)
# Campagne
bat(G_ + "M_FarmHouse", -290, -215, "O"); bat(G_ + "M_Barn_a", -310, -212, "N"); bat(G_ + "S_Silo_a", -345, -205, "N"); bat(G_ + "S_Silo_a", -345, -213, "N"); bat(G_ + "S_Silo_a", -345, -221, "N"); bat(G_ + "S_Stables_a", -345, -278, "S") if False else bat(G_ + "S_Stables_a", -345, -254, "O") if False else bat(G_ + "S_Stables_a", -350, -277, "E"); bat("CP_FrenzyFarm_M_Mill_a", -410, -273, "E")
bat(G_ + "S_ShedAndField", -250, -271, "E"); bat("CP_Standalone_M_TruckStop_a", -250, -174, "S"); bat(G_ + "S_Shack_a", -275, -350, "O"); bat("019_PG_WVillage_L_Church_A", -315, -350, "N"); bat("CP_HauntedHills_M_HauntedTomb", -385, -350, "N") if False else bat("CP_HauntedHills_M_HauntedTomb", -375, -375, "N")
# Montagne gelée
bat(C_ + "M_Lodge", -45, -208, "E") if False else bat(C_ + "M_Lodge", -20, -222, "E"); bat(C_ + "S_Cottage", -62, -234, "E"); bat(C_ + "S_CozyCabin", 75, -200, "S"); bat(C_ + "M_RangerStation", 126, -262, "O"); bat(A_ + "M_Explorer_a", -118, -262, "N"); bat(A_ + "S_Outpost_d", -100, -290, "N") if False else bat(A_ + "S_Outpost_d", -101, -262, "O"); bat(A_ + "M_Explorer_b", 128, -315, "O"); bat(A_ + "S_Outpost_f", 60, -356, "E"); bat(A_ + "S_Outpost_e", -70, -306, "E"); bat(C_ + "S_CozyCabin", 25, -218, "E"); bat("019_PG_IceCastle_S_Building_a", -45, -290, "O"); bat(C_ + "S_Cottage_b", 78, -238, "N")
# Grande forêt
bat(W_ + "XL_Hotel_a", 300, -34, "E") if False else bat(W_ + "L_Center_a", 300, -36, "E"); bat(W_ + "L_Cabin_a", 250, -14, "S"); bat(C_ + "S_StiltedCabin", 410, 15, "N") if False else bat(C_ + "S_StiltedCabin", 428, 40, "O"); bat(W_ + "S_Watchtower_a", 372, -32, "E"); bat(W_ + "S_Showers_a", 262, 75, "E") if False else bat(W_ + "S_Showers_a", 330, 92, "E"); bat(C_ + "S_CozyCabin", 390, 98, "S"); bat(C_ + "S_Cottage", 212, -62, "E") if False else bat(C_ + "S_Cottage", 222, -52, "E"); bat(C_ + "M_RangerStation", 215, 85, "S") if False else bat(C_ + "M_RangerStation", 262, 100, "O") if False else bat(C_ + "S_Cottage_b", 395, -18, "E")
# Zone militaire
bat("CP_Fort_M_RuinedFortress_a", 365, -248, "E"); bat(F_ + "S_SubStation_b", 405, -249, "E"); bat("CP_Dusty_M_Depot_b", 327, -290, "O"); bat("CP_MovieSet_M_Warehouse_a", 309, -272, "N"); bat(F_ + "S_Garage_a", 309, -305, "N"); bat(F_ + "M_Factory_e", 327, -335, "O")
# Zone contaminée
bat("CP_PowerPlant_XL_Reactor_a", 309, 235, "O"); bat("CP_PowerPlant_L_Turbine_a", 291, 215, "N"); bat("CP_PowerPlant_M_Transformer_a", 291, 300, "N"); bat("CP_PowerPlant_L_Pumphouse_a", 309, 320, "O"); bat(F_ + "S_SubStation_b", 230, 277, "S"); bat(F_ + "M_Factory_b", 225, 259, "E")
print("chocs", CHOCS)
# terrasses plates sous les bâtiments
for x0, x1, y0, y1, z in PADS:
    D = np.maximum(np.maximum(x0 - gx, gx - x1), np.maximum(y0 - gy, gy - y1)); m = doux(1 - D / 9); m = np.where(dist < 1, np.minimum(m, np.where(D < 0, 1, 0)), m); H = H * (1 - m) + z * m
pad = np.zeros((NX, NY), bool)
for x0, x1, y0, y1, z in PADS: pad |= (gx > x0) & (gx < x1) & (gy > y0) & (gy < y1)
# ---------- falaises tout autour, sauf devant la mer ----------
bord = np.minimum(np.minimum(gx - X0, X1 - gx), np.minimum(gy - Y0, Y1 - gy)).astype(float) + 5 * bruit(18, 11); cote = doux((bord - 6) / 30); mur = (1 - cote) * (1 - np.clip(mer * 1.2, 0, 1)); H += mur * (30 + 9 * bruit(20, 12)); H += doux((14 - np.abs(bord - 34)) / 14) * 2 * (1 - np.clip(mer, 0, 1))
BORD = bord < 34
# ---------- couleurs ----------
def rgb(*c): return np.array(c)
herbe = rgb(.115, .215, .055); COL = np.zeros((NX, NY, 3)); v = (bruit(9, 13) * .5 + bruit(3, 14) * .5)[..., None]; COL[:] = herbe
def peindre(m, c): global COL; COL = COL * (1 - m[..., None]) + np.array(c) * m[..., None]
tache = doux(bruit(14, 15) - .4); peindre(tache * .55, (.25, .22, .09))
peindre(dedans(318, 0, 120, 95, 40), (.075, .150, .045)); peindre(dedans(318, 0, 120, 95, 40) * doux(bruit(10, 16)), (.12, .095, .045))
peindre(dedans(-318, -280, 125, 95, 40) * .8, (.27, .26, .085)); peindre(dedans(-318, 0, 135, 95, 45), (.085, .115, .045)); peindre(dedans(-318, 0, 135, 95, 45) * doux(.6 - H), (.075, .058, .032))
peindre(doux((H - 5 + bruit(12, 17)) / 5) * dedans(0, -300, 170, 130, 50), (.80, .85, .92)); peindre(dedans(0, -300, 140, 85, 40) * .75, (.80, .85, .92))
peindre(dedans(318, -280, 125, 95, 35) * .75, (.23, .20, .12)); peindre(dedans(318, 268, 125, 100, 45) * .9, (.15, .155, .075)); peindre(dedans(318, 268, 125, 100, 45) * doux(bruit(11, 18) - .5), (.18, .30, .05)); peindre(doux(1 - crat / 30), (.05, .05, .045))
peindre(dedans(0, 268, 128, 92, 5), (.215, .215, .21)); peindre(dedans(-292, 268, 90, 92, 5) * (gx < -205), (.20, .20, .195)); peindre(dedans(318, 268, 45, 70, 8) * .8, (.17, .17, .16))
for cx, cy, hx, hy in ((-80, 311, 14, 10),): peindre(dedans(cx, cy, hx, hy, 3), herbe)
sable = doux(1 - np.abs(H + .2) / .9) * np.clip(doux((-370 - gx) / 20) * (gy > 110) + (lac < 60), 0, 1); peindre(sable, (.42, .34, .19))
peindre(doux(1 - (dist - 0) / 2.5) * .7, (.19, .155, .09)); peindre(pad * .35, (.24, .22, .16))
gz = np.hypot(*np.gradient(ndimage.gaussian_filter(H, 1))); peindre(doux((gz - .75) / .5), (.19, .185, .18)); COL = np.clip(COL * (1 + .16 * v), .01, 1)
# ---------- décor ----------
Hf = lambda x, y: float(lire(H, x, y)[0]); OCC = occupe | pad; pris = {}; TAILLE = 4
def libre(x, y, r):
    i, j = int(x // TAILLE), int(y // TAILLE); k = int(r // TAILLE) + 2
    for a in range(i - k, i + k + 1):
        for b in range(j - k, j + k + 1):
            for u, w, q in pris.get((a, b), ()):
                if (u - x) ** 2 + (w - y) ** 2 < (r + q) ** 2: return False
    return True
def prendre(x, y, r): pris.setdefault((int(x // TAILLE), int(y // TAILLE)), []).append((x, y, r))
distpad = ndimage.distance_transform_edt(~pad); LIEUX = []
base = lambda x, y: abs(x) < 27 and abs(y) < 27
def objet(nom, x, y, yaw=None, e=1.0, enf=0.0, dossier="Decor", z=None):
    if nom not in CHE and not nom.startswith("SM_"): raise KeyError(nom)
    POSES.append(["O" if nom in CHE else "M", nom, round(x * 100), round(y * 100), round(((Hf(x, y) if z is None else z) - enf) * 100), round(random.uniform(0, 360) if yaw is None else yaw), round(e, 2), f"Carte/{region(x, y)}/{dossier}"])
def semer(noms, n, zone, r, marge=1.5, e=(.85, 1.25), enf=.0, dossier="Arbres", dr=2.0, dp=1.0, hmin=-.1, hmax=99, pente=.7, lieu=None, essais=12):
    """Éparpille des objets dans une zone (fonction x, y -> probabilité, ou rectangle)."""
    fait = 0
    if isinstance(zone, str): cx, cy, hx, hy = REGIONS[zone]; R_ = (cx - hx, cx + hx, cy - hy, cy + hy); pr = None
    else: R_, pr = zone if isinstance(zone[0], tuple) else (zone, None)
    for _ in range(n * essais):
        if fait >= n: break
        x, y = random.uniform(R_[0], R_[1]), random.uniform(R_[2], R_[3]); i, j = int(round(x)) - X0, int(round(y)) - Y0
        if not (3 < i < NX - 3 and 3 < j < NY - 3) or base(x, y) or dist[i, j] < dr + r * .5 or distpad[i, j] < dp + r * .5 or BORD[i, j] and bord[i, j] < 20 or not hmin < H[i, j] < hmax or gz[i, j] > pente: continue
        if pr is not None and random.random() > pr(x, y): continue
        if not libre(x, y, r): continue
        prendre(x, y, r); nom = random.choice(noms); objet(nom, x, y, None, random.uniform(*e), enf, dossier); fait += 1
        if lieu and random.random() < .5: a = random.uniform(0, 6.28); q = r + random.uniform(.6, 1.6); LIEUX.append((lieu, x + q * math.cos(a), y + q * math.sin(a)))
    return fait
PIN = ["Athena_LargePine_01", "CP_Apollo_DarkPine_01_NoSnow", "CP_Apollo_DarkPine_02_NoSnow", "CP_Apollo_PineTree_Large2_NoSnow"]; PETIT = ["CP_Apollo_PineTree_Small_NoSnow"]; FEUILLU = ["CP_Apollo_Tree_Birch_Large_NoSnow", "BP_Athena_Oak_01A_FIX", "Athena_Tree_Medium_01_", "CP_Tree_Apollo_Medium_Yellow"]; AUTOMNE = ["CP_Tree_Apollo_Medium_Orange", "CP_Tree_Apollo_Medium_Yellow", "CP_Apollo_Tree_Birch_Small_NoSnow"]
NEIGE = ["CP_Apollo_PineTree_Large2", "Athena_Tree_Pine_01_Snow"]; MAR = ["CP_Tree_Apollo_Swamp_Tree_Large_NoSnow", "CP_Tree_Apollo_Swamp_Tree_Small_NoSnow", "CP_Tree_Apollo_Willow_NoSnow", "Athena_Tree_WeepingWillow_01"]; MORT = ["CP_Spooky_Tree_01", "CP_Spooky_Tree_02", "CP_Spooky_Tree_03"]
BUI = ["Athena_Prop_Plant_Shrub_01", "Athena_Prop_Plant_Shrub_02", "Athena_Prop_Plant_Shrub_04", "Athena_Prop_Plant_Shrub_06"]; ROC = ["CP_Apollo_Natural_Rock_Pile_A", "CP_Apollo_Natural_Rock_Pile_C", "CP_Prop_RockPile_01", "CP_Prop_RockPile_03"]; ROCM = ["CP_Apollo_Natural_Rock_Pile_F_Moss", "CP_Prop_Rock_03_Moss", "CP_Prop_RockPile_01"]
VOIT = ["Apollo_StandardCar_01", "Apollo_StandardCar_Junker", "Car_KCar2_Arid_Rusted_02", "Car_Pickup_Truck_Arid_Rusted_02", "Car_KCar", "Car_Pickup", "Car_StationWagon", "Car_HotCoupe"]; TAS = ["Athena_Prop_JunkPile_01", "Athena_Prop_JunkPile_02b", "Athena_Prop_RubblePile_03", "AD_Rubble_4"]; CAISSE = ["Athena_Prop_Storage_Crate01", "Athena_Prop_Storage_Crate03", "Athena_Prop_Storage_Barrel_01", "Athena_Prop_Storage_Barrel_02", "Apollo_Farm_Pallets_02", "CP_Farm_Pallets_01"]
# Le long des rues : lampadaires, voitures abandonnées, bouches d'incendie, poubelles
def long_rue(P, l, s):
    T = np.gradient(P, axis=0); T /= np.linalg.norm(T, axis=1)[:, None]; N_ = np.stack([-T[:, 1], T[:, 0]], 1); cote = 1
    for i in range(4, len(P) - 4):
        x, y = P[i]; a = math.degrees(math.atan2(T[i, 1], T[i, 0])); ville = s in ("ville", "vieille")
        def bordure(q): return x + N_[i, 0] * q, y + N_[i, 1] * q
        if s != "terre" and i % 14 == 0:
            cote = -cote; u, w = bordure(cote * (l / 2 + 1.4)); k = int(u) - X0, int(w) - Y0
            if 0 < k[0] < NX and 0 < k[1] < NY and dist[k] > .2: objet("NeoTilted_StreetLight" if ville else "CP_Street_Light_2", u, w, a + (180 if cote > 0 else 0) + (0 if ville else (-90 if cote > 0 else -90)), dossier="Rues"); prendre(u, w, .4)
        if i % 9 == 4 and random.random() < (.42 if s != "terre" else .10):
            u, w = bordure(random.choice((-1, 1)) * random.uniform(.8, l / 2 + .3)); n = random.choice(VOIT)
            if libre(u, w, 2.2) and not base(u, w): prendre(u, w, 2.2); objet(n, u, w, a + 90 + random.gauss(0, 22), dossier="Voitures"); LIEUX.extend([("voiture", u + N_[i, 0] * 2.2, w + N_[i, 1] * 2.2), ("voiture", u - N_[i, 0] * 2.2, w - N_[i, 1] * 2.2)])
        if s != "terre" and i % 7 == 3 and random.random() < .5:
            u, w = bordure(random.choice((-1, 1)) * (l / 2 + 1.2)); n = random.choice(["FireHydrant__2", "Athena_Prop_Utility_TrashCanLarge_01", "Athena_Prop_Utility_TrashBag_01_CP", "NeoTilted_Dumpster", "NeoTilted_Bench_01", "Athena_Prop_Mailbox_02"] if ville else ["Athena_Prop_Utility_TrashBag_01_CP", "Barriers_Wood02", "Creative_Prop_Tire01", "Athena_Prop_Mailbox_01a"])
            k = int(u) - X0, int(w) - Y0
            if libre(u, w, .9) and dist[k] > .2: prendre(u, w, .9); objet(n, u, w, a + random.choice((0, 180)), dossier="Rues"); LIEUX.append(("voiture" if ville else "jardin", u + N_[i, 0] * 1.2, w + N_[i, 1] * 1.2)) if random.random() < .4 else None
for P, l, s in AXES: long_rue(P, l, s)
for x, y, a in ((60, 128, 0), (-40, 225, 90), (120, 230, 90), (-160, 268, 0), (-300, 220, 90)): objet("Car_CityBus" if y != 268 else "Car_SemiTruck_ContainerB", x, y, a + 60, dossier="Voitures") if (x, y) != (-160, 268) else objet("Car_SemiTruck_Flatbed", x, y, 20, dossier="Voitures"); prendre(x, y, 7)
# Banlieue : jardins, parc devant la base, haies et clôtures
centre_vert = (-73, 73, -45, 45)
semer(["Recreation_Park_Slide02", "Recreation_Park_Swing02_Rundown", "Picnic_Table", "Outdoor_Grill", "Picnic_Table"], 12, centre_vert, 2.5, e=(1, 1), dossier="Parc", lieu="jardin")
semer(FEUILLU + AUTOMNE, 34, centre_vert, 3.2, dr=3, lieu="foret"); semer(PIN + PETIT, 26, centre_vert, 2.4, lieu="foret"); semer(BUI + ["CP_Apollo_BigBush_Yellow"], 46, centre_vert, 1.4, e=(.6, 1.1), dossier="Buissons", lieu="foret"); semer(ROC, 14, centre_vert, 2, e=(.5, 1), dossier="Rochers", lieu="roche"); semer(["NeoTilted_Bench_01", "Tree_Log_3", "Athena_Prop_Recreation_Camp_Tent_01"], 14, centre_vert, 1.6, e=(1, 1), dossier="Parc", lieu="jardin")
semer(FEUILLU + AUTOMNE + PIN, 230, "banlieue", 2.8, lieu="foret"); semer(BUI + ["CP_Apollo_BigBush", "Hedge_Low_Rectangle"], 230, "banlieue", 1.3, e=(.6, 1.1), dp=.2, dossier="Buissons", lieu="foret"); semer(ROC, 40, "banlieue", 2, e=(.5, 1), dossier="Rochers", lieu="roche"); semer(CAISSE + TAS + ["Picnic_Table", "Outdoor_Grill", "Creative_Prop_Tire02"], 110, "banlieue", 1.6, e=(1, 1), dp=.2, dossier="Bazar", lieu="jardin")
def cloture(nom, x0, y0, x1, y1, pas, saut=.12, dossier="Clotures"):
    L = math.hypot(x1 - x0, y1 - y0); n = max(1, int(L / pas)); a = math.degrees(math.atan2(y1 - y0, x1 - x0))
    for i in range(n):
        t = (i + .5) / n; x, y = x0 + (x1 - x0) * t, y0 + (y1 - y0) * t
        if random.random() > saut and dist[int(round(x)) - X0, int(round(y)) - Y0] > 1.5 and libre(x, y, .5): objet(nom, x, y, a, dossier=dossier); prendre(x, y, .6)
for x0, x1, y0, y1, z in PADS[4:]:
    if region((x0 + x1) / 2, (y0 + y1) / 2) == "banlieue":
        dos = y1 + 3 if (y0 + y1) / 2 > 0 else y0 - 3
        cloture("Fence_Picket01", x0 - 2, dos, x1 + 2, dos, 5.12); cloture("Fence_Picket01", x0 - 2, y0, x0 - 2, y1, 5.12, .25)
# Centre-ville
semer(CAISSE + TAS + ["NeoTilted_Dumpster", "Barriers_Wood02", "Apollo_TaskForce_Barrier_01", "Athena_Prop_Utility_TrashBag_01_CP", "AD_Rubble_01"], 330, "centre", 1.5, e=(1, 1.1), dr=.4, dp=.2, dossier="Bazar", lieu="maison"); semer(VOIT, 45, "centre", 2.6, e=(1, 1), dr=.4, dp=.3, dossier="Voitures", lieu="voiture"); semer(AUTOMNE + ["CP_Apollo_Tree_Birch_Small_NoSnow"], 70, "centre", 1.8, e=(.6, .9), dr=.2, dp=.3, lieu="foret"); semer(BUI, 60, "centre", 1, e=(.7, 1), dr=.2, dp=.2, dossier="Buissons", lieu="foret")
for x in (-120, -40, 40, 120):
    for y in (182, 268, 354): objet("Prop_Sign_StreetIntersection", x + 6, y + 6, 0, dossier="Rues"); prendre(x + 6, y + 6, .5)
for x, y in ((-46, 262), (46, 274), (-126, 190), (126, 346)): objet("NeoTilted_BusStop", x, y, 0, dossier="Rues")
# Port : conteneurs empilés, grues, cargo
for i in range(4):
    for j in range(11):
        x, y = -372 + i * 13 + random.uniform(-.4, .4), 178 + j * 16.5
        if abs(y - 268) < 9 or occupe[int(x) - X0, int(y) - Y0]: continue
        for k in range(random.choice((1, 2, 2, 3))):
            if libre(x, y, 2.6) or k: objet(random.choice(["Apollo_Industrial_ShippingContainer_01", "CP_Prop_ShippingContainer_01_Closed", "SM_conteneur_bleu", "SM_conteneur_rouge"]), x, y, 90 + (0 if k == 0 else random.uniform(-4, 4)), dossier="Conteneurs", z=.8 + 2.93 * k)
        prendre(x, y, 3.4); LIEUX.append(("voiture", x + 4.6, y))
for y in (200, 262, 330): objet("SM_grue_portuaire", -380, y, 0, dossier="Port", z=.8); prendre(-380, y, 6)
objet("SM_cargo", -412, 262, 0, dossier="Port", z=-1.2)
for x, y, a in ((-396, 180, 20), (-400, 355, 100), (-396, 160, 60)): objet("Apollo_Coastal_Boat_01", x, y, a, dossier="Port", z=-.9)
semer(CAISSE + TAS + ["IND_Forklift_01", "Constr_ConcreteTube_01", "Creative_Prop_Tire01", "IND_PropaneTank_01"], 170, (-385, -205, 168, 362), 1.7, e=(1, 1.1), dr=.5, dp=.3, dossier="Bazar", lieu="voiture"); semer(["Apollo_OilRig_StorageTank_01"], 8, (-385, -205, 168, 362), 3.5, e=(1, 1.5), dossier="Port"); semer(["Car_SemiTruck_Dump", "Car_SemiTruck_Flatbed", "Car_Pickup", "Car_Constr_BackHoe"], 16, (-385, -205, 168, 362), 5, e=(1, 1), dr=.5, dossier="Voitures", lieu="voiture"); semer(PIN + FEUILLU, 60, "port", 3, hmin=.4, dr=3, lieu="foret") if False else semer(PIN + FEUILLU, 70, (-470, -170, 115, 168), 3, hmin=.3, lieu="foret"); semer(ROC, 25, (-440, -205, 115, 168), 2, dossier="Rochers", hmin=-1, lieu="roche")
for y in range(170, 366, 5): objet("Fence_Chainlink_A03", -203, y, 90, dossier="Clotures") if abs(y - 268) > 8 else None
# Marais
semer(MAR, 210, "marais", 3.6, hmin=-1, enf=.3, dp=2, lieu="foret"); semer(MORT, 80, "marais", 1.8, e=(1, 1.7), hmin=-1, lieu="foret"); semer(BUI + ["CP_Apollo_BigBush"], 170, "marais", 1.2, e=(.6, 1), hmin=-.4, dossier="Buissons", lieu="foret"); semer(["Prop_Apollo_LilyPad"], 90, "marais", 1.4, e=(.7, 1.3), hmin=-2, hmax=-.45, dossier="Buissons"); semer(["Tree_Log_1", "Tree_Log_3", "CP_Prop_Plant_Mushrooms_Yellow_Generic_2", "BP_TRV_SWA_Boat_01", "Apollo_Coastal_RowBoat_01"], 90, "marais", 1.8, hmin=-1, dossier="Bazar", lieu="marais"); semer(ROCM, 45, "marais", 1.8, hmin=-1, dossier="Rochers", lieu="roche"); semer(CAISSE + TAS, 50, "marais", 1.4, e=(1, 1), hmin=-.2, dp=.3, dossier="Bazar", lieu="maison")
# Campagne : champs de maïs, bottes de foin, cimetière
CHAMPS = [(-450, -385, -245, -205), (-395, -350, -345, -295), (-265, -200, -345, -290), (-245, -185, -245, -195), (-450, -400, -345, -290)]
for x0, x1, y0, y1 in CHAMPS:
    for x in np.arange(x0 + 5, x1 - 4, 10):
        for y in np.arange(y0 + 5, y1 - 4, 10):
            i, j = int(x) - X0, int(y) - Y0
            if dist[i, j] > 6 and distpad[i, j] > 6 and bord[i, j] > 22 and libre(x, y, 4): objet("SM_mais", x, y, random.choice((0, 180)), dossier="Champs"); prendre(x, y, 4.6); LIEUX.append(("jardin", x + 5, y + 3)) if random.random() < .4 else None
    for a, b, c, d2 in ((x0, y0, x1, y0), (x0, y1, x1, y1), (x0, y0, x0, y1), (x1, y0, x1, y1)): cloture("Fence_Rural", a, b, c, d2, 5.28, .15)
semer(["Athena_Prop_Haystack_01", "Athena_Prop_Haystack_01", "Car_Tractor", "Apollo_Farm_Scarecrow_01"], 60, "campagne", 2.2, e=(1, 1.1), dossier="Bazar", lieu="jardin"); semer(FEUILLU + AUTOMNE, 120, "campagne", 3.2, lieu="foret"); semer(BUI + ["CP_Apollo_BigBush_Yellow", "CP_Apollo_BigBush_Orange"], 170, "campagne", 1.3, e=(.6, 1.1), dossier="Buissons", lieu="foret"); semer(ROC, 45, "campagne", 2, dossier="Rochers", lieu="roche"); semer(CAISSE + TAS, 60, "campagne", 1.4, e=(1, 1), dp=.2, dossier="Bazar", lieu="maison"); semer(PIN, 60, "campagne", 2.8, lieu="foret")
for i in range(5):
    for j in range(8):
        x, y = -352 - i * 4.0, -392 + j * 3.4
        if libre(x, y, .6) and distpad[int(x) - X0, int(y) - Y0] > 1 and bord[int(x) - X0, int(y) - Y0] > 12: objet(random.choice(["CP_Halloween_GraveStone_2", "CP_Halloween_GraveStone_3", "CP_Halloween_GraveStone_4", "BP_TRV_GothicRuins_Grave_01"]), x, y, random.gauss(0, 6), dossier="Cimetiere"); prendre(x, y, 1)
# Montagne
semer(NEIGE, 300, "montagne", 2.9, e=(.8, 1.35), pente=1.1, lieu="foret"); semer(["CP_Apollo_BigBush_Snow", "CP_Apollo_PineTree_Small"], 110, "montagne", 1.6, e=(.6, 1.1), pente=1, dossier="Buissons", lieu="foret"); semer(ROC + ["CP_Prop_RockPile_05"], 110, "montagne", 2.4, e=(.8, 1.9), pente=1.6, enf=.3, dossier="Rochers", lieu="roche"); semer(["SM_pic_de_glace"], 70, "montagne", 1.8, e=(.7, 2.2), pente=1.6, enf=.2, dossier="Glace", lieu="glace"); semer(["Apollo_Winter_SnowPile_01", "Apollo_Winter_SnowPile_02"], 80, "montagne", 1.8, e=(1, 2), dp=.2, dossier="Glace"); semer(CAISSE + ["Athena_Prop_Recreation_Tent", "ArcticBase_Satellite_Dish", "Tree_Log_3"], 55, "montagne", 1.4, e=(1, 1), dp=.3, dossier="Bazar", lieu="maison")
# Grande forêt
semer(PIN, 480, "foret", 2.5, e=(.8, 1.3), lieu="foret"); semer(FEUILLU, 130, "foret", 3.4, lieu="foret"); semer(BUI + ["CP_Apollo_BigBush"], 260, "foret", 1.2, e=(.6, 1.1), dossier="Buissons", lieu="foret"); semer(ROCM + ROC, 90, "foret", 2.1, e=(.7, 1.6), dossier="Rochers", lieu="roche"); semer(["Tree_Log_1", "Tree_Log_3", "CP_Prop_Plant_Mushrooms_Yellow_Generic_2", "Athena_Prop_Recreation_Camp_Tent_01", "Athena_Prop_Recreation_Tent", "Picnic_Table"], 110, "foret", 1.8, e=(1, 1.2), dossier="Bazar", lieu="jardin"); semer(["Apollo_Coastal_RowBoat_01"], 4, (305, 400, 5, 75), 2, hmin=-1.2, hmax=.2, dossier="Bazar")
# Zone militaire : clôture, miradors, hangars, tentes, piste
for x0, y0, x1, y1 in ((205, -385, 455, -385), (455, -385, 455, -190), (455, -190, 205, -190), (205, -190, 205, -385)): cloture("Fence_Chainlink_A01_BarbedWire_Tarp", x0, y0, x1, y1, 5.2, .06)
def maison_a_nous(nom, x, y, a, hx, hy, r):
    global OCC
    objet(nom, x, y, a, dossier="Batiments", z=Hf(x, y)); prendre(x, y, r); pris.setdefault((int(x // 4), int(y // 4)), []); LIEUX.extend([("militaire", x + random.uniform(-hx, hx) * .6, y + random.uniform(-hy, hy) * .6) for _ in range(4)])
for x, y, a in ((225, -265, 0), (225, -300, 0), (225, -335, 0)): maison_a_nous("SM_hangar", x, y, a, 9, 9, 13)
for x, y in ((210, -378), (330, -378), (448, -378), (448, -285), (448, -198), (330, -198), (212, -198), (212, -245)): maison_a_nous("SM_mirador", x, y, random.choice((0, 90, 180, 270)), .1, .1, 3)
for x, y, a in ((270, -262, 0), (270, -345, 90), (400, -300, 0), (380, -345, 180)): maison_a_nous("SM_bunker", x, y, a, 3, 3, 7)
for i in range(3):
    for j in range(3): maison_a_nous("SM_tente_militaire", 355 + i * 13, -290 - j * 11, 0, 2.5, 2, 5)
objet("Prop_HelicopterBlack", 400, -330, 30, dossier="Voitures"); prendre(400, -330, 9)
semer(["SM_sacs_de_sable", "SM_sacs_de_sable", "SM_herisson", "SM_mur_beton", "SM_mur_beton", "IND_BarbedWire_01", "Athena_Prop_Military_Crate", "MilitaryBase_Crate_01", "MilitaryBase_Metal_Crate_01"], 210, (210, 450, -380, -195), 1.8, e=(1, 1.1), dr=.6, dp=.5, dossier="Bazar", lieu="militaire"); semer(["BP_Oak_Prop_CommsTower_02", "MilitaryBase_Satellite_Dish_01", "BP_Oak_Prop_Tower_Radio"], 9, (215, 445, -375, -200), 3, e=(1, 1), dossier="Bazar"); semer(["Car_Pickup_Truck_Arid_Rusted_02", "Car_SemiTruck_Dump", "Car_SemiTruck_Flatbed"], 12, (215, 445, -375, -200), 4.5, e=(1, 1), dr=.5, dossier="Voitures", lieu="militaire"); semer(PIN + MORT, 90, "militaire", 2.8, dr=3, dp=3, lieu="foret") if False else semer(MORT + PIN, 80, "militaire", 2.6, e=(.8, 1.3), dr=3, dp=2, lieu="foret"); semer(ROC, 40, "militaire", 2, dossier="Rochers", lieu="roche")
# Zone contaminée
semer(MORT, 200, "contamine", 1.9, e=(1.2, 2.2), lieu="foret"); semer(["SM_cristal_toxique"], 90, "contamine", 1.5, e=(.7, 1.9), dossier="Cristaux", lieu="toxique"); semer(["SM_baril_toxique", "SM_baril_toxique", "Athena_Prop_RubblePile_03", "AD_Rubble_01", "AD_Rubble_4", "Athena_Prop_JunkPile_02b", "Constr_ConcreteTube_01", "Barriers_Wood01"], 190, "contamine", 1.8, e=(1, 1.2), dr=.6, dp=.4, dossier="Bazar", lieu="toxique"); semer(["Prop_Meteor_Rocks_01", "Prop_Meteor_Rocks_03"] + ROC, 70, "contamine", 1.8, e=(1, 2.2), dossier="Rochers", lieu="roche"); semer(["Apollo_StandardCar_Junker", "Car_KCar2_Arid_Rusted_02"], 14, "contamine", 3, e=(1, 1), dr=.5, dossier="Voitures", lieu="voiture")
for x0, y0, x1, y1 in ((205, 175, 435, 175), (205, 175, 205, 375)): cloture("CP_Fence_Chainlink_A01", x0, y0, x1, y1, 5.3, .25)
for i in range(4): a = i * 1.57; objet("SM_baril_toxique", 392 + 5 * math.cos(a), 330 + 5 * math.sin(a), dossier="Bazar")
objet("SM_cristal_toxique", 392, 330, 0, 4.5, .5, "Cristaux")
# Entre les régions : une forêt claire partout où il reste de la place
partout = (X0 + 25, X1 - 25, Y0 + 25, Y1 - 25)
semer(PIN + FEUILLU, 420, (partout, lambda x, y: 0 if region(x, y) in ("montagne", "contamine", "militaire", "centre", "port", "marais") else 1), 3.4, hmin=.1, lieu="foret"); semer(BUI, 260, (partout, lambda x, y: 0 if region(x, y) in ("montagne", "contamine") else 1), 1.4, e=(.6, 1.1), hmin=.1, dossier="Buissons", lieu="foret"); semer(["CP_Billboard_02"], 10, (partout, lambda x, y: 1 if 5 < dist[int(x) - X0, int(y) - Y0] < 9 else 0), 3, e=(1, 1), dossier="Bazar", essais=400)
# ---------- sortie ----------
os.makedirs(SORTIE, exist_ok=True); np.savez_compressed(SORTIE + "/monde.npz", H=H.astype(np.float32), COL=COL.astype(np.float32), dist=dist.astype(np.float32), pad=pad, occ=OCC, gz=gz.astype(np.float32), bord=bord.astype(np.float32))
json.dump({"poses": POSES, "lieux": [(k, round(x, 1), round(y, 1)) for k, x, y in LIEUX], "interieurs": interieurs, "axes": [(P.tolist(), l, s) for P, l, s in AXES], "regions": REGIONS}, open(SORTIE + "/monde.json", "w"), default=float)
import collections
print(len(POSES), "objets,", sum(MES[p[1]][0] if p[0] == "P" else 1 for p in POSES), "acteurs"); print(collections.Counter(p[7].split("/")[1] for p in POSES)); print(collections.Counter(k for k, _, _ in LIEUX))
