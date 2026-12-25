import unreal, json
D = r'C:\Users\gagel\Documents\Fortnite Projects\ZombieFortnite\Saved'
A = {'faune': '/CRD_WildlifeSpawner/SetupAssets/PID_Device_WildlifeSpawnerV2.PID_Device_WildlifeSpawnerV2', 'lucioles': '/CRD_Firefly_Spawner/SetupAssets/PID_Device_FireflySpawner.PID_Device_FireflySpawner',
     'vfx': '/CRD_VFX_Spawner/SetupAssets/PID_Device_VFX_Spawner_V2.PID_Device_VFX_Spawner_V2', 'feu': '/CRD_Campfire/SetupAssets/PID_Device_Campfire_V2.PID_Device_Campfire_V2'}
S = 'CreativeDeviceTools.CreativeDeviceSubsystem.'
CACHE = {}
async def valeurs(ct, p, option):
    if option not in CACHE:
        o = await ct(S + 'GetClassicDeviceOptionValues', devicePath=p, optionName=option)
        CACHE[option] = o['values'] if isinstance(o, dict) and 'values' in o else o
    return CACHE[option]
async def regler(ct, p, option, voulu, par='label'):
    V = await valeurs(ct, p, option)
    for v in V:
        if (par == 'label' and v['label'] == voulu) or (par == 'fin' and v['value'].split('.')[-1] == voulu):
            await ct(S + 'SetClassicDeviceOption', devicePath=p, optionName=option, value=v['value']); return True
    raise Exception(option + ' ? ' + voulu)
async def poser(ct, debut, fin):
    L = json.load(open(D + r'\ambiance.json')); sub = unreal.get_editor_subsystem(unreal.EditorActorSubsystem)
    deja = {a.get_actor_label() for a in sub.get_all_level_actors() if a.get_actor_label().startswith('Amb_')}
    out = []
    for o in L[debut:fin]:
        if o['nom'] in deja: continue
        try:
            haut = {'vfx': 60, 'faune': 30, 'lucioles': 120, 'feu': 0}[o['sorte']]
            r = await ct('EditorToolset.LevelToolset.AddToSceneFromAsset', assetPath=A[o['sorte']], name=o['nom'], xform={'translation': {'x': o['x'], 'y': o['y'], 'z': o['z'] + haut}, 'rotation': {'pitch': 0, 'yaw': 0, 'roll': 0}, 'scale3D': {'x': 1, 'y': 1, 'z': 1}})
            p = r['refPath']
            async def mets(k, v): await ct(S + 'SetClassicDeviceOption', devicePath=p, optionName=k, value=v)
            if o['sorte'] == 'vfx':
                effet = o['reglage'].split(':')[0]
                await regler(ct, p, 'Visual_Effect', effet, 'fin')
                if o['reglage'].endswith(':VERT'):
                    await mets('Colorize VFX', 'True'); await mets('Custom Color', '(R=0.150000,G=0.900000,B=0.100000,A=1.000000)')
            elif o['sorte'] == 'faune':
                animal = o['reglage'].split(':')[0]
                await regler(ct, p, 'Type', animal)
                if o['reglage'].endswith(':NEIGE'): await regler(ct, p, 'BiomeVariant', 'NEIGE')
                for k, v in (('SpawnCount', '3'), ('SpawnTimer', '90.0'), ('SpawnRadius_m', '12.0'), ('ActivateFromAnyDistance', 'False'), ('ActivationDistance', '50.0')): await mets(k, v)
            elif o['sorte'] == 'lucioles':
                await mets('TotalSpawnLimit', '100'); await regler(ct, p, 'RespawnTimer', '120,0 SECONDES')
            elif o['sorte'] == 'feu':
                await mets('StartLit', 'True'); await mets('UsesWood', 'False')
            act = unreal.find_object(None, p)
            if act: act.set_folder_path('Ambiance')
            out.append((o['nom'], 'ok'))
        except Exception as e:
            out.append((o['nom'], str(e)[:160]))
    return [x for x in out if x[1] != 'ok'], len(out)
