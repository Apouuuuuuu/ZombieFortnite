import unreal, os
R = '/ce527335-62c8-4ca4-bee7-dc6a3851d4dc'
def importer(dossier, collision=True):
    at = unreal.AssetToolsHelpers.get_asset_tools(); E = unreal.EditorAssetLibrary; out = []
    for f in sorted(os.listdir(dossier)):
        if not f.lower().endswith('.fbx'): continue
        t = unreal.AssetImportTask(); t.filename = os.path.join(dossier, f); t.destination_path = R + '/Modeles'
        t.automated = True; t.replace_existing = True; t.save = False
        o = unreal.FbxImportUI(); o.import_mesh = True; o.import_materials = False; o.import_textures = False; o.import_as_skeletal = False; o.import_animations = False
        o.static_mesh_import_data.combine_meshes = True; o.static_mesh_import_data.auto_generate_collision = False
        t.options = o; at.import_asset_tasks([t])
        p = R + '/Modeles/' + f[:-4]; m = E.load_asset(p)
        if not m: out.append((f, 'ECHEC')); continue
        sm = m.static_materials; manque = []
        for i, s in enumerate(sm):
            n = str(s.material_slot_name); mp = R + '/Materiaux/' + n
            if E.does_asset_exist(mp): m.set_material(i, E.load_asset(mp))
            else: manque.append(n)
        if collision:
            b = m.get_editor_property('body_setup')
            if b: b.set_editor_property('collision_trace_flag', unreal.CollisionTraceFlag.CTF_USE_COMPLEX_AS_SIMPLE)
        E.save_asset(p); out.append((f[:-4], len(sm), manque))
    return out
