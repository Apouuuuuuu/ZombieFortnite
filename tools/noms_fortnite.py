# -*- coding: utf-8 -*-
# La règle de Théo : ce qui existe dans Fortnite s'appelle et se montre comme dans Fortnite.
# Les identifiants ne changent pas (« couteau_en_silex » reste dans le code et les sauvegardes) : seul le nom affiché change.
# NOMS : nom d'origine (celui de data.py) -> nom affiché, accordé à l'objet Fortnite qui est prêté.
# IMAGES : pour ce qui n'est pas une arme portée (armes à lancer, repas, soins), l'objet Fortnite dont on prend l'image.
NOMS = {
    # Ce qui ne ressemblait pas à son nom : le nom suit l'objet Fortnite. Les décorations sont dites comme telles.
    "Tour de guet": "Tour-réservoir", "Tourelle tesla": "Transformateur tesla", "Tourelle laser": "Parabole laser", "Tourelle à plasma": "Antenne à plasma", "Nid de drones": "Drone de garde", "Ferme automatique": "Cuve hydroponique", "Centre de commande": "Module de contrôle", "Canon à impulsion": "Radar à impulsion", "Baliste géante": "Bras harponneur", "Collecteur d'eau": "Vieux puits (déco)", "Pompe à eau": "Pompe à bras (déco)", "Chaudron d'huile": "Établi de forgeron (déco)", "Catapulte": "Mini-grue (déco)", "Tourelle à pompe": "Socle blindé (déco)", "Tourelle à acide": "Chariot de bonbonnes (déco)", "Tourelle lance-flammes": "Réserve de gaz (déco)", "Tourelle lance-missiles": "Mât radar (déco)", "Tourelle givrante": "Grande cuve (déco)", "Tourelle mitrailleuse": "Antenne parabolique (déco)", "Tourelle lourde": "Radar (déco)", "Drone de surveillance": "Conteneur militaire (déco)", "Mine à fragmentation": "Grille d'aération (déco)", "Mine à plasma": "Lampe UV (déco)", "Mine à acide": "Petit réservoir (déco)", "Mine gelante": "Bouteille de gaz (déco)", "Sirène leurre": "Haut-parleur (déco)",
    "Ferraille": "Métal", "Mine de ferraille": "Mine de métal", "Bille de ferraille": "Bille de métal",
    # Épée de base de Fortnite (BasicSword)
    "Couteau en silex": "Épée en silex", "Lance en pierre": "Épée en pierre", "Lance en os": "Épée en os", "Poings cloutés": "Épée dentelée",
    "Machette": "Épée en fer", "Lance en métal": "Épée longue", "Machette chauffante": "Épée chauffante", "Pic à glace": "Épée de glace",
    # Marteau de base (BasicHammer)
    "Batte": "Marteau en bois", "Massue en os": "Marteau en os", "Batte cloutée": "Marteau clouté", "Fléau d'armes": "Marteau de guerre",
    "Matraque électrique": "Marteau électrique",
    # Faux (SidewaysScythe)
    "Hache de pompier": "Faux lourde", "Hallebarde": "Faux de guerre", "Épée à deux mains": "Grande faux", "Hache à plasma": "Faux à plasma",
    "Hache du bourreau": "Faux du bourreau",
    # Tronçonneuse, marteaux à onde de choc, lames
    "Scie en os": "Tronçonneuse en os", "Épée-tronçonneuse": "Tronçonneuse lourde", "Marteau pneumatique": "Marteau à onde de choc",
    "Fouet électrique": "Chaînes électriques", "Lance thermique": "Lame thermique", "Double lame à énergie": "Lame électrique",
    "Lame à énergie": "Lame de l'infini",
    # Déplacement et outils
    "Corde d'escalade": "Grappin", "Grappin": "Gant-grappin", "Grand planeur": "Combinaison ailée", "Planeur à réaction": "Ailes d'Icare",
    "Lampe d'arme": "Lampe torche", "Cape optique": "Gantelets de camouflage", "Leurre holographique": "Leurre",
    # Arcs
    "Arc": "Arc de fortune", "Arc long": "Arc primitif", "Arc triple": "Arc mécanique", "Arc à poulies": "Arc mécanique explosif",
    "Arc de pointe": "Arc instable", "Arc à énergie": "Arc explosif",
    # Armes à feu
    "Mousquet": "Fusil de chasse rouillé", "Tromblon": "Fusil à pompe rouillé", "Tromblon du pirate": "Fusil à pompe du pirate",
    "Pistolet bricolé": "Pistolet usé", "Cloueuse": "Pistolet silencieux", "Canon à clous": "Mitrailleuse légère",
    "Harpon du capitaine": "Lance-harpon du capitaine", "Lance-lames": "Lance-scie", "Carabine": "Fusil d'infanterie",
    "Lance-flammes": "Fusil Souffle du dragon", "Pistolet laser": "Pistolet tactique", "Fusil laser": "Fusil à impulsions",
    "Fusil à impulsion": "Fusil d'assaut à rafales", "Fusil cryogénique": "Fusil silencieux cryogénique", "Fusil des glaces": "Fusil silencieux des glaces",
    "Mitrailleuse rotative": "Minigun", "Mitrailleuse du bunker": "Minigun du bunker", "Lance-mines": "Lance-grenades de proximité",
    "Fusil anti-blindage": "Fusil de précision lourd", "Mitraillette laser": "Mitraillette compacte", "Fusil à pompe à énergie": "Fusil à pompe de combat",
    "Canon sonore": "Lance-ondes de choc", "Mitrailleuse laser": "Minigun à énergie", "Canon électromagnétique": "Fusil à rail",
    "Fusil de précision à plasma": "Fusil à rail à plasma", "Pistolet à plasma": "Pistolet à rayon", "Fusil à pompe à plasma": "Fusil à pompe à charge",
    "Lance-roquettes triple": "Lance-roquettes quadruple", "Revolver doré": "Six-coups doré",
    # Armes à lancer
    "Fronde": "Briques à lancer", "Sarbacane": "Dards empoisonnés", "Hachette de lancer": "Morceau de charbon", "Javelot": "Feux d'artifice",
    "Bolas": "Grenade flash", "Cor de guerre": "Caisson de basses", "Couteaux de lancer": "Canette rouillée", "Leurre sonore": "Boombox",
    "Cocktail incendiaire": "Bocal de lucioles", "Bombe à clous": "Dynamite", "Fumigène": "Grenade fumigène", "Grenade électrique": "Grenade IEM",
    "Bombe collante": "Grenade collante", "Grenade II": "Grenade à fragmentation", "Grenade tesla": "Grenade surcharge",
    "Grenade toxique": "Bombe puante", "Grenade à implosion": "Grenade à onde de choc", "Disque à énergie": "Grenade rebondissante",
    "Balise de frappe": "Frappe aérienne",
    # Repas et soins
    "Légumes grillés": "Maïs grillé", "Soupe": "Soupe au chou", "Ragoût": "Poulet rôti", "Pain": "Banane", "Barre énergétique": "Piment",
    "Trousse de soin": "Kit de soins", "Festin": "Pizza party", "Stimulant": "Poisson épicé", "Pizza": "Part de pizza",
    "Seringue de combat": "Brume de soin", "Chocolat chaud": "Poisson thermique", "Grande potion de bouclier": "Jus Slurp",
    "Ration militaire": "Banane des dieux", "Pilule antitoxique": "Herbes", "Banquet du survivant": "Jarre à gogo",
    # Munitions des armes à lancer
    "Caillou taillé": "Éclat de brique", "Fléchette": "Dard",
}
# Les descriptions qui parlaient de l'ancien objet (pour le site).
DESCRIPTIONS = {
    "Couteau en silex": "Petite et rapide. Dans le dos d'un zombie, un seul coup suffit.",
    "Lance en pierre": "Une épée taillée dans la pierre. Elle frappe d'un peu plus loin que celle en silex.",
    "Lance en os": "La meilleure lame avant le métal. Elle touche deux zombies en ligne.",
    "Poings cloutés": "Une lame à dents. Chaque coup est plus rapide que le précédent.",
    "Lance en métal": "Une longue épée, deux fois plus forte et bien plus solide.",
    "Massue en os": "Des os attachés à la tête du marteau. Il fait tomber un zombie normal.",
    "Fléau d'armes": "Un lourd marteau de fer. Il ignore les casques.",
    "Épée-tronçonneuse": "Une tronçonneuse plus longue et plus lourde, qui touche deux zombies.",
    "Fouet électrique": "Des chaînes qui claquent et paralysent tout ce qu'elles touchent.",
    "Lance thermique": "Sa lame fond les armures avant de les traverser.",
    "Grand planeur": "Une combinaison qui vole bien plus loin et plus vite que le planeur.",
    "Planeur à réaction": "Des ailes à moteur, pour traverser une région.",
    "Lampe d'arme": "Éclaire devant soi. Elle prend une place dans la barre.",
    "Tromblon": "Il couche tout un groupe de près, puis il faut recharger.",
    "Tromblon du pirate": "Deux fois plus de plombs, et un énorme recul.",
    "Cloueuse": "Tire sans bruit. Faible, mais ses munitions ne coûtent presque rien.",
    "Canon à clous": "Tire des clous en rafale. Un zombie touché est ralenti.",
    "Lance-flammes": "Ses cartouches brûlent un couloir entier. À éviter près des murs en bois.",
    "Lance-roquettes triple": "Plusieurs roquettes en éventail. Il vaut mieux ne pas être devant un mur.",
    "Fronde": "Des briques à lancer à la main. Faibles, mais elles assomment un zombie de loin. Chaque lancer coûte une pierre.",
    "Sarbacane": "Un dard endort un zombie pendant 5 secondes. Chaque lancer coûte une fibre.",
    "Hachette de lancer": "Un gros morceau de charbon, dur comme la pierre. On le reprend sur le corps.",
    "Javelot": "Une fusée qui part tout droit. Un seul tir peut tuer un zombie normal.",
    "Bolas": "Aveugle et immobilise un zombie pendant 7 secondes. Parfait pour fuir ou isoler une cible.",
    "Cor de guerre": "Un coup de basses et tous les zombies proches s'enfuient pendant 8 secondes. Une fois par nuit.",
    "Leurre sonore": "Elle joue là où on la lance. Les zombies y vont et la voie est libre.",
    "Cocktail incendiaire": "Le bocal se brise et met le feu au sol pendant quelques secondes.",
    "Bombe à clous": "Elle blesse tout autour et fait saigner.",
    "Disque à énergie": "Elle rebondit entre les zombies, et on la récupère après.",
    "Festin": "Toute l'équipe reçoit les bonus de repas.",
    "Pizza": "Plus de dégâts pendant 10 minutes.",
    "Seringue de combat": "Rend toute la vie d'un coup, sans s'arrêter de courir.",
    "Ration militaire": "Tous les bonus à la fois, mais seulement pour soi.",
}
IMAGES = {
    # Les matériaux que Fortnite a déjà.
    "bois": "Wood_BR_PreSeason_Common", "pierre": "Stone_BR_PreSeason_Common", "ferraille": "Metal_BR_PreSeason_Common", "os": "AnimalBones_BR_CH2S6_Common",
    "fibre": "FibrousHerbs_Creative_V1_Common", "charbon": "Coal_Creative_V1_Uncommon", "cuivre": "CopperOre_Creative_V1_Epic", "batterie": "Batteries_Creative_V1_Common",
    "corde": "SturdyTwine_Creative_V1_Uncommon", "planche": "Planks_Creative_V1_Common", "poudre": "BlastPowder_Creative_V1_Uncommon", "essence": "GasCan_BR_CH2S3_Common",
    "engrenage": "MechanicalParts_BR_CH2S6_Common", "piece": "Gold_BR_CH2S1_Common",
    "Flèche": "AmmoArrows_BR_CH2S6_Common", "Bandage": "Bandage_BR_PreSeason_Common", "Légumes grillés": "Corn_BR_CH2S3_Common",
    "Viande grillée": "Meat_BR_CH2S6_Uncommon", "Soupe": "Cabbage_BR_CH2S3_Common", "Petite potion de bouclier": "SmallShieldPotion_BR_CH1S2_Uncommon",
    "Balle légère": "AmmoLightBullets_BR_PreSeason_Common", "Balle grossière": "AmmoMediumBullets_BR_PreSeason_Common",
    "Balle lourde": "AmmoHeavyBullets_BR_PreSeason_Common", "Cartouche": "AmmoShells_BR_PreSeason_Common", "Mitraille": "AmmoShells_BR_PreSeason_Common",
    "Roquette": "AmmoRockets_BR_PreSeason_Common",
    "Gland": "Acorn_Creative_V1_Common", "Noix de coco": "Coconut_BR_CH1S8_Common", "Bombe buisson": "BigBushBomb_BR_CH4S1_Rare", "Bombe boogie": "BoogieBomb_BR_CH1S2_Rare",
    "Explosif à distance": "RemoteExplosives_BR_CH1S3_Epic", "Grenade blizzard": "BlizzardGrenade_BR_CH6S1_Rare",
    "Fronde": "Stone_BR_PreSeason_Common", "Sarbacane": "PoisonDartTrap_BR_CH1S8_Uncommon", "Hachette de lancer": "LumpOfCoal_BR_CH2S1_Common", "Javelot": "BottleRockets_BR_CH1S7_Uncommon", "Bolas": "Flashbang_Ballistic_V1_Common",
    "Cor de guerre": "BassBoost_BR_CH6S3_Epic", "Couteaux de lancer": "RustyCan_BR_CH2S1_Common", "Leurre sonore": "BoomBox_BR_CH1S7_Epic", "Cocktail incendiaire": "FireflyJar_BR_CH2S3_Rare",
    "Bombe à clous": "Dynamite_BR_CH1S6_Uncommon", "Fumigène": "SmokeGrenade_BR_CH1S1_Uncommon", "Grenade": "Grenade_BR_PreSeason_Common",
    "Grenade électrique": "ShieldBreakerEMP_BR_CH4S4_Rare", "Grenade incendiaire": "FireGrenade_Ballistic_V1_Common", "Bombe collante": "Clinger_BR_CH1S3_Uncommon",
    "Grenade givrante": "ChillerGrenade_BR_CH1S7_Common", "Grenade II": "FragGrenade_Ballistic_V1_Common", "Grenade tesla": "OverdriveGrenade_BR_CH7S2_Rare",
    "Grenade à impulsion": "ImpulseGrenade_BR_CH1S2_Rare", "Grenade toxique": "StinkBomb_BR_CH1S4_Rare",
    "Grenade à implosion": "ShockwaveGrenade_BR_CH1S5_Epic", "Disque à énergie": "UnstableBounceGrenade_BR_CH6S3_Exotic",
    "Balise de frappe": "AirStrike_BR_CH1S9_Legendary",
    "Ragoût": "RoastedChicken_Creative_V1_Uncommon", "Pain": "Banana_BR_CH1S8_Common", "Barre énergétique": "Pepper_BR_CH1S8_Common", "Trousse de soin": "MedKit_BR_PreSeason_Uncommon",
    "Potion de bouclier": "ShieldPotion_BR_PreSeason_Rare", "Festin": "PizzaParty_BR_CH3S1_Epic", "Stimulant": "SpicyFish_BR_CH2S4_Rare", "Pizza": "PizzaSlice_BR_CH3S1_Rare",
    "Seringue de combat": "MedMist_BR_CH3S1_Uncommon", "Chocolat chaud": "ThermalFish_BR_CH2S4_Legendary", "Grande potion de bouclier": "SlurpJuice_BR_CH1S1_Legendary",
    "Ration militaire": "BananaOfTheGods_BR_CH5S2_Legendary", "Pilule antitoxique": "Herb_Creative_V1_Common", "Banquet du survivant": "ChugJug_BR_CH1S2_Legendary",
}


import re
def afficher(texte):
    """Remplace les noms affichés dans un fichier Verse généré : Nom := "..." et => "..."."""
    return re.sub(r'(Nom := |=> )"([^"]+)"', lambda m: m.group(1) + '"' + NOMS.get(m.group(2), m.group(2)) + '"', texte)
