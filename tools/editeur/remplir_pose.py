import unreal, json, time
D = r'C:\Users\gagel\Documents\Fortnite Projects\ZombieFortnite\Saved'
async def poser(ct, debut, fin, secondes=85):
    L = json.load(open(D + r'\remplir.json')); sub = unreal.get_editor_subsystem(unreal.EditorActorSubsystem)
    deja = {a.get_actor_label() for a in sub.get_all_level_actors() if a.get_actor_label().startswith('Rempli_')}
    t0 = time.time(); ok = 0; rate = []; i = debut
    for i in range(debut, min(fin, len(L))):
        if time.time() - t0 > secondes: break
        o = L[i]; nom = 'Rempli_%04d' % i
        if nom in deja: continue
        try:
            r = await ct('EditorToolset.LevelToolset.AddToSceneFromAsset', assetPath=o['chemin'], name=nom, xform={'translation': {'x': o['x'], 'y': o['y'], 'z': o['z']}, 'rotation': {'pitch': 0, 'yaw': o['yaw'], 'roll': 0}, 'scale3D': {'x': o['e'], 'y': o['e'], 'z': o['e']}})
            a = unreal.find_object(None, r['refPath'])
            if a: a.set_folder_path('Carte/Remplissage')
            ok += 1
        except Exception as e:
            rate.append((i, o['nom'], str(e)[:90]))
    else:
        i += 1
    return ok, i, len(L), rate[:4], len(rate)
