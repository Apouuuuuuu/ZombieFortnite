# Dans l'éditeur : range sous la carte la réserve de murs, sols et escaliers Fortnite (tools/formes_pose.json, copié dans Saved/)
# et rend les listes à relier à l'appareil du jeu (Fiches, Reserve). À relancer après tools/formes.py.
import json, unreal
S = r"C:\Users\gagel\Documents\Fortnite Projects\ZombieFortnite\Saved" + "\\"
def reserve(refaire=True):
    sub = unreal.get_editor_subsystem(unreal.EditorActorSubsystem); d = json.load(open(S + "formes_pose.json", encoding="utf-8"))
    vieux = [a for a in sub.get_all_level_actors() if str(a.get_folder_path()) == "Reserve"]
    if refaire: sub.destroy_actors(vieux)
    noms = []
    for t, (k, n, c) in enumerate(d["reserve"]):
        cl = unreal.load_class(None, c)
        for i in range(n):
            a = sub.spawn_actor_from_class(cl, unreal.Vector(-24000 + 900 * t, -9000, -3000), unreal.Rotator(0, 0, 0))
            a.set_editor_property("is_spatially_loaded", False)
            a.set_folder_path("Reserve"); a.set_actor_label("R_%s_%d" % (k, i)); noms.append(a.get_path_name())
    return noms, [p + "." + p.split("/")[-1] for p in d["fiches"]]
# Les coffres et les caisses de la carte (tools/monde_pose.json), et ce qui ne bouge pas : plans, nids, repaires, radios.
def monde(refaire=True):
    import random
    sub = unreal.get_editor_subsystem(unreal.EditorActorSubsystem); d = json.load(open(S + "monde_pose.json")); f = json.load(open(S + "formes_pose.json", encoding="utf-8")); F = f["formes"]; P = f["fiches"]
    if refaire: sub.destroy_actors([a for a in sub.get_all_level_actors() if str(a.get_folder_path()) == "Butin"])
    random.seed(7); classe = {}
    def pose(k, x, y, z, tour, fois=1.0):
        import math
        g = F[k]
        if k not in classe: classe[k] = unreal.load_asset(P[g["rang"]]).get_prop_actor_class()
        # Même décalage que Place() dans objets.verse ; ici l'axe Y est l'opposé de Left.
        an = math.radians(tour); t = g["taille"] * fois; av, ga = g["avant"] * fois, g["gauche"] * fois
        lac = -(tour + 90 * g["quart"])
        a = math.radians(-lac); fx, fl = math.cos(a), math.sin(a); lx, ll = -math.sin(a), math.cos(a)
        a = sub.spawn_actor_from_class(classe[k], unreal.Vector(x + fx * av + lx * ga, y - (fl * av + ll * ga), z + g["haut"] * fois), unreal.Rotator(0, 0, lac))
        a.set_actor_scale3d(unreal.Vector(t, t, t)); a.set_folder_path("Butin"); return a
    noms = []
    for k, x, y, z in d["contenants"]:
        a = pose(k, x, y, z, random.choice((0, 90, 180, 270)) + random.uniform(-12, 12)); a.set_actor_label("B_%s_%d" % (k, len(noms))); noms.append(a.get_path_name())
    for x, y, z in d["plans"]: pose("x_plan", x, y, z + 6, random.uniform(0, 360)).set_actor_label("Plan")
    for x, y, z in d["nids"]: pose("x_nid", x, y, z, random.uniform(0, 360)).set_actor_label("Nid")
    for x, y, z in d["repaires"]: pose("x_nid", x, y, z, random.uniform(0, 360), .6).set_actor_label("Repaire")
    for x, y, z in d["radios"]: pose("x_usb", x, y, z, random.uniform(0, 360)).set_actor_label("Radio")
    return noms
