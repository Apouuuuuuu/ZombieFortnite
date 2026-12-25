# -*- coding: utf-8 -*-
# Remplace les derniers modèles à nous (relevé : tools/mes_modeles.json) par des objets Fortnite : maïs, cristaux, conteneurs, grues, hangars...
#   python3 tools/remplacer.py  ->  tools/remplacer_pose.json, même format que scenes_pose.json (poser_scenes.py le pose dans l'éditeur).
import json, math, os, random
ici = os.path.dirname(os.path.abspath(__file__)); random.seed(5)
lire = lambda n: json.load(open(os.path.join(ici, n), encoding="utf-8"))
MES = lire("mes_modeles.json"); M = lire("scenes_mesures.json"); F = lire("formes_pose.json"); poses, chemins = [], {}
def pose(nom, cx, cy, bas, yaw, e, dossier):
    """Le milieu de l'objet tombe en (cx, cy), son dessous à la hauteur « bas » (en cm). e : un nombre, ou trois."""
    e3 = e if isinstance(e, (list, tuple)) else (e, e, e); a, b = M[nom]["min"], M[nom]["max"]; c, s = math.cos(math.radians(yaw)), math.sin(math.radians(yaw))
    mx, my = (a[0] + b[0]) / 2 * e3[0], (a[1] + b[1]) / 2 * e3[1]; chemins[nom] = M[nom]["p"]
    poses.append((nom, round(cx - (c * mx - s * my)), round(cy - (s * mx + c * my)), round(bas - a[2] * e3[2]), round(yaw, 1), [round(v, 3) for v in e3] if isinstance(e, (list, tuple)) else round(e, 3), dossier))
def brut(nom, x, y, z, yaw, dossier): chemins[nom] = M[nom]["p"]; poses.append((nom, round(x), round(y), round(z), yaw, 1, dossier))
def piece(k, x, y, z, tour, dossier):
    """Une pièce de construction, posée comme dans objets.verse : (x, y) est le milieu de la case ou du bord."""
    g = F["formes"][k]; ch = F["fiches"][g["rang"]]; nom = "k_" + k; chemins[nom] = ch
    a = math.radians(tour + 90 * g["quart"]); fx, fl, lx, ll = math.cos(a), math.sin(a), -math.sin(a), math.cos(a)
    poses.append((nom, round(x + fx * g["avant"] + lx * g["gauche"]), round(y - (fl * g["avant"] + ll * g["gauche"])), round(z + g["haut"]), -(tour + 90 * g["quart"]), 1, dossier))
C, E = 512, 384
def batiment(cx, cy, z, nx, ny, etages, mur, sol, dossier, ouvert=(), autre=None, toit=True, bas=False, yaw90=False):
    """Une boîte de nx sur ny cases. ouvert : {(côté, rang, étage)} laissés vides ; autre(côté, rang, étage) : une autre pièce."""
    x0, y0 = cx - nx * C / 2, cy - ny * C / 2
    for e in range(etages + (1 if toit else 0)):
        if e or bas:
            for i in range(nx):
                for j in range(ny): piece(sol, x0 + (i + .5) * C, y0 + (j + .5) * C, z + e * E, 0, dossier)
        if e == etages: break
        for cote, n in (("x-", ny), ("x+", ny), ("y-", nx), ("y+", nx)):
            for r in range(n):
                if (cote, r, e) in ouvert: continue
                k = (autre and autre(cote, r, e)) or mur; t = {"x-": 90, "x+": 270, "y-": 0, "y+": 180}[cote]
                if cote[0] == "x": piece(k, x0 + (nx * C if cote == "x+" else 0), y0 + (r + .5) * C, z + e * E, t, dossier)
                else: piece(k, x0 + (r + .5) * C, y0 + (ny * C if cote == "y+" else 0), z + e * E, t, dossier)
