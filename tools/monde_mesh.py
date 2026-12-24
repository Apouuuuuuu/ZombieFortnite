# -*- coding: utf-8 -*-
# Fabrique les morceaux du sol à partir de monde.npz et monde.json : terrain, rues, eau et herbe, en tuiles.
# L'éditeur inverse Y à l'import : on écrit donc -Y ici.
import bpy, json, math, os, sys, random
import numpy as np
from scipy import ndimage
from scipy.spatial import cKDTree
SRC, SORTIE = sys.argv[1], sys.argv[2]; os.makedirs(SORTIE, exist_ok=True)
D = np.load(SRC + "/monde.npz"); J = json.load(open(SRC + "/monde.json")); H, COL, DIST, PAD, GZ, BORD = (D[k] for k in ("H", "COL", "dist", "pad", "gz", "bord")); X0, Y0 = -480, -430
bpy.ops.wm.read_factory_settings(use_empty=True); rng = np.random.default_rng(5)
def lire(C, x, y): return ndimage.map_coordinates(C, [np.asarray(x, float) - X0, np.asarray(y, float) - Y0], order=1, mode="nearest")
gHx, gHy = np.gradient(ndimage.gaussian_filter(H, .8))
def mat(n): return bpy.data.materials.get(n) or bpy.data.materials.new(n)
def sortir(nom, V, F, mats, idx=None, couleurs=None, normales=None):
    """V en mètres de l'éditeur, faces tournées vers le haut dans l'éditeur."""
    V = np.asarray(V, float).copy(); V[:, 1] *= -1; F = [tuple(f)[::-1] for f in F]
    m = bpy.data.meshes.new(nom); m.from_pydata(V.tolist(), [], F)
    for k in mats: m.materials.append(mat(k))
    if idx is not None: m.polygons.foreach_set("material_index", np.asarray(idx, np.int32))
    if couleurs is not None:
        a = m.color_attributes.new("Col", "FLOAT_COLOR", "POINT"); a.data.foreach_set("color", np.c_[couleurs, np.ones(len(couleurs))].astype(np.float32).ravel())
    u = m.uv_layers.new(name="UV"); li = np.empty(len(m.loops), np.int32); m.loops.foreach_get("vertex_index", li); u.data.foreach_set("uv", (V[li][:, :2] / 4).astype(np.float32).ravel())
    if normales is not None:
        n = np.asarray(normales, float).copy(); n[:, 1] *= -1; m.polygons.foreach_set("use_smooth", np.ones(len(m.polygons), bool)); m.normals_split_custom_set_from_vertices(n.tolist())
    m.update(); o = bpy.data.objects.new("SM_" + nom, m); bpy.context.scene.collection.objects.link(o); bpy.ops.object.select_all(action="DESELECT"); o.select_set(True); bpy.context.view_layer.objects.active = o
    bpy.ops.export_scene.fbx(filepath=f"{SORTIE}/SM_{nom}.fbx", use_selection=True, mesh_smooth_type="OFF", add_leaf_bones=False, bake_anim=False, colors_type="LINEAR"); print(nom, len(F)); bpy.data.objects.remove(o)
