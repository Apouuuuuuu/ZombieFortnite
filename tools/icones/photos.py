# -*- coding: utf-8 -*-
# Les photos d'objets Fortnite prises dans l'éditeur (tools/editeur/photos.py) deviennent les images du menu Construire :
# on enlève le ciel (l'image sans l'objet), on recadre, on réduit à 128 px, et on écrit icones_pieces.verse.
#   python3 tools/icones/photos.py <dossier des photos>  ->  tools/icones/sorties_pieces/T_m_<id>.png
import json, os, re, sys
import cv2, numpy as np
ICI = os.path.dirname(os.path.abspath(__file__)); R = os.path.join(ICI, "..", ".."); DO = sys.argv[1]; SO = os.path.join(ICI, "sorties_pieces"); os.makedirs(SO, exist_ok=True)
F = json.load(open(os.path.join(R, "tools", "formes_pose.json"), encoding="utf-8"))["formes"]; faits, vides = [], []
TRANSPARENTS = ['torche_murale', 'lampe', 'barricade_en_metal']
for n in F:
    p = os.path.join(DO, n + ".png")
    if n.startswith(("x_", "p_")) or not os.path.exists(p): continue
    a = cv2.imread(p); b = cv2.imread(os.path.join(DO, n + "_ciel.png"))
    # L'exposition de l'éditeur bouge entre les deux clichés : on ramène le ciel seul aux teintes de l'autre, d'après les bords.
    H0, L0 = a.shape[:2]; yy, xx = np.ogrid[:H0, :L0]; bord = (yy - H0 / 2) ** 2 + (xx - L0 / 2) ** 2 > (.38 * L0 / 2) ** 2
    for c0 in range(3):
        u, w = b[..., c0][bord], a[..., c0][bord]; niv = [x for x in range(256) if (u == x).sum() > 40]
        if len(niv) > 3: b[..., c0] = np.interp(np.arange(256), niv, [np.median(w[u == x]) for x in niv]).astype(np.uint8)[b[..., c0]]
    d = np.abs(a.astype(np.int16) - b).max(2).astype(np.uint8)
    m = (cv2.GaussianBlur(d, (3, 3), 0) > 14).astype(np.uint8)
    # L'objet tient dans le milieu de l'image : ce qui bouge autour (la mer, les nuages) n'est pas lui.
    H0, L0 = m.shape; yy, xx = np.ogrid[:H0, :L0]; m[(yy - H0 / 2) ** 2 + (xx - L0 / 2) ** 2 > (.34 * L0 / 2) ** 2] = 0
    # Mer et nuages sont d'un bleu vif qu'aucun mur n'a.
    if re.match('mur_|sol_|fenetre_|encadrement_|escalier_|toit_|porte_en|sas_|portail', n) and 'peint' not in n:
        z = a.astype(np.int16); m[(z[..., 0] - z[..., 2] > 62) & (z[..., 0] > 1.45 * z[..., 2] + 20)] = 0; m = cv2.morphologyEx(m, cv2.MORPH_OPEN, np.ones((3, 3), np.uint8))
    if n in TRANSPARENTS:
        # Halo de lumière ou grillage : ce qui a la teinte du ciel est du ciel.
        ca, cb = a / (a.sum(2, keepdims=True) + 1.0), b / (b.sum(2, keepdims=True) + 1.0); m[np.abs(ca - cb).max(2) < .13] = 0
    m = cv2.morphologyEx(m, cv2.MORPH_CLOSE, np.ones((5, 5), np.uint8))
    # Les trous minuscules se bouchent, les poussières s'en vont.
    k, L, st, _ = cv2.connectedComponentsWithStats(m); gros = st[1:, 4].max() if k > 1 else 0
    for i in range(1, k):
        if st[i, 4] < max(30, gros * .004): m[L == i] = 0
    k, L, st, _ = cv2.connectedComponentsWithStats(1 - m)
    for i in range(1, k):
        if st[i, 4] < (gros * .05 if n in ('encadrement_acier', 'sas_blinde') else 60): m[L == i] = 1
    ys, xs = np.nonzero(m)
    if len(xs) < 400: vides.append(n); continue
    x0, x1, y0, y1 = xs.min(), xs.max() + 1, ys.min(), ys.max() + 1; c = max(x1 - x0, y1 - y0) * 1.06; cx, cy = (x0 + x1) / 2, (y0 + y1) / 2
    al = cv2.GaussianBlur(cv2.erode(m, np.ones((3, 3), np.uint8)) * 255, (3, 3), 0); im = np.dstack([a, al])
    # Un peu plus de lumière : ces images sont petites et posées sur un fond sombre.
    v = a[m > 0].mean(); g = np.clip(118 / max(v, 30), .9, 1.75); im[..., :3] = np.clip(255 * (a / 255.0) ** (1 / max(1, g ** .8)) , 0, 255).astype(np.uint8)
    T = np.float32([[128 / c, 0, 64 - cx * 128 / c], [0, 128 / c, 64 - cy * 128 / c]]); pre = im.astype(np.float32); pre[..., :3] *= pre[..., 3:] / 255
    n2 = 512; T2 = T * (n2 / 128); g2 = cv2.warpAffine(pre, T2, (n2, n2), flags=cv2.INTER_CUBIC); o = cv2.resize(g2, (128, 128), interpolation=cv2.INTER_AREA); al = np.clip(o[..., 3:], 0, 255); o[..., :3] = np.clip(o[..., :3] / np.maximum(al, 1) * 255, 0, 255); o[..., 3:] = al
    cv2.imwrite(os.path.join(SO, "T_m_" + n + ".png"), o.astype(np.uint8)); faits.append(n)
# Les pièces dont la photo n'a pas été refaite gardent leur image.
faits = [n for n in F if os.path.exists(os.path.join(SO, 'T_m_' + n + '.png'))]
s = '# Généré par tools/icones/photos.py : la photo de l\'objet Fortnite de chaque pièce de la base. Ne pas modifier à la main.\n\nusing { /Verse.org/Assets }\n\nIconePiece(Id:string)<transacts><decides>:texture =\n    Aucune:[]texture = array{}\n    case (Id):\n'
ECH = dict([("forge", "chaudron_d_huile"), ("mine", "mine_a_fragmentation"), ("nid_de_drones", "drone_de_surveillance")]); ECH.update({v: k for k, v in list(ECH.items())})
s += "".join(f'        "{n}" => Icones.T_m_{ECH.get(n, n)}\n' for n in faits) + "        _ => Aucune[0]\n"
open(os.path.join(R, "uefn", "Content", "icones_pieces.verse"), "w", encoding="utf-8").write(s)
q = [cv2.imread(os.path.join(SO, "T_m_" + n + ".png"), -1) for n in faits]; W = 18; H = -(-len(q) // W); pl = np.full((H * 130, W * 130, 3), (56, 46, 38), np.uint8)
for i, o in enumerate(q):
    y, x = i // W * 130, i % W * 130; al = o[..., 3:] / 255.0; pl[y:y + 128, x:x + 128] = (o[..., :3] * al + pl[y:y + 128, x:x + 128] * (1 - al)).astype(np.uint8)
cv2.imwrite("/tmp/planche.png", pl); print(len(faits), "images", "vides :", vides)
