# -*- coding: utf-8 -*-
# Génère uefn/Content/technologies.verse à partir de data.py (python tools/verse_data.py)
import os, re, unicodedata
import json
from data import *
from jeu_data import *
from check import rows, parse, items, speciales, plans
NIVEAU_MAX = 80      # dernier niveau envoyé dans le jeu
PAS_PRET = []        # ce qui s'affiche encore avec « Bientôt »
COUT_MUR = {"Bois": [(3, "bois")], "Pierre": [(3, "pierre"), (1, "ciment")], "Métal": [(2, "lingot de fer"), (1, "ciment")], "Acier": [(2, "lingot d'acier"), (1, "ciment")], "Blindé": [(2, "lingot militaire"), (1, "ciment")]}
def ident(s): return re.sub(r"[^a-z0-9]+", "_", unicodedata.normalize("NFD", s).encode("ascii", "ignore").decode().lower()).strip("_")
def maj(s): return s[0].upper() + s[1:]
T = [(l, int(p), n, n, st, parse(rec, 99, n), 1) for c, ty, l, p, n, st, rec, role in items]
T += [(int(r[0]), points_composant(int(r[0])), r[1], r[1], r[4], parse(r[5], 99, r[1]), int(r[3])) for r in rows(COMP)]
T += [(int(r[0]), points_munition(int(r[0])), r[1], r[1], r[3], parse(r[4], 99, r[1]), int(r[2])) for r in rows(AMMO) if r[1] in MUNITIONS_A_PART]
T += [(l, p, n, n, st, parse(rec, 99, n), 1) for l, p, ty, n, st, rec, role in speciales]
T += [(t[2], t[4], "Construction en " + t[0].lower(), "Construction en " + t[0].lower(), "À la main", COUT_MUR[t[0]], 1) for t in TIERS if t[0] in COUT_MUR]
for r in rows(OUTFIT):
    tot = {}
    for x in r[4:8]:
        for q, k in parse(x, 99, r[2]): tot[k] = tot.get(k, 0) + q
    T.append((int(r[0]), int(r[1]), r[2], "Tenue " + r[2].lower(), r[3], [(q, k) for k, q in tot.items()], 1))
T = sorted((t for t in T if t[0] <= NIVEAU_MAX), key=lambda t: t[0])
T += [(0, 0, n, n, st, parse(rec, 99, n), 1) for ty, n, st, rec, role, ou in plans]  # les plans : aucun niveau, on les trouve dans le monde
SPE = {ident(x[3]) for x in speciales}
doubles = [i for i in {ident(t[2]) for t in T} if sum(ident(t[2]) == i for t in T) > 1]; assert not doubles, doubles  # deux objets ne peuvent pas partager un identifiant
def ligne(t):
    l, p, cle, nom, st, cout, q = t
    c = ", ".join(f'ingredient{{Id := "{ident(k)}", Nombre := {n}}}' for n, k in cout)
    return f'    techno{{Niveau := {l}, Points := {p}, Id := "{ident(cle)}", Nom := "{maj(nom)}", Station := "{"" if st == "À la main" else ident(st)}", Quantite := {q}, Pret := {"false" if cle in PAS_PRET else "true"}, Cout := array{{{c}}}{", Special := true" if ident(cle) in SPE else ""}}}'
