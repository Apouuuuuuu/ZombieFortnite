# -*- coding: utf-8 -*-
# Ordre des niveaux et logique des recettes inspirés de l'arbre de technologies de Palworld, sans pals.
# Niveau mini | nom | pluriel | où
RAW = """
1|bois|bois|Arbres, meubles, palettes
1|pierre|pierres|Rochers, ruines
1|fibre|fibres|Buissons, hautes herbes
1|viande|viandes|Animaux
1|os|os|Animaux, vieux squelettes, zombies
1|tissu|tissus|Maisons, magasins, zombies
1|cuir|cuirs|Canapés, magasins, animaux
10|ferraille|ferrailles|Voitures, poubelles, chantiers
8|charbon|charbons|Cheminées, mines
25|cuivre|cuivres|Fils arrachés, chantiers, mines
20|soufre|soufres|Mines, grottes
20|plastique|plastiques|Magasins, bureaux, puis raffinerie
12|verre|verres|Fenêtres, bouteilles
11|caoutchouc|caoutchoucs|Pneus, garages
1|eau|eaux|Rivières, puits, collecteur d'eau
1|graine|graines|Jardins, fermes
1|légume|légumes|Potager, jardins
14|conserve|conserves|Cuisines, supermarchés
26|clé USB|clés USB|Bureaux, école, employés de bureau zombies
26|batterie|batteries|Voitures, garages
13|ressort|ressorts|Matelas, garages
11|tuyau|tuyaux|Salles de bain, chantiers
18|huile|huiles|Garages, cuisines, gros zombies
8|acide|acides|Zombies cracheurs
8|spore lumineuse|spores lumineuses|Zombies tués la nuit
8|noyau de boss|noyaux de boss|Un par boss battu
14|os durci|os durcis|Zombies démolisseurs
26|nerf électrique|nerfs électriques|Zombies conducteurs
20|vase noire|vases noires|Marais
34|acier magnétique|aciers magnétiques|Port industriel
34|pétrole brut|pétroles bruts|Barils du Port, puis pompe à pétrole
46|givre vif|givres vifs|Montagne gelée
58|alliage militaire|alliages militaires|Zone militaire
70|cristal toxique|cristaux toxiques|Zone contaminée
"""

# Niveau | nom | pluriel | quantité | station | fabrication | remarque
COMP = """
4|corde|cordes|1|Établi|5 fibres|
10|lingot de fer|lingots de fer|1|Forge|2 ferrailles|
11|clou|clous|5|Établi|1 lingot de fer|Sert aussi de munition à la cloueuse
11|planche|planches|1|Établi|10 bois, 5 fibres, 1 clou|
12|roue|roues|1|Établi|3 caoutchoucs, 1 lingot de fer|Se récupère aussi sur les épaves
15|engrenage|engrenages|2|Forge|2 lingots de fer|
16|ciment|ciments|10|Établi renforcé|20 pierres, 2 eaux, 1 charbon|
20|canon|canons|1|Établi|2 tuyaux, 4 lingots de fer, 1 ressort|
20|poudre|poudres|1|Établi renforcé|2 charbons, 1 soufre|
22|mécanisme d'arme|mécanismes d'arme|1|Atelier d'armes|5 lingots de fer, 2 ressorts, 2 engrenages|
23|moteur simple|moteurs simples|1|Garage|10 lingots de fer, 4 engrenages, 2 huiles|Se récupère aussi sur les épaves
23|châssis léger|châssis légers|1|Garage|10 lingots de fer, 6 tuyaux|
26|explosif|explosifs|1|Atelier d'armes|4 poudres, 1 lingot de fer, 1 corde|
27|fil de cuivre|fils de cuivre|3|Forge|2 cuivres|
31|carte mère|cartes mères|1|Établi|5 clés USB|
35|polymère|polymères|1|Chaîne d'assemblage|2 huiles, 1 soufre|
35|lingot d'acier|lingots d'acier|1|Forge à acier|2 ferrailles, 2 charbons|
38|fibre de carbone|fibres de carbone|1|Chaîne d'assemblage|5 charbons, 1 huile|
38|circuit avancé|circuits avancés|1|Chaîne d'assemblage|2 cartes mères, 4 fils de cuivre, 1 polymère|
39|moteur puissant|moteurs puissants|1|Garage|1 moteur simple, 15 lingots d'acier, 4 huiles, 1 circuit avancé|
40|tissu renforcé|tissus renforcés|1|Chaîne d'assemblage|10 tissus, 1 cuir|
40|châssis lourd|châssis lourds|1|Garage|20 lingots d'acier, 8 tuyaux|
42|solvant|solvants|1|Table de soins|3 acides, 1 huile|
44|lingot magnétique|lingots magnétiques|1|Four électrique|2 aciers magnétiques, 2 charbons, 1 lingot d'acier|
44|moteur électrique|moteurs électriques|1|Chaîne d'assemblage|2 aciers magnétiques, 6 fils de cuivre, 5 lingots d'acier|
47|essence|essences|1|Raffinerie|2 pétroles bruts|Se trouve aussi dans les voitures dès le début
49|batterie haute capacité|batteries haute capacité|1|Chaîne d'assemblage|1 nerf électrique, 1 lingot d'acier, 1 fibre de carbone|
50|acier composite|aciers composites|1|Four électrique|5 ferrailles, 2 pétroles bruts|
50|ordinateur|ordinateurs|1|Chaîne d'assemblage II|3 aciers composites, 2 circuits avancés, 2 batteries haute capacité, 2 fibres de carbone|
55|chenille|chenilles|1|Garage|20 caoutchoucs, 10 lingots d'acier|
56|filtre|filtres|1|Table de soins électrique|4 charbons, 2 tissus renforcés|
59|carburant lourd|carburants lourds|1|Raffinerie avancée|4 pétroles bruts, 1 charbon|
59|canon lourd|canons lourds|1|Atelier d'armes|1 canon, 15 lingots magnétiques, 5 aciers composites|
60|lingot militaire|lingots militaires|1|Four géant|2 alliages militaires, 1 acier composite|
64|noyau thermique|noyaux thermiques|1|Four géant|8 charbons, 2 carburants lourds, 2 lingots militaires|
70|lingot irradié|lingots irradiés|1|Four géant|2 cristaux toxiques, 1 lingot militaire|
72|lentille|lentilles|1|Établi de pointe|4 verres, 2 cristaux toxiques|
73|puce IA|puces IA|1|Établi de pointe|4 lingots irradiés, 2 ordinateurs, 1 noyau thermique|
"""

