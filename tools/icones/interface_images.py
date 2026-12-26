# -*- coding: utf-8 -*-
# Découpe les planches d'interface (Images/interface, faites avec ChatGPT, voir Images/STYLE.md) en textures T_h_* à la
# taille où le jeu les affiche. Les coins gardent leur forme : seuls les bords et le milieu s'étirent (neuf morceaux).
#   python3 tools/icones/interface_images.py  ->  tools/icones/sorties_interface/T_h_*.png
import cv2, numpy as np, os, shutil
ICI = os.path.dirname(os.path.abspath(__file__)); IM = os.path.join(ICI, "..", "..", "Images", "interface"); SO = os.path.join(ICI, "sorties_interface")
shutil.rmtree(SO, ignore_errors=True); os.makedirs(SO)
def lire(n):
    o = cv2.imread(os.path.join(IM, n + ".png"), -1)
    return o if o.shape[2] == 4 else np.dstack([o, np.full(o.shape[:2], 255, np.uint8)])
def morceaux(n, lignes, colonnes):
    """Les objets d'une planche, rangés en grille, chacun détouré : ce qui flotte autour est effacé."""
    o = lire(n); H, W = o.shape[:2]; R = []
    for l in range(lignes):
        for c in range(colonnes):
            R.append(None)
    k, L, st, ce = cv2.connectedComponentsWithStats((o[..., 3] > 110).astype(np.uint8))
    gros = {}
    for i in range(1, k):
        if st[i, 4] < 250: continue
        q = min(lignes - 1, int(ce[i][1] * lignes / H)) * colonnes + min(colonnes - 1, int(ce[i][0] * colonnes / W)); gros.setdefault(q, []).append(i)
    for q, ids in gros.items():
        m = np.isin(L, ids).astype(np.uint8); m = cv2.dilate(m, np.ones((3, 3), np.uint8)); ys, xs = np.nonzero(m); y0, y1, x0, x1 = ys.min(), ys.max() + 1, xs.min(), xs.max() + 1
        p = o[y0:y1, x0:x1].copy(); p[..., 3] = np.where(m[y0:y1, x0:x1] > 0, p[..., 3], 0); R[q] = p
    return R
def taille(p, w, h):
    f = p.astype(np.float32); f[..., :3] *= f[..., 3:] / 255; r = cv2.resize(f, (w, h), interpolation=cv2.INTER_AREA if w <= p.shape[1] else cv2.INTER_CUBIC)
    a = np.clip(r[..., 3:], 0, 255); r[..., :3] = np.clip(r[..., :3] / np.maximum(a, 1) * 255, 0, 255); r[..., 3:] = a; return r.astype(np.uint8)
def neuf(p, w, h, coin, echelle):
    """coin : largeur du coin dans l'image d'origine ; echelle : sa taille à l'écran par rapport à l'origine."""
    H, W = p.shape[:2]; c = coin; d = max(2, int(round(coin * echelle))); r = np.zeros((h, w, 4), np.uint8)
    X, Y = [(0, c), (c, W - c), (W - c, W)], [(0, c), (c, H - c), (H - c, H)]; U, V = [(0, d), (d, w - d), (w - d, w)], [(0, d), (d, h - d), (h - d, h)]
    for i in range(3):
        for j in range(3): r[V[i][0]:V[i][1], U[j][0]:U[j][1]] = taille(p[Y[i][0]:Y[i][1], X[j][0]:X[j][1]], U[j][1] - U[j][0], V[i][1] - V[i][0])
    return r
faits = []
def ecrire(n, im): cv2.imwrite(os.path.join(SO, "T_h_" + n + ".png"), im); faits.append((n, im))
def trois(p, w, h, coin):
    """Les boutons ont les côtés penchés : on garde leurs deux bouts entiers, et seul le milieu s'étire."""
    H, W = p.shape[:2]; k = h / H; d = int(round(coin * k)); return np.hstack([taille(p[:, :coin], d, h), taille(p[:, coin:W - coin], w - 2 * d, h), taille(p[:, W - coin:], d, h)])
