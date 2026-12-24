# -*- coding: utf-8 -*-
# Niveau mini | nom | pluriel | où
RAW = """
1|bois|bois|Arbres, meubles, palettes
1|pierre|pierres|Rochers, ruines
1|ferraille|ferrailles|Voitures, poubelles, chantiers
1|tissu|tissus|Maisons, magasins, zombies
1|cuir|cuirs|Canapés, magasins, animaux
1|plastique|plastiques|Magasins, bureaux
1|verre|verres|Fenêtres, bouteilles
1|caoutchouc|caoutchoucs|Pneus, garages
1|charbon|charbons|Cheminées, mines
1|cuivre|cuivres|Fils arrachés, chantiers, mines
1|soufre|soufres|Mines, grottes
1|eau|eaux|Rivières, puits, collecteur d'eau
1|graine|graines|Jardins, fermes
1|légume|légumes|Potager, jardins
1|conserve|conserves|Cuisines, supermarchés
1|clé USB|clés USB|Bureaux, école, employés de bureau zombies
1|batterie|batteries|Voitures, garages
1|ressort|ressorts|Matelas, garages, atelier
1|tuyau|tuyaux|Salles de bain, chantiers
8|acide|acides|Zombies cracheurs
8|spore lumineuse|spores lumineuses|Zombies tués la nuit
8|noyau de boss|noyaux de boss|Un par boss battu
14|os durci|os durcis|Zombies démolisseurs
14|pétrole brut|pétroles bruts|Stations-service, pompe à pétrole
20|nerf électrique|nerfs électriques|Zombies conducteurs
20|vase noire|vases noires|Marais
34|acier magnétique|aciers magnétiques|Port industriel
46|givre vif|givres vifs|Montagne gelée
58|alliage militaire|alliages militaires|Zone militaire
70|cristal toxique|cristaux toxiques|Zone contaminée
"""

# Niveau | nom | pluriel | quantité | station | fabrication | remarque
COMP = """
1|planche|planches|1|Établi|2 bois|
1|clou|clous|10|Établi|1 ferraille|Sert aussi de munition à la cloueuse
1|corde|cordes|1|À la main|3 tissus|
2|lingot de fer|lingots de fer|1|Forge|3 ferrailles, 1 charbon|
2|fil de cuivre|fils de cuivre|3|Forge|2 cuivres|
2|engrenage|engrenages|2|Forge|1 lingot de fer|
2|poudre|poudres|4|Établi|2 charbons, 1 soufre|Se trouve aussi au commissariat
3|carte mère|cartes mères|1|Établi|5 clés USB|
4|tôle|tôles|1|Forge|2 lingots de fer|
4|brique|briques|2|Forge|3 pierres, 1 charbon|
5|canon|canons|1|Établi|2 tuyaux, 4 lingots de fer, 2 ressorts|Se trouve aussi au commissariat
6|mécanisme d'arme|mécanismes d'arme|1|Atelier d'armes|2 ressorts, 2 engrenages, 1 lingot de fer|
7|moteur simple|moteurs simples|1|Garage|4 engrenages, 2 tuyaux, 2 lingots de fer, 1 batterie|Se récupère aussi sur les épaves
7|châssis léger|châssis légers|1|Garage|6 tuyaux, 4 lingots de fer|
3|roue|roues|1|Établi|3 caoutchoucs, 1 lingot de fer|Se récupère aussi sur les épaves
9|explosif|explosifs|1|Presse à munitions|10 poudres, 1 fil de cuivre, 1 plastique|
10|lingot d'acier|lingots d'acier|1|Forge à acier|2 lingots de fer, 2 charbons|
11|plaque d'acier|plaques d'acier|1|Forge à acier|2 lingots d'acier|
14|essence|essences|1|Raffinerie|3 pétroles bruts|Se trouve aussi dans les voitures dès le début
16|châssis lourd|châssis lourds|1|Garage|6 plaques d'acier, 8 tuyaux|
18|moteur puissant|moteurs puissants|1|Garage|1 moteur simple, 4 lingots d'acier, 6 engrenages, 1 carte mère|
20|béton armé|bétons armés|2|Forge à acier|5 pierres, 1 eau, 1 lingot d'acier|
20|circuit avancé|circuits avancés|1|Laboratoire|2 cartes mères, 4 fils de cuivre, 1 nerf électrique|
22|batterie haute capacité|batteries haute capacité|1|Laboratoire|3 batteries, 2 nerfs électriques, 4 fils de cuivre|
22|filtre|filtres|1|Laboratoire|4 charbons, 2 tissus, 1 plastique|
34|moteur électrique|moteurs électriques|1|Atelier de pointe|2 aciers magnétiques, 6 fils de cuivre, 2 batteries, 3 engrenages|
45|chenille|chenilles|1|Garage|8 caoutchoucs, 4 plaques d'acier, 4 engrenages|
50|canon lourd|canons lourds|1|Atelier de pointe|1 canon, 4 plaques d'acier, 2 engrenages|
58|fibre balistique|fibres balistiques|1|Table de couture|4 tissus, 2 plastiques, 1 alliage militaire|
70|lentille|lentilles|1|Atelier de pointe|4 verres, 1 cristal toxique|
70|cellule d'énergie|cellules d'énergie|1|Atelier de pointe|1 batterie haute capacité, 2 spores lumineuses, 1 cristal toxique|
"""

