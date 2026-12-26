# -*- coding: utf-8 -*-
# Ce que font les objets des niveaux 18 à 80 dans le jeu. Lu par verse_data.py, qui écrit uefn/Content/donnees.verse.
# Armes portées : nom | objet Fortnite prêté | munitions Fortnite (L légère, M moyenne, H lourde, C cartouche, R roquette, F flèche, N l'arme est rendue neuve, - aucune)
#                 | notre munition | dégâts en plus | blocage en s | touche un 2e zombie | effet | portée du bonus en m
ARMES = """
Hache de pompier|SidewaysScythe_BR_CH2S8_Common|-||44|0.4|1||6
Épée courte|BasicSword_Creative_V1_Common|-||46|0|0||6
Hallebarde|SidewaysScythe_BR_CH2S8_Uncommon|-||52|0.5|1||7
Épée à deux mains|SidewaysScythe_BR_CH2S8_Rare|-||66|0.6|1||6
Matraque électrique|BasicHammer_Creative_V1_Common|-||48|2.2|0|electrique|6
Masse|BasicHammer_Creative_V1_Common|-||84|2.4|0||6
Batte électrique|TheKneecapper_BR_CH6S2_Epic|-||72|2.0|0|electrique|6
Machette chauffante|BasicSword_Creative_V1_Common|-||90|0|0|feu|6
Tronçonneuse|Chainsaw_BR_CH5S4_Epic|-||26|0.1|1||6
Marteau pneumatique|ShockwaveHammer_BR_CH4S1_Epic|-||90|1.5|1||7
Katana|KineticBlade_BR_CH4S2_Epic|-||100|0|1||7
Épée-tronçonneuse|Chainsaw_BR_CH5S4_Epic|-||48|0.2|1||6
Pic à glace|BasicSword_Creative_V1_Common|-||125|0|0|froid|6
Fouet électrique|ChainsOfHades_BR_CH5S2_Epic|-||110|0.8|1|electrique|8
Marteau à impact|TheAgelessChampionsShockwaveHammer_BR_CH4S1_Mythic|-||150|2|1||8
Lance thermique|TyphoonBlade_BR_CH6S1_Epic|-||150|0|1|feu|7
Gantelets thermiques|NitroFists_BR_CH5S3_Epic|-||150|0.8|1|feu|7
Hache à plasma|SidewaysScythe_BR_CH2S8_Legendary|-||190|0.3|1|feu|7
Lame à énergie|InfinityBlade_BR_CH1S7_Mythic|-||230|0.4|1||8
Double lame à énergie|TyphoonBlade_BR_CH6S1_Mythic|-||260|0.4|1|electrique|8
Gant électrique|SevenPowerGloves_BR_CH7S2_Epic|-||70|1.2|1|electrique|7
Scie en os|Chainsaw_BR_CH5S4_Epic|-||34|0.1|1|vol|6
Batte du champion|TheKneecapper_BR_CH6S2_Epic|-||30|1.6|1||6
Hache du bourreau|SidewaysScythe_BR_CH2S8_Rare|-||60|0.4|1|acheve|7
Katana rouge|KineticBlade_BR_CH4S2_Rare|-||95|0|1|vol|7
Faux du patient zéro|SidewaysScythe_BR_CH2S8_Mythic|-||230|0.3|1|explose|7
Arbalète à répétition|Crossbow_BR_CH1S3_Epic|F|Flèche|20|0|0||90
Cloueuse|SemiAutoSuppressedPistol_BR_CH1S2_Rare|L|clou|10|0.2|0||60
Arbalète électrique|CupidsCrossbow_BR_CH1S2_Epic|F|Flèche|44|1.6|0|electrique|90
Arc à poulies|MechanicalExplosiveBow_BR_CH2S6_Rare|F|Flèche renforcée|90|0.3|0||120
Arc de pointe|UnstableBow_BR_CH2S6_Exotic|F|Flèche de pointe|150|0.3|1||150
Arbalète magnétique|ModularBoomBolt_BR_CH5S3_Legendary|FM|Barre magnétique|190|0.6|1||150
Arc à énergie|RazsExplosiveBow_BR_CH2S6_Mythic|F|Flèche de pointe|240|0.3|1|electrique|180
Arbalète à acide|Crossbow_BR_CH1S3_Epic|F|Flèche|60|0|0|acide|90
Arc du braconnier|PrimalBow_BR_CH2S6_Rare|F|Flèche|24|0|0|saigne|90
Mousquet|HuntingRifle_BR_CH1S3_Uncommon|H|Balle grossière|10|0.4|0||120
Tromblon|MakeshiftShotgun_BR_CH2S6_Rare|C|Mitraille|6|0.3|1||20
Fusil de chasse|HuntingRifle_BR_CH1S3_Rare|H|Balle grossière|30|0.3|0||150
Fusil à pompe bricolé|MakeshiftShotgun_BR_CH2S6_Uncommon|C|Cartouche|12|0.3|1||20
Fusil d'assaut bricolé|MakeshiftRifle_BR_CH2S6_Rare|M|Balle grossière|9|0|0||90
Canon à clous|LightMachineGun_BR_CH1S3_Rare|M|clou|10|0.4|0||60
Fusil de précision|BoltActionSniperRifle_BR_PreSeason_Epic|H|Balle de fusil|110|0.5|1||300
Fusil à double canon|DoubleBarrelShotgun_BR_CH1S5_Epic|C|Cartouche|26|0.6|1||18
Carabine|InfantryRifle_BR_CH1S7_Rare|M|Balle de fusil|34|0|0||180
Fusil à pompe|PumpShotgun_BR_PreSeason_Rare|C|Cartouche|40|0.4|1||22
Fusil d'assaut|AssaultRifle_BR_PreSeason_Epic|M|Balle d'assaut|24|0|0||150
Fusil-mitrailleur|LightMachineGun_BR_CH1S3_Epic|M|Balle d'assaut|26|0|0||150
Fusil laser|PulseRifle_BR_CH2S7_Epic|M|Cartouche laser|38|0|1||200
Fusil cryogénique|SuppressedAssaultRifle_BR_CH1S5_Epic|M|Cartouche de givre|34|0|0|froid|120
Fusil anti-blindage|HeavySniperRifle_BR_CH1S5_Legendary|H|Balle lourde|320|1|1||400
Fusil à impulsion|BurstAssaultRifle_BR_CH1S4_Legendary|M|Cartouche laser|50|0.1|0||180
Fusil à pompe à énergie|CombatShotgun_BR_CH1S9_Legendary|C|Cartouche à énergie|70|0.3|1||35
Fusil d'assaut lourd|HeavyAssaultRifle_BR_CH1S6_Legendary|M|Balle d'assaut lourde|70|0.1|0||180
Fusil de précision à plasma|RailGun_BR_CH2S7_Legendary|HM|Charge de plasma|520|1|1|feu|500
Fusil à pompe à plasma|ChargeShotgun_BR_CH2S3_Legendary|C|Charge de plasma|120|0.6|1|feu|35
Fusil à plasma|CubeRifle_BR_CH7S2_Legendary|M|Charge de plasma|110|0.1|1|feu|200
Tromblon du pirate|MakeshiftShotgun_BR_CH2S6_Rare|C|Mitraille|20|0.5|1||25
Fusil des glaces|SuppressedAssaultRifle_BR_CH1S5_Legendary|M|Cartouche de givre|60|0|1|froid|150
Pistolet bricolé|SemiAutoPistol_BR_PreSeason_Common|LM|Balle grossière|10|0|0||60
Pistolet à silex|FlintKnockPistol_BR_CH1S8_Common|MH|Balle grossière|24|0.8|0||30
Mitraillette bricolée|MakeshiftSubmachineGun_BR_CH2S6_Common|L|Balle grossière|6|0|0||50
Pistolet|SemiAutoPistol_BR_PreSeason_Rare|L|Balle légère|14|0|0||80
Revolver|Revolver_BR_PreSeason_Rare|MH|Balle légère|34|0.3|0||90
Mitraillette|SubmachineGun_BR_CH2S1_Epic|L|Balle légère|14|0|0||60
Double pistolets|DualPistols_BR_CH1S4_Epic|L|Balle légère|22|0|0||60
Pistolet laser|TacticalPistol_BR_CH4S1_Epic|L|Cartouche laser|34|0|0||100
Mitraillette laser|CompactSMG_BR_CH1S5_Legendary|L|Cartouche laser|30|0|0||80
Pistolet à plasma|KymeraRayGun_BR_CH2S7_Legendary|L|Charge de plasma|60|0.1|1|feu|80
Revolver doré|SixShooter_BR_CH1S6_Epic|MH|Balle légère|60|0.4|0|acheve|100
Lance-harpon|HarpoonGun_BR_CH2S1_Rare|N|Harpon|70|1.6|0||50
Lance-lames|RipsawLauncher_BR_CH3S3_Rare|N|Lame de scie|60|0.2|1|saigne|60
Canon à glu|ExplosiveGooGun_BR_CH3S4_Rare|N|huile|15|5|1||60
Lance-flammes|DragonsBreathShotgun_BR_CH6S2_Epic|C|Réservoir de flammes|40|0|1|feu|18
Lance-grenades|GrenadeLauncher_BR_PreSeason_Legendary|R|Obus de lance-grenades|90|0.6|1||120
Mitrailleuse rotative|Minigun_BR_CH1S2_Legendary|LM|Balle lourde|34|0|0||150
Lance-mines|ProximityGrenadeLauncher_BR_CH1S9_Legendary|R|explosif|120|0.8|1||80
Lance-roquettes|RocketLauncher_BR_PreSeason_Legendary|R|Roquette|260|1|1||250
Canon sonore|ShockwaveLauncher_BR_CH2S8_Legendary|RN|batterie haute capacité|80|3|1||60
Mitrailleuse laser|SidewaysMinigun_BR_CH2S8_Legendary|LM|Cartouche laser|60|0|1||150
Canon électromagnétique|RailGun_BR_CH2S7_Epic|HM|Barre magnétique|420|1|1||400
Canon tesla|ArcLightningGun_BR_CH7S1_Legendary|LMN|batterie haute capacité|60|1|1|electrique|50
Lance-drones|Swarmstrike_BR_CH6S4_Legendary|RN|Missile|200|0.5|1||150
Canon à plasma|PlasmaCannon_BR_CH2S7_Legendary|N|Charge de plasma|400|1|1|feu|150
Canon à gravité|SevenClusterCannon_BR_CH7S2_Legendary|RN|noyau thermique|600|3|1||200
Harpon du capitaine|HarpoonGun_BR_CH2S1_Rare|N|Harpon|120|2.5|1||60
Mitrailleuse du bunker|Minigun_BR_CH1S2_Epic|LM|Balle lourde|55|0|1||180
Lance-roquettes triple|QuadLauncher_BR_CH1S6_Legendary|R|Roquette|180|1|1||250
Crochets|-|-||0|0|0||0
Planeur|Gliders_BR_CH1S7_Rare|-||0|0|0||0
Grand planeur|Wingsuit_BR_CH7S1_Epic|-||0|0|0||0
Planeur à réaction|WingsOfIcarus_BR_CH5S2_Epic|-||0|0|0||0
Réacteur dorsal|Jetpack_BR_CH1S4_Legendary|-||0|0|0||0
Leurre holographique|Decoy_BR_CH2S2_Rare|N|batterie haute capacité|0|0|0||0
Cape optique|CloakGauntlets_BR_CH4S3_Epic|-||0|0|0||0
Grappin|GrappleGlove_BR_CH3S3_Epic|-||0|0|0||0
Lampe d'arme|Flashlight_Creative_V1_Rare|-||0|0|0||0
"""
NE_PORTE_PAS = ["Crochets"]
# À lancer : nom | dégâts | vitesse | chute | délai | consommé | blocage | rayon en m | effet | durée de la zone en s | forme
JETS = """
Gland|16|3200|900|0.8|0|0.3|0||0|p_grenade
Noix de coco|32|2800|1000|1.6|0|1.5|0||0|p_grenade
Bombe buisson|20|2300|1100|1.5|1|4|5||0|p_grenade
Bombe boogie|0|2300|1100|2|1|6|6||0|p_grenade
Explosif à distance|330|2200|1100|1.5|1|1|6||0|p_grenade
Grenade blizzard|50|2400|1100|1.5|1|3|7|froid|7|p_grenade
Leurre sonore|0|2200|1100|3|1|0|0|leurre|12|p_grenade
Cocktail incendiaire|25|2300|1100|1.2|1|0|3.5|feu|7|p_bouteille
Bombe à clous|75|2300|1100|1.5|1|0.8|5|saigne|0|p_grenade
Fumigène|0|2200|1100|3|1|0|7|fumee|12|p_grenade
Grenade|110|2400|1100|1.2|1|0.8|5||0|p_grenade
Grenade électrique|50|2400|1100|1.5|1|4|5.5|electrique|0|p_grenade
Grenade incendiaire|60|2400|1100|1.5|1|0|4.5|feu|9|p_grenade
Bombe collante|210|2400|1100|1.5|1|1|4||0|p_grenade
Grenade givrante|60|2400|1100|1.5|1|3|6|froid|8|p_grenade
Grenade II|260|2500|1100|1.2|1|1.2|6||0|p_grenade
Grenade tesla|140|2500|1100|1.5|1|3|7|electrique|6|p_energie
Grenade à impulsion|180|2500|1100|1.5|1|4|8|electrique|0|p_energie
Grenade toxique|60|2500|1100|1.5|1|0|7|toxique|14|p_grenade
Grenade à implosion|420|2500|1100|1.5|1|2|8||0|p_energie
Disque à énergie|240|4200|150|1.4|0|0.4|3|electrique|0|p_disque
Balise de frappe|900|2500|1100|4|1|1|12|feu|6|p_energie
"""
# Tourelles : portée m | dégâts | délai s | rayon m | effet | munition | tirs par munition | trait | hauteur m
TOURELLES = """
Catapulte|45|60|5|3.5||pierre|1|tir|1.6
Arbalète fixe|32|40|2.2|0||Flèche|2|tir|1.3
Canon de rempart|45|130|5|4||Mitraille|1|tir|1.0
Tourelle automatique niv. 1|28|14|0.5|0||Bille de ferraille|3|tir|1.3
Tourelle automatique niv. 2|38|18|0.5|0||Balle légère|3|tir|1.3
Tourelle automatique niv. 3|40|22|0.3|0||Balle légère|4|tir|1.3
Tourelle à pompe|14|90|1.1|2.5||Cartouche|2|tir|1.3
Tourelle à acide|26|26|1.0|2.5|acide|Réservoir d'acide|30|tir_vert|1.3
Tourelle lance-flammes|15|30|0.5|3|feu|Réservoir de flammes|8|tir_feu|1.3
Tourelle lance-missiles|60|260|4|6||Missile|1|tir_feu|1.6
Tourelle givrante|24|26|0.8|4|froid|Cartouche de givre|4|tir_givre|1.3
Tourelle mitrailleuse|45|42|0.25|0||Balle lourde|5|tir|1.3
Tourelle lourde|60|380|2.5|3||Balle lourde|1|tir|1.4
Nid de drones|50|120|1.2|0||Cartouche laser|3|tir_energie|2.0
Tourelle tesla|26|110|1.0|5|electrique||0|tir_energie|2.4
Tourelle laser|60|120|0.5|0|||0|tir_energie|1.3
Tourelle à plasma|65|420|1.4|5|feu|Charge de plasma|3|tir_plasma|1.4
Baliste géante|60|260|4|0||Flèche|1|tir|2.0
Canon à impulsion|60|600|3|6|electrique||0|tir_energie|1.5
Aimant géant|30|60|1.5|8|froid||0|tir_energie|2.2
"""
# Pièges : dégâts par demi-seconde | blocage | rayon cm | effet | veut du courant | explose (rayon m, 0 sinon) | usure par coup
PIEGES = """
Fosse|14|3|150||0|0|4
Mine|280|0.8|130||0|5|0
Mine électrique|120|5|130|electrique|0|6|0
Mine à acide|160|0|130|acide|0|5|0
Mine gelante|140|5|130|froid|0|7|0
Mine à fragmentation|520|1|140||0|9|0
Mine à plasma|1100|1|140|feu|0|9|0
Plaque électrique|18|1.5|170|electrique|1|0|0
Barbelés électriques|12|1.0|200|electrique|1|0|3
Lames tournantes|45|0.2|200||1|0|3
Mur électrifié|20|1.2|230|electrique|1|0|0
Mur aimanté|14|2.0|260||1|0|0
Mur laser|120|0|220|feu|1|0|0
Barricade irradiée|60|0|230|toxique|0|0|2
Chaudron d'huile|30|0.4|230|feu|0|0|3
Ventilateur|2|0.8|420||1|0|0
Projecteur|0|0.5|700|froid|1|0|0
"""
# Tenues et boucliers
VIES = {"Cotte de mailles": 215, "Renforcée": 235, "Isolante": 250, "Lourde": 290, "Grand froid": 275, "Composite": 330, "Tactique": 370, "Filtrante": 350, "Tenue vivante": 380, "Motorisée": 450}
BOUCL = {"Bouclier renforcé": 75, "Bouclier d'acier": 100, "Bouclier magnétique": 125, "Bouclier militaire": 150, "Bouclier ultime": 200, "Bouclier du policier": 50}
SACS = {"Sac moyen": 500, "Grand sac": 1200, "Sac géant": 2500, "Sac militaire": 6000, "Sac du livreur": 400}
STOCK = {"Coffre en acier": 2000, "Coffre blindé": 6000, "Coffre quantique": 20000, "Réfrigérateur": 300, "Citerne": 600, "Armurerie": 300}
# À manger et à prendre : vie | bouclier | vie max en plus | vitesse | dégâts en plus en % | durée s | pour toute l'équipe | chaud | anti-toxique
PRISES = """
Ragoût|60|0|30|1|0|600|0|0|0
Pain|40|0|10|1|0|300|0|0|0
Barre énergétique|25|0|0|1.25|0|120|0|0|0
Trousse de soin|100|0|0|1|0|0|0|0|0
Potion de bouclier|0|50|0|1|0|0|0|0|0
Festin|100|0|60|1|0|900|1|0|0
Stimulant|20|0|0|1.4|30|60|0|0|0
Pizza|60|0|20|1|25|600|0|0|0
Seringue de combat|200|0|0|1|0|0|0|0|0
Chocolat chaud|40|0|20|1|0|900|0|1|0
Grande potion de bouclier|0|200|0|1|0|0|0|0|0
Ration militaire|120|0|60|1.2|25|900|0|1|0
Pilule antitoxique|20|0|0|1|0|900|0|0|1
Banquet du survivant|300|200|200|1.1|25|1200|1|1|0
"""
# Production par minute, à chaque joueur (en plus de ce que calcule le jeu) : machine | matériau | nombre | courant
MACHINES = """
Serre|légume|3|1
Ferme automatique|légume|8|1
Ferme automatique|graine|2|1
Pompe à eau|eau|6|1
Mine de ferraille|ferraille|3|0
Mine de charbon|charbon|5|0
Mine de soufre|soufre|4|0
Foreuse|ferraille|9|1
Foreuse|cuivre|4|1
Extracteur profond|ferraille|30|1
Extracteur profond|charbon|15|1
Extracteur profond|cuivre|10|1
Extracteur profond|soufre|10|1
Pompe à pétrole|pétrole brut|3|1
Derrick|pétrole brut|9|1
Foreuse chauffante|givre vif|4|1
Duplicateur|lingot irradié|1|1
"""
# Ce qui tourne en boucle : station | nombre par minute
BOUCLES = {"Chaîne d'assemblage": 4, "Chaîne d'assemblage II": 8, "Chaîne d'armement": 4, "Chaîne d'armement II": 8, "Four électrique": 12, "Four géant": 30, "Établi de pointe": 12, "Table de soins électrique": 3, "Cuisinière électrique": 3, "Raffinerie": 4, "Raffinerie avancée": 8, "Forge à acier": 6}
MIEUX = {"Établi": ["Établi renforcé", "Établi de pointe"], "Établi renforcé": ["Établi de pointe"], "Chaîne d'assemblage": ["Chaîne d'assemblage II", "Établi de pointe"], "Chaîne d'armement": ["Chaîne d'armement II"], "Table de soins": ["Table de soins électrique"], "Forge": ["Four électrique", "Four géant"], "Forge à acier": ["Four électrique", "Four géant"], "Four électrique": ["Four géant"], "Raffinerie": ["Raffinerie avancée"], "Marmite": ["Cuisinière électrique"], "Feu de camp": ["Marmite", "Cuisinière électrique"]}
# Véhicules : nom | appareil | essence par sortie | vie
VEHICULES = """
Moto|dirtbike|1|600
Quad|quadcrasher|1|700
Voiture|sedan|1|800
Barque à moteur|boat|1|800
Buggy|atk|1|900
Pick-up|pickup_truck|1|1200
Fourgon|armored_transport|2|1600
Camion|big_rig|2|2000
Véhicule à chenilles|valet_suv|2|2200
Blindé|armored_battle_bus|3|3500
Moto blindée|sportbike|1|1500
Autogire|helicopter|3|2000
Char d'assaut|tank|3|6000
Forteresse roulante|war_bus|4|9000
Moto à énergie|rocketracing|0|2500
Caddie|shopping_cart|0|400
Planche de surf|surfboard|0|400
Hydroglisseur|driftboard|0|900
Moto du fantôme|dirtbike2|0|1200
"""
# Pièces qui n'ont pas les réglages habituels : nom | place | vie | maximum
PLACES = """
Barricade en pierre|Objet|900|40
Barricade en métal|Objet|1500|40
Barricade blindée|Objet|4500|40
Barricade irradiée|Objet|5000|30
Barbelés électriques|Bord|600|40
Mur électrifié|Bord|1800|40
Mur aimanté|Bord|2600|20
Mur laser|Bord|5000|20
Lames tournantes|Bord|900|20
Chaudron d'huile|Objet|600|10
Porte en pierre|Bord|700|20
Porte en métal|Bord|1300|20
Herse|Bord|1900|20
Sas blindé|Bord|2800|20
Portail militaire|Bord|4800|20
Porte à énergie|Bord|6500|20
Mine|Objet|100|30
Mine électrique|Objet|100|30
Mine à acide|Objet|100|30
Mine gelante|Objet|100|30
Mine à fragmentation|Objet|100|30
Mine à plasma|Objet|100|30
Plaque électrique|Objet|600|30
Fosse|Objet|500|20
Lampe|Objet|150|20
Tapis roulant|Objet|300|30
"""
PORTES = {"Porte en pierre": ("encadrement_pierre", "porte_pierre"), "Porte en métal": ("encadrement_metal", "porte_metal"), "Herse": ("encadrement_pierre", "herse"), "Sas blindé": ("encadrement_acier", "porte_sas"), "Portail militaire": ("encadrement_blinde", "porte_militaire"), "Porte à énergie": ("encadrement_acier", "porte_energie")}
NIVEAUX_MURS = {"Métal": ("metal", 1200), "Acier": ("acier", 2200), "Blindé": ("blinde", 4000)}
# Ce qu'on peut faire avec une pièce : texte | action
UTILISER = """
Garage|Sortir un véhicule|garage
Téléporteur|Voyager|voyage
Table de cartes|Marquer les coffres|coffres
Infirmerie|Se soigner|soigner
Infirmerie de pointe|Se soigner|soigner
Bon lit|Dormir|dormir
Lits superposés|Dormir|dormir
Radio|Écouter les nouvelles|radio
Salle d'entraînement|S'entraîner|entrainer
Centre de commande|Voir l'état de la base|etat
Piscine|Se baigner|reposer
Générateur à manivelle|Tourner la manivelle|manivelle
Canon à joueurs|S'envoler|envol
Coffre en acier|Voir le sac et l'équipement|sac
Coffre blindé|Voir le sac et l'équipement|sac
Coffre quantique|Voir le sac et l'équipement|sac
Armurerie|Voir le sac et l'équipement|sac
Réfrigérateur|Voir le sac et l'équipement|sac
Marmite|Cuisiner|fabriquer
Atelier d'armes|Fabriquer des armes|fabriquer
Laboratoire|Travailler au laboratoire|fabriquer
Chaîne d'assemblage|Fabriquer|fabriquer
Chaîne d'assemblage II|Fabriquer|fabriquer
Chaîne d'armement|Fabriquer|fabriquer
Chaîne d'armement II|Fabriquer|fabriquer
Forge à acier|Fondre|fabriquer
Four électrique|Fondre|fabriquer
Four géant|Fondre|fabriquer
Raffinerie|Raffiner|fabriquer
Raffinerie avancée|Raffiner|fabriquer
Table de soins électrique|Préparer des soins|fabriquer
Cuisinière électrique|Cuisiner|fabriquer
Établi de pointe|Fabriquer|fabriquer
"""
ECLAIRE = ["Lampe", "Projecteur", "Enseigne lumineuse", "Marmite", "Four électrique", "Four géant", "Forge à acier", "Tourelle tesla", "Écran géant", "Champ de force", "Téléporteur", "Chauffage électrique", "Générateur à noyau"]

# Ce que vendent les trois marchands de passage. Le reste (électronique, chimie) va au contrebandier.
MARCHAND_METAL = "pierre, ferraille, charbon, cuivre, soufre, acier magnétique, alliage militaire, tuyau, ressort, os durci, lingot de fer, clou, engrenage, ciment, canon, roue, châssis léger, châssis lourd, lingot d'acier, lingot magnétique, acier composite, chenille, canon lourd, lingot militaire, lingot irradié, moteur simple, moteur puissant"
MARCHAND_VIE = "bois, fibre, viande, os, tissu, cuir, eau, graine, légume, conserve, verre, caoutchouc, huile, plastique, corde, planche, tissu renforcé, polymère, fibre de carbone, filtre, solvant"