noms = {ident(r[1]): maj(r[1]) for r in rows(RAW) }
for t in T: noms[ident(t[2])] = maj(t[3])
noms["fleche"] = "Flèches"
noms["piece"] = "Pièces"
for r in rows(AMMO): noms.setdefault(ident(r[1]), maj(r[1]))
noms["construction_en_blinde"] = "Construction blindée"
out = f'''# Généré par tools/verse_data.py à partir de tools/data.py. Ne pas modifier à la main.

techno := struct<computes>:
    Niveau:int
    Points:int
    Id:string
    Nom:string
    # Vide : se fabrique à la main.
    Station:string
    Quantite:int
    # Faux : prévu, mais pas encore dans le jeu.
    Pret:logic
    Cout:[]ingredient
    # Payée en points spéciaux : ceux des repaires et des boss.
    Special:logic = false

NiveauMax:int = {NIVEAU_MAX}
PointsDepart:int = {POINTS_DEPART}
# Points de technologie gagnés en tout à chaque niveau (rang 0 : niveau 1). Chaque âge donne plus que le précédent.
PointsCumules:[]int = array{{{", ".join(str(points_gagnes(n)) for n in range(1, 81))}}}
PointsGagnes(Niveau:int)<transacts>:int = if (P := PointsCumules[Niveau - 1]) then P else 0

# Le niveau où commence chaque âge.
Ages:[int]string = map{{{", ".join(f'{a[0]} => "{a[1]}"' for a in AGES)}}}

ToutesTechnos:[]techno = array:
{chr(10).join(ligne(t) for t in T)}

NomObjet(Id:string)<transacts>:string =
    if (Nom := NomsObjets[Id]) then Nom else Id

NomsObjets:[string]string = map:
{chr(10).join(f'    "{k}" => "{v}"' for k, v in noms.items())}

# Le nom sans accents, sans espaces et en minuscules, pour la page de recherche.
CleDe:[string]string = map:
{chr(10).join(f'    "{ident(t[2])}" => "@@{ident(t[2])}@@"' for t in T)}

# Rang de chaque technologie dans la liste, pour la retrouver sans tout parcourir.
RangTechno:[string]int = map:
{chr(10).join(f'    "{ident(t[2])}" => {i}' for i, t in enumerate(T))}

TechnoDe(Id:string)<transacts><decides>:techno = ToutesTechnos[RangTechno[Id]]
'''
f = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "uefn", "Content", "technologies.verse")
from noms_fortnite import NOMS, IMAGES, afficher
out = afficher(out)
# Les noms affichés peuvent être ceux de Fortnite : la clé de recherche suit le nom que le joueur voit.
vus = dict(re.findall(r'techno\{Niveau := \d+, Points := \d+, Id := "(\w+)", Nom := "([^"]*)"', out))
out = re.sub(r'"@@(\w+)@@"', lambda m: '"' + ident(vus[m[1]]).replace("_", "") + '"', out)
open(f, "w", encoding="utf-8").write(out); print(len(T), "technologies")

# ---------- donnees.verse : ce que font les objets ----------
DIM = json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "dimensions.json"))); FDIM = json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "formes_dims.json"), encoding="utf-8")); IDS = {ident(t[2]) for t in T}
ITEMS_FN = set(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "items_fortnite.txt")).read().split()); b = lambda x: "true" if str(x) == "1" else "false"; fl = lambda x: f"{float(x):.2f}".rstrip("0") + ("0" if float(x) == int(float(x)) else "")
def fl(x): v = float(x); return f"{v:.1f}" if v == round(v, 1) else f"{v:.2f}"
def sait(n):
    i = ident(n); assert i in IDS or i in noms, n; return i
armes, items_c, munis = [], [], {}
VISEE = []
for r in rows(ARMES):
    n, it, typ, mu, deg, blo, deux, eff, por = r; i = sait(n)
    if it != "-": assert it in ITEMS_FN, it
    if n in NE_PORTE_PAS: continue
    armes.append(f'    arme_portee{{Id := "{i}", Types := "{"" if typ == "-" else typ}", Munition := "{sait(mu) if mu else ""}", Degats := {fl(deg)}, Bloque := {fl(blo)}, Deuxieme := {b(deux)}, Effet := "{eff}", Portee := {fl(float(por) * 100)}}}')
    items_c.append(f'        "{i}" => {it}{{}}')
    if mu: munis.setdefault(sait(mu), []).append(i)
jets = [f'    arme_de_jet{{Id := "{sait(r[0])}", Degats := {fl(r[1])}, Vitesse := {fl(r[2])}, Chute := {fl(r[3])}, Delai := {fl(r[4])}, Munition := "{sait(r[0]) if r[5] == "1" else ""}", Bloque := {fl(r[6])}, Rayon := {fl(float(r[7]) * 100)}, Effet := "{r[8]}", Duree := {fl(r[9])}, Forme := "{r[10]}"}}' for r in rows(JETS)]
tours = []
for r in rows(TOURELLES):
    n, po, de, dl, ra, ef, mu, co, tr, ha = r; i = sait(n); tours.append(f'    tourelle{{Id := "{i}", Portee := {fl(float(po) * 100)}, Degats := {fl(de)}, Delai := {fl(dl)}, Rayon := {fl(float(ra) * 100)}, Effet := "{ef}", Munition := "{sait(mu) if mu else ""}", Coups := {co}, Tir := "{tr}", Hauteur := {fl(float(ha) * 100)}}}')
    if mu: munis.setdefault(sait(mu), []).append(i)
