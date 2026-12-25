# Dans l'éditeur (execute_python) : charge des fiches d'objets Fortnite (PPID), les range en vitrine à 600 m au-dessus de la
# carte (dossier « Catalogue », à supprimer ensuite) et note leur taille réelle. Entrée et sortie dans Saved/.
#   ns={}; exec(open(r'...\Saved\catalogue.py',encoding='utf-8').read(),ns); ns['catalogue']('choix.json','mesures.json')
# choix.json : {"nom": "/CR_Legacy/.../PPID_..."}. La liste des 102 400 fiches : ar.get_assets_by_class('FortPlaysetPropItemDefinition').
import json, unreal
S = r"C:\Users\gagel\Documents\Fortnite Projects\ZombieFortnite\Saved" + "\\"
def mesurer(a, base):
    mi, ma, ms = [1e9] * 3, [-1e9] * 3, []
    for q in a.get_components_by_class(unreal.StaticMeshComponent):
        m = q.static_mesh
        if not m or not q.is_visible(): continue
        ms.append(m.get_path_name()); b = m.get_bounding_box(); t = q.get_world_transform()
        for x in (b.min.x, b.max.x):
            for y in (b.min.y, b.max.y):
                for z in (b.min.z, b.max.z):
                    v = t.transform_location(unreal.Vector(x, y, z)); w = (v.x - base[0], v.y - base[1], v.z - base[2])
                    for j in range(3): mi[j] = min(mi[j], w[j]); ma[j] = max(ma[j], w[j])
    if not ms:
        o, e = a.get_actor_bounds(False); mi = [o.x - e.x - base[0], o.y - e.y - base[1], o.z - e.z - base[2]]; ma = [o.x + e.x - base[0], o.y + e.y - base[1], o.z + e.z - base[2]]
    return [round(v) for v in mi], [round(v) for v in ma], ms
def catalogue(entree, sortie, vitrine=True):
    sub = unreal.get_editor_subsystem(unreal.EditorActorSubsystem); d = json.load(open(S + entree)); res = {}
    for i, k in enumerate(d):
        try:
            c = unreal.load_asset(d[k]).get_prop_actor_class(); a = sub.spawn_actor_from_class(c, unreal.Vector(0, 0, 60000.0), unreal.Rotator(0, 0, 0)); a.set_folder_path("Catalogue")
            mi, ma, ms = mesurer(a, (0, 0, 60000.0)); res[k] = {"p": d[k], "c": c.get_path_name(), "min": mi, "max": ma, "m": ms[:4]}
            if not vitrine: sub.destroy_actor(a); continue
            s = 430.0 / max(60, max(ma[j] - mi[j] for j in range(3))); p, q = i // 40, i % 40
            a.set_actor_scale3d(unreal.Vector(s, s, s)); a.set_actor_location(unreal.Vector(p * 20000.0 + (q % 10) * 520.0 - (mi[0] + ma[0]) / 2 * s, (q // 10) * 900.0 - (mi[1] + ma[1]) / 2 * s, 60000.0 + (q // 10) * 330.0 - mi[2] * s), False, False)
        except Exception as ex: res[k] = {"p": d[k], "err": str(ex)[:160]}
    json.dump(res, open(S + sortie, "w")); return len(res), [(k, v["err"]) for k, v in res.items() if "err" in v]
def vider():
    sub = unreal.get_editor_subsystem(unreal.EditorActorSubsystem); l = [a for a in sub.get_all_level_actors() if str(a.get_folder_path()) == "Catalogue"]
    sub.destroy_actors(l); return len(l)
