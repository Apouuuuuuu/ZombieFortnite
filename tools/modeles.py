# -*- coding: utf-8 -*-
# Fabrique tous nos modèles 3D (python tools/modeles.py dossier_de_sortie). Il faut « pip install bpy ».
# Unités : mètres. Chaque matière porte le nom d'un matériau du projet (M_Bois, M_Pierre...).
import bpy, sys, os, math, random
from mathutils import Matrix, Vector, noise
SORTIE = sys.argv[1]
COULEURS = {"Bois": (.33,.17,.07), "BoisClair": (.52,.32,.15), "BoisFonce": (.17,.085,.04), "Pierre": (.32,.32,.31), "PierreFoncee": (.17,.17,.18),
  "Metal": (.42,.45,.48), "Rouille": (.36,.14,.05), "Tissu": (.45,.10,.08), "Toile": (.60,.52,.38), "Terre": (.20,.12,.06), "Feuille": (.13,.30,.05),
  "Paille": (.62,.46,.14), "Os": (.75,.70,.58), "Cuir": (.28,.13,.05), "Viande": (.55,.08,.06), "Eau": (.05,.25,.45), "Orange": (.80,.26,.02), "Feu": (1,.35,.03), "Charbon": (.02,.02,.022), "Bleu": (.04,.18,.45),
  "SolHerbe": (.10,.20,.05), "Asphalte": (.05,.05,.055), "Fantome": (.1,.6,1), "FantomeRouge": (1,.1,.05), "Blanc": (.7,.7,.66), "Trottoir": (.38,.37,.35)}
MODELES = {}
def modele(f): MODELES[f.__name__] = f; return f
pieces = []
def mat(n):
    m = bpy.data.materials.get("M_" + n)
    if not m:
        m = bpy.data.materials.new("M_" + n); m.diffuse_color = (*COULEURS[n], 1); m.use_nodes = True
        m.node_tree.nodes["Principled BSDF"].inputs["Base Color"].default_value = (*COULEURS[n], 1)
    return m
def fin(o, m, pos, rot, bev=0):
    o.location = pos; o.rotation_euler = [math.radians(a) for a in rot]
    o.data.materials.clear(); o.data.materials.append(mat(m))
    if bev:
        b = o.modifiers.new("b", "BEVEL"); b.width = bev; b.segments = 1; b.limit_method = "ANGLE"
    pieces.append(o); return o
def boite(m, t, pos, rot=(0,0,0), bev=.012):
    bpy.ops.mesh.primitive_cube_add(size=1); o = bpy.context.object
    o.data.transform(Matrix.Diagonal((*t, 1))); return fin(o, m, pos, rot, min(bev, min(t) / 4))
def rond(m, r, h, pos, rot=(0,0,0), n=10, r2=None, bev=.01):
    bpy.ops.mesh.primitive_cone_add(vertices=n, radius1=r, radius2=r if r2 is None else r2, depth=h)
    return fin(bpy.context.object, m, pos, rot, bev if r2 is None else 0)
def caillou(m, t, pos, graine=0, n=2, f=.28):
    bpy.ops.mesh.primitive_ico_sphere_add(subdivisions=n, radius=.5); o = bpy.context.object
    for v in o.data.vertices:
        v.co *= 1 + f * noise.noise(v.co * 2.3 + Vector((graine * 7.1, graine, 0)))
    o.data.transform(Matrix.Diagonal((*t, 1))); return fin(o, m, pos, (0, 0, graine * 47))
def anneau(m, R, r, pos, rot=(0,0,0), n=14):
    bpy.ops.mesh.primitive_torus_add(major_radius=R, minor_radius=r, major_segments=n, minor_segments=6)
    return fin(bpy.context.object, m, pos, rot)
def buche(r, h, pos, rot, n=9):
    a = rond("Bois", r, h, pos, rot, n);
    from mathutils import Euler
    axe = Euler([math.radians(x) for x in rot]).to_matrix() @ Vector((0, 0, 1))
    for s in (1, -1): rond("BoisClair", r * .82, .012, Vector(pos) + axe * s * (h / 2 + .002), rot, n, bev=0)
def tons(i): return ("Bois", "BoisClair", "Bois", "BoisFonce")[i % 4]

# ---------- Base : cases de 4 m, murs de 3,2 m ----------
def planches(larg, haut, base=0, ep=.10, x0=-2, n=None, graine=1):
    random.seed(graine); n = n or max(1, round(larg / .5)); w = larg / n
    for i in range(n): boite(("Bois","BoisClair","Bois","Bois")[random.randrange(4)], (w - .015, ep * random.uniform(.8, 1), haut), (x0 + w * (i + .5), 0, base + haut / 2))
@modele
def sol():
    random.seed(3)
    for i in range(8): boite(("Bois","BoisClair","Bois")[i % 3], (.485, 4, .12), (-1.75 + i * .5, 0, .06))
@modele
def mur():
    planches(4, 3.2)
    for z in (.45, 2.75):
        for s in (-1, 1): boite("BoisFonce", (4, .07, .22), (0, s * .075, z))
    for s in (-1, 1): boite("BoisFonce", (.24, .30, 3.2), (s * 1.88, 0, 1.6))
