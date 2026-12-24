# -*- coding: utf-8 -*-
# Ordre des niveaux et logique des recettes inspirés de l'arbre de technologies de Palworld, sans pals.
# Niveau mini | nom | pluriel | où
RAW = """
1|bois|bois|Arbres, meubles, palettes
1|pierre|pierres|Rochers, ruines
1|fibre|fibres|Buissons, hautes herbes
1|tissu|tissus|Maisons, magasins, zombies
1|cuir|cuirs|Canapés, magasins, animaux
1|ferraille|ferrailles|Voitures, poubelles, chantiers
1|charbon|charbons|Cheminées, mines
1|cuivre|cuivres|Fils arrachés, chantiers, mines
1|soufre|soufres|Mines, grottes
1|plastique|plastiques|Magasins, bureaux, puis raffinerie
1|verre|verres|Fenêtres, bouteilles
1|caoutchouc|caoutchoucs|Pneus, garages
1|eau|eaux|Rivières, puits, collecteur d'eau
1|graine|graines|Jardins, fermes
1|légume|légumes|Potager, jardins
1|conserve|conserves|Cuisines, supermarchés
1|clé USB|clés USB|Bureaux, école, employés de bureau zombies
1|batterie|batteries|Voitures, garages
1|ressort|ressorts|Matelas, garages
1|tuyau|tuyaux|Salles de bain, chantiers
1|huile|huiles|Garages, cuisines, gros zombies
8|acide|acides|Zombies cracheurs
8|spore lumineuse|spores lumineuses|Zombies tués la nuit
8|noyau de boss|noyaux de boss|Un par boss battu
14|os durci|os durcis|Zombies démolisseurs
20|nerf électrique|nerfs électriques|Zombies conducteurs
20|vase noire|vases noires|Marais
34|acier magnétique|aciers magnétiques|Port industriel
34|pétrole brut|pétroles bruts|Barils du Port, puis pompe à pétrole
46|givre vif|givres vifs|Montagne gelée
58|alliage militaire|alliages militaires|Zone militaire
70|cristal toxique|cristaux toxiques|Zone contaminée
"""

# Niveau | nom | pluriel | quantité | station | fabrication | remarque
COMP = """
3|corde|cordes|1|Établi|5 fibres|
5|carte mère|cartes mères|1|Établi|5 clés USB|
5|roue|roues|1|Établi|3 caoutchoucs, 1 ferraille|Se récupère aussi sur les épaves
7|lingot de fer|lingots de fer|1|Forge|2 ferrailles|
7|canon|canons|1|Établi|2 tuyaux, 4 lingots de fer, 1 ressort|
8|clou|clous|5|Établi|1 lingot de fer|Sert aussi de munition à la cloueuse
10|planche|planches|1|Établi|10 bois, 5 fibres, 1 clou|
12|fil de cuivre|fils de cuivre|3|Forge|2 cuivres|
13|engrenage|engrenages|2|Forge|2 lingots de fer|
14|moteur simple|moteurs simples|1|Garage|10 lingots de fer, 4 engrenages, 2 huiles, 1 batterie|Se récupère aussi sur les épaves
14|châssis léger|châssis légers|1|Garage|10 lingots de fer, 6 tuyaux|
15|ciment|ciments|10|Établi renforcé|20 pierres, 2 eaux, 1 charbon|
20|mécanisme d'arme|mécanismes d'arme|1|Atelier d'armes|5 lingots de fer, 2 ressorts, 2 engrenages|
21|poudre|poudres|1|Établi renforcé|2 charbons, 1 soufre|
25|explosif|explosifs|1|Atelier d'armes|4 poudres, 1 fil de cuivre, 1 plastique|
33|polymère|polymères|1|Chaîne d'assemblage|2 huiles, 1 soufre|
34|lingot d'acier|lingots d'acier|1|Forge à acier|2 ferrailles, 2 charbons|
35|fibre de carbone|fibres de carbone|1|Chaîne d'assemblage|5 charbons, 1 huile|
35|circuit avancé|circuits avancés|1|Chaîne d'assemblage|2 cartes mères, 4 fils de cuivre, 1 polymère|
36|tissu renforcé|tissus renforcés|1|Chaîne d'assemblage|10 tissus, 1 cuir|
36|châssis lourd|châssis lourds|1|Garage|20 lingots d'acier, 8 tuyaux|
36|moteur puissant|moteurs puissants|1|Garage|1 moteur simple, 15 lingots d'acier, 4 huiles, 1 circuit avancé|
37|solvant|solvants|1|Table de soins|3 acides, 1 huile|
38|moteur électrique|moteurs électriques|1|Chaîne d'assemblage|2 aciers magnétiques, 6 fils de cuivre, 5 lingots d'acier|
40|essence|essences|1|Raffinerie|2 pétroles bruts|Se trouve aussi dans les voitures dès le début
44|batterie haute capacité|batteries haute capacité|1|Chaîne d'assemblage|1 nerf électrique, 1 lingot d'acier, 1 fibre de carbone|
44|lingot magnétique|lingots magnétiques|1|Four électrique|2 aciers magnétiques, 2 charbons, 1 lingot d'acier|
47|chenille|chenilles|1|Garage|20 caoutchoucs, 10 lingots d'acier|
48|filtre|filtres|1|Table de soins électrique|4 charbons, 2 tissus renforcés|
50|acier composite|aciers composites|1|Four électrique|5 ferrailles, 2 pétroles bruts|
50|ordinateur|ordinateurs|1|Chaîne d'assemblage II|3 aciers composites, 2 circuits avancés, 2 batteries haute capacité, 2 fibres de carbone|
51|carburant lourd|carburants lourds|1|Raffinerie avancée|4 pétroles bruts, 1 charbon|
53|canon lourd|canons lourds|1|Atelier d'armes|1 canon, 15 lingots magnétiques, 5 aciers composites|
58|lingot militaire|lingots militaires|1|Four géant|2 alliages militaires, 1 acier composite|
59|noyau thermique|noyaux thermiques|1|Four géant|8 charbons, 2 carburants lourds, 2 lingots militaires|
70|lingot irradié|lingots irradiés|1|Four géant|2 cristaux toxiques, 1 lingot militaire|
71|puce IA|puces IA|1|Établi de pointe|4 lingots irradiés, 2 ordinateurs, 1 noyau thermique|
71|lentille|lentilles|1|Établi de pointe|4 verres, 2 cristaux toxiques|
"""