# Type | Niveau | Points | Nom | station | fabrication | rôle     (points : nombre, P = plan, xM = points de mutation)
BASE = """
Fabrication|1|1|Établi|À la main|5 bois|Fabrique les premiers objets
Fabrication|2|1|Établi de réparation|À la main|10 bois, 10 pierres|Répare outils, armes et tenues
Fabrication|2|1|Feu de camp|À la main|10 bois|Première cuisson et un peu de lumière
Fabrication|10|3|Forge|Établi|40 pierres, 20 bois, 5 charbons|Fond la ferraille en lingots
Fabrication|11|3|Établi renforcé|Établi|20 bois, 10 clous, 8 lingots de fer|Ouvre presque tout le milieu de jeu
Fabrication|12|2|Table de soins|Établi renforcé|30 bois, 5 clous, 3 verres|Fabrique soins, antidotes et produits
Fabrication|13|2|Broyeur|Établi|50 bois, 20 pierres, 5 lingots de fer|Casse les objets en matériaux
Fabrication|18|2|Marmite|Établi renforcé|15 lingots de fer, 5 bois, 3 charbons|De vrais repas avec des bonus
Fabrication|18|3|Atelier d'armes|Établi renforcé|15 lingots de fer, 15 planches, 10 clous|Fabrique et améliore les armes à feu
Fabrication|22|3|Garage|Établi renforcé|30 bois, 20 lingots de fer, 10 clous|Construit, répare et équipe les véhicules
Fabrication|26|3|Laboratoire|Établi renforcé|30 lingots de fer, 10 verres, 5 huiles|Effets d'armes et objets infectés
Fabrication|32|3|Chaîne d'assemblage|Établi renforcé|50 lingots de fer, 20 clous, 10 ciments, 5 planches|Fabrique les composants en série
Fabrication|35|4|Forge à acier|Établi renforcé|100 pierres, 30 ciments, 15 charbons|Produit l'acier
Fabrication|37|3|Chaîne d'armement|Établi renforcé|50 lingots de fer, 20 planches, 20 clous, 10 huiles|Fabrique munitions et explosifs en série
Fabrication|43|5|Chaîne d'assemblage II|Chaîne d'assemblage|100 lingots d'acier, 30 ciments, 10 circuits avancés, 5 solvants|Deux fois plus rapide, ouvre l'ordinateur
Fabrication|44|5|Four électrique|Chaîne d'assemblage II|50 lingots d'acier, 20 polymères, 5 circuits avancés|Fond tout sans charbon à surveiller
Fabrication|45|3|Table de soins électrique|Chaîne d'assemblage|40 lingots d'acier, 10 circuits avancés, 10 fibres de carbone|Soins forts et filtres
Fabrication|46|3|Cuisinière électrique|Chaîne d'assemblage|30 lingots d'acier, 5 circuits avancés|Cuisine toute seule
Fabrication|47|4|Raffinerie|Chaîne d'assemblage|40 lingots d'acier, 10 tuyaux, 5 circuits avancés|Transforme le pétrole
Fabrication|55|5|Chaîne d'armement II|Chaîne d'assemblage II|100 lingots d'acier, 10 circuits avancés, 5 batteries haute capacité, 5 solvants|Armes et munitions de fin de jeu
Fabrication|58|5|Raffinerie avancée|Chaîne d'assemblage II|80 lingots magnétiques, 20 aciers composites, 2 ordinateurs|Carburant lourd et production doublée
Fabrication|60|5|Four géant|Chaîne d'assemblage II|100 aciers composites, 50 polymères, 6 ordinateurs|Fond les métaux militaires
Fabrication|65|5|Établi de pointe|Chaîne d'assemblage II|50 lingots militaires, 10 ordinateurs, 10 batteries haute capacité|La dernière station
Énergie|28|1|Générateur à manivelle|Établi renforcé|5 planches, 5 nerfs électriques, 4 fils de cuivre|Un peu de courant sans essence
Énergie|29|3|Générateur à essence|Établi renforcé|50 lingots de fer, 10 nerfs électriques, 6 fils de cuivre|Le vrai courant de la base
Énergie|34|3|Générateur à charbon|Établi renforcé|50 lingots de fer, 20 ciments, 6 fils de cuivre|Économise l'essence
Énergie|43|2|Batterie de stockage|Chaîne d'assemblage|50 lingots de fer, 10 batteries, 5 solvants|Garde le courant pour la nuit
Énergie|46|3|Panneau solaire|Chaîne d'assemblage|20 lingots d'acier, 15 verres, 4 circuits avancés|Courant gratuit le jour
Énergie|53|3|Éolienne|Chaîne d'assemblage II|40 lingots d'acier, 2 moteurs électriques, 5 circuits avancés|Courant jour et nuit
Énergie|58|4|Grand générateur|Chaîne d'assemblage II|100 lingots magnétiques, 40 nerfs électriques, 2 moteurs puissants|Alimente le pétrole et la grosse industrie
Énergie|77|8|Générateur à noyau|Établi de pointe|60 lingots irradiés, 3 noyaux de boss, 5 puces IA|Courant sans fin et sans carburant
Production|5|2|Potager|À la main|10 bois, 10 pierres, 3 graines|Fait pousser des légumes
Production|7|2|Camp de bûcherons|Établi|50 bois, 20 pierres, 5 cordes|Donne du bois tout seul
Production|7|2|Carrière de pierre|Établi|50 pierres, 20 bois, 5 cordes|Donne de la pierre toute seule
Production|8|2|Collecteur d'eau|Établi|20 bois, 4 cuirs, 3 cordes|Donne un peu d'eau en continu
Production|25|3|Mine de ferraille|Établi renforcé|50 pierres, 25 lingots de fer, 4 engrenages|Donne de la ferraille toute seule
Production|30|2|Pompe à eau|Établi renforcé|40 lingots de fer, 8 tuyaux, 1 moteur simple|Beaucoup d'eau
Production|37|2|Serre|Établi renforcé|30 bois, 20 verres, 6 graines|Légumes par tous les temps
Production|37|2|Tapis roulant|Chaîne d'assemblage|10 lingots de fer, 4 caoutchoucs, 2 engrenages|Relie les machines
Production|41|4|Mine de charbon|Chaîne d'assemblage|70 pierres, 50 charbons, 20 lingots d'acier|Donne du charbon tout seul
Production|48|4|Pompe à pétrole|Chaîne d'assemblage|60 lingots d'acier, 10 circuits avancés, 2 moteurs électriques|Sort le pétrole du sol
Production|51|4|Foreuse|Chaîne d'assemblage|50 lingots d'acier, 100 pierres, 2 moteurs simples|Trois fois plus de ferraille et de cuivre
Production|54|4|Mine de soufre|Chaîne d'assemblage II|70 pierres, 50 soufres, 30 lingots d'acier|Donne du soufre tout seul
Production|57|4|Derrick|Chaîne d'assemblage II|100 lingots magnétiques, 20 circuits avancés, 10 batteries haute capacité|Trois fois plus de pétrole
Production|68|5|Extracteur profond|Établi de pointe|60 lingots militaires, 4 moteurs électriques, 2 noyaux thermiques|Tous les minerais, très vite
Production|78|7|Duplicateur|Établi de pointe|60 lingots irradiés, 8 puces IA, 4 noyaux thermiques|Copie un matériau
Production|79|4|Ferme automatique|Établi de pointe|40 lingots irradiés, 20 graines, 4 puces IA|Nourriture sans rien faire
Stockage|3|1|Coffre en bois|À la main|15 bois, 5 pierres|Premier rangement
Stockage|14|2|Coffre en métal|Établi renforcé|10 bois, 5 lingots de fer|Deux fois plus de place
Stockage|31|2|Armurerie|Atelier d'armes|20 lingots de fer, 5 planches, 10 clous|Recharge les tourelles proches
Stockage|43|2|Réfrigérateur|Chaîne d'assemblage|50 lingots d'acier, 20 polymères, 5 circuits avancés|Les repas ne pourrissent plus
Stockage|49|2|Citerne|Chaîne d'assemblage|30 lingots d'acier, 6 tuyaux, 4 caoutchoucs|Garde pétrole, essence et eau
Stockage|51|3|Coffre en acier|Chaîne d'assemblage|10 lingots d'acier, 10 clous, 10 bois|Quatre fois plus de place
Stockage|64|4|Coffre blindé|Four géant|20 lingots militaires, 20 fibres de carbone, 2 ordinateurs|Rien n'est perdu si la base tombe
Stockage|75|5|Coffre quantique|Établi de pointe|40 lingots irradiés, 4 puces IA|Le même contenu dans toutes les bases
Vie|4|1|Lit|À la main|20 bois, 5 fibres, 2 tissus|Point de retour après une mort
Vie|9|1|Cloche d'alarme|Établi|10 bois, 5 pierres, 2 cordes|Sonne quand des zombies approchent
Vie|21|1|Table de cartes|Établi renforcé|10 planches, 5 clous, 3 tissus|Montre lieux et gisements
Vie|26|2|Infirmerie|Établi renforcé|20 tissus, 10 planches, 15 clous|Soigne autour d'elle
Vie|29|2|Bon lit|Établi renforcé|50 bois, 10 tissus, 10 clous|Bonus après une nuit de sommeil
Vie|32|2|Radio|Établi renforcé|10 lingots de fer, 1 carte mère, 1 batterie|Annonce les hordes et les survivants
Vie|33|2|Lits superposés|Établi renforcé|40 bois, 15 tissus, 15 clous|Loge 2 survivants
Vie|36|2|Salle d'entraînement|Établi renforcé|40 bois, 20 lingots de fer, 10 caoutchoucs|Rend les survivants plus forts la nuit
Vie|47|3|Chauffage électrique|Chaîne d'assemblage|30 lingots d'acier, 10 circuits avancés|Protège du grand froid
Vie|71|5|Centre de commande|Établi de pointe|40 lingots militaires, 6 ordinateurs|Toute la base sur un écran
Vie|76|4|Infirmerie de pointe|Établi de pointe|50 lingots irradiés, 10 ordinateurs, 10 filtres|Soigne toute la base
Décoration|6|1|Torche murale|Établi|5 bois, 2 pierres|Lumière sans courant
Décoration|10|1|Canapé|Établi|20 bois, 6 cuirs|Petit bonus de repos
Décoration|16|1|Socle à trophée|Établi|20 bois, 5 lingots de fer|Expose le trophée d'un boss
Décoration|27|1|Pots de peinture|Établi renforcé|2 plastiques, 1 huile|Couleurs pour murs et véhicules
Décoration|29|1|Lampe|Établi renforcé|10 lingots de fer, 3 clous, 2 verres|Éclaire la base
Décoration|57|1|Enseigne lumineuse|Chaîne d'assemblage II|20 lingots d'acier, 5 verres, 2 circuits avancés|Texte ou symbole visible de loin
Décoration|65|2|Écran géant|Chaîne d'assemblage II|20 aciers composites, 10 verres, 1 ordinateur|Affiche les scores de l'équipe
Décoration|69|2|Piscine|Établi de pointe|50 ciments, 30 eaux, 10 verres|Repose toute l'équipe
Décoration|80|5|Monument|Établi de pointe|100 ciments, 50 lingots irradiés, 1 noyau de boss|Récompense du dernier niveau
"""

