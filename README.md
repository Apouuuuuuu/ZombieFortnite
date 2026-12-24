# ZombieFortnite

Jeu de survie zombie pour Fortnite (UEFN), seul ou jusqu'à 4 joueurs.
Le jour on fouille et on construit sa base, la nuit on la défend.

- `main` : versions stables
- `develop` : travail en cours

## Contenu

- `docs/cahier-des-charges.md` : fonctionnement du jeu
- `tools/data.py` et `tools/descriptions.py` : tous les objets, leurs crafts et leurs descriptions
- `site/` : le site « Objets et crafts », généré par `python tools/site_data.py`
- `tools/equilibre.py` : répartit les technologies, 5 par niveau (demande `ortools`)
- `tools/verse_data.py` : envoie les niveaux 1 à 17 dans le jeu (`technologies.verse`) et liste ce qui marche déjà
- `tools/modeles.py` : fabrique nos modèles 3D (murs, stations, objets), à importer dans UEFN (demande `bpy`)
- `tools/carte_data.py` : les endroits de la carte où un objet peut apparaître (`carte.verse`)
- `tools/monde.py`, `tools/monde_mesh.py` : génèrent la grande carte (960 x 860 m, 9 régions)
- `tools/check.py` : vérifie que chaque craft est réalisable à son niveau (`python tools/check.py`)
- `uefn/` : le projet UEFN (à ouvrir avec `ZombieFortnite.uefnproject`)
- `uefn/carte.tgz` : les 28 000 objets posés sur la carte. Après un clone, à extraire dans `uefn/Content` avant d'ouvrir le projet : `tar xzf uefn/carte.tgz -C uefn/Content`

## Le code du jeu (`uefn/Content`)

- `jeu.verse` : jour et nuit, zombies, objets à ramasser, fabrication, bouclier, affichage
- `base.verse` : construction sur grille, aperçu, pièges, portes, réparation, sauvegarde de la base
- `armes.verse` : armes portées, armes de jet, effets (saignement, feu, poison)
- `menu.verse` : les quatre pages du menu et le broyeur
- `zombie.verse` : comportement d'un zombie
- `modeles.verse`, `carte.verse`, `technologies.verse` : données
- `sauvegarde.verse` : ce qui est gardé pour chaque joueur

Commandes : s'accroupir deux fois ouvre le menu. Pendant la construction, tirer pose, s'accroupir tourne, viser arrête.
En dehors, viser lance l'arme de jet choisie (sauf avec un arc ou une arbalète en main).
