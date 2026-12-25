# Découpe les planches d'icônes (grilles 4 x 4) en une image par objet, et écrit icones.verse.
# python3 decouper.py planche1.png planche2.png ... (dans l'ordre) [objet=planche.png#case] -> sorties/T_<objet>.png, controle.png, ../../uefn/Content/icones.verse
import sys, os, numpy as np, cv2
from PIL import Image, ImageDraw
# Ce qu'il y a sur chaque planche, dans l'ordre des cases : planches.json (la planche 1 d'abord).
import json, re
PLANCHES = json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'planches.json'), encoding='utf-8'))
TAILLE = 128

def detourer(im):
    # Si le fond n'est pas transparent, on retire la couleur des coins (à peu près unie).
    a = np.array(im.convert('RGBA'))
    if (a[..., 3] < 250).mean() > 0.05: return a
    coins = np.concatenate([a[:6, :6, :3].reshape(-1, 3), a[:6, -6:, :3].reshape(-1, 3), a[-6:, :6, :3].reshape(-1, 3), a[-6:, -6:, :3].reshape(-1, 3)])
    fond = np.median(coins, axis=0)
    ecart = np.abs(a[..., :3].astype(int) - fond).max(axis=2)
    masque = (ecart < 28).astype(np.uint8)
    # Seul le fond relié aux bords part : un reflet blanc dans une icône reste.
    n, etiquettes = cv2.connectedComponents(masque, connectivity=4)
    bords = set(np.unique(np.concatenate([etiquettes[0], etiquettes[-1], etiquettes[:, 0], etiquettes[:, -1]]))) - {0}
    dehors = np.isin(etiquettes, list(bords)) & (masque > 0)
    a[..., 3] = np.where(dehors, 0, 255).astype(np.uint8)
    # Adoucir le bord d'un pixel.
    a[..., 3] = cv2.GaussianBlur(a[..., 3], (3, 3), 0)
    return a

def decouper(chemin, noms, sortie):
    a = detourer(Image.open(chemin))
    h, w = a.shape[:2]
    plein = (a[..., 3] > 40).astype(np.uint8)
    n, etiquettes, stats, centres = cv2.connectedComponentsWithStats(plein, connectivity=8)
    cases = {}
    for k in range(1, n):
        if stats[k, cv2.CC_STAT_AREA] < 40: continue
        c = min(3, int(centres[k][0] * 4 / w)); l = min(3, int(centres[k][1] * 4 / h))
        cases.setdefault(l * 4 + c, []).append(k)
    faits = []
    for i, nom in enumerate(noms):
        if i not in cases or not nom: continue
        moi = np.isin(etiquettes, cases[i])
        ys, xs = np.where(moi)
        x0, x1, y0, y1 = xs.min(), xs.max() + 1, ys.min(), ys.max() + 1
        morceau = a[y0:y1, x0:x1].copy()
        # On ne garde que ce qui est à cet objet (et son bord adouci), pas un bout du voisin.
        garde = cv2.dilate(moi[y0:y1, x0:x1].astype(np.uint8), np.ones((5, 5), np.uint8))
        morceau[..., 3] = (morceau[..., 3] * garde).astype(np.uint8)
        im = Image.fromarray(morceau)
        k = (TAILLE - 10) / max(im.size)
        im = im.resize((max(1, round(im.size[0] * k)), max(1, round(im.size[1] * k))), Image.LANCZOS)
        fond = Image.new('RGBA', (TAILLE, TAILLE), (0, 0, 0, 0))
        fond.paste(im, ((TAILLE - im.size[0]) // 2, (TAILLE - im.size[1]) // 2), im)
        fond.save(os.path.join(sortie, 'T_' + nom + '.png'))
        faits.append(nom)
    return faits

def verse(noms, chemin):
    # Ce qui existe tel quel dans Fortnite garde l'image de Fortnite (fortnite.json) : pas d'image à nous pour lui.
    deja = set(json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'fortnite.json'))))
    noms = [n for n in noms if n not in deja]
    lignes = ['# Généré par tools/icones/decouper.py : l\'image de chaque objet, quand il en a une. Ne pas modifier à la main.', '',
              'using { /Verse.org/Assets }', '', 'IconeDe(Id:string)<transacts><decides>:texture =', '    Aucune:[]texture = array{}', '    case (Id):']
    lignes += ['        "%s" => Icones.T_%s' % (n, n) for n in noms] + ['        _ => Aucune[0]', '']
    open(chemin, 'w', encoding='utf-8').write('\n'.join(lignes))

def controle(noms, sortie):
    # Une planche avec les noms, pour vérifier à l'oeil que chaque image est bien le bon objet.
    col = 8; pas = 150
    im = Image.new('RGB', (col * pas, ((len(noms) + col - 1) // col) * pas), (40, 46, 56)); d = ImageDraw.Draw(im)
    for i, n in enumerate(noms):
        x, y = (i % col) * pas, (i // col) * pas
        ic = Image.open(os.path.join(sortie, 'T_' + n + '.png')); im.paste(ic, (x + 11, y + 2), ic)
        d.text((x + 4, y + 132), n[:22], fill=(255, 255, 255))
    im.save(os.path.join(sortie, 'controle.png'))

if __name__ == '__main__':
    ici = os.path.dirname(os.path.abspath(__file__)); sortie = os.path.join(ici, 'sorties'); os.makedirs(sortie, exist_ok=True)
    tous = []
    planches = [c for c in sys.argv[1:] if '=' not in c]
    for i, chemin in enumerate(planches):
        # Le numéro dans le nom du fichier dit quelle planche c'est : planche-07.png, planche-01-v3.png.
        rang = int(re.search(r'(\d+)', os.path.basename(chemin)).group(1)) - 1
        f = decouper(chemin, PLANCHES[rang], sortie); print(os.path.basename(chemin), len(f), 'sur', len(PLANCHES[rang])); tous += f
    # Un objet pris ailleurs : « pierre=autre_planche.png#1 » (la case 1, comptée de 0 à 15).
    for regle in [c for c in sys.argv[1:] if '=' in c]:
        nom, reste = regle.split('='); chemin, rang = reste.rsplit('#', 1)
        decouper(chemin, [nom if k == int(rang) else '' for k in range(16)], sortie); print(nom, 'pris dans', os.path.basename(chemin))
        if nom not in tous: tous.append(nom)
    controle(tous, sortie)
    verse(tous, os.path.join(ici, '..', '..', 'uefn', 'Content', 'icones.verse'))
    print(len(tous), 'icônes')