miradors = 0
for n, x, y, z, pi, yaw, ro, e, ez, dos, a, b in MES:
    c, s = math.cos(math.radians(yaw)), math.sin(math.radians(yaw)); mx, my = (a[0] + b[0]) / 2 * e, (a[1] + b[1]) / 2 * e
    cx, cy, bas = x + c * mx - s * my, y + s * mx + c * my, z + a[2] * ez; d = "Carte/Fortnite/" + n[3:]
    if n == "SM_sacs_de_sable": pose("Apollo_Fortified_Sandbag_03", cx, cy, z - 4, yaw, e, d)
    elif n == "SM_conteneur_rouge": pose("Apollo_Industrial_ShippingContainer_01", cx, cy, bas, yaw, 1, d)
    elif n == "SM_conteneur_bleu": pose("CP_Prop_ShippingContainer_01_Closed", cx, cy, bas, yaw, 1, d)
    elif n == "SM_mais":
        for i in (-1, 1):
            for j in (-1, 1): pose(random.choice(("Creative_CornField_Rectangle", "Creative_CornField_Rectangle", "CornField_Rectangle")), cx + i * 260, cy + j * 260, z - 6 - (36 if 0 else 0), random.choice((0, 180)), (.78, 1.14, random.uniform(.62, .74)), d)
    elif n == "SM_cristal_toxique": pose(random.choice(("CP_Props_Crystal_02_Rainbow",) * 3 + ("CP_Props_Crystal_02_Black",)), cx, cy, z - 18, yaw, 1.35 * e, d)
    elif n == "SM_pic_de_glace": pose("BP_Hera_EchoFrost_RockIceChunk_Med_A", cx, cy, z - 130 * e, yaw, .47 * e, d)
    elif n == "SM_baril_toxique":
        pose("Apollo_OilDrum_Barrel_01", cx - 34 * c, cy - 34 * s, z - 2, yaw, 1, d); pose("Apollo_OilDrum_Barrel_02", cx + 42 * c + 12 * s, cy + 42 * s - 12 * c, z - 2, yaw + 70, 1, d)
    elif n == "SM_mur_beton": pose("Apollo_TaskForce_Barrier_01", cx, cy, z - 4, yaw, 1.32 * e, d)
    elif n == "SM_herisson": pose("IND_BarbedWire_01", cx, cy, z - 4, yaw, .8 * e, d)
    elif n == "SM_tente_militaire": pose("Apollo_Hightower_HC_Tent_02", cx, cy, z - 6, 90, 1.3, d)
    elif n == "SM_mirador":
        miradors += 1
        if miradors % 2: pose("Apollo_Hightower_HC_Antenna_01", cx, cy, z - 6, yaw, 1.1, d); pose("Apollo_Fortified_Sandbag_03", cx + 260, cy, z - 4, 90, 1, d); pose("Apollo_Fortified_Sandbag_03", cx, cy + 270, z - 4, 0, 1, d)
        else: batiment(cx, cy, z - 6, 1, 1, 2, "mur_blinde", "sol_blinde", d, autre=lambda k, r, et: ("encadrement_blinde" if k == "y-" else None) if et == 0 else "fenetre_blinde"); piece("escalier_blinde", cx, cy, z - 6, 0, d) if 0 else None
    elif n == "SM_bunker":
        batiment(cx, cy, z - 4, 2, 2, 1, "mur_blinde", "sol_blinde", d, autre=lambda k, r, et: "encadrement_blinde" if (k, r) in (("y-", 0), ("y+", 1)) else "fenetre_blinde" if (k, r) == ("x+", 1) else None, bas=True)
        for i in (-1, 1): pose("Apollo_Fortified_Sandbag_03", cx + i * 250, cy - 512 + 60, z + E, 0, 1, d)
        pose("Apollo_Fortified_Sandbag_03", cx - 440, cy - 720, z - 4, 90, 1, d)
    elif n == "SM_hangar":
        batiment(cx, cy, z - 4, 4, 4, 2, "mur_metal", "sol_metal", d, ouvert={(k, r, et) for k in ("x+",) for r in (1, 2) for et in (0, 1)} | {("x-", 1, 0)}, autre=lambda k, r, et: "fenetre_metal" if et == 1 and k[0] == "y" and r % 2 else None)
    elif n == "SM_grue_portuaire":
        brut("Neo_Crane_Base", x, y, z - 5, 0, d)
        for i in range(3): brut("Neo_Crane_Vertical", x, y, z - 5 + E * (i + 1), 0, d)
        brut("Neo_Crane_Pivot", x, y, z - 5 + E * 4, 0, d); brut("Neo_Crane_Cabin", x, y, z - 5 + E * 4 + 255, 180 + random.uniform(-25, 25), d)
    elif n == "SM_cargo":
        # Une barge à quai (3 cases sur 12), sa cabine de deux étages, ses conteneurs, et un sous-marin derrière.
        px, py, pz = -38900 - 1.5 * C, 26200 + 1.2 * C, 88; d = "Carte/Fortnite/barge"
        batiment(px, py, pz - E, 3, 12, 1, "mur_metal", "sol_metal", d)
        batiment(px, py + 4.5 * C, pz, 3, 2, 2, "mur_acier", "sol_acier", d, autre=lambda k, r, et: ("encadrement_acier" if (k, r) == ("y-", 1) else None) if et == 0 else "fenetre_acier")
        for i, j, h in [(-1, 0, 0), (-1, 0, 1), (0, 0, 0), (1, 0, 0), (-1, 1, 0), (1, 1, 0), (1, 1, 1), (-1, 2, 0), (0, 2, 0), (0, 2, 1)]:
            pose("Apollo_Industrial_ShippingContainer_01" if (i + j + h) % 2 else "CP_Prop_ShippingContainer_01_Closed", px + i * 330, py - 4.6 * C + j * 760, pz + 4 + h * 291, 90 + random.uniform(-2, 2), 1, d)
        pose("ArcticBase_Submarine", -41600, 24600, -190, 82, 1, "Carte/Fortnite/sous_marin")
json.dump({"chemins": chemins, "poses": poses}, open(os.path.join(ici, "remplacer_pose.json"), "w"), separators=(",", ":"))
import collections; print(len(poses), "objets,", len(chemins), "modèles"); print(collections.Counter(p[0] for p in poses).most_common(40))
