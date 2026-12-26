# -*- coding: utf-8 -*-
# Quel objet de Fortnite pour chaque pièce de la base (règle de Théo : aucun modèle à nous, que ceux de Fortnite).
# Lit tools/formes_mesures.json : pour chaque pièce, la fiche Fortnite (PPID), et sa taille relevée dans l'éditeur par
# tools/editeur/catalogue.py. Écrit uefn/Content/formes.verse et tools/formes_pose.json, que tools/editeur/poser_formes.py
# applique dans l'éditeur (fiches reliées à l'appareil du jeu, réserve de murs et de sols rangée sous la carte).
#   python3 tools/formes.py
import json, os, re
ici = os.path.dirname(os.path.abspath(__file__)); C = os.path.join(ici, "..", "uefn", "Content")
M = json.load(open(os.path.join(ici, "formes_mesures.json"), encoding="utf-8"))
MAT = ["bois", "pierre", "metal", "acier", "blinde"]
# Fortnite n'accepte que 200 objets créés en cours de partie. Les morceaux de mur, eux, se comptent par dizaines :
# ils existent déjà dans le niveau, rangés sous la carte, et on les déplace.
RESERVE = {}
for i, m in enumerate(MAT):
    g = i == 0
    RESERVE["mur_" + m] = 70 if g else 45; RESERVE["sol_" + m] = 60 if g else 36; RESERVE["fenetre_" + m] = 16 if g else 10
    RESERVE["encadrement_" + m] = 10 if g else 6; RESERVE["escalier_" + m] = 14 if g else 8; RESERVE["toit_en_bois" if g else "toit_" + m] = 40 if g else 24
for p, n in dict(porte_en_bois=12, porte_en_pierre=8, porte_en_metal=8, herse=4, sas_blinde=8, portail_militaire=8, porte_a_energie=4, mur_peint_bleu=12, mur_peint_rouge=12, mur_peint_blanc=12, mur_peint_jaune=12).items(): RESERVE[p] = n
# Les pièges et les petites barrières se posent par dizaines eux aussi.
for k in "sacs_de_sable pics_en_bois barricade_en_bois douve_de_pieux barbeles piege_a_ours chausse_trappes barricade_en_pierre barricade_en_metal barricade_blindee fosse mine".split():
    if k in M: RESERVE[k] = 10
SOLS = {k for k in M if k.startswith("sol_")}
MURS = {k for k in M if re.match(r"(mur_|fenetre_|encadrement_|porte_)", k)} | {"herse", "sas_blinde", "portail_militaire"}
ESC = {k for k in M if k.startswith("escalier_")}; TOITS = {k for k in M if k.startswith("toit_")}
# Taille forcée, quand celle de Fortnite ne va pas (trop petit pour être vu, ou plus grand qu'une case).
TAILLE = dict(x_nid=.24, mine=.26, fosse=.9, broyeur=2.4, armurerie=2.6, cloche_d_alarme=2.2, radio=1.8, chaudron_d_huile=1.6, torche_murale=.55, carriere_de_pierre=.42, camp_de_bucherons=.45, eolienne=1.0, tourelle_automatique_niv_3=.5, tourelle_automatique_niv_1=.62, tourelle_automatique_niv_2=.68, tourelle_a_pompe=.7, canon_a_joueurs=.36, x_coffre=1.0, x_glaciere=1.5, x_outils=1.4, x_valise=1.35, x_munitions=1.0, x_caisse=1.0, x_plan=.9, x_usb=1.6, robot_de_reparation=1.6, mine_a_acide=.6, mine_electrique=.45, mine_a_plasma=.45, mine_gelante=.5, x_panneau=.75, p_caillou=.09, p_bouteille=.7, p_boule=.3, projecteur=.7, sirene_leurre=1.0, enseigne_lumineuse=1.6)
# Les objets Fortnite ont leur façade vers +Y : elle regarde le joueur. Une tourelle, elle, regarde dehors ; les objets déjà posés sur la carte (x_) gardent leur sens.
TOURELLES = re.findall(r'tourelle\{Id := "(\w+)"', open(os.path.join(C, "donnees.verse"), encoding="utf-8").read() + open(os.path.join(C, "base.verse"), encoding="utf-8").read())
def quart(k): return 2 if k in TOURELLES or k.startswith("x_") else 0
def taille(k):
    if k in TAILLE: return TAILLE[k]
    if k in SOLS | MURS | ESC | TOITS: return 1.0
    v = M[k]; l, p, h = (v["max"][i] - v["min"][i] for i in range(3)); s = 1.0
    s = min(s, 480 / max(l, p, 1), 620 / max(h, 1))
    if max(l, p, h) < 110: s = min(2.0, 130 / max(l, p, h))
    return round(s, 3)