P = 3; TX = [(-480 + 120 * i, -480 + 120 * (i + 1)) for i in range(8)]; TY = [(-430 + 108 * i, min(430, -430 + 108 * (i + 1))) for i in range(8)]
sz = (GZ > 0).astype(float)
for i, (a, b) in enumerate(TX):
    for j, (c, d) in enumerate(TY):
        xs = np.arange(a, b + 1, P); ys = np.arange(c, d + 1, P); ys = np.append(ys, d) if ys[-1] != d else ys
        xx, yy = np.meshgrid(xs, ys, indexing="ij"); x, y = xx.ravel(), yy.ravel(); z = lire(H, x, y); n1, n2 = len(xs), len(ys)
        id_ = np.arange(n1 * n2).reshape(n1, n2); q = np.stack([id_[:-1, :-1], id_[1:, :-1], id_[1:, 1:], id_[:-1, 1:]], -1).reshape(-1, 4)
        # on coupe chaque carré dans le sens qui suit le mieux la pente
        F = []
        for a0, b0, c0, d0 in q: F += [(a0, b0, c0), (a0, c0, d0)] if abs(z[a0] - z[c0]) < abs(z[b0] - z[d0]) else [(a0, b0, d0), (b0, c0, d0)]
        nx, ny = -lire(gHx, x, y), -lire(gHy, x, y); n = np.stack([nx, ny, np.ones_like(nx)], 1); n /= np.linalg.norm(n, axis=1)[:, None]
        sortir(f"sol_{i}_{j}", np.stack([x, y, z], 1), F, ["M_TerrainCouleur"], None, np.stack([lire(COL[..., k], x, y) for k in range(3)], 1), n)
        # herbe
        S = (b - a) * (d - c); N = int(S * .42); hx, hy = rng.uniform(a, b, N), rng.uniform(c, d, N); C = np.stack([lire(COL[..., k], hx, hy) for k in range(3)], 1); hz = lire(H, hx, hy)
        vert = (C[:, 1] > C[:, 0] * .98) & (C[:, 2] < C[:, 1] * .75); dens = np.where(vert, .75, .14); dens = np.where(C[:, 2] > .4, .03, dens); jaune = (C[:, 0] > .17) & (C[:, 1] > .17) & (C[:, 2] < .11); dens = np.where(jaune, .95, dens)
        ok = (rng.random(N) < dens) & (lire(DIST, hx, hy) > .5) & (lire(PAD.astype(float), hx, hy) < .3) & (hz > -.75) & (lire(GZ, hx, hy) < .8) & (lire(BORD, hx, hy) > 14)
        for s in (-1, 1): ok &= ~((np.abs(hy - s * 52) < 6.5) | (np.abs(hx - s * 78) < 6.5) & (np.abs(hy) < 52))
        ok &= np.abs(C.max(1) - C.min(1)) > .02
        hx, hy, hz, C, jaune = hx[ok], hy[ok], hz[ok], C[ok], jaune[ok]
        if len(hx) < 5: continue
        V, F, K, Nn = [], [], [], []
        for x_, y_, z_, c_, ja in zip(hx, hy, hz, C, jaune):
            for _ in range(4 if ja else 3):
                t = rng.uniform(0, 6.283); r = rng.uniform(0, .16); ox, oy = x_ + r * math.cos(t), y_ + r * math.sin(t); w = rng.uniform(.03, .055); h = rng.uniform(.22, .5) * (1.7 if ja else 1); p = rng.uniform(.05, .22); q = t + 1.57; k = len(V)
                V += [(ox - w * math.cos(q), oy - w * math.sin(q), z_ - .05), (ox + w * math.cos(q), oy + w * math.sin(q), z_ - .05), (ox + p * math.cos(t), oy + p * math.sin(t), z_ + h)]; F.append((k, k + 1, k + 2)); f = rng.uniform(1.0, 1.5); K += [c_ * .75, c_ * .75, c_ * f * 1.35 + np.array([.03, .035, 0])]; Nn += [(0, 0, 1)] * 3
        sortir(f"herbe_{i}_{j}", V, F, ["M_Herbe"], None, np.clip(np.array(K), 0, 1), Nn)
