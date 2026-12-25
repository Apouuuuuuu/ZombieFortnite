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
