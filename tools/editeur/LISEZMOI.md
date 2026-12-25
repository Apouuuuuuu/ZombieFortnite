# Scripts à lancer dans l'éditeur UEFN

Ces fichiers se copient dans `Saved/` du projet et se lancent avec l'outil Python de l'éditeur
(`ns = {}; exec(open(chemin).read(), ns); await ns["poser"](call_tool, 0, 500)`).

- `imp.py` : importe des FBX dans `/Modeles`, relie chaque matière au matériau `M_<nom>` du projet.
- `ambiance_pose.py` : pose les appareils d'ambiance listés par `tools/ambiance.py` (dossier `Ambiance`).
- `remplir_pose.py` : pose le décor en plus listé par `tools/remplir.py` (dossier `Carte/Remplissage`).
- `jouer.py` : fait marcher et tourner le joueur de la session de test (`aller`, `tourner`, `face`), pour jouer sans les mains.
