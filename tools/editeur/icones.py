# Importe les images d'un dossier comme textures d'interface, dans Content/Icones.
# ns={}; exec(open(...).read(), ns); ns['importer'](r'C:\...\Saved\icones')
import unreal, os
RACINE = '/ce527335-62c8-4ca4-bee7-dc6a3851d4dc/Icones'
def importer(dossier):
    taches = []
    for f in sorted(os.listdir(dossier)):
        if not f.lower().endswith('.png'): continue
        t = unreal.AssetImportTask()
        t.set_editor_property('filename', os.path.join(dossier, f)); t.set_editor_property('destination_path', RACINE)
        t.set_editor_property('destination_name', os.path.splitext(f)[0])
        t.set_editor_property('replace_existing', True); t.set_editor_property('automated', True); t.set_editor_property('save', False)
        taches.append(t)
    unreal.AssetToolsHelpers.get_asset_tools().import_asset_tasks(taches)
    faits = []
    for t in taches:
        chemin = RACINE + '/' + t.get_editor_property('destination_name')
        tex = unreal.load_asset(chemin)
        if not tex: continue
        # Nettes à toutes les tailles, sans flou ni version réduite : ce sont des images d'écran.
        tex.set_editor_property('lod_group', unreal.TextureGroup.TEXTUREGROUP_UI)
        tex.set_editor_property('mip_gen_settings', unreal.TextureMipGenSettings.TMGS_NO_MIPMAPS)
        tex.set_editor_property('compression_settings', unreal.TextureCompressionSettings.TC_EDITOR_ICON)
        tex.set_editor_property('never_stream', True)
        tex.set_editor_property('srgb', True)
        unreal.EditorAssetLibrary.save_loaded_asset(tex)
        faits.append(t.get_editor_property('destination_name'))
    return faits