# Type | Niveau | Points | Nom | station | fabrication | rôle     (points : nombre, P = plan, xM = points de mutation)
BASE = """
Fabrication|1|1|Établi|À la main|5 bois|Fabrique les premiers objets
Fabrication|2|1|Établi de réparation|À la main|10 bois, 10 pierres|Répare outils, armes et tenues
Fabrication|2|1|Feu de camp|À la main|10 bois|Première cuisson et un peu de lumière
Fabrication|7|3|Forge|Établi|40 pierres, 20 bois, 5 charbons|Fond la ferraille en lingots
Fabrication|9|2|Broyeur|Établi|50 bois, 20 pierres, 5 lingots de fer|Casse les objets en matériaux
Fabrication|11|3|Établi renforcé|Établi|20 bois, 10 clous, 8 lingots de fer|Ouvre presque tout le milieu de jeu
Fabrication|12|2|Table de soins|Établi renforcé|30 bois, 5 clous, 3 verres|Fabrique soins, antidotes et produits
Fabrication|14|3|Garage|Établi renforcé|30 bois, 20 lingots de fer, 10 clous|Construit, répare et équipe les véhicules
Fabrication|17|2|Marmite|Établi renforcé|15 lingots de fer, 5 bois, 3 charbons|De vrais repas avec des bonus
Fabrication|20|3|Atelier d'armes|Établi renforcé|15 lingots de fer, 15 planches, 10 clous|Fabrique et améliore les armes à feu
Fabrication|22|3|Laboratoire|Établi renforcé|30 lingots de fer, 10 verres, 4 fils de cuivre|Effets d'armes et objets infectés
Fabrication|29|3|Chaîne d'assemblage|Établi renforcé|50 lingots de fer, 20 clous, 10 ciments, 5 planches|Fabrique les composants en série
Fabrication|32|3|Chaîne d'armement|Établi renforcé|50 lingots de fer, 20 planches, 20 clous, 10 huiles|Fabrique munitions et explosifs en série
Fabrication|34|4|Forge à acier|Établi renforcé|100 pierres, 30 ciments, 15 charbons|Produit l'acier
Fabrication|40|4|Raffinerie|Chaîne d'assemblage|40 lingots d'acier, 10 tuyaux, 5 circuits avancés|Transforme le pétrole
Fabrication|41|3|Cuisinière électrique|Chaîne d'assemblage|30 lingots d'acier, 5 circuits avancés|Cuisine toute seule
Fabrication|42|5|Chaîne d'assemblage II|Chaîne d'assemblage|100 lingots d'acier, 30 ciments, 10 circuits avancés, 5 solvants|Deux fois plus rapide, ouvre l'ordinateur
Fabrication|43|3|Table de soins électrique|Chaîne d'assemblage|40 lingots d'acier, 10 circuits avancés, 10 fibres de carbone|Soins forts et filtres
Fabrication|44|5|Four électrique|Chaîne d'assemblage II|50 lingots d'acier, 20 polymères, 5 circuits avancés|Fond tout sans charbon à surveiller
Fabrication|47|5|Chaîne d'armement II|Chaîne d'assemblage II|100 lingots d'acier, 10 circuits avancés, 5 batteries haute capacité, 5 solvants|Armes et munitions de fin de jeu
Fabrication|51|5|Raffinerie avancée|Chaîne d'assemblage II|80 lingots magnétiques, 20 aciers composites, 2 ordinateurs|Carburant lourd et production doublée
Fabrication|58|5|Four géant|Chaîne d'assemblage II|100 aciers composites, 50 polymères, 6 ordinateurs|Fond les métaux militaires
Fabrication|62|5|Établi de pointe|Chaîne d'assemblage II|50 lingots militaires, 10 ordinateurs, 10 batteries haute capacité|La dernière station
Énergie|26|1|Générateur à manivelle|Établi renforcé|5 planches, 5 nerfs électriques, 4 fils de cuivre|Un peu de courant sans essence
Énergie|26|3|Générateur à essence|Établi renforcé|50 lingots de fer, 10 nerfs électriques, 6 fils de cuivre|Le vrai courant de la base
Énergie|31|3|Générateur à charbon|Établi renforcé|50 lingots de fer, 20 ciments, 6 fils de cuivre|Économise l'essence
Énergie|37|2|Batterie de stockage|Chaîne d'assemblage|50 lingots de fer, 10 batteries, 5 solvants|Garde le courant pour la nuit
Énergie|39|3|Panneau solaire|Chaîne d'assemblage|20 lingots d'acier, 15 verres, 4 circuits avancés|Courant gratuit le jour
Énergie|46|3|Éolienne|Chaîne d'assemblage II|40 lingots d'acier, 2 moteurs électriques, 5 circuits avancés|Courant jour et nuit
Énergie|50|4|Grand générateur|Chaîne d'assemblage II|100 lingots magnétiques, 40 nerfs électriques, 2 moteurs puissants|Alimente le pétrole et la grosse industrie
Énergie|75|8|Générateur à noyau|Établi de pointe|60 lingots irradiés, 3 noyaux de boss, 5 puces IA|Courant sans fin et sans carburant
Production|5|2|Potager|À la main|10 bois, 10 pierres, 3 graines|Fait pousser des légumes
Production|7|2|Camp de bûcherons|Établi|50 bois, 20 pierres, 5 cordes|Donne du bois tout seul
Production|7|2|Carrière de pierre|Établi|50 pierres, 20 bois, 5 cordes|Donne de la pierre toute seule
Production|9|2|Collecteur d'eau|Établi|20 bois, 4 plastiques, 2 tuyaux|Donne un peu d'eau en continu
Production|15|2|Grand potager|Établi renforcé|15 bois, 15 pierres, 6 graines|Deux fois plus de légumes
Production|23|2|Pompe à eau|Établi renforcé|40 lingots de fer, 8 tuyaux, 1 moteur simple|Beaucoup d'eau
Production|24|3|Mine de ferraille|Établi renforcé|50 pierres, 25 lingots de fer, 4 engrenages|Donne de la ferraille toute seule
Production|32|2|Serre|Établi renforcé|30 bois, 20 verres, 6 graines|Légumes par tous les temps
Production|33|2|Tapis roulant|Chaîne d'assemblage|10 lingots de fer, 4 caoutchoucs, 2 engrenages|Relie les machines
Production|37|4|Mine de charbon|Chaîne d'assemblage|70 pierres, 50 charbons, 20 lingots d'acier|Donne du charbon tout seul
Production|39|4|Foreuse|Chaîne d'assemblage|50 lingots d'acier, 100 pierres, 2 moteurs simples|Trois fois plus de ferraille et de cuivre
Production|40|4|Pompe à pétrole|Chaîne d'assemblage|60 lingots d'acier, 10 circuits avancés, 2 moteurs électriques|Sort le pétrole du sol
Production|46|4|Mine de soufre|Chaîne d'assemblage II|70 pierres, 50 soufres, 30 lingots d'acier|Donne du soufre tout seul
Production|51|4|Derrick|Chaîne d'assemblage II|100 lingots magnétiques, 20 circuits avancés, 10 batteries haute capacité|Trois fois plus de pétrole
Production|54|P|Foreuse chauffante|Chaîne d'assemblage II|1 foreuse, 30 givres vifs, 4 moteurs électriques, 20 aciers composites|Invention clé de la Montagne : perce la glace jusqu'au boss
Production|64|5|Extracteur profond|Établi de pointe|60 lingots militaires, 4 moteurs électriques, 2 noyaux thermiques|Tous les minerais, très vite
Production|78|4|Ferme automatique|Établi de pointe|40 lingots irradiés, 20 graines, 4 puces IA|Nourriture sans rien faire
Stockage|2|1|Coffre en bois|À la main|15 bois, 5 pierres|Premier rangement
Stockage|13|2|Coffre en métal|Établi renforcé|10 bois, 5 lingots de fer|Deux fois plus de place
Stockage|13|2|Glacière|Établi renforcé|10 lingots de fer, 10 pierres, 3 eaux|Garde la nourriture plus longtemps
Stockage|25|2|Silo|Établi renforcé|100 bois, 50 pierres, 30 fibres|Énorme réserve de bois, pierre et légumes
Stockage|28|2|Armurerie|Atelier d'armes|20 lingots de fer, 5 planches, 10 clous|Recharge les tourelles proches
Stockage|38|2|Réfrigérateur|Chaîne d'assemblage|50 lingots d'acier, 20 polymères, 5 circuits avancés|Les repas ne pourrissent plus
Stockage|39|3|Coffre en acier|Chaîne d'assemblage|10 lingots d'acier, 10 clous, 10 bois|Quatre fois plus de place
Stockage|40|2|Citerne|Chaîne d'assemblage|30 lingots d'acier, 6 tuyaux, 4 caoutchoucs|Garde pétrole, essence et eau
Stockage|59|4|Coffre blindé|Four géant|20 lingots militaires, 20 fibres de carbone, 2 ordinateurs|Rien n'est perdu si la base tombe
Vie|3|1|Lit|À la main|20 bois, 5 fibres, 2 tissus|Point de retour après une mort
Vie|7|1|Cloche d'alarme|Établi|20 pierres, 5 bois, 1 ressort|Sonne quand des zombies approchent
Vie|13|2|Radio|Établi renforcé|10 lingots de fer, 1 carte mère, 1 batterie|Annonce les hordes et les survivants
Vie|17|2|Chauffage au charbon|Établi renforcé|20 lingots de fer, 10 charbons|Réchauffe la base
Vie|19|1|Table de cartes|Établi renforcé|10 planches, 5 clous, 3 tissus|Montre lieux et gisements
Vie|24|2|Infirmerie|Établi renforcé|20 tissus, 10 planches, 15 clous|Soigne autour d'elle
Vie|28|2|Bon lit|Établi renforcé|50 bois, 10 tissus, 10 clous|Bonus après une nuit de sommeil
Vie|28|2|Lits superposés|Établi renforcé|40 bois, 15 tissus, 15 clous|Loge 2 survivants
Vie|31|2|Salle d'entraînement|Établi renforcé|40 bois, 20 lingots de fer, 10 caoutchoucs|Rend les survivants plus forts la nuit
Vie|41|3|Chauffage électrique|Chaîne d'assemblage|30 lingots d'acier, 10 circuits avancés|Protège du grand froid
Vie|73|4|Infirmerie de pointe|Établi de pointe|50 lingots irradiés, 10 ordinateurs, 10 filtres|Soigne toute la base
Vie|76|P|Purificateur d'air|Établi de pointe|40 lingots irradiés, 20 filtres, 4 puces IA, 4 moteurs électriques|Invention clé de la Zone contaminée : rend l'air respirable et attire le boss
Décoration|6|1|Torche murale|Établi|5 bois, 2 pierres|Lumière sans courant
Décoration|6|1|Panneau en bois|Établi|10 bois|Affiche un message
Décoration|10|1|Socle à trophée|Établi|20 bois, 5 lingots de fer|Expose le trophée d'un boss
Décoration|11|1|Canapé|Établi renforcé|20 bois, 6 tissus|Petit bonus de repos
Décoration|16|1|Pots de peinture|Établi renforcé|2 plastiques, 1 huile|Couleurs pour murs et véhicules
Décoration|26|1|Lampe|Établi renforcé|10 lingots de fer, 3 clous, 2 verres|Éclaire la base
Décoration|27|1|Plafonnier|Établi renforcé|20 lingots de fer, 3 clous, 3 verres|Éclaire toute une pièce
Décoration|30|1|Aquarium|Établi renforcé|10 verres, 5 eaux, 5 pierres|Améliore le repos
Décoration|35|1|Borne musicale|Chaîne d'assemblage|20 lingots de fer, 2 circuits avancés|Musique dans la base
Décoration|48|1|Enseigne lumineuse|Chaîne d'assemblage II|20 lingots d'acier, 5 verres, 2 circuits avancés|Texte ou symbole visible de loin
Décoration|80|5|Monument|Établi de pointe|100 ciments, 50 lingots irradiés, 1 noyau de boss|Récompense du dernier niveau
"""