# Type | Niveau | Points | Nom | station | fabrication | rôle     (points : nombre, P = plan, xM = points de mutation)
BASE = """
Fabrication|1|0|Établi|À la main|20 bois, 5 pierres|Fabrique les premiers objets
Fabrication|2|1|Forge|Établi|30 pierres, 10 bois, 5 ferrailles|Fond les métaux
Fabrication|3|1|Table de couture|Établi|8 planches, 10 clous, 3 tissus|Fabrique les tenues et les sacs
Fabrication|3|1|Cuisine|Établi|10 pierres, 4 ferrailles, 5 planches|Prépare les repas
Fabrication|5|2|Recycleur|Établi|15 ferrailles, 2 engrenages, 10 clous|Rend une partie des matériaux d'un vieil objet
Fabrication|6|2|Atelier d'armes|Établi|10 planches, 6 lingots de fer, 10 clous|Fabrique et améliore les armes
Fabrication|7|2|Garage|Établi|12 planches, 6 lingots de fer, 20 clous|Répare, construit et peint les véhicules
Fabrication|7|2|Presse à munitions|Établi|6 lingots de fer, 3 engrenages, 2 ressorts|Fabrique les munitions et les explosifs
Fabrication|9|4|Établi renforcé|Établi|10 lingots de fer, 4 engrenages, 1 carte mère, 8 planches|Ouvre les objets du Centre-ville
Fabrication|10|4|Forge à acier|Établi renforcé|30 briques, 8 lingots de fer, 10 charbons|Produit acier et béton armé
Fabrication|14|4|Raffinerie|Établi renforcé|8 tôles, 6 tuyaux, 2 engrenages|Transforme le pétrole en essence
Fabrication|16|4|Laboratoire|Établi renforcé|6 tôles, 8 verres, 2 cartes mères, 4 tuyaux|Circuits, effets d'armes et soins avancés
Fabrication|34|7|Atelier de pointe|Établi renforcé|8 plaques d'acier, 3 circuits avancés, 4 aciers magnétiques|Ouvre les objets de fin de jeu
Énergie|5|2|Générateur à essence|Établi|6 lingots de fer, 2 engrenages, 1 batterie, 2 tuyaux|Alimente la base, à protéger la nuit
Énergie|22|4|Panneau solaire|Établi renforcé|6 verres, 4 fils de cuivre, 2 tôles, 1 carte mère|Énergie gratuite le jour
Énergie|24|4|Batterie de stockage|Établi renforcé|4 batteries, 4 fils de cuivre, 2 tôles|Garde l'énergie pour la nuit
Énergie|30|4|Éolienne|Établi renforcé|4 tôles, 1 moteur simple, 6 fils de cuivre|Énergie jour et nuit
Énergie|72|12|Générateur à noyau|Atelier de pointe|1 noyau de boss, 6 cellules d'énergie, 10 alliages militaires, 4 circuits avancés|Alimente toute une citadelle
Production|3|1|Potager|Établi|8 planches, 5 pierres, 2 graines|Fait pousser des légumes
Production|4|1|Collecteur d'eau|Établi|6 planches, 2 tuyaux, 2 plastiques|Donne de l'eau chaque jour
Production|11|2|Scierie|Établi renforcé|10 planches, 6 lingots de fer, 1 moteur simple|Produit du bois avec un survivant
Production|18|4|Foreuse|Établi renforcé|8 lingots d'acier, 1 moteur simple, 6 engrenages, 4 tuyaux|Produit pierre, charbon et métaux
Production|26|4|Pompe à pétrole|Établi renforcé|8 tuyaux, 1 moteur simple, 4 plaques d'acier, 3 vases noires|Produit du pétrole brut
Production|28|4|Serre|Établi renforcé|12 verres, 8 planches, 4 tuyaux|Double les récoltes
Production|33|2|Tapis roulant|Établi renforcé|4 caoutchoucs, 3 engrenages, 2 tôles|Envoie la production dans les coffres
Production|54|P|Foreuse chauffante|Atelier de pointe|1 foreuse, 6 givres vifs, 2 moteurs électriques, 6 plaques d'acier|Invention clé de la Montagne : perce la glace jusqu'au boss
Stockage|1|0|Coffre en bois|À la main|12 bois|Petit stockage
Stockage|8|1|Grand coffre|Établi|10 planches, 4 lingots de fer, 10 clous|Stockage moyen
Stockage|13|2|Armurerie|Établi renforcé|6 tôles, 4 planches, 10 clous|Range armes et munitions près des défenses
Stockage|21|4|Chambre froide|Établi renforcé|6 tôles, 1 moteur simple, 4 fils de cuivre, 2 plastiques|Conserve les repas
Stockage|27|4|Coffre-fort|Établi renforcé|6 plaques d'acier, 4 engrenages, 1 carte mère|Son contenu n'est jamais perdu après un siège
Vie|1|0|Lit|À la main|6 bois, 4 tissus|Point de retour du joueur
Vie|7|2|Radio|Établi|1 carte mère, 3 fils de cuivre, 1 batterie, 2 ferrailles|Repère les survivants à sauver
Vie|9|1|Lits superposés|Établi|10 planches, 6 tissus, 10 clous|Loge 2 survivants
Vie|15|2|Infirmerie|Établi renforcé|4 tôles, 6 tissus, 2 verres, 2 plastiques|Soigne joueurs et survivants
Vie|17|1|Table de cartes|Établi|8 planches, 2 tissus, 10 clous|Affiche les lieux intéressants
Vie|19|2|Salle d'entraînement|Établi renforcé|6 planches, 4 caoutchoucs, 4 lingots de fer|Fait progresser les survivants
Vie|46|2|Chauffage|Établi renforcé|4 tôles, 4 tuyaux, 2 fils de cuivre|Garde moteurs et tourelles en marche dans le froid
Vie|76|P|Purificateur d'air|Atelier de pointe|4 filtres, 2 circuits avancés, 6 cristaux toxiques, 6 alliages militaires, 2 moteurs électriques|Invention clé de la Zone contaminée : rend l'air respirable et attire le boss
Décoration|4|1|Lampe|Établi|1 verre, 2 fils de cuivre, 1 ferraille|Éclaire la base
Décoration|5|1|Pots de peinture|Établi|2 plastiques, 1 eau|5 couleurs pour murs et véhicules
Décoration|6|1|Canapé|Établi|4 planches, 6 tissus|Petit bonus de repos
Décoration|8|1|Socle à trophée|Établi|4 planches, 2 lingots de fer|Expose le trophée d'un boss
Décoration|23|1|Aquarium|Établi renforcé|8 verres, 2 eaux, 1 pierre|Décoration
Décoration|25|1|Enseigne lumineuse|Établi renforcé|4 verres, 4 fils de cuivre, 2 plastiques|Affiche un texte ou un symbole
Décoration|29|1|Borne musicale|Établi renforcé|1 carte mère, 4 planches, 3 fils de cuivre|Musique d'ambiance
"""