DEF = """
Mur|8|1|Sacs de sable|Établi|10 pierres, 4 tissus|Abri pour tirer
Mur|9|1|Barricade en bois|Établi|10 bois|Premier mur contre les hordes
Mur|12|1|Barbelés|Établi|3 lingots de fer, 2 bois|Ralentissent
Mur|16|2|Filet tombant|Établi renforcé|10 cordes, 10 bois, 5 clous|Bloque un petit groupe
Mur|19|2|Barricade en pierre|Établi renforcé|10 pierres, 1 ciment|Bien plus solide que le bois
Mur|21|2|Chaudron d'huile|Établi renforcé|15 lingots de fer, 5 huiles, 10 bois|Se verse du haut du mur
Mur|34|2|Barricade en métal|Établi renforcé|10 lingots de fer, 1 ciment|Résiste aux démolisseurs
Mur|36|2|Barbelés électriques|Établi renforcé|10 lingots de fer, 3 nerfs électriques|Blessent et ralentissent
Mur|44|3|Lames tournantes|Chaîne d'assemblage|20 lingots d'acier, 4 engrenages, 1 moteur simple|Coupent tout ce qui approche
Mur|50|4|Mur électrifié|Chaîne d'assemblage|20 lingots d'acier, 10 nerfs électriques, 4 circuits avancés|Repousse ceux qui grimpent
Mur|51|4|Mur aimanté|Chaîne d'assemblage II|20 lingots magnétiques, 6 fils de cuivre|Colle les zombies en armure
Mur|67|5|Barricade blindée|Établi de pointe|10 lingots militaires, 5 ciments|Tient face aux géants
Mur|75|5|Mur laser|Établi de pointe|30 lingots irradiés, 3 lentilles|Coupe ce qui le traverse
Mur|77|5|Barricade irradiée|Établi de pointe|15 lingots irradiés, 10 ciments|Brûle ceux qui la frappent
Au sol|7|1|Pics en bois|Établi|10 bois, 5 pierres|Blessent et s'usent
Au sol|9|2|Douve de pieux|Établi|40 bois, 10 pierres|Fossé rempli de pieux
Au sol|14|1|Piège à ours|Établi|5 lingots de fer, 1 ressort|Bloque un zombie
Au sol|15|1|Chausse-trappes|Établi renforcé|5 lingots de fer|Ralentissent et blessent
Au sol|20|2|Fosse|Établi renforcé|20 bois, 5 cordes|Fait tomber les zombies normaux
Au sol|34|2|Mine|Atelier d'armes|5 lingots de fer, 1 explosif|Explose une fois
Au sol|41|2|Mine électrique|Chaîne d'armement|5 lingots de fer, 2 nerfs électriques, 1 explosif|Paralyse un groupe
Au sol|48|2|Mine à acide|Chaîne d'armement|5 lingots de fer, 3 acides, 1 explosif|Fait fondre les armures
Au sol|49|3|Plaque électrique|Chaîne d'assemblage|20 lingots d'acier, 5 nerfs électriques, 2 circuits avancés|Paralyse sans s'user
Au sol|56|2|Mine gelante|Chaîne d'armement II|5 lingots d'acier, 3 givres vifs, 1 explosif|Gèle un groupe
Au sol|67|3|Mine à fragmentation|Chaîne d'armement II|5 lingots militaires, 20 clous, 2 explosifs|Touche une grande zone
Au sol|76|4|Mine à plasma|Établi de pointe|5 lingots irradiés, 1 noyau thermique|Creuse un trou dans la horde
Porte|5|1|Porte en bois|À la main|10 bois|Résistance faible
Porte|21|2|Porte en pierre|Établi renforcé|10 pierres, 1 ciment|Résistance moyenne
Porte|36|2|Porte en métal|Établi renforcé|10 lingots de fer, 1 ciment|Bonne résistance
Porte|42|3|Herse|Chaîne d'assemblage|15 lingots d'acier, 2 engrenages, 2 cordes|Tombe sur les zombies
Porte|57|4|Sas blindé|Chaîne d'assemblage II|30 lingots magnétiques, 1 moteur électrique, 2 circuits avancés|Ouverture automatique
Porte|72|5|Portail militaire|Établi de pointe|30 lingots militaires, 2 moteurs électriques|Laisse passer un camion
Porte|76|5|Porte à énergie|Établi de pointe|30 lingots irradiés, 1 lentille, 1 puce IA|S'ouvre seulement pour l'équipe
Tourelle|19|3|Catapulte|Établi renforcé|80 bois, 10 lingots de fer, 10 cordes|Lance des rochers
Tourelle|20|2|Arbalète fixe|Établi renforcé|10 lingots de fer, 3 planches, 15 pierres, 5 clous|Tire toute seule, sans courant
Tourelle|28|3|Canon de rempart|Atelier d'armes|2 canons, 40 lingots de fer, 10 planches|Le premier gros canon
Tourelle|32|4|Tourelle automatique niv. 1|Établi renforcé|1 carte mère, 1 canon, 20 lingots de fer|Tire toute seule
Tourelle|39|3|Tourelle automatique niv. 2|Chaîne d'assemblage|2 cartes mères, 20 lingots de fer|Amélioration : portée
Tourelle|50|4|Tourelle automatique niv. 3|Chaîne d'assemblage|2 cartes mères, 30 lingots d'acier|Amélioration : cadence (5 cartes mères au total)
Tourelle|52|4|Tourelle à pompe|Chaîne d'armement|1 canon, 30 lingots d'acier, 3 circuits avancés|Très forte de près
Tourelle|53|4|Tourelle à acide|Chaîne d'armement|30 lingots d'acier, 10 acides, 5 solvants, 3 circuits avancés|Fait fondre les armures
Tourelle|60|4|Tourelle lance-flammes|Chaîne d'armement II|40 lingots magnétiques, 10 aciers composites, 5 carburants lourds|Brûle les groupes
Tourelle|61|4|Tourelle lance-missiles|Chaîne d'armement II|100 lingots d'acier, 20 circuits avancés, 50 ciments, 20 clous|Explosions sur les hordes
Tourelle|61|5|Tourelle givrante|Chaîne d'armement II|40 lingots magnétiques, 20 givres vifs, 1 ordinateur|Ralentit tout un groupe
Tourelle|64|5|Tourelle mitrailleuse|Chaîne d'armement II|1 canon lourd, 40 lingots militaires, 2 moteurs électriques|Vide un chargeur par seconde
Tourelle|66|5|Tourelle lourde|Chaîne d'armement II|1 canon lourd, 40 lingots militaires, 2 ordinateurs|Contre les géants
Tourelle|72|6|Nid de drones|Établi de pointe|50 lingots militaires, 4 moteurs électriques, 6 ordinateurs|Trois drones gardent la base
Tourelle|73|6|Tourelle tesla|Établi de pointe|50 lingots militaires, 15 batteries haute capacité, 2 ordinateurs|Éclairs en chaîne
Tourelle|77|7|Tourelle laser|Établi de pointe|50 lingots irradiés, 4 lentilles, 4 puces IA|Sans munitions, gros besoin de courant
Tourelle|80|7|Tourelle à plasma|Établi de pointe|70 lingots irradiés, 5 noyaux thermiques, 5 puces IA|La plus forte des tourelles
Soutien|13|2|Tour de guet|Établi renforcé|60 bois, 20 clous, 3 cordes|Position de tir en hauteur
Soutien|37|2|Projecteur|Établi renforcé|20 lingots de fer, 3 verres, 4 fils de cuivre|Éclaire et ralentit certains zombies
Soutien|37|2|Sirène leurre|Chaîne d'assemblage|20 lingots de fer, 1 carte mère, 4 fils de cuivre|Attire la horde où on veut
Soutien|45|2|Ventilateur|Chaîne d'assemblage|20 lingots d'acier, 1 moteur simple|Repousse les zombies légers
Soutien|62|5|Robot de réparation|Chaîne d'assemblage II|30 aciers composites, 2 moteurs électriques, 2 ordinateurs|Répare pendant les sièges
Soutien|68|5|Drone de surveillance|Établi de pointe|30 lingots militaires, 1 moteur électrique, 2 ordinateurs|Voit la horde avant tout le monde
Soutien|78|8|Champ de force|Établi de pointe|80 lingots irradiés, 6 lentilles, 6 puces IA|Bouclier autour de la base
"""