# ---- le grand panneau : 1280 x 892, le bas de sa bande de titre à 112
p = morceaux("panneau", 1, 1)[0]; p = taille(p, 1280, 860)
l = p[:, 300:900, :3].astype(int).sum((1, 2)); t = 40 + int(np.argmin(np.diff(l[40:200]))) + 1; print("bande de titre :", t)
corps = p[t:]; haut = p[:t]; haut = np.vstack([haut[:20], taille(haut[20:], 1280, 92)]); bas = np.vstack([taille(corps[:-24], 1280, 756), corps[-24:]]); ecrire("panneau", np.vstack([haut, bas]))
# ---- plaques, boutons, cartes, cases
a, b = morceaux("plaques", 2, 1); ecrire("plaque", neuf(a, 350, 132, 60, .42)); ecrire("plaque_longue", neuf(b, 486, 86, 60, .42)); ecrire("plaque_carte", neuf(a, 470, 124, 60, .42))
for n, q in zip(("jaune", "bleu", "vert", "rouge"), morceaux("boutons", 4, 1)):
    ecrire("bouton_" + n, trois(q, 340, 64, 60)); ecrire("petit_" + n, trois(q, 220, 46, 60))
    if n in ("jaune", "bleu"): ecrire("onglet_" + n, trois(q, 306, 60, 60)); ecrire("touche_" + n, trois(q, 74, 56, 60))
for n, q in zip(("", "_vert", "_bleu"), morceaux("cartes", 1, 3)):
    ecrire("carte" + n, neuf(q, 229, 310, 48, .5)); ecrire("large" + n, neuf(q, 289, 310, 48, .5)); ecrire("basse" + n, neuf(q, 172, 152, 48, .4))
    if n == "": ecrire("fiche", neuf(q, 318, 604, 48, .5))
C = morceaux("cases", 2, 2)
for n, q in zip(("case", "case_vue", "case_choisie", "case_fermee"), C): ecrire(n, neuf(q, 118, 118, 60, .3))
ecrire("cadre_heure", neuf(C[3], 330, 54, 60, .3))
# le bord blanc, que le jeu teinte à la couleur de la rareté
q = neuf(C[1], 118, 118, 60, .3); m = q[..., :3].min(2); q[..., 3] = np.minimum(q[..., 3], np.clip((m.astype(int) - 110) * 2.2, 0, 255).astype(np.uint8)); q[..., :3] = 255
g = cv2.dilate(q[..., 3], np.ones((2, 2), np.uint8)); q[..., 3] = g; ecrire("bord", q)
# ---- pictos
def picto(n, q, c=112):
    h, w = q.shape[:2]; k = c * .94 / max(h, w); r = np.zeros((c, c, 4), np.uint8); t = taille(q, int(w * k), int(h * k)); y, x = (c - t.shape[0]) // 2, (c - t.shape[1]) // 2; r[y:y + t.shape[0], x:x + t.shape[1]] = t; ecrire(n, r)
for n, q in zip("stations machines rangement defense courant confort demonter sac technos construire carte_pliee loupe".split(), morceaux("pictos", 3, 4)): picto("p_" + n, q)
for n, q in zip("soleil lune crane drapeau ecusson point".split(), morceaux("reperes", 2, 3)): picto("p_" + n, q)
pl = np.full((1400, 2000, 3), (90, 130, 90), np.uint8); x = y = ht = 0
for n, im in faits:
    h, w = im.shape[:2]
    if n == "panneau": im = taille(im, 640, 446); h, w = im.shape[:2]
    if x + w > 2000: x = 0; y += ht + 8; ht = 0
    if y + h > 1400: print("déborde", n); continue
    al = im[..., 3:] / 255; pl[y:y + h, x:x + w] = pl[y:y + h, x:x + w] * (1 - al) + im[..., :3] * al; x += w + 8; ht = max(ht, h)
cv2.imwrite("/tmp/interface.png", pl); print(len(faits), "textures")