pieges = [f'    piege{{Id := "{sait(r[0])}", Degats := {fl(r[1])}, Bloque := {fl(r[2])}, Rayon := {fl(r[3])}, Effet := "{r[4]}", Courant := {b(r[5])}, Explose := {fl(float(r[6]) * 100)}, Usure := {fl(r[7])}}}' for r in rows(PIEGES)]
prises = [f'    prise{{Id := "{sait(r[0])}", Soin := {fl(r[1])}, Bouclier := {fl(r[2])}, Vie := {fl(r[3])}, Vitesse := {fl(r[4])}, Degats := {fl(r[5])}, Duree := {fl(r[6])}, Equipe := {b(r[7])}, Chaud := {b(r[8])}, Air := {b(r[9])}}}' for r in rows(PRISES)]
machines = [f'    machine{{Id := "{sait(r[0])}", Donne := "{sait(r[1])}", Nombre := {r[2]}, Courant := {b(r[3])}}}' for r in rows(MACHINES)]
courant = [(sait(r[0]), int(r[1])) for r in rows(COURANT)]
# pièces
RAYONS = {"Fabrication": "Stations", "Production": "Machines", "Énergie": "Courant", "Stockage": "Rangement", "Vie": "Confort", "Décoration": "Confort", "Tourelle": "Défense", "Mur": "Défense", "Au sol": "Défense", "Porte": "Défense", "Soutien": "Défense"}
P_ = {r[0]: r[1:] for r in rows(PLACES)}; pieces, modeles_p, deja = [], [], set("etabli toit_en_bois feu_de_camp coffre_en_bois lit potager torche_murale camp_de_bucherons carriere_de_pierre collecteur_d_eau pics_en_bois sacs_de_sable barricade_en_bois cloche_d_alarme douve_de_pieux forge canape etabli_renforce table_de_soins barbeles broyeur tour_de_guet coffre_en_metal piege_a_ours chausse_trappes filet_tombant socle_a_trophee porte_en_bois".split())
def piece(i, nom, techno, modele, place, vie, maxi, cible, cout="array{}"):
    d = FDIM.get(i) or DIM[modele]; pieces.append(f'    genre_piece{{Id := "{i}", Nom := "{nom}", Techno := "{techno}", Place := place_piece.{place}, Vie := {fl(vie)}, Largeur := {fl(d[0])}, Profondeur := {fl(max(d[1], .12))}, Hauteur := {fl(max(d[2], .12))}, Maxi := {maxi}, Cible := {b(cible)}, Cout := {cout}}}'); modeles_p.append((i, modele))
AUTRES = [t for t in items if t[0] in ("Base", "Défenses") and ident(t[4]) not in deja] + [("Base", ty, l, p, n, st, rec, role) for l, p, ty, n, st, rec, role in speciales if n in ("Téléporteur", "Canon à joueurs")] + [("Défenses" if ty == "Tourelle" else "Base", ty, 40, 0, n, st, rec, role) for ty, n, st, rec, role, ou in plans if ty in ("Tourelle", "Production", "Vie")]
for cat, ty, l, p, n, st, rec, role in AUTRES:
    i = ident(n)
    if n == "Pots de peinture":
        for c, a in (("bleu", "bleu"), ("rouge", "rouge"), ("blanc", "blanc"), ("jaune", "jaune")): piece("mur_peint_" + c, f"Mur peint en {a}", i, "mur_peint_" + c, "Bord", 600, 999, 1, 'array{ingredient{Id := "planche", Nombre := 2}}')
        continue
    pl = P_.get(n); mod = PORTES[n][0] if n in PORTES else i
    if pl: piece(i, n, i, mod, pl[0], float(pl[1]), pl[2], 0 if ty == "Au sol" or "Lampe" == n or "Tapis" in n else 1)
    else: piece(i, n, i, mod, "Objet", (300 + l * 15) if cat == "Base" else 400 + l * 22, {"Tourelle": 6, "Production": 3, "Énergie": 4, "Stockage": 4, "Vie": 2, "Décoration": 4, "Fabrication": 2, "Soutien": 3}.get(ty, 3), 1 if ty == "Tourelle" else 0)
for mat_, (k, vie) in NIVEAUX_MURS.items():
    te = ident("Construction en " + mat_.lower()); c = ", ".join(f'ingredient{{Id := "{ident(q)}", Nombre := {n}}}' for n, q in COUT_MUR[mat_]); c = "array{" + c + "}"; de = {"metal": "en métal", "acier": "en acier", "blinde": "blindé"}[k]
    for a, nom_, m_, pl, ci in (("sol", "Sol ou toit", "sol", "Plancher", 0), ("mur", "Mur", "mur", "Bord", 1), ("encadrement", "Passage", "encadrement", "Bord", 1), ("fenetre", "Mur avec fenêtre", "fenetre", "Bord", 1), ("escalier", "Escalier", "rampe", "Objet", 0), ("toit", "Toit pointu", "sol", "Plancher", 0)): piece(f"{a}_{k}", f"{nom_} {de}", te, f"{m_}_{k}", pl, vie, 999, ci, c)
