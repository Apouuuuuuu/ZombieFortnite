# -*- coding: utf-8 -*-
# Les photos d'objets Fortnite prises dans l'éditeur (tools/editeur/photos.py) deviennent les images du menu Construire :
# on enlève le ciel (l'image sans l'objet), on recadre, on réduit à 128 px, et on écrit icones_pieces.verse.
#   python3 tools/icones/photos.py <dossier des photos>  ->  tools/icones/sorties_pieces/T_m_<id>.png
import json, os, re, sys
import cv2, numpy as np
ICI = os.path.dirname(os.path.abspath(__file__)); R = os.path.join(ICI, "..", ".."); DO = sys.argv[1]; SO = os.path.join(ICI, "sorties_pieces"); os.makedirs(SO, exist_ok=True)
F = json.load(open(os.path.join(R, "tools", "formes_pose.json"), encoding="utf-8"))["formes"]; faits, vides = [], []
TRANSPARENTS = ['torche_murale', 'lampe', 'barricade_en_metal']
for f in os.listdir(SO): os.remove(os.path.join(SO, f))
for n in F:
    p = os.path.join(DO, n + ".png")
    if n.startswith(("x_", "p_")) or not os.path.exists(p): continue
    a = cv2.imread(p); b = cv2.imread(os.path.join(DO, n + "_ciel.png")); d = np.abs(a.astype(np.int16) - b).max(2).astype(np.uint8)
    m = (cv2.GaussianBlur(d, (3, 3), 0) > 14).astype(np.uint8)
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
        if st[i, 4] < 60: m[L == i] = 1
    ys, xs = np.nonzero(m)
    if len(xs) < 400: vides.append(n); continue
    x0, x1, y0, y1 = xs.min(), xs.max() + 1, ys.min(), ys.max() + 1; c = max(x1 - x0, y1 - y0) * 1.06; cx, cy = (x0 + x1) / 2, (y0 + y1) / 2
    al = cv2.GaussianBlur(cv2.erode(m, np.ones((3, 3), np.uint8)) * 255, (3, 3), 0); im = np.dstack([a, al])
    # Un peu plus de lumière : ces images sont petites et posées sur un fond sombre.
    v = a[m > 0].mean(); g = np.clip(118 / max(v, 30), .9, 1.75); im[..., :3] = np.clip(255 * (a / 255.0) ** (1 / max(1, g ** .8)) , 0, 255).astype(np.uint8)
    T = np.float32([[128 / c, 0, 64 - cx * 128 / c], [0, 128 / c, 64 - cy * 128 / c]]); pre = im.astype(np.float32); pre[..., :3] *= pre[..., 3:] / 255
    n2 = 512; T2 = T * (n2 / 128); g2 = cv2.warpAffine(pre, T2, (n2, n2), flags=cv2.INTER_CUBIC); o = cv2.resize(g2, (128, 128), interpolation=cv2.INTER_AREA); al = np.clip(o[..., 3:], 0, 255); o[..., :3] = np.clip(o[..., :3] / np.maximum(al, 1) * 255, 0, 255); o[..., 3:] = al
    cv2.imwrite(os.path.join(SO, "T_m_" + n + ".png"), o.astype(np.uint8)); faits.append(n)
s = '# Généré par tools/icones/photos.py : la photo de l\'objet Fortnite de chaque pièce de la base. Ne pas modifier à la main.\n\nusing { /Verse.org/Assets }\n\nIconePiece(Id:string)<transacts><decides>:texture =\n    Aucune:[]texture = array{}\n    case (Id):\n'
s += "".join(f'        "{n}" => Icones.T_m_{n}\n' for n in faits) + "        _ => Aucune[0]\n"
open(os.path.join(R, "uefn", "Content", "icones_pieces.verse"), "w", encoding="utf-8").write(s)
q = [cv2.imread(os.path.join(SO, "T_m_" + n + ".png"), -1) for n in faits]; W = 18; H = -(-len(q) // W); pl = np.full((H * 130, W * 130, 3), (56, 46, 38), np.uint8)
for i, o in enumerate(q):
    y, x = i // W * 130, i % W * 130; al = o[..., 3:] / 255.0; pl[y:y + 128, x:x + 128] = (o[..., :3] * al + pl[y:y + 128, x:x + 128] * (1 - al)).astype(np.uint8)
cv2.imwrite("/tmp/planche.png", pl); print(len(faits), "images", "vides :", vides)