WEAP = """
Mêlée|1|1|Batte|À la main|5 bois|Arme de départ
Mêlée|2|1|Couteau en silex|À la main|2 bois, 4 pierres, 2 fibres|Rapide, pour les zombies seuls
Mêlée|3|2|Lance en pierre|Établi|18 bois, 6 pierres|Garde les zombies à distance
Mêlée|5|1|Massue en os|Établi|10 bois, 6 os|Lente mais lourde
Mêlée|8|2|Lance en os|Établi|15 bois, 8 os, 2 cordes|Plus forte que celle en pierre
Mêlée|11|1|Batte cloutée|Établi|30 bois, 5 clous|Fait saigner
Mêlée|12|2|Poings cloutés|Établi renforcé|5 cuirs, 10 clous|Coups très rapides
Mêlée|13|2|Machette|Établi renforcé|20 bois, 5 lingots de fer, 5 pierres|Très rapide
Mêlée|15|2|Faux|Établi renforcé|20 bois, 8 lingots de fer|Fauche large
Mêlée|16|2|Lance en métal|Établi renforcé|27 bois, 10 lingots de fer|Plus forte et plus solide
Mêlée|17|2|Fléau d'armes|Établi renforcé|10 bois, 15 lingots de fer, 2 cordes|Passe par-dessus les protections
Mêlée|18|2|Hache de pompier|Établi renforcé|15 lingots de fer, 2 planches|Casse aussi les portes
Mêlée|19|2|Épée courte|Établi renforcé|12 lingots de fer, 2 cuirs|Équilibrée
Mêlée|22|3|Hallebarde|Établi renforcé|25 bois, 20 lingots de fer|Longue portée
Mêlée|28|3|Épée à deux mains|Atelier d'armes|40 lingots de fer, 5 cuirs|Énormes dégâts
Mêlée|31|2|Matraque électrique|Atelier d'armes|20 lingots de fer, 10 nerfs électriques|Paralyse au contact
Mêlée|35|2|Masse|Atelier d'armes|30 lingots de fer, 3 planches|Renverse les gros zombies
Mêlée|35|3|Batte électrique|Atelier d'armes|20 bois, 10 lingots de fer, 1 batterie, 3 nerfs électriques|Paralyse en frappant
Mêlée|42|3|Machette chauffante|Chaîne d'armement|20 lingots d'acier, 2 batteries, 4 fils de cuivre|Brûle en coupant
Mêlée|45|3|Tronçonneuse|Atelier d'armes|25 lingots d'acier, 1 moteur simple, 3 huiles|Dégâts continus, bruyante
Mêlée|49|4|Marteau pneumatique|Chaîne d'armement|40 lingots d'acier, 1 moteur électrique, 4 tuyaux|Projette les zombies
Mêlée|54|3|Katana|Chaîne d'armement|30 lingots magnétiques, 5 tissus renforcés|Rapide et tranchant
Mêlée|57|4|Épée-tronçonneuse|Chaîne d'armement II|40 lingots magnétiques, 1 moteur puissant, 10 aciers composites|Coupe sans s'arrêter
Mêlée|60|3|Pic à glace|Chaîne d'armement II|30 lingots magnétiques, 15 givres vifs|Gèle la cible
Mêlée|66|5|Fouet électrique|Chaîne d'armement II|20 lingots militaires, 10 nerfs électriques, 3 batteries haute capacité|Frappe à cinq mètres
Mêlée|67|5|Marteau à impact|Chaîne d'armement II|40 lingots militaires, 2 noyaux thermiques|Onde de choc
Mêlée|68|5|Lance thermique|Établi de pointe|35 lingots militaires, 3 noyaux thermiques|Perce le blindage
Mêlée|74|5|Gantelets thermiques|Établi de pointe|30 lingots militaires, 4 noyaux thermiques|Brûlent et repoussent
Mêlée|75|6|Hache à plasma|Établi de pointe|45 lingots irradiés, 2 puces IA|Coupe zombies et arbres
Mêlée|76|6|Lame à énergie|Établi de pointe|50 lingots irradiés, 30 batteries haute capacité, 3 puces IA|La meilleure arme de mêlée
Mêlée|79|7|Double lame à énergie|Établi de pointe|60 lingots irradiés, 4 lentilles, 4 puces IA|Touche tout autour
Silencieuse|2|1|Fronde|À la main|8 pierres, 2 fibres|La première arme à distance
Silencieuse|3|1|Arc|Établi|30 bois, 15 fibres, 5 pierres|N'attire personne
Silencieuse|6|2|Sarbacane|Établi|6 bois, 4 os, 3 fibres|Endort la cible
Silencieuse|14|2|Arbalète|Établi renforcé|50 bois, 40 pierres, 10 lingots de fer, 2 clous|Puissante, recharge lente
Silencieuse|14|2|Arc long|Établi|40 bois, 20 fibres, 5 os|Tire plus loin que l'arc
Silencieuse|15|2|Arc triple|Établi|40 bois, 20 fibres, 5 lingots de fer|Trois flèches à la fois
Silencieuse|21|3|Arbalète à répétition|Établi renforcé|40 bois, 20 lingots de fer, 4 engrenages|Cinq flèches sans recharger
Silencieuse|33|2|Cloueuse|Établi renforcé|15 lingots de fer, 2 ressorts, 1 batterie|Utilise des clous
Silencieuse|38|3|Arbalète électrique|Atelier d'armes|1 arbalète, 5 nerfs électriques, 4 fils de cuivre|Paralyse sa cible
Silencieuse|47|3|Arc à poulies|Chaîne d'armement|30 lingots d'acier, 15 fibres de carbone, 5 polymères|Très gros dégâts, sans bruit
Silencieuse|61|3|Arc de pointe|Chaîne d'armement II|40 aciers composites, 25 fibres de carbone|Traverse les armures
Silencieuse|65|5|Arbalète magnétique|Chaîne d'armement II|30 lingots militaires, 20 lingots magnétiques, 2 ordinateurs|Tire trois barres d'acier
Silencieuse|72|6|Arc à énergie|Établi de pointe|40 lingots irradiés, 1 lentille, 20 fibres de carbone|Flèches de lumière
Légère|26|3|Pistolet bricolé|Atelier d'armes|35 lingots de fer, 10 huiles, 30 fibres|Première arme de poing
Légère|27|3|Pistolet à silex|Atelier d'armes|15 lingots de fer, 3 huiles, 2 planches|Un seul coup, facile à porter
Légère|29|3|Mitraillette bricolée|Atelier d'armes|40 lingots de fer, 10 huiles, 30 fibres|Première arme automatique
Légère|30|3|Pistolet|Atelier d'armes|1 mécanisme d'arme, 30 lingots de fer, 10 huiles|Rapide et précis
Légère|41|3|Revolver|Atelier d'armes|1 mécanisme d'arme, 40 lingots de fer, 5 polymères|6 coups très forts
Légère|46|3|Mitraillette|Chaîne d'armement|2 mécanismes d'arme, 40 lingots d'acier, 10 polymères|Cadence très élevée
Légère|48|4|Double pistolets|Chaîne d'armement|2 mécanismes d'arme, 40 lingots d'acier, 5 polymères|Un pistolet dans chaque main
Légère|60|4|Pistolet laser|Chaîne d'armement II|30 aciers composites, 3 batteries haute capacité, 1 ordinateur|Précis et sans recul
Légère|66|5|Mitraillette laser|Chaîne d'armement II|50 lingots militaires, 5 batteries haute capacité, 3 ordinateurs|Une pluie de lasers
Légère|75|6|Pistolet à plasma|Établi de pointe|35 lingots irradiés, 2 puces IA|Petit mais explosif
Longue|23|3|Mousquet|Atelier d'armes|1 canon, 25 lingots de fer, 5 huiles, 3 planches|Première arme à feu, un seul coup
Longue|24|3|Tromblon|Atelier d'armes|1 canon, 30 lingots de fer, 5 huiles, 3 planches|Tire de la mitraille
Longue|28|3|Fusil de chasse|Atelier d'armes|1 canon, 35 lingots de fer, 5 planches|Précis, deux coups
Longue|32|2|Fusil à pompe bricolé|Atelier d'armes|1 canon, 40 lingots de fer, 10 huiles, 3 planches|Dévastateur de près
Longue|33|3|Fusil d'assaut bricolé|Atelier d'armes|1 canon, 1 mécanisme d'arme, 45 lingots de fer, 10 huiles|Automatique à moyenne distance
Longue|39|3|Canon à clous|Atelier d'armes|1 canon, 40 lingots de fer, 1 batterie, 1 moteur simple|Cloue les zombies aux murs
Longue|42|3|Fusil de précision|Chaîne d'armement|1 canon, 40 lingots d'acier, 10 polymères, 2 verres|Élimine de très loin
Longue|48|3|Fusil à double canon|Chaîne d'armement|2 canons, 40 lingots d'acier, 10 polymères|Deux coups énormes
Longue|50|3|Carabine|Chaîne d'armement|1 canon, 2 mécanismes d'arme, 45 lingots d'acier, 15 polymères|Précise et rapide
Longue|51|4|Fusil à pompe|Chaîne d'armement|1 canon, 2 mécanismes d'arme, 50 lingots d'acier, 20 polymères, 10 fibres de carbone|L'arme pour tenir une porte
Longue|52|4|Fusil d'assaut|Chaîne d'armement|1 canon, 3 mécanismes d'arme, 40 lingots magnétiques, 10 polymères, 30 fibres de carbone|La meilleure arme classique
Longue|56|4|Fusil-mitrailleur|Chaîne d'armement|1 canon, 3 mécanismes d'arme, 50 lingots magnétiques, 20 fibres de carbone|100 balles dans le chargeur
Longue|62|5|Fusil laser|Chaîne d'armement II|50 lingots magnétiques, 40 aciers composites, 5 batteries haute capacité, 3 ordinateurs|Très précis, sans balles
Longue|62|5|Fusil cryogénique|Chaîne d'armement II|40 aciers composites, 30 givres vifs, 2 ordinateurs|Gèle à distance
Longue|64|5|Fusil anti-blindage|Chaîne d'armement II|1 canon lourd, 50 lingots magnétiques, 30 aciers composites|Perce les géants
Longue|65|5|Fusil à impulsion|Chaîne d'armement II|50 lingots militaires, 4 batteries haute capacité, 3 ordinateurs|Rafales de trois tirs
Longue|68|5|Fusil à pompe à énergie|Établi de pointe|80 lingots militaires, 5 noyaux thermiques, 8 ordinateurs|Traverse plusieurs zombies
Longue|73|6|Fusil d'assaut lourd|Établi de pointe|60 lingots irradiés, 40 fibres de carbone, 4 ordinateurs|Puissant et automatique
Longue|77|7|Fusil de précision à plasma|Établi de pointe|70 lingots irradiés, 4 lentilles, 6 puces IA|Voit à travers les murs
Longue|78|7|Fusil à pompe à plasma|Établi de pointe|70 lingots irradiés, 4 noyaux thermiques, 4 puces IA|Efface un groupe
Longue|80|7|Fusil à plasma|Établi de pointe|80 lingots irradiés, 50 batteries haute capacité, 8 puces IA|L'arme la plus forte du jeu
Lourde|43|3|Lance-harpon|Chaîne d'armement|30 lingots d'acier, 10 vases noires, 5 cordes, 3 ressorts|Accroche et tire la cible
Lourde|45|4|Lance-lames|Chaîne d'armement|40 lingots d'acier, 1 moteur simple, 4 ressorts|Tire des lames de scie
Lourde|49|4|Canon à glu|Chaîne d'armement|1 canon, 30 lingots d'acier, 10 huiles|Colle les zombies au sol
Lourde|59|5|Lance-flammes|Chaîne d'armement II|40 lingots magnétiques, 30 aciers composites, 5 carburants lourds|Brûle les groupes
Lourde|61|5|Lance-grenades|Chaîne d'armement II|75 lingots magnétiques, 40 aciers composites, 15 fibres de carbone|Explosions à distance
Lourde|63|5|Mitrailleuse rotative|Chaîne d'armement II|1 canon lourd, 80 lingots magnétiques, 40 aciers composites, 40 fibres de carbone|Puissance de feu maximale, ralentit
Lourde|63|5|Lance-mines|Chaîne d'armement II|1 canon lourd, 40 lingots militaires, 10 polymères|Pose des mines à distance
Lourde|69|5|Lance-roquettes|Établi de pointe|1 canon lourd, 60 lingots militaires, 25 fibres de carbone, 5 ordinateurs|Détruit même les murs
Lourde|69|5|Canon sonore|Établi de pointe|50 lingots militaires, 5 ordinateurs, 5 batteries haute capacité|Repousse toute une horde
Lourde|70|6|Mitrailleuse laser|Établi de pointe|1 canon lourd, 60 lingots militaires, 3 noyaux thermiques, 5 ordinateurs|Cent lasers par rafale
Lourde|71|6|Canon électromagnétique|Établi de pointe|1 canon lourd, 70 lingots militaires, 10 batteries haute capacité, 5 ordinateurs|Traverse toute une horde
Lourde|72|5|Canon tesla|Établi de pointe|60 lingots militaires, 15 batteries haute capacité, 20 nerfs électriques|Éclair en chaîne
Lourde|77|7|Lance-drones|Établi de pointe|60 lingots irradiés, 3 moteurs électriques, 5 puces IA|Envoie quatre petits drones
Lourde|79|7|Canon à plasma|Établi de pointe|1 canon lourd, 70 lingots irradiés, 5 noyaux thermiques, 5 puces IA|Boule qui explose
Lourde|80|8|Canon à gravité|Établi de pointe|100 lingots irradiés, 10 noyaux thermiques, 10 puces IA|L'arme ultime
À lancer|5|1|Hachette de lancer|Établi|6 pierres, 3 bois|Se récupère après le lancer
À lancer|6|1|Javelot|Établi|6 bois, 3 fibres, 2 os|Gros dégâts de loin
À lancer|7|1|Bolas|Établi|4 pierres, 2 fibres, 1 corde|Aveugle et immobilise un zombie
À lancer|17|1|Couteaux de lancer|Établi renforcé|3 ferrailles, 1 conserve|Rapides et silencieux
À lancer|18|1|Leurre sonore|Établi renforcé|4 lingots de fer, 2 ressorts, 1 engrenage|Attire les zombies ailleurs
À lancer|19|1|Cocktail incendiaire|Établi|1 verre, 1 huile, 1 spore lumineuse|Enflamme une zone
À lancer|24|2|Bombe à clous|Atelier d'armes|3 poudres, 1 corde, 1 tuyau|Blesse tout autour
À lancer|25|1|Fumigène|Établi renforcé|2 charbons, 1 soufre, 1 tissu|Cache le joueur
À lancer|25|2|Grenade|Atelier d'armes|10 pierres, 1 poudre|Explosion simple
À lancer|32|2|Grenade électrique|Atelier d'armes|10 pierres, 2 poudres, 2 nerfs électriques|Paralyse une zone
À lancer|38|2|Grenade incendiaire|Atelier d'armes|2 huiles, 2 poudres, 1 lingot de fer|Laisse une zone en feu
À lancer|51|2|Bombe collante|Chaîne d'armement|1 explosif, 1 polymère, 1 lingot d'acier|Se colle à la cible
À lancer|55|2|Grenade givrante|Chaîne d'armement II|2 poudres, 2 givres vifs, 1 lingot d'acier|Gèle une zone
À lancer|58|3|Grenade II|Chaîne d'armement II|3 lingots magnétiques, 3 pétroles bruts, 1 poudre|Bien plus forte
À lancer|67|4|Grenade tesla|Chaîne d'armement II|2 lingots militaires, 3 nerfs électriques, 1 batterie haute capacité|Un orage au sol
À lancer|70|3|Grenade à impulsion|Établi de pointe|2 lingots militaires, 1 batterie haute capacité, 1 poudre|Éteint drones et tourelles ennemis
À lancer|71|4|Grenade toxique|Établi de pointe|2 cristaux toxiques, 2 poudres|Un nuage qui dure
À lancer|74|4|Grenade à implosion|Établi de pointe|3 lingots militaires, 1 noyau thermique|Aspire puis explose
À lancer|76|4|Disque à énergie|Établi de pointe|10 lingots irradiés, 1 lentille|Rebondit et revient
À lancer|78|7|Balise de frappe|Établi de pointe|5 lingots irradiés, 1 puce IA, 2 explosifs|Appelle une frappe du ciel
Accessoire|29|2|Viseur|Atelier d'armes|10 lingots de fer, 2 verres|Meilleure visée
Accessoire|34|2|Grand chargeur|Atelier d'armes|15 lingots de fer, 2 ressorts|Moitié de balles en plus
Accessoire|40|1|Lampe d'arme|Établi renforcé|5 lingots de fer, 1 verre, 1 batterie|Éclaire devant soi
Accessoire|43|2|Silencieux|Chaîne d'armement|10 lingots d'acier, 5 polymères|Réduit le bruit
Accessoire|54|3|Lunette de précision|Chaîne d'armement|10 lingots magnétiques, 4 verres|Grossissement élevé
Effet|26|2|Effet feu|Laboratoire|5 huiles, 3 soufres|Ajoute des brûlures à une arme
Effet|30|2|Effet électricité|Laboratoire|5 nerfs électriques, 4 fils de cuivre|Ajoute une paralysie
Effet|34|2|Effet acide|Laboratoire|8 acides, 2 plastiques|Attaque les armures
Effet|55|2|Effet froid|Laboratoire|5 givres vifs, 2 lingots d'acier|Ralentit la cible
"""