DEF = """
Mur|8|1|Barricade en bois|Établi|10 bois|Premier mur contre les hordes
Mur|7|1|Sacs de sable|Établi|10 pierres, 4 tissus|Abri pour tirer
Mur|10|1|Barbelés|Établi|3 lingots de fer, 2 bois|Ralentissent
Mur|15|2|Barricade en pierre|Établi renforcé|10 pierres, 1 ciment|Bien plus solide que le bois
Mur|30|2|Barricade en métal|Établi renforcé|10 lingots de fer, 1 ciment|Résiste aux démolisseurs
Mur|31|2|Barbelés électriques|Établi renforcé|10 lingots de fer, 3 nerfs électriques|Blessent et ralentissent
Mur|36|3|Lames tournantes|Chaîne d'assemblage|20 lingots d'acier, 4 engrenages, 1 moteur simple|Coupent tout ce qui approche
Mur|43|4|Mur électrifié|Chaîne d'assemblage|20 lingots d'acier, 10 nerfs électriques, 4 circuits avancés|Repousse ceux qui grimpent
Mur|45|4|Mur aimanté|Chaîne d'assemblage II|20 lingots magnétiques, 6 fils de cuivre|Colle les zombies en armure
Mur|62|5|Barricade blindée|Établi de pointe|10 lingots militaires, 5 ciments|Tient face aux géants
Au sol|8|1|Pics en bois|Établi|10 bois, 5 pierres|Blessent et s'usent
Au sol|10|1|Piège à ours|Établi|5 lingots de fer, 1 ressort|Bloque un zombie
Au sol|18|2|Fosse|Établi renforcé|20 bois, 5 cordes|Fait tomber les zombies normaux
Au sol|21|2|Grand piège à ours|Établi renforcé|20 lingots de fer, 3 ressorts|Bloque même les gros
Au sol|30|2|Mine|Atelier d'armes|5 lingots de fer, 1 explosif|Explose une fois
Au sol|33|2|Mine électrique|Chaîne d'armement|5 lingots de fer, 2 nerfs électriques, 1 explosif|Paralyse un groupe
Au sol|38|2|Mine à acide|Chaîne d'armement|5 lingots de fer, 3 acides, 1 explosif|Fait fondre les armures
Au sol|40|3|Plaque électrique|Chaîne d'assemblage|20 lingots d'acier, 5 nerfs électriques, 2 circuits avancés|Paralyse sans s'user
Au sol|48|2|Mine gelante|Chaîne d'armement II|5 lingots d'acier, 3 givres vifs, 1 explosif|Gèle un groupe
Au sol|63|3|Mine à fragmentation|Chaîne d'armement II|5 lingots militaires, 20 clous, 2 explosifs|Touche une grande zone
Porte|5|1|Porte en bois|À la main|10 bois|Résistance faible
Porte|15|2|Porte en pierre|Établi renforcé|10 pierres, 1 ciment|Résistance moyenne
Porte|30|2|Porte en métal|Établi renforcé|10 lingots de fer, 1 ciment|Bonne résistance
Porte|37|3|Herse|Chaîne d'assemblage|15 lingots d'acier, 2 engrenages, 2 cordes|Tombe sur les zombies
Porte|49|4|Sas blindé|Chaîne d'assemblage II|30 lingots magnétiques, 1 moteur électrique, 2 circuits avancés|Ouverture automatique
Porte|68|5|Portail militaire|Établi de pointe|30 lingots militaires, 2 moteurs électriques|Laisse passer un camion
Tourelle|7|P|Tourelle automatique niv. 1|Établi|1 carte mère, 1 canon|Invention clé de la Banlieue : tire seule
Tourelle|26|2|Arbalète fixe|Établi renforcé|10 lingots de fer, 3 planches, 15 pierres, 5 clous|On tire soi-même, sans courant
Tourelle|28|3|Tourelle automatique niv. 2|Établi renforcé|2 cartes mères, 20 lingots de fer|Amélioration : portée
Tourelle|40|4|Tourelle automatique niv. 3|Chaîne d'assemblage|2 cartes mères, 30 lingots d'acier|Amélioration : cadence (5 cartes mères au total)
Tourelle|42|P|Aimant géant|Chaîne d'assemblage II|40 aciers magnétiques, 20 fils de cuivre, 4 moteurs électriques, 4 circuits avancés|Invention clé du Port : arrache l'armure du boss
Tourelle|43|4|Tourelle à pompe|Chaîne d'armement|1 canon, 30 lingots d'acier, 3 circuits avancés|Très forte de près
Tourelle|45|4|Tourelle à acide|Chaîne d'armement|30 lingots d'acier, 10 acides, 5 solvants, 3 circuits avancés|Fait fondre les armures
Tourelle|50|4|Tourelle lance-missiles|Chaîne d'armement II|100 lingots d'acier, 20 circuits avancés, 50 ciments, 20 clous|Explosions sur les hordes
Tourelle|52|4|Tourelle lance-flammes|Chaîne d'armement II|40 lingots magnétiques, 10 aciers composites, 5 carburants lourds|Brûle les groupes
Tourelle|56|5|Tourelle givrante|Chaîne d'armement II|40 lingots magnétiques, 20 givres vifs, 1 ordinateur|Ralentit tout un groupe
Tourelle|61|5|Tourelle lourde|Chaîne d'armement II|1 canon lourd, 40 lingots militaires, 2 ordinateurs|Contre les géants
Tourelle|66|P|Canon à impulsion|Établi de pointe|1 canon lourd, 40 lingots militaires, 20 batteries haute capacité, 4 ordinateurs|Invention clé de la Zone militaire : coupe drones et tourelles ennemis
Tourelle|74|7|Tourelle laser|Établi de pointe|50 lingots irradiés, 4 lentilles, 4 puces IA|Sans munitions, gros besoin de courant
Soutien|12|2|Tour de guet|Établi renforcé|60 bois, 20 clous, 3 cordes|Position de tir en hauteur
Soutien|29|2|Projecteur|Établi renforcé|20 lingots de fer, 3 verres, 4 fils de cuivre|Éclaire et ralentit certains zombies
Soutien|34|2|Sirène leurre|Chaîne d'assemblage|20 lingots de fer, 1 carte mère, 4 fils de cuivre|Attire la horde où on veut
Soutien|38|2|Ventilateur|Chaîne d'assemblage|20 lingots d'acier, 1 moteur simple|Repousse les zombies légers
Soutien|57|5|Robot de réparation|Chaîne d'assemblage II|30 aciers composites, 2 moteurs électriques, 2 ordinateurs|Répare pendant les sièges
Soutien|65|5|Drone de surveillance|Établi de pointe|30 lingots militaires, 1 moteur électrique, 2 ordinateurs|Voit la horde avant tout le monde
Soutien|77|8|Champ de force|Établi de pointe|80 lingots irradiés, 6 lentilles, 6 puces IA|Bouclier autour de la base
"""