JEU = "/ce527335-62c8-4ca4-bee7-dc6a3851d4dc/ZombieFortnite.ZombieFortnite:PersistentLevel.VerseDevice_C_UAID_00E04C239987722103_1195710754"
async def relier(ct, **listes):
    # relier(call_tool, apercus=[chemins], fouilles=[chemins]) : remplit les listes de l'appareil du jeu.
    script = json.loads(await ct('EditorToolset.ObjectToolset.GetProperties', instance={'refPath': JEU}, properties=['Script']))['Script']['refPath']
    # L'éditeur refuse de remplacer une liste par une autre d'une taille différente : on la vide d'abord.
    await ct('EditorToolset.ObjectToolset.SetProperties', instance={'refPath': script}, values=json.dumps({k: [] for k in listes}))
    return await ct('EditorToolset.ObjectToolset.SetProperties', instance={'refPath': script}, values=json.dumps({k: [{'refPath': p} for p in v] for k, v in listes.items()}))
# Un modèle d'aperçu par pièce, en matière d'hologramme et sans collision, rangé sous la carte. L'ordre est celui de formes.verse.
def apercus():
    sub = unreal.get_editor_subsystem(unreal.EditorActorSubsystem); d = json.load(open(S + "formes_pose.json", encoding="utf-8"))
    sub.destroy_actors([a for a in sub.get_all_level_actors() if str(a.get_folder_path()) == "Apercus"])
    mat = unreal.load_asset(JEU.split("/ZombieFortnite.")[0] + "/Materiaux/M_Fantome"); noms = []; rates = []
    # Les murs viennent de leur classe de construction ; une porte montre un mur percé (le jeu dessine le battant).
    classes = {k: c for k, n, c in d["reserve"]}
    for k in ("porte_en_bois", "porte_en_pierre", "porte_en_metal", "sas_blinde", "portail_militaire", "herse", "porte_a_energie"): classes[k] = "/Game/Building/ActorBlueprints/Wall/WoodMines_DoorC.WoodMines_DoorC_C"
    for k, f in d["formes"].items():
        if k[:2] in ("x_", "p_"): noms.append(noms[0]); continue
        try: cl = unreal.load_class(None, classes[k]) if k in classes else unreal.load_asset((lambda p: p + "." + p.split("/")[-1])(d["fiches"][f["rang"]])).get_prop_actor_class()
        except Exception as e: rates.append((k, str(e)[:80])); noms.append(noms[0]); continue
        a = sub.spawn_actor_from_class(cl, unreal.Vector(-20000 + 40 * f["rang"], -13000, -3000), unreal.Rotator(0, 0, 0))
        a.set_folder_path("Apercus"); a.set_actor_label("G_" + k)
        try: a.set_editor_property("is_spatially_loaded", False)
        except Exception as e: rates.append((k, "spatial"))
        a.set_actor_enable_collision(False)
        for c in a.get_components_by_class(unreal.PrimitiveComponent):
            c.set_collision_enabled(unreal.CollisionEnabled.NO_COLLISION)
            if isinstance(c, unreal.MeshComponent):
                for i in range(c.get_num_materials()): c.set_material(i, mat)
        noms.append(a.get_path_name())
    return noms, rates
# Les boutons de Fortnite, invisibles, que le jeu pose sur les coffres proches (cercle à remplir en restant appuyé).
async def fouilles(ct, n=24):
    sub = unreal.get_editor_subsystem(unreal.EditorActorSubsystem)
    sub.destroy_actors([a for a in sub.get_all_level_actors() if a.get_actor_label().startswith("F_") and "Button" in a.get_class().get_name()])
    for i in range(n):
        await ct('EditorToolset.LevelToolset.AddToSceneFromAsset', assetPath='/CreativeCoreDevices/SetupAssets/PID_Device_Button.PID_Device_Button', name='F_%d' % i, xform={'translation': {'x': -20000 + 300 * i, 'y': -12000, 'z': -3000}})
    L = {a.get_actor_label(): a for a in sub.get_all_level_actors() if a.get_actor_label().startswith("F_") and "Button" in a.get_class().get_name()}
    for a in L.values():
        a.set_folder_path("Fouilles")
        try: a.set_editor_property("is_spatially_loaded", False)
        except Exception: pass
        for o, v in (("InteractTime", "1.0"), ("VisibleDuringGame", "False"), ("InteractionRadius", "1.2"), ("TriggerSound", "False"), ("Interaction Text", "Ouvrir")):
            await ct('CreativeDeviceTools.CreativeDeviceSubsystem.SetClassicDeviceOption', devicePath=a.get_path_name(), optionName=o, value=v)
    return [L["F_%d" % i].get_path_name() for i in range(n)]