# Niveau | nom | quantité | station | fabrication | utilisée par

AMMO = """
2|Caillou taillé|10|À la main|2 pierres|Fronde
3|Flèche|10|Établi|2 bois, 2 pierres|Arc, arc triple, arc long, arbalète, arbalète à répétition, arbalète électrique, arbalète fixe
6|Fléchette|10|Établi|2 bois, 1 os|Sarbacane
8|Flèche enflammée|10|Établi|2 bois, 2 pierres, 1 charbon|Arc, arc triple, arc long, arbalète, arbalète à répétition, arbalète électrique, arbalète fixe
9|Flèche acide|10|Établi|2 bois, 2 pierres, 1 acide|Arc, arc triple, arc long, arbalète, arbalète à répétition, arbalète électrique, arbalète fixe
23|Balle grossière|20|Atelier d'armes|1 lingot de fer, 1 poudre|Mousquet, pistolet bricolé, mitraillette bricolée, fusil d'assaut bricolé, pistolet à silex, fusil de chasse
24|Mitraille|10|Atelier d'armes|3 ferrailles, 1 poudre|Tromblon, canon de rempart
30|Balle légère|20|Atelier d'armes|1 lingot de fer, 1 cuivre, 1 poudre|Pistolet, revolver, mitraillette, tourelle automatique, double pistolets
32|Bille de ferraille|20|Établi|2 ferrailles|Tourelle automatique
32|Cartouche|10|Atelier d'armes|1 lingot de fer, 2 poudres, 1 plastique|Fusil à pompe bricolé, fusil à double canon, fusil à pompe, tourelle à pompe
38|Flèche explosive|5|Atelier d'armes|2 bois, 1 lingot de fer, 1 poudre|Arc, arc triple, arc long, arbalète, arbalète fixe, arbalète à répétition, arc à poulies
42|Balle de fusil|20|Chaîne d'armement|1 lingot d'acier, 2 poudres|Fusil de précision, carabine
43|Harpon|5|Chaîne d'armement|2 lingots d'acier, 1 corde|Lance-harpon
45|Lame de scie|5|Chaîne d'armement|2 lingots d'acier|Lance-lames
47|Flèche renforcée|10|Chaîne d'armement|1 lingot d'acier, 1 fibre de carbone|Arc à poulies
52|Balle d'assaut|20|Chaîne d'armement|1 lingot d'acier, 1 cuivre, 3 poudres|Fusil d'assaut, fusil-mitrailleur
53|Réservoir d'acide|1|Chaîne d'armement|5 acides, 1 plastique|Tourelle à acide
59|Réservoir de flammes|10|Chaîne d'armement II|2 pétroles bruts, 1 lingot d'acier|Lance-flammes, tourelle lance-flammes
60|Cartouche laser|20|Chaîne d'armement II|2 lingots magnétiques, 1 batterie haute capacité|Fusil laser, pistolet laser, mitraillette laser, fusil à impulsion, mitrailleuse laser
61|Missile|10|Chaîne d'armement II|3 lingots magnétiques, 1 pétrole brut, 1 circuit avancé|Tourelle lance-missiles
61|Obus de lance-grenades|10|Chaîne d'armement II|2 lingots magnétiques, 3 poudres|Lance-grenades
61|Flèche de pointe|10|Chaîne d'armement II|5 fibres de carbone, 2 aciers composites|Arc de pointe
62|Cartouche de givre|10|Chaîne d'armement II|2 givres vifs, 1 acier composite|Fusil cryogénique
63|Balle lourde|50|Chaîne d'armement II|1 lingot magnétique, 3 poudres|Mitrailleuse rotative, tourelle lourde, fusil anti-blindage
65|Barre magnétique|5|Établi de pointe|3 lingots magnétiques, 1 batterie haute capacité|Canon électromagnétique, arbalète magnétique
68|Cartouche à énergie|10|Établi de pointe|2 lingots militaires, 1 batterie haute capacité|Fusil à pompe à énergie
69|Roquette|10|Établi de pointe|3 lingots militaires, 1 noyau thermique|Lance-roquettes, lance-roquettes de toit
73|Balle d'assaut lourde|20|Établi de pointe|10 poudres, 2 lingots irradiés|Fusil d'assaut lourd
75|Charge de plasma|20|Établi de pointe|3 lingots irradiés, 1 batterie haute capacité|Fusil à plasma, fusil de précision à plasma, canon à plasma, pistolet à plasma, fusil à pompe à plasma
"""

