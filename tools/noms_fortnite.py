# -*- coding: utf-8 -*-
# La règle de Théo : ce qui existe dans Fortnite s'appelle et se montre comme dans Fortnite.
# Les identifiants ne changent pas (« couteau_en_silex » reste dans le code et les sauvegardes) : seul le nom affiché change.
# NOMS : nom d'origine (celui de data.py) -> nom affiché, accordé à l'objet Fortnite qui est prêté.
# IMAGES : pour ce qui n'est pas une arme portée (armes à lancer, repas, soins), l'objet Fortnite dont on prend l'image.
NOMS = {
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
}
IMAGES = {
    "Flèche": "AmmoArrows_BR_CH2S6_Common", "Bandage": "Bandage_BR_PreSeason_Common", "Légumes grillés": "Corn_BR_CH2S3_Common",
    "Viande grillée": "Meat_BR_CH2S6_Uncommon", "Soupe": "Cabbage_BR_CH2S3_Common", "Petite potion de bouclier": "SmallShieldPotion_BR_CH1S2_Uncommon",
    "Balle légère": "AmmoLightBullets_BR_PreSeason_Common", "Balle grossière": "AmmoMediumBullets_BR_PreSeason_Common",
    "Balle lourde": "AmmoHeavyBullets_BR_PreSeason_Common", "Cartouche": "AmmoShells_BR_PreSeason_Common", "Mitraille": "AmmoShells_BR_PreSeason_Common",
    "Roquette": "AmmoRockets_BR_PreSeason_Common",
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
