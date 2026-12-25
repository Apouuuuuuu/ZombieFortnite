# -*- coding: utf-8 -*-
# Les modèles des niveaux 18 à 80, faits avec quelques familles de formes. Chargé par modeles.py.
import math, random
from mathutils import Vector
def ajouter(g):
    boite, rond, caillou, anneau, buche, planches, modele, tons = (g[k] for k in "boite rond caillou anneau buche planches modele tons".split())
    g["COULEURS"].update({"Acier": (.16,.20,.26), "Jaune": (.75,.45,.02), "Militaire": (.12,.17,.07), "Blanc2": (.72,.74,.76), "Rouge": (.55,.03,.02), "Energie": (.05,.75,1), "Plasma": (.85,.08,.9), "Vert": (.15,.8,.12), "Ecran": (.10,.45,.75), "Neige": (.85,.9,.95), "Sable": (.55,.42,.24), "Boue": (.13,.10,.06), "Cuivre": (.65,.27,.10), "Contamine": (.20,.24,.10)})
    M = {}
    def dec(nom):
        def f(fn):
            fn.__name__ = nom; modele(fn); return fn
        return f
    def fais(nom, fn): dec(nom)(lambda: fn())
    # ---------- murs des autres âges ----------
    def mur_metal(x0, x1, z0, z1, corps, cadre, rivet, lum=None):
        n = max(1, round((x1 - x0) / .8)); w = (x1 - x0) / n
        for i in range(n): boite(corps, (w - .02, .16, z1 - z0 - .04), (x0 + w * (i + .5), 0, (z0 + z1) / 2)); 
        for i in range(n):
            for s in (-1, 1): boite(cadre, (.06, .06, z1 - z0 - .1), (x0 + w * (i + .5), s * .10, (z0 + z1) / 2))
        for z in (z0 + .06, z1 - .06): boite(cadre, (x1 - x0, .30, .12), ((x0 + x1) / 2, 0, z))
        if lum and z1 - z0 > 1:
            for s in (-1, 1): boite(lum, (x1 - x0 - .1, .02, .05), ((x0 + x1) / 2, s * .13, (z0 + z1) / 2), bev=0)
    for t, c, k, r, lu in (("metal", "Rouille", "Metal", "Metal", None), ("acier", "Acier", "Metal", "Metal", None), ("blinde", "Militaire", "Acier", "Metal", "Jaune")):
        def poteaux(k=k):
            for s in (-1, 1): boite(k, (.24, .34, 3.2), (s * 1.88, 0, 1.6), bev=.03)
        fais("mur_" + t, lambda c=c, k=k, r=r, lu=lu, p=poteaux: (mur_metal(-1.8, 1.8, 0, 3.2, c, k, r, lu), p()))
        fais("encadrement_" + t, lambda c=c, k=k, r=r, lu=lu, p=poteaux: (mur_metal(-1.8, -.8, 0, 2.55, c, k, r), mur_metal(.8, 1.8, 0, 2.55, c, k, r), mur_metal(-1.8, 1.8, 2.55, 3.2, c, k, r), p()))
        fais("fenetre_" + t, lambda c=c, k=k, r=r, lu=lu, p=poteaux: (mur_metal(-1.8, 1.8, 0, 1.3, c, k, r), mur_metal(-1.8, -.8, 1.3, 2.1, c, k, r), mur_metal(.8, 1.8, 1.3, 2.1, c, k, r), mur_metal(-1.8, 1.8, 2.1, 3.2, c, k, r), p()))
        def sol(c=c, k=k):
            for i in range(2):
                for j in range(2): boite(c, (1.97, 1.97, .10), (-1 + 2 * i, -1 + 2 * j, .05), bev=.02)
            for s in (-1, 1): boite(k, (4, .10, .12), (0, s * 1.93, .06)); boite(k, (.10, 4, .12), (s * 1.93, 0, .06))
        fais("sol_" + t, sol)
        def esc(c=c, k=k):
            for i in range(12): boite(c, (3.6, .36, .06), (0, -1.83 + i * .333, 3.2 * (i + 1) / 12 - .03))
            for s in (-1, 1): boite(k, (.10, 5.1, .30), (s * 1.85, 0, 1.5), (38.7, 0, 0)); 
        fais("rampe_" + t, esc)
    # ---------- portes ----------
    def battant(c, k, extra=None):
        boite(c, (1.54, .12, 2.46), (0, 0, 1.25), bev=.02)
        for z in (.4, 1.25, 2.1): boite(k, (1.5, .16, .10), (0, 0, z))
        for s in (-1, 1): boite("Metal", (.06, .06, .3), (.6, s * .11, 1.2))
        if extra:
            for s in (-1, 1): boite(extra, (.9, .02, .06), (0, s * .09, 1.7), bev=0)
    fais("porte_pierre", lambda: battant("PierreFoncee", "Pierre")); fais("porte_metal", lambda: battant("Rouille", "Metal")); fais("porte_sas", lambda: battant("Acier", "Metal", "Vert")); fais("porte_militaire", lambda: battant("Militaire", "Acier", "Jaune"))
    fais("porte_energie", lambda: ([boite("Energie", (1.54, .03, .12), (0, 0, .15 + i * .2), bev=0) for i in range(13)], [boite("Acier", (.08, .14, 2.5), (s * .77, 0, 1.25)) for s in (-1, 1)]))
    fais("herse", lambda: ([boite("Metal", (.07, .07, 2.5), (-.7 + i * .235, 0, 1.3)) for i in range(7)], [boite("Metal", (1.55, .09, .07), (0, 0, z)) for z in (.5, 1.1, 1.7, 2.3)], [rond("Metal", .05, .2, (-.7 + i * .235, 0, .06), (180, 0, 0), 5, r2=.002) for i in range(7)]))
    # ---------- machines ----------
    def machine(L, P, H, c, k, *opt):
        boite(k, (L + .1, P + .1, .14), (0, 0, .07)); boite(c, (L, P, H - .14), (0, 0, .14 + (H - .14) / 2), bev=.05)
        for i, o in enumerate(opt):
            if o == "ecran": boite("Metal", (.55, .06, .4), (-L / 4, -P / 2 - .02, H * .68)); boite("Ecran", (.47, .02, .32), (-L / 4, -P / 2 - .06, H * .68), bev=0); [boite(q, (.06, .03, .06), (-L / 4 - .15 + j * .15, -P / 2 - .05, H * .68 - .28), bev=0) for j, q in enumerate(("Rouge", "Jaune", "Vert"))]
            if o == "cheminee": rond(k, .16, 1.1, (L / 2 - .3, P / 4, H + .5), n=10); rond("Charbon", .19, .1, (L / 2 - .3, P / 4, H + 1.05), n=10)
            if o == "tapis": boite("Charbon", (L * .9, .55, .08), (0, -P / 2 - .35, .7)); [rond("Metal", .07, .58, (-L * .4 + j * L * .16, -P / 2 - .35, .7), (90, 0, 0), 8) for j in range(6)]; [boite(k, (.08, .08, .66), (s * L * .4, -P / 2 - .35, .33)) for s in (-1, 1)]; [boite("Metal", (.2, .2, .16), (-L * .25 + j * .5, -P / 2 - .35, .83)) for j in range(3)]
            if o == "cuve": rond("Metal", .38, H * .9, (L / 2 + .45, 0, H * .45), n=14); [anneau(k, .39, .03, (L / 2 + .45, 0, z), n=14) for z in (H * .2, H * .7)]; rond("Metal", .38, .2, (L / 2 + .45, 0, H * .95), n=14, r2=.1)
            if o == "tuyaux": [rond("Cuivre", .05, H * .9, (-L / 2 - .08, -P / 4 + j * .2, H * .5), n=8) for j in range(3)]; rond("Cuivre", .05, .5, (-L / 2 - .08, -P / 4 + .2, H * .9), (90, 0, 0), 8)
            if o == "roue": rond("Metal", H * .3, .12, (0, -P / 2 - .08, H * .55), (90, 0, 0), 14); rond(k, H * .1, .2, (0, -P / 2 - .1, H * .55), (90, 0, 0), 8); [boite(k, (H * .52, .05, .05), (0, -P / 2 - .15, H * .55), (0, a, 0)) for a in (0, 60, 120)]
            if o == "bras": boite("Jaune", (.16, .16, .8), (0, P / 4, H + .4)); boite("Jaune", (.13, .9, .13), (0, -.1, H + .8), (12, 0, 0)); boite("Metal", (.2, .12, .3), (0, -.55, H + .58))
            if o == "feu": boite("Charbon", (L * .4, .08, .34), (0, -P / 2 - .01, .5)); boite("Feu", (L * .34, .05, .18), (0, -P / 2 - .05, .44), bev=0)
            if o == "antenne": rond("Metal", .03, 1.2, (-L / 3, P / 4, H + .6), n=6); caillou("Rouge", (.12,) * 3, (-L / 3, P / 4, H + 1.2), 0, 1, 0)
            if o == "energie": [boite("Energie", (.05, .03, H * .6), (s * L * .42, -P / 2 - .02, H * .5), bev=0) for s in (-1, 1)]
            if o == "plasma": caillou("Plasma", (.4,) * 3, (0, 0, H + .28), 0, 2, 0); anneau("Metal", .3, .04, (0, 0, H + .12))
            if o == "ventil": anneau("Metal", H * .32, .05, (0, -P / 2 - .06, H * .55), (90, 0, 0), 16); [boite("Metal", (.09, .03, H * .58), (0, -P / 2 - .05, H * .55), (0, a, 14)) for a in (0, 60, 120)]
            if o == "outils": [boite("Metal", (.06, .04, .4), (-L / 3 + j * .25, -P / 2 - .03, H * .6)) for j in range(3)]
            if o == "vitre": boite("Eau", (L * .8, .03, H * .5), (0, -P / 2 - .01, H * .6), bev=0)
            if o == "plan": boite("BoisClair", (L + .16, P + .16, .08), (0, 0, H + .04)); boite("Metal", (.3, .2, .2), (L / 4, 0, H + .18)); boite("Metal", (.5, .08, .08), (-L / 5, .05, H + .12), (0, 0, 25))
    for nom, a in {
        "marmite": None, "atelier_d_armes": None, "garage": None, "laboratoire": (1.9, .8, .95, "Blanc2", "Metal", "vitre", "tuyaux", "ecran"),
        "chaine_d_assemblage": (2.6, .9, 1.4, "Jaune", "Metal", "tapis", "ecran", "bras"), "forge_a_acier": (2.0, 1.5, 1.7, "PierreFoncee", "Acier", "feu", "cheminee", "tuyaux"), "chaine_d_armement": (2.6, .9, 1.4, "Militaire", "Metal", "tapis", "ecran", "bras"),
        "chaine_d_assemblage_ii": (2.8, 1.0, 1.7, "Orange", "Acier", "tapis", "ecran", "bras", "energie"), "four_electrique": (1.7, 1.4, 1.7, "Acier", "Metal", "feu", "energie", "ecran"), "table_de_soins_electrique": (1.9, .85, 1.0, "Blanc2", "Acier", "ecran", "energie", "vitre"),
        "cuisiniere_electrique": (1.3, .8, 1.0, "Blanc2", "Metal", "feu", "ecran"), "raffinerie": (2.2, 1.4, 2.0, "Metal", "Rouille", "cuve", "tuyaux", "cheminee", "ecran"), "chaine_d_armement_ii": (2.8, 1.0, 1.7, "Militaire", "Acier", "tapis", "ecran", "bras", "energie"),
        "raffinerie_avancee": (2.6, 1.6, 2.5, "Acier", "Jaune", "cuve", "tuyaux", "cheminee", "energie", "ecran"), "four_geant": (2.8, 2.2, 2.6, "Acier", "Rouille", "feu", "cheminee", "tuyaux", "energie"), "etabli_de_pointe": (2.2, 1.0, 1.0, "Acier", "Metal", "energie", "ecran", "plan", "plasma"),
        "generateur_a_manivelle": (.9, .7, .8, "BoisFonce", "Metal", "roue"), "generateur_a_essence": (1.5, .9, 1.0, "Rouge", "Metal", "ventil", "cheminee"), "generateur_a_charbon": (1.9, 1.3, 1.5, "Rouille", "Metal", "feu", "cheminee", "tuyaux"),
        "batterie_de_stockage": (1.2, .7, 1.4, "Acier", "Metal", "energie", "ecran"), "grand_generateur": (3.0, 1.6, 2.0, "Jaune", "Acier", "ventil", "cheminee", "cuve", "ecran"), "generateur_a_noyau": (2.0, 2.0, 1.4, "Acier", "Metal", "plasma", "energie", "ecran"),
        "pompe_a_eau": (1.1, .8, 1.0, "Bleu", "Metal", "cuve", "tuyaux", "roue"), "armurerie": (1.6, .6, 2.0, "Militaire", "Metal", "outils", "ecran"), "refrigerateur": (1.0, .8, 2.0, "Blanc2", "Metal", "ecran"),
        "duplicateur": (1.6, 1.6, 1.2, "Acier", "Metal", "plasma", "energie", "ecran", "tuyaux"), "infirmerie_de_pointe": (2.2, 1.0, 1.4, "Blanc2", "Acier", "energie", "ecran", "vitre", "antenne"), "centre_de_commande": (2.6, .9, 1.1, "Acier", "Metal", "ecran", "energie", "antenne"),
        "radio": (.8, .5, .6, "BoisFonce", "Metal", "ecran", "antenne"), "chauffage_electrique": None, "ventilateur": (1.2, .5, 1.5, "Acier", "Metal", "ventil"), "coffre_en_acier": (1.4, .8, 1.0, "Acier", "Metal", "roue"),
        "coffre_blinde": (1.5, .95, 1.3, "Militaire", "Acier", "roue", "ecran"), "coffre_quantique": (1.4, .95, 1.1, "Acier", "Metal", "energie", "plasma"), "purificateur_d_air": (2.4, 2.0, 2.4, "Blanc2", "Acier", "ventil", "cuve", "tuyaux", "energie"), "teleporteur": None}.items():
        if a: fais(nom, lambda a=a: machine(*a))
    @dec("atelier_d_armes")
    def _():
        # Un établi d'armurier : étau, fusils au râtelier, caisse de munitions, meule et obus.
        boite("BoisFonce", (2.3, 1.0, .10), (0, 0, .95)); boite("Acier", (2.34, 1.04, .04), (0, 0, 1.01))
        for x in (-1.0, 1.0):
            for y in (-.4, .4): boite("Acier", (.14, .14, .92), (x, y, .46))
        boite("Metal", (2.0, .8, .05), (0, 0, .30)); boite("BoisFonce", (2.3, .08, 1.3), (0, .50, 1.65)); boite("Acier", (2.34, .12, .08), (0, .50, 2.32))
        # le râtelier : trois fusils
        for i in range(3):
            z = 1.35 + i * .32
            boite("BoisFonce", (.50, .05, .13), (-.75, .43, z - .03)); boite("Charbon", (1.05, .05, .07), (-.02, .43, z)); boite("Charbon", (.22, .05, .16), (-.38, .43, z - .09)); rond("Metal", .022, .5, (.72, .43, z + .005), (0, 90, 0), 6)
            for x in (-.6, .45): boite("Acier", (.05, .10, .09), (x, .42, z - .07))
        # l'étau
        boite("Acier", (.34, .26, .10), (.72, -.22, 1.08)); boite("Acier", (.10, .26, .26), (.62, -.22, 1.24)); boite("Acier", (.10, .26, .26), (.82, -.22, 1.24)); rond("Metal", .025, .5, (.72, -.42, 1.2), (90, 0, 0), 6); boite("Rouille", (.26, .04, .04), (.72, -.66, 1.2))
        # un canon serré dans l'étau, la caisse de munitions, des obus
        rond("Charbon", .035, .7, (.72, -.2, 1.34), (0, 90, 30), 8)
        boite("Militaire", (.55, .34, .30), (-.72, -.12, 1.18), bev=.03); boite("Jaune", (.30, .02, .10), (-.72, -.30, 1.2), bev=0); boite("Acier", (.58, .37, .05), (-.72, -.12, 1.35))
        for i in range(5): rond("Jaune", .035, .16, (-.2 + i * .09, -.28, 1.11), n=7); rond("Cuivre", .035, .07, (-.2 + i * .09, -.28, 1.225), n=7, r2=.005)
        # la meule
        boite("Acier", (.26, .2, .22), (.1, .12, 1.14)); rond("Pierre", .17, .07, (.1, -.02, 1.3), (90, 0, 0), 12); rond("Metal", .04, .1, (.1, -.02, 1.3), (90, 0, 0), 8)
        boite("Rouge", (.5, .4, .34), (-.6, 0, .50), bev=.03); boite("Metal", (.14, .03, .03), (-.6, -.21, .52))
    @dec("chauffage_electrique")
    def _():
        # Un radiateur à ailettes sur pieds, avec ses résistances rougeoyantes et son câble.
        for s in (-1, 1): boite("Acier", (.10, .46, .08), (s * .5, 0, .04)); boite("Acier", (.07, .07, .22), (s * .5, 0, .17))
        boite("Acier", (1.3, .26, .10), (0, 0, .30)); boite("Acier", (1.3, .26, .08), (0, 0, 1.10))
        for i in range(11): boite("Blanc2", (.07, .30, .72), (-.6 + i * .12, 0, .70), bev=.02)
        for i in range(10): boite("Feu", (.035, .16, .62), (-.54 + i * .12, 0, .70), bev=0)
        boite("Charbon", (.20, .30, .90), (.78, 0, .70), bev=.03); rond("Rouge", .045, .04, (.78, -.16, .95), (90, 0, 0), 10); rond("Metal", .035, .04, (.78, -.16, .78), (90, 0, 0), 8); boite("Vert", (.05, .02, .05), (.78, -.155, .62), bev=0)
        for s in (-1, 1): rond("Metal", .02, 1.3, (0, s * .15, 1.17), (0, 90, 0), 6)
        boite("Metal", (.5, .04, .04), (0, 0, 1.24)); 
        for i, (x, y) in enumerate(((.95, .1), (1.1, .22), (1.2, .1), (1.32, .2))): rond("Charbon", .025, .2, (x, y, .03), (0, 90, 40 if i % 2 else -40), 6)
        boite("Charbon", (.1, .07, .06), (1.42, .15, .03))
    @dec("marmite")
    def _():
        for a in (0, 120, 240): buche(.04, 1.7, (.45 * math.cos(math.radians(a)), .45 * math.sin(math.radians(a)), .8), (28 * math.sin(math.radians(a)), -28 * math.cos(math.radians(a)), 0), 6)
        rond("Charbon", .28, .5, (0, 0, .62), n=12, r2=.40); rond("Orange", .36, .03, (0, 0, .86), n=12, bev=0); anneau("Metal", .40, .03, (0, 0, .87), n=12)
        for r, x in ((.16, 0), (.10, .15), (.10, -.14)): rond("Feu", r, .4, (x, 0, .2), n=6, r2=.004)
        for i in range(6): caillou("Pierre", (.2, .18, .16), (.5 * math.cos(i * 1.05), .5 * math.sin(i * 1.05), .05), i, 1)
    @dec("garage")
    def _():
        boite("PierreFoncee", (3.6, 3.4, .08), (0, 0, .04))
        for x in (-1.7, 1.7):
            for y in (-1.55, 1.55): boite("Rouille", (.16, .16, 2.8), (x, y, 1.4))
        boite("Metal", (3.9, 3.7, .08), (0, 0, 2.86), (5, 0, 0)); boite("BoisFonce", (3.2, .1, .9), (0, 1.55, 1.3)); [anneau("Charbon", .28, .10, (-1.2 + i * .1, 1.2, .25 + i * .18), n=12) for i in range(3)]
        for s in (-1, 1): boite("Jaune", (.12, 2.6, .12), (s * .7, 0, .35)); boite("Metal", (.2, .2, .3), (s * .7, .9, .2)); boite("Metal", (.2, .2, .3), (s * .7, -.9, .2))
        boite("Rouge", (.7, .45, .8), (1.2, 1.1, .45)); [boite("Metal", (.6, .02, .03), (1.2, .87, .25 + j * .2)) for j in range(4)]
    @dec("teleporteur")
    def _():
        rond("Acier", 1.3, .2, (0, 0, .1), n=20); rond("Energie", .95, .04, (0, 0, .22), n=20, bev=0); [boite("Acier", (.22, .22, 2.2), (1.15 * math.cos(a), 1.15 * math.sin(a), 1.1)) for a in (.8, 2.35, 3.93, 5.5)]; anneau("Metal", 1.15, .07, (0, 0, 2.25), n=20); [caillou("Energie", (.2,) * 3, (1.15 * math.cos(a), 1.15 * math.sin(a), 2.35), 0, 1, 0) for a in (.8, 2.35, 3.93, 5.5)]
    @dec("panneau_solaire")
    def _():
        buche(.07, 1.2, (0, 0, .6), (0, 0, 0), 8); boite("Metal", (2.3, 1.4, .06), (0, 0, 1.35), (-32, 0, 0)); [boite("Bleu", (.70, .62, .03), (-.75 + i * .75, (-.33 + j * .66) * .85, 1.40 + (-.33 + j * .66) * -.53), (-32, 0, 0), bev=0) for i in range(3) for j in (0, 1)]
    @dec("eolienne")
    def _():
        rond("Blanc2", .22, 5.6, (0, 0, 2.8), n=10, r2=.12); boite("Blanc2", (.4, .8, .4), (0, 0, 5.7), bev=.06); rond("Rouge", .16, .2, (0, -.5, 5.7), (90, 0, 0), 10, r2=.04)
        for a in (90, 210, 330): boite("Blanc2", (2.1, .05, .24), (1.05 * math.cos(math.radians(a)), -.48, 5.7 + 1.05 * math.sin(math.radians(a))), (0, -a, 0))
        boite("PierreFoncee", (1, 1, .2), (0, 0, .1), bev=.03)
    def mine(c, k="Metal"):
        boite("PierreFoncee", (1.8, .16, .16), (0, .7, .1))
        for s in (-1, 1): buche(.09, 2.0, (s * .75, .5, 1.0), (0, 0, 0), 7)
        buche(.09, 1.9, (0, .5, 2.0), (0, 90, 0), 7); boite("Charbon", (1.4, .3, 1.8), (0, .75, .95)); caillou("Pierre", (2.6, 1.4, 2.8), (0, 1.35, .8), 3)
        for s in (-1, 1): boite(k, (.05, 2.2, .05), (s * .3, -.4, .06))
        for i in range(5): boite("BoisFonce", (.9, .12, .05), (0, -1.3 + i * .45, .03))
        boite("Rouille", (.75, .95, .45), (0, -.75, .45)); [rond("Metal", .14, .06, (sx * .36, -.75 + sy * .3, .16), (0, 90, 0), 10) for sx in (-1, 1) for sy in (-1, 1)]
        for i in range(7): caillou(c, (.28, .26, .24), ((i % 3 - 1) * .2, -1.0 + (i // 3) * .25, .72 + .04 * i), i, 1, .4)
    fais("mine_de_ferraille", lambda: mine("Rouille")); fais("mine_de_charbon", lambda: mine("Charbon")); fais("mine_de_soufre", lambda: mine("Jaune"))
    def foreuse(c, k, h, p):
        for x in (-1, 1):
            for y in (-1, 1): boite(k, (.14, .14, h), (x * .7, y * .7, h / 2), (y * 5, -x * 5, 0))
        for z in (h * .35, h * .7): [boite(k, (1.5, .08, .08), (0, s * .65, z)) for s in (-1, 1)]; [boite(k, (.08, 1.5, .08), (s * .65, 0, z)) for s in (-1, 1)]
        boite(c, (.9, .9, .7), (0, 0, h - .2), bev=.05); rond("Metal", .10, h * .8, (0, 0, h * .4), n=8); rond("Metal", .30, .7, (0, 0, .4), (180, 0, 0), 10, r2=.02); [anneau("Metal", .14 + i * .05, .03, (0, 0, .2 + i * .14), (12, 0, 0), 10) for i in range(4)]
        for i in range(p): caillou("Terre", (.5, .45, .3), (.6 * math.cos(i * 1.3), .6 * math.sin(i * 1.3), .08), i, 1)
    fais("foreuse", lambda: foreuse("Jaune", "Metal", 2.6, 5)); fais("foreuse_chauffante", lambda: (foreuse("Orange", "Acier", 3.0, 3), [anneau("Feu", .4, .04, (0, 0, .5 + i * .3), n=12) for i in range(3)])); fais("extracteur_profond", lambda: (foreuse("Militaire", "Acier", 3.6, 6), boite("Energie", (.5, .03, .3), (0, -.47, 3.4), bev=0)))
    def derrick(c, h, n):
        boite("PierreFoncee", (2.6, 1.4, .16), (0, 0, .08)); [boite(c, (.12, .12, h), (x * .35 + .1, y * .35, h / 2), (y * 8, -x * 8, 0)) for x in (-1, 1) for y in (-1, 1)]; boite(c, (2.6 * n, .2, .22), (0, 0, h), (0, 10, 0), bev=.03); boite("Charbon", (.35, .4, .7), (-1.25 * n, 0, h - .1 + .2 * n), (0, 10, 0), bev=.08); boite("Metal", (.35, .4, .5), (1.2 * n, 0, h - .45), (0, 10, 0)); rond("Metal", .03, h - .3, (-1.3 * n, 0, h / 2), n=6); rond("Metal", .14, .4, (-1.3 * n, 0, .3), n=10); rond("Rouge", .32, .8, (1.0, .45, .5), n=12)
    fais("pompe_a_petrole", lambda: derrick("Jaune", 1.9, 1)); fais("derrick", lambda: (derrick("Rouge", 2.5, 1.25), [boite("Metal", (.08, .08, 5), (x * .5, .9 + y * .4, 2.5), (y * 4, -x * 4, 0)) for x in (-1, 1) for y in (-1, 1)]))
    @dec("serre")
    def _():
        for s in (-1, 1): boite("Bois", (2.9, .12, .4), (0, s * 1.05, .2)); boite("Bois", (.12, 2.1, .4), (s * 1.4, 0, .2)); [boite("Blanc2", (.06, .06, 1.6), (x, s * 1.05, 1.1)) for x in (-1.4, 0, 1.4)]
        boite("Terre", (2.7, 2, .3), (0, 0, .15)); [boite("Blanc2", (.06, 1.3, .06), (x, s * .52, 2.15), (s * -30, 0, 0)) for x in (-1.4, 0, 1.4) for s in (-1, 1)]; boite("Blanc2", (2.9, .06, .06), (0, 0, 2.45))
        for i in range(5):
            for j in range(3): [rond("Feuille", .08, .45, (-1.1 + i * .55 + .07 * math.cos(q * 1.57), -.6 + j * .6 + .07 * math.sin(q * 1.57), .5), (25 * -math.sin(q * 1.57), 25 * math.cos(q * 1.57), 0), 4, r2=.004) for q in range(3)]
        for i in range(6): caillou("Rouge" if i % 2 else "Orange", (.16,) * 3, (-1.0 + i * .4, -.35 + (i % 3) * .35, .5), i, 1, .1)
    fais("ferme_automatique", lambda: (M_serre(), boite("Jaune", (.12, 2.2, .12), (0, 0, 1.6)), boite("Metal", (.3, .3, .5), (0, .3, 1.3)), boite("Energie", (.2, .02, .2), (0, .14, 1.3), bev=0)))
    M_serre = lambda: g["MODELES"]["serre"]()
    fais("tapis_roulant", lambda: (boite("Charbon", (3.9, .9, .08), (0, 0, .55)), [rond("Metal", .08, .94, (-1.8 + i * .4, 0, .52), (90, 0, 0), 8) for i in range(10)], [boite("Jaune", (3.9, .06, .16), (0, s * .5, .55)) for s in (-1, 1)], [boite("Metal", (.1, .8, .5), (x, 0, .25)) for x in (-1.6, 0, 1.6)]))
    fais("citerne", lambda: (rond("Metal", .85, 2.6, (0, 0, 1.15), (0, 90, 0), 18), [anneau("Rouille", .87, .05, (x, 0, 1.15), (0, 90, 0), 18) for x in (-.9, 0, .9)], [boite("PierreFoncee", (.3, 1.5, .5), (x, 0, .25)) for x in (-.8, .8)], rond("Rouge", .16, .16, (1.36, 0, .8), (0, 90, 0), 10)))
    # ---------- vie et décoration ----------
    fais("table_de_cartes", lambda: (boite("BoisFonce", (2, 1.2, .1), (0, 0, .85)), [boite("Bois", (.12, .12, .8), (x * .85, y * .45, .4)) for x in (-1, 1) for y in (-1, 1)], boite("Toile", (1.7, 1.0, .02), (0, 0, .91), bev=0), boite("Bleu", (.5, .35, .02), (-.4, .1, .925), bev=0), boite("Feuille", (.6, .4, .02), (.3, -.15, .925), bev=0), [rond("Rouge", .04, .14, (x, y, .99), n=6, r2=.01) for x, y in ((-.5, .2), (.35, -.1), (.6, .3))]))
    fais("infirmerie", lambda: (boite("Blanc2", (1.0, 2.2, .14), (-.5, 0, .55), bev=.05), [boite("Metal", (.06, .06, .5), (-.5 + x * .42, y * .95, .25)) for x in (-1, 1) for y in (-1, 1)], boite("Rouge", (.9, .9, .05), (-.5, -.5, .64)), boite("Blanc2", (.8, .5, 1.5), (.75, .7, .75), bev=.03), boite("Rouge", (.36, .02, .10), (.75, .44, 1.1), bev=0), boite("Rouge", (.10, .02, .36), (.75, .44, 1.1), bev=0), rond("Metal", .02, 1.8, (.2, .9, .9), n=6), caillou("Eau", (.16, .08, .24), (.2, .9, 1.7), 0, 1, 0)))
    def lit(c, d, haut=1):
        for k in range(haut):
            z = 1.35 * k; boite(d, (1.7 if haut == 1 else 1.2, 2.3, .22), (0, 0, z + .3), bev=.03); boite("Toile", (1.55 if haut == 1 else 1.05, 2.15, .22), (0, 0, z + .5), bev=.07); boite(c, (1.6 if haut == 1 else 1.1, 1.4, .12), (0, -.35, z + .6), bev=.05); [boite("Blanc2", (.6, .38, .16), (x, .8, z + .66), bev=.06) for x in ((-.4, .4) if haut == 1 else (0,))]
        boite(d, (1.8 if haut == 1 else 1.25, .12, 1.2 if haut == 1 else 2.4), (0, 1.15, .6 if haut == 1 else 1.2)); 
        if haut > 1: boite(d, (1.25, .12, 2.4), (0, -1.15, 1.2)); [boite("Metal", (.4, .05, .05), (.75, -.9, .3 + i * .3)) for i in range(6)]
    fais("bon_lit", lambda: lit("Bleu", "BoisFonce")); fais("lits_superposes", lambda: lit("Militaire", "Bois", 2))
    fais("salle_d_entrainement", lambda: (boite("Bleu", (3.4, 3.0, .08), (0, 0, .04)), buche(.09, 2.4, (-1.1, 1, 1.2), (0, 0, 0), 8), buche(.07, 1.2, (-.6, 1, 2.35), (0, 90, 0), 8), rond("Cuir", .24, 1.1, (-.2, 1, 1.4), n=12), boite("Tissu", (.5, 1.4, .12), (.9, 0, .5), bev=.04), [boite("Metal", (.08, .08, .9), (.9 + s * .5, .5, .45)) for s in (-1, 1)], rond("Metal", .03, 1.9, (.9, .5, .95), (0, 90, 0), 8), [rond("Charbon", .24, .12, (.9 + s * .8, .5, .95), (0, 90, 0), 12) for s in (-1, 1)]))
    fais("lampe", lambda: (rond("Acier", .25, .1, (0, 0, .05), n=12), rond("Metal", .05, 2.4, (0, 0, 1.2), n=8), boite("Metal", (.7, .12, .12), (.3, 0, 2.4)), rond("Acier", .22, .2, (.6, 0, 2.3), n=10, r2=.12), caillou("Paille", (.22, .22, .16), (.6, 0, 2.18), 0, 1, 0)))
    fais("enseigne_lumineuse", lambda: ([boite("Acier", (.1, .1, 2.2), (s * 1.1, 0, 1.1)) for s in (-1, 1)], boite("Charbon", (2.6, .14, 1.0), (0, 0, 2.0)), [boite("Plasma", (2.4, .03, .05), (0, -.09, z), bev=0) for z in (1.58, 2.42)], [boite("Energie", (.08, .03, .5), (-.8 + i * .4, -.09, 2.0), (0, 25 * (-1) ** i, 0), bev=0) for i in range(5)]))
    fais("ecran_geant", lambda: ([boite("Acier", (.16, .3, 1.2), (s * 1.3, 0, .6)) for s in (-1, 1)], boite("Charbon", (3.6, .18, 2.1), (0, 0, 2.1), bev=.03), boite("Ecran", (3.35, .03, 1.85), (0, -.10, 2.1), bev=0), [boite("Vert", (.3, .02, .3 + .25 * i), (-1.2 + i * .5, -.13, 1.5 + .125 * i), bev=0) for i in range(5)]))
    fais("piscine", lambda: ([boite("Blanc2", (3.8, .25, .6), (0, s * 1.75, .3), bev=.05) for s in (-1, 1)], [boite("Blanc2", (.25, 3.8, .6), (s * 1.75, 0, .3), bev=.05) for s in (-1, 1)], boite("Eau", (3.4, 3.4, .06), (0, 0, .46), bev=0), anneau("Orange", .35, .12, (.7, .5, .55), n=14), [boite("Metal", (.05, .05, .9), (-1.7, y, .75)) for y in (-.25, .25)]))
    fais("monument", lambda: (boite("PierreFoncee", (3, 3, .4), (0, 0, .2), bev=.05), boite("Pierre", (2.2, 2.2, .4), (0, 0, .6), bev=.05), boite("Pierre", (1.0, 1.0, 3.4), (0, 0, 2.5), bev=.08), rond("Jaune", .72, .9, (0, 0, 4.6), (0, 0, 45), 4, r2=.01), [boite("Energie", (.04, .02, 2.6), (x, -.51, 2.5), bev=0) for x in (-.25, .25)], caillou("Os", (.5, .5, .5), (0, -.62, 1.1), 0, 2, .08)))
    # ---------- défenses au sol et murs ----------
    fais("fosse", lambda: (boite("Charbon", (2.4, 2.4, .02), (0, 0, .02), bev=0), [boite("Terre", (3.0, .4, .16), (0, s * 1.35, .06), bev=.05) for s in (-1, 1)], [boite("Terre", (.4, 3.0, .16), (s * 1.35, 0, .06), bev=.05) for s in (-1, 1)], [buche(.05, 2.7, (-1 + i * .5, 0, .1), (90, 0, i * 5), 5) for i in range(5)], [rond("BoisClair", .07, .5, (x, y, .2), n=5, r2=.004) for x in (-.7, 0, .7) for y in (-.7, 0, .7)]))
    def mineu(c, n=1):
        for x, y in (((0, 0),) if n == 1 else ((-.55, -.45), (.55, -.45), (0, .55))): rond("Militaire", .34, .12, (x, y, .07), n=14, bev=.03); rond("Metal", .20, .06, (x, y, .15), n=12); caillou(c, (.13, .13, .08), (x, y, .19), 0, 1, 0); [rond("Metal", .02, .12, (x + .24 * math.cos(a), y + .24 * math.sin(a), .16), n=5) for a in (0, 2.1, 4.2)]
    for nom, c, n in (("mine", "Rouge", 1), ("mine_electrique", "Energie", 1), ("mine_a_acide", "Vert", 1), ("mine_gelante", "Neige", 1), ("mine_a_fragmentation", "Orange", 3), ("mine_a_plasma", "Plasma", 1)): fais(nom, lambda c=c, n=n: mineu(c, n))
    fais("plaque_electrique", lambda: (boite("Acier", (2.6, 2.6, .10), (0, 0, .05), bev=.03), [boite("Energie", (2.3, .05, .03), (0, -.9 + i * .45, .11), bev=0) for i in range(5)], [rond("Metal", .10, .16, (x * 1.2, y * 1.2, .1), n=8) for x in (-1, 1) for y in (-1, 1)]))
    fais("barricade_en_pierre", lambda: ([caillou(("Pierre", "PierreFoncee")[i % 2], (.8, .7, .6), (-1.0 + (i % 4) * .68 + .3 * (i // 4), 0, .25 + .45 * (i // 4)), i) for i in range(10)], [rond("BoisClair", .07, 1.0, (-1 + i * .7, -.35, .7), (40, 0, 0), 6, r2=.004) for i in range(4)]))
    def herisson(c, k, lum=None):
        for x in (-.85, .85): [boite(c, (.16, .16, 1.9), (x, 0, .75), (a, b, 0)) for a, b in ((45, 0), (-45, 0), (0, 45))]
        boite(k, (2.7, .16, .5), (0, -.2, .85), (-14, 0, 0), bev=.03); [boite(lum or "Metal", (.5, .03, .06), (-1 + i, -.31, .9), (-14, 0, 0), bev=0) for i in range(3)]
    fais("barricade_en_metal", lambda: herisson("Rouille", "Metal")); fais("barricade_blindee", lambda: herisson("Acier", "Militaire", "Jaune")); fais("barricade_irradiee", lambda: herisson("Acier", "Charbon", "Vert"))
    fais("chaudron_d_huile", lambda: ([buche(.09, 1.8, (s * .7, 0, .9), (0, 0, 0), 8) for s in (-1, 1)], buche(.07, 1.6, (0, 0, 1.7), (0, 90, 0), 8), rond("Charbon", .32, .6, (0, 0, 1.1), n=14, r2=.46), rond("Jaune", .42, .03, (0, 0, 1.38), n=14, bev=0), rond("Feu", .2, .5, (0, 0, .35), n=6, r2=.004), rond("Feu", .12, .35, (.2, .1, .28), n=6, r2=.004)))
    fais("barbeles_electriques", lambda: (g["MODELES"]["barbeles"](), [caillou("Energie", (.12,) * 3, (x, 0, 1.22), 0, 1, 0) for x in (-1.7, 0, 1.7)], boite("Acier", (.4, .3, .5), (1.6, .5, .25))))
    fais("lames_tournantes", lambda: (boite("Acier", (3.6, .5, .5), (0, 0, .25), bev=.04), [(rond("Metal", .45, .05, (x, 0, .75), (90, 0, 0), 12), [boite("Metal", (.16, .06, .16), (x + .46 * math.cos(a * .785), 0, .75 + .46 * math.sin(a * .785)), (0, 45 - a * 45, 0)) for a in range(8)]) for x in (-1.2, 0, 1.2)], boite("Jaune", (3.6, .02, .1), (0, -.26, .3), bev=0)))
    fais("mur_electrifie", lambda: (mur_metal(-1.8, 1.8, 0, 3.2, "Acier", "Metal", "Metal"), [boite("Energie", (3.6, .03, .05), (0, s * .14, z), bev=0) for z in (.6, 1.2, 1.8, 2.4) for s in (-1, 1)], [boite("Metal", (.2, .3, 3.2), (s * 1.88, 0, 1.6)) for s in (-1, 1)]))
    fais("mur_aimante", lambda: (mur_metal(-1.8, 1.8, 0, 3.2, "Acier", "Metal", "Metal"), [(boite("Rouge", (.5, .3, .35), (x, -.2, z)), boite("Metal", (.5, .3, .12), (x, -.2, z - .22))) for x in (-1, 0, 1) for z in (.9, 2.2)], [boite("Metal", (.2, .3, 3.2), (s * 1.88, 0, 1.6)) for s in (-1, 1)]))
    fais("mur_laser", lambda: ([boite("Acier", (.3, .4, 3.0), (s * 1.85, 0, 1.5), bev=.04) for s in (-1, 1)], [boite("Rouge", (3.4, .03, .04), (0, 0, .3 + i * .3), bev=0) for i in range(9)], [caillou("Plasma", (.14,) * 3, (s * 1.67, 0, .3 + i * .6), 0, 1, 0) for s in (-1, 1) for i in range(5)]))
    # ---------- tourelles : l'avant est vers -Y ----------
    def pied(c="Acier", h=.9, bois=False):
        if bois: [buche(.07, 1.2, (.4 * math.cos(a), .4 * math.sin(a), .5), (22 * math.sin(a), -22 * math.cos(a), 0), 6) for a in (.5, 2.6, 4.7)]
        else: rond("PierreFoncee", .75, .16, (0, 0, .08), n=8); rond(c, .3, h, (0, 0, h / 2), n=10, r2=.2); rond("Metal", .34, .12, (0, 0, h), n=12)
    def tube(c, r, l, x, z, y0=-.2, n=10): rond(c, r, l, (x, y0 - l / 2, z), (90, 0, 0), n)
    def tete(c, z=1.25, w=.7): boite(c, (w, .8, .5), (0, .05, z), bev=.06); boite("Metal", (w * .5, .3, .3), (0, .5, z)); boite("Ecran", (.16, .02, .10), (w * .3, -.36, z + .15), bev=0)
    def tr(nom, f): fais(nom, f)
    tr("tourelle_automatique_niv_1", lambda: (pied(), tete("Rouille"), tube("Metal", .06, .8, 0, 1.25))); tr("tourelle_automatique_niv_2", lambda: (pied(), tete("Acier"), [tube("Metal", .06, .9, x, 1.25) for x in (-.14, .14)], rond("Metal", .03, .5, (.25, .2, 1.7), n=6))); tr("tourelle_automatique_niv_3", lambda: (pied(), tete("Militaire", w=.9), [tube("Metal", .06, 1.1, x, z) for x in (-.2, .2) for z in (1.15, 1.35)], [boite("Jaune", (.3, .5, .4), (s * .6, .1, 1.25)) for s in (-1, 1)]))
    tr("tourelle_a_pompe", lambda: (pied(), tete("Rouge"), tube("Metal", .16, .7, 0, 1.25), boite("BoisFonce", (.22, .3, .12), (0, -.6, 1.05)))); tr("tourelle_a_acide", lambda: (pied(), tete("Acier"), tube("Metal", .10, .7, 0, 1.25), [rond("Vert", .2, .7, (s * .5, .1, 1.35), n=10) for s in (-1, 1)])); tr("tourelle_lance_flammes", lambda: (pied(), tete("Orange"), tube("Metal", .09, .9, 0, 1.25), rond("Feu", .1, .3, (0, -1.25, 1.25), (90, 0, 0), 7, r2=.01), [rond("Rouge", .2, .8, (s * .5, .15, 1.35), n=10) for s in (-1, 1)]))
    tr("tourelle_lance_missiles", lambda: (pied(), boite("Militaire", (1.5, .9, .3), (0, 0, 1.15), bev=.05), [(boite("Acier", (.55, 1.0, .5), (s * .48, 0, 1.5), (8, 0, 0)), [rond("Rouge", .09, .2, (s * .48 + a * .13, -.52, 1.5 + b * .12), (90, 0, 0), 8, r2=.01) for a in (-1, 1) for b in (-1, 1)]) for s in (-1, 1)]))
    tr("tourelle_givrante", lambda: (pied(), tete("Blanc2"), rond("Neige", .14, .7, (0, -.65, 1.25), (90, 0, 0), 10, r2=.26), [caillou("Neige", (.3, .3, .5), (s * .5, .1, 1.45), s + 3, 1, .3) for s in (-1, 1)])); tr("tourelle_mitrailleuse", lambda: (pied(), tete("Militaire", w=.9), [tube("Metal", .035, 1.1, .13 * math.cos(a * 1.047), 1.25 + .13 * math.sin(a * 1.047)) for a in range(6)], [anneau("Metal", .17, .03, (0, y, 1.25), (90, 0, 0), 12) for y in (-.6, -1.1)], boite("Jaune", (.5, .4, .4), (.7, .1, 1.15))))
    tr("tourelle_lourde", lambda: (rond("PierreFoncee", 1.0, .3, (0, 0, .15), n=8), rond("Acier", .55, .7, (0, 0, .6), n=12, r2=.45), boite("Militaire", (1.3, 1.3, .7), (0, .05, 1.3), bev=.1), tube("Metal", .16, 1.6, 0, 1.35, -.5, 12), rond("Metal", .22, .25, (0, -2.05, 1.35), (90, 0, 0), 12))); tr("tourelle_tesla", lambda: (rond("Acier", .7, .2, (0, 0, .1), n=12), rond("Cuivre", .25, 1.9, (0, 0, 1.1), n=12), [anneau("Cuivre", .32, .05, (0, 0, .5 + i * .22), n=14) for i in range(7)], caillou("Energie", (.7,) * 3, (0, 0, 2.35), 0, 2, 0), anneau("Metal", .5, .05, (0, 0, 2.35), n=16)))
    tr("tourelle_laser", lambda: (pied("Blanc2"), tete("Blanc2", w=.8), tube("Rouge", .05, 1.0, 0, 1.25), [anneau("Metal", .14, .03, (0, y, 1.25), (90, 0, 0), 12) for y in (-.6, -.85, -1.1)], [boite("Rouge", (.02, .6, .06), (s * .41, 0, 1.35), bev=0) for s in (-1, 1)])); tr("tourelle_a_plasma", lambda: (pied("Charbon"), boite("Charbon", (1.0, 1.0, .7), (0, .05, 1.35), bev=.1), tube("Plasma", .12, 1.0, 0, 1.35, -.4), [boite("Metal", (.08, 1.2, .3), (s * .22, -.9, 1.35)) for s in (-1, 1)], caillou("Plasma", (.4,) * 3, (0, .1, 1.85), 0, 2, 0)))
    tr("nid_de_drones", lambda: (boite("Acier", (1.8, 1.8, .5), (0, 0, .25), bev=.06), boite("Militaire", (1.4, 1.4, .2), (0, 0, .6), bev=.04), [(caillou("Charbon", (.4, .4, .16), (x, y, z), 0, 2, 0), [rond("Metal", .14, .02, (x + a * .24, y + b * .24, z + .08), n=10, bev=0) for a in (-1, 1) for b in (-1, 1)], caillou("Rouge", (.08,) * 3, (x, y - .2, z), 0, 1, 0)) for x, y, z in ((-.4, .3, 1.5), (.45, -.2, 1.9), (0, 0, .85))]))
    tr("catapulte", lambda: ([buche(.10, 2.2, (s * .55, 0, .3), (90, 0, 0), 7) for s in (-1, 1)], [buche(.08, 1.2, (s * .55, 0, .8), (0, 0, 0), 7) for s in (-1, 1)], buche(.08, 1.3, (0, 0, 1.3), (0, 90, 0), 7), buche(.07, 2.2, (0, .5, 1.1), (62, 0, 0), 7), caillou("Pierre", (.5, .5, .45), (0, 1.45, 1.75), 2, 1), [rond("BoisFonce", .3, .1, (s * .7, y, .3), (0, 90, 0), 12) for s in (-1, 1) for y in (-.7, .7)]))
    def arbal(e): pied(bois=True); boite("BoisFonce", (.16 * e, 1.7 * e, .14 * e), (0, 0, 1.15)); [boite("BoisClair", (.9 * e, .10, .10), (s * .4 * e, -.65 * e, 1.18), (0, 0, s * -18)) for s in (-1, 1)]; [rond("Paille", .012, .95 * e, (s * .4 * e, -.15 * e, 1.18), (0, 90, s * 34), 4) for s in (-1, 1)]; rond("BoisClair", .03 * e, 1.5 * e, (0, -.3 * e, 1.28), (90, 0, 0), 6); rond("Metal", .06 * e, .25 * e, (0, -1.15 * e, 1.28), (90, 0, 0), 5, r2=.004)
    tr("arbalete_fixe", lambda: arbal(1)); tr("baliste_geante", lambda: (arbal(1.6), [rond("BoisFonce", .45, .12, (s * .8, .4, .45), (0, 90, 0), 14) for s in (-1, 1)])); tr("canon_de_rempart", lambda: ([rond("BoisFonce", .38, .12, (s * .5, 0, .38), (0, 90, 0), 14) for s in (-1, 1)], boite("Bois", (.8, 1.2, .2), (0, .2, .45)), rond("Charbon", .24, 1.6, (0, -.2, .8), (82, 0, 0), 14, r2=.17), anneau("Metal", .19, .05, (0, -.95, .9), (82, 0, 0), 14), [caillou("Charbon", (.24,) * 3, (.7 + (i % 2) * .22, .7, .12 + .18 * (i // 2)), 0, 1, 0) for i in range(3)]))
    tr("aimant_geant", lambda: (pied(h=1.6), [boite("Rouge", (.4, .5, 1.3), (s * .7, -.2, 2.4), bev=.05) for s in (-1, 1)], boite("Rouge", (1.8, .5, .4), (0, -.2, 2.95), bev=.08), [boite("Metal", (.42, .52, .35), (s * .7, -.2, 1.7)) for s in (-1, 1)], [anneau("Cuivre", .34, .06, (s * .7, -.2, 2.3 + i * .14), n=12) for s in (-1, 1) for i in range(3)])); tr("canon_a_impulsion", lambda: (rond("PierreFoncee", 1.0, .3, (0, 0, .15), n=8), rond("Acier", .5, .8, (0, 0, .7), n=12), boite("Blanc2", (1.1, 1.3, .8), (0, .1, 1.5), bev=.1), tube("Acier", .26, 1.2, 0, 1.5, -.5, 14), [anneau("Energie", .32, .04, (0, y, 1.5), (90, 0, 0), 16) for y in (-.8, -1.1, -1.4)]))
    # ---------- soutien ----------
    fais("projecteur", lambda: ([boite("Metal", (.06, .06, 1.5), (.35 * math.cos(a), .35 * math.sin(a), .7), (16 * math.sin(a), -16 * math.cos(a), 0)) for a in (.5, 2.6, 4.7)], rond("Acier", .42, .5, (0, -.05, 1.7), (80, 0, 0), 16), rond("Paille", .38, .04, (0, -.32, 1.74), (80, 0, 0), 16, bev=0))); fais("sirene_leurre", lambda: (rond("Metal", .07, 2.6, (0, 0, 1.3), n=8), [rond("Rouge", .10, .5, (.35 * math.cos(a), .35 * math.sin(a), 2.6), (0, 90, math.degrees(a)), 12, r2=.30) for a in (0, 1.57, 3.14, 4.71)], boite("Acier", (.4, .3, .5), (0, .12, .8))))
    fais("robot_de_reparation", lambda: (boite("Jaune", (.7, .6, .6), (0, 0, .75), bev=.08), caillou("Blanc2", (.5, .45, .4), (0, 0, 1.25), 0, 2, 0), [caillou("Energie", (.10,) * 3, (s * .1, -.2, 1.28), 0, 1, 0) for s in (-1, 1)], [rond("Charbon", .22, .2, (s * .42, 0, .25), (0, 90, 0), 12) for s in (-1, 1)], [boite("Metal", (.10, .6, .10), (s * .45, -.25, .85), (15, 0, 0)) for s in (-1, 1)], rond("Metal", .02, .4, (.15, 0, 1.6), n=5)))
    fais("drone_de_surveillance", lambda: (boite("Acier", (1.2, 1.2, .3), (0, 0, .15), bev=.04), caillou("Blanc2", (.7, .7, .3), (0, 0, 2.2), 0, 2, 0), [(boite("Metal", (.5, .06, .05), (a * .35, b * .35, 2.25), (0, 0, 45 * a * b)), rond("Metal", .24, .02, (a * .55, b * .55, 2.32), n=12, bev=0)) for a in (-1, 1) for b in (-1, 1)], caillou("Ecran", (.2,) * 3, (0, -.28, 2.1), 0, 1, 0))); fais("champ_de_force", lambda: (rond("Acier", 1.0, .4, (0, 0, .2), n=12), [boite("Acier", (.2, .2, 1.8), (.8 * math.cos(a), .8 * math.sin(a), 1.0), (14 * -math.sin(a), 14 * math.cos(a), 0)) for a in (.5, 2.6, 4.7)], caillou("Energie", (1.0,) * 3, (0, 0, 1.6), 0, 2, 0), anneau("Metal", .7, .05, (0, 0, 1.6), (20, 0, 0), 20)))
    for c in ("Bleu", "Rouge", "Blanc2", "Jaune"):
        fais("mur_peint_" + {"Bleu": "bleu", "Rouge": "rouge", "Blanc2": "blanc", "Jaune": "jaune"}[c], lambda c=c: ([boite(c, (.60, .14, 3.1), (-1.5 + i * .6, 0, 1.6)) for i in range(6)], [boite("Blanc2" if c != "Blanc2" else "Bois", (4, .2, .12), (0, 0, z)) for z in (.06, 3.14)]))
    fais("canon_a_joueurs", lambda: ([rond("BoisFonce", .5, .16, (s * .75, .1, .5), (0, 90, 0), 14) for s in (-1, 1)], boite("Bois", (1.2, 1.6, .2), (0, .2, .55)), rond("Rouge", .45, 2.0, (0, -.35, 1.25), (50, 0, 0), 16, r2=.5), anneau("Jaune", .5, .07, (0, -1.1, 1.9), (50, 0, 0), 16), caillou("Jaune", (.3,) * 3, (0, .55, .5), 0, 1, 0)))
    # ---------- objets à ramasser ----------
    def tas(c, n=4, f=.3, t=.3): [caillou(c, (t * (1 - .12 * i),) * 3, (.22 * math.cos(i * 2), .2 * math.sin(i * 2), t * .35), i + 2, 1, f) for i in range(n)]
    fais("r_cuivre", lambda: ([anneau("Cuivre", .2 - i * .02, .03, (0, 0, .05 + i * .06), n=14) for i in range(4)], rond("Cuivre", .03, .5, (.25, .1, .05), (0, 85, 30), 6))); fais("r_soufre", lambda: tas("Jaune")); fais("r_plastique", lambda: ([rond(c, .10, .3, (x, y, .16), n=10, r2=.08) for c, x, y in (("Bleu", -.15, 0), ("Blanc2", .1, .1), ("Rouge", .08, -.16))], boite("Jaune", (.3, .22, .2), (.32, .05, .10), bev=.04)))
    fais("r_conserve", lambda: [(rond("Metal", .10, .22, (x, y, z), n=12), rond(c, .105, .14, (x, y, z), n=12)) for x, y, z, c in ((-.12, 0, .11, "Rouge"), (.12, 0, .11, "Feuille"), (0, .02, .34, "Orange"))]); fais("r_cle_usb", lambda: [(boite(c, (.10, .28, .05), (x, 0, .06), (0, 0, a)), boite("Metal", (.07, .10, .04), (x - .19 * math.sin(math.radians(a)), .19 * math.cos(math.radians(a)), .06), (0, 0, a))) for c, x, a in (("Bleu", -.2, 10), ("Charbon", 0, -14), ("Rouge", .2, 30))]); fais("r_batterie", lambda: (boite("Charbon", (.5, .3, .32), (0, 0, .16), bev=.02), boite("Rouge", (.52, .32, .06), (0, 0, .30)), [rond("Metal", .04, .08, (x, 0, .37), n=8) for x in (-.16, .16)]))
    fais("r_huile", lambda: (rond("Rouge", .16, .4, (0, 0, .2), n=12), rond("Metal", .16, .04, (0, 0, .41), n=12), rond("Metal", .03, .2, (.08, 0, .5), (0, 30, 0), 6), caillou("Charbon", (.4, .3, .03), (.2, -.1, .01), 1, 1))); fais("r_spore", lambda: [(rond("Os", .04, .2 + i * .06, (.14 * math.cos(i * 1.6), .14 * math.sin(i * 1.6), .1), n=6), caillou("Energie", (.2, .2, .12), (.14 * math.cos(i * 1.6), .14 * math.sin(i * 1.6), .22 + i * .05), i, 1, .1)) for i in range(4)]); fais("r_noyau", lambda: (caillou("Plasma", (.42,) * 3, (0, 0, .26), 0, 2, .1), anneau("Charbon", .28, .04, (0, 0, .26), (25, 0, 0)), anneau("Charbon", .28, .04, (0, 0, .26), (-60, 20, 0))))
    fais("r_nerf", lambda: ([rond("Energie", .02, .5, (.03 * i, 0, .08 + .03 * i), (0, 80, i * 40), 5) for i in range(4)], caillou("Viande", (.25, .2, .14), (0, 0, .08), 1, 1))); fais("r_vase", lambda: (rond("Metal", .2, .28, (0, 0, .14), n=12, r2=.24), caillou("Charbon", (.44, .44, .16), (0, 0, .28), 1, 1, .1))); fais("r_magnetique", lambda: ([boite("Acier", (.4, .16, .12), (0, y, z), (0, 0, a), .02) for y, z, a in ((-.1, .06, 5), (.12, .06, -8), (0, .18, 30))], [boite("Rouge", (.10, .165, .125), (.15, y, .06), (0, 0, 0)) for y in (-.1, .12)])); fais("r_petrole", lambda: (rond("Charbon", .2, .5, (0, 0, .25), n=14), [anneau("Jaune", .205, .02, (0, 0, z), n=14) for z in (.12, .38)]))
    fais("r_givre", lambda: [rond("Neige" if i % 2 else "Eau", .09, .5 - i * .05, (.13 * math.cos(i * 1.3), .13 * math.sin(i * 1.3), .2), (18 * -math.sin(i * 1.3), 18 * math.cos(i * 1.3), 0), 5, r2=.01) for i in range(6)]); fais("r_alliage", lambda: [boite("Militaire", (.46, .16, .11), (0, y, z), bev=.03) for y, z in ((-.1, .06), (.1, .06), (0, .18))]); fais("r_cristal", lambda: [rond("Vert", .10, .55 - i * .06, (.14 * math.cos(i * 1.3), .14 * math.sin(i * 1.3), .22), (20 * -math.sin(i * 1.3), 20 * math.cos(i * 1.3), 0), 6, r2=.01) for i in range(6)]); fais("r_essence", lambda: (boite("Rouge", (.36, .18, .46), (0, 0, .23), bev=.04), boite("Rouge", (.2, .05, .05), (0, 0, .5)), rond("Jaune", .04, .16, (.16, 0, .5), (0, 30, 0), 8)))
    fais("coffre_au_tresor", lambda: (boite("Militaire", (1.2, .7, .55), (0, 0, .3), bev=.04), boite("Acier", (1.24, .74, .16), (0, 0, .62), bev=.04), boite("Jaune", (.2, .04, .24), (0, -.37, .5)), [boite("Energie", (.02, .02, .3), (s * .5, -.36, .3), bev=0) for s in (-1, 1)])); fais("nid", lambda: (caillou("Viande", (2.4, 2.2, 1.6), (0, 0, .5), 4, 2, .5), [caillou("Vert", (.4, .4, .5), (1.0 * math.cos(i * 1.05), .9 * math.sin(i * 1.05), .5 + .2 * (i % 3)), i, 1, .2) for i in range(7)], [rond("Charbon", .12, 1.4, (1.3 * math.cos(i * .9), 1.2 * math.sin(i * .9), .3), (40 * -math.sin(i * .9), 40 * math.cos(i * .9), 0), 6, r2=.01) for i in range(7)])); fais("plan", lambda: (boite("Bleu", (.6, .42, .02), (0, 0, .03), (0, 0, 10), 0), rond("Bleu", .06, .6, (0, .24, .07), (0, 90, 10), 10), [boite("Blanc", (.4, .015, .01), (0, -.12 + i * .1, .045), (0, 0, 10), 0) for i in range(3)]))
    fais("p_grenade", lambda: (caillou("Militaire", (.16, .16, .2), (0, 0, 0), 0, 2, 0), rond("Metal", .04, .08, (0, 0, .12), n=8))); fais("p_bouteille", lambda: (rond("Feuille", .06, .2, (0, 0, 0), n=8), rond("Feuille", .025, .1, (0, 0, .14), n=7), rond("Feu", .05, .12, (0, 0, .24), n=6, r2=.004))); fais("p_energie", lambda: (caillou("Energie", (.2,) * 3, (0, 0, 0), 0, 2, 0), anneau("Metal", .14, .015, (0, 0, 0)))); fais("p_rocher", lambda: caillou("Pierre", (.5, .5, .45), (0, 0, 0), 2, 1)); fais("p_disque", lambda: (rond("Energie", .24, .03, (0, 0, 0), n=18, bev=0), anneau("Metal", .24, .02, (0, 0, 0), n=18)))
    fais("tir", lambda: boite("Paille", (1, .05, .05), (.5, 0, 0), bev=0)); fais("tir_energie", lambda: boite("Energie", (1, .06, .06), (.5, 0, 0), bev=0)); fais("tir_plasma", lambda: boite("Plasma", (1, .10, .10), (.5, 0, 0), bev=0)); fais("tir_feu", lambda: boite("Feu", (1, .22, .22), (.5, 0, 0), bev=0)); fais("tir_vert", lambda: boite("Vert", (1, .08, .08), (.5, 0, 0), bev=0)); fais("tir_givre", lambda: boite("Neige", (1, .18, .18), (.5, 0, 0), bev=0)); fais("explosion", lambda: (caillou("Feu", (2, 2, 2), (0, 0, 0), 1, 2, .3), [rond("Feu", .25, 1.2, (.9 * math.cos(i) * math.cos(i * 2), .9 * math.sin(i) * math.cos(i * 2), .9 * math.sin(i * 2)), (0, 0, 0), 5, r2=.01) for i in range(7)])); fais("dome", lambda: caillou("Fantome", (1, 1, 1), (0, 0, 0), 0, 2, 0))

    # ---------- grands modèles de la carte ----------
    def conteneur(c): boite(c, (6.06, 2.44, 2.9), (0, 0, 1.46), bev=.03); [boite("Acier", (.1, 2.46, 2.92), (s * 3.0, 0, 1.46)) for s in (-1, 1)]; [boite(c, (.12, 2.5, 2.5), (-2.6 + i * .52, 0, 1.46), bev=.02) for i in range(11)]
    fais("conteneur_bleu", lambda: conteneur("Bleu")); fais("conteneur_rouge", lambda: conteneur("Rouge"))
    @dec("grue_portuaire")
    def _():
        for x in (-5, 5):
            for y in (-4, 4): boite("Jaune", (.7, .7, 18), (x, y, 9), bev=.04); boite("Charbon", (1.6, .8, .8), (x, y, .4))
            boite("Jaune", (.6, 8, .6), (x, 0, 8)); boite("Jaune", (.35, 11, .35), (x, 0, 13), (42, 0, 0))
        for y in (-4, 4): boite("Jaune", (10, .7, .8), (0, y, 17.6))
        for y in (-1.3, 1.3): boite("Jaune", (42, .5, 1.0), (-10, y, 19)); [boite("Jaune", (.25, .25, 3.2), (-28 + i * 6, y, 20.4), (0, 30 * (-1) ** i, 0)) for i in range(7)]
        boite("Jaune", (38, .4, .4), (-10, 0, 21.9)); boite("Blanc2", (4, 3.4, 3), (6, 0, 20.4), bev=.1); boite("Ecran", (2, .1, 1.2), (-7, -1.8, 17.2)); boite("Blanc2", (2.6, 2, 2.2), (-7, 0, 17.4), bev=.1)
        for s in (-1, 1): rond("Charbon", .05, 9, (-20 + s * 1.2, 0, 14.4), n=6)
        boite("Rouge", (5.5, 1.6, .5), (-20, 0, 9.8))
    @dec("cargo")
    def _():
        import bmesh, bpy
        b = bmesh.new(); prof = [(-40, 5.2, 5.6), (-34, 8.2, 8.4), (22, 8.2, 8.4), (34, 5.6, 7.6), (43, .2, 1.4)]; R = []
        for y, l0, l1 in prof: R.append([b.verts.new((x, y, z)) for x, z in ((-l1, 9 + max(0, y - 20) * .07), (-l0, 0), (l0, 0), (l1, 9 + max(0, y - 20) * .07))])
        for a, c in zip(R, R[1:]): [b.faces.new((a[i], a[i + 1], c[i + 1], c[i])) for i in range(3)]; b.faces.new((a[3], a[0], c[0], c[3]))
        b.faces.new(R[0][::-1]); b.faces.new(R[-1]); bmesh.ops.recalc_face_normals(b, faces=b.faces); m = bpy.data.meshes.new("c"); b.to_mesh(m); o = bpy.data.objects.new("c", m); bpy.context.scene.collection.objects.link(o); m.materials.append(g["mat"]("Rouille")); g["pieces"].append(o)
        boite("Blanc2", (13, 9, 11), (0, -31, 14), bev=.1); boite("Ecran", (13.1, 9.1, 1.4), (0, -31, 17.8)); boite("Blanc2", (15.5, 5, .5), (0, -30, 19.8)); rond("Rouge", 1.6, 5, (0, -34, 21.5), n=14); rond("Metal", .15, 9, (0, -29, 24), n=6)
        random.seed(5)
        for i in range(4):
            for j in range(7):
                for k in range(random.choice((1, 2, 3))): boite(random.choice(("Bleu", "Rouge", "Jaune", "Feuille", "Metal")), (2.44, 5.9, 2.8), (-5.2 + i * 3.2, -21 + j * 6.6, 10.5 + k * 2.85), bev=.03)
    fais("pic_de_glace", lambda: [rond("Neige" if i % 2 else "Eau", .55 - i * .05, 3.4 - i * .42, (.55 * math.cos(i * 1.3) * (i > 0), .55 * math.sin(i * 1.3) * (i > 0), 1.6 - i * .2), (16 * -math.sin(i * 1.3), 16 * math.cos(i * 1.3), 0), 6, r2=.03) for i in range(6)])
    @dec("mais")
    def _():
        import bpy
        random.seed(3); V = []; F = []; mi = []
        def lame(x, y, z, a, inc, l, w, k):
            dx, dy = math.cos(a), math.sin(a); n = len(V); V.extend([(x - dy * w, y + dx * w, z), (x + dy * w, y - dx * w, z), (x + dx * l * inc, y + dy * l * inc, z + l * (1 - inc * .75))]); F.append((n, n + 1, n + 2)); mi.append(k)
        for i in range(9):
            for j in range(13):
                x, y = -4.5 + i * 1.12 + random.gauss(0, .1), -4.6 + j * .76 + random.gauss(0, .08); h = random.uniform(1.7, 2.4)
                for a in (0, 2.09, 4.19): lame(x, y, 0, a, .03, h, .035, 0)
                for q in range(5): lame(x, y, .4 + q * .32, q * 2.4 + random.random(), .75, .8, .05, 0)
                if random.random() < .7: lame(x, y, 1.1, random.uniform(0, 6), .3, .35, .06, 1)
        m = bpy.data.meshes.new("m"); m.from_pydata(V, [], F); m.materials.append(g["mat"]("Feuille")); m.materials.append(g["mat"]("Paille")); [setattr(p, "material_index", k) for p, k in zip(m.polygons, mi)]; o = bpy.data.objects.new("m", m); bpy.context.scene.collection.objects.link(o); g["pieces"].append(o)
    @dec("hangar")
    def _():
        n = 9; R = 9.0
        for i in range(n):
            a = math.pi * (i + .5) / n; L = 2 * R * math.sin(math.pi / n / 2) + .1; boite(("Militaire", "Acier")[i % 2], (L, 18, .14), (R * math.cos(a), 0, R * .8 * math.sin(a)), (0, -math.degrees(math.atan2(math.sin(a + .17) * .8 - math.sin(a - .17) * .8, math.cos(a + .17) - math.cos(a - .17))), 0), bev=0)
        for y in (-8.8, -3, 3, 8.8):
            for i in range(n): a = math.pi * (i + .5) / n; boite("Metal", (3.3, .25, .25), ((R - .2) * math.cos(a), y, (R - .2) * .8 * math.sin(a)), (0, -math.degrees(math.atan2(math.sin(a + .17) * .8 - math.sin(a - .17) * .8, math.cos(a + .17) - math.cos(a - .17))), 0), bev=0)
        boite("Acier", (16.6, .2, 4.4), (0, 8.7, 2.2)); boite("Acier", (11, .2, 2.6), (0, 8.7, 5.6)); boite("PierreFoncee", (17.6, 18.4, .10), (0, 0, .03), bev=0); [boite("Militaire", (2.4, 1.2, 1.2), (-6 + i * 2.7, 7.6, .65)) for i in range(3)]; boite("BoisClair", (2, 2, 1), (6, 5, .55)); boite("BoisClair", (1.6, 1.6, .9), (6, 5, 1.5), (0, 0, 20))
    @dec("mirador")
    def _():
        for x in (-1, 1):
            for y in (-1, 1): boite("Militaire", (.22, .22, 7.6), (x * 1.25, y * 1.25, 3.8), (y * 3, -x * 3, 0))
        for z in (2, 4.2): [boite("Acier", (2.9, .12, .12), (0, s * 1.3, z)) for s in (-1, 1)]; [boite("Acier", (.12, 2.9, .12), (s * 1.3, 0, z)) for s in (-1, 1)]
        boite("Bois", (3.4, 3.4, .16), (0, 0, 5.4)); [boite("Militaire", (3.4, .1, 1.0), (0, s * 1.65, 5.95)) for s in (-1, 1)]; boite("Militaire", (.1, 3.4, 1.0), (1.65, 0, 5.95)); boite("Militaire", (.1, 2.0, 1.0), (-1.65, -.7, 5.95)); boite("Acier", (4, 4, .16), (0, 0, 7.75), (4, 0, 0)); rond("Metal", .3, .5, (1.3, -1.8, 7.2), (70, 0, 0), 12); [boite("Metal", (.08, .7, .06), (-1.85, .9, .4 + i * .4)) for i in range(13)]; [boite("Metal", (.07, .07, 5.6), (-1.85, .9 + s * .35, 2.8)) for s in (-1, 1)]
    @dec("bunker")
    def _():
        for s in (-1, 1): boite("PierreFoncee", (.7, 7, 2.9), (s * 4.2, 0, 1.45), bev=.06)
        boite("PierreFoncee", (8.4, .7, 2.9), (0, 3.2, 1.45), bev=.06); boite("PierreFoncee", (3.2, .7, 2.9), (-2.7, -3.2, 1.45), bev=.06); boite("PierreFoncee", (3.6, .7, 1.2), (2.5, -3.2, .6), bev=.06); boite("PierreFoncee", (3.6, .7, .8), (2.5, -3.2, 2.5), bev=.06); boite("Pierre", (9.6, 7.8, .6), (0, 0, 3.15), bev=.12); boite("Pierre", (9, 7.2, .08), (0, 0, .02), bev=0); boite("Terre", (7, 5, .7), (0, 0, 3.6), bev=.3); boite("Militaire", (2, .9, 1), (-2.5, 2.2, .55)); boite("Militaire", (1.4, .9, .8), (2.6, 2.2, .45))
    @dec("tente_militaire")
    def _():
        for s in (-1, 1): boite("Militaire", (7, 3.2, .06), (0, s * 1.35, 2.35), (s * -34, 0, 0), bev=0); boite("Militaire", (7, .06, 1.5), (0, s * 2.65, .75), bev=0)
        boite("Militaire", (.06, 5.2, 1.6), (3.45, 0, .8), bev=0); [boite("BoisFonce", (.1, .1, 3.2), (x, 0, 1.6)) for x in (-3.4, 0, 3.4)]; [boite("Toile", (.9, 2, .12), (-1.6 + i * 2.2, 1.5, .5)) for i in range(2)]; [boite("Metal", (.8, 1.9, .4), (-1.6 + i * 2.2, 1.5, .25)) for i in range(2)]; boite("BoisClair", (1, .8, .7), (1, -1.6, .35))
    fais("herisson", lambda: [boite("Rouille", (.2, .2, 2.6), (0, 0, .95), r) for r in ((52, 0, 20), (-52, 0, 80), (0, 52, 10))])
    fais("mur_beton", lambda: (boite("Pierre", (3.6, .8, .25), (0, 0, .12), bev=.03), boite("Pierre", (3.6, .32, 1.3), (0, 0, .8), bev=.05)))
    fais("cristal_toxique", lambda: [rond("Vert", .34 - i * .035, 1.9 - i * .24, (.42 * math.cos(i * 1.3) * (i > 0), .42 * math.sin(i * 1.3) * (i > 0), .85 - i * .1), (22 * -math.sin(i * 1.3), 22 * math.cos(i * 1.3), 0), 6, r2=.03) for i in range(6)])
    fais("baril_toxique", lambda: (rond("Jaune", .3, .9, (0, 0, .45), n=14), [anneau("Charbon", .305, .025, (0, 0, z), n=14) for z in (.15, .45, .75)], rond("Vert", .25, .03, (0, 0, .91), n=14, bev=0), caillou("Vert", (1.1, .9, .05), (.5, .2, .02), 1, 1, .4), rond("Jaune", .3, .9, (.85, -.3, .3), (88, 0, 35), 14)))
    @dec("etal")
    def _():
        # Le chariot du marchand : roues, plateau, auvent rayé, caisses et lanterne. Le comptoir regarde vers -Y.
        boite("Bois", (2.6, 1.2, .12), (0, 0, .82)); boite("BoisFonce", (2.7, .1, .34), (0, -.6, .72)); boite("BoisFonce", (2.7, .1, .34), (0, .6, .72)); boite("BoisFonce", (2.4, .9, .1), (0, 0, .5))
        for s in (-1, 1): anneau("BoisFonce", .5, .06, (s * 1.42, .1, .5), (0, 90, 0), 18); rond("Metal", .1, .16, (s * 1.42, .1, .5), (0, 90, 0), 10); [boite("Bois", (.05, .06, .94), (s * 1.42, .1, .5), (a, 0, 0), bev=0) for a in (0, 45, 90, 135)]
        for x in (-1.2, 1.2):
            boite("Bois", (.1, .1, 2.0), (x, .52, 1.8)); boite("Bois", (.1, .1, 1.6), (x, -.52, 1.6))
        n = 8
        for i in range(n): boite(("Rouge", "Toile")[i % 2], (3.0 / n + .005, 1.75, .05), (-1.5 + (i + .5) * 3.0 / n, -.12, 2.62), (14, 0, 0), bev=0); boite(("Rouge", "Toile")[i % 2], (3.0 / n + .005, .04, .22), (-1.5 + (i + .5) * 3.0 / n, -.97, 2.31), bev=0)
        boite("BoisClair", (.7, .5, .36), (-.8, .2, 1.07)); boite("BoisClair", (.5, .4, .3), (-.8, .2, 1.4), (0, 0, 15)); boite("Militaire", (.6, .4, .3), (.1, .25, 1.03)); rond("Jaune", .16, .4, (.75, .25, 1.08), n=12); rond("Metal", .14, .3, (1.05, .1, 1.03), n=12)
        for x, y, k in ((-.35, -.3, 1), (-.65, -.32, 2), (.95, -.3, 3)): caillou("Cuir", (.3, .26, .3), (x, y, 1.0), k, 2, .15)
        for i in range(3): rond("Feuille", .035, .2, (.1 + i * .12, -.35, .98), n=8); rond("Rouge", .06, .05, (.45 + i * .13, -.35, .92), n=10)
        boite("BoisFonce", (.9, .05, .4), (0, -.67, .72)); boite("Jaune", (.5, .02, .1), (0, -.7, .72), bev=0); rond("Jaune", .08, .16, (1.2, -.66, 1.95), n=10); rond("Charbon", .09, .04, (1.2, -.66, 2.05), n=10); boite("Bois", (.08, 1.3, .08), (-.5, 1.2, .72), (-8, 0, 0)); boite("Bois", (.08, 1.3, .08), (.5, 1.2, .72), (-8, 0, 0))