@modele
def encadrement():
    planches(1.2, 3.2, x0=-2, graine=2); planches(1.2, 3.2, x0=.8, graine=4); planches(1.6, .7, 2.5, x0=-.8)
    for s in (-1, 1): boite("BoisFonce", (.24, .30, 3.2), (s * 1.88, 0, 1.6)); boite("BoisFonce", (.16, .24, 2.6), (s * .86, 0, 1.3))
    boite("BoisFonce", (1.9, .24, .16), (0, 0, 2.55))
@modele
def fenetre():
    planches(1.2, 3.2, x0=-2, graine=5); planches(1.2, 3.2, x0=.8, graine=6); planches(1.6, 1.1, 0, x0=-.8); planches(1.6, 1.0, 2.2, x0=-.8)
    for s in (-1, 1): boite("BoisFonce", (.24, .30, 3.2), (s * 1.88, 0, 1.6)); boite("BoisFonce", (.14, .22, 1.3), (s * .82, 0, 1.65))
    for z in (1.08, 2.24): boite("BoisFonce", (1.8, .24, .14), (0, 0, z))
@modele
def porte():
    for i in range(3): boite(tons(i), (.51, .08, 2.44), (-.52 + i * .52, 0, 1.24))
    for z in (.5, 1.95): boite("BoisFonce", (1.5, .14, .18), (0, 0, z))
    boite("BoisFonce", (1.75, .13, .16), (0, 0, 1.22), (0, -40, 0))
    for s in (-1, 1): anneau("Metal", .07, .018, (.6, s * .10, 1.2), (90, 0, 0))
@modele
def rampe():
    L = math.hypot(4, 3.2); a = math.degrees(math.atan2(3.2, 4))
    for i in range(8): boite(tons(i), (.485, L, .10), (-1.75 + i * .5, 0, 1.55), (a, 0, 0))
    for k in range(9): t = (k + .5) / 9; boite("BoisFonce", (3.8, .10, .06), (0, -2 + 4 * t, 3.2 * t + .05), (a, 0, 0))
@modele
def toit():
    for i in range(8): boite(("BoisFonce","Bois")[i % 2], (.485, 4, .12), (-1.75 + i * .5, 0, .06))
    for y in (-1.3, 1.3): boite("BoisFonce", (4, .2, .12), (0, y, .16))
@modele
def barricade():
    for x in (-.8, 0, .8): buche(.09, 2.3, (x, 0, .75), (55, 0, 0), 7); buche(.09, 2.3, (x + .22, 0, .75), (-55, 0, 0), 7)
    buche(.10, 2.6, (.1, 0, .82), (0, 90, 0), 8)
@modele
def pics():
    for x in (-.7, 0, .7):
        boite("BoisFonce", (.16, 2.1, .12), (x, 0, .06))
        for y in (-.75, -.25, .25, .75): rond("BoisClair", .085, .85, (x, y, .45), (random.Random(int(x*10+y*100)).uniform(-14, 14), 12, 0), 6, r2=.004)
@modele
def sacs_de_sable():
    for r, (n, z) in enumerate(((4, .15), (3, .42), (4, .69))):
        for i in range(n): caillou("Toile", (.68, .5, .34), ((i - (n - 1) / 2) * .58, 0, z), i + r, 2, .10)
@modele
def douve():
    boite("Terre", (3.6, 1.5, .10), (0, 0, .03))
    for i in range(12): rond(tons(i), .07, 1.0, (-1.65 + .3 * i, (-.35, .15, .4)[i % 3], .45), (-28, (i % 3 - 1) * 9, 0), 6, r2=.004)
@modele
def cloche():
    for s in (-1, 1): buche(.09, 2.4, (s * .6, 0, 1.2), (0, 0, 0), 8)
    buche(.08, 1.6, (0, 0, 2.35), (0, 90, 0), 8); rond("Rouille", .32, .5, (0, 0, 1.85), n=12, r2=.13); anneau("Rouille", .32, .04, (0, 0, 1.62)); caillou("Metal", (.12, .12, .16), (0, 0, 1.55))
    rond("Paille", .015, 1.0, (0, 0, 1.1), n=5)

# ---------- Stations ----------
@modele
def etabli():
    for i in range(3): boite(tons(i), (1.9, .3, .09), (0, -.31 + .31 * i, .95))
    for x in (-.8, .8):
        for y in (-.35, .35): boite("BoisFonce", (.13, .13, .92), (x, y, .46))
    boite("Bois", (1.6, .7, .05), (0, 0, .3)); boite("BoisFonce", (1.9, .06, .8), (0, .45, 1.4))
    buche(.10, .55, (-.55, 0, .43), (0, 90, 0)); boite("Metal", (.32, .10, .10), (.55, .05, 1.10)); rond("BoisClair", .022, .42, (.2, -.1, 1.03), (0, 90, 25), 6); caillou("PierreFoncee", (.2, .12, .1), (.38, -.18, 1.05), 2, 1)
    rond("BoisClair", .02, .5, (-.5, .40, 1.45), n=6); boite("Metal", (.22, .03, .12), (-.42, .40, 1.62)); boite("Metal", (.5, .015, .1), (.35, .41, 1.45), (0, 12, 0)); boite("Bois", (.14, .03, .13), (.63, .41, 1.51), (0, 12, 0))
@modele
def etabli_de_reparation():
    for i in range(3): boite(tons(i + 1), (1.6, .3, .09), (0, -.31 + .31 * i, .9))
    for s in (-1, 1): boite("PierreFoncee", (.35, .8, .85), (s * .55, 0, .43), bev=.05)
    rond("Pierre", .26, .10, (-.4, 0, 1.2), (90, 0, 0), 14); boite("Bois", (.08, .3, .3), (-.4, 0, 1.02)); boite("Metal", (.45, .16, .14), (.4, 0, 1.08)); boite("Metal", (.2, .12, .12), (.4, 0, .98))
