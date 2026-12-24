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
- `tools/verse_data.py` : envoie les niveaux 1 à 9 dans le jeu (`technologies.verse`)
- `tools/check.py` : vérifie que chaque craft est réalisable à son niveau (`python tools/check.py`)
- `uefn/` : le projet UEFN (à ouvrir avec `ZombieFortnite.uefnproject`)