DEF = """
Au sol|1|1|Pics en bois|À la main|8 bois|Blessent et s'usent
Au sol|5|1|Piège à ours|Établi|3 lingots de fer, 2 ressorts|Bloque un zombie
Au sol|10|2|Fosse|Établi renforcé|8 planches, 2 cordes|Fait tomber les zombies normaux
Au sol|12|2|Mine|Presse à munitions|1 explosif, 2 ressorts, 1 tôle|Explose une fois
Au sol|22|4|Plaque électrique|Établi renforcé|3 tôles, 6 fils de cuivre, 1 batterie|Paralyse, consomme de l'énergie
Au sol|24|2|Mine à acide|Presse à munitions|3 acides, 2 plastiques, 1 ressort, 1 explosif|Fait fondre les armures
Au sol|50|4|Mine gelante|Presse à munitions|3 givres vifs, 1 explosif, 2 tôles|Gèle un groupe
Mur|4|1|Barbelés|Établi|5 ferrailles, 2 bois|Ralentissent
Mur|14|2|Pics rétractables|Établi renforcé|4 lingots d'acier, 2 engrenages, 2 ressorts|Frappent à intervalle régulier
Mur|21|4|Barbelés électriques|Établi renforcé|6 fils de cuivre, 3 lingots de fer, 1 batterie|Ralentissent et blessent
Mur|28|4|Lames tournantes|Établi renforcé|4 plaques d'acier, 1 moteur simple, 4 engrenages|Coupent tout ce qui approche
Mur|32|4|Mur électrifié|Établi renforcé|1 batterie haute capacité, 4 plaques d'acier, 6 fils de cuivre|Repousse ceux qui grimpent
Mur|38|4|Mur aimanté|Atelier de pointe|6 aciers magnétiques, 4 fils de cuivre, 2 plaques d'acier|Colle les zombies en armure
Porte|1|0|Porte en bois|À la main|8 bois|Résistance faible
Porte|6|1|Porte en métal|Établi|3 tôles, 2 engrenages|Résistance moyenne
Porte|16|2|Herse|Établi renforcé|6 lingots d'acier, 2 engrenages, 1 corde|Tombe sur les zombies
Porte|40|7|Sas blindé|Atelier de pointe|10 plaques d'acier, 1 moteur électrique, 2 cartes mères|Très résistant, ouverture automatique
Tourelle|6|P|Tourelle automatique niv. 1|Établi|1 carte mère, 1 canon|Invention clé de la Banlieue : tire seule
Tourelle|10|0|Tourelle automatique niv. 2|Établi renforcé|2 cartes mères, 4 lingots de fer|Amélioration : portée
Tourelle|14|0|Tourelle automatique niv. 3|Établi renforcé|2 cartes mères, 4 lingots d'acier|Amélioration : cadence (5 cartes mères au total)
Tourelle|15|4|Tourelle à pompe|Établi renforcé|1 canon, 1 mécanisme d'arme, 2 cartes mères, 6 lingots d'acier|Très forte de près
Tourelle|26|4|Tourelle à acide|Établi renforcé|1 canon, 6 acides, 2 cartes mères, 4 tuyaux|Fait fondre les armures
Tourelle|47|7|Tourelle lance-flammes|Atelier de pointe|6 tuyaux, 3 essences, 2 cartes mères, 4 plaques d'acier|Brûle les groupes
Tourelle|52|4|Tourelle à vapeur|Atelier de pointe|6 tuyaux, 4 plaques d'acier, 2 cartes mères, 4 eaux|Repousse, fonctionne dans le froid
Tourelle|60|7|Tourelle lourde|Atelier de pointe|1 canon lourd, 2 circuits avancés, 6 alliages militaires|Contre les géants
Tourelle|74|12|Tourelle laser|Atelier de pointe|3 lentilles, 2 cellules d'énergie, 3 circuits avancés, 6 alliages militaires|Sans munitions, gros besoin d'énergie
Tourelle|42|P|Aimant géant|Atelier de pointe|10 aciers magnétiques, 10 fils de cuivre, 2 moteurs électriques, 1 circuit avancé|Invention clé du Port : arrache l'armure du boss
Tourelle|66|P|Canon à impulsion|Atelier de pointe|1 canon lourd, 3 batteries haute capacité, 3 circuits avancés, 8 alliages militaires|Invention clé de la Zone militaire : coupe drones et tourelles ennemis
Soutien|7|2|Tour de guet|Établi|14 planches, 20 clous, 1 corde|Position de tir en hauteur
Soutien|8|1|Projecteur|Établi|3 verres, 2 fils de cuivre, 1 batterie|Éclaire et ralentit certains zombies
Soutien|13|2|Sirène leurre|Établi renforcé|1 carte mère, 2 fils de cuivre, 2 plastiques, 1 batterie|Attire la horde où on veut
Soutien|17|2|Ventilateur|Établi renforcé|1 moteur simple, 3 tôles|Repousse les zombies légers
Soutien|60|12|Robot de réparation|Atelier de pointe|3 circuits avancés, 2 moteurs électriques, 4 alliages militaires, 1 batterie haute capacité|Répare pendant les sièges
"""