# ---------- rues ----------
AX = [(np.array(p), l, s) for p, l, s in J["axes"]]; M = ["M_Asphalte", "M_Blanc", "M_Trottoir", "M_Terre"]
morceaux = {}
def ajout(cx, cy, quads, mi):
    k = (int((cx + 480) // 240), int((cy + 430) // 216)); m = morceaux.setdefault(k, [[], [], []])
    for q in quads: n = len(m[0]); m[0] += list(q); m[1].append((n, n + 1, n + 2, n + 3)); m[2].append(mi)
for a, (PT, l, s) in enumerate(AX):
    T = np.gradient(PT, axis=0); T /= np.linalg.norm(T, axis=1)[:, None]; Nn = np.stack([-T[:, 1], T[:, 0]], 1); autres = [(cKDTree(p), ll) for b, (p, ll, _) in enumerate(AX) if b != a]
    pres = lambda x, y, m: any(t.query((x, y))[0] < ll / 2 + m for t, ll in autres)
    z = np.maximum.reduce([lire(H, PT[:, 0] + Nn[:, 0] * u, PT[:, 1] + Nn[:, 1] * u) for u in (-l / 2, 0, l / 2)]) + (.05 if s == "terre" else .075) + .0035 * (a % 6); z = ndimage.gaussian_filter1d(z, 1)
    pt = lambda i, u, dz=0: (PT[i, 0] + Nn[i, 0] * u, PT[i, 1] + Nn[i, 1] * u, z[i] + dz)
    for i in range(len(PT) - 1):
        cx, cy = PT[i]; mi = 3 if s == "terre" else 0
        ajout(cx, cy, [(pt(i, -l / 2), pt(i + 1, -l / 2), pt(i + 1, l / 2), pt(i, l / 2))], mi)
        if s == "terre": continue
        for sg in (-1, 1): ajout(cx, cy, [(pt(i, sg * l / 2, 0), pt(i + 1, sg * l / 2, 0), pt(i + 1, sg * (l / 2 + .8), -.35), pt(i, sg * (l / 2 + .8), -.35))[::1 if sg > 0 else -1]][::1] if s == "route" else [], 0) if False else None
        if i % 3 != 2 and not pres(cx, cy, 1.5): ajout(cx, cy, [(pt(i, -.09, .012), pt(i + 1, -.09, .012), pt(i + 1, .09, .012), pt(i, .09, .012))], 1)
        if s in ("ville", "vieille"):
            for sg in (-1, 1):
                u0, u1 = sg * l / 2, sg * (l / 2 + 2); m = pt(i, sg * (l / 2 + 1)); m2 = pt(i + 1, sg * (l / 2 + 1))
                if pres(m[0], m[1], .6) or pres(m2[0], m2[1], .6): continue
                haut = (pt(i, u0, .13), pt(i + 1, u0, .13), pt(i + 1, u1, .13), pt(i, u1, .13)); bordure = (pt(i, u0, -.05), pt(i + 1, u0, -.05), pt(i + 1, u0, .13), pt(i, u0, .13)); fin = (pt(i, u1, .13), pt(i + 1, u1, .13), pt(i + 1, u1, -.3), pt(i, u1, -.3)); L = [haut, bordure, fin]
                ajout(cx, cy, L if sg > 0 else [q[::-1] for q in L], 2)
        elif s == "route":
            for sg in (-1, 1): ajout(cx, cy, [(pt(i, sg * (l / 2 - .35), .012), pt(i + 1, sg * (l / 2 - .35), .012), pt(i + 1, sg * (l / 2 - .22), .012), pt(i, sg * (l / 2 - .22), .012))[::sg]], 1) if not pres(cx, cy, 3) else None
    # bouts arrondis : un carré de plus aux extrémités suffit, caché par les carrefours
for (i, j), (V, F, I) in morceaux.items(): sortir(f"rue_{i}_{j}", V, F, M, I)
# ---------- eau ----------
EAU = {"M_Mer": ([], []), "M_EauMarais": ([], []), "M_EauToxique": ([], [])}; R = J["regions"]
for x in range(-480, 480, 6):
    for y in range(-430, 430, 6):
        bl = H[max(0, x - X0 - 2):x - X0 + 9, max(0, y - Y0 - 2):y - Y0 + 9]
        if bl.min() > -.4: continue
        tox = math.hypot(x + 3 - 392, y + 3 - 330) < 45; ma = -470 < x < -165 and -125 < y < 112; z = -.45
        V, F = EAU["M_EauToxique" if tox else "M_EauMarais" if ma else "M_Mer"]; n = len(V); V += [(x, y, z), (x + 6, y, z), (x + 6, y + 6, z), (x, y + 6, z)]; F.append((n, n + 1, n + 2, n + 3))
n = len(EAU["M_Mer"][0]); EAU["M_Mer"][0].extend([(-1400, -1400, -.6), (-480, -1400, -.6), (-480, 1400, -.6), (-1400, 1400, -.6)]); EAU["M_Mer"][1].append((n, n + 1, n + 2, n + 3))
for k, (V, F) in EAU.items(): sortir({"M_Mer": "eau_mer", "M_EauMarais": "eau_marais", "M_EauToxique": "eau_toxique"}[k], V, F, [k], None, None, [(0, 0, 1)] * len(V))
