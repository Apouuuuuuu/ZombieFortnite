# ZombieFortnite

Jeu de survie zombie pour Fortnite (UEFN), seul ou en équipe jusqu'à 4. Nom provisoire : « La horde apprend ».

Ce fichier explique le jeu, comment il est construit, ce qui a été testé et ce qu'il faut contrôler. Il est écrit pour quelqu'un qui reprend le projet sans rien connaître.

- `main` : versions stables
- `develop` : travail en cours. **On travaille ici.**

## 1. Le principe

On se réveille dans une banlieue envahie. **Le jour, on fouille, on fabrique et on explore. La nuit, les zombies attaquent la base.** On monte de niveau, on débloque des technologies, on construit des machines, et on avance de zone en zone jusqu'au dernier boss.

L'aventure principale vise environ 70 heures. La progression est sauvegardée : on reprend toujours où on s'était arrêté.

### Ce qui inspire le jeu

| Jeu | Ce qu'on lui prend |
|---|---|
| **Palworld** | L'arbre de technologies par niveau, l'ordre des déblocages, les recettes, les technologies spéciales, le marchand qui passe à la base |
| **7 Days to Die** | Le cycle jour et nuit, les grands sièges à date fixe, la base qu'on renforce |
| **Project Zomboid, DayZ** | Les zombies qui traînent, le bruit qui les attire, les zones trop dangereuses |
| **Rust** | La base pièce par pièce, du bois au blindé |

La différence avec Palworld : il n'y a pas de créatures. Les machines travaillent toutes seules, d'abord sans courant, puis avec des générateurs et du pétrole raffiné.

### Ce que Théo veut (à respecter)

- Pas un jeu où il faut se parler, pas un jeu lent, pas de mécanique de capture. Il doit être aussi bon seul qu'à 4.
- Des objets très variés, et autant d'armes qu'on veut.
- **5 technologies par niveau, du niveau 1 au niveau 80, ni plus ni moins.** Aucune ne coûte 0 point.
- Les plans ne font pas partie des niveaux : on les trouve sur la carte.
- Les âges restent cohérents : rien d'électrique avant l'âge de l'électricité.
- Une technologie spéciale tous les 5 niveaux, qui donne quelque chose de marquant.
- Des boucliers de plusieurs niveaux, qui se régénèrent après 10 secondes sans être touché.
- La carte est ouverte partout. Ce sont les zombies qui rendent une zone trop dure.
- Les zombies apparaissent près du joueur et disparaissent quand il s'éloigne.
- L'agressivité dépend de la zone et du zombie.
- La carte doit être grande et bien remplie, jamais vide ni plate.

## 2. Comment ça se joue

### Commandes

- **I** : ouvrir et fermer le menu (la touche d'inventaire de l'île, « Personnalisée 14 » dans les options de Fortnite). **S'accroupir deux fois** l'ouvre aussi (manette). **Échap** ferme. Tab reste l'inventaire de Fortnite : une île n'a pas le droit de prendre cette touche.
- **Viser** : lancer l'arme de jet choisie, sauf avec un arc, une arbalète ou une arme à feu en main.
- **Construire** : **B** (« Personnalisée 16 » dans les options de Fortnite) ouvre une barre de pièces en bas de l'écran. Molette ou « objet suivant » : changer de pièce ; au bout de la barre, la molette passe à la matière suivante ; tirer (maintenu) : poser ; s'accroupir : tourner ; viser : arrêter.
- **Utiliser** ce qu'on a en main (repas, soin, appareil) : la touche « utiliser » de l'île.

Menu : Inventaire, Technos, Fabriquer, Construire, Carte. D'autres pages s'ouvrent depuis un objet de la base ou un étal : Broyeur, Garage, Voyage, Marchand.

### Ce que le joueur voit et entend