WEAP = """
Mêlée|1|1|Batte|À la main|5 bois|Arme de départ
Mêlée|3|2|Lance en pierre|Établi|18 bois, 6 pierres|Garde les zombies à distance
Mêlée|7|1|Batte cloutée|Établi|30 bois, 5 ferrailles|Fait saigner
Mêlée|12|2|Machette|Établi renforcé|20 bois, 5 lingots de fer, 5 pierres|Très rapide
Mêlée|13|2|Lance en métal|Établi renforcé|27 bois, 10 lingots de fer|Plus forte et plus solide
Mêlée|17|2|Hache de pompier|Établi renforcé|15 lingots de fer, 2 planches|Casse aussi les portes
Mêlée|22|2|Matraque électrique|Atelier d'armes|20 lingots de fer, 10 nerfs électriques|Paralyse au contact
Mêlée|29|2|Masse|Atelier d'armes|30 lingots de fer, 3 planches|Renverse les gros zombies
Mêlée|36|3|Tronçonneuse|Atelier d'armes|25 lingots d'acier, 1 moteur simple, 3 huiles|Dégâts continus, bruyante
Mêlée|44|3|Katana|Chaîne d'armement|30 lingots magnétiques, 5 tissus renforcés|Rapide et tranchant
Mêlée|53|3|Pic à glace|Chaîne d'armement II|30 lingots magnétiques, 15 givres vifs|Gèle la cible
Mêlée|73|6|Lame à énergie|Établi de pointe|50 lingots irradiés, 30 batteries haute capacité, 3 puces IA|La meilleure arme de mêlée
Silencieuse|3|1|Arc|Établi|30 bois, 15 fibres, 5 pierres|N'attire personne
Silencieuse|10|2|Arc triple|Établi|40 bois, 20 fibres, 5 lingots de fer|Trois flèches à la fois
Silencieuse|13|2|Arbalète|Établi renforcé|50 bois, 40 pierres, 10 lingots de fer, 2 clous|Puissante, recharge lente
Silencieuse|16|2|Cloueuse|Établi renforcé|15 lingots de fer, 2 ressorts, 1 batterie|Utilise des clous
Silencieuse|42|3|Arc à poulies|Chaîne d'armement|30 lingots d'acier, 15 fibres de carbone, 5 polymères|Très gros dégâts, sans bruit
Silencieuse|57|3|Arc de pointe|Chaîne d'armement II|40 aciers composites, 25 fibres de carbone|Traverse les armures
Légère|24|3|Pistolet bricolé|Atelier d'armes|35 lingots de fer, 10 huiles, 30 fibres|Première arme de poing
Légère|26|3|Mitraillette bricolée|Atelier d'armes|40 lingots de fer, 10 huiles, 30 fibres|Première arme automatique
Légère|28|3|Pistolet|Atelier d'armes|1 mécanisme d'arme, 30 lingots de fer, 10 huiles|Rapide et précis
Légère|33|3|Revolver|Atelier d'armes|1 mécanisme d'arme, 40 lingots de fer, 5 polymères|6 coups très forts
Légère|37|3|Mitraillette|Chaîne d'armement|2 mécanismes d'arme, 40 lingots d'acier, 10 polymères|Cadence très élevée
Longue|21|3|Mousquet|Atelier d'armes|1 canon, 25 lingots de fer, 5 huiles, 3 planches|Première arme à feu, un seul coup
Longue|30|2|Fusil à pompe bricolé|Atelier d'armes|1 canon, 40 lingots de fer, 10 huiles, 3 planches|Dévastateur de près
Longue|31|3|Fusil d'assaut bricolé|Atelier d'armes|1 canon, 1 mécanisme d'arme, 45 lingots de fer, 10 huiles|Automatique à moyenne distance
Longue|36|3|Fusil de précision|Chaîne d'armement|1 canon, 40 lingots d'acier, 10 polymères, 2 verres|Élimine de très loin
Longue|39|3|Fusil à double canon|Chaîne d'armement|2 canons, 40 lingots d'acier, 10 polymères|Deux coups énormes
Longue|41|3|Carabine|Chaîne d'armement|1 canon, 2 mécanismes d'arme, 45 lingots d'acier, 15 polymères|Précise et rapide
Longue|43|4|Fusil à pompe|Chaîne d'armement|1 canon, 2 mécanismes d'arme, 50 lingots d'acier, 20 polymères, 10 fibres de carbone|L'arme pour tenir une porte
Longue|45|4|Fusil d'assaut|Chaîne d'armement|1 canon, 3 mécanismes d'arme, 40 lingots magnétiques, 10 polymères, 30 fibres de carbone|La meilleure arme classique
Longue|51|5|Fusil laser|Chaîne d'armement II|50 lingots magnétiques, 40 aciers composites, 5 batteries haute capacité, 3 ordinateurs|Très précis, sans balles
Longue|63|5|Fusil à pompe à énergie|Établi de pointe|80 lingots militaires, 5 noyaux thermiques, 8 ordinateurs|Traverse plusieurs zombies
Longue|70|6|Fusil d'assaut lourd|Établi de pointe|60 lingots irradiés, 40 fibres de carbone, 4 ordinateurs|Puissant et automatique
Longue|78|7|Fusil à plasma|Établi de pointe|80 lingots irradiés, 50 batteries haute capacité, 8 puces IA|L'arme la plus forte du jeu
Lourde|35|3|Lance-harpon|Chaîne d'armement|30 lingots d'acier, 10 vases noires, 5 cordes, 3 ressorts|Accroche et tire la cible
Lourde|52|5|Lance-flammes|Chaîne d'armement II|40 lingots magnétiques, 30 aciers composites, 5 carburants lourds|Brûle les groupes
Lourde|53|5|Lance-grenades|Chaîne d'armement II|75 lingots magnétiques, 40 aciers composites, 15 fibres de carbone|Explosions à distance
Lourde|54|5|Mitrailleuse rotative|Chaîne d'armement II|1 canon lourd, 80 lingots magnétiques, 40 aciers composites, 40 fibres de carbone|Puissance de feu maximale, ralentit
Lourde|65|5|Lance-roquettes|Établi de pointe|1 canon lourd, 60 lingots militaires, 25 fibres de carbone, 5 ordinateurs|Détruit même les murs
À lancer|14|1|Cocktail incendiaire|Établi|1 verre, 1 tissu, 1 huile|Enflamme une zone
À lancer|16|1|Leurre sonore|Établi renforcé|1 batterie, 1 plastique, 1 fil de cuivre|Attire les zombies ailleurs
À lancer|23|1|Fumigène|Établi renforcé|2 charbons, 1 soufre, 1 plastique|Cache le joueur
À lancer|25|2|Grenade|Atelier d'armes|10 pierres, 1 poudre|Explosion simple
À lancer|27|2|Grenade électrique|Atelier d'armes|10 pierres, 2 poudres, 2 nerfs électriques|Paralyse une zone
À lancer|48|2|Grenade givrante|Chaîne d'armement II|2 poudres, 2 givres vifs, 1 lingot d'acier|Gèle une zone
À lancer|53|3|Grenade II|Chaîne d'armement II|3 lingots magnétiques, 3 pétroles bruts, 1 poudre|Bien plus forte
À lancer|67|3|Grenade à impulsion|Établi de pointe|2 lingots militaires, 1 batterie haute capacité, 1 poudre|Éteint drones et tourelles ennemis
Infectée|30|4M|Gant électrique|Laboratoire|20 lingots de fer, 15 nerfs électriques, 5 cuirs|Décharge en chaîne
Infectée|34|6M|Scie en os|Laboratoire|30 lingots de fer, 20 os durcis, 1 moteur simple|Ne s'use presque pas
Infectée|38|8M|Arbalète à acide|Laboratoire|1 arbalète, 20 acides, 10 os durcis, 10 spores lumineuses|Fait fondre les armures
Accessoire|18|1|Lampe d'arme|Établi renforcé|5 lingots de fer, 1 verre, 1 batterie|Éclaire devant soi
Accessoire|27|2|Viseur|Atelier d'armes|10 lingots de fer, 2 verres|Meilleure visée
Accessoire|29|2|Poignée|Atelier d'armes|5 lingots de fer, 3 caoutchoucs|Moins de recul
Accessoire|32|2|Grand chargeur|Atelier d'armes|15 lingots de fer, 2 ressorts|Moitié de balles en plus
Accessoire|38|2|Silencieux|Chaîne d'armement|10 lingots d'acier, 5 polymères|Réduit le bruit
Accessoire|46|3|Lunette de précision|Chaîne d'armement|10 lingots magnétiques, 4 verres|Grossissement élevé
Effet|23|2|Effet électricité|Laboratoire|5 nerfs électriques, 4 fils de cuivre|Ajoute une paralysie
Effet|25|2|Effet feu|Laboratoire|5 huiles, 3 soufres|Ajoute des brûlures à une arme
Effet|33|2|Effet acide|Laboratoire|8 acides, 2 plastiques|Attaque les armures
Effet|47|2|Effet froid|Laboratoire|5 givres vifs, 2 lingots d'acier|Ralentit la cible
"""