C_ = [ident(r[1]) for r in rows(COMP)]; BRUT = [ident(r[1]) for r in rows(RAW)]; MUN = [r for r in rows(AMMO) if r[1] not in ("Caillou taillé", "Flèche", "Fléchette", "Flèche enflammée", "Flèche acide")]
refait = [ident(r[0]) for r in rows(PRISES)] + [ident(r[0]) for r in rows(JETS) if r[5] == "1"] + [ident(r[1]) for r in MUN] + C_
rec = [f'    recette_munition{{Recette := techno{{Niveau := {r[0]}, Points := 0, Id := "{ident(r[1])}", Nom := "{r[1]}", Station := "{ident(r[3]) if r[3] != "À la main" else ""}", Quantite := {r[2]}, Pret := true, Cout := array{{{", ".join(f'ingredient{{Id := "{ident(k)}", Nombre := {q}}}' for q, k in parse(r[4], 99, r[1]))}}}}}, Armes := array{{{", ".join(f'"{a}"' for a in munis.get(ident(r[1]), []))}}}}}' for r in MUN if r[1] not in MUNITIONS_A_PART]
liste = lambda L: ", ".join(f'"{x}"' for x in L); paires = lambda D, f=str: "\n".join(f'    "{k}" => {f(v)}' for k, v in D); NL = "\n"
util = [(sait(r[0]), r[1], r[2]) for r in rows(UTILISER)]; vehi = [f'    vehicule{{Id := "{ident(r[0])}", Appareil := "{r[1]}", Essence := {r[2]}, Vie := {fl(r[3])}}}' for r in rows(VEHICULES)]
tri = lambda D: [(ident(k), v) for k, v in D.items()]
txt = f"""# Généré par tools/verse_data.py à partir de tools/data.py et tools/jeu_data.py. Ne pas modifier à la main.

using {{ /Fortnite.com/Itemization }}
using {{ /Fortnite.com/Items }}
using {{ /Fortnite.com/Weapons }}
using {{ /UnrealEngine.com/Itemization }}
using {{ /Verse.org/SceneGraph }}
using {{ /Verse.org/Simulation }}

arme_portee := struct<computes>:
    Id:string
    # Munitions Fortnite : L légère, M moyenne, H lourde, C cartouche, R roquette, F flèche, N l'arme est rendue neuve.
    Types:string
    Munition:string
    Degats:float
    Bloque:float
    Deuxieme:logic
    Effet:string
    Portee:float

tourelle := struct<computes>:
    Id:string
    Portee:float
    Degats:float
    Delai:float
    Rayon:float
    Effet:string
    Munition:string
    Coups:int
    Tir:string
    Hauteur:float

prise := struct<computes>:
    Id:string
    Soin:float
    Bouclier:float
    Vie:float
    Vitesse:float
    Degats:float
    Duree:float
    Equipe:logic
    Chaud:logic
    Air:logic

recette_munition := struct<computes>:
    Recette:techno
    Armes:[]string

vehicule := struct<computes>:
    Id:string
    Appareil:string
    Essence:int
    Vie:float

ArmesNouvelles:[]arme_portee = array:
{NL.join(armes)}

ItemNouveau(Id:string)<transacts><decides>:entity =
    case (Id):
{NL.join(items_c)}
        _ =>
            false?
            BasicHammer_Creative_V1_Common{{}}

JetsNouveaux:[]arme_de_jet = array:
{NL.join(jets)}

Tourelles:[]tourelle = array:
{NL.join(tours)}

PiegesNouveaux:[]piege = array:
{NL.join(pieges)}

Prises:[]prise = array:
{NL.join(prises)}

MachinesNouvelles:[]machine = array:
{NL.join(machines)}

# Courant produit (positif) ou demandé (négatif) par chaque pièce.
CourantDe:[string]int = map:
{paires(courant)}

ViesDesTenues:[string]float = map:
{paires(tri(VIES), fl)}

BoucliersNouveaux:[string]float = map:
{paires(tri(BOUCL), fl)}

SacsNouveaux:[string]int = map:
{paires(tri(SACS))}

StockNouveau:[string]int = map:
{paires(tri(STOCK))}

# Stations qui refabriquent toutes seules ce qu'on leur a demandé : nombre par minute.
Boucles:[string]int = map:
{paires(tri(BOUCLES))}

# Une meilleure station remplace la petite.
MeilleuresStations:[string][]string = map:
{NL.join(f'    "{ident(k)}" => array{{{liste(ident(x) for x in v)}}}' for k, v in MIEUX.items())}

Munitions:[]recette_munition = array:
{NL.join(rec)}

# Se fabrique autant qu'on veut, et reste dans notre sac.
Refaits:[]string = array{{{liste(refait)}}}
Bruts:[]string = array{{{liste(BRUT)}}}
Composants:[]string = array{{{liste(C_)}}}
Fleches4:[]string = array{{"fleche_enflammee", "fleche_acide", "fleche_explosive"}}

Vehicules:[]vehicule = array:
{NL.join(vehi)}

TextesUtiliser:[string]string = map:
{NL.join(f'    "{a}" => "{t}"' for a, t, _ in util)}

ActionsDe:[string]string = map:
{NL.join(f'    "{a}" => "{c}"' for a, _, c in util)}

Eclaires:[]string = array{{{liste(ident(x) for x in ECLAIRE)}}}

# Le rayon du menu Construire où se range chaque pièce, par technologie. Les murs, sols et toits ont leur matière.
RayonDe:[string]string = map:
{NL.join(f'    "{ident(t[4])}" => "{RAYONS[t[1]]}"' for t in items if t[0] in ("Base", "Défenses"))}

PiecesNouvelles:[]genre_piece = array:
{NL.join(pieces)}

RangPiece:[string]int = map:
{NL.join(f'    "{i}" => {n}' for n, (i, m) in enumerate(modeles_p))}

"""
# ---------- marchands : prix d'après ce qu'il faut ramasser pour fabriquer ----------
from check import R, lvl
def valeur(n, vus=()):
    if n not in R or n in vus: return 1 + lvl[n] * .12
    q, ing = R[n]; return 1.2 * sum(k * valeur(x, vus + (n,)) for k, x in ing) / q