WEAP = """
Mêlée|1|0|Batte|À la main|5 bois|Arme de départ
Mêlée|2|1|Lance|À la main|6 bois, 2 pierres|Garde les zombies à distance
Mêlée|4|1|Batte cloutée|Établi|6 bois, 10 clous|Fait saigner
Mêlée|9|2|Machette|Atelier d'armes|3 lingots de fer, 1 bois, 1 cuir|Très rapide
Mêlée|13|2|Hache de pompier|Atelier d'armes|3 lingots d'acier, 2 bois|Casse aussi les portes
Mêlée|18|2|Masse|Atelier d'armes|5 lingots d'acier, 1 tuyau|Renverse les gros zombies
Mêlée|31|4|Tronçonneuse|Atelier d'armes|1 moteur simple, 4 lingots d'acier, 2 engrenages, 1 essence|Dégâts continus, bruyante
Silencieuse|3|1|Arc|Établi|8 bois, 2 cordes|N'attire personne
Silencieuse|8|2|Cloueuse|Atelier d'armes|1 mécanisme d'arme, 2 plastiques, 1 tuyau|Utilise des clous
Silencieuse|10|2|Arbalète|Atelier d'armes|4 planches, 2 lingots de fer, 2 ressorts, 1 corde|Puissante, recharge lente
Silencieuse|25|4|Arbalète électrique|Atelier d'armes|1 arbalète, 2 nerfs électriques, 4 fils de cuivre, 1 batterie|Paralyse la cible
Légère|3|2|Pistolet bricolé|Établi|1 tuyau, 3 lingots de fer, 1 ressort|Première arme à feu
Légère|8|2|Revolver|Atelier d'armes|1 mécanisme d'arme, 1 tuyau, 3 lingots de fer|Fort, 6 coups
Légère|14|2|Pistolet automatique|Atelier d'armes|1 mécanisme d'arme, 1 canon, 2 plastiques|Rapide et précis
Légère|19|4|Mitraillette|Atelier d'armes|2 mécanismes d'arme, 1 canon, 3 lingots d'acier|Cadence très élevée
Longue|11|4|Fusil à pompe|Atelier d'armes|1 canon, 1 mécanisme d'arme, 4 planches|Dévastateur de près
Longue|17|4|Carabine|Atelier d'armes|1 canon, 1 mécanisme d'arme, 3 lingots d'acier, 3 planches|Polyvalente à distance
Longue|36|4|Lance-ferraille|Atelier de pointe|1 canon, 4 aciers magnétiques, 2 ressorts, 1 batterie|Tire de la ferraille
Longue|42|7|Fusil de précision|Atelier de pointe|1 canon, 2 mécanismes d'arme, 6 lingots d'acier, 2 aciers magnétiques, 2 verres|Élimine de très loin
Longue|58|7|Fusil d'assaut|Atelier de pointe|1 canon, 2 mécanismes d'arme, 5 alliages militaires, 2 plastiques|Demande de connaître le fusil à pompe
Longue|73|12|Fusil à énergie|Atelier de pointe|2 cellules d'énergie, 2 lentilles, 2 circuits avancés, 5 alliages militaires|Traverse plusieurs zombies
Lourde|27|4|Lance-harpon|Atelier d'armes|3 lingots d'acier, 2 cordes, 3 ressorts, 2 vases noires|Accroche et tire la cible
Lourde|46|7|Lance-flammes|Atelier de pointe|4 tuyaux, 2 essences, 1 mécanisme d'arme, 3 tôles|Brûle les groupes
Lourde|61|7|Lance-grenades|Atelier de pointe|1 canon lourd, 1 mécanisme d'arme, 4 alliages militaires|Explosions à distance
Lourde|66|7|Mitrailleuse rotative|Atelier de pointe|1 canon lourd, 3 mécanismes d'arme, 1 moteur électrique, 8 alliages militaires|Puissance de feu maximale, ralentit
À lancer|5|1|Cocktail incendiaire|À la main|1 verre, 1 tissu, 1 essence|Enflamme une zone
À lancer|6|1|Leurre sonore|Établi|1 batterie, 1 plastique, 1 fil de cuivre|Attire les zombies ailleurs
À lancer|9|1|Bombe à clous|Presse à munitions|10 clous, 3 poudres, 1 tuyau|Dégâts de zone
À lancer|11|1|Fumigène|Presse à munitions|2 charbons, 1 soufre, 1 plastique|Cache le joueur
À lancer|16|2|Grenade|Presse à munitions|1 explosif, 1 ressort, 1 ferraille|Forte explosion
À lancer|49|2|Grenade givrante|Presse à munitions|2 givres vifs, 1 explosif|Gèle une zone
Infectée|30|4M|Gant électrique|Laboratoire|4 nerfs électriques, 2 cuirs, 1 batterie haute capacité|Décharge en chaîne
Infectée|32|6M|Scie en os|Laboratoire|6 os durcis, 1 moteur simple, 2 lingots d'acier|Ne s'use presque pas
Infectée|38|8M|Arbalète à acide|Laboratoire|1 arbalète, 6 acides, 2 os durcis, 2 spores lumineuses|Fait fondre les armures
Accessoire|7|1|Lampe d'arme|Atelier d'armes|1 verre, 1 batterie, 1 fil de cuivre|Éclaire devant soi
Accessoire|10|1|Viseur|Atelier d'armes|2 verres, 1 plastique, 1 lingot de fer|Meilleure visée
Accessoire|12|1|Poignée|Atelier d'armes|2 plastiques, 1 caoutchouc|Moins de recul
Accessoire|15|2|Grand chargeur|Atelier d'armes|1 ressort, 2 tôles|Moitié de balles en plus
Accessoire|18|2|Silencieux|Atelier d'armes|2 tuyaux, 1 lingot d'acier, 2 tissus|Réduit le bruit
Accessoire|40|2|Lunette de précision|Atelier d'armes|3 verres, 2 lingots d'acier, 1 acier magnétique|Grossissement élevé
Effet|20|2|Effet feu|Laboratoire|2 essences, 2 soufres, 1 tuyau|Ajoute des brûlures à une arme
Effet|22|2|Effet électricité|Laboratoire|2 nerfs électriques, 2 fils de cuivre|Ajoute une paralysie
Effet|24|2|Effet acide|Laboratoire|3 acides, 1 plastique|Attaque les armures
Effet|47|2|Effet froid|Laboratoire|2 givres vifs, 1 tuyau|Ralentit la cible
"""