# Niveau | nom | quantité | station | fabrication | utilisée par
AMMO = """
3|Flèche|10|Établi|2 bois, 2 pierres|Arc, arc triple, arbalète, arbalète fixe
6|Flèche enflammée|10|Établi|2 bois, 2 pierres, 1 charbon|Arc, arc triple, arbalète, arbalète fixe
8|Flèche acide|10|Établi|2 bois, 2 pierres, 1 acide|Arc, arc triple, arbalète, arbalète fixe
7|Bille de ferraille|20|Établi|2 ferrailles|Tourelle automatique
21|Balle grossière|20|Atelier d'armes|1 lingot de fer, 1 poudre|Mousquet, pistolet bricolé, mitraillette bricolée, fusil d'assaut bricolé
28|Balle légère|20|Atelier d'armes|1 lingot de fer, 1 cuivre, 1 poudre|Pistolet, revolver, mitraillette, tourelle automatique
30|Cartouche|10|Atelier d'armes|1 lingot de fer, 2 poudres, 1 plastique|Fusil à pompe bricolé, fusil à double canon, fusil à pompe, tourelle à pompe
35|Harpon|5|Chaîne d'armement|2 lingots d'acier, 1 corde|Lance-harpon
36|Balle de fusil|20|Chaîne d'armement|1 lingot d'acier, 2 poudres|Fusil de précision, carabine
38|Carreau à acide|10|Laboratoire|1 lingot de fer, 5 bois, 2 acides|Arbalète à acide
42|Flèche renforcée|10|Chaîne d'armement|1 lingot d'acier, 1 fibre de carbone|Arc à poulies
45|Balle d'assaut|20|Chaîne d'armement|1 lingot d'acier, 1 cuivre, 3 poudres|Fusil d'assaut
45|Réservoir d'acide|1|Chaîne d'armement|5 acides, 1 plastique|Tourelle à acide
50|Missile|10|Chaîne d'armement II|3 lingots magnétiques, 1 pétrole brut, 1 circuit avancé|Tourelle lance-missiles
51|Cartouche laser|20|Chaîne d'armement II|2 lingots magnétiques, 1 batterie haute capacité|Fusil laser
52|Réservoir de flammes|10|Chaîne d'armement II|2 pétroles bruts, 1 lingot d'acier|Lance-flammes, tourelle lance-flammes
53|Obus de lance-grenades|10|Chaîne d'armement II|2 lingots magnétiques, 3 poudres|Lance-grenades
54|Balle lourde|50|Chaîne d'armement II|1 lingot magnétique, 3 poudres|Mitrailleuse rotative, tourelle lourde
57|Flèche de pointe|10|Chaîne d'armement II|5 fibres de carbone, 2 aciers composites|Arc de pointe
63|Cartouche à énergie|10|Établi de pointe|2 lingots militaires, 1 batterie haute capacité|Fusil à pompe à énergie
65|Roquette|10|Établi de pointe|3 lingots militaires, 1 noyau thermique|Lance-roquettes, lance-roquettes de toit
70|Balle d'assaut lourde|20|Établi de pointe|10 poudres, 2 lingots irradiés|Fusil d'assaut lourd
78|Charge de plasma|20|Établi de pointe|3 lingots irradiés, 1 batterie haute capacité|Fusil à plasma
"""

