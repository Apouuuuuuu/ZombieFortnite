# Dans l'éditeur : photographie un par un les objets Fortnite de chaque pièce, haut dans le ciel, avec le hublot du niveau.
#   ns['photos'](call_tool, debut, fin) écrit Saved/photos/<id>.png et Saved/photos/ciel_<n>.png (le même cadre sans l'objet) :
#   tools/icones/photos.py enlève ensuite le ciel et fait les images T_m_*. Liste : Saved/formes_pose.json (tools/formes.py).
import asyncio, base64, json, math, os, time, unreal
S = r"C:\Users\gagel\Documents\Fortnite Projects\ZombieFortnite\Saved" + "\\"; D = S + "photos\\"; os.makedirs(D, exist_ok=True)
sub = unreal.get_editor_subsystem(unreal.EditorActorSubsystem); ICI = (0.0, 0.0, 90000.0)
async def cliche(ct, chemin, cam, rot):
    r = await ct('SceneCaptureToolset.SceneCaptureToolset.CaptureEditorViewport', captureTransform={'translation': dict(zip('xyz', cam)), 'rotation': {'pitch': rot[0], 'yaw': rot[1], 'roll': 0}, 'scale3D': {'x': 1, 'y': 1, 'z': 1}}, bShowUI=False)
    d = r['image']; d = d.get('data') if hasattr(d, 'get') else getattr(d, 'data', None)
    if not d: return False
    open(chemin, 'wb').write(base64.b64decode(d) if isinstance(d, str) else bytes(d)); return True
async def photos(ct, debut, fin, limite=50, choix=None):
    # Sans les symboles de l'éditeur (ampoules, haut-parleurs, cadres).
    for i in ('BillboardSprites', 'LightRadius', 'AudioRadius'):
        try: await ct('EditorToolset.EditorAppToolset.SetShowFlag', flagName=i, bEnabled=False)
        except Exception as e: print(e)
    d = json.load(open(S + "formes_pose.json", encoding="utf-8")); ids = [k for k in d["formes"] if not k.startswith(("x_", "p_"))] if choix is None else choix
    t = time.time(); rates = []; k = debut
    for k in range(debut, min(fin, len(ids))):
        if time.time() - t > limite: return k, len(ids), rates
        n = ids[k]; g = d["formes"][n]; ch = d["fiches"][g["rang"]]
        try:
            cl = {k2: c2 for k2, _, c2 in d["reserve"]}.get(n); a = sub.spawn_actor_from_class(unreal.load_class(None, cl) if cl else unreal.load_asset(ch + "." + ch.split("/")[-1]).get_prop_actor_class(), unreal.Vector(*ICI), unreal.Rotator(0, 0, 0)); a.set_folder_path("Catalogue")
            mi, ma, _ = mesurer(a, ICI); e = max(ma[j] - mi[j] for j in range(3)); c = [ICI[j] + (mi[j] + ma[j]) / 2 for j in range(3)]
            # Un mur se voit de face (il est mince) ; le reste de trois quarts.
            dx, dy = ma[0] - mi[0], ma[1] - mi[1]; yaw = 205.0 if dx < dy else 245.0
            if min(dx, dy) > .45 * max(dx, dy): yaw = 215.0
            # On ne veut que le petit carré du milieu : l'objet y tient avec un peu de marge.
            r = math.sqrt(sum(((ma[j] - mi[j]) / 2) ** 2 for j in range(3))); dist = r / math.sin(math.radians(17)); p = -18.0
            v = (math.cos(math.radians(p)) * math.cos(math.radians(yaw)), math.cos(math.radians(p)) * math.sin(math.radians(yaw)), math.sin(math.radians(p))); cam = [c[j] - v[j] * dist for j in range(3)]
            # Un seul cliché par cadre : au deuxième, UEFN laisse une traînée du premier objet. Pour des textures nettes, faire deux passes.
            await asyncio.sleep(.1)
            ok = await cliche(ct, D + n + ".png", cam, (p, yaw)); sub.destroy_actor(a)
            ok = ok and await cliche(ct, D + n + "_ciel.png", cam, (p, yaw))
            if not ok: rates.append(n)
        except Exception as x: rates.append((n, repr(x)[:90]))
    return min(fin, len(ids)), len(ids), rates