# Niveau | nom | quantité | station | fabrication | utilisée par
AMMO = """
3|Flèche|10|Établi|4 bois, 1 ferraille|Arc
3|Balle légère|20|Établi|2 ferrailles, 2 poudres|Pistolet bricolé, revolver, pistolet automatique, mitraillette, tourelle automatique
8|Clou|10|Établi|1 ferraille|Cloueuse
10|Carreau|10|Atelier d'armes|2 lingots de fer, 2 bois|Arbalète
11|Cartouche|12|Presse à munitions|2 ferrailles, 3 poudres, 1 plastique|Fusil à pompe, tourelle à pompe
17|Balle de fusil|20|Presse à munitions|2 cuivres, 1 lingot de fer, 3 poudres|Carabine, fusil de précision
25|Carreau électrique|10|Laboratoire|2 lingots de fer, 2 bois, 1 nerf électrique|Arbalète électrique
26|Réservoir d'acide|1|Laboratoire|3 acides, 1 plastique|Tourelle à acide
27|Harpon|5|Atelier d'armes|2 lingots d'acier, 1 corde|Lance-harpon
36|Ferraille compactée|15|Presse à munitions|5 ferrailles|Lance-ferraille
38|Carreau à acide|10|Laboratoire|2 lingots de fer, 2 bois, 2 acides|Arbalète à acide
40|Balle perforante|20|Presse à munitions|1 acier magnétique, 1 lingot d'acier, 4 poudres|Carabine, fusil de précision, fusil d'assaut
46|Réservoir de flammes|1|Laboratoire|2 essences, 1 plastique|Lance-flammes, tourelle lance-flammes
58|Balle lourde|30|Presse à munitions|2 lingots d'acier, 5 poudres|Fusil d'assaut, mitrailleuse rotative, tourelle lourde
61|Obus de lance-grenades|4|Presse à munitions|1 explosif, 2 ferrailles, 1 ressort|Lance-grenades
73|Recharge d'énergie|10|Atelier de pointe|1 batterie, 1 spore lumineuse, 1 fil de cuivre|Fusil à énergie
"""