# Niveau | points | nom | station | casque | haut | bas | bottes | avantage
OUTFIT = """
4|2|Récupération|Établi|1 tissu, 3 fibres|2 tissus, 7 fibres|2 tissus, 4 fibres|1 cuir, 2 fibres|Légère et peu coûteuse
12|2|Motard|Établi renforcé|5 cuirs, 2 plastiques|10 cuirs, 5 lingots de fer, 10 fibres|8 cuirs, 10 fibres|5 cuirs, 2 caoutchoucs|Résiste aux chocs et aux chutes
16|3|Pompier|Établi renforcé|5 cuirs, 1 verre|15 cuirs, 10 lingots de fer, 4 charbons|10 cuirs, 5 tissus|5 cuirs, 3 caoutchoucs|Protège du feu et de la chaleur
23|2|Renforcée|Établi renforcé|20 lingots de fer, 2 cuirs|30 lingots de fer, 10 cuirs, 5 tissus|20 lingots de fer, 5 cuirs|10 lingots de fer, 5 cuirs|Bonne protection au Marais
27|3|Isolante|Établi renforcé|15 lingots de fer, 5 caoutchoucs|30 lingots de fer, 10 caoutchoucs, 5 vases noires|20 lingots de fer, 8 caoutchoucs, 3 vases noires|10 caoutchoucs, 3 vases noires|Protège de l'électricité et de l'eau
37|3|Lourde|Chaîne d'assemblage|20 lingots d'acier, 3 cuirs|30 lingots d'acier, 15 cuirs, 3 tissus renforcés|20 lingots d'acier, 10 cuirs|10 lingots d'acier, 5 cuirs|Très résistante, mais lente
46|5|Grand froid|Chaîne d'assemblage II|20 lingots magnétiques, 5 cuirs|30 lingots magnétiques, 20 cuirs, 5 tissus renforcés, 5 givres vifs|20 lingots magnétiques, 10 cuirs, 3 tissus renforcés|10 lingots magnétiques, 10 cuirs, 2 givres vifs|Indispensable en Montagne
51|5|Composite|Chaîne d'assemblage II|20 aciers composites, 15 lingots magnétiques|30 aciers composites, 20 lingots magnétiques, 5 tissus renforcés|20 aciers composites, 15 lingots magnétiques|10 aciers composites, 10 lingots magnétiques|Aussi solide que la lourde, sans ralentir
59|5|Tactique|Chaîne d'assemblage II|25 lingots militaires, 10 aciers composites|40 lingots militaires, 15 aciers composites, 10 tissus renforcés|25 lingots militaires, 10 aciers composites|15 lingots militaires, 5 caoutchoucs|Forte protection contre les balles
70|5|Filtrante|Établi de pointe|15 lingots militaires, 6 filtres|30 lingots militaires, 4 filtres, 5 tissus renforcés|20 lingots militaires, 5 tissus renforcés|10 lingots militaires, 5 caoutchoucs|Permet de tenir dans la Zone contaminée
74|15M|Vivante|Laboratoire|20 os durcis, 5 spores lumineuses|40 os durcis, 20 nerfs électriques, 1 noyau de boss|30 os durcis, 10 nerfs électriques|20 os durcis, 10 acides|Se répare seule
76|7|Motorisée|Établi de pointe|25 lingots irradiés, 2 lentilles, 2 puces IA|40 lingots irradiés, 2 moteurs électriques, 3 puces IA|30 lingots irradiés, 2 moteurs électriques|20 lingots irradiés, 1 moteur électrique|La meilleure tenue du jeu
"""