# Niveau | points | nom | station | casque | haut | bas | bottes | avantage
OUTFIT = """
4|2|Récupération|Établi|1 tissu, 3 fibres|2 tissus, 7 fibres|2 tissus, 4 fibres|1 cuir, 2 fibres|Légère et peu coûteuse
9|2|Chasseur|Établi|3 cuirs, 3 os|8 cuirs, 5 os, 2 cordes|6 cuirs, 3 os|4 cuirs, 2 fibres|Plus discret dans les herbes
14|2|Motard|Établi renforcé|5 cuirs, 2 lingots de fer|10 cuirs, 5 lingots de fer, 10 fibres|8 cuirs, 10 fibres|5 cuirs, 2 caoutchoucs|Résiste aux chocs et aux chutes
17|3|Pompier|Établi renforcé|5 cuirs, 1 verre|15 cuirs, 10 lingots de fer, 4 charbons|10 cuirs, 5 tissus|5 cuirs, 3 caoutchoucs|Protège du feu et de la chaleur
23|3|Cotte de mailles|Établi renforcé|10 lingots de fer, 2 cuirs|25 lingots de fer, 5 cuirs|15 lingots de fer, 4 cuirs|8 lingots de fer, 3 cuirs|Arrête les griffes
25|2|Renforcée|Établi renforcé|20 lingots de fer, 2 cuirs|30 lingots de fer, 10 cuirs, 5 tissus|20 lingots de fer, 5 cuirs|10 lingots de fer, 5 cuirs|Bonne protection au Marais
31|3|Isolante|Établi renforcé|15 lingots de fer, 5 caoutchoucs|30 lingots de fer, 10 caoutchoucs, 5 vases noires|20 lingots de fer, 8 caoutchoucs, 3 vases noires|10 caoutchoucs, 3 vases noires|Protège de l'électricité et de l'eau
41|3|Lourde|Chaîne d'assemblage|20 lingots d'acier, 3 cuirs|30 lingots d'acier, 15 cuirs, 3 tissus renforcés|20 lingots d'acier, 10 cuirs|10 lingots d'acier, 5 cuirs|Très résistante, mais lente
46|4|Grand froid|Chaîne d'assemblage|10 lingots d'acier, 5 cuirs, 3 tissus renforcés|20 lingots d'acier, 20 cuirs, 6 tissus renforcés|15 lingots d'acier, 10 cuirs, 4 tissus renforcés|5 lingots d'acier, 10 cuirs, 3 caoutchoucs|Indispensable en Montagne
59|5|Composite|Chaîne d'assemblage II|20 aciers composites, 15 lingots magnétiques|30 aciers composites, 20 lingots magnétiques, 5 tissus renforcés|20 aciers composites, 15 lingots magnétiques|10 aciers composites, 10 lingots magnétiques|Aussi solide que la lourde, sans ralentir
63|5|Tactique|Chaîne d'assemblage II|25 lingots militaires, 10 aciers composites|40 lingots militaires, 15 aciers composites, 10 tissus renforcés|25 lingots militaires, 10 aciers composites|15 lingots militaires, 5 caoutchoucs|Forte protection contre les balles
70|5|Filtrante|Établi de pointe|15 lingots militaires, 6 filtres|30 lingots militaires, 4 filtres, 5 tissus renforcés|20 lingots militaires, 5 tissus renforcés|10 lingots militaires, 5 caoutchoucs|Permet de tenir dans la Zone contaminée
79|7|Motorisée|Établi de pointe|25 lingots irradiés, 2 lentilles, 2 puces IA|40 lingots irradiés, 2 moteurs électriques, 3 puces IA|30 lingots irradiés, 2 moteurs électriques|20 lingots irradiés, 1 moteur électrique|La meilleure tenue du jeu
"""

TOOLS = """
Récolte|1|1|Hache en pierre|À la main|5 bois, 5 pierres|La pioche frappe plus fort
Récolte|1|1|Pioche en pierre|À la main|5 bois, 5 pierres|Plus de bois, de pierre et de ferraille
Récolte|11|2|Pioche en fer|Établi renforcé|20 bois, 15 lingots de fer|Récolte 2 fois plus
Récolte|12|2|Hache en fer|Établi renforcé|20 bois, 15 lingots de fer|La pioche frappe 2 fois plus fort
Récolte|39|2|Hache en acier|Chaîne d'assemblage|20 lingots d'acier, 3 planches|La pioche frappe 4 fois plus fort
Récolte|40|2|Pioche en acier|Chaîne d'assemblage|20 lingots d'acier, 3 planches|Récolte 3 fois plus
Récolte|52|2|Marteau-piqueur|Chaîne d'assemblage II|30 lingots magnétiques, 1 moteur électrique|Récolte 5 fois plus
Récolte|62|4|Découpeuse à plasma|Chaîne d'assemblage II|50 lingots magnétiques, 50 aciers composites, 20 batteries haute capacité, 4 ordinateurs|Coupe tout, bois et pierre
Récolte|74|5|Extracteur portatif|Établi de pointe|40 lingots irradiés, 2 puces IA|Récolte dix fois plus
Exploration|1|1|Torche|À la main|2 bois, 2 pierres|Éclaire peu de temps
Exploration|4|1|Gourde|À la main|3 cuirs, 1 fibre|Boire loin des rivières
Exploration|6|1|Corde d'escalade|Établi|4 cordes, 4 bois|Monte aux fenêtres
Exploration|7|2|Parachute|Établi|10 bois, 4 tissus|Freine les chutes
Exploration|15|1|Boussole|Établi renforcé|2 lingots de fer, 1 verre|Montre la base et les amis
Exploration|18|1|Crochets|Établi renforcé|10 lingots de fer, 5 clous|Ouvrent les serrures
Exploration|19|2|Cape de camouflage|Établi renforcé|10 tissus, 20 fibres|Les zombies nous voient moins
Exploration|21|2|Planeur|Établi renforcé|20 tissus, 5 planches, 4 tuyaux|Descend des immeubles
Exploration|22|1|Jumelles|Établi renforcé|10 lingots de fer, 4 verres|Marque les zombies et les coffres
Exploration|30|2|Lampe frontale|Établi renforcé|20 lingots de fer, 2 verres, 1 batterie|Laisse les mains libres
Exploration|36|2|Talkie-walkie|Établi renforcé|5 lingots de fer, 1 carte mère, 1 batterie|Partage la carte
Exploration|45|3|Lunettes de nuit|Chaîne d'assemblage|10 lingots d'acier, 2 circuits avancés, 4 verres|Voir la nuit comme en plein jour
Exploration|48|3|Grand planeur|Chaîne d'assemblage|30 lingots d'acier, 10 tissus renforcés, 10 polymères|Vole plus loin et plus vite
Exploration|57|4|Camp mobile|Chaîne d'assemblage II|20 lingots magnétiques, 20 tissus renforcés, 2 batteries haute capacité|Établi et coffre à poser où on veut
Exploration|59|4|Drone éclaireur|Chaîne d'assemblage II|20 aciers composites, 1 moteur électrique, 1 ordinateur|Explore à notre place
Exploration|63|3|Aimant de récolte|Chaîne d'assemblage II|30 lingots magnétiques, 5 batteries haute capacité, 1 ordinateur|Ramasse tout seul autour du joueur
Exploration|63|3|Détecteur de métaux|Chaîne d'assemblage II|30 aciers composites, 4 ordinateurs|Trouve les coffres enterrés
Exploration|69|5|Scanner|Établi de pointe|20 lingots militaires, 2 ordinateurs, 1 batterie haute capacité|Voir le butin à travers les murs
Exploration|71|5|Planeur à réaction|Établi de pointe|30 lingots militaires, 10 fibres de carbone, 5 carburants lourds|Reprend de la hauteur
Sac|10|1|Petit sac|Établi|5 bois, 10 fibres, 3 cuirs|10 places en plus
Sac|24|2|Sac moyen|Établi renforcé|20 bois, 50 fibres, 20 cuirs|20 places en plus
Sac|53|3|Grand sac|Chaîne d'assemblage II|10 tissus renforcés, 30 cuirs, 10 polymères|35 places en plus
Sac|65|4|Sac géant|Chaîne d'assemblage II|20 tissus renforcés, 40 cuirs, 20 fibres de carbone|50 places en plus
Sac|71|5|Sac militaire|Établi de pointe|20 lingots militaires, 30 tissus renforcés|70 places en plus
Bouclier|5|2|Bouclier de cuir|Établi|10 cuirs, 10 fibres, 5 os|25 points de bouclier
Bouclier|16|2|Bouclier de fer|Établi renforcé|15 lingots de fer, 10 cuirs|50 points de bouclier
Bouclier|27|3|Bouclier renforcé|Établi renforcé|30 lingots de fer, 10 cuirs, 5 ressorts|75 points de bouclier
Bouclier|39|3|Bouclier d'acier|Chaîne d'assemblage|40 lingots d'acier, 4 cartes mères, 5 polymères|100 points de bouclier
Bouclier|54|4|Bouclier magnétique|Chaîne d'assemblage II|40 lingots magnétiques, 5 batteries haute capacité, 5 circuits avancés|125 points de bouclier
Bouclier|66|5|Bouclier militaire|Chaîne d'assemblage II|50 lingots militaires, 5 noyaux thermiques|150 points de bouclier
Bouclier|75|6|Bouclier ultime|Établi de pointe|30 lingots irradiés, 5 puces IA|200 points de bouclier
"""