# Niveau | points | nom | casque | haut | bas | bottes | avantage
OUTFIT = """
2|1|Récupération|2 tissus, 1 cuir|4 tissus, 2 cuirs|3 tissus, 1 cuir|1 tissu, 2 cuirs|Légère et peu coûteuse
10|2|Motard|2 plastiques, 3 cuirs|6 cuirs, 2 tissus|4 cuirs, 2 tissus|3 cuirs, 2 caoutchoucs|Résiste aux chocs et aux chutes
14|4|Renforcée|2 tôles, 2 tissus|4 tôles, 4 cuirs|3 tôles, 3 cuirs|1 tôle, 3 cuirs|Bonne protection au Centre-ville
18|4|Pompier|2 plastiques, 1 verre, 2 cuirs|6 tissus, 4 cuirs, 2 lingots d'acier|5 tissus, 3 cuirs|2 caoutchoucs, 3 cuirs|Protège du feu
23|4|Isolante|3 caoutchoucs, 1 verre|6 caoutchoucs, 3 tissus, 2 vases noires|5 caoutchoucs, 2 tissus|4 caoutchoucs, 1 vase noire|Protège de l'électricité et de l'eau
37|7|Lourde|2 plaques d'acier, 2 cuirs|5 plaques d'acier, 3 aciers magnétiques, 4 cuirs|4 plaques d'acier, 3 cuirs|2 plaques d'acier, 2 caoutchoucs|Très résistante, mais lente
46|4|Grand froid|4 tissus, 2 cuirs, 1 verre|8 tissus, 4 cuirs, 1 batterie|6 tissus, 3 cuirs|3 cuirs, 3 caoutchoucs|Indispensable en Montagne
59|12|Tactique|2 fibres balistiques, 1 plaque d'acier|5 fibres balistiques, 3 alliages militaires|4 fibres balistiques, 2 alliages militaires|2 fibres balistiques, 2 caoutchoucs|Forte protection sans perdre de vitesse
70|4|Filtrante|3 filtres, 2 verres, 2 caoutchoucs|2 filtres, 6 caoutchoucs, 2 fibres balistiques|5 caoutchoucs, 2 fibres balistiques|4 caoutchoucs, 1 fibre balistique|Permet de tenir dans la Zone contaminée
75|12|Motorisée|1 circuit avancé, 1 lentille, 3 alliages militaires|2 moteurs électriques, 2 cellules d'énergie, 6 alliages militaires|1 moteur électrique, 1 cellule d'énergie, 4 alliages militaires|1 moteur électrique, 3 alliages militaires|Porte plus et saute plus haut
72|15M|Vivante|4 os durcis, 2 spores lumineuses|8 os durcis, 4 nerfs électriques, 1 noyau de boss|6 os durcis, 3 nerfs électriques|4 os durcis, 2 acides|Se répare seule
"""

