# -*- coding: utf-8 -*-
# Photographie nos modèles 3D pour en faire les images du menu Bâtir : python3 rendre.py [modele,modele...]
# Chaque modèle est reconstruit par tools/modeles.py, cadré de trois quarts et rendu sur fond transparent -> sorties_pieces/T_m_<modele>.png
import sys, os, math
ICI = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.join(ICI, '..'))
choix = sys.argv[1].split(',') if len(sys.argv) > 1 else None
sys.argv = [sys.argv[0], '/tmp/modeles_rendus']
import bpy
from mathutils import Vector
import modeles
SORTIE = os.path.join(ICI, 'sorties_pieces'); os.makedirs(SORTIE, exist_ok=True)

def scene():
    bpy.ops.wm.read_factory_settings(use_empty=True)
    s = bpy.context.scene
    s.render.engine = 'CYCLES'; s.cycles.device = 'CPU'; s.cycles.samples = 24; s.cycles.use_denoising = False; s.cycles.max_bounces = 2
    s.render.resolution_x = s.render.resolution_y = 96; s.render.film_transparent = True
    s.render.image_settings.file_format = 'PNG'; s.render.image_settings.color_mode = 'RGBA'
    s.view_settings.view_transform = 'Standard'
    monde = bpy.data.worlds.new('m'); s.world = monde; monde.use_nodes = True
    monde.node_tree.nodes['Background'].inputs[0].default_value = (1, 1, 1, 1); monde.node_tree.nodes['Background'].inputs[1].default_value = 0.5
    soleil = bpy.data.lights.new('s', 'SUN'); soleil.energy = 2.4; o = bpy.data.objects.new('s', soleil); s.collection.objects.link(o)
    o.rotation_euler = (math.radians(50), 0, math.radians(35))
    cam = bpy.data.cameras.new('c'); cam.type = 'ORTHO'; c = bpy.data.objects.new('c', cam); s.collection.objects.link(c); s.camera = c
    return s, c

def rendre(nom):
    s, c = scene()
    modeles.pieces.clear()
    o = modeles.construire(nom)
    coins = [o.matrix_world @ Vector(p) for p in o.bound_box]
    centre = sum(coins, Vector()) / 8
    # De trois quarts, un peu au-dessus.
    sens = Vector((0.75, -1.0, 0.62)).normalized()
    c.location = centre + sens * 60
    c.rotation_euler = (-sens).to_track_quat('-Z', 'Y').to_euler()
    droite = c.rotation_euler.to_matrix() @ Vector((1, 0, 0)); haut = c.rotation_euler.to_matrix() @ Vector((0, 1, 0))
    xs = [(p - centre).dot(droite) for p in coins]; ys = [(p - centre).dot(haut) for p in coins]
    c.data.ortho_scale = max(max(xs) - min(xs), max(ys) - min(ys)) * 1.06
    c.location += droite * (max(xs) + min(xs)) / 2 + haut * (max(ys) + min(ys)) / 2
    c.data.clip_end = 500
    s.render.filepath = os.path.join(SORTIE, 'T_m_' + nom + '.png')
    bpy.ops.render.render(write_still=True)

if __name__ == '__main__':
    for nom in (choix or list(modeles.MODELES)):
        if nom.startswith(('r_', 'p_')) or nom in ('sol_herbe', 'fantome'): continue
        try: rendre(nom)
        except Exception as e: print('RATE', nom, str(e)[:120])

def verse():
    # Quelle image pour quelle pièce : pieces.json (identifiant -> modèle), tiré de modeles.verse et donnees.verse.
    import json
    M = json.load(open(os.path.join(ICI, 'pieces.json')))
    faits = {f[4:-4] for f in os.listdir(SORTIE)}
    L = ["# Généré par tools/icones/rendre.py : la photo du modèle 3D de chaque pièce de la base. Ne pas modifier à la main.", "",
         "using { /Verse.org/Assets }", "", "IconePiece(Id:string)<transacts><decides>:texture =", "    Aucune:[]texture = array{}", "    case (Id):"]
    L += ['        "%s" => Icones.T_m_%s' % (i, m) for i, m in M.items() if m in faits] + ["        _ => Aucune[0]", ""]
    open(os.path.join(ICI, '..', '..', 'uefn', 'Content', 'icones_pieces.verse'), 'w', encoding='utf-8').write("\n".join(L))

if __name__ == '__main__':
    verse(); print(len(os.listdir(SORTIE)), 'images')
