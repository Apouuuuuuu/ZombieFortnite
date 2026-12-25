import bpy, bmesh, math, sys
out = sys.argv[1]
bpy.ops.wm.read_factory_settings(use_empty=True)
for nom in ("Blanc", "Vert", "Bleu", "Violet", "Or"):
    me = bpy.data.meshes.new("SM_lueur_" + nom.lower()); bm = bmesh.new(); uv = bm.loops.layers.uv.new("UVMap")
    n = 10; H = 1.7 if nom in ("Blanc", "Vert") else 2.4 if nom == "Bleu" else 3.4
    def anneau(r, z): return [bm.verts.new((r * math.cos(2 * math.pi * i / n), r * math.sin(2 * math.pi * i / n), z)) for i in range(n)]
    # Colonne qui s'efface vers le haut, et halo au sol.
    for r0, r1, z0, z1, v0, v1 in ((.09, .03, .02, H, .25, 1.0), (.05, .30, .03, .03, .1, 1.0), (.16, .05, .02, H * .45, .55, 1.0)):
        a, b = anneau(r0, z0), anneau(r1, z1)
        for i in range(n):
            f = bm.faces.new((a[i], a[(i + 1) % n], b[(i + 1) % n], b[i]))
            for l, v in zip(f.loops, (v0, v0, v1, v1)): l[uv].uv = (.5, v)
    bm.to_mesh(me); bm.free()
    o = bpy.data.objects.new(me.name, me); bpy.context.collection.objects.link(o)
    m = bpy.data.materials.new("M_Lueur" + nom); me.materials.append(m)
    bpy.ops.object.select_all(action="DESELECT"); o.select_set(True); bpy.context.view_layer.objects.active = o
    bpy.ops.export_scene.fbx(filepath=f"{out}/{me.name}.fbx", use_selection=True, mesh_smooth_type="FACE", add_leaf_bones=False, bake_anim=False)
    print(me.name, len(me.polygons))