TOOLS = """
Récolte|1|1|Hache en pierre|À la main|5 bois, 5 pierres|Bois
Récolte|1|1|Pioche en pierre|À la main|5 bois, 5 pierres|Pierre et ferraille
Récolte|11|2|Hache en fer|Établi renforcé|20 bois, 15 lingots de fer|Récolte 2 fois plus
Récolte|11|2|Pioche en fer|Établi renforcé|20 bois, 15 lingots de fer|Récolte 2 fois plus
Récolte|34|2|Hache en acier|Chaîne d'assemblage|20 lingots d'acier, 3 planches|Récolte 3 fois plus
Récolte|34|2|Pioche en acier|Chaîne d'assemblage|20 lingots d'acier, 3 planches|Récolte 3 fois plus
Récolte|44|2|Marteau-piqueur|Chaîne d'assemblage II|30 lingots magnétiques, 1 moteur électrique|Récolte 5 fois plus
Récolte|54|4|Découpeuse à plasma|Chaîne d'assemblage II|50 lingots magnétiques, 50 aciers composites, 20 batteries haute capacité, 4 ordinateurs|Coupe tout, bois et pierre
Exploration|1|1|Torche|À la main|2 bois, 2 pierres|Éclaire peu de temps
Exploration|5|2|Parachute|Établi|10 bois, 4 tissus|Freine les chutes
Exploration|15|2|Lampe frontale|Établi renforcé|20 lingots de fer, 2 verres, 1 batterie|Laisse les mains libres
Exploration|16|1|Crochets|Établi renforcé|10 lingots de fer, 5 clous|Ouvrent les serrures
Exploration|18|2|Planeur|Établi renforcé|20 tissus, 5 planches, 4 tuyaux|Descend des immeubles
Exploration|18|P|Grappin|Établi renforcé|30 fibres, 10 lingots de fer, 2 ressorts, 1 moteur simple|Invention clé du Centre-ville : monte sur les toits
Exploration|20|1|Jumelles|Établi renforcé|10 lingots de fer, 4 verres|Marque les zombies et les coffres
Exploration|40|3|Grand planeur|Chaîne d'assemblage|30 lingots d'acier, 10 tissus renforcés, 10 polymères|Vole plus loin et plus vite
Exploration|49|4|Camp mobile|Chaîne d'assemblage II|20 lingots magnétiques, 20 tissus renforcés, 2 batteries haute capacité|Établi et coffre à poser où on veut
Exploration|55|3|Aimant de récolte|Chaîne d'assemblage II|30 lingots magnétiques, 5 batteries haute capacité, 1 ordinateur|Ramasse tout seul autour du joueur
Exploration|58|3|Détecteur de métaux|Chaîne d'assemblage II|30 aciers composites, 4 ordinateurs|Trouve les coffres enterrés
Exploration|80|8|Sac à dos volant|Établi de pointe|40 lingots irradiés, 10 noyaux thermiques, 10 puces IA|Vole librement quelques secondes
Bouclier|4|2|Bouclier de fortune|Établi|20 bois, 20 pierres, 10 fibres|Encaisse à la place de la vie
Bouclier|16|2|Bouclier solide|Établi renforcé|10 lingots de fer, 5 cuirs, 2 batteries|Deux fois plus de bouclier
Bouclier|29|2|Grand bouclier|Établi renforcé|30 lingots de fer, 10 nerfs électriques, 4 batteries|Se recharge plus vite
Bouclier|43|3|Bouclier renforcé|Chaîne d'assemblage II|40 lingots d'acier, 10 circuits avancés, 10 fibres de carbone|Tient face aux gros zombies
Bouclier|55|4|Bouclier composite|Chaîne d'assemblage II|50 aciers composites, 10 batteries haute capacité|Pour la Montagne et l'armée
Bouclier|60|5|Bouclier militaire|Chaîne d'assemblage II|50 lingots militaires, 5 noyaux thermiques|Résiste aux explosions
Bouclier|71|6|Bouclier ultime|Établi de pointe|30 lingots irradiés, 5 puces IA|Le plus gros bouclier du jeu
Sac|9|1|Petit sac|Établi|5 bois, 10 fibres, 3 cuirs|10 places en plus
Sac|23|2|Sac moyen|Établi renforcé|20 bois, 50 fibres, 20 cuirs|20 places en plus
Sac|43|3|Grand sac|Chaîne d'assemblage II|10 tissus renforcés, 30 cuirs, 10 polymères|35 places en plus
Sac|57|4|Sac géant|Chaîne d'assemblage II|20 tissus renforcés, 40 cuirs, 20 fibres de carbone|50 places en plus
"""

CONS = """
Soin|4|1|Bandage|À la main|2 tissus, 2 fibres|Petit soin
Soin|12|1|Antidote|Table de soins|2 légumes, 1 acide|Annule l'infection
Soin|19|2|Trousse de soin|Table de soins|5 tissus, 2 légumes, 2 huiles|Gros soin
Soin|43|2|Stimulant|Table de soins électrique|2 nerfs électriques, 2 légumes, 1 verre|Vitesse et force pendant 1 minute
Soin|48|3|Seringue de combat|Table de soins électrique|3 spores lumineuses, 2 légumes, 1 solvant|Soigne d'un coup, même en courant
Soin|61|4|Défibrillateur|Table de soins électrique|10 lingots militaires, 2 batteries haute capacité, 1 ordinateur|Relève un coéquipier sans revenir à la base
Soin|71|3|Pilule antitoxique|Table de soins électrique|2 cristaux toxiques, 1 filtre, 2 légumes|Respirer sans masque un moment
Repas|2|1|Légumes grillés|Feu de camp|2 légumes|Rend un peu de vie
Repas|6|1|Soupe|Feu de camp|3 légumes, 1 eau|Bonus de vie
Repas|17|1|Ragoût|Marmite|3 légumes, 1 conserve, 1 eau|Bonus de vie et d'endurance
Repas|22|1|Barre énergétique|Marmite|3 graines, 1 conserve|Bonus de vitesse
Repas|41|2|Festin|Cuisinière électrique|8 légumes, 5 conserves, 2 eaux|Bonus pour toute l'équipe
Repas|47|2|Chocolat chaud|Cuisinière électrique|4 graines, 2 eaux, 1 conserve|Tient chaud en Montagne
"""

VEH = """
Véhicule|5|2|Vélo|Établi|2 roues, 5 tuyaux, 2 cordes|Silencieux, sans essence
Véhicule|14|3|Moto|Garage|2 roues, 1 châssis léger, 1 moteur simple|Très rapide ; la nuit, attire une partie des zombies
Véhicule|19|3|Quad|Garage|4 roues, 1 châssis léger, 1 moteur simple, 20 lingots de fer|Passe partout, transporte des munitions
Véhicule|24|4|Voiture|Garage|4 roues, 2 châssis légers, 1 moteur simple, 40 lingots de fer, 6 verres|Polyvalente, phares qui éblouissent
Véhicule|27|2|Barque à moteur|Garage|10 planches, 1 moteur simple, 5 vases noires|Pour les zones inondées
Véhicule|32|P|Hydroglisseur|Garage|1 châssis léger, 2 moteurs simples, 20 caoutchoucs, 15 vases noires|Invention clé du Marais : roule sur l'eau
Véhicule|36|4|Pick-up|Garage|4 roues, 1 châssis lourd, 1 moteur puissant, 40 lingots d'acier|Bon coffre ; la nuit, tourelle à l'arrière
Véhicule|40|4|Fourgon|Garage|4 roues, 1 châssis lourd, 1 moteur puissant, 60 lingots d'acier|Atelier et soins embarqués
Véhicule|45|5|Camion|Garage|6 roues, 2 châssis lourds, 1 moteur puissant, 60 lingots magnétiques|Très grand coffre, bloque une entrée
Véhicule|48|5|Chenillé|Garage|2 chenilles, 1 châssis lourd, 2 moteurs puissants, 10 givres vifs|Résiste au froid et aux mines
Véhicule|61|5|Blindé|Garage|6 roues, 2 châssis lourds, 2 moteurs puissants, 60 lingots militaires|Traverse une horde
Véhicule|72|8|Forteresse roulante|Garage|4 chenilles, 4 châssis lourds, 4 moteurs puissants, 60 lingots irradiés, 4 puces IA|Base roulante avec deux tourelles
Véhicule|79|6|Moto à énergie|Garage|2 roues, 1 châssis léger, 4 moteurs électriques, 20 lingots irradiés, 2 puces IA|Très rapide, silencieuse, sans carburant
Module|19|1|Pare-buffle|Garage|20 lingots de fer|Écrase sans abîmer le véhicule
Module|21|1|Projecteurs de toit|Garage|10 lingots de fer, 3 verres, 1 batterie|Éclaire loin
Module|25|2|Coffre supplémentaire|Garage|20 lingots de fer, 3 planches|Plus de butin
Module|26|1|Grand réservoir|Garage|20 lingots de fer, 4 tuyaux|Double l'autonomie
Module|34|2|Treuil|Garage|10 lingots d'acier, 3 cordes, 2 engrenages|Sort des endroits bloqués
Module|37|3|Blindage|Garage|40 lingots d'acier|Double la résistance
Module|42|4|Tourelle embarquée|Garage|1 canon, 30 lingots d'acier, 3 circuits avancés|Tire en roulant
Module|46|2|Pneus cloutés|Garage|15 caoutchoucs, 30 clous|Ne glisse plus sur la glace
Module|49|3|Turbo|Garage|20 lingots magnétiques, 4 engrenages, 3 essences|Accélération courte
Module|55|4|Lance-flammes de capot|Garage|30 aciers composites, 5 carburants lourds|Nettoie la route
Module|69|5|Lance-roquettes de toit|Garage|1 canon lourd, 30 lingots militaires, 2 ordinateurs|Ouvre un passage dans une horde
"""