- **Objectifs :** 70 objectifs à la suite, du premier bout de bois au dernier boss (`missions.verse`). Un seul à la fois, en haut à gauche, avec sa récompense ; la boussole dit « Objectif : 40 m, à gauche ».
- **Butin :** plus rien ne traîne par terre. Tout vient de trois endroits : **casser** le décor à la pioche comme dans Fortnite (arbres : bois et fibre ; rochers : pierre et charbon ; métal et voitures : ferraille, puis cuir, tissu, ressorts...), **fouiller** les 339 coffres, caisses, glacières, caisses à outils et valises (`BoucleCoffres`, `Fouiller` dans `monde.verse`), et **tuer** des zombies (leur butin va droit dans le sac).
- **Gains :** chaque gain s'affiche à droite (« +5 Bois », « +15 XP »).
- **Bloc du niveau**, en haut à gauche : niveau, barre d'expérience, points de technologie (pastille bleu-vert, surlignée quand quelque chose peut être débloqué) et points spéciaux (violet), à la façon de Palworld. L'objectif est dans un second bloc dessous.
- **Écran des technologies**, lui aussi à la façon de Palworld : quatre niveaux par écran, le numéro du niveau à gauche, une carte par technologie avec son prix en points dans le coin, la technologie spéciale dans une colonne violette à droite, les points restants en bas à gauche (`PageTechnologies` et `Carte` dans `menu.verse`). Le bouton d'une carte dit « Payer » : le texte des boutons de Fortnite est gros et un mot plus long est coupé.
- **Inventaire** (`PageSac` dans `menu.verse`), à la façon de Palworld : à gauche la barre Fortnite, au milieu le sac sur une seule page de 9 × 7 cases cliquables, à droite la fiche de l'objet choisi avec ses boutons (mettre dans la barre, ranger, utiliser, améliorer +1, forger). Il n'y a plus de page Équiper. Une arme arrive dans la barre comme l'objet Fortnite qui lui est prêté ; le reste devient un objet à nous (`ObjetDeBarre` dans `armes.verse`).
- **Fabriquer** : des cartes, quatre par rangée et huit par page. L'image de l'objet, son nom, son état (« Prêt », « Il manque des matériaux », « Il faut : Établi »), ce qu'il coûte en petites images (ce qu'on a sur ce qu'il faut, vert ou rouge), et les boutons Créer, Max et Auto. Ce qu'on peut fabriquer tout de suite vient en premier, avec un contour vert (`PageFabrication`, `CarteRecette`, `Faisable` dans `menu.verse`). Les boucliers et les tenues montrent le picto du bouclier et celui de la vie (`Picto` dans `jeu.verse`) : ils n'ont rien à montrer, le bouclier est la barre bleue de Fortnite et une tenue donne de la vie. Les outils, sacs, équipements et véhicules que Fortnite n'a pas ont une image à nous : les planches 6 à 10 (72 images, texte dans `tools/icones/prompt-equipement.txt`) sont toutes découpées et importées. Un objet sans image montre une lettre.
- **Construire** : des cartes, cinq par rangée et dix par page (`PageConstruction`, `CartePiece`, `CarteDemonter`). L'image est une photo de l'objet Fortnite posé (`tools/editeur/photos.py`, puis `tools/icones/photos.py` qui écrit `icones_pieces.verse`).
- **Carte** : la carte vue du ciel (`PageCarte`), dessinée d'après le relevé du niveau (`tools/carte_image.py`), avec les régions et leur niveau conseillé (vert, orange ou rouge selon le joueur), la base, les repaires vidés et les joueurs qui bougent. À redessiner et réimporter après un gros changement du décor. La carte de Fortnite (minicarte et touche carte) marche aussi.
- **Marchand et garage** : en cartes aussi (`PageMarchand`, `PageGarage`, avec `CarteAvecPrix` et `Entete`) : l'image, le prix en pièces ou l'essence par sortie, un bouton. **Broyeur** : en cartes (`PageBroyeur`, `CarteRendu`). **Téléporteur** : en lignes (`Ligne`).
- **À plusieurs**, Fortnite affiche la liste de l'équipe en haut à gauche, là où est notre bloc du niveau : toute la colonne de gauche descend de 70 par équipier (`PoserEcran`, `TailleEquipe`, `BoucleEquipe` dans `jeu.verse`). La taille vient de l'équipe Fortnite, pas de `GetPlayers` : un joueur de test de l'île n'est pas un `player`.
- **La pioche** : on mine et on frappe avec la pioche de Fortnite (celle du casier du joueur). Aucune pioche à fabriquer : elle devient plus forte toute seule aux niveaux 5, 12 et 40 (10, 20 puis 35 bois ou pierres d'un coup, et +20, +45, +90 dégâts). `ForcePioche`, `QuantiteRamassee` et `BonusDePioche` dans `jeu.verse`. Les six anciennes technologies de pioche sont devenues des objets Fortnite à lancer : gland, noix de coco, bombe buisson, bombe boogie, explosif à distance, grenade blizzard.
- **Le coffre de la base** (`PageCoffre` dans `menu.verse`) : à gauche le coffre, à droite le sac, un clic fait passer un objet de l'un à l'autre, et un bouton dépose tous les matériaux. Tous les coffres d'une base partagent leur contenu (champ `Coffre` de la sauvegarde). Un coffre en bois garde 500 de chaque matériau, un coffre en métal 1 200. Dans sa base, on fabrique et on construit avec le sac et le coffre ensemble (`SacAuComplet`, `Partager`). Les machines remplissent le coffre, ou le sac s'il n'y a pas de coffre.
- **Ouvrir un coffre de la carte** : 24 boutons Fortnite invisibles (`Fouilles`, dossier du même nom) se posent sur les coffres à moins de 11 m d'un joueur (`BoucleFouilles` dans `monde.verse`). On reste appuyé, le cercle se remplit : 1 s pour une caisse, 1,5 s pour un coffre, 3 s pour un coffre fermé.
- **L'aperçu de construction** : le modèle Fortnite de la pièce, bleu si on peut poser, rouge sinon (`Apercus`, un objet sans collision par pièce, placé par `apercus()` dans `tools/editeur/poser_formes.py`). Si deux joueurs posent la même pièce en même temps, le second voit une boîte.
- **La zone de construction** : un trait lumineux au sol en fait le tour, il devient une barrière pendant qu'on construit, et un carré vert la montre sur la carte (`PoserZone` dans `base.verse`).
- **Les constructions** : murs, portes, fenêtres, passages, sols, escaliers et toits pointus sont les vraies pièces de construction de Fortnite (`PBWA_W1`, `S1`, `M1`, `M2`, `M3` : bois, brique, métal, puis métal niveau 2 pour l'acier et niveau 3 pour le blindé). Fortnite ne les propose pas dans ses fiches d'objets : elles ne peuvent venir que de la réserve rangée sous la carte (946 morceaux). La construction native, elle, ne prévient pas le jeu de ce qui est posé : impossible de sauvegarder une base ni de la montrer aux zombies.
- **Construire (B)** ouvre le menu Construire, rangé par rayon (Bois, Pierre, Métal, Acier, Blindé, Stations, Machines, Rangement, Défense, Courant, Confort). La barre du bas n'arrive qu'une fois un mur choisi. B arrête la pose. La base se répare de 10 % par minute toute seule.
- **Rechercher une technologie** (`PageRecherche`) : Fortnite n'offre pas de zone de texte aux îles, on clique donc les lettres.
- **Les images de l'interface** viennent de ChatGPT, dans un style commun écrit dans `Images/STYLE.md` : aplats propres et couleurs vives, comme Fortnite. Les planches sont dans `Images/interface` ; `tools/icones/interface_images.py` les découpe en 50 textures `T_h_*` (`tools/icones/sorties_interface`), importées dans `Content/Icones`. Pour changer un bouton ou une case partout, refaire la planche, relancer le script et réimporter. Dans `menu.verse`, `Bouton` fait tous les boutons.
- **Fortnite d'abord** : bois, pierre, métal, os, fibre, charbon, cuivre, batterie, corde, planche, poudre, essence, engrenage et pièces montrent l'icône de Fortnite (`IMAGES` dans `tools/noms_fortnite.py`). La ferraille s'appelle maintenant Métal.
- **Le nom au survol** : `MontrerNom` et `PetiteImage` dans `menu.verse`.
- **Une seule construction à la fois par joueur** (`NumeroChantier`), et `BoucleApercus` range chaque seconde les aperçus oubliés.
- **Un objet qu'on enlève est enterré sous la base** (`Dessous` dans `objets.verse`), jamais au loin : hors de portée, Fortnite n'envoie plus sa nouvelle place au joueur et il reste affiché.
- **Page du coffre** : clic, touche F (Y à la manette) et glisser-déposer (`Ecouter`, `QuandLache` dans `menu.verse`). Fortnite n'envoie pas le clic droit aux menus d'une île.
- **Noms et images : la règle de Théo, « si ça existe dans Fortnite, on le prend de Fortnite ».** Chaque arme portée est un objet Fortnite prêté : elle porte un nom qui dit ce qu'on voit en main (le « Couteau en silex » était une épée : c'est l'« Épée en silex ») et montre l'image de Fortnite. Les armes à lancer, repas et soins qui n'existaient pas dans Fortnite ont été remplacés par un objet qui existe (la Fronde par des Briques à lancer, le Ragoût par un Poulet rôti...) : même recette, même effet, autre nom et image de Fortnite. Tout est dans `tools/noms_fortnite.py` : `NOMS` (nom d'origine -> nom affiché) et `IMAGES` (l'objet Fortnite dont on prend l'image). **Les identifiants ne changent pas** (`couteau_en_silex`, `fronde`) : le code, les recettes de `data.py` et les sauvegardes gardent les noms d'origine, `verse_data.py` et `site_data.py` posent le nom affiché à la fin. En jeu, `ImageDe` (`jeu.verse`) rend notre image si l'objet en a une (`IconeDe` : les 72 matériaux et 8 pictos, faits par Théo), sinon celle de l'objet Fortnite (`ObjetFortnite`), sinon la case montre une lettre. `tools/icones/fortnite.json` liste ce qui prend l'image de Fortnite.
- **Annonces :** un texte à nous en haut de l'écran (`Dire` dans `jeu.verse`). L'appareil de messages de Fortnite gardait une phrase jusqu'à deux minutes : il n'est plus utilisé.
- **Sons :** huit lecteurs audio (objectif, niveau, déblocage, butin rare, pièces, nuit, matin, alerte), reliés à `JeuZombie`.
- **Base sûre le jour :** tant qu'il fait jour, un zombie qui n'a pas été frappé ne s'en prend pas à un joueur qui est dans la base. C'est là qu'on lit le menu sans se faire mordre.
- **Ambiance :** 130 appareils dans le dossier `Ambiance` (`tools/ambiance.py`) : poules, sangliers, loups, grenouilles, lucioles la nuit, feux, braises, brume, mouches, feuilles, cendres, neige, yeux dans le noir.

### Le jour et la nuit

- Une journée : 14 minutes de jour et 6 de nuit (`DureeJour` = 840 et `DureeNuit` = 360 sur l'appareil `JeuZombie`). Pour essayer une nuit sans attendre, mettre 300 et 120 le temps du test.
- **Siège** la 3e nuit, puis toutes les 5 nuits (3, 8, 13, 18...). Repoussé : coffre et expérience. Perdu (tous les joueurs sont morts dans la nuit) : un tiers des matériaux disparaît, sauf avec un coffre blindé.
- **Nuit rouge** : 18 % de chances à partir du jour 4, hors siège. Plus de zombies, butin doublé.
- **Migration** : certains jours, 9 zombies traversent la zone.

### La carte

960 m sur 860 m, soit environ un sixième de la carte Battle Royale. La base est au centre, en (0, 0).

- **Le décor** : environ 39 000 objets, tous de Fortnite (plus aucun modèle à nous, sauf le terrain). Les quartiers et le remplissage, puis 696 petites scènes de 53 sortes (accident, piscine, camp, marché, chantier, cimetière, poste militaire...) et 4 400 objets semés, sans rien poser sur les routes, dans les bâtiments ni devant les coffres.
- **Refaire les scènes** : `releve()` de `tools/editeur/poser_scenes.py` dans l'éditeur (écrit `boites.json`), `tools/scenes.py boites.json /tmp/monde` (les listes sont dans `scenes_liste.py`), puis `vider()` et `poser()` par morceaux.
- **`tools/remplacer.py`** a remplacé nos derniers modèles (maïs, conteneurs, grues, hangars, bunkers, barge du port).
- **Le chargement dynamique est activé** (Paramètres du monde) : Fortnite ne charge que les 200 m autour du joueur, par cases de 64 m. Sans lui, le lancement chargeait les 30 000 objets d'un coup et Fortnite se fermait au bout de 45 s (« Application Hang Detected »). Le terrain, la réserve de murs et les coffres restent toujours chargés (« Is Spatially Loaded » décoché).

| Zone | Niveau des zombies | Humeur | Boss | Invention nécessaire |
|---|---|---|---|---|
| Banlieue | 0 | 0,6 plutôt calmes | Le Livreur | Baliste géante |
| Campagne | 6 | 0,7 plutôt calmes | | |
| Grande forêt | 10 | 0,85 nerveux | | |
| Centre-ville | 16 | 1,0 nerveux | La Chorale | Grappin |
| Marais | 24 | 1,1 nerveux | Le Noyé | Hydroglisseur |
| Port industriel | 34 | 1,2 agressifs | Le Ferrailleur | Aimant géant |
| Montagne gelée | 46 | 1,3 agressifs | L'Avalanche | Foreuse chauffante |
| Zone militaire | 58 | 1,5 enragés | Le Général | Canon à impulsion |
| Zone contaminée | 70 | 1,8 enragés | Le Premier | Purificateur d'air |

- Il fait froid à la montagne et l'air est toxique en zone contaminée : sans protection, on perd de la vie.
- **Un boss se soigne plus vite qu'on ne le blesse** tant que son invention n'est pas construite dans la base ou dans le sac d'un joueur. Le plan de l'invention est caché dans sa zone.
- Sur la carte : 63 coffres (un sur trois demande des crochets) **qui se remplissent tous chaque matin** ; le premier coffre qu'un joueur ouvre dans la journée donne deux tirages de plus et le double d'expérience. Un coffre plein porte une colonne dorée, posée à côté de lui et non en enfant : pour utiliser un objet, Fortnite demande de viser le milieu de tout ce qu'il contient, et une colonne en enfant mettait ce milieu en l'air. Aussi 16 plans, 32 repaires, 25 disques durs, 12 rescapés.

### Les zombies

23 sortes, avec des skins Fortnite. Leur liste est `Especes` dans `monde.verse`.

- **Force :** vie et dégâts montent avec le niveau de la zone et le numéro du jour. Un joueur qui a plus de 5 niveaux de retard sur la zone prend 6 % de dégâts en plus par niveau d'écart, et les zombies ont 5 % de vie en plus par niveau.
- **Agressivité = caractère du zombie × humeur de la zone** (plus 0,4 la nuit). Elle change la distance de vue, la vitesse, le temps entre deux coups (de 1,7 s à 0,6 s), et l'appel des voisins. Sous 0,7, le zombie hésite.
- **Blessé, tout zombie se retourne** pendant 20 secondes.
- **Épouvantail et alligator** restent immobiles et attaquent à moins de 9 m.
- **Porteur :** 3 % des zombies de jour. Il brille en bleu, s'enfuit et donne 1 point de technologie.
- **Nombre :** 6 le jour autour de chaque joueur (plus en zone dangereuse), davantage la nuit, **32 au maximum en tout**. Ils apparaissent entre 25 et 62 m, plutôt dans le dos. Le jour, ils disparaissent à 85 m ; la nuit, à 140 m ; jamais pendant un siège.
- **La horde apprend :** après un siège, elle retient la défense qui a le plus tué (pièges, tourelles, feu, explosions ou armes) et s'en protège aux sièges suivants. Deux souvenirs à la fois.

### Progression

- **Expérience :** 30 + 14 × niveau + 1,25 × niveau² pour passer au suivant (45 au niveau 1, 8 937 au niveau 79), 255 950 en tout jusqu'au niveau 80 : les dix premiers niveaux en une demi-heure, le dernier après 60 à 70 heures.
- **Points de technologie :** 6 au départ, puis 6 à 25 par niveau. Les Porteurs et les disques durs en donnent en plus.
- **Points spéciaux :** 1 par repaire vidé, 5 par premier boss, puis 1. Ils paient les 16 technologies spéciales (76 points en tout).
- **8 âges :** pierre (1), fer (10), poudre (23), électricité (28), acier (35), pétrole (47), militaire (60), futur (70).
- **21 plans** se trouvent ou se gagnent. Ils n'ont pas de niveau.

### La forge : améliorer ses armes

- **Améliorations :** dans la base avec un établi, menu Inventaire, choisir une arme puis « +1 ». De +1 à +5, chaque rang ajoute 10 % de dégâts. Le prix : une part de la recette de l'arme (la moitié par rang) et des pièces.
- **Qualité :** à la fabrication et à chaque passage à la forge, l'arme a une chance de sortir Rare (+15 %), Épique (+30 %) ou Légendaire (+50 %). Elle garde la meilleure qualité obtenue. À +5, le bouton devient « Forge » : on repaie pour retenter. Les chances : 23 % en tout avec un établi, 35 % avec l'établi renforcé, 46 % avec l'atelier d'armes.
- Le nom de l'arme le montre : « Batte +3 (Épique) ». Les armes de jet se forgent aussi.
- Les éléments (feu, acide, électricité, froid) existaient déjà : ce sont les effets du laboratoire, dans l'inventaire.
- Code : `Ameliorer`, `Forger`, `CoutAmelioration` dans `jeu.verse`, `ForceDe` dans `sauvegarde.verse`, appliqué dans `QuandTouche` et `Vol` (`armes.verse`).

### En équipe

- **Réanimation :** un joueur vaincu tombe à terre tant qu'un allié est debout, et peut être relevé ou porté (réglage de l'île « État K.-O. » sur Classique).
- **Coffres :** les alliés à moins de 40 m de celui qui ouvre touchent leur part (2 tirages et 15 d'expérience).
- **Zombies :** les alliés à moins de 40 m du tueur gagnent la moitié de l'expérience.

### La base

- Grille Fortnite : cases de 5,12 m, étages de 3,84 m, 350 pièces au maximum. Murs, portes et escaliers **dès le niveau 1** (technologie « Construction en bois »), puis pierre, métal, acier et blindé.
- **Façon Fortnite** (`constructeur` dans `base.verse`) : on vise, l'aperçu bleu se colle à la bonne case (rouge avec la raison quand c'est impossible), on clique, c'est posé. L'aperçu se traverse, comme dans Fortnite.
- **Tout est fait d'objets Fortnite** (`tools/formes.py`) : 181 formes. Les murs, sols et escaliers viennent d'une réserve de 782 pièces rangée sous la carte (dossier `Reserve`) ; le reste est créé à la volée. Fortnite refuse plus de 200 objets créés pendant une partie : on s'arrête à 190.
- Les machines produisent toutes seules, chaque minute, directement dans le coffre de la base (ou dans le sac s'il n'y a pas de coffre). Une ligne à droite de l'écran dit ce que la base vient de rapporter.
- Fabriquer en nombre : le bouton « Max » fait tout ce que les matériaux permettent, « Auto » demande à la station de refaire l'objet chaque minute (quatre recettes à la fois).
- **Courant :** les générateurs produisent, les machines et tourelles consomment. S'il en manque, tout ce qui est électrique s'arrête.
- **Rescapés :** ils viennent s'il y a un lit, et donnent un bonus selon leur métier (fermier, médecin, forgeron, garde...).
- **Marchands :** un par jour à partir du jour 2. Gaspard (métal), Mona (bois, tissu, nourriture), Viktor (électronique, chimie). Ils viennent à pied, installent un étal, repartent avant la nuit. On paie en pièces, laissées par les zombies et les coffres. On peut aussi leur vendre.

En équipe, tout le monde joue dans la base du premier joueur arrivé (l'hôte). Chacun garde son niveau, ses armes et son butin.

## 3. Comment c'est construit

### Les dossiers

- `docs/cahier-des-charges.md` : la vision complète. **Elle va plus loin que le jeu actuel**, voir la partie 5.
- `site/` : le site « Objets et crafts », où Théo relit tous les objets. Généré par `python tools/site_data.py`.
- `tools/` : les données et les générateurs, en Python.
- `uefn/` : le projet UEFN (`ZombieFortnite.uefnproject`).
- `uefn/carte.tgz` : les 28 000 objets posés sur la carte. **Après un clone, à extraire avant d'ouvrir le projet :** `tar xzf uefn/carte.tgz -C uefn/Content`. Il faut aussi Git LFS.

### Le code du jeu (`uefn/Content`)

| Fichier | Rôle |
|---|---|
| `jeu.verse` | Appareil principal `jeu_zombie_device` : démarrage, jour et nuit, apparition des zombies, ramassage, fabrication, bouclier, affichage |
| `monde.verse` | Zones, sortes de zombies, boss, sièges, coffres, plans, rescapés, véhicules, marchands |
| `horde.verse` | La horde qui apprend, nuits rouges, migrations, Porteur, repaires, disques durs |
| `zombie.verse` | Le comportement d'un zombie (et des marchands, avec `Etape`) |
| `combat.verse` | Effets, explosions, tourelles, courant, froid et air toxique, repas |
| `armes.verse` | Armes Fortnite portées, armes de jet, dégâts en plus |
| `base.verse` | Construction, pièges, portes, sauvegarde de la base |
| `menu.verse` | Toutes les pages du menu |
| `missions.verse` | Les 70 objectifs, leur avancement et la boussole |
| `objets.verse` | Les objets Fortnite posés pendant la partie : `magasin` (réserve de murs, objets créés, poignées « appuie pour... ») |
| `formes.verse` | Généré : quel objet Fortnite pour quelle pièce, sa taille et son décalage |
| `sauvegarde.verse` | Ce qui est gardé pour chaque joueur, niveaux et points |
| `editeur.verse` | Le seul fichier qui utilise les anciens axes X, Y, Z |
| `technologies.verse`, `donnees.verse`, `carte.verse` | **Générés, ne pas modifier à la main** |
| `modeles.verse` | Relie chaque objet à son modèle 3D |

### Les données

| Pour changer | Modifier | Puis lancer |
|---|---|---|
| Un objet, une recette, un niveau | `tools/data.py`, `tools/descriptions.py` | `check.py`, `verse_data.py`, `site_data.py` |
| Dégâts, tourelles, pièges, machines, véhicules, marchands | `tools/jeu_data.py` | `verse_data.py`, `site_data.py` |
| Points d'apparition, repaires, disques, coffres | `tools/carte_data.py` | `carte_data.py /tmp/monde` (après `monde.py /tmp/monde`) |
| La carte elle-même | `tools/monde.py`, `tools/monde_mesh.py` | puis tout réimporter dans UEFN |
| Un modèle 3D | `tools/modeles.py`, `tools/modeles_plus.py` | `modeles.py <dossier> <nom>` (demande `bpy`) |

`tools/equilibre.py` répartit les technologies, 5 par niveau (demande `ortools`).

### Les appareils dans l'éditeur

Dossier `Appareils`, rangés sous la carte. Tous sont reliés à `JeuZombie` :

- `Generateurs` : 23 générateurs de PNJ, **dans le même ordre que `Especes`** (0 à 10 normaux, 11 à 17 boss, 18 à 22 ajoutés après).
- `Marchands` : 3 générateurs, dans l'ordre de `LesMarchands`.
- `Survivants` : 12 personnages, dans l'ordre de `Rescapes`.
- 19 appareils de véhicules, et `Rapide` pour les accélérations.

- 8 lecteurs audio `Son*` et le dossier `Ambiance` (voir plus haut). La mémoire de la carte est recalculée à chaque envoi : 253 Mo sur 300 avec l'ambiance.

Les personnages sont dans `Personnages/NPC_*`. Pour changer la définition d'un générateur, passer par le composant `NPCCharacterDefinitionComponent` : l'option classique refuse la valeur.

### Pièges connus

- **`ToutDebloque`** (case à cocher sur l'appareil du jeu, cochée le 26 décembre) : chaque joueur arrive au niveau 80, avec toutes les technologies et des coffres pleins de tout (`ToutDonner` dans `jeu.verse`). **À décocher avant de publier.**
- **`ArmesDeTest`** (case à cocher sur l'appareil du jeu, cochée le 25 décembre pour les essais de Théo) : chaque joueur qui arrive reçoit 20 armes dans son sac avec 300 munitions chacune, dont 4 dans la barre (`KitDeTest` dans `jeu.verse`). **À décocher avant de publier.**

- **Axes :** Left = −Y de l'éditeur, Forward = X, Up = Z.
- **`GetGlobalViewTransform()` d'un joueur donne sa caméra**, 2,5 m derrière lui. Pour une distance courte (coup de zombie, ramassage), prendre `PositionCorps(Perso)`. Avant cette correction, un zombie placé devant le joueur ne le touchait jamais.
- **Un calcul trop long arrête le jeu** (`ErrRuntime_InfiniteLoop`). Découper avec `Sleep(0.0)`.
- Dans un `if`, une condition qui échoue annule les écritures faites juste avant. `EcrireSauvegarde` doit être seul dans son `if`.
- Un nouveau fichier `.verse` copié à la main peut ne pas être vu : le créer depuis l'éditeur.
- Après un changement de terrain, il faut arrêter et relancer la session, sinon les zombies n'ont pas de chemins.
- Une entité dont la racine est vide n'affiche pas ses enfants.
- Une fois le jeu publié, on ne peut plus retirer un champ de `sauvegarde_joueur`, seulement en ajouter.
- Certains skins sont refusés par Epic dans ce projet. Il faut vérifier que la valeur a bien été prise.
- L'option « Persistance : session d'édition » est sur `ImportForkChain`, pour essayer de garder la sauvegarde entre deux sessions. **Pas confirmé.** Avant, elle repartait de zéro à chaque nouvelle session.

## 4. Ce qui est vérifié, et ce qu'il faut contrôler

État au 25 décembre 2026. Tout compile sans erreur.

### Vu en jeu

**Nuit du 25 au 26 décembre, version actuelle (décor et modèles de Fortnite) :**

- **Démarrage** : la carte charge au fur et à mesure (chargement dynamique). Le jeu ne se bloque plus au lancement ; il attend encore environ 7 à 9 secondes sur le verrou de Fortnite. Mémoire : 239 millions d'octets sur 315.
- **Trois heures de suite sans arrêt** : dix jours de jeu, zombies toujours actifs, aucune erreur Verse.
- **Les 167 pièces de la base** sortent toutes avec leur objet Fortnite, et **les 113 armes** arrivent toutes dans la barre (`tools/essais/essai_en_cours.verse`, fonction `Audit`).
- **Menus, avec de vrais clics** : les cinq onglets, « Payer » (technologie débloquée), « Ranger », les cases du sac, Échap et I pour fermer. Les autres boutons (Créer, Max, Auto, +1, Broyer, Sortir) n'ont pas été cliqués.
- **Carte** : régions, couleurs selon le niveau, position du joueur, base, légende.
- **Établi** : l'aperçu se traverse, le clic le pose, viser quitte.
- **Récolte et fouille** : un arbre tombe et donne son bois, l'objectif avance ; la caisse à outils propose « Fouiller ». Mort, puis retour au départ avec ses armes.
- **Visite des régions** à hauteur de joueur (`tools/essais/essai_visite.verse`, `tools/editeur/visite.py`) : banlieue, centre, marais, port et campagne photographiés, remplis comme prévu. Les photos de la montagne sont ratées (le joueur était posé sous le relief, corrigé depuis) et celles des trois dernières régions n'ont pas été prises.
- **Zombies** : sur 114 relevés, 110 en mouvement.

**Avant, sur d'anciennes versions (à revoir si le doute existe) :**

- Un repaire (trois vagues, récompense), le premier boss, un siège perdu : vus avec un essai qui tue les zombies à la place du joueur.
- Gaspard et Mona viennent, l'étal s'installe, l'achat et la vente fonctionnent.
- 310 recettes fabriquées sur 317 par le test automatique ; les 7 autres sont des cas connus (objets donnés directement dans la barre Fortnite, arbalète consommée deux fois).
- 18 armes tirées par un robot ont toutes blessé un zombie. Les dégâts n'ont pas été comparés aux chiffres prévus.
- Forge : une batte de +1 à +5, prix payés, qualité Rare tirée.
- Les 6 boss après le Livreur apparaissent, meurent et donnent leur récompense (achevés par l'essai). Les 19 véhicules sortent du garage ; aucun n'a été conduit.
- À deux, avec un joueur de test : l'écran descend sous la liste d'équipe, la mise à terre marche.
- 73 images par seconde en moyenne sur le PC de Théo, avant l'ajout du nouveau décor : à remesurer.

### Écrit, mais jamais vu en jeu

1. **Les niveaux 18 à 80 joués pour de vrai** : les autres armes, les dégâts, les munitions qui se rechargent, chaque machine qui fait ce que dit sa description.
2. **Les tourelles qui pivotent** vers leur cible (ajouté le 26 décembre) et **les machines tournées vers le joueur** à la pose.
3. **Un boss combattu à la main** après le Livreur, avec et sans son invention. **Un siège gagné.**
4. **Conduire les véhicules** ; la planche de surf et le caddie sont à regarder de près.
5. **Le courant** quand il en manque.
6. L'agressivité par zone, l'épouvantail et l'alligator immobiles, le Porteur qui fuit.
7. Disques durs, nuits rouges, migrations ; rescapés et gardes.
8. Téléporteur, canon à joueurs, réacteur dorsal, bottes à ressort, parachute, cape optique.
9. Froid, air toxique, repas en main, antidote, broyeur.
10. **Le jeu à 2, 3 et 4 joueurs**, jamais essayé avec de vrais joueurs.
11. **La fluidité sur console et mobile.**
12. L'équilibre : 60 à 70 heures d'après le calcul, **à confirmer en jouant**.

### Défauts déjà repérés

- Pas d'images de loin (HLOD) : au-delà d'environ 200 m, on voit le relief sans le décor.
- Se téléporter loin affiche « Déplacement » quelques secondes, le temps de charger la région.
- 14 morceaux de sol dépassent 30 000 points : UEFN affiche un avertissement. À alléger avant de publier.
- Deux sortes de pièces ont le même rôle dans le code selon leur âge : `ToutesPieces` (niveaux 1 à 17, écrites à la main dans `base.verse`) et `PiecesNouvelles` (générées).
- Un marchand peut se coincer en route. Au bout de 40 secondes, il est placé à son étal.
- Les gestes de coup des zombies sont à nous : Fortnite refuse qu'un projet utilise ses propres animations (« the project's asset reference rules refuse it », essayé sur 916 dossiers). `tools/editeur/anim.py` fabrique trois gestes (griffe droite, griffe gauche, deux bras) os par os sur le squelette des personnages, dans `Content/Animations`, et les range dans `AnimsCoup` sur l'appareil du jeu. `zombie.verse` en joue un au hasard à chaque coup (`Geste`).
- L'effet de neige de Fortnite tombe sur toute la carte : il a été retiré. Le brouillard vert de la zone contaminée n'a pas pris la couleur (brume blanche).
- Les couleurs de deux eaux se touchent entre le marais et le lac, et des rectangles clairs se voient dans les collines depuis la zone militaire.
- La planche de surf et le caddie sont des véhicules Fortnite : leur comportement est à regarder.

### Lancer le test automatique

1. Copier `tools/essai_exemple.verse` dans le projet sous le nom `essai.verse`.
2. Dans `jeu.verse`, juste avant l'appel à `BoucleJourNuit()` à la fin de `OnBegin`, ajouter `spawn { essai{Jeu := Self}.Faire() }`.
3. Compiler, lancer la session, lire les lignes `ESSAI4` du journal : `RATE` montre une recette qui n'a rien ajouté au sac (normal pour les repas, bandages et potions Fortnite, donnés directement, et pour la balle grossière, chargée dans l'arme), `vides` les armes qui n'arrivent pas en main.
4. **Le test remplace la sauvegarde du joueur, puis la remet à la fin.** S'il est coupé au milieu, elle est perdue.
5. Retirer les deux ajouts ensuite.

Les autres essais de `tools/` se lancent de la même façon (copier le fichier sous le nom `essai.verse`) : `essai_armes.verse` (armes en main, avec le robot `tools/editeur/tir.py` qui tire à la place du joueur), `essai_vehicules_boss.verse` (les 19 véhicules et les 6 boss après le Livreur), `essai_garage.verse` (temps de sortie des véhicules), `essai_fin_de_lot.verse` (arme consommée par une recette, pioches, pages Broyeur, Défis, Garage). Ceux qui touchent à la sauvegarde la remettent à la fin.

## 5. Prévu dans le cahier des charges, pas encore fait

- Les 5 qualités d'équipement (commune à légendaire) et la fusion de technologies
- Les bunkers, les points de caractéristiques, la deuxième et la troisième base
- Le brouillard, l'orage et l'Imitateur
- Les paliers de difficulté après le niveau 80 et le défi de la semaine
- Le sac qui reste sur place quand on meurt, et la sirène avant la nuit