TOOLS = """
Récolte|1|0|Pioche en pierre|À la main|4 bois, 3 pierres|Pierre et ferraille
Récolte|1|0|Hache en pierre|À la main|4 bois, 3 pierres|Bois
Récolte|5|1|Pioche en fer|Établi|3 lingots de fer, 2 bois|Récolte 2 fois plus
Récolte|5|1|Hache en fer|Établi|3 lingots de fer, 2 bois|Récolte 2 fois plus
Récolte|13|2|Pioche en acier|Établi renforcé|3 lingots d'acier, 2 bois|Récolte 3 fois plus
Récolte|13|2|Hache en acier|Établi renforcé|3 lingots d'acier, 2 bois|Récolte 3 fois plus
Récolte|35|4|Marteau-piqueur|Atelier de pointe|1 moteur électrique, 4 lingots d'acier, 2 tuyaux|Récolte 5 fois plus
Construction|1|0|Marteau de construction|À la main|3 bois, 2 pierres|Pose, améliore et répare la base
Exploration|1|0|Torche|À la main|2 bois, 1 tissu|Éclaire peu de temps
Exploration|4|1|Lampe frontale|Établi|1 verre, 1 batterie, 1 tissu|Laisse les mains libres
Exploration|6|1|Jumelles|Établi|2 verres, 2 plastiques|Marque les zombies et les coffres
Exploration|7|1|Crochets|Établi|1 lingot de fer|Ouvre les serrures (donne 3 crochets)
Exploration|16|4|Planeur|Table de couture|10 tissus, 4 tuyaux, 2 cordes|Descend des immeubles
Exploration|18|P|Grappin|Établi renforcé|2 cordes, 3 lingots d'acier, 1 moteur simple|Invention clé du Centre-ville : monte sur les toits
Exploration|20|2|Détecteur de métaux|Laboratoire|1 carte mère, 3 fils de cuivre, 1 tuyau, 1 batterie|Trouve les coffres enterrés
Exploration|40|12|Camp mobile|Atelier de pointe|10 tissus, 6 tuyaux, 1 batterie haute capacité, 4 plaques d'acier|Établi et coffre à poser où on veut
Sac|2|1|Petit sac|À la main|4 tissus, 1 corde|10 places en plus
Sac|12|2|Sac moyen|Table de couture|6 cuirs, 4 tissus, 1 corde|20 places en plus
Sac|29|4|Grand sac|Table de couture|10 cuirs, 6 tissus, 2 lingots d'acier|35 places en plus
"""

