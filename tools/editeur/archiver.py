# Range dans Saved/ ce que Git doit garder : carte.tgz (les objets posés) et contenu.tgz (modèles, matériaux, animations, carte).
# ns={}; exec(open(...).read(), ns); n = await asyncio.to_thread(ns['archiver'])
import os, tarfile
PROJET = r'C:\Users\gagel\Documents\Fortnite Projects\ZombieFortnite'
def archiver():
    contenu = os.path.join(PROJET, 'Content')
    with tarfile.open(os.path.join(PROJET, 'Saved', 'carte.tgz'), 'w:gz', compresslevel=5) as t:
        for d in ('__ExternalActors__', '__ExternalObjects__'):
            if os.path.isdir(os.path.join(contenu, d)): t.add(os.path.join(contenu, d), arcname=d)
    n = 0
    with tarfile.open(os.path.join(PROJET, 'Saved', 'contenu.tgz'), 'w:gz', compresslevel=5) as t:
        for racine, dossiers, fichiers in os.walk(contenu):
            dossiers[:] = [d for d in dossiers if not d.startswith('__External')]
            for f in fichiers:
                if f.endswith(('.uasset', '.umap')):
                    chemin = os.path.join(racine, f); t.add(chemin, arcname=os.path.relpath(chemin, contenu)); n += 1
    return n, os.path.getsize(os.path.join(PROJET, 'Saved', 'carte.tgz')), os.path.getsize(os.path.join(PROJET, 'Saved', 'contenu.tgz'))