# pièce | multiplicateur de matériau
PIECES = [("Fondation", 6), ("Sol", 3), ("Mur", 4), ("Demi-mur", 2), ("Mur avec porte", 4), ("Mur avec fenêtre", 4), ("Escalier", 5), ("Toit", 4), ("Pilier", 2), ("Clôture", 2)]
# Matériau | matériau utilisé | niveau | points de vie d'un mur | points de technologie
TIERS = [("Bois", "bois", 2, 200, 2), ("Pierre", "pierres", 15, 600, 3), ("Métal", "lingots de fer", 30, 1200, 4), ("Acier", "lingots d'acier", 45, 2200, 4), ("Blindé", "lingots militaires", 62, 4000, 5)]

# Points de technologie : ce que le joueur a au départ, puis ce qu'il gagne à chaque niveau.
POINTS_DEPART = 8
def points_niveau(niv): return 5 if niv < 20 else 8 if niv < 34 else 12
def points_gagnes(niv): return POINTS_DEPART + sum(points_niveau(n) for n in range(2, niv + 1))
def points_composant(niv): return 1 if niv < 20 else 2 if niv < 58 else 3
def points_munition(niv): return 1 if niv < 65 else 2

# Courant : Nom | + ce qu'il produit, - ce qu'il consomme | ce qu'il fait tout seul
COURANT = """
Générateur à manivelle|+5|Il faut tourner la manivelle pour le recharger
Générateur à essence|+20|Brûle 1 essence toutes les 5 minutes
Générateur à charbon|+30|Brûle 2 charbons par minute
Batterie de stockage|0|Se charge avec le courant en trop, puis rend 30 pendant toute une nuit
Panneau solaire|+15|Le jour seulement, sans carburant
Éolienne|+30|Jour et nuit, double pendant un orage
Grand générateur|+150|Brûle 1 essence par minute, ou 1 carburant lourd toutes les 5 minutes
Générateur à noyau|+600|Aucun carburant
Potager|0|Donne 4 légumes toutes les 5 minutes
Grand potager|0|Donne 8 légumes toutes les 5 minutes
Serre|-3|Donne 15 légumes toutes les 5 minutes
Ferme automatique|-20|Donne 40 légumes et 10 graines toutes les 5 minutes
Camp de bûcherons|0|Donne 5 bois par minute
Carrière de pierre|0|Donne 5 pierres par minute
Collecteur d'eau|0|Donne 1 eau par minute, 3 quand il pleut
Pompe à eau|-3|Donne 6 eaux par minute
Mine de ferraille|0|Donne 3 ferrailles par minute
Mine de charbon|0|Donne 5 charbons par minute
Mine de soufre|0|Donne 4 soufres par minute
Foreuse|-15|Donne 9 ferrailles et 4 cuivres par minute
Extracteur profond|-60|Donne 30 ferrailles, 15 charbons, 10 cuivres et 10 soufres par minute
Foreuse chauffante|-60|Perce la glace pendant qu'on la défend
Pompe à pétrole|-20|Donne 3 pétroles bruts par minute, sur un gisement
Derrick|-50|Donne 9 pétroles bruts par minute, sur un gisement
Raffinerie|-20|Une fois par minute : 2 pétroles bruts donnent 1 essence, 2 plastiques ou 2 huiles
Raffinerie avancée|-60|Fait 2 carburants lourds par minute, et double le reste
Broyeur|0|Rend la moitié des matériaux d'un objet
Chaîne d'assemblage|-10|Fabrique en boucle le composant choisi
Chaîne d'assemblage II|-25|Fabrique en boucle, deux fois plus vite
Chaîne d'armement|-10|Fabrique en boucle la munition choisie
Chaîne d'armement II|-25|Fabrique en boucle, deux fois plus vite
Cuisinière électrique|-10|Prépare les repas avec ce qu'il y a dans le réfrigérateur
Table de soins électrique|-10|Fabrique les soins en boucle
Four électrique|-30|Fond 12 lingots par minute avec ce qu'il y a dans les coffres
Four géant|-80|Fond 30 lingots par minute
Établi de pointe|-40|Fabrique 4 fois plus vite que l'établi
Tapis roulant|-1|Transporte les objets d'une machine à l'autre
Réfrigérateur|-5|
Lampe|-1|
Plafonnier|-2|
Aquarium|-1|
Borne musicale|-2|
Enseigne lumineuse|-2|
Chauffage électrique|-10|
Infirmerie de pointe|-20|Soigne toute la base
Purificateur d'air|-120|
Barbelés électriques|-3|
Lames tournantes|-6|
Mur électrifié|-8|
Mur aimanté|-10|
Plaque électrique|-4|
Sas blindé|-5|
Portail militaire|-5|
Tourelle automatique niv. 1|0|Tire toute seule sur sa petite batterie
Tourelle automatique niv. 2|-4|Tire toute seule
Tourelle automatique niv. 3|-6|Tire toute seule
Aimant géant|-60|
Tourelle à pompe|-6|Tire toute seule
Tourelle à acide|-6|Tire toute seule
Tourelle lance-missiles|-15|Tire toute seule
Tourelle lance-flammes|-10|Tire toute seule
Tourelle givrante|-15|Souffle toute seule
Tourelle lourde|-20|Tire toute seule
Canon à impulsion|-100|
Tourelle laser|-80|Tire toute seule
Projecteur|-3|
Sirène leurre|-3|
Ventilateur|-5|
Robot de réparation|-15|Répare tout seul
Drone de surveillance|-10|
Champ de force|-200|
"""