CONS = """
Soin|4|1|Bandage|À la main|2 tissus, 2 fibres|Petit soin
Soin|13|1|Antidote|Table de soins|2 légumes, 1 acide|Annule l'infection
Soin|17|1|Petite potion de bouclier|Table de soins|3 légumes, 2 eaux|Rend 25 points de bouclier
Soin|22|2|Trousse de soin|Table de soins|5 tissus, 2 légumes, 2 huiles|Gros soin
Soin|36|2|Potion de bouclier|Table de soins|5 légumes, 2 huiles, 1 verre|Rend 50 points de bouclier
Soin|52|2|Stimulant|Table de soins électrique|2 viandes, 2 légumes, 1 nerf électrique|Vitesse et force pendant 1 minute
Soin|54|3|Seringue de combat|Table de soins électrique|3 spores lumineuses, 1 solvant, 1 plastique|Soigne d'un coup, même en courant
Soin|61|3|Grande potion de bouclier|Table de soins électrique|6 eaux, 2 spores lumineuses, 1 solvant|Remplit tout le bouclier
Soin|69|4|Défibrillateur|Table de soins électrique|10 lingots militaires, 2 batteries haute capacité, 1 ordinateur|Relève un coéquipier sans revenir à la base
Soin|74|3|Pilule antitoxique|Table de soins électrique|6 fibres, 2 cristaux toxiques, 1 filtre|Respirer sans masque un moment
Repas|3|1|Légumes grillés|Feu de camp|2 légumes|Rend un peu de vie
Repas|3|1|Viande grillée|Feu de camp|1 viande|Rend de la vie et de l'endurance
Repas|6|1|Soupe|Feu de camp|3 légumes, 1 eau|Bonus de vie
Repas|20|1|Ragoût|Marmite|3 viandes, 1 légume, 1 eau|Bonus de vie et d'endurance
Repas|23|1|Pain|Marmite|4 graines, 1 eau|Se garde longtemps
Repas|24|1|Barre énergétique|Marmite|4 graines, 1 eau|Bonus de vitesse
Repas|46|2|Festin|Cuisinière électrique|8 graines, 5 légumes, 4 viandes|Bonus pour toute l'équipe
Repas|53|2|Pizza|Cuisinière électrique|4 graines, 3 légumes, 2 viandes|Dégâts augmentés pendant 10 minutes
Repas|56|2|Chocolat chaud|Cuisinière électrique|3 viandes, 2 eaux, 1 charbon|Tient chaud en Montagne
Repas|64|2|Ration militaire|Cuisinière électrique|6 graines, 3 spores lumineuses, 2 eaux|Tous les bonus, mais seulement pour soi
Repas|79|3|Banquet du survivant|Cuisinière électrique|8 eaux, 6 spores lumineuses, 3 solvants, 2 verres|Vie et bouclier doublés pour une nuit
"""

VEH = """
Véhicule|8|2|Planche de surf|Établi|40 bois, 6 cordes|Traverse les rivières et les marais
Véhicule|10|1|Charrette|Établi|40 bois, 5 cordes, 5 os|Transporte plus de matériaux
Véhicule|13|2|Caddie|Établi|2 roues, 5 tuyaux, 2 cordes|Silencieux, sans essence
Véhicule|24|3|Moto|Garage|2 roues, 1 châssis léger, 1 moteur simple|Très rapide ; la nuit, attire une partie des zombies
Véhicule|25|3|Quad|Garage|4 roues, 1 châssis léger, 1 moteur simple, 20 lingots de fer|Passe partout, transporte des munitions
Véhicule|28|4|Voiture|Garage|4 roues, 2 châssis légers, 1 moteur simple, 40 lingots de fer, 6 verres|Polyvalente, phares qui éblouissent
Véhicule|30|2|Barque à moteur|Garage|10 planches, 1 moteur simple, 5 vases noires|Pour les zones inondées
Véhicule|40|4|Buggy|Garage|4 roues, 1 châssis léger, 2 moteurs simples|Saute partout
Véhicule|42|4|Pick-up|Garage|4 roues, 1 châssis lourd, 1 moteur puissant, 40 lingots d'acier|Bon coffre ; la nuit, tourelle à l'arrière
Véhicule|47|4|Fourgon|Garage|4 roues, 1 châssis lourd, 1 moteur puissant, 60 lingots d'acier|Atelier et soins embarqués
Véhicule|55|5|Camion|Garage|6 roues, 2 châssis lourds, 1 moteur puissant, 60 lingots magnétiques|Très grand coffre, bloque une entrée
Véhicule|58|5|Véhicule à chenilles|Garage|2 chenilles, 1 châssis lourd, 2 moteurs puissants, 10 givres vifs|Résiste au froid et aux mines
Véhicule|66|5|Blindé|Garage|6 roues, 2 châssis lourds, 2 moteurs puissants, 60 lingots militaires|Traverse une horde
Véhicule|68|5|Moto blindée|Garage|2 roues, 1 châssis léger, 1 moteur puissant, 30 lingots militaires|Rapide et protégée
Véhicule|70|7|Autogire|Garage|2 moteurs puissants, 40 lingots militaires, 10 fibres de carbone|Le premier engin volant
Véhicule|73|8|Char d'assaut|Garage|2 chenilles, 3 châssis lourds, 3 moteurs puissants, 2 canons lourds, 60 lingots militaires|Écrase et tire
Véhicule|74|8|Forteresse roulante|Garage|4 chenilles, 4 châssis lourds, 4 moteurs puissants, 60 lingots irradiés, 4 puces IA|Base roulante avec deux tourelles
Véhicule|80|6|Moto à énergie|Garage|2 roues, 1 châssis léger, 4 moteurs électriques, 20 lingots irradiés, 2 puces IA|Très rapide, silencieuse, sans carburant
Module|27|2|Coffre supplémentaire|Garage|20 lingots de fer, 3 planches|Plus de butin
Module|31|1|Projecteurs de toit|Garage|10 lingots de fer, 3 verres, 1 batterie|Éclaire loin
Module|33|2|Side-car|Garage|20 lingots de fer, 1 roue, 1 tuyau|30 % de vie en plus pour les véhicules
Module|41|2|Treuil|Garage|10 lingots d'acier, 3 cordes, 2 engrenages|Sort des endroits bloqués
Module|44|3|Blindage|Garage|40 lingots d'acier|Double la résistance
Module|52|4|Tourelle embarquée|Garage|1 canon, 30 lingots d'acier, 3 circuits avancés|Tire en roulant
Module|56|3|Turbo|Garage|20 lingots magnétiques, 4 engrenages, 3 essences|Accélération courte
Module|58|2|Pneus cloutés|Garage|15 caoutchoucs, 30 clous|Ne glisse plus sur la glace
Module|62|4|Lance-flammes de capot|Garage|30 aciers composites, 5 carburants lourds|Nettoie la route
Module|73|5|Lance-roquettes de toit|Garage|1 canon lourd, 30 lingots militaires, 2 ordinateurs|Ouvre un passage dans une horde
Module|78|5|Bouclier de véhicule|Garage|30 lingots irradiés, 2 puces IA|100 points de bouclier pour le véhicule
"""