CONS = """
Soin|1|0|Bandage|À la main|2 tissus|Petit soin
Soin|10|1|Trousse de soin|Établi renforcé|3 tissus, 2 plastiques, 1 eau|Gros soin
Soin|22|2|Antidote|Laboratoire|1 acide, 2 légumes, 1 verre|Annule l'infection
Soin|45|2|Stimulant|Laboratoire|1 nerf électrique, 1 spore lumineuse, 1 verre|Vitesse et force pendant 1 minute
Repas|3|0|Soupe|Cuisine|2 légumes, 1 eau|Bonus de vie
Repas|8|1|Ragoût|Cuisine|1 conserve, 2 légumes, 1 eau|Bonus de vie et d'endurance
Repas|15|1|Barre énergétique|Cuisine|2 graines, 1 conserve|Bonus de vitesse
Repas|35|2|Festin|Cuisine|3 conserves, 4 légumes, 2 eaux|Bonus pour toute l'équipe
"""

VEH = """
Véhicule|3|1|Vélo|Établi|2 roues, 3 tuyaux, 1 corde|Silencieux, sans essence
Véhicule|8|4|Moto|Garage|2 roues, 1 châssis léger, 1 moteur simple|Très rapide ; la nuit, attire une partie des zombies
Véhicule|13|4|Quad|Garage|4 roues, 1 châssis léger, 1 moteur simple, 4 tôles|Passe partout, transporte des munitions
Véhicule|16|4|Voiture|Garage|4 roues, 2 châssis légers, 1 moteur simple, 6 tôles, 4 verres|Polyvalente, phares qui éblouissent
Véhicule|21|4|Pick-up|Garage|4 roues, 1 châssis lourd, 1 moteur puissant, 6 tôles, 2 verres|Bon coffre ; la nuit, tourelle à l'arrière
Véhicule|24|2|Barque à moteur|Garage|10 planches, 1 moteur simple, 2 vases noires, 1 corde|Pour les zones inondées
Véhicule|27|4|Fourgon|Garage|4 roues, 1 châssis lourd, 1 moteur puissant, 10 tôles, 2 verres|Atelier et soins embarqués
Véhicule|30|P|Hydroglisseur|Garage|1 châssis léger, 1 moteur puissant, 10 caoutchoucs, 6 vases noires, 4 tôles|Invention clé du Marais : roule sur l'eau
Véhicule|36|7|Camion|Garage|6 roues, 2 châssis lourds, 1 moteur puissant, 8 plaques d'acier|Très grand coffre, bloque une entrée
Véhicule|47|7|Chenillé|Garage|2 chenilles, 1 châssis lourd, 2 moteurs puissants, 4 givres vifs|Résiste au froid et aux mines, chauffe les défenses
Véhicule|62|7|Blindé|Garage|6 roues, 2 châssis lourds, 2 moteurs puissants, 10 alliages militaires|Traverse une horde
Véhicule|70|12|Forteresse roulante|Garage|4 chenilles, 4 châssis lourds, 4 moteurs puissants, 2 circuits avancés, 20 alliages militaires|Base roulante avec deux tourelles
Module|9|2|Pare-buffle|Garage|6 lingots de fer, 2 tôles|Écrase sans abîmer le véhicule
Module|10|1|Projecteurs de toit|Garage|3 verres, 2 fils de cuivre, 1 batterie|Éclaire loin
Module|11|2|Coffre supplémentaire|Garage|4 tôles, 4 planches|Plus de butin
Module|14|1|Grand réservoir|Garage|3 tôles, 2 tuyaux|Double l'autonomie
Module|19|4|Blindage|Garage|6 plaques d'acier|Double la résistance
Module|23|2|Treuil|Garage|2 cordes, 2 engrenages, 1 moteur simple|Sort des endroits bloqués
Module|28|4|Tourelle embarquée|Garage|1 canon, 2 cartes mères, 3 plaques d'acier|Tire en roulant
Module|29|2|Établi embarqué|Garage|6 planches, 4 lingots d'acier, 10 clous|Fabrique loin de la base
Module|33|4|Turbo|Garage|4 engrenages, 2 lingots d'acier, 2 essences, 1 circuit avancé|Accélération courte
Module|48|4|Lance-flammes de capot|Garage|4 tuyaux, 2 essences, 2 plaques d'acier|Nettoie la route
"""

# pièce | multiplicateur de matériau
PIECES = [("Fondation", 6), ("Sol", 3), ("Mur", 4), ("Demi-mur", 2), ("Mur avec porte", 4), ("Mur avec fenêtre", 4), ("Escalier", 5), ("Toit", 4), ("Pilier", 2), ("Clôture", 2)]
TIERS = [("Bois", "planches", 1, 200), ("Brique", "briques", 4, 500), ("Tôle", "tôles", 8, 900), ("Acier", "plaques d'acier", 12, 1600), ("Béton armé", "bétons armés", 20, 2500)]