@modele
def feu_de_camp():
    for i in range(9): a = i * 40; caillou(("Pierre","PierreFoncee")[i % 2], (.32, .26, .24), (.62 * math.cos(math.radians(a)), .62 * math.sin(math.radians(a)), .08), i, 1)
    for i in range(5): a = i * 72; buche(.06, .75, (.16 * math.cos(math.radians(a)), .16 * math.sin(math.radians(a)), .25), (35 * -math.sin(math.radians(a + 90)) * -1, 35, a), 7)
    rond("Charbon", .45, .05, (0, 0, .03), n=12)
    for r, h, x, y in ((.20, .75, 0, 0), (.12, .5, .16, .08), (.11, .45, -.13, .12), (.10, .4, .03, -.17)): rond("Feu", r, h, (x, y, .25 + h / 2), n=7, r2=.004)
    rond("Paille", .11, .5, (0, 0, .42), n=6, r2=.004)
@modele
def potager():
    for s in (-1, 1): boite("Bois", (2.6, .10, .32), (0, s * .95, .16)); boite("Bois", (.10, 1.9, .32), (s * 1.28, 0, .16))
    boite("Terre", (2.5, 1.85, .24), (0, 0, .13))
    for y in (-.55, 0, .55): 
        boite("Terre", (2.4, .28, .12), (0, y, .27), bev=.04)
        for k in range(5):
            x = -1 + .5 * k; graine = k + int(y * 10)
            if y == 0: caillou("Orange", (.24, .24, .19), (x, y, .40), graine, 1, .1)
            for j in range(4): rond("Feuille", .07, .30, (x + .06 * math.cos(j * 1.57), y + .06 * math.sin(j * 1.57), .46), (28 * -math.sin(j * 1.57), 28 * math.cos(j * 1.57), 0), 4, r2=.004)
@modele
def camp_de_bucherons():
    for z, n in ((.16, 4), (.42, 3), (.68, 2)):
        for i in range(n): buche(.15, 1.9, (-.5, (i - (n - 1) / 2) * .31, z), (0, 90, 0))
    buche(.34, .55, (1.05, 0, .28), (0, 0, 0), 11); rond("BoisClair", .028, .95, (1.05, .12, .95), (-28, 0, 0), 6); boite("Metal", (.06, .32, .20), (1.05, .02, .60), (-28, 0, 0))
    for x in (-1.5, 1.6): buche(.07, 2.4, (x, .8, 1.2), (0, 0, 0), 7)
    boite("Toile", (3.4, 1.7, .04), (.05, .1, 2.2), (22, 0, 0))
