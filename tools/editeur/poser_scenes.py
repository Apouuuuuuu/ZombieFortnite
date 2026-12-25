# Dans l'éditeur : pose les scènes de tools/scenes_pose.json (copié dans Saved/), par morceaux (un appel ne dure pas plus de 110 s).
#   ns['poser'](0, 2500) ; ns['vider']() enlève tout ; ns['releve']() note la place prise par chaque objet du niveau (boites.json).
import json, time, unreal
S = r"C:\Users\gagel\Documents\Fortnite Projects\ZombieFortnite\Saved" + "\\"
sub = unreal.get_editor_subsystem(unreal.EditorActorSubsystem)
def poser(debut, fin, fichier="scenes_pose.json", limite=95):
    d = json.load(open(S + fichier, encoding="utf-8")); classe, rates, t = {}, set(), time.time(); n = debut
    for n in range(debut, min(fin, len(d["poses"]))):
        if time.time() - t > limite: return n, sorted(rates)
        nom, x, y, z, yaw, e, dossier = d["poses"][n]
        try:
            if nom not in classe: classe[nom] = unreal.load_asset(d["chemins"][nom]).get_prop_actor_class()
            a = sub.spawn_actor_from_class(classe[nom], unreal.Vector(x, y, z), unreal.Rotator(0, 0, yaw))
            if e != 1: a.set_actor_scale3d(unreal.Vector(*(e if isinstance(e, list) else (e, e, e))))
            a.set_folder_path(dossier)
        except Exception as ex: rates.add((nom, str(ex)[:80]))
    return min(fin, len(d["poses"])), sorted(rates)
def vider(prefixe="Scenes"):
    l = [a for a in sub.get_all_level_actors() if str(a.get_folder_path()).startswith(prefixe)]; sub.destroy_actors(l); return len(l)
def retirer_mes_modeles():
    # Mes modèles posés dans le décor (dossier Modeles du projet), sauf le terrain.
    l = [a for a in sub.get_all_level_actors() if a.get_class().get_name() == "FortStaticMeshActor" and not str(a.get_folder_path()).startswith("Carte/Sol")
         and "/Modeles/" in (a.static_mesh_component.static_mesh.get_path_name() if a.static_mesh_component.static_mesh else "")]
    sub.destroy_actors(l); return len(l)
def releve():
    D = []
    for a in sub.get_all_level_actors():
        f = str(a.get_folder_path())
        if f == "Reserve" or f.startswith("Ambiance") or f == "Carte/Sol": continue
        o, e = a.get_actor_bounds(True)
        if e.x <= 0 or e.x > 6000: o, e = a.get_actor_bounds(False)
        D.append((a.get_class().get_name(), f, round(o.x), round(o.y), round(o.z), round(e.x), round(e.y), round(e.z)))
    json.dump(D, open(S + "boites.json", "w")); return len(D)