def genre(n): return "metal" if n in GM else "vie" if n in GV else "technique"
GM, GV = ([x.strip() for x in t.split(",")] for t in (MARCHAND_METAL, MARCHAND_VIE)); articles = []
MATIERES = [(r[1], int(r[0])) for r in rows(RAW)] + [(r[1], int(r[0])) for r in rows(COMP)]
for n in GM + GV: assert n in dict(MATIERES), n
for n, l in MATIERES:
    if n == "noyau de boss": continue
    v = valeur(n); lot = 20 if v < 3 else 10 if v < 12 else 5 if v < 40 else 2 if v < 120 else 1; achat = max(8, round(v * lot * 1.6)); achat = achat if achat < 50 else round(achat / 5) * 5
    articles.append(f'    article{{Id := "{sait(n)}", Genre := "{genre(n)}", Niveau := {l}, Lot := {lot}, Achat := {achat}, Vente := {max(1, achat // 4)}}}')
txt += """
# Ce que les marchands vendent et reprennent, par lots, en pièces.
article := struct<computes>:
    Id:string
    Genre:string
    Niveau:int
    Lot:int
    Achat:int
    Vente:int

Articles:[]article = array:
""" + "\n".join(articles) + "\n"
# L'objet Fortnite dont on prend l'image, pour ce qui n'est pas une arme portée (noms_fortnite.py).
txt += "\n# Ce qui existe dans Fortnite garde l'image de Fortnite : armes à lancer, repas, soins, munitions.\nImageFortniteDe(Id:string)<transacts><decides>:entity =\n    case (Id):\n"
txt += "".join(f'        "{ident(n)}" => {o}{{}}\n' for n, o in IMAGES.items()) + "        _ => ItemNouveau[Id]\n"
open(os.path.join(os.path.dirname(f), "donnees.verse"), "w", encoding="utf-8").write(afficher(txt)); print(len(armes), "armes,", len(pieces), "pièces,", len(rec), "munitions")

# ---------- descriptions.verse : une phrase par objet, montrée dans l'inventaire ----------
from descriptions import DESC as _D
_d = {ident(l.split("|")[0]): l.split("|")[1] for l in _D.strip().split("\n")}
_t = "# Généré par tools/verse_data.py à partir de tools/descriptions.py. Ne pas modifier à la main.\n\nDescriptionDe:[string]string = map:\n" + "\n".join(f'    "{k}" => "{v}"' for k, v in _d.items() if k in noms or k in IDS) + "\n"
open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "uefn", "Content", "descriptions.verse"), "w", encoding="utf-8").write(afficher(_t)); print(len(_d), "descriptions")