@modele
def carriere_de_pierre():
    caillou("Pierre", (1.5, 1.3, 1.5), (-.6, .3, .5), 1); caillou("PierreFoncee", (1.0, .9, .9), (.35, .55, .32), 3); caillou("Pierre", (.7, .7, .5), (-.2, -.6, .2), 5)
    for i in range(5): caillou(("Pierre","PierreFoncee")[i % 2], (.3, .26, .22), (.75 + .22 * (i % 3), -.55 + .3 * (i // 3) , .1 + .15 * (i // 3)), i + 9, 1)
    rond("BoisClair", .03, 1.0, (.1, -.45, .85), (35, 25, 0), 6); boite("Metal", (.75, .05, .07), (.31, -.73, 1.25), (0, 25, 0))
@modele
def collecteur_d_eau():
    rond("Bois", .48, .95, (0, 0, .48), n=12); rond("Eau", .43, .02, (0, 0, .96), n=12, bev=0)
    for z in (.18, .78): anneau("Rouille", .485, .025, (0, 0, z), n=12)
    for x in (-1, 1):
        for y in (-1, 1): buche(.05, 2.0, (x * .85, y * .85, 1.0), (0, 0, 0), 6)
    for i in range(4): 
        a = i * 90; o = boite("Toile", (1.75, .92, .03), (.44 * math.sin(math.radians(a)), -.44 * math.cos(math.radians(a)), 1.78), (-28, 0, a))
@modele
def coffre():
    boite("Bois", (1.2, .7, .55), (0, 0, .28)); rond("BoisClair", .35, 1.2, (0, 0, .55), (0, 90, 0), 12)
    for x in (-.45, .45): boite("Rouille", (.10, .74, .58), (x, 0, .29)); rond("Rouille", .365, .10, (x, 0, .55), (0, 90, 0), 12)
    boite("Metal", (.16, .06, .2), (0, -.37, .55))
@modele
def lit():
    for s in (-1, 1): boite("BoisFonce", (.10, 2.1, .28), (s * .52, 0, .28)); 
    boite("BoisFonce", (1.14, .10, .85), (0, 1.05, .42)); boite("BoisFonce", (1.14, .10, .55), (0, -1.05, .28))
    boite("Paille", (.95, 2.0, .2), (0, 0, .42), bev=.06); boite("Tissu", (1.0, 1.25, .12), (0, -.36, .52), bev=.05); boite("Toile", (.7, .38, .14), (0, .75, .57), bev=.06)
@modele
def panneau():
    for s in (-1, 1): buche(.08, 2.3, (s * .95, 0, 1.15), (0, 0, 0), 8)
    for i in range(4): boite(tons(i), (1.9, .07, .33), (0, -.03, .85 + .345 * i))
    boite("BoisFonce", (2.4, .5, .07), (0, 0, 2.35), (14, 0, 0))
    for i, (x, z, r, c) in enumerate(((-.55, 1.6, 5, "Toile"), (.05, 1.7, -4, "Os"), (.6, 1.5, 7, "Toile"), (-.35, 1.02, -6, "Os"), (.35, 1.0, 3, "Toile"))): boite(c, (.42, .015, .5), (x, -.08, z), (0, r, 0), 0); boite("Tissu", (.05, .03, .05), (x, -.10, z + .2))
@modele
def forge():
    boite("PierreFoncee", (1.7, 1.3, .8), (0, 0, .4), bev=.06); boite("Pierre", (1.3, 1.0, .7), (0, .1, 1.1), bev=.08); boite("Charbon", (.7, .3, .4), (0, -.38, 1.0)); boite("Feu", (.6, .12, .22), (0, -.50, .93), bev=.03)
    boite("Pierre", (.6, .6, 1.4), (0, .25, 2.0), bev=.05); boite("PierreFoncee", (.72, .72, .16), (0, .25, 2.7))
    buche(.24, .5, (1.35, -.2, .25), (0, 0, 0), 10); boite("Metal", (.62, .22, .14), (1.35, -.2, .68)); boite("Metal", (.2, .16, .16), (1.35, -.2, .56)); rond("Metal", .10, .3, (1.75, -.2, .68), (0, 90, 0), 8, r2=.01)
@modele
def torche_murale():
    rond("BoisFonce", .045, .75, (0, -.12, .35), (18, 0, 0), 7); boite("Metal", (.16, .05, .22), (0, .02, .3)); rond("Toile", .075, .18, (0, -.24, .72), (18, 0, 0), 8)
    rond("Feu", .11, .4, (0, -.27, .95), n=7, r2=.004); rond("Paille", .06, .28, (0, -.27, .92), n=6, r2=.004)

# ---------- Objets à ramasser (posés au sol, 60 cm environ) ----------
@modele
def r_bois():
    for x, z in ((-.13, .09), (.13, .09), (0, .27)): buche(.10, .75, (0, x, z), (0, 90, 0))
    for x in (-.2, .2): anneau("Paille", .235, .018, (x, 0, .16), (0, 90, 0), 10)
@modele
def r_pierre():
    for i, (x, y, t) in enumerate(((0, 0, .42), (.27, .1, .28), (-.22, .17, .26), (.05, -.24, .22))): caillou(("Pierre","PierreFoncee")[i % 2], (t, t * .9, t * .75), (x, y, t * .3), i + 1, 1)
@modele
def r_fibre():
    r = random.Random(4)
    for i in range(16): a = i * .393; rond(("Feuille","Paille","Feuille")[i % 3], .035, .7, (.10 * math.cos(a), .10 * math.sin(a), .33), (r.uniform(14, 34) * -math.sin(a), r.uniform(14, 34) * math.cos(a), 0), 4, r2=.003)
@modele
def r_tissu():
    for i, c in enumerate(("Tissu", "Toile", "Bleu")): boite(c, (.5 - .03 * i, .36, .085), (0, 0, .05 + .09 * i), (0, 0, i * 7 - 5), .03)
@modele
def r_cuir():
    rond("Cuir", .13, .55, (0, 0, .14), (0, 90, 0), 10); rond("BoisClair", .09, .56, (0, 0, .14), (0, 90, 0), 8)
    for x in (-.15, .15): anneau("Toile", .135, .014, (x, 0, .14), (0, 90, 0), 10)
    boite("Cuir", (.55, .3, .03), (0, -.2, .02))
@modele
def r_os():
    for i, (z, a) in enumerate(((.06, 20), (.13, -35), (.19, 75))):
        rond("Os", .032, .5, (0, 0, z), (0, 90, a), 7); c = Vector((math.cos(math.radians(a)), math.sin(math.radians(a)), 0)); n = Vector((-c.y, c.x, 0))
        for s in (-1, 1):
            for q in (-1, 1): caillou("Os", (.095,) * 3, Vector((0, 0, z)) + c * s * .27 + n * q * .035, 0, 1, 0)
@modele
def r_viande():
    caillou("Viande", (.46, .32, .28), (0, 0, .15), 2, 2, .12); rond("Os", .035, .32, (.3, 0, .17), (0, 90, 0), 7)
    for q in (-1, 1): caillou("Os", (.09,) * 3, (.46, q * .035, .17), 0, 1, 0)
@modele
def r_legume():
    for i, x in enumerate((-.13, 0, .13)):
        rond("Orange", .06, .42, (x, .02 * i, .07), (90, 0, 12 * (i - 1)), 8, r2=.008)
        for j in (-1, 0, 1): rond("Feuille", .025, .22, (x + j * .03 - .045 * (i - 1), .29, .12), (-65, j * 18, 0), 4, r2=.003)
@modele
def r_graine():
    caillou("Toile", (.36, .32, .42), (0, 0, .18), 1, 2, .08); rond("Toile", .11, .12, (0, 0, .42), n=9, r2=.15); anneau("Cuir", .115, .02, (0, 0, .37), n=10)
    for i in range(7): caillou("Paille", (.06, .04, .035), (.22 + .05 * (i % 3), -.15 + .06 * i, .02), i, 1, 0)
@modele
def r_eau():
    rond("Bois", .17, .32, (0, 0, .17), n=10, r2=.21); rond("Eau", .185, .012, (0, 0, .315), n=10, bev=0)
    for z, r in ((.08, .18), (.25, .20)): anneau("Metal", r, .012, (0, 0, z), n=10)
    anneau("Metal", .19, .012, (0, 0, .36), (90, 0, 0), 12)
@modele
def r_minerai_fer():
    for i, (x, y, t) in enumerate(((0, 0, .42), (.25, .12, .28), (-.2, .18, .26))): 
        caillou("PierreFoncee", (t, t * .9, t * .8), (x, y, t * .3), i + 5, 1)
        for j in range(3): caillou("Rouille", (t * .32,) * 3, (x + t * .4 * math.cos(j * 2.1 + i), y + t * .36 * math.sin(j * 2.1 + i), t * .42), j, 1)
@modele
def r_charbon():
    for i, (x, y, t) in enumerate(((0, 0, .36), (.24, .08, .26), (-.2, .14, .24), (.04, -.22, .22), (.02, .06, .2))): caillou("Charbon", (t, t * .9, t * .8), (x, y, t * .3 + (.22 if i == 4 else 0)), i + 3, 1, .45)

# ---------- Carte : terrain de 280 m, plat au milieu, bordé de falaises, et les rues ----------
@modele
def terrain():
    import bmesh
    C = 7.0; N = 20; b = bmesh.new(); g = {}
    pas = [i * C for i in range(-17, 18)] + [-121, 121, -126, 126, -132, 132, -140, 140]; pas = sorted(set(pas))
    def haut(x, y):
        d = max(abs(x), abs(y)); h = 0 if d < 120 else 6 if d < 122 else 13 if d < 127 else 17 if d < 133 else 20
        return h * (1 + .45 * noise.noise(Vector((x * .05, y * .05, 3)))) if h else 0
    for x in pas:
        for y in pas:
            h = haut(x, y); j = 1.6 if h else 0; g[x, y] = b.verts.new((x + j * noise.noise(Vector((y * .2, x * .1, 1))), y + j * noise.noise(Vector((x * .2, y * .1, 5))), h))
    for i in range(len(pas) - 1):
        for k in range(len(pas) - 1):
            q = [g[pas[i], pas[k]], g[pas[i+1], pas[k]], g[pas[i+1], pas[k+1]], g[pas[i], pas[k+1]]]
            f = [b.faces.new(q)] if all(v.co.z == 0 for v in q) else [b.faces.new(q[:3]), b.faces.new([q[0], q[2], q[3]])]
            for t in f: t.normal_update(); t.material_index = 1 if t.normal.z < .75 else 0
    m = bpy.data.meshes.new("t"); b.to_mesh(m); o = bpy.data.objects.new("t", m); bpy.context.scene.collection.objects.link(o); m.materials.append(mat("SolHerbe")); m.materials.append(mat("Pierre")); pieces.append(o)
@modele
def rues():
    def bande(m, x0, x1, y0, y1, z): boite(m, (x1 - x0, y1 - y0, .3), ((x0 + x1) / 2, (y0 + y1) / 2, z - .15), bev=0)
    for s in (-1, 1):
        bande("Asphalte", -115, 115, s * 52 - 4, s * 52 + 4, .03); bande("Asphalte", s * 78 - 4, s * 78 + 4, -48, 48, .031)
        for i in range(-18, 19):
            if abs(abs(i * 6) - 78) > 6: bande("Blanc", i * 6 - 1.3, i * 6 + 1.3, s * 52 - .09, s * 52 + .09, .045)
        for i in range(-7, 8): bande("Blanc", s * 78 - .09, s * 78 + .09, i * 6 - 1.3, i * 6 + 1.3, .045)
        bande("Trottoir", -115, 115, min(s * 56, s * 58), max(s * 56, s * 58), .14)
        for a, c in ((-115, -82), (-74, 74), (82, 115)): bande("Trottoir", a, c, min(s * 46, s * 48), max(s * 46, s * 48), .14)
        for t in (-1, 1): bande("Trottoir", s * 78 + t * 5 - 1, s * 78 + t * 5 + 1, -46, 46, .14)
@modele
def r_lingot():
    for x, y, z in ((-.09, 0, .05), (.09, 0, .05), (0, 0, .15)): boite("Metal", (.15, .42, .09), (x, y, z), bev=.03)

# ---------- Âge du fer ----------
def pierres(x0, x1, z0, z1, ep, graine, y=0):
    random.seed(graine); rang = 0; z = z0
    while z < z1 - .05:
        h = min(.42, z1 - z); x = x0
        while x < x1 - .02:
            w = min(random.uniform(.5, .95) * (.5 if x == x0 and rang % 2 else 1), x1 - x); w = x1 - x if x1 - x - w < .25 else w
            boite(("Pierre","Pierre","PierreFoncee")[random.randrange(3)], (w - .02, ep * random.uniform(.88, 1), h - .02), (x + w / 2, y, z + h / 2), bev=.035); x += w
        z += h; rang += 1
@modele
def mur_pierre(): pierres(-2, 2, 0, 3.2, .36, 1)
@modele
def encadrement_pierre():
    pierres(-2, -.8, 0, 2.52, .36, 2); pierres(.8, 2, 0, 2.52, .36, 3); pierres(-2, 2, 2.52, 3.2, .36, 4); boite("BoisFonce", (1.9, .40, .16), (0, 0, 2.55))
@modele
def fenetre_pierre():
    pierres(-2, -.8, 1.26, 2.2, .36, 2); pierres(.8, 2, 1.26, 2.2, .36, 3); pierres(-2, 2, 2.2, 3.2, .36, 4); pierres(-2, 2, 0, 1.26, .36, 5)
@modele
def sol_pierre():
    random.seed(6)
    for i in range(4):
        for j in range(4): boite(("Pierre","PierreFoncee","Pierre")[random.randrange(3)], (.985, .985, .12), (-1.5 + i, -1.5 + j, .06), bev=.02)
@modele
def rampe_pierre():
    for k in range(10): h = 3.2 * (k + 1) / 10; boite(("Pierre","PierreFoncee")[k % 2], (3.98, .40, .32), (0, -1.8 + .4 * k, h - .16), bev=.02)
@modele
def etabli_renforce():
    boite("BoisFonce", (2.2, 1.0, .10), (0, 0, .95)); boite("Metal", (2.24, 1.04, .04), (0, 0, 1.01))
    for x in (-.95, .95):
        for y in (-.4, .4): boite("Rouille", (.14, .14, .92), (x, y, .46))
    boite("Bois", (1.9, .8, .06), (0, 0, .28)); boite("Metal", (.35, .3, .24), (.7, -.2, 1.15)); boite("Rouille", (.5, .08, .08), (.7, -.42, 1.2)); boite("BoisFonce", (2.2, .06, .9), (0, .48, 1.5))
    for i in range(4): rond("BoisClair", .02, .45, (-.8 + i * .3, .43, 1.5), n=6); boite("Metal", (.16, .04, .10), (-.8 + i * .3, .43, 1.72))
    boite("Tissu", (.5, .3, .25), (-.6, 0, 1.15)); anneau("Metal", .22, .03, (.6, .43, 1.6), (90, 0, 0), 12)
@modele
def table_de_soins():
    boite("Os", (1.8, .85, .08), (0, 0, .92))
    for x in (-.8, .8): boite("Metal", (.08, .75, .9), (x, 0, .45))
    boite("Toile", (1.6, .7, .05), (0, 0, .35)); boite("Os", (.5, .32, .3), (-.55, .1, 1.11), bev=.03); boite("Tissu", (.24, .01, .07), (-.55, -.065, 1.12), bev=0); boite("Tissu", (.07, .01, .24), (-.55, -.065, 1.12), bev=0)
    for i, c in enumerate(("Bleu", "Feuille", "Viande")): rond(c, .06, .2, (.15 + i * .2, .12, 1.06), n=9); rond("Os", .03, .07, (.15 + i * .2, .12, 1.19), n=8)
    rond("Toile", .09, .16, (.45, -.2, 1.04), (0, 90, 20), 12)
@modele
def coffre_en_metal():
    boite("Metal", (1.3, .75, .85), (0, 0, .45), bev=.04); boite("Bleu", (1.34, .79, .12), (0, 0, .84), bev=.03)
    for x in (-.5, .5): boite("Rouille", (.09, .80, .86), (x, 0, .46))
    boite("PierreFoncee", (.24, .06, .24), (0, -.39, .55)); anneau("Metal", .07, .015, (0, -.44, .55), (90, 0, 0), 10)
@modele
def barbeles():
    for x in (-1.7, 0, 1.7): buche(.06, 1.3, (x, 0, .6), (28, 0, 0), 6); buche(.06, 1.3, (x, 0, .6), (-28, 0, 0), 6)
    for i in range(12): anneau("Metal", .42, .014, (-1.85 + i * .335, 0, .62), (0, 78 + 24 * (i % 2), 0), 12)
    for i in range(30): rond("Metal", .02, .14, (-1.85 + i * .127, .42 * math.cos(i * 2.4), .62 + .42 * math.sin(i * 2.4)), (i * 50, i * 33, 0), 4, r2=.002)
@modele
def broyeur():
    boite("Rouille", (1.4, 1.1, .9), (0, 0, .55), bev=.04); boite("Metal", (1.5, .12, .12), (0, -.55, .14)); boite("Metal", (1.5, .12, .12), (0, .55, .14))
    rond("Metal", .35, .6, (0, 0, 1.3), n=4, r2=.8); rond("PierreFoncee", .42, .16, (.80, 0, .65), (0, 90, 0), 14); rond("Metal", .10, .22, (.86, 0, .65), (0, 90, 0), 8)
    boite("Metal", (.5, .5, .06), (-.85, 0, .45), (0, -35, 0)); caillou("Pierre", (.3, .3, .25), (-1.15, .1, .12), 2, 1); caillou("Pierre", (.2, .2, .16), (-1.2, -.25, .08), 3, 1); caillou("PierreFoncee", (.45, .4, .35), (0, 0, 1.6), 4, 1)
@modele
def tour_de_guet():
    for x in (-1.2, 1.2):
        for y in (-1.2, 1.2): buche(.11, 6.2, (x, y, 3.1), (0, 0, 0), 8)
    for s in (-1, 1):
        for z in (1.2, 3.0): boite("BoisFonce", (3.1, .08, .14), (0, s * 1.2, z), (0, 32 * s, 0)); boite("BoisFonce", (.08, 3.1, .14), (s * 1.2, 0, z), (32 * s, 0, 0))
    for i in range(6): 
        if i != 0: boite(tons(i), (.48, 3.0, .10), (-1.25 + i * .5, 0, 4.2))
        else: boite(tons(i), (.48, 1.6, .10), (-1.25, .7, 4.2))
    for s in (-1, 1): boite("Bois", (3.0, .10, .8), (0, s * 1.42, 4.65))
    boite("Bois", (.10, 3.0, .8), (1.42, 0, 4.65)); boite("Bois", (.10, 1.5, .8), (-1.42, .75, 4.65))
    rond("BoisFonce", 2.4, 1.1, (0, 0, 6.6), (0, 0, 45), 4, r2=.05)
    for s in (-1, 1): boite("BoisFonce", (.08, .08, 4.9), (-1.52, -.85 + s * .3, 2.45))
    for i in range(12): boite("BoisClair", (.06, .66, .06), (-1.52, -.85, .35 + i * .38))
@modele
def piege_a_ours():
    anneau("Rouille", .5, .035, (0, 0, .06), n=16); rond("Metal", .2, .04, (0, 0, .05), n=10)
    for s in (-1, 1):
        for i in range(7): a = math.radians(15 + 25 * i) * s; rond("Metal", .05, .26, (.5 * math.cos(a), .5 * math.sin(a), .19), (12 * s, 0, 0), 4, r2=.004)
        boite("Metal", (.3, .08, .06), (s * .6, 0, .06))
@modele
def chausse_trappes():
    r = random.Random(9)
    for i in range(16):
        x, y = r.uniform(-1.5, 1.5), r.uniform(-1.5, 1.5)
        for a, b in ((0, 0), (110, 0), (110, 120), (110, 240)): rond("Metal", .028, .24, Vector((x, y, .09)) + (Matrix.Rotation(math.radians(b), 3, "Z") @ Matrix.Rotation(math.radians(a), 3, "X") @ Vector((0, 0, .11))), (a, 0, b), 4, r2=.003)
@modele
def filet_tombant():
    for s in (-1, 1): buche(.09, 3.0, (s * 1.6, 0, 1.5), (0, 0, 0), 8)
    buche(.08, 3.6, (0, 0, 2.95), (0, 90, 0), 8)
    for i in range(9): rond("Paille", .014, 1.2, (-1.4 + i * .35, 0, 2.4), (18, 35 if i % 2 else -35, 0), 4)
    for i in range(4): caillou("Pierre", (.2, .2, .18), (-1.2 + .8 * i, .2, 1.85), i, 1)
@modele
def canape():
    boite("BoisFonce", (2.0, .85, .14), (0, 0, .15)); boite("Tissu", (2.0, .25, .85), (0, .35, .6), bev=.08)
    for s in (-1, 1): boite("Tissu", (.25, .9, .55), (s * .95, 0, .45), bev=.08); boite("Cuir", (.80, .68, .22), (s * .41, -.07, .34), bev=.06)
@modele
def socle_a_trophee():
    boite("PierreFoncee", (.9, .9, .2), (0, 0, .1), bev=.03); boite("Pierre", (.65, .65, .7), (0, 0, .55), bev=.03); boite("PierreFoncee", (.8, .8, .12), (0, 0, .95), bev=.02)
    caillou("Os", (.42, .46, .42), (0, 0, 1.25), 0, 2, .08); boite("Os", (.24, .26, .14), (0, -.12, 1.07), bev=.03)
    for s in (-1, 1): caillou("Charbon", (.11, .06, .12), (s * .09, -.21, 1.27), 0, 1, 0)
@modele
def charrette():
    boite("Bois", (1.2, 1.9, .10), (0, 0, .62))
    for s in (-1, 1):
        boite("BoisClair", (.08, 1.9, .4), (s * .58, 0, .85)); anneau("BoisFonce", .5, .05, (s * .72, 0, .5), (0, 90, 0), 16); buche(.035, 1.5, (s * .4, -1.6, .65), (90, 0, 0), 6)
        for i in range(4): boite("BoisClair", (.05, .95, .05), (s * .72, 0, .5), (i * 45, 0, 0))
    boite("BoisClair", (1.2, .08, .4), (0, .93, .85)); buche(.05, 1.5, (0, 0, .5), (0, 90, 0), 7)

# ---------- Projectiles (pointe vers l'avant, +X) et aperçu de construction ----------
@modele
def p_caillou(): caillou("Pierre", (.16, .15, .14), (0, 0, 0), 1, 1)
@modele
def p_flechette(): rond("BoisClair", .012, .22, (0, 0, 0), (0, 90, 0), 5); rond("Metal", .014, .08, (.14, 0, 0), (0, 90, 0), 5, r2=.001); rond("Tissu", .03, .07, (-.11, 0, 0), (0, 90, 0), 6, r2=.008)
@modele
def p_javelot(): rond("BoisClair", .022, 1.5, (0, 0, 0), (0, 90, 0), 7); rond("PierreFoncee", .05, .26, (.86, 0, 0), (0, 90, 0), 5, r2=.002); rond("Paille", .03, .10, (.70, 0, 0), (0, 90, 0), 7)
@modele
def p_hachette(): rond("BoisClair", .022, .55, (0, 0, 0), (0, 0, 0), 6); boite("PierreFoncee", (.24, .045, .15), (.08, 0, .20), bev=.02); rond("Paille", .035, .08, (0, 0, .2), n=6)
@modele
def p_bolas():
    for i in range(3): a = i * 2.094; caillou("Pierre", (.13, .13, .13), (.38 * math.cos(a), .38 * math.sin(a), 0), i, 1); rond("Paille", .012, .38, (.19 * math.cos(a), .19 * math.sin(a), 0), (0, 90, i * 120), 5)
@modele
def p_couteau(): boite("BoisFonce", (.13, .03, .035), (-.1, 0, 0)); boite("Metal", (.2, .012, .045), (.06, 0, 0), bev=0); rond("Metal", .03, .09, (.2, 0, 0), (0, 90, 0), 4, r2=.001)
@modele
def fantome(): boite("Fantome", (1, 1, 1), (0, 0, .5), bev=0)
@modele
def fantome_rouge(): boite("FantomeRouge", (1, 1, 1), (0, 0, .5), bev=0)

@modele
def r_ferraille():
    boite("Rouille", (.5, .34, .03), (0, 0, .05), (8, 4, 20), .005); boite("Metal", (.36, .22, .03), (.08, .05, .13), (-12, 10, -30), .005); rond("Metal", .10, .06, (-.18, .16, .10), (30, 0, 0), 8); anneau("Rouille", .13, .03, (.2, -.16, .08), (10, 20, 0), 8)
    rond("Rouille", .03, .5, (-.05, -.15, .10), (0, 85, 40), 7); boite("Rouille", (.06, .30, .20), (-.24, -.05, .12), (0, 20, 10), .005)
@modele
def r_verre():
    for i, (x, y, a, h) in enumerate(((-.12, 0, 12, .34), (.05, .06, -8, .42), (.18, -.06, 20, .26), (0, -.14, -25, .22))): rond("Eau", .11, h, (x, y, h * .42), (a, a / 2, i * 50), 3, r2=.02)
    rond("Bleu", .06, .24, (.26, .14, .12), n=9); rond("Bleu", .025, .10, (.26, .14, .28), n=8)
@modele
def r_caoutchouc(): anneau("Charbon", .27, .10, (0, 0, .11), n=18); rond("Metal", .17, .10, (0, 0, .11), n=12); rond("PierreFoncee", .05, .13, (0, 0, .11), n=8)
@modele
def r_ressort():
    for k, (x, y, r) in enumerate(((-.12, 0, 0), (.14, .05, 80))):
        for i in range(7): anneau("Metal", .085, .014, (x if not k else x - .2 + i * .055, y, .04 + i * .055 if not k else .10), (12, 0, 0) if not k else (0, 78, 0), 10)
@modele
def r_tuyau():
    for x, y, z, a in ((0, -.09, .06, 8), (.03, .08, .06, -6), (0, 0, .16, 25)): rond("Metal", .05, .7, (x, y, z), (0, 90, a), 9); rond("Charbon", .036, .71, (x, y, z), (0, 90, a), 8, bev=0); rond("Rouille", .062, .05, (x + .3 * math.cos(math.radians(a)), y + .3 * math.sin(math.radians(a)), z), (0, 90, a), 9)
@modele
def r_acide():
    rond("Feuille", .13, .22, (0, 0, .12), n=10, r2=.05); rond("Feuille", .045, .12, (0, 0, .28), n=8); rond("Cuir", .05, .05, (0, 0, .36), n=8); caillou("Feuille", (.3, .26, .05), (.2, .08, .01), 3, 1)

from modeles_plus import ajouter
ajouter(globals())

def construire(nom):
    pieces.clear(); bpy.ops.object.select_all(action="DESELECT"); MODELES[nom]()
    for o in pieces:
        bpy.context.view_layer.objects.active = o
        for m in list(o.modifiers): bpy.ops.object.modifier_apply(modifier=m.name)
        o.select_set(True)
    bpy.context.view_layer.objects.active = pieces[0]; bpy.ops.object.transform_apply(location=True, rotation=True, scale=True); bpy.ops.object.join()
    o = bpy.context.object; o.name = o.data.name = "SM_" + nom; bpy.context.scene.cursor.location = (0, 0, 0); bpy.ops.object.origin_set(type="ORIGIN_CURSOR")
    bpy.ops.object.mode_set(mode="EDIT"); bpy.ops.mesh.select_all(action="SELECT"); bpy.ops.uv.cube_project(cube_size=1.0); bpy.ops.object.mode_set(mode="OBJECT"); bpy.ops.object.material_slot_remove_unused()
    return o
if __name__ == "__main__":
    os.makedirs(SORTIE, exist_ok=True); bpy.ops.wm.read_factory_settings(use_empty=True)
    objets = []
    choix = sys.argv[2].split(",") if len(sys.argv) > 2 else list(MODELES)
    for nom in choix:
        o = construire(nom); objets.append(o); bpy.ops.object.select_all(action="DESELECT"); o.select_set(True)
        bpy.ops.export_scene.fbx(filepath=f"{SORTIE}/SM_{nom}.fbx", use_selection=True, mesh_smooth_type="FACE", add_leaf_bones=False, bake_anim=False)
        print(nom, len(o.data.polygons), [round(x, 2) for x in o.dimensions], len(o.data.materials))
    for i, o in enumerate(objets): o.location = ((i % 9) * 4.6, -(i // 9) * 5, 0)
    bpy.ops.wm.save_as_mainfile(filepath=f"{SORTIE}/tout.blend")
