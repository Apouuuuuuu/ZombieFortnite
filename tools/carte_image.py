# -*- coding: utf-8 -*-
# Dessine la carte vue du ciel pour la page « Carte » du menu : terrain, eau, routes, bâtiments, arbres (relevé boites.json).
#   python3 tools/carte_image.py /tmp/boites.json /tmp/monde  ->  tools/carte_monde.png (1024 x 1024 pour 860 m de large sur 960 m de haut, le nord en haut)
import json, math, os, sys
import numpy as np, cairocffi as cairo
from scipy import ndimage
ici = os.path.dirname(os.path.abspath(__file__)); BO = json.load(open(sys.argv[1])); Z = np.load(sys.argv[2] + "/monde.npz"); H, COL, DIST = Z["H"], Z["COL"], Z["dist"]
N = 1024; X = 480 - (np.arange(N) + .5) / N * 960; Y = -430 + (np.arange(N) + .5) / N * 860; GX, GY = np.meshgrid(X, Y, indexing="ij"); co = [GX + 480, GY + 430]
h = ndimage.map_coordinates(H, co, order=1, mode="nearest"); d = ndimage.map_coordinates(DIST, co, order=1, mode="nearest"); c = np.stack([ndimage.map_coordinates(COL[..., k], co, order=1, mode="nearest") for k in range(3)], -1)
c = np.clip(c, 0, 1) ** (1 / 2.2) * 1.05
gx, gy = np.gradient(ndimage.gaussian_filter(h, 1.2)); ombre = np.clip(1 + (gx - gy) * .16, .55, 1.4)[..., None]; c = np.clip(c * ombre, 0, 1)
eau = np.clip((-h - .15) / .5, 0, 1)[..., None]; fond = np.array([.16, .47, .66]) * np.clip(1 + h / 18, .72, 1)[..., None]; c = c * (1 - eau) + fond * eau
bordure = np.clip(1 - np.abs(h + .2) / .18, 0, 1)[..., None] * .5; c = c * (1 - bordure) + np.array([.93, .88, .7]) * bordure
sur = (h > -.2)[..., None]; trot = np.clip((1.6 - d) / .6, 0, 1)[..., None] * sur; route = np.clip((-.2 - d) / .8, 0, 1)[..., None] * sur
c = c * (1 - trot) + np.array([.78, .77, .74]) * trot; c = c * (1 - route) + np.array([.36, .37, .41]) * route
im = np.zeros((N, N, 4), np.uint8); im[..., 2::-1] = (np.clip(c, 0, 1) * 255).astype(np.uint8); im[..., 3] = 255
s = cairo.ImageSurface.create_for_data(bytearray(im.tobytes()), cairo.FORMAT_ARGB32, N, N); q = cairo.Context(s); px = lambda x, y: ((y / 100 + 430) / 860 * N, (480 - x / 100) / 960 * N); K = N / 86000.0, N / 96000.0
ARBRE = ("Tree_", "Pine", "Oak", "Birch", "Willow", "_Tree"); T = {"toit": [], "arbre": [], "petit": []}
for n, f, x, y, z, ex, ey, ez in BO:
    if f.startswith(("Ambiance", "Reserve", "Carte/Sol")) or z < -500 or z > 9000 or ex > 3500 or n in ("LevelBounds", "FortJumpDownLink", "FortPlaysetRoot", "Neo_Crane_Cabin_C"): continue
    arbre = any(a in n for a in ARBRE) and "Log" not in n and "Trim" not in n
    if arbre: T["arbre"].append((z + ez, n, x, y, min(ex, ey)))
    elif max(ex, ey) > 60: T["toit" if min(ex, ey) > 100 or ("Roof" in n or "Wall" in n) else "petit"].append((z + ez, n, x, y, ex, ey))
for z, n, x, y, ex, ey in sorted(T["petit"]):
    a, b = px(x, y); q.rectangle(a - ey * K[0], b - ex * K[1], 2 * ey * K[0], 2 * ex * K[1]); g = .42 + (hash(n) % 7) * .05; q.set_source_rgba(g, g * .93, g * .82, .75); q.fill()
def teinte(n):
    for m, t in (("Roof_Asphalt", (.35, .37, .42)), ("Corrug", (.55, .6, .64)), ("Metal", (.5, .56, .58)), ("Container", (.62, .4, .3)), ("LogCabin", (.5, .34, .22)), ("Wood", (.55, .4, .27)), ("Brick", (.62, .33, .25)), ("Factory", (.5, .45, .42)), ("Neo", (.82, .82, .84)), ("Military", (.45, .47, .42)), ("Snow", (.9, .93, .97)), ("Car_", (.75, .3, .25)), ("Corn", (.8, .7, .25))):
        if m in n: return t
    v = .5 + (sum(map(ord, n)) % 9) * .03; return (v, v * .9, v * .78)
q.set_line_width(.8)
for passe in (0, 1):
    for z, n, x, y, ex, ey in sorted(T["toit"]):
        a, b = px(x, y); w, l = max(1.6, 2 * ey * K[0]), max(1.6, 2 * ex * K[1])
        if passe == 0: q.rectangle(a - w / 2 + 1.6, b - l / 2 + 1.6, w, l); q.set_source_rgba(0, 0, 0, .28); q.fill()
        else: q.rectangle(a - w / 2, b - l / 2, w, l); q.set_source_rgb(*teinte(n)); q.fill()
for z, n, x, y, r in sorted(T["arbre"]):
    a, b = px(x, y); r = max(2.2, min(6.5, r * K[0] * .8)); q.arc(a + 1, b + 1.2, r, 0, 7); q.set_source_rgba(0, 0, 0, .25); q.fill()
    t = (.86, .9, .94) if "Snow" in n and "NoSnow" not in n else (.86, .52, .16) if "Oak" in n or "Medium" in n else (.85, .74, .2) if "Yellow" in n or "Birch" in n else (.33, .27, .24) if "Spooky" in n else (.17, .4, .2)
    q.arc(a, b, r, 0, 7); q.set_source_rgb(*t); q.fill(); q.arc(a - r * .3, b - r * .3, r * .45, 0, 7); q.set_source_rgba(1, 1, 1, .16); q.fill()
s.write_to_png(os.path.join(ici, "carte_monde.png")); print({k: len(v) for k, v in T.items()})