F, L = {}, []
for k in M:
    v = M[k]; s = taille(k); cx, cy = ((v["min"][i] + v["max"][i]) / 2 for i in (0, 1)); z = v["min"][2]
    # Un mur se centre sur sa largeur, un sol affleure le terrain, un coffre ignore son halo.
    if k in MURS: cx, cy, z = 0, 0, 0
    haut = (6 - v["max"][2]) if k in SOLS else (0 if k in MURS | ESC | TOITS else -z * s)
    if k in ESC | TOITS: cx, cy = 0, 256
    if k == "x_coffre": cx, cy, haut = 0, 15, 0
    F[k] = dict(rang=len(F), avant=round(-cx * s, 1), gauche=round(cy * s, 1), haut=round(haut, 1), taille=s, quart=quart(k), n=RESERVE.get(k, 0))
debut = 0
for k in F:
    F[k]["debut"] = debut if F[k]["n"] else -1; debut += F[k]["n"]
# Échanges : la forge prend l'enclume, la mine prend la bombe, le drone de garde prend le drone. L'ordre des fiches reliées dans l'éditeur ne bouge pas.
ECHANGES = [("forge", "chaudron_d_huile"), ("mine", "mine_a_fragmentation"), ("nid_de_drones", "drone_de_surveillance")]
M0 = dict(M)
for a_, b_ in ECHANGES: F[a_], F[b_] = F[b_], F[a_]; M[a_], M[b_] = M0[b_], M0[a_]
def dims(k):
    v = M[k]; s = F[k]["taille"]
    if k in SOLS: return 5.12, 5.12, .12
    if k in ESC: return 5.12, 5.12, 3.84
    if k in TOITS: return 5.12, 5.12, 2.0
    if k in MURS: return 5.12, .4, 3.84
    if k == "x_coffre": return 1.5, .9, 1.2  # sans son halo
    if k == "torche_murale": return .35, .4, 1.2
    return tuple(round((v["max"][i] - v["min"][i]) * s / 100, 2) for i in range(3))
T = ["# Généré par tools/formes.py. L'objet Fortnite de chaque pièce : son rang dans la liste reliée à l'appareil, son décalage, sa taille.", "", "using { /Verse.org/Simulation }", "",
"forme := struct<computes>:", "    Rang:int", "    Avant:float", "    Gauche:float", "    Haut:float", "    Taille:float", "    Quart:int", "    # Où commence sa réserve sous la carte, et combien il y en a. -1 : créé sur le moment.", "    Debut:int", "    Nombre:int", "",
"FormeDe:[string]forme = map:"]
fl = lambda x: ("%.3f" % x).rstrip("0").rstrip(".") + ("" if "." in ("%.3f" % x).rstrip("0").rstrip(".") else ".0")
for k, f in F.items(): T.append(f'    "{k}" => forme{{Rang := {f["rang"]}, Avant := {fl(f["avant"])}, Gauche := {fl(f["gauche"])}, Haut := {fl(f["haut"])}, Taille := {fl(f["taille"])}, Quart := {f["quart"]}, Debut := {f["debut"]}, Nombre := {f["n"]}}}')
T += ["", "# Largeur, profondeur et hauteur en mètres.", "TailleDe:[string]tuple(float, float, float) = map:"] + [f'    "{k}" => ({fl(dims(k)[0])}, {fl(dims(k)[1])}, {fl(dims(k)[2])})' for k in F]
open(os.path.join(C, "formes.verse"), "w", encoding="utf-8", newline="\n").write("\n".join(T) + "\n")
json.dump(dict(fiches=[M[k]["p"] for k in F], reserve=[(k, F[k]["n"], M[k]["c"]) for k in F if F[k]["n"]], formes=F, dims={k: dims(k) for k in F}), open(os.path.join(ici, "formes_pose.json"), "w", encoding="utf-8"), ensure_ascii=False, indent=0)
json.dump({k: dims(k) for k in F}, open(os.path.join(ici, "formes_dims.json"), "w", encoding="utf-8"), ensure_ascii=False)  # lu par verse_data.py
# Les pièces écrites à la main dans base.verse prennent aussi ces tailles.
f = os.path.join(C, "base.verse"); s = open(f, encoding="utf-8").read()
def remet(m):
    if m[1] not in F: return m[0]
    d = dims(m[1]); return f'genre_piece{{Id := "{m[1]}",{m[2]}Largeur := {fl(d[0])}, Profondeur := {fl(max(d[1], .12))}, Hauteur := {fl(max(d[2], .12))},'
s = re.sub(r'genre_piece\{Id := "(\w+)",(.*?)Largeur := [\d.]+, Profondeur := [\d.]+, Hauteur := [\d.]+,', remet, s)
open(f, "w", encoding="utf-8", newline="\n").write(s)
print(len(F), "formes,", debut, "en réserve")