# Technologies spéciales : à certains niveaux seulement, payées en points spéciaux (boss et repaires).
# Niveau | points spéciaux | type | nom | station | fabrication | rôle
SPECIAL = """
5|1|À lancer|Boomerang|Établi|10 bois, 4 os|Touche à l'aller et au retour
10|1|Exploration|Cor de guerre|Établi|8 ferrailles, 4 cuirs, 2 cordes|Fait fuir les zombies autour
15|2|Exploration|Bottes à ressort|Établi renforcé|10 cuirs, 6 ressorts, 5 lingots de fer|Sauter deux fois plus haut
20|2|Exploration|Canon à joueurs|Atelier d'armes|2 canons, 40 lingots de fer, 10 poudres|S'envoler à l'autre bout du quartier
25|3|Exploration|Étui supplémentaire|Établi renforcé|20 cuirs, 10 tissus, 5 lingots de fer|Une arme de plus sur soi
30|3|Mêlée|Gant électrique|Laboratoire|20 lingots de fer, 15 nerfs électriques, 5 cuirs|Décharge en chaîne
35|4|Mêlée|Scie en os|Laboratoire|30 lingots d'acier, 20 os durcis, 1 moteur simple|Se répare en tuant
40|4|Silencieuse|Arbalète à acide|Laboratoire|1 arbalète, 20 acides, 10 os durcis, 10 spores lumineuses|Fait fondre les armures
45|5|Exploration|Bottes de ruée|Chaîne d'assemblage II|20 lingots magnétiques, 2 moteurs électriques, 5 spores lumineuses|Foncer dans les airs
50|5|Vie|Téléporteur|Chaîne d'assemblage II|60 lingots magnétiques, 4 ordinateurs, 1 noyau de boss|Passer d'une base à l'autre
55|6|Exploration|Cœur de givre|Laboratoire|30 givres vifs, 10 spores lumineuses, 1 noyau de boss|Ralentit tout autour du joueur
60|6|Exploration|Leurre holographique|Chaîne d'assemblage II|20 lingots militaires, 3 ordinateurs, 5 verres|Une copie de nous attire la horde
65|7|Exploration|Cape optique|Établi de pointe|20 lingots militaires, 10 tissus renforcés, 5 ordinateurs|Invisible quelques secondes
70|8|Soutien|Drone de combat|Établi de pointe|30 lingots irradiés, 2 moteurs électriques, 4 ordinateurs|Nous suit et tire
75|9|Tenue|Tenue vivante|Laboratoire|90 os durcis, 40 nerfs électriques, 10 acides, 1 noyau de boss|Se répare toute seule
80|10|Exploration|Réacteur dorsal|Établi de pointe|60 lingots irradiés, 10 noyaux thermiques, 10 puces IA|Voler librement
"""

# Plans : aucun niveau, aucun point. On trouve le plan, on a les matériaux et la station, on fabrique.
# Type | nom | station | fabrication | rôle | où le trouver
PLANS = """
Tourelle|Baliste géante|Établi|60 bois, 10 cordes, 10 os|Invention clé de la Banlieue : cloue le boss au sol|Cave sous l'école, Banlieue
Exploration|Grappin|Établi renforcé|30 fibres, 10 lingots de fer, 2 ressorts, 4 engrenages|Invention clé du Centre-ville : monte sur les toits|Bunker du métro, Centre-ville
Véhicule|Hydroglisseur|Garage|1 châssis léger, 2 moteurs simples, 20 caoutchoucs, 15 vases noires|Invention clé du Marais : roule sur l'eau|Bunker inondé, Marais
Tourelle|Aimant géant|Chaîne d'assemblage II|40 aciers magnétiques, 20 fils de cuivre, 4 moteurs électriques, 4 circuits avancés|Invention clé du Port : arrache l'armure du boss|Bunker sous les grues, Port industriel
Production|Foreuse chauffante|Chaîne d'assemblage II|1 foreuse, 30 givres vifs, 4 moteurs électriques, 20 aciers composites|Invention clé de la Montagne : perce la glace jusqu'au boss|Bunker du glacier, Montagne gelée
Tourelle|Canon à impulsion|Établi de pointe|1 canon lourd, 40 lingots militaires, 20 batteries haute capacité, 4 ordinateurs|Invention clé de la Zone militaire : coupe drones et tourelles ennemis|Bunker de commandement, Zone militaire
Vie|Purificateur d'air|Établi de pointe|40 lingots irradiés, 20 filtres, 4 puces IA, 4 moteurs électriques|Invention clé de la Zone contaminée : rend l'air respirable et attire le boss|Laboratoire final, Zone contaminée
Silencieuse|Arc du braconnier|Établi|40 bois, 10 cuirs, 6 cordes, 6 os|Flèches qui font saigner|Cabane dans les bois, Banlieue
Mêlée|Batte du champion|Établi|30 bois, 5 cuirs|Renvoie les zombies très loin|Vestiaire du stade, Banlieue
Sac|Sac du livreur|Établi|15 cuirs, 10 tissus, 4 cordes|25 places, et on ne court pas moins vite|Sur le premier boss, Banlieue
Mêlée|Hache du bourreau|Établi renforcé|20 bois, 30 lingots de fer, 5 cuirs|Tue d'un coup les zombies blessés|Musée, Centre-ville
Bouclier|Bouclier du policier|Établi renforcé|25 lingots de fer, 6 verres, 5 cuirs|50 points de bouclier, qui revient en 5 secondes au lieu de 10|Commissariat, Centre-ville
Légère|Revolver doré|Atelier d'armes|1 mécanisme d'arme, 30 lingots de fer, 5 huiles|La dernière balle fait le triple|Coffre de la banque, Centre-ville
Longue|Tromblon du pirate|Atelier d'armes|2 canons, 30 lingots de fer, 10 vases noires|Tire deux fois plus de mitraille|Épave, Marais
Véhicule|Moto du fantôme|Garage|2 roues, 1 châssis léger, 2 moteurs simples, 10 spores lumineuses|Aussi rapide que la moto, sans aucun bruit|Route nationale la nuit, Marais
Lourde|Harpon du capitaine|Chaîne d'armement|40 lingots d'acier, 20 aciers magnétiques, 5 cordes|Attire cinq zombies d'un coup|Cale du cargo, Port industriel
Mêlée|Katana rouge|Chaîne d'armement|40 lingots magnétiques, 10 tissus renforcés|Rend de la vie à chaque zombie tué|Conteneur caché, Port industriel
Longue|Fusil des glaces|Chaîne d'armement II|40 lingots magnétiques, 30 givres vifs, 1 ordinateur|Chaque tir laisse un mur de glace|Refuge au sommet, Montagne gelée
Lourde|Mitrailleuse du bunker|Chaîne d'armement II|1 canon lourd, 60 lingots militaires, 2 moteurs électriques|Ne ralentit pas et tire sans fin|Dépôt d'armes, Zone militaire
Lourde|Lance-roquettes triple|Établi de pointe|1 canon lourd, 80 lingots militaires, 5 ordinateurs|Trois roquettes à la fois|Hangar des chars, Zone militaire
Mêlée|Faux du patient zéro|Établi de pointe|60 lingots irradiés, 20 os durcis, 1 noyau de boss|Les zombies tués explosent|Morgue du laboratoire, Zone contaminée
"""

# Points de bouclier donnés, comme les potions de Fortnite. Il revient tout seul après 10 secondes sans être touché.
BOUCLIERS = {"Bouclier de cuir": 25, "Bouclier de fer": 50, "Bouclier renforcé": 75, "Bouclier d'acier": 100, "Bouclier magnétique": 125, "Bouclier militaire": 150, "Bouclier ultime": 200, "Bouclier du policier": 50}

# Âges : niveau du début | nom | ce qu'on y fait
AGES = [(1, "Âge de pierre", "Bois, pierre, os et peaux. Aucun métal."), (10, "Âge du fer", "La forge, les épées, les pièges et les murs en pierre."), (23, "Âge de la poudre", "Les premières armes à feu et les premiers moteurs."),
        (28, "Âge de l'électricité", "Générateurs, cartes mères et première tourelle automatique."), (35, "Âge de l'acier", "Les chaînes de fabrication et les armes modernes."), (47, "Âge du pétrole", "Les grosses machines, les ordinateurs et les lasers."),
        (60, "Âge militaire", "Drones, blindés et énergie."), (70, "Âge du futur", "Plasma, puces et engins volants.")]
PAR_NIVEAU = 5
# Une munition arrive avec sa première arme et ne compte pas, sauf ces flèches spéciales.
MUNITIONS_A_PART = ["Flèche enflammée", "Flèche acide", "Flèche explosive"]

# pièce | multiplicateur de matériau
PIECES = [("Fondation", 6), ("Sol", 3), ("Mur", 4), ("Demi-mur", 2), ("Mur avec porte", 4), ("Mur avec fenêtre", 4), ("Escalier", 5), ("Toit", 4), ("Pilier", 2), ("Clôture", 2)]
# Matériau | matériau utilisé | niveau | points de vie d'un mur | points de technologie
TIERS = [("Bois", "bois", 2, 200, 2), ("Pierre", "pierres", 17, 600, 3), ("Métal", "lingots de fer", 33, 1200, 4), ("Acier", "lingots d'acier", 53, 2200, 4), ("Blindé", "lingots militaires", 67, 4000, 5)]

# Points de technologie : ce que le joueur a au départ, puis ce qu'il gagne à chaque niveau (selon l'âge).
POINTS_DEPART = 6
GAINS = [6, 8, 10, 11, 11, 15, 19, 25]
def points_niveau(niv): return GAINS[sum(niv >= a[0] for a in AGES) - 1]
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
Tourelle automatique niv. 1|-3|Tire toute seule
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
Tourelle tesla|-40|Tire toute seule
Tourelle mitrailleuse|-20|Tire toute seule
Nid de drones|-40|Protège la base tout seul
Tourelle à plasma|-90|Tire toute seule
Mur laser|-15|
Porte à énergie|-10|
Centre de commande|-10|
Duplicateur|-150|Copie 1 matériau toutes les 5 minutes
Écran géant|-3|
Téléporteur|-50|
"""
