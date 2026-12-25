# Généré par tools/verse_data.py à partir de tools/data.py et tools/jeu_data.py. Ne pas modifier à la main.

using { /Fortnite.com/Itemization }
using { /Fortnite.com/Items }
using { /Fortnite.com/Weapons }
using { /UnrealEngine.com/Itemization }
using { /Verse.org/SceneGraph }
using { /Verse.org/Simulation }

arme_portee := struct<computes>:
    Id:string
    # Munitions Fortnite : L légère, M moyenne, H lourde, C cartouche, R roquette, F flèche, N l'arme est rendue neuve.
    Types:string
    Munition:string
    Degats:float
    Bloque:float
    Deuxieme:logic
    Effet:string
    Portee:float

tourelle := struct<computes>:
    Id:string
    Portee:float
    Degats:float
    Delai:float
    Rayon:float
    Effet:string
    Munition:string
    Coups:int
    Tir:string
    Hauteur:float

prise := struct<computes>:
    Id:string
    Soin:float
    Bouclier:float
    Vie:float
    Vitesse:float
    Degats:float
    Duree:float
    Equipe:logic
    Chaud:logic
    Air:logic

recette_munition := struct<computes>:
    Recette:techno
    Armes:[]string

vehicule := struct<computes>:
    Id:string
    Appareil:string
    Essence:int
    Vie:float

ArmesNouvelles:[]arme_portee = array:
    arme_portee{Id := "hache_de_pompier", Types := "", Munition := "", Degats := 44.0, Bloque := 0.4, Deuxieme := true, Effet := "", Portee := 600.0}
    arme_portee{Id := "epee_courte", Types := "", Munition := "", Degats := 46.0, Bloque := 0.0, Deuxieme := false, Effet := "", Portee := 600.0}
    arme_portee{Id := "hallebarde", Types := "", Munition := "", Degats := 52.0, Bloque := 0.5, Deuxieme := true, Effet := "", Portee := 700.0}
    arme_portee{Id := "epee_a_deux_mains", Types := "", Munition := "", Degats := 66.0, Bloque := 0.6, Deuxieme := true, Effet := "", Portee := 600.0}
    arme_portee{Id := "matraque_electrique", Types := "", Munition := "", Degats := 48.0, Bloque := 2.2, Deuxieme := false, Effet := "electrique", Portee := 600.0}
    arme_portee{Id := "masse", Types := "", Munition := "", Degats := 84.0, Bloque := 2.4, Deuxieme := false, Effet := "", Portee := 600.0}
    arme_portee{Id := "batte_electrique", Types := "", Munition := "", Degats := 72.0, Bloque := 2.0, Deuxieme := false, Effet := "electrique", Portee := 600.0}
    arme_portee{Id := "machette_chauffante", Types := "", Munition := "", Degats := 90.0, Bloque := 0.0, Deuxieme := false, Effet := "feu", Portee := 600.0}
    arme_portee{Id := "tronconneuse", Types := "", Munition := "", Degats := 26.0, Bloque := 0.1, Deuxieme := true, Effet := "", Portee := 600.0}
    arme_portee{Id := "marteau_pneumatique", Types := "", Munition := "", Degats := 90.0, Bloque := 1.5, Deuxieme := true, Effet := "", Portee := 700.0}
    arme_portee{Id := "katana", Types := "", Munition := "", Degats := 100.0, Bloque := 0.0, Deuxieme := true, Effet := "", Portee := 700.0}
    arme_portee{Id := "epee_tronconneuse", Types := "", Munition := "", Degats := 48.0, Bloque := 0.2, Deuxieme := true, Effet := "", Portee := 600.0}
    arme_portee{Id := "pic_a_glace", Types := "", Munition := "", Degats := 125.0, Bloque := 0.0, Deuxieme := false, Effet := "froid", Portee := 600.0}
    arme_portee{Id := "fouet_electrique", Types := "", Munition := "", Degats := 110.0, Bloque := 0.8, Deuxieme := true, Effet := "electrique", Portee := 800.0}
    arme_portee{Id := "marteau_a_impact", Types := "", Munition := "", Degats := 150.0, Bloque := 2.0, Deuxieme := true, Effet := "", Portee := 800.0}
    arme_portee{Id := "lance_thermique", Types := "", Munition := "", Degats := 150.0, Bloque := 0.0, Deuxieme := true, Effet := "feu", Portee := 700.0}
    arme_portee{Id := "gantelets_thermiques", Types := "", Munition := "", Degats := 150.0, Bloque := 0.8, Deuxieme := true, Effet := "feu", Portee := 700.0}
    arme_portee{Id := "hache_a_plasma", Types := "", Munition := "", Degats := 190.0, Bloque := 0.3, Deuxieme := true, Effet := "feu", Portee := 700.0}
    arme_portee{Id := "lame_a_energie", Types := "", Munition := "", Degats := 230.0, Bloque := 0.4, Deuxieme := true, Effet := "", Portee := 800.0}
    arme_portee{Id := "double_lame_a_energie", Types := "", Munition := "", Degats := 260.0, Bloque := 0.4, Deuxieme := true, Effet := "electrique", Portee := 800.0}
    arme_portee{Id := "gant_electrique", Types := "", Munition := "", Degats := 70.0, Bloque := 1.2, Deuxieme := true, Effet := "electrique", Portee := 700.0}
    arme_portee{Id := "scie_en_os", Types := "", Munition := "", Degats := 34.0, Bloque := 0.1, Deuxieme := true, Effet := "vol", Portee := 600.0}
    arme_portee{Id := "batte_du_champion", Types := "", Munition := "", Degats := 30.0, Bloque := 1.6, Deuxieme := true, Effet := "", Portee := 600.0}
    arme_portee{Id := "hache_du_bourreau", Types := "", Munition := "", Degats := 60.0, Bloque := 0.4, Deuxieme := true, Effet := "acheve", Portee := 700.0}
    arme_portee{Id := "katana_rouge", Types := "", Munition := "", Degats := 95.0, Bloque := 0.0, Deuxieme := true, Effet := "vol", Portee := 700.0}
    arme_portee{Id := "faux_du_patient_zero", Types := "", Munition := "", Degats := 230.0, Bloque := 0.3, Deuxieme := true, Effet := "explose", Portee := 700.0}
    arme_portee{Id := "arbalete_a_repetition", Types := "F", Munition := "fleche", Degats := 20.0, Bloque := 0.0, Deuxieme := false, Effet := "", Portee := 9000.0}
    arme_portee{Id := "cloueuse", Types := "L", Munition := "clou", Degats := 10.0, Bloque := 0.2, Deuxieme := false, Effet := "", Portee := 6000.0}
    arme_portee{Id := "arbalete_electrique", Types := "F", Munition := "fleche", Degats := 44.0, Bloque := 1.6, Deuxieme := false, Effet := "electrique", Portee := 9000.0}
    arme_portee{Id := "arc_a_poulies", Types := "F", Munition := "fleche_renforcee", Degats := 90.0, Bloque := 0.3, Deuxieme := false, Effet := "", Portee := 12000.0}
    arme_portee{Id := "arc_de_pointe", Types := "F", Munition := "fleche_de_pointe", Degats := 150.0, Bloque := 0.3, Deuxieme := true, Effet := "", Portee := 15000.0}
    arme_portee{Id := "arbalete_magnetique", Types := "FM", Munition := "barre_magnetique", Degats := 190.0, Bloque := 0.6, Deuxieme := true, Effet := "", Portee := 15000.0}
    arme_portee{Id := "arc_a_energie", Types := "F", Munition := "fleche_de_pointe", Degats := 240.0, Bloque := 0.3, Deuxieme := true, Effet := "electrique", Portee := 18000.0}
    arme_portee{Id := "arbalete_a_acide", Types := "F", Munition := "fleche", Degats := 60.0, Bloque := 0.0, Deuxieme := false, Effet := "acide", Portee := 9000.0}
    arme_portee{Id := "arc_du_braconnier", Types := "F", Munition := "fleche", Degats := 24.0, Bloque := 0.0, Deuxieme := false, Effet := "saigne", Portee := 9000.0}
    arme_portee{Id := "mousquet", Types := "H", Munition := "balle_grossiere", Degats := 10.0, Bloque := 0.4, Deuxieme := false, Effet := "", Portee := 12000.0}
    arme_portee{Id := "tromblon", Types := "C", Munition := "mitraille", Degats := 6.0, Bloque := 0.3, Deuxieme := true, Effet := "", Portee := 2000.0}
    arme_portee{Id := "fusil_de_chasse", Types := "H", Munition := "balle_grossiere", Degats := 30.0, Bloque := 0.3, Deuxieme := false, Effet := "", Portee := 15000.0}
    arme_portee{Id := "fusil_a_pompe_bricole", Types := "C", Munition := "cartouche", Degats := 12.0, Bloque := 0.3, Deuxieme := true, Effet := "", Portee := 2000.0}
    arme_portee{Id := "fusil_d_assaut_bricole", Types := "M", Munition := "balle_grossiere", Degats := 9.0, Bloque := 0.0, Deuxieme := false, Effet := "", Portee := 9000.0}
    arme_portee{Id := "canon_a_clous", Types := "M", Munition := "clou", Degats := 10.0, Bloque := 0.4, Deuxieme := false, Effet := "", Portee := 6000.0}
    arme_portee{Id := "fusil_de_precision", Types := "H", Munition := "balle_de_fusil", Degats := 110.0, Bloque := 0.5, Deuxieme := true, Effet := "", Portee := 30000.0}
    arme_portee{Id := "fusil_a_double_canon", Types := "C", Munition := "cartouche", Degats := 26.0, Bloque := 0.6, Deuxieme := true, Effet := "", Portee := 1800.0}
    arme_portee{Id := "carabine", Types := "M", Munition := "balle_de_fusil", Degats := 34.0, Bloque := 0.0, Deuxieme := false, Effet := "", Portee := 18000.0}
    arme_portee{Id := "fusil_a_pompe", Types := "C", Munition := "cartouche", Degats := 40.0, Bloque := 0.4, Deuxieme := true, Effet := "", Portee := 2200.0}
    arme_portee{Id := "fusil_d_assaut", Types := "M", Munition := "balle_d_assaut", Degats := 24.0, Bloque := 0.0, Deuxieme := false, Effet := "", Portee := 15000.0}
    arme_portee{Id := "fusil_mitrailleur", Types := "M", Munition := "balle_d_assaut", Degats := 26.0, Bloque := 0.0, Deuxieme := false, Effet := "", Portee := 15000.0}
    arme_portee{Id := "fusil_laser", Types := "M", Munition := "cartouche_laser", Degats := 38.0, Bloque := 0.0, Deuxieme := true, Effet := "", Portee := 20000.0}
    arme_portee{Id := "fusil_cryogenique", Types := "M", Munition := "cartouche_de_givre", Degats := 34.0, Bloque := 0.0, Deuxieme := false, Effet := "froid", Portee := 12000.0}
    arme_portee{Id := "fusil_anti_blindage", Types := "H", Munition := "balle_lourde", Degats := 320.0, Bloque := 1.0, Deuxieme := true, Effet := "", Portee := 40000.0}
    arme_portee{Id := "fusil_a_impulsion", Types := "M", Munition := "cartouche_laser", Degats := 50.0, Bloque := 0.1, Deuxieme := false, Effet := "", Portee := 18000.0}
    arme_portee{Id := "fusil_a_pompe_a_energie", Types := "C", Munition := "cartouche_a_energie", Degats := 70.0, Bloque := 0.3, Deuxieme := true, Effet := "", Portee := 3500.0}
    arme_portee{Id := "fusil_d_assaut_lourd", Types := "M", Munition := "balle_d_assaut_lourde", Degats := 70.0, Bloque := 0.1, Deuxieme := false, Effet := "", Portee := 18000.0}
    arme_portee{Id := "fusil_de_precision_a_plasma", Types := "HM", Munition := "charge_de_plasma", Degats := 520.0, Bloque := 1.0, Deuxieme := true, Effet := "feu", Portee := 50000.0}
    arme_portee{Id := "fusil_a_pompe_a_plasma", Types := "C", Munition := "charge_de_plasma", Degats := 120.0, Bloque := 0.6, Deuxieme := true, Effet := "feu", Portee := 3500.0}
    arme_portee{Id := "fusil_a_plasma", Types := "M", Munition := "charge_de_plasma", Degats := 110.0, Bloque := 0.1, Deuxieme := true, Effet := "feu", Portee := 20000.0}
    arme_portee{Id := "tromblon_du_pirate", Types := "C", Munition := "mitraille", Degats := 20.0, Bloque := 0.5, Deuxieme := true, Effet := "", Portee := 2500.0}
    arme_portee{Id := "fusil_des_glaces", Types := "M", Munition := "cartouche_de_givre", Degats := 60.0, Bloque := 0.0, Deuxieme := true, Effet := "froid", Portee := 15000.0}
    arme_portee{Id := "pistolet_bricole", Types := "LM", Munition := "balle_grossiere", Degats := 10.0, Bloque := 0.0, Deuxieme := false, Effet := "", Portee := 6000.0}
    arme_portee{Id := "pistolet_a_silex", Types := "MH", Munition := "balle_grossiere", Degats := 24.0, Bloque := 0.8, Deuxieme := false, Effet := "", Portee := 3000.0}
    arme_portee{Id := "mitraillette_bricolee", Types := "L", Munition := "balle_grossiere", Degats := 6.0, Bloque := 0.0, Deuxieme := false, Effet := "", Portee := 5000.0}
    arme_portee{Id := "pistolet", Types := "L", Munition := "balle_legere", Degats := 14.0, Bloque := 0.0, Deuxieme := false, Effet := "", Portee := 8000.0}
    arme_portee{Id := "revolver", Types := "MH", Munition := "balle_legere", Degats := 34.0, Bloque := 0.3, Deuxieme := false, Effet := "", Portee := 9000.0}
    arme_portee{Id := "mitraillette", Types := "L", Munition := "balle_legere", Degats := 14.0, Bloque := 0.0, Deuxieme := false, Effet := "", Portee := 6000.0}
    arme_portee{Id := "double_pistolets", Types := "L", Munition := "balle_legere", Degats := 22.0, Bloque := 0.0, Deuxieme := false, Effet := "", Portee := 6000.0}
    arme_portee{Id := "pistolet_laser", Types := "L", Munition := "cartouche_laser", Degats := 34.0, Bloque := 0.0, Deuxieme := false, Effet := "", Portee := 10000.0}
    arme_portee{Id := "mitraillette_laser", Types := "L", Munition := "cartouche_laser", Degats := 30.0, Bloque := 0.0, Deuxieme := false, Effet := "", Portee := 8000.0}
    arme_portee{Id := "pistolet_a_plasma", Types := "L", Munition := "charge_de_plasma", Degats := 60.0, Bloque := 0.1, Deuxieme := true, Effet := "feu", Portee := 8000.0}
    arme_portee{Id := "revolver_dore", Types := "MH", Munition := "balle_legere", Degats := 60.0, Bloque := 0.4, Deuxieme := false, Effet := "acheve", Portee := 10000.0}
    arme_portee{Id := "lance_harpon", Types := "N", Munition := "harpon", Degats := 70.0, Bloque := 1.6, Deuxieme := false, Effet := "", Portee := 5000.0}
    arme_portee{Id := "lance_lames", Types := "N", Munition := "lame_de_scie", Degats := 60.0, Bloque := 0.2, Deuxieme := true, Effet := "saigne", Portee := 6000.0}
    arme_portee{Id := "canon_a_glu", Types := "N", Munition := "huile", Degats := 15.0, Bloque := 5.0, Deuxieme := true, Effet := "", Portee := 6000.0}
    arme_portee{Id := "lance_flammes", Types := "C", Munition := "reservoir_de_flammes", Degats := 40.0, Bloque := 0.0, Deuxieme := true, Effet := "feu", Portee := 1800.0}
    arme_portee{Id := "lance_grenades", Types := "R", Munition := "obus_de_lance_grenades", Degats := 90.0, Bloque := 0.6, Deuxieme := true, Effet := "", Portee := 12000.0}
    arme_portee{Id := "mitrailleuse_rotative", Types := "LM", Munition := "balle_lourde", Degats := 34.0, Bloque := 0.0, Deuxieme := false, Effet := "", Portee := 15000.0}
    arme_portee{Id := "lance_mines", Types := "R", Munition := "explosif", Degats := 120.0, Bloque := 0.8, Deuxieme := true, Effet := "", Portee := 8000.0}
    arme_portee{Id := "lance_roquettes", Types := "R", Munition := "roquette", Degats := 260.0, Bloque := 1.0, Deuxieme := true, Effet := "", Portee := 25000.0}
    arme_portee{Id := "canon_sonore", Types := "RN", Munition := "batterie_haute_capacite", Degats := 80.0, Bloque := 3.0, Deuxieme := true, Effet := "", Portee := 6000.0}
    arme_portee{Id := "mitrailleuse_laser", Types := "LM", Munition := "cartouche_laser", Degats := 60.0, Bloque := 0.0, Deuxieme := true, Effet := "", Portee := 15000.0}
    arme_portee{Id := "canon_electromagnetique", Types := "HM", Munition := "barre_magnetique", Degats := 420.0, Bloque := 1.0, Deuxieme := true, Effet := "", Portee := 40000.0}
    arme_portee{Id := "canon_tesla", Types := "LMN", Munition := "batterie_haute_capacite", Degats := 60.0, Bloque := 1.0, Deuxieme := true, Effet := "electrique", Portee := 5000.0}
    arme_portee{Id := "lance_drones", Types := "RN", Munition := "missile", Degats := 200.0, Bloque := 0.5, Deuxieme := true, Effet := "", Portee := 15000.0}
    arme_portee{Id := "canon_a_plasma", Types := "N", Munition := "charge_de_plasma", Degats := 400.0, Bloque := 1.0, Deuxieme := true, Effet := "feu", Portee := 15000.0}
    arme_portee{Id := "canon_a_gravite", Types := "RN", Munition := "noyau_thermique", Degats := 600.0, Bloque := 3.0, Deuxieme := true, Effet := "", Portee := 20000.0}
    arme_portee{Id := "harpon_du_capitaine", Types := "N", Munition := "harpon", Degats := 120.0, Bloque := 2.5, Deuxieme := true, Effet := "", Portee := 6000.0}
    arme_portee{Id := "mitrailleuse_du_bunker", Types := "LM", Munition := "balle_lourde", Degats := 55.0, Bloque := 0.0, Deuxieme := true, Effet := "", Portee := 18000.0}
    arme_portee{Id := "lance_roquettes_triple", Types := "R", Munition := "roquette", Degats := 180.0, Bloque := 1.0, Deuxieme := true, Effet := "", Portee := 25000.0}
    arme_portee{Id := "planeur", Types := "", Munition := "", Degats := 0.0, Bloque := 0.0, Deuxieme := false, Effet := "", Portee := 0.0}
    arme_portee{Id := "grand_planeur", Types := "", Munition := "", Degats := 0.0, Bloque := 0.0, Deuxieme := false, Effet := "", Portee := 0.0}
    arme_portee{Id := "planeur_a_reaction", Types := "", Munition := "", Degats := 0.0, Bloque := 0.0, Deuxieme := false, Effet := "", Portee := 0.0}
    arme_portee{Id := "reacteur_dorsal", Types := "", Munition := "", Degats := 0.0, Bloque := 0.0, Deuxieme := false, Effet := "", Portee := 0.0}
    arme_portee{Id := "leurre_holographique", Types := "N", Munition := "batterie_haute_capacite", Degats := 0.0, Bloque := 0.0, Deuxieme := false, Effet := "", Portee := 0.0}
    arme_portee{Id := "cape_optique", Types := "", Munition := "", Degats := 0.0, Bloque := 0.0, Deuxieme := false, Effet := "", Portee := 0.0}
    arme_portee{Id := "grappin", Types := "", Munition := "", Degats := 0.0, Bloque := 0.0, Deuxieme := false, Effet := "", Portee := 0.0}
    arme_portee{Id := "lampe_d_arme", Types := "", Munition := "", Degats := 0.0, Bloque := 0.0, Deuxieme := false, Effet := "", Portee := 0.0}

ItemNouveau(Id:string)<transacts><decides>:entity =
    case (Id):
        "hache_de_pompier" => SidewaysScythe_BR_CH2S8_Common{}
        "epee_courte" => BasicSword_Creative_V1_Common{}
        "hallebarde" => SidewaysScythe_BR_CH2S8_Uncommon{}
        "epee_a_deux_mains" => SidewaysScythe_BR_CH2S8_Rare{}
        "matraque_electrique" => BasicHammer_Creative_V1_Common{}
        "masse" => BasicHammer_Creative_V1_Common{}
        "batte_electrique" => TheKneecapper_BR_CH6S2_Epic{}
        "machette_chauffante" => BasicSword_Creative_V1_Common{}
        "tronconneuse" => Chainsaw_BR_CH5S4_Epic{}
        "marteau_pneumatique" => ShockwaveHammer_BR_CH4S1_Epic{}
        "katana" => KineticBlade_BR_CH4S2_Epic{}
        "epee_tronconneuse" => Chainsaw_BR_CH5S4_Epic{}
        "pic_a_glace" => BasicSword_Creative_V1_Common{}
        "fouet_electrique" => ChainsOfHades_BR_CH5S2_Epic{}
        "marteau_a_impact" => TheAgelessChampionsShockwaveHammer_BR_CH4S1_Mythic{}
        "lance_thermique" => TyphoonBlade_BR_CH6S1_Epic{}
        "gantelets_thermiques" => NitroFists_BR_CH5S3_Epic{}
        "hache_a_plasma" => SidewaysScythe_BR_CH2S8_Legendary{}
        "lame_a_energie" => InfinityBlade_BR_CH1S7_Mythic{}
        "double_lame_a_energie" => TyphoonBlade_BR_CH6S1_Mythic{}
        "gant_electrique" => SevenPowerGloves_BR_CH7S2_Epic{}
        "scie_en_os" => Chainsaw_BR_CH5S4_Epic{}
        "batte_du_champion" => TheKneecapper_BR_CH6S2_Epic{}
        "hache_du_bourreau" => SidewaysScythe_BR_CH2S8_Rare{}
        "katana_rouge" => KineticBlade_BR_CH4S2_Rare{}
        "faux_du_patient_zero" => SidewaysScythe_BR_CH2S8_Mythic{}
        "arbalete_a_repetition" => Crossbow_BR_CH1S3_Epic{}
        "cloueuse" => SemiAutoSuppressedPistol_BR_CH1S2_Rare{}
        "arbalete_electrique" => CupidsCrossbow_BR_CH1S2_Epic{}
        "arc_a_poulies" => MechanicalExplosiveBow_BR_CH2S6_Rare{}
        "arc_de_pointe" => UnstableBow_BR_CH2S6_Exotic{}
        "arbalete_magnetique" => ModularBoomBolt_BR_CH5S3_Legendary{}
        "arc_a_energie" => RazsExplosiveBow_BR_CH2S6_Mythic{}
        "arbalete_a_acide" => Crossbow_BR_CH1S3_Epic{}
        "arc_du_braconnier" => PrimalBow_BR_CH2S6_Rare{}
        "mousquet" => HuntingRifle_BR_CH1S3_Uncommon{}
        "tromblon" => MakeshiftShotgun_BR_CH2S6_Rare{}
        "fusil_de_chasse" => HuntingRifle_BR_CH1S3_Rare{}
        "fusil_a_pompe_bricole" => MakeshiftShotgun_BR_CH2S6_Uncommon{}
        "fusil_d_assaut_bricole" => MakeshiftRifle_BR_CH2S6_Rare{}
        "canon_a_clous" => LightMachineGun_BR_CH1S3_Rare{}
        "fusil_de_precision" => BoltActionSniperRifle_BR_PreSeason_Epic{}
        "fusil_a_double_canon" => DoubleBarrelShotgun_BR_CH1S5_Epic{}
        "carabine" => InfantryRifle_BR_CH1S7_Rare{}
        "fusil_a_pompe" => PumpShotgun_BR_PreSeason_Rare{}
        "fusil_d_assaut" => AssaultRifle_BR_PreSeason_Epic{}
        "fusil_mitrailleur" => LightMachineGun_BR_CH1S3_Epic{}
        "fusil_laser" => PulseRifle_BR_CH2S7_Epic{}
        "fusil_cryogenique" => SuppressedAssaultRifle_BR_CH1S5_Epic{}
        "fusil_anti_blindage" => HeavySniperRifle_BR_CH1S5_Legendary{}
        "fusil_a_impulsion" => BurstAssaultRifle_BR_CH1S4_Legendary{}
        "fusil_a_pompe_a_energie" => CombatShotgun_BR_CH1S9_Legendary{}
        "fusil_d_assaut_lourd" => HeavyAssaultRifle_BR_CH1S6_Legendary{}
        "fusil_de_precision_a_plasma" => RailGun_BR_CH2S7_Legendary{}
        "fusil_a_pompe_a_plasma" => ChargeShotgun_BR_CH2S3_Legendary{}
        "fusil_a_plasma" => CubeRifle_BR_CH7S2_Legendary{}
        "tromblon_du_pirate" => MakeshiftShotgun_BR_CH2S6_Rare{}
        "fusil_des_glaces" => SuppressedAssaultRifle_BR_CH1S5_Legendary{}
        "pistolet_bricole" => SemiAutoPistol_BR_PreSeason_Common{}
        "pistolet_a_silex" => FlintKnockPistol_BR_CH1S8_Common{}
        "mitraillette_bricolee" => MakeshiftSubmachineGun_BR_CH2S6_Common{}
        "pistolet" => SemiAutoPistol_BR_PreSeason_Rare{}
        "revolver" => Revolver_BR_PreSeason_Rare{}
        "mitraillette" => SubmachineGun_BR_CH2S1_Epic{}
        "double_pistolets" => DualPistols_BR_CH1S4_Epic{}
        "pistolet_laser" => TacticalPistol_BR_CH4S1_Epic{}
        "mitraillette_laser" => CompactSMG_BR_CH1S5_Legendary{}
        "pistolet_a_plasma" => KymeraRayGun_BR_CH2S7_Legendary{}
        "revolver_dore" => SixShooter_BR_CH1S6_Epic{}
        "lance_harpon" => HarpoonGun_BR_CH2S1_Rare{}
        "lance_lames" => RipsawLauncher_BR_CH3S3_Rare{}
        "canon_a_glu" => ExplosiveGooGun_BR_CH3S4_Rare{}
        "lance_flammes" => DragonsBreathShotgun_BR_CH6S2_Epic{}
        "lance_grenades" => GrenadeLauncher_BR_PreSeason_Legendary{}
        "mitrailleuse_rotative" => Minigun_BR_CH1S2_Legendary{}
        "lance_mines" => ProximityGrenadeLauncher_BR_CH1S9_Legendary{}
        "lance_roquettes" => RocketLauncher_BR_PreSeason_Legendary{}
        "canon_sonore" => ShockwaveLauncher_BR_CH2S8_Legendary{}
        "mitrailleuse_laser" => SidewaysMinigun_BR_CH2S8_Legendary{}
        "canon_electromagnetique" => RailGun_BR_CH2S7_Epic{}
        "canon_tesla" => ArcLightningGun_BR_CH7S1_Legendary{}
        "lance_drones" => Swarmstrike_BR_CH6S4_Legendary{}
        "canon_a_plasma" => PlasmaCannon_BR_CH2S7_Legendary{}
        "canon_a_gravite" => SevenClusterCannon_BR_CH7S2_Legendary{}
        "harpon_du_capitaine" => HarpoonGun_BR_CH2S1_Rare{}
        "mitrailleuse_du_bunker" => Minigun_BR_CH1S2_Epic{}
        "lance_roquettes_triple" => QuadLauncher_BR_CH1S6_Legendary{}
        "planeur" => Gliders_BR_CH1S7_Rare{}
        "grand_planeur" => Wingsuit_BR_CH7S1_Epic{}
        "planeur_a_reaction" => WingsOfIcarus_BR_CH5S2_Epic{}
        "reacteur_dorsal" => Jetpack_BR_CH1S4_Legendary{}
        "leurre_holographique" => Decoy_BR_CH2S2_Rare{}
        "cape_optique" => CloakGauntlets_BR_CH4S3_Epic{}
        "grappin" => GrappleGlove_BR_CH3S3_Epic{}
        "lampe_d_arme" => Flashlight_Creative_V1_Rare{}
        _ =>
            false?
            BasicHammer_Creative_V1_Common{}

JetsNouveaux:[]arme_de_jet = array:
    arme_de_jet{Id := "leurre_sonore", Degats := 0.0, Vitesse := 2200.0, Chute := 1100.0, Delai := 3.0, Munition := "leurre_sonore", Bloque := 0.0, Rayon := 0.0, Effet := "leurre", Duree := 12.0, Forme := "p_grenade"}
    arme_de_jet{Id := "cocktail_incendiaire", Degats := 25.0, Vitesse := 2300.0, Chute := 1100.0, Delai := 1.2, Munition := "cocktail_incendiaire", Bloque := 0.0, Rayon := 350.0, Effet := "feu", Duree := 7.0, Forme := "p_bouteille"}
    arme_de_jet{Id := "bombe_a_clous", Degats := 75.0, Vitesse := 2300.0, Chute := 1100.0, Delai := 1.5, Munition := "bombe_a_clous", Bloque := 0.8, Rayon := 500.0, Effet := "saigne", Duree := 0.0, Forme := "p_grenade"}
    arme_de_jet{Id := "fumigene", Degats := 0.0, Vitesse := 2200.0, Chute := 1100.0, Delai := 3.0, Munition := "fumigene", Bloque := 0.0, Rayon := 700.0, Effet := "fumee", Duree := 12.0, Forme := "p_grenade"}
    arme_de_jet{Id := "grenade", Degats := 110.0, Vitesse := 2400.0, Chute := 1100.0, Delai := 1.2, Munition := "grenade", Bloque := 0.8, Rayon := 500.0, Effet := "", Duree := 0.0, Forme := "p_grenade"}
    arme_de_jet{Id := "grenade_electrique", Degats := 50.0, Vitesse := 2400.0, Chute := 1100.0, Delai := 1.5, Munition := "grenade_electrique", Bloque := 4.0, Rayon := 550.0, Effet := "electrique", Duree := 0.0, Forme := "p_grenade"}
    arme_de_jet{Id := "grenade_incendiaire", Degats := 60.0, Vitesse := 2400.0, Chute := 1100.0, Delai := 1.5, Munition := "grenade_incendiaire", Bloque := 0.0, Rayon := 450.0, Effet := "feu", Duree := 9.0, Forme := "p_grenade"}
    arme_de_jet{Id := "bombe_collante", Degats := 210.0, Vitesse := 2400.0, Chute := 1100.0, Delai := 1.5, Munition := "bombe_collante", Bloque := 1.0, Rayon := 400.0, Effet := "", Duree := 0.0, Forme := "p_grenade"}
    arme_de_jet{Id := "grenade_givrante", Degats := 60.0, Vitesse := 2400.0, Chute := 1100.0, Delai := 1.5, Munition := "grenade_givrante", Bloque := 3.0, Rayon := 600.0, Effet := "froid", Duree := 8.0, Forme := "p_grenade"}
    arme_de_jet{Id := "grenade_ii", Degats := 260.0, Vitesse := 2500.0, Chute := 1100.0, Delai := 1.2, Munition := "grenade_ii", Bloque := 1.2, Rayon := 600.0, Effet := "", Duree := 0.0, Forme := "p_grenade"}
    arme_de_jet{Id := "grenade_tesla", Degats := 140.0, Vitesse := 2500.0, Chute := 1100.0, Delai := 1.5, Munition := "grenade_tesla", Bloque := 3.0, Rayon := 700.0, Effet := "electrique", Duree := 6.0, Forme := "p_energie"}
    arme_de_jet{Id := "grenade_a_impulsion", Degats := 180.0, Vitesse := 2500.0, Chute := 1100.0, Delai := 1.5, Munition := "grenade_a_impulsion", Bloque := 4.0, Rayon := 800.0, Effet := "electrique", Duree := 0.0, Forme := "p_energie"}
    arme_de_jet{Id := "grenade_toxique", Degats := 60.0, Vitesse := 2500.0, Chute := 1100.0, Delai := 1.5, Munition := "grenade_toxique", Bloque := 0.0, Rayon := 700.0, Effet := "toxique", Duree := 14.0, Forme := "p_grenade"}
    arme_de_jet{Id := "grenade_a_implosion", Degats := 420.0, Vitesse := 2500.0, Chute := 1100.0, Delai := 1.5, Munition := "grenade_a_implosion", Bloque := 2.0, Rayon := 800.0, Effet := "", Duree := 0.0, Forme := "p_energie"}
    arme_de_jet{Id := "disque_a_energie", Degats := 240.0, Vitesse := 4200.0, Chute := 150.0, Delai := 1.4, Munition := "", Bloque := 0.4, Rayon := 300.0, Effet := "electrique", Duree := 0.0, Forme := "p_disque"}
    arme_de_jet{Id := "balise_de_frappe", Degats := 900.0, Vitesse := 2500.0, Chute := 1100.0, Delai := 4.0, Munition := "balise_de_frappe", Bloque := 1.0, Rayon := 1200.0, Effet := "feu", Duree := 6.0, Forme := "p_energie"}

Tourelles:[]tourelle = array:
    tourelle{Id := "catapulte", Portee := 4500.0, Degats := 60.0, Delai := 5.0, Rayon := 350.0, Effet := "", Munition := "pierre", Coups := 1, Tir := "tir", Hauteur := 160.0}
    tourelle{Id := "arbalete_fixe", Portee := 3200.0, Degats := 40.0, Delai := 2.2, Rayon := 0.0, Effet := "", Munition := "fleche", Coups := 2, Tir := "tir", Hauteur := 130.0}
    tourelle{Id := "canon_de_rempart", Portee := 4500.0, Degats := 130.0, Delai := 5.0, Rayon := 400.0, Effet := "", Munition := "mitraille", Coups := 1, Tir := "tir", Hauteur := 100.0}
    tourelle{Id := "tourelle_automatique_niv_1", Portee := 2800.0, Degats := 14.0, Delai := 0.5, Rayon := 0.0, Effet := "", Munition := "bille_de_ferraille", Coups := 3, Tir := "tir", Hauteur := 130.0}
    tourelle{Id := "tourelle_automatique_niv_2", Portee := 3800.0, Degats := 18.0, Delai := 0.5, Rayon := 0.0, Effet := "", Munition := "balle_legere", Coups := 3, Tir := "tir", Hauteur := 130.0}
    tourelle{Id := "tourelle_automatique_niv_3", Portee := 4000.0, Degats := 22.0, Delai := 0.3, Rayon := 0.0, Effet := "", Munition := "balle_legere", Coups := 4, Tir := "tir", Hauteur := 130.0}
    tourelle{Id := "tourelle_a_pompe", Portee := 1400.0, Degats := 90.0, Delai := 1.1, Rayon := 250.0, Effet := "", Munition := "cartouche", Coups := 2, Tir := "tir", Hauteur := 130.0}
    tourelle{Id := "tourelle_a_acide", Portee := 2600.0, Degats := 26.0, Delai := 1.0, Rayon := 250.0, Effet := "acide", Munition := "reservoir_d_acide", Coups := 30, Tir := "tir_vert", Hauteur := 130.0}
    tourelle{Id := "tourelle_lance_flammes", Portee := 1500.0, Degats := 30.0, Delai := 0.5, Rayon := 300.0, Effet := "feu", Munition := "reservoir_de_flammes", Coups := 8, Tir := "tir_feu", Hauteur := 130.0}
    tourelle{Id := "tourelle_lance_missiles", Portee := 6000.0, Degats := 260.0, Delai := 4.0, Rayon := 600.0, Effet := "", Munition := "missile", Coups := 1, Tir := "tir_feu", Hauteur := 160.0}
    tourelle{Id := "tourelle_givrante", Portee := 2400.0, Degats := 26.0, Delai := 0.8, Rayon := 400.0, Effet := "froid", Munition := "cartouche_de_givre", Coups := 4, Tir := "tir_givre", Hauteur := 130.0}
    tourelle{Id := "tourelle_mitrailleuse", Portee := 4500.0, Degats := 42.0, Delai := 0.25, Rayon := 0.0, Effet := "", Munition := "balle_lourde", Coups := 5, Tir := "tir", Hauteur := 130.0}
    tourelle{Id := "tourelle_lourde", Portee := 6000.0, Degats := 380.0, Delai := 2.5, Rayon := 300.0, Effet := "", Munition := "balle_lourde", Coups := 1, Tir := "tir", Hauteur := 140.0}
    tourelle{Id := "nid_de_drones", Portee := 5000.0, Degats := 120.0, Delai := 1.2, Rayon := 0.0, Effet := "", Munition := "cartouche_laser", Coups := 3, Tir := "tir_energie", Hauteur := 200.0}
    tourelle{Id := "tourelle_tesla", Portee := 2600.0, Degats := 110.0, Delai := 1.0, Rayon := 500.0, Effet := "electrique", Munition := "", Coups := 0, Tir := "tir_energie", Hauteur := 240.0}
    tourelle{Id := "tourelle_laser", Portee := 6000.0, Degats := 120.0, Delai := 0.5, Rayon := 0.0, Effet := "", Munition := "", Coups := 0, Tir := "tir_energie", Hauteur := 130.0}
    tourelle{Id := "tourelle_a_plasma", Portee := 6500.0, Degats := 420.0, Delai := 1.4, Rayon := 500.0, Effet := "feu", Munition := "charge_de_plasma", Coups := 3, Tir := "tir_plasma", Hauteur := 140.0}
    tourelle{Id := "baliste_geante", Portee := 6000.0, Degats := 260.0, Delai := 4.0, Rayon := 0.0, Effet := "", Munition := "fleche", Coups := 1, Tir := "tir", Hauteur := 200.0}
    tourelle{Id := "canon_a_impulsion", Portee := 6000.0, Degats := 600.0, Delai := 3.0, Rayon := 600.0, Effet := "electrique", Munition := "", Coups := 0, Tir := "tir_energie", Hauteur := 150.0}
    tourelle{Id := "aimant_geant", Portee := 3000.0, Degats := 60.0, Delai := 1.5, Rayon := 800.0, Effet := "froid", Munition := "", Coups := 0, Tir := "tir_energie", Hauteur := 220.00}

PiegesNouveaux:[]piege = array:
    piege{Id := "fosse", Degats := 14.0, Bloque := 3.0, Rayon := 150.0, Effet := "", Courant := false, Explose := 0.0, Usure := 4.0}
    piege{Id := "mine", Degats := 280.0, Bloque := 0.8, Rayon := 130.0, Effet := "", Courant := false, Explose := 500.0, Usure := 0.0}
    piege{Id := "mine_electrique", Degats := 120.0, Bloque := 5.0, Rayon := 130.0, Effet := "electrique", Courant := false, Explose := 600.0, Usure := 0.0}
    piege{Id := "mine_a_acide", Degats := 160.0, Bloque := 0.0, Rayon := 130.0, Effet := "acide", Courant := false, Explose := 500.0, Usure := 0.0}
    piege{Id := "mine_gelante", Degats := 140.0, Bloque := 5.0, Rayon := 130.0, Effet := "froid", Courant := false, Explose := 700.0, Usure := 0.0}
    piege{Id := "mine_a_fragmentation", Degats := 520.0, Bloque := 1.0, Rayon := 140.0, Effet := "", Courant := false, Explose := 900.0, Usure := 0.0}
    piege{Id := "mine_a_plasma", Degats := 1100.0, Bloque := 1.0, Rayon := 140.0, Effet := "feu", Courant := false, Explose := 900.0, Usure := 0.0}
    piege{Id := "plaque_electrique", Degats := 18.0, Bloque := 1.5, Rayon := 170.0, Effet := "electrique", Courant := true, Explose := 0.0, Usure := 0.0}
    piege{Id := "barbeles_electriques", Degats := 12.0, Bloque := 1.0, Rayon := 200.0, Effet := "electrique", Courant := true, Explose := 0.0, Usure := 3.0}
    piege{Id := "lames_tournantes", Degats := 45.0, Bloque := 0.2, Rayon := 200.0, Effet := "", Courant := true, Explose := 0.0, Usure := 3.0}
    piege{Id := "mur_electrifie", Degats := 20.0, Bloque := 1.2, Rayon := 230.0, Effet := "electrique", Courant := true, Explose := 0.0, Usure := 0.0}
    piege{Id := "mur_aimante", Degats := 14.0, Bloque := 2.0, Rayon := 260.0, Effet := "", Courant := true, Explose := 0.0, Usure := 0.0}
    piege{Id := "mur_laser", Degats := 120.0, Bloque := 0.0, Rayon := 220.0, Effet := "feu", Courant := true, Explose := 0.0, Usure := 0.0}
    piege{Id := "barricade_irradiee", Degats := 60.0, Bloque := 0.0, Rayon := 230.0, Effet := "toxique", Courant := false, Explose := 0.0, Usure := 2.0}
    piege{Id := "chaudron_d_huile", Degats := 30.0, Bloque := 0.4, Rayon := 230.0, Effet := "feu", Courant := false, Explose := 0.0, Usure := 3.0}
    piege{Id := "ventilateur", Degats := 2.0, Bloque := 0.8, Rayon := 420.0, Effet := "", Courant := true, Explose := 0.0, Usure := 0.0}
    piege{Id := "projecteur", Degats := 0.0, Bloque := 0.5, Rayon := 700.0, Effet := "froid", Courant := true, Explose := 0.0, Usure := 0.0}

Prises:[]prise = array:
    prise{Id := "ragout", Soin := 60.0, Bouclier := 0.0, Vie := 30.0, Vitesse := 1.0, Degats := 0.0, Duree := 600.0, Equipe := false, Chaud := false, Air := false}
    prise{Id := "pain", Soin := 40.0, Bouclier := 0.0, Vie := 10.0, Vitesse := 1.0, Degats := 0.0, Duree := 300.0, Equipe := false, Chaud := false, Air := false}
    prise{Id := "barre_energetique", Soin := 25.0, Bouclier := 0.0, Vie := 0.0, Vitesse := 1.25, Degats := 0.0, Duree := 120.0, Equipe := false, Chaud := false, Air := false}
    prise{Id := "trousse_de_soin", Soin := 100.0, Bouclier := 0.0, Vie := 0.0, Vitesse := 1.0, Degats := 0.0, Duree := 0.0, Equipe := false, Chaud := false, Air := false}
    prise{Id := "potion_de_bouclier", Soin := 0.0, Bouclier := 50.0, Vie := 0.0, Vitesse := 1.0, Degats := 0.0, Duree := 0.0, Equipe := false, Chaud := false, Air := false}
    prise{Id := "festin", Soin := 100.0, Bouclier := 0.0, Vie := 60.0, Vitesse := 1.0, Degats := 0.0, Duree := 900.0, Equipe := true, Chaud := false, Air := false}
    prise{Id := "stimulant", Soin := 20.0, Bouclier := 0.0, Vie := 0.0, Vitesse := 1.4, Degats := 30.0, Duree := 60.0, Equipe := false, Chaud := false, Air := false}
    prise{Id := "pizza", Soin := 60.0, Bouclier := 0.0, Vie := 20.0, Vitesse := 1.0, Degats := 25.0, Duree := 600.0, Equipe := false, Chaud := false, Air := false}
    prise{Id := "seringue_de_combat", Soin := 200.0, Bouclier := 0.0, Vie := 0.0, Vitesse := 1.0, Degats := 0.0, Duree := 0.0, Equipe := false, Chaud := false, Air := false}
    prise{Id := "chocolat_chaud", Soin := 40.0, Bouclier := 0.0, Vie := 20.0, Vitesse := 1.0, Degats := 0.0, Duree := 900.0, Equipe := false, Chaud := true, Air := false}
    prise{Id := "grande_potion_de_bouclier", Soin := 0.0, Bouclier := 200.0, Vie := 0.0, Vitesse := 1.0, Degats := 0.0, Duree := 0.0, Equipe := false, Chaud := false, Air := false}
    prise{Id := "ration_militaire", Soin := 120.0, Bouclier := 0.0, Vie := 60.0, Vitesse := 1.2, Degats := 25.0, Duree := 900.0, Equipe := false, Chaud := true, Air := false}
    prise{Id := "pilule_antitoxique", Soin := 20.0, Bouclier := 0.0, Vie := 0.0, Vitesse := 1.0, Degats := 0.0, Duree := 900.0, Equipe := false, Chaud := false, Air := true}
    prise{Id := "banquet_du_survivant", Soin := 300.0, Bouclier := 200.0, Vie := 200.0, Vitesse := 1.1, Degats := 25.0, Duree := 1200.0, Equipe := true, Chaud := true, Air := false}

MachinesNouvelles:[]machine = array:
    machine{Id := "serre", Donne := "legume", Nombre := 3, Courant := true}
    machine{Id := "ferme_automatique", Donne := "legume", Nombre := 8, Courant := true}
    machine{Id := "ferme_automatique", Donne := "graine", Nombre := 2, Courant := true}
    machine{Id := "pompe_a_eau", Donne := "eau", Nombre := 6, Courant := true}
    machine{Id := "mine_de_ferraille", Donne := "ferraille", Nombre := 3, Courant := false}
    machine{Id := "mine_de_charbon", Donne := "charbon", Nombre := 5, Courant := false}
    machine{Id := "mine_de_soufre", Donne := "soufre", Nombre := 4, Courant := false}
    machine{Id := "foreuse", Donne := "ferraille", Nombre := 9, Courant := true}
    machine{Id := "foreuse", Donne := "cuivre", Nombre := 4, Courant := true}
    machine{Id := "extracteur_profond", Donne := "ferraille", Nombre := 30, Courant := true}
    machine{Id := "extracteur_profond", Donne := "charbon", Nombre := 15, Courant := true}
    machine{Id := "extracteur_profond", Donne := "cuivre", Nombre := 10, Courant := true}
    machine{Id := "extracteur_profond", Donne := "soufre", Nombre := 10, Courant := true}
    machine{Id := "pompe_a_petrole", Donne := "petrole_brut", Nombre := 3, Courant := true}
    machine{Id := "derrick", Donne := "petrole_brut", Nombre := 9, Courant := true}
    machine{Id := "foreuse_chauffante", Donne := "givre_vif", Nombre := 4, Courant := true}
    machine{Id := "duplicateur", Donne := "lingot_irradie", Nombre := 1, Courant := true}

# Courant produit (positif) ou demandé (négatif) par chaque pièce.
CourantDe:[string]int = map:
    "generateur_a_manivelle" => 5
    "generateur_a_essence" => 20
    "generateur_a_charbon" => 30
    "batterie_de_stockage" => 0
    "panneau_solaire" => 15
    "eolienne" => 30
    "grand_generateur" => 150
    "generateur_a_noyau" => 600
    "potager" => 0
    "serre" => -3
    "ferme_automatique" => -20
    "camp_de_bucherons" => 0
    "carriere_de_pierre" => 0
    "collecteur_d_eau" => 0
    "pompe_a_eau" => -3
    "mine_de_ferraille" => 0
    "mine_de_charbon" => 0
    "mine_de_soufre" => 0
    "foreuse" => -15
    "extracteur_profond" => -60
    "foreuse_chauffante" => -60
    "pompe_a_petrole" => -20
    "derrick" => -50
    "raffinerie" => -20
    "raffinerie_avancee" => -60
    "broyeur" => 0
    "chaine_d_assemblage" => -10
    "chaine_d_assemblage_ii" => -25
    "chaine_d_armement" => -10
    "chaine_d_armement_ii" => -25
    "cuisiniere_electrique" => -10
    "table_de_soins_electrique" => -10
    "four_electrique" => -30
    "four_geant" => -80
    "etabli_de_pointe" => -40
    "tapis_roulant" => -1
    "refrigerateur" => -5
    "lampe" => -1
    "enseigne_lumineuse" => -2
    "chauffage_electrique" => -10
    "infirmerie_de_pointe" => -20
    "purificateur_d_air" => -120
    "barbeles_electriques" => -3
    "lames_tournantes" => -6
    "mur_electrifie" => -8
    "mur_aimante" => -10
    "plaque_electrique" => -4
    "sas_blinde" => -5
    "portail_militaire" => -5
    "tourelle_automatique_niv_1" => -3
    "tourelle_automatique_niv_2" => -4
    "tourelle_automatique_niv_3" => -6
    "aimant_geant" => -60
    "tourelle_a_pompe" => -6
    "tourelle_a_acide" => -6
    "tourelle_lance_missiles" => -15
    "tourelle_lance_flammes" => -10
    "tourelle_givrante" => -15
    "tourelle_lourde" => -20
    "canon_a_impulsion" => -100
    "tourelle_laser" => -80
    "projecteur" => -3
    "sirene_leurre" => -3
    "ventilateur" => -5
    "robot_de_reparation" => -15
    "drone_de_surveillance" => -10
    "champ_de_force" => -200
    "tourelle_tesla" => -40
    "tourelle_mitrailleuse" => -20
    "nid_de_drones" => -40
    "tourelle_a_plasma" => -90
    "mur_laser" => -15
    "porte_a_energie" => -10
    "centre_de_commande" => -10
    "duplicateur" => -150
    "ecran_geant" => -3
    "teleporteur" => -50

ViesDesTenues:[string]float = map:
    "cotte_de_mailles" => 215.0
    "renforcee" => 235.0
    "isolante" => 250.0
    "lourde" => 290.0
    "grand_froid" => 275.0
    "composite" => 330.0
    "tactique" => 370.0
    "filtrante" => 350.0
    "tenue_vivante" => 380.0
    "motorisee" => 450.0

BoucliersNouveaux:[string]float = map:
    "bouclier_renforce" => 75.0
    "bouclier_d_acier" => 100.0
    "bouclier_magnetique" => 125.0
    "bouclier_militaire" => 150.0
    "bouclier_ultime" => 200.0
    "bouclier_du_policier" => 50.0

SacsNouveaux:[string]int = map:
    "sac_moyen" => 500
    "grand_sac" => 1200
    "sac_geant" => 2500
    "sac_militaire" => 6000
    "sac_du_livreur" => 400

StockNouveau:[string]int = map:
    "coffre_en_acier" => 2000
    "coffre_blinde" => 6000
    "coffre_quantique" => 20000
    "refrigerateur" => 300
    "citerne" => 600
    "armurerie" => 300

# Stations qui refabriquent toutes seules ce qu'on leur a demandé : nombre par minute.
Boucles:[string]int = map:
    "chaine_d_assemblage" => 4
    "chaine_d_assemblage_ii" => 8
    "chaine_d_armement" => 4
    "chaine_d_armement_ii" => 8
    "four_electrique" => 12
    "four_geant" => 30
    "etabli_de_pointe" => 12
    "table_de_soins_electrique" => 3
    "cuisiniere_electrique" => 3
    "raffinerie" => 4
    "raffinerie_avancee" => 8
    "forge_a_acier" => 6

# Une meilleure station remplace la petite.
MeilleuresStations:[string][]string = map:
    "etabli" => array{"etabli_renforce", "etabli_de_pointe"}
    "etabli_renforce" => array{"etabli_de_pointe"}
    "chaine_d_assemblage" => array{"chaine_d_assemblage_ii", "etabli_de_pointe"}
    "chaine_d_armement" => array{"chaine_d_armement_ii"}
    "table_de_soins" => array{"table_de_soins_electrique"}
    "forge" => array{"four_electrique", "four_geant"}
    "forge_a_acier" => array{"four_electrique", "four_geant"}
    "four_electrique" => array{"four_geant"}
    "raffinerie" => array{"raffinerie_avancee"}
    "marmite" => array{"cuisiniere_electrique"}
    "feu_de_camp" => array{"marmite", "cuisiniere_electrique"}

Munitions:[]recette_munition = array:
    recette_munition{Recette := techno{Niveau := 23, Points := 0, Id := "balle_grossiere", Nom := "Balle grossière", Station := "atelier_d_armes", Quantite := 20, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 1}, ingredient{Id := "poudre", Nombre := 1}}}, Armes := array{"mousquet", "fusil_de_chasse", "fusil_d_assaut_bricole", "pistolet_bricole", "pistolet_a_silex", "mitraillette_bricolee"}}
    recette_munition{Recette := techno{Niveau := 24, Points := 0, Id := "mitraille", Nom := "Mitraille", Station := "atelier_d_armes", Quantite := 10, Pret := true, Cout := array{ingredient{Id := "ferraille", Nombre := 3}, ingredient{Id := "poudre", Nombre := 1}}}, Armes := array{"tromblon", "tromblon_du_pirate", "canon_de_rempart"}}
    recette_munition{Recette := techno{Niveau := 30, Points := 0, Id := "balle_legere", Nom := "Balle légère", Station := "atelier_d_armes", Quantite := 20, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 1}, ingredient{Id := "cuivre", Nombre := 1}, ingredient{Id := "poudre", Nombre := 1}}}, Armes := array{"pistolet", "revolver", "mitraillette", "double_pistolets", "revolver_dore", "tourelle_automatique_niv_2", "tourelle_automatique_niv_3"}}
    recette_munition{Recette := techno{Niveau := 32, Points := 0, Id := "bille_de_ferraille", Nom := "Bille de ferraille", Station := "etabli", Quantite := 20, Pret := true, Cout := array{ingredient{Id := "ferraille", Nombre := 2}}}, Armes := array{"tourelle_automatique_niv_1"}}
    recette_munition{Recette := techno{Niveau := 32, Points := 0, Id := "cartouche", Nom := "Cartouche", Station := "atelier_d_armes", Quantite := 10, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 1}, ingredient{Id := "poudre", Nombre := 2}, ingredient{Id := "plastique", Nombre := 1}}}, Armes := array{"fusil_a_pompe_bricole", "fusil_a_double_canon", "fusil_a_pompe", "tourelle_a_pompe"}}
    recette_munition{Recette := techno{Niveau := 42, Points := 0, Id := "balle_de_fusil", Nom := "Balle de fusil", Station := "chaine_d_armement", Quantite := 20, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 1}, ingredient{Id := "poudre", Nombre := 2}}}, Armes := array{"fusil_de_precision", "carabine"}}
    recette_munition{Recette := techno{Niveau := 43, Points := 0, Id := "harpon", Nom := "Harpon", Station := "chaine_d_armement", Quantite := 5, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 2}, ingredient{Id := "corde", Nombre := 1}}}, Armes := array{"lance_harpon", "harpon_du_capitaine"}}
    recette_munition{Recette := techno{Niveau := 45, Points := 0, Id := "lame_de_scie", Nom := "Lame de scie", Station := "chaine_d_armement", Quantite := 5, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 2}}}, Armes := array{"lance_lames"}}
    recette_munition{Recette := techno{Niveau := 47, Points := 0, Id := "fleche_renforcee", Nom := "Flèche renforcée", Station := "chaine_d_armement", Quantite := 10, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 1}, ingredient{Id := "fibre_de_carbone", Nombre := 1}}}, Armes := array{"arc_a_poulies"}}
    recette_munition{Recette := techno{Niveau := 52, Points := 0, Id := "balle_d_assaut", Nom := "Balle d'assaut", Station := "chaine_d_armement", Quantite := 20, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 1}, ingredient{Id := "cuivre", Nombre := 1}, ingredient{Id := "poudre", Nombre := 3}}}, Armes := array{"fusil_d_assaut", "fusil_mitrailleur"}}
    recette_munition{Recette := techno{Niveau := 53, Points := 0, Id := "reservoir_d_acide", Nom := "Réservoir d'acide", Station := "chaine_d_armement", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "acide", Nombre := 5}, ingredient{Id := "plastique", Nombre := 1}}}, Armes := array{"tourelle_a_acide"}}
    recette_munition{Recette := techno{Niveau := 59, Points := 0, Id := "reservoir_de_flammes", Nom := "Réservoir de flammes", Station := "chaine_d_armement_ii", Quantite := 10, Pret := true, Cout := array{ingredient{Id := "petrole_brut", Nombre := 2}, ingredient{Id := "lingot_d_acier", Nombre := 1}}}, Armes := array{"lance_flammes", "tourelle_lance_flammes"}}
    recette_munition{Recette := techno{Niveau := 60, Points := 0, Id := "cartouche_laser", Nom := "Cartouche laser", Station := "chaine_d_armement_ii", Quantite := 20, Pret := true, Cout := array{ingredient{Id := "lingot_magnetique", Nombre := 2}, ingredient{Id := "batterie_haute_capacite", Nombre := 1}}}, Armes := array{"fusil_laser", "fusil_a_impulsion", "pistolet_laser", "mitraillette_laser", "mitrailleuse_laser", "nid_de_drones"}}
    recette_munition{Recette := techno{Niveau := 61, Points := 0, Id := "missile", Nom := "Missile", Station := "chaine_d_armement_ii", Quantite := 10, Pret := true, Cout := array{ingredient{Id := "lingot_magnetique", Nombre := 3}, ingredient{Id := "petrole_brut", Nombre := 1}, ingredient{Id := "circuit_avance", Nombre := 1}}}, Armes := array{"lance_drones", "tourelle_lance_missiles"}}
    recette_munition{Recette := techno{Niveau := 61, Points := 0, Id := "obus_de_lance_grenades", Nom := "Obus de lance-grenades", Station := "chaine_d_armement_ii", Quantite := 10, Pret := true, Cout := array{ingredient{Id := "lingot_magnetique", Nombre := 2}, ingredient{Id := "poudre", Nombre := 3}}}, Armes := array{"lance_grenades"}}
    recette_munition{Recette := techno{Niveau := 61, Points := 0, Id := "fleche_de_pointe", Nom := "Flèche de pointe", Station := "chaine_d_armement_ii", Quantite := 10, Pret := true, Cout := array{ingredient{Id := "fibre_de_carbone", Nombre := 5}, ingredient{Id := "acier_composite", Nombre := 2}}}, Armes := array{"arc_de_pointe", "arc_a_energie"}}
    recette_munition{Recette := techno{Niveau := 62, Points := 0, Id := "cartouche_de_givre", Nom := "Cartouche de givre", Station := "chaine_d_armement_ii", Quantite := 10, Pret := true, Cout := array{ingredient{Id := "givre_vif", Nombre := 2}, ingredient{Id := "acier_composite", Nombre := 1}}}, Armes := array{"fusil_cryogenique", "fusil_des_glaces", "tourelle_givrante"}}
    recette_munition{Recette := techno{Niveau := 63, Points := 0, Id := "balle_lourde", Nom := "Balle lourde", Station := "chaine_d_armement_ii", Quantite := 50, Pret := true, Cout := array{ingredient{Id := "lingot_magnetique", Nombre := 1}, ingredient{Id := "poudre", Nombre := 3}}}, Armes := array{"fusil_anti_blindage", "mitrailleuse_rotative", "mitrailleuse_du_bunker", "tourelle_mitrailleuse", "tourelle_lourde"}}
    recette_munition{Recette := techno{Niveau := 65, Points := 0, Id := "barre_magnetique", Nom := "Barre magnétique", Station := "etabli_de_pointe", Quantite := 5, Pret := true, Cout := array{ingredient{Id := "lingot_magnetique", Nombre := 3}, ingredient{Id := "batterie_haute_capacite", Nombre := 1}}}, Armes := array{"arbalete_magnetique", "canon_electromagnetique"}}
    recette_munition{Recette := techno{Niveau := 68, Points := 0, Id := "cartouche_a_energie", Nom := "Cartouche à énergie", Station := "etabli_de_pointe", Quantite := 10, Pret := true, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 2}, ingredient{Id := "batterie_haute_capacite", Nombre := 1}}}, Armes := array{"fusil_a_pompe_a_energie"}}
    recette_munition{Recette := techno{Niveau := 69, Points := 0, Id := "roquette", Nom := "Roquette", Station := "etabli_de_pointe", Quantite := 10, Pret := true, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 3}, ingredient{Id := "noyau_thermique", Nombre := 1}}}, Armes := array{"lance_roquettes", "lance_roquettes_triple"}}
    recette_munition{Recette := techno{Niveau := 73, Points := 0, Id := "balle_d_assaut_lourde", Nom := "Balle d'assaut lourde", Station := "etabli_de_pointe", Quantite := 20, Pret := true, Cout := array{ingredient{Id := "poudre", Nombre := 10}, ingredient{Id := "lingot_irradie", Nombre := 2}}}, Armes := array{"fusil_d_assaut_lourd"}}
    recette_munition{Recette := techno{Niveau := 75, Points := 0, Id := "charge_de_plasma", Nom := "Charge de plasma", Station := "etabli_de_pointe", Quantite := 20, Pret := true, Cout := array{ingredient{Id := "lingot_irradie", Nombre := 3}, ingredient{Id := "batterie_haute_capacite", Nombre := 1}}}, Armes := array{"fusil_de_precision_a_plasma", "fusil_a_pompe_a_plasma", "fusil_a_plasma", "pistolet_a_plasma", "canon_a_plasma", "tourelle_a_plasma"}}

# Se fabrique autant qu'on veut, et reste dans notre sac.
Refaits:[]string = array{"ragout", "pain", "barre_energetique", "trousse_de_soin", "potion_de_bouclier", "festin", "stimulant", "pizza", "seringue_de_combat", "chocolat_chaud", "grande_potion_de_bouclier", "ration_militaire", "pilule_antitoxique", "banquet_du_survivant", "leurre_sonore", "cocktail_incendiaire", "bombe_a_clous", "fumigene", "grenade", "grenade_electrique", "grenade_incendiaire", "bombe_collante", "grenade_givrante", "grenade_ii", "grenade_tesla", "grenade_a_impulsion", "grenade_toxique", "grenade_a_implosion", "balise_de_frappe", "balle_grossiere", "mitraille", "balle_legere", "bille_de_ferraille", "cartouche", "fleche_explosive", "balle_de_fusil", "harpon", "lame_de_scie", "fleche_renforcee", "balle_d_assaut", "reservoir_d_acide", "reservoir_de_flammes", "cartouche_laser", "missile", "obus_de_lance_grenades", "fleche_de_pointe", "cartouche_de_givre", "balle_lourde", "barre_magnetique", "cartouche_a_energie", "roquette", "balle_d_assaut_lourde", "charge_de_plasma", "corde", "lingot_de_fer", "clou", "planche", "roue", "engrenage", "ciment", "canon", "poudre", "mecanisme_d_arme", "moteur_simple", "chassis_leger", "explosif", "fil_de_cuivre", "carte_mere", "polymere", "lingot_d_acier", "fibre_de_carbone", "circuit_avance", "moteur_puissant", "tissu_renforce", "chassis_lourd", "solvant", "lingot_magnetique", "moteur_electrique", "essence", "batterie_haute_capacite", "acier_composite", "ordinateur", "chenille", "filtre", "carburant_lourd", "canon_lourd", "lingot_militaire", "noyau_thermique", "lingot_irradie", "lentille", "puce_ia"}
Bruts:[]string = array{"bois", "pierre", "fibre", "viande", "os", "tissu", "cuir", "ferraille", "charbon", "cuivre", "soufre", "plastique", "verre", "caoutchouc", "eau", "graine", "legume", "conserve", "cle_usb", "batterie", "ressort", "tuyau", "huile", "acide", "spore_lumineuse", "noyau_de_boss", "os_durci", "nerf_electrique", "vase_noire", "acier_magnetique", "petrole_brut", "givre_vif", "alliage_militaire", "cristal_toxique"}
Composants:[]string = array{"corde", "lingot_de_fer", "clou", "planche", "roue", "engrenage", "ciment", "canon", "poudre", "mecanisme_d_arme", "moteur_simple", "chassis_leger", "explosif", "fil_de_cuivre", "carte_mere", "polymere", "lingot_d_acier", "fibre_de_carbone", "circuit_avance", "moteur_puissant", "tissu_renforce", "chassis_lourd", "solvant", "lingot_magnetique", "moteur_electrique", "essence", "batterie_haute_capacite", "acier_composite", "ordinateur", "chenille", "filtre", "carburant_lourd", "canon_lourd", "lingot_militaire", "noyau_thermique", "lingot_irradie", "lentille", "puce_ia"}
Fleches4:[]string = array{"fleche_enflammee", "fleche_acide", "fleche_explosive"}

Vehicules:[]vehicule = array:
    vehicule{Id := "moto", Appareil := "dirtbike", Essence := 1, Vie := 600.0}
    vehicule{Id := "quad", Appareil := "quadcrasher", Essence := 1, Vie := 700.0}
    vehicule{Id := "voiture", Appareil := "sedan", Essence := 1, Vie := 800.0}
    vehicule{Id := "barque_a_moteur", Appareil := "boat", Essence := 1, Vie := 800.0}
    vehicule{Id := "buggy", Appareil := "atk", Essence := 1, Vie := 900.0}
    vehicule{Id := "pick_up", Appareil := "pickup_truck", Essence := 1, Vie := 1200.0}
    vehicule{Id := "fourgon", Appareil := "armored_transport", Essence := 2, Vie := 1600.0}
    vehicule{Id := "camion", Appareil := "big_rig", Essence := 2, Vie := 2000.0}
    vehicule{Id := "vehicule_a_chenilles", Appareil := "valet_suv", Essence := 2, Vie := 2200.0}
    vehicule{Id := "blinde", Appareil := "armored_battle_bus", Essence := 3, Vie := 3500.0}
    vehicule{Id := "moto_blindee", Appareil := "sportbike", Essence := 1, Vie := 1500.0}
    vehicule{Id := "autogire", Appareil := "helicopter", Essence := 3, Vie := 2000.0}
    vehicule{Id := "char_d_assaut", Appareil := "tank", Essence := 3, Vie := 6000.0}
    vehicule{Id := "forteresse_roulante", Appareil := "war_bus", Essence := 4, Vie := 9000.0}
    vehicule{Id := "moto_a_energie", Appareil := "rocketracing", Essence := 0, Vie := 2500.0}
    vehicule{Id := "caddie", Appareil := "shopping_cart", Essence := 0, Vie := 400.0}
    vehicule{Id := "planche_de_surf", Appareil := "surfboard", Essence := 0, Vie := 400.0}
    vehicule{Id := "hydroglisseur", Appareil := "driftboard", Essence := 0, Vie := 900.0}
    vehicule{Id := "moto_du_fantome", Appareil := "dirtbike2", Essence := 0, Vie := 1200.0}

TextesUtiliser:[string]string = map:
    "garage" => "Sortir un véhicule"
    "teleporteur" => "Voyager"
    "table_de_cartes" => "Marquer les coffres"
    "infirmerie" => "Se soigner"
    "infirmerie_de_pointe" => "Se soigner"
    "bon_lit" => "Dormir"
    "lits_superposes" => "Dormir"
    "radio" => "Écouter les nouvelles"
    "salle_d_entrainement" => "S'entraîner"
    "centre_de_commande" => "Voir l'état de la base"
    "piscine" => "Se baigner"
    "generateur_a_manivelle" => "Tourner la manivelle"
    "canon_a_joueurs" => "S'envoler"
    "coffre_en_acier" => "Voir le sac et l'équipement"
    "coffre_blinde" => "Voir le sac et l'équipement"
    "coffre_quantique" => "Voir le sac et l'équipement"
    "armurerie" => "Voir le sac et l'équipement"
    "refrigerateur" => "Voir le sac et l'équipement"
    "marmite" => "Cuisiner"
    "atelier_d_armes" => "Fabriquer des armes"
    "laboratoire" => "Travailler au laboratoire"
    "chaine_d_assemblage" => "Fabriquer"
    "chaine_d_assemblage_ii" => "Fabriquer"
    "chaine_d_armement" => "Fabriquer"
    "chaine_d_armement_ii" => "Fabriquer"
    "forge_a_acier" => "Fondre"
    "four_electrique" => "Fondre"
    "four_geant" => "Fondre"
    "raffinerie" => "Raffiner"
    "raffinerie_avancee" => "Raffiner"
    "table_de_soins_electrique" => "Préparer des soins"
    "cuisiniere_electrique" => "Cuisiner"
    "etabli_de_pointe" => "Fabriquer"

ActionsDe:[string]string = map:
    "garage" => "garage"
    "teleporteur" => "voyage"
    "table_de_cartes" => "coffres"
    "infirmerie" => "soigner"
    "infirmerie_de_pointe" => "soigner"
    "bon_lit" => "dormir"
    "lits_superposes" => "dormir"
    "radio" => "radio"
    "salle_d_entrainement" => "entrainer"
    "centre_de_commande" => "etat"
    "piscine" => "reposer"
    "generateur_a_manivelle" => "manivelle"
    "canon_a_joueurs" => "envol"
    "coffre_en_acier" => "sac"
    "coffre_blinde" => "sac"
    "coffre_quantique" => "sac"
    "armurerie" => "sac"
    "refrigerateur" => "sac"
    "marmite" => "fabriquer"
    "atelier_d_armes" => "fabriquer"
    "laboratoire" => "fabriquer"
    "chaine_d_assemblage" => "fabriquer"
    "chaine_d_assemblage_ii" => "fabriquer"
    "chaine_d_armement" => "fabriquer"
    "chaine_d_armement_ii" => "fabriquer"
    "forge_a_acier" => "fabriquer"
    "four_electrique" => "fabriquer"
    "four_geant" => "fabriquer"
    "raffinerie" => "fabriquer"
    "raffinerie_avancee" => "fabriquer"
    "table_de_soins_electrique" => "fabriquer"
    "cuisiniere_electrique" => "fabriquer"
    "etabli_de_pointe" => "fabriquer"

Eclaires:[]string = array{"lampe", "projecteur", "enseigne_lumineuse", "marmite", "four_electrique", "four_geant", "forge_a_acier", "tourelle_tesla", "ecran_geant", "champ_de_force", "teleporteur", "chauffage_electrique", "generateur_a_noyau"}

PiecesNouvelles:[]genre_piece = array:
    genre_piece{Id := "marmite", Nom := "Marmite", Techno := "marmite", Place := place_piece.Objet, Vie := 570.0, Largeur := 1.47, Profondeur := 1.54, Hauteur := 1.61, Maxi := 2, Cible := false, Cout := array{}}
    genre_piece{Id := "atelier_d_armes", Nom := "Atelier d'armes", Techno := "atelier_d_armes", Place := place_piece.Objet, Vie := 570.0, Largeur := 2.06, Profondeur := 1.06, Hauteur := 1.23, Maxi := 2, Cible := false, Cout := array{}}
    genre_piece{Id := "garage", Nom := "Garage", Techno := "garage", Place := place_piece.Objet, Vie := 630.0, Largeur := 3.9, Profondeur := 3.69, Hauteur := 3.06, Maxi := 2, Cible := false, Cout := array{}}
    genre_piece{Id := "laboratoire", Nom := "Laboratoire", Techno := "laboratoire", Place := place_piece.Objet, Vie := 690.0, Largeur := 2.08, Profondeur := 0.92, Hauteur := 0.95, Maxi := 2, Cible := false, Cout := array{}}
    genre_piece{Id := "chaine_d_assemblage", Nom := "Chaîne d'assemblage", Techno := "chaine_d_assemblage", Place := place_piece.Objet, Vie := 780.0, Largeur := 2.7, Profondeur := 1.59, Hauteur := 2.35, Maxi := 2, Cible := false, Cout := array{}}
    genre_piece{Id := "forge_a_acier", Nom := "Forge à acier", Techno := "forge_a_acier", Place := place_piece.Objet, Vie := 825.0, Largeur := 2.18, Profondeur := 1.62, Hauteur := 2.8, Maxi := 2, Cible := false, Cout := array{}}
    genre_piece{Id := "chaine_d_armement", Nom := "Chaîne d'armement", Techno := "chaine_d_armement", Place := place_piece.Objet, Vie := 855.0, Largeur := 2.7, Profondeur := 1.59, Hauteur := 2.35, Maxi := 2, Cible := false, Cout := array{}}
    genre_piece{Id := "chaine_d_assemblage_ii", Nom := "Chaîne d'assemblage II", Techno := "chaine_d_assemblage_ii", Place := place_piece.Objet, Vie := 945.0, Largeur := 2.9, Profondeur := 1.69, Hauteur := 2.65, Maxi := 2, Cible := false, Cout := array{}}
    genre_piece{Id := "four_electrique", Nom := "Four électrique", Techno := "four_electrique", Place := place_piece.Objet, Vie := 960.0, Largeur := 1.8, Profondeur := 1.52, Hauteur := 1.7, Maxi := 2, Cible := false, Cout := array{}}
    genre_piece{Id := "table_de_soins_electrique", Nom := "Table de soins électrique", Techno := "table_de_soins_electrique", Place := place_piece.Objet, Vie := 975.0, Largeur := 2.0, Profondeur := 0.97, Hauteur := 1.0, Maxi := 2, Cible := false, Cout := array{}}
    genre_piece{Id := "cuisiniere_electrique", Nom := "Cuisinière électrique", Techno := "cuisiniere_electrique", Place := place_piece.Objet, Vie := 990.0, Largeur := 1.4, Profondeur := 0.92, Hauteur := 1.0, Maxi := 2, Cible := false, Cout := array{}}
    genre_piece{Id := "raffinerie", Nom := "Raffinerie", Techno := "raffinerie", Place := place_piece.Objet, Vie := 1005.0, Largeur := 3.2, Profondeur := 1.52, Hauteur := 3.1, Maxi := 2, Cible := false, Cout := array{}}
    genre_piece{Id := "chaine_d_armement_ii", Nom := "Chaîne d'armement II", Techno := "chaine_d_armement_ii", Place := place_piece.Objet, Vie := 1125.0, Largeur := 2.9, Profondeur := 1.69, Hauteur := 2.65, Maxi := 2, Cible := false, Cout := array{}}
    genre_piece{Id := "raffinerie_avancee", Nom := "Raffinerie avancée", Techno := "raffinerie_avancee", Place := place_piece.Objet, Vie := 1170.0, Largeur := 3.6, Profondeur := 1.72, Hauteur := 3.6, Maxi := 2, Cible := false, Cout := array{}}
    genre_piece{Id := "four_geant", Nom := "Four géant", Techno := "four_geant", Place := place_piece.Objet, Vie := 1200.0, Largeur := 2.98, Profondeur := 2.32, Hauteur := 3.7, Maxi := 2, Cible := false, Cout := array{}}
    genre_piece{Id := "etabli_de_pointe", Nom := "Établi de pointe", Techno := "etabli_de_pointe", Place := place_piece.Objet, Vie := 1275.0, Largeur := 2.36, Profondeur := 1.16, Hauteur := 1.48, Maxi := 2, Cible := false, Cout := array{}}
    genre_piece{Id := "generateur_a_manivelle", Nom := "Générateur à manivelle", Techno := "generateur_a_manivelle", Place := place_piece.Objet, Vie := 720.0, Largeur := 1.0, Profondeur := 0.95, Hauteur := 0.8, Maxi := 4, Cible := false, Cout := array{}}
    genre_piece{Id := "generateur_a_essence", Nom := "Générateur à essence", Techno := "generateur_a_essence", Place := place_piece.Objet, Vie := 735.0, Largeur := 1.6, Profondeur := 1.08, Hauteur := 2.1, Maxi := 4, Cible := false, Cout := array{}}
    genre_piece{Id := "generateur_a_charbon", Nom := "Générateur à charbon", Techno := "generateur_a_charbon", Place := place_piece.Objet, Vie := 810.0, Largeur := 2.08, Profondeur := 1.42, Hauteur := 2.6, Maxi := 4, Cible := false, Cout := array{}}
    genre_piece{Id := "batterie_de_stockage", Nom := "Batterie de stockage", Techno := "batterie_de_stockage", Place := place_piece.Objet, Vie := 945.0, Largeur := 1.3, Profondeur := 0.82, Hauteur := 1.4, Maxi := 4, Cible := false, Cout := array{}}
    genre_piece{Id := "panneau_solaire", Nom := "Panneau solaire", Techno := "panneau_solaire", Place := place_piece.Objet, Vie := 990.0, Largeur := 2.3, Profondeur := 1.21, Hauteur := 1.76, Maxi := 4, Cible := false, Cout := array{}}
    genre_piece{Id := "eolienne", Nom := "Éolienne", Techno := "eolienne", Place := place_piece.Objet, Vie := 1095.0, Largeur := 3.75, Profondeur := 1.1, Hauteur := 7.8, Maxi := 4, Cible := false, Cout := array{}}
    genre_piece{Id := "grand_generateur", Nom := "Grand générateur", Techno := "grand_generateur", Place := place_piece.Objet, Vie := 1170.0, Largeur := 3.92, Profondeur := 1.84, Hauteur := 3.1, Maxi := 4, Cible := false, Cout := array{}}
    genre_piece{Id := "generateur_a_noyau", Nom := "Générateur à noyau", Techno := "generateur_a_noyau", Place := place_piece.Objet, Vie := 1455.0, Largeur := 2.1, Profondeur := 2.12, Hauteur := 1.88, Maxi := 4, Cible := false, Cout := array{}}
    genre_piece{Id := "mine_de_ferraille", Nom := "Mine de ferraille", Techno := "mine_de_ferraille", Place := place_piece.Objet, Vie := 675.0, Largeur := 2.3, Profondeur := 3.94, Hauteur := 2.89, Maxi := 3, Cible := false, Cout := array{}}
    genre_piece{Id := "pompe_a_eau", Nom := "Pompe à eau", Techno := "pompe_a_eau", Place := place_piece.Objet, Vie := 750.0, Largeur := 2.1, Profondeur := 1.05, Hauteur := 1.05, Maxi := 3, Cible := false, Cout := array{}}
    genre_piece{Id := "serre", Nom := "Serre", Techno := "serre", Place := place_piece.Objet, Vie := 855.0, Largeur := 2.92, Profondeur := 2.22, Hauteur := 2.49, Maxi := 3, Cible := false, Cout := array{}}
    genre_piece{Id := "tapis_roulant", Nom := "Tapis roulant", Techno := "tapis_roulant", Place := place_piece.Objet, Vie := 300.0, Largeur := 3.9, Profondeur := 1.06, Hauteur := 0.63, Maxi := 30, Cible := false, Cout := array{}}
    genre_piece{Id := "mine_de_charbon", Nom := "Mine de charbon", Techno := "mine_de_charbon", Place := place_piece.Objet, Vie := 915.0, Largeur := 2.3, Profondeur := 3.94, Hauteur := 2.89, Maxi := 3, Cible := false, Cout := array{}}
    genre_piece{Id := "pompe_a_petrole", Nom := "Pompe à pétrole", Techno := "pompe_a_petrole", Place := place_piece.Objet, Vie := 1020.0, Largeur := 2.88, Profondeur := 1.47, Hauteur := 2.36, Maxi := 3, Cible := false, Cout := array{}}
    genre_piece{Id := "foreuse", Nom := "Foreuse", Techno := "foreuse", Place := place_piece.Objet, Vie := 1065.0, Largeur := 1.76, Profondeur := 1.76, Hauteur := 2.83, Maxi := 3, Cible := false, Cout := array{}}
    genre_piece{Id := "mine_de_soufre", Nom := "Mine de soufre", Techno := "mine_de_soufre", Place := place_piece.Objet, Vie := 1110.0, Largeur := 2.3, Profondeur := 3.94, Hauteur := 2.89, Maxi := 3, Cible := false, Cout := array{}}
    genre_piece{Id := "derrick", Nom := "Derrick", Techno := "derrick", Place := place_piece.Objet, Vie := 1155.0, Largeur := 3.5, Profondeur := 2.21, Hauteur := 4.99, Maxi := 3, Cible := false, Cout := array{}}
    genre_piece{Id := "extracteur_profond", Nom := "Extracteur profond", Techno := "extracteur_profond", Place := place_piece.Objet, Vie := 1320.0, Largeur := 1.85, Profondeur := 1.85, Hauteur := 3.83, Maxi := 3, Cible := false, Cout := array{}}
    genre_piece{Id := "duplicateur", Nom := "Duplicateur", Techno := "duplicateur", Place := place_piece.Objet, Vie := 1470.0, Largeur := 1.78, Profondeur := 1.72, Hauteur := 1.68, Maxi := 3, Cible := false, Cout := array{}}
    genre_piece{Id := "ferme_automatique", Nom := "Ferme automatique", Techno := "ferme_automatique", Place := place_piece.Objet, Vie := 1485.0, Largeur := 2.92, Profondeur := 2.22, Hauteur := 2.49, Maxi := 3, Cible := false, Cout := array{}}
    genre_piece{Id := "armurerie", Nom := "Armurerie", Techno := "armurerie", Place := place_piece.Objet, Vie := 765.0, Largeur := 1.7, Profondeur := 0.72, Hauteur := 2.0, Maxi := 4, Cible := false, Cout := array{}}
    genre_piece{Id := "refrigerateur", Nom := "Réfrigérateur", Techno := "refrigerateur", Place := place_piece.Objet, Vie := 945.0, Largeur := 1.1, Profondeur := 0.92, Hauteur := 2.0, Maxi := 4, Cible := false, Cout := array{}}
    genre_piece{Id := "citerne", Nom := "Citerne", Techno := "citerne", Place := place_piece.Objet, Vie := 1035.0, Largeur := 2.74, Profondeur := 1.81, Hauteur := 2.07, Maxi := 4, Cible := false, Cout := array{}}
    genre_piece{Id := "coffre_en_acier", Nom := "Coffre en acier", Techno := "coffre_en_acier", Place := place_piece.Objet, Vie := 1065.0, Largeur := 1.5, Profondeur := 1.05, Hauteur := 1.0, Maxi := 4, Cible := false, Cout := array{}}
    genre_piece{Id := "coffre_blinde", Nom := "Coffre blindé", Techno := "coffre_blinde", Place := place_piece.Objet, Vie := 1260.0, Largeur := 1.6, Profondeur := 1.2, Hauteur := 1.3, Maxi := 4, Cible := false, Cout := array{}}
    genre_piece{Id := "coffre_quantique", Nom := "Coffre quantique", Techno := "coffre_quantique", Place := place_piece.Objet, Vie := 1425.0, Largeur := 1.5, Profondeur := 1.05, Hauteur := 1.58, Maxi := 4, Cible := false, Cout := array{}}
    genre_piece{Id := "table_de_cartes", Nom := "Table de cartes", Techno := "table_de_cartes", Place := place_piece.Objet, Vie := 615.0, Largeur := 2.0, Profondeur := 1.2, Hauteur := 1.06, Maxi := 2, Cible := false, Cout := array{}}
    genre_piece{Id := "infirmerie", Nom := "Infirmerie", Techno := "infirmerie", Place := place_piece.Objet, Vie := 690.0, Largeur := 2.15, Profondeur := 2.2, Hauteur := 1.82, Maxi := 2, Cible := false, Cout := array{}}
    genre_piece{Id := "bon_lit", Nom := "Bon lit", Techno := "bon_lit", Place := place_piece.Objet, Vie := 735.0, Largeur := 1.8, Profondeur := 2.36, Hauteur := 1.2, Maxi := 2, Cible := false, Cout := array{}}
    genre_piece{Id := "radio", Nom := "Radio", Techno := "radio", Place := place_piece.Objet, Vie := 780.0, Largeur := 0.93, Profondeur := 0.62, Hauteur := 1.86, Maxi := 2, Cible := false, Cout := array{}}
    genre_piece{Id := "lits_superposes", Nom := "Lits superposés", Techno := "lits_superposes", Place := place_piece.Objet, Vie := 795.0, Largeur := 1.58, Profondeur := 2.42, Hauteur := 2.4, Maxi := 2, Cible := false, Cout := array{}}
    genre_piece{Id := "salle_d_entrainement", Nom := "Salle d'entraînement", Techno := "salle_d_entrainement", Place := place_piece.Objet, Vie := 840.0, Largeur := 3.55, Profondeur := 3.0, Hauteur := 2.42, Maxi := 2, Cible := false, Cout := array{}}
    genre_piece{Id := "chauffage_electrique", Nom := "Chauffage électrique", Techno := "chauffage_electrique", Place := place_piece.Objet, Vie := 1005.0, Largeur := 1.1, Profondeur := 0.62, Hauteur := 0.9, Maxi := 2, Cible := false, Cout := array{}}
    genre_piece{Id := "centre_de_commande", Nom := "Centre de commande", Techno := "centre_de_commande", Place := place_piece.Objet, Vie := 1365.0, Largeur := 2.7, Profondeur := 1.02, Hauteur := 2.36, Maxi := 2, Cible := false, Cout := array{}}
    genre_piece{Id := "infirmerie_de_pointe", Nom := "Infirmerie de pointe", Techno := "infirmerie_de_pointe", Place := place_piece.Objet, Vie := 1440.0, Largeur := 2.3, Profondeur := 1.12, Hauteur := 2.66, Maxi := 2, Cible := false, Cout := array{}}
    genre_piece{Id := "mur_peint_bleu", Nom := "Mur peint en bleu", Techno := "pots_de_peinture", Place := place_piece.Bord, Vie := 600.0, Largeur := 4.0, Profondeur := 0.2, Hauteur := 3.2, Maxi := 999, Cible := true, Cout := array{ingredient{Id := "planche", Nombre := 2}}}
    genre_piece{Id := "mur_peint_rouge", Nom := "Mur peint en rouge", Techno := "pots_de_peinture", Place := place_piece.Bord, Vie := 600.0, Largeur := 4.0, Profondeur := 0.2, Hauteur := 3.2, Maxi := 999, Cible := true, Cout := array{ingredient{Id := "planche", Nombre := 2}}}
    genre_piece{Id := "mur_peint_blanc", Nom := "Mur peint en blanc", Techno := "pots_de_peinture", Place := place_piece.Bord, Vie := 600.0, Largeur := 4.0, Profondeur := 0.2, Hauteur := 3.2, Maxi := 999, Cible := true, Cout := array{ingredient{Id := "planche", Nombre := 2}}}
    genre_piece{Id := "mur_peint_jaune", Nom := "Mur peint en jaune", Techno := "pots_de_peinture", Place := place_piece.Bord, Vie := 600.0, Largeur := 4.0, Profondeur := 0.2, Hauteur := 3.2, Maxi := 999, Cible := true, Cout := array{ingredient{Id := "planche", Nombre := 2}}}
    genre_piece{Id := "lampe", Nom := "Lampe", Techno := "lampe", Place := place_piece.Objet, Vie := 150.0, Largeur := 1.06, Profondeur := 0.5, Hauteur := 2.46, Maxi := 20, Cible := false, Cout := array{}}
    genre_piece{Id := "enseigne_lumineuse", Nom := "Enseigne lumineuse", Techno := "enseigne_lumineuse", Place := place_piece.Objet, Vie := 1155.0, Largeur := 2.6, Profondeur := 0.18, Hauteur := 2.5, Maxi := 4, Cible := false, Cout := array{}}
    genre_piece{Id := "ecran_geant", Nom := "Écran géant", Techno := "ecran_geant", Place := place_piece.Objet, Vie := 1275.0, Largeur := 3.6, Profondeur := 0.3, Hauteur := 3.15, Maxi := 4, Cible := false, Cout := array{}}
    genre_piece{Id := "piscine", Nom := "Piscine", Techno := "piscine", Place := place_piece.Objet, Vie := 1335.0, Largeur := 3.8, Profondeur := 3.8, Hauteur := 1.2, Maxi := 4, Cible := false, Cout := array{}}
    genre_piece{Id := "monument", Nom := "Monument", Techno := "monument", Place := place_piece.Objet, Vie := 1500.0, Largeur := 3.0, Profondeur := 3.0, Hauteur := 5.05, Maxi := 4, Cible := false, Cout := array{}}
    genre_piece{Id := "barricade_en_pierre", Nom := "Barricade en pierre", Techno := "barricade_en_pierre", Place := place_piece.Objet, Vie := 900.0, Largeur := 3.15, Profondeur := 1.1, Hauteur := 1.55, Maxi := 40, Cible := true, Cout := array{}}
    genre_piece{Id := "chaudron_d_huile", Nom := "Chaudron d'huile", Techno := "chaudron_d_huile", Place := place_piece.Objet, Vie := 600.0, Largeur := 1.62, Profondeur := 0.92, Hauteur := 1.82, Maxi := 10, Cible := true, Cout := array{}}
    genre_piece{Id := "barricade_en_metal", Nom := "Barricade en métal", Techno := "barricade_en_metal", Place := place_piece.Objet, Vie := 1500.0, Largeur := 3.14, Profondeur := 1.44, Hauteur := 1.44, Maxi := 40, Cible := true, Cout := array{}}
    genre_piece{Id := "barbeles_electriques", Nom := "Barbelés électriques", Techno := "barbeles_electriques", Place := place_piece.Bord, Vie := 600.0, Largeur := 3.89, Profondeur := 1.12, Hauteur := 1.28, Maxi := 40, Cible := true, Cout := array{}}
    genre_piece{Id := "lames_tournantes", Nom := "Lames tournantes", Techno := "lames_tournantes", Place := place_piece.Bord, Vie := 900.0, Largeur := 3.6, Profondeur := 0.52, Hauteur := 1.31, Maxi := 20, Cible := true, Cout := array{}}
    genre_piece{Id := "mur_electrifie", Nom := "Mur électrifié", Techno := "mur_electrifie", Place := place_piece.Bord, Vie := 1800.0, Largeur := 3.96, Profondeur := 0.31, Hauteur := 3.2, Maxi := 40, Cible := true, Cout := array{}}
    genre_piece{Id := "mur_aimante", Nom := "Mur aimanté", Techno := "mur_aimante", Place := place_piece.Bord, Vie := 2600.0, Largeur := 3.96, Profondeur := 0.5, Hauteur := 3.2, Maxi := 20, Cible := true, Cout := array{}}
    genre_piece{Id := "barricade_blindee", Nom := "Barricade blindée", Techno := "barricade_blindee", Place := place_piece.Objet, Vie := 4500.0, Largeur := 3.14, Profondeur := 1.44, Hauteur := 1.44, Maxi := 40, Cible := true, Cout := array{}}
    genre_piece{Id := "mur_laser", Nom := "Mur laser", Techno := "mur_laser", Place := place_piece.Bord, Vie := 5000.0, Largeur := 4.0, Profondeur := 0.4, Hauteur := 3.0, Maxi := 20, Cible := true, Cout := array{}}
    genre_piece{Id := "barricade_irradiee", Nom := "Barricade irradiée", Techno := "barricade_irradiee", Place := place_piece.Objet, Vie := 5000.0, Largeur := 3.14, Profondeur := 1.44, Hauteur := 1.44, Maxi := 30, Cible := true, Cout := array{}}
    genre_piece{Id := "fosse", Nom := "Fosse", Techno := "fosse", Place := place_piece.Objet, Vie := 500.0, Largeur := 3.1, Profondeur := 3.1, Hauteur := 0.5, Maxi := 20, Cible := false, Cout := array{}}
    genre_piece{Id := "mine", Nom := "Mine", Techno := "mine", Place := place_piece.Objet, Vie := 100.0, Largeur := 0.66, Profondeur := 0.68, Hauteur := 0.22, Maxi := 30, Cible := false, Cout := array{}}
    genre_piece{Id := "mine_electrique", Nom := "Mine électrique", Techno := "mine_electrique", Place := place_piece.Objet, Vie := 100.0, Largeur := 0.66, Profondeur := 0.68, Hauteur := 0.22, Maxi := 30, Cible := false, Cout := array{}}
    genre_piece{Id := "mine_a_acide", Nom := "Mine à acide", Techno := "mine_a_acide", Place := place_piece.Objet, Vie := 100.0, Largeur := 0.66, Profondeur := 0.68, Hauteur := 0.22, Maxi := 30, Cible := false, Cout := array{}}
    genre_piece{Id := "plaque_electrique", Nom := "Plaque électrique", Techno := "plaque_electrique", Place := place_piece.Objet, Vie := 600.0, Largeur := 2.6, Profondeur := 2.6, Hauteur := 0.18, Maxi := 30, Cible := false, Cout := array{}}
    genre_piece{Id := "mine_gelante", Nom := "Mine gelante", Techno := "mine_gelante", Place := place_piece.Objet, Vie := 100.0, Largeur := 0.66, Profondeur := 0.68, Hauteur := 0.22, Maxi := 30, Cible := false, Cout := array{}}
    genre_piece{Id := "mine_a_fragmentation", Nom := "Mine à fragmentation", Techno := "mine_a_fragmentation", Place := place_piece.Objet, Vie := 100.0, Largeur := 1.76, Profondeur := 1.68, Hauteur := 0.22, Maxi := 30, Cible := false, Cout := array{}}
    genre_piece{Id := "mine_a_plasma", Nom := "Mine à plasma", Techno := "mine_a_plasma", Place := place_piece.Objet, Vie := 100.0, Largeur := 0.66, Profondeur := 0.68, Hauteur := 0.22, Maxi := 30, Cible := false, Cout := array{}}
    genre_piece{Id := "porte_en_pierre", Nom := "Porte en pierre", Techno := "porte_en_pierre", Place := place_piece.Bord, Vie := 700.0, Largeur := 3.98, Profondeur := 0.4, Hauteur := 3.18, Maxi := 20, Cible := true, Cout := array{}}
    genre_piece{Id := "porte_en_metal", Nom := "Porte en métal", Techno := "porte_en_metal", Place := place_piece.Bord, Vie := 1300.0, Largeur := 4.0, Profondeur := 0.34, Hauteur := 3.2, Maxi := 20, Cible := true, Cout := array{}}
    genre_piece{Id := "herse", Nom := "Herse", Techno := "herse", Place := place_piece.Bord, Vie := 1900.0, Largeur := 3.98, Profondeur := 0.4, Hauteur := 3.18, Maxi := 20, Cible := true, Cout := array{}}
    genre_piece{Id := "sas_blinde", Nom := "Sas blindé", Techno := "sas_blinde", Place := place_piece.Bord, Vie := 2800.0, Largeur := 4.0, Profondeur := 0.34, Hauteur := 3.2, Maxi := 20, Cible := true, Cout := array{}}
    genre_piece{Id := "portail_militaire", Nom := "Portail militaire", Techno := "portail_militaire", Place := place_piece.Bord, Vie := 4800.0, Largeur := 4.0, Profondeur := 0.34, Hauteur := 3.2, Maxi := 20, Cible := true, Cout := array{}}
    genre_piece{Id := "porte_a_energie", Nom := "Porte à énergie", Techno := "porte_a_energie", Place := place_piece.Bord, Vie := 6500.0, Largeur := 4.0, Profondeur := 0.34, Hauteur := 3.2, Maxi := 20, Cible := true, Cout := array{}}
    genre_piece{Id := "catapulte", Nom := "Catapulte", Techno := "catapulte", Place := place_piece.Objet, Vie := 818.0, Largeur := 1.5, Profondeur := 2.79, Hauteur := 1.96, Maxi := 6, Cible := true, Cout := array{}}
    genre_piece{Id := "arbalete_fixe", Nom := "Arbalète fixe", Techno := "arbalete_fixe", Place := place_piece.Objet, Vie := 840.0, Largeur := 1.68, Profondeur := 2.12, Hauteur := 1.43, Maxi := 6, Cible := true, Cout := array{}}
    genre_piece{Id := "canon_de_rempart", Nom := "Canon de rempart", Techno := "canon_de_rempart", Place := place_piece.Objet, Vie := 1016.0, Largeur := 1.59, Profondeur := 1.82, Hauteur := 1.13, Maxi := 6, Cible := true, Cout := array{}}
    genre_piece{Id := "tourelle_automatique_niv_1", Nom := "Tourelle automatique niv. 1", Techno := "tourelle_automatique_niv_1", Place := place_piece.Objet, Vie := 1104.0, Largeur := 1.49, Profondeur := 1.75, Hauteur := 1.5, Maxi := 6, Cible := true, Cout := array{}}
    genre_piece{Id := "tourelle_automatique_niv_2", Nom := "Tourelle automatique niv. 2", Techno := "tourelle_automatique_niv_2", Place := place_piece.Objet, Vie := 1258.0, Largeur := 1.49, Profondeur := 1.85, Hauteur := 1.95, Maxi := 6, Cible := true, Cout := array{}}
    genre_piece{Id := "tourelle_automatique_niv_3", Nom := "Tourelle automatique niv. 3", Techno := "tourelle_automatique_niv_3", Place := place_piece.Objet, Vie := 1500.0, Largeur := 1.5, Profondeur := 2.05, Hauteur := 1.5, Maxi := 6, Cible := true, Cout := array{}}
    genre_piece{Id := "tourelle_a_pompe", Nom := "Tourelle à pompe", Techno := "tourelle_a_pompe", Place := place_piece.Objet, Vie := 1544.0, Largeur := 1.49, Profondeur := 1.65, Hauteur := 1.5, Maxi := 6, Cible := true, Cout := array{}}
    genre_piece{Id := "tourelle_a_acide", Nom := "Tourelle à acide", Techno := "tourelle_a_acide", Place := place_piece.Objet, Vie := 1566.0, Largeur := 1.49, Profondeur := 1.65, Hauteur := 1.7, Maxi := 6, Cible := true, Cout := array{}}
    genre_piece{Id := "tourelle_lance_flammes", Nom := "Tourelle lance-flammes", Techno := "tourelle_lance_flammes", Place := place_piece.Objet, Vie := 1720.0, Largeur := 1.49, Profondeur := 2.15, Hauteur := 1.75, Maxi := 6, Cible := true, Cout := array{}}
    genre_piece{Id := "tourelle_lance_missiles", Nom := "Tourelle lance-missiles", Techno := "tourelle_lance_missiles", Place := place_piece.Objet, Vie := 1742.0, Largeur := 1.51, Profondeur := 1.49, Hauteur := 1.82, Maxi := 6, Cible := true, Cout := array{}}
    genre_piece{Id := "tourelle_givrante", Nom := "Tourelle givrante", Techno := "tourelle_givrante", Place := place_piece.Objet, Vie := 1742.0, Largeur := 1.49, Profondeur := 1.75, Hauteur := 1.68, Maxi := 6, Cible := true, Cout := array{}}
    genre_piece{Id := "tourelle_mitrailleuse", Nom := "Tourelle mitrailleuse", Techno := "tourelle_mitrailleuse", Place := place_piece.Objet, Vie := 1808.0, Largeur := 1.7, Profondeur := 2.05, Hauteur := 1.5, Maxi := 6, Cible := true, Cout := array{}}
    genre_piece{Id := "tourelle_lourde", Nom := "Tourelle lourde", Techno := "tourelle_lourde", Place := place_piece.Objet, Vie := 1852.0, Largeur := 1.99, Profondeur := 3.17, Hauteur := 1.65, Maxi := 6, Cible := true, Cout := array{}}
    genre_piece{Id := "nid_de_drones", Nom := "Nid de drones", Techno := "nid_de_drones", Place := place_piece.Objet, Vie := 1984.0, Largeur := 1.8, Profondeur := 1.8, Hauteur := 1.99, Maxi := 6, Cible := true, Cout := array{}}
    genre_piece{Id := "tourelle_tesla", Nom := "Tourelle tesla", Techno := "tourelle_tesla", Place := place_piece.Objet, Vie := 2006.0, Largeur := 1.4, Profondeur := 1.4, Hauteur := 2.7, Maxi := 6, Cible := true, Cout := array{}}
    genre_piece{Id := "tourelle_laser", Nom := "Tourelle laser", Techno := "tourelle_laser", Place := place_piece.Objet, Vie := 2094.0, Largeur := 1.49, Profondeur := 1.95, Hauteur := 1.5, Maxi := 6, Cible := true, Cout := array{}}
    genre_piece{Id := "tourelle_a_plasma", Nom := "Tourelle à plasma", Techno := "tourelle_a_plasma", Place := place_piece.Objet, Vie := 2160.0, Largeur := 1.49, Profondeur := 2.25, Hauteur := 2.05, Maxi := 6, Cible := true, Cout := array{}}
    genre_piece{Id := "projecteur", Nom := "Projecteur", Techno := "projecteur", Place := place_piece.Objet, Vie := 1214.0, Largeur := 1.02, Profondeur := 0.9, Hauteur := 2.18, Maxi := 3, Cible := false, Cout := array{}}
    genre_piece{Id := "sirene_leurre", Nom := "Sirène leurre", Techno := "sirene_leurre", Place := place_piece.Objet, Vie := 1214.0, Largeur := 1.2, Profondeur := 1.2, Hauteur := 2.9, Maxi := 3, Cible := false, Cout := array{}}
    genre_piece{Id := "ventilateur", Nom := "Ventilateur", Techno := "ventilateur", Place := place_piece.Objet, Vie := 1390.0, Largeur := 1.3, Profondeur := 0.71, Hauteur := 1.5, Maxi := 3, Cible := false, Cout := array{}}
    genre_piece{Id := "robot_de_reparation", Nom := "Robot de réparation", Techno := "robot_de_reparation", Place := place_piece.Objet, Vie := 1764.0, Largeur := 1.04, Profondeur := 0.85, Hauteur := 1.77, Maxi := 3, Cible := false, Cout := array{}}
    genre_piece{Id := "drone_de_surveillance", Nom := "Drone de surveillance", Techno := "drone_de_surveillance", Place := place_piece.Objet, Vie := 1896.0, Largeur := 1.58, Profondeur := 1.58, Hauteur := 2.35, Maxi := 3, Cible := false, Cout := array{}}
    genre_piece{Id := "champ_de_force", Nom := "Champ de force", Techno := "champ_de_force", Place := place_piece.Objet, Vie := 2116.0, Largeur := 2.0, Profondeur := 2.11, Hauteur := 2.1, Maxi := 3, Cible := false, Cout := array{}}
    genre_piece{Id := "canon_a_joueurs", Nom := "Canon à joueurs", Techno := "canon_a_joueurs", Place := place_piece.Objet, Vie := 600.0, Largeur := 1.66, Profondeur := 2.49, Hauteur := 2.34, Maxi := 3, Cible := false, Cout := array{}}
    genre_piece{Id := "teleporteur", Nom := "Téléporteur", Techno := "teleporteur", Place := place_piece.Objet, Vie := 1050.0, Largeur := 2.6, Profondeur := 2.6, Hauteur := 2.45, Maxi := 2, Cible := false, Cout := array{}}
    genre_piece{Id := "baliste_geante", Nom := "Baliste géante", Techno := "baliste_geante", Place := place_piece.Objet, Vie := 1280.0, Largeur := 2.67, Profondeur := 3.4, Hauteur := 1.46, Maxi := 6, Cible := true, Cout := array{}}
    genre_piece{Id := "aimant_geant", Nom := "Aimant géant", Techno := "aimant_geant", Place := place_piece.Objet, Vie := 1280.0, Largeur := 2.2, Profondeur := 1.49, Hauteur := 3.15, Maxi := 6, Cible := true, Cout := array{}}
    genre_piece{Id := "foreuse_chauffante", Nom := "Foreuse chauffante", Techno := "foreuse_chauffante", Place := place_piece.Objet, Vie := 900.0, Largeur := 1.8, Profondeur := 1.8, Hauteur := 3.22, Maxi := 3, Cible := false, Cout := array{}}
    genre_piece{Id := "canon_a_impulsion", Nom := "Canon à impulsion", Techno := "canon_a_impulsion", Place := place_piece.Objet, Vie := 1280.0, Largeur := 1.99, Profondeur := 2.7, Hauteur := 1.9, Maxi := 6, Cible := true, Cout := array{}}
    genre_piece{Id := "purificateur_d_air", Nom := "Purificateur d'air", Techno := "purificateur_d_air", Place := place_piece.Objet, Vie := 900.0, Largeur := 3.4, Profondeur := 2.26, Hauteur := 2.4, Maxi := 2, Cible := false, Cout := array{}}
    genre_piece{Id := "sol_metal", Nom := "Sol ou toit en métal", Techno := "construction_en_metal", Place := place_piece.Plancher, Vie := 1200.0, Largeur := 4.0, Profondeur := 4.0, Hauteur := 0.12, Maxi := 999, Cible := false, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 2}, ingredient{Id := "ciment", Nombre := 1}}}
    genre_piece{Id := "mur_metal", Nom := "Mur en métal", Techno := "construction_en_metal", Place := place_piece.Bord, Vie := 1200.0, Largeur := 4.0, Profondeur := 0.34, Hauteur := 3.2, Maxi := 999, Cible := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 2}, ingredient{Id := "ciment", Nombre := 1}}}
    genre_piece{Id := "encadrement_metal", Nom := "Passage en métal", Techno := "construction_en_metal", Place := place_piece.Bord, Vie := 1200.0, Largeur := 4.0, Profondeur := 0.34, Hauteur := 3.2, Maxi := 999, Cible := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 2}, ingredient{Id := "ciment", Nombre := 1}}}
    genre_piece{Id := "fenetre_metal", Nom := "Mur avec fenêtre en métal", Techno := "construction_en_metal", Place := place_piece.Bord, Vie := 1200.0, Largeur := 4.0, Profondeur := 0.34, Hauteur := 3.2, Maxi := 999, Cible := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 2}, ingredient{Id := "ciment", Nombre := 1}}}
    genre_piece{Id := "escalier_metal", Nom := "Escalier en métal", Techno := "construction_en_metal", Place := place_piece.Objet, Vie := 1200.0, Largeur := 3.8, Profondeur := 4.15, Hauteur := 3.41, Maxi := 999, Cible := false, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 2}, ingredient{Id := "ciment", Nombre := 1}}}
    genre_piece{Id := "sol_acier", Nom := "Sol ou toit en acier", Techno := "construction_en_acier", Place := place_piece.Plancher, Vie := 2200.0, Largeur := 4.0, Profondeur := 4.0, Hauteur := 0.12, Maxi := 999, Cible := false, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 2}, ingredient{Id := "ciment", Nombre := 1}}}
    genre_piece{Id := "mur_acier", Nom := "Mur en acier", Techno := "construction_en_acier", Place := place_piece.Bord, Vie := 2200.0, Largeur := 4.0, Profondeur := 0.34, Hauteur := 3.2, Maxi := 999, Cible := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 2}, ingredient{Id := "ciment", Nombre := 1}}}
    genre_piece{Id := "encadrement_acier", Nom := "Passage en acier", Techno := "construction_en_acier", Place := place_piece.Bord, Vie := 2200.0, Largeur := 4.0, Profondeur := 0.34, Hauteur := 3.2, Maxi := 999, Cible := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 2}, ingredient{Id := "ciment", Nombre := 1}}}
    genre_piece{Id := "fenetre_acier", Nom := "Mur avec fenêtre en acier", Techno := "construction_en_acier", Place := place_piece.Bord, Vie := 2200.0, Largeur := 4.0, Profondeur := 0.34, Hauteur := 3.2, Maxi := 999, Cible := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 2}, ingredient{Id := "ciment", Nombre := 1}}}
    genre_piece{Id := "escalier_acier", Nom := "Escalier en acier", Techno := "construction_en_acier", Place := place_piece.Objet, Vie := 2200.0, Largeur := 3.8, Profondeur := 4.15, Hauteur := 3.41, Maxi := 999, Cible := false, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 2}, ingredient{Id := "ciment", Nombre := 1}}}
    genre_piece{Id := "sol_blinde", Nom := "Sol ou toit blindé", Techno := "construction_en_blinde", Place := place_piece.Plancher, Vie := 4000.0, Largeur := 4.0, Profondeur := 4.0, Hauteur := 0.12, Maxi := 999, Cible := false, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 2}, ingredient{Id := "ciment", Nombre := 1}}}
    genre_piece{Id := "mur_blinde", Nom := "Mur blindé", Techno := "construction_en_blinde", Place := place_piece.Bord, Vie := 4000.0, Largeur := 4.0, Profondeur := 0.34, Hauteur := 3.2, Maxi := 999, Cible := true, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 2}, ingredient{Id := "ciment", Nombre := 1}}}
    genre_piece{Id := "encadrement_blinde", Nom := "Passage blindé", Techno := "construction_en_blinde", Place := place_piece.Bord, Vie := 4000.0, Largeur := 4.0, Profondeur := 0.34, Hauteur := 3.2, Maxi := 999, Cible := true, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 2}, ingredient{Id := "ciment", Nombre := 1}}}
    genre_piece{Id := "fenetre_blinde", Nom := "Mur avec fenêtre blindé", Techno := "construction_en_blinde", Place := place_piece.Bord, Vie := 4000.0, Largeur := 4.0, Profondeur := 0.34, Hauteur := 3.2, Maxi := 999, Cible := true, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 2}, ingredient{Id := "ciment", Nombre := 1}}}
    genre_piece{Id := "escalier_blinde", Nom := "Escalier blindé", Techno := "construction_en_blinde", Place := place_piece.Objet, Vie := 4000.0, Largeur := 3.8, Profondeur := 4.15, Hauteur := 3.41, Maxi := 999, Cible := false, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 2}, ingredient{Id := "ciment", Nombre := 1}}}

RangPiece:[string]int = map:
    "marmite" => 0
    "atelier_d_armes" => 1
    "garage" => 2
    "laboratoire" => 3
    "chaine_d_assemblage" => 4
    "forge_a_acier" => 5
    "chaine_d_armement" => 6
    "chaine_d_assemblage_ii" => 7
    "four_electrique" => 8
    "table_de_soins_electrique" => 9
    "cuisiniere_electrique" => 10
    "raffinerie" => 11
    "chaine_d_armement_ii" => 12
    "raffinerie_avancee" => 13
    "four_geant" => 14
    "etabli_de_pointe" => 15
    "generateur_a_manivelle" => 16
    "generateur_a_essence" => 17
    "generateur_a_charbon" => 18
    "batterie_de_stockage" => 19
    "panneau_solaire" => 20
    "eolienne" => 21
    "grand_generateur" => 22
    "generateur_a_noyau" => 23
    "mine_de_ferraille" => 24
    "pompe_a_eau" => 25
    "serre" => 26
    "tapis_roulant" => 27
    "mine_de_charbon" => 28
    "pompe_a_petrole" => 29
    "foreuse" => 30
    "mine_de_soufre" => 31
    "derrick" => 32
    "extracteur_profond" => 33
    "duplicateur" => 34
    "ferme_automatique" => 35
    "armurerie" => 36
    "refrigerateur" => 37
    "citerne" => 38
    "coffre_en_acier" => 39
    "coffre_blinde" => 40
    "coffre_quantique" => 41
    "table_de_cartes" => 42
    "infirmerie" => 43
    "bon_lit" => 44
    "radio" => 45
    "lits_superposes" => 46
    "salle_d_entrainement" => 47
    "chauffage_electrique" => 48
    "centre_de_commande" => 49
    "infirmerie_de_pointe" => 50
    "mur_peint_bleu" => 51
    "mur_peint_rouge" => 52
    "mur_peint_blanc" => 53
    "mur_peint_jaune" => 54
    "lampe" => 55
    "enseigne_lumineuse" => 56
    "ecran_geant" => 57
    "piscine" => 58
    "monument" => 59
    "barricade_en_pierre" => 60
    "chaudron_d_huile" => 61
    "barricade_en_metal" => 62
    "barbeles_electriques" => 63
    "lames_tournantes" => 64
    "mur_electrifie" => 65
    "mur_aimante" => 66
    "barricade_blindee" => 67
    "mur_laser" => 68
    "barricade_irradiee" => 69
    "fosse" => 70
    "mine" => 71
    "mine_electrique" => 72
    "mine_a_acide" => 73
    "plaque_electrique" => 74
    "mine_gelante" => 75
    "mine_a_fragmentation" => 76
    "mine_a_plasma" => 77
    "porte_en_pierre" => 78
    "porte_en_metal" => 79
    "herse" => 80
    "sas_blinde" => 81
    "portail_militaire" => 82
    "porte_a_energie" => 83
    "catapulte" => 84
    "arbalete_fixe" => 85
    "canon_de_rempart" => 86
    "tourelle_automatique_niv_1" => 87
    "tourelle_automatique_niv_2" => 88
    "tourelle_automatique_niv_3" => 89
    "tourelle_a_pompe" => 90
    "tourelle_a_acide" => 91
    "tourelle_lance_flammes" => 92
    "tourelle_lance_missiles" => 93
    "tourelle_givrante" => 94
    "tourelle_mitrailleuse" => 95
    "tourelle_lourde" => 96
    "nid_de_drones" => 97
    "tourelle_tesla" => 98
    "tourelle_laser" => 99
    "tourelle_a_plasma" => 100
    "projecteur" => 101
    "sirene_leurre" => 102
    "ventilateur" => 103
    "robot_de_reparation" => 104
    "drone_de_surveillance" => 105
    "champ_de_force" => 106
    "canon_a_joueurs" => 107
    "teleporteur" => 108
    "baliste_geante" => 109
    "aimant_geant" => 110
    "foreuse_chauffante" => 111
    "canon_a_impulsion" => 112
    "purificateur_d_air" => 113
    "sol_metal" => 114
    "mur_metal" => 115
    "encadrement_metal" => 116
    "fenetre_metal" => 117
    "escalier_metal" => 118
    "sol_acier" => 119
    "mur_acier" => 120
    "encadrement_acier" => 121
    "fenetre_acier" => 122
    "escalier_acier" => 123
    "sol_blinde" => 124
    "mur_blinde" => 125
    "encadrement_blinde" => 126
    "fenetre_blinde" => 127
    "escalier_blinde" => 128

ModeleNouveau(E:entity, Id:string)<transacts><decides>:mesh_component =
    case (Id):
        "marmite" => Modeles.SM_marmite{Entity := E}
        "atelier_d_armes" => Modeles.SM_atelier_d_armes{Entity := E}
        "garage" => Modeles.SM_garage{Entity := E}
        "laboratoire" => Modeles.SM_laboratoire{Entity := E}
        "chaine_d_assemblage" => Modeles.SM_chaine_d_assemblage{Entity := E}
        "forge_a_acier" => Modeles.SM_forge_a_acier{Entity := E}
        "chaine_d_armement" => Modeles.SM_chaine_d_armement{Entity := E}
        "chaine_d_assemblage_ii" => Modeles.SM_chaine_d_assemblage_ii{Entity := E}
        "four_electrique" => Modeles.SM_four_electrique{Entity := E}
        "table_de_soins_electrique" => Modeles.SM_table_de_soins_electrique{Entity := E}
        "cuisiniere_electrique" => Modeles.SM_cuisiniere_electrique{Entity := E}
        "raffinerie" => Modeles.SM_raffinerie{Entity := E}
        "chaine_d_armement_ii" => Modeles.SM_chaine_d_armement_ii{Entity := E}
        "raffinerie_avancee" => Modeles.SM_raffinerie_avancee{Entity := E}
        "four_geant" => Modeles.SM_four_geant{Entity := E}
        "etabli_de_pointe" => Modeles.SM_etabli_de_pointe{Entity := E}
        "generateur_a_manivelle" => Modeles.SM_generateur_a_manivelle{Entity := E}
        "generateur_a_essence" => Modeles.SM_generateur_a_essence{Entity := E}
        "generateur_a_charbon" => Modeles.SM_generateur_a_charbon{Entity := E}
        "batterie_de_stockage" => Modeles.SM_batterie_de_stockage{Entity := E}
        "panneau_solaire" => Modeles.SM_panneau_solaire{Entity := E}
        "eolienne" => Modeles.SM_eolienne{Entity := E}
        "grand_generateur" => Modeles.SM_grand_generateur{Entity := E}
        "generateur_a_noyau" => Modeles.SM_generateur_a_noyau{Entity := E}
        "mine_de_ferraille" => Modeles.SM_mine_de_ferraille{Entity := E}
        "pompe_a_eau" => Modeles.SM_pompe_a_eau{Entity := E}
        "serre" => Modeles.SM_serre{Entity := E}
        "tapis_roulant" => Modeles.SM_tapis_roulant{Entity := E}
        "mine_de_charbon" => Modeles.SM_mine_de_charbon{Entity := E}
        "pompe_a_petrole" => Modeles.SM_pompe_a_petrole{Entity := E}
        "foreuse" => Modeles.SM_foreuse{Entity := E}
        "mine_de_soufre" => Modeles.SM_mine_de_soufre{Entity := E}
        "derrick" => Modeles.SM_derrick{Entity := E}
        "extracteur_profond" => Modeles.SM_extracteur_profond{Entity := E}
        "duplicateur" => Modeles.SM_duplicateur{Entity := E}
        "ferme_automatique" => Modeles.SM_ferme_automatique{Entity := E}
        "armurerie" => Modeles.SM_armurerie{Entity := E}
        "refrigerateur" => Modeles.SM_refrigerateur{Entity := E}
        "citerne" => Modeles.SM_citerne{Entity := E}
        "coffre_en_acier" => Modeles.SM_coffre_en_acier{Entity := E}
        "coffre_blinde" => Modeles.SM_coffre_blinde{Entity := E}
        "coffre_quantique" => Modeles.SM_coffre_quantique{Entity := E}
        "table_de_cartes" => Modeles.SM_table_de_cartes{Entity := E}
        "infirmerie" => Modeles.SM_infirmerie{Entity := E}
        "bon_lit" => Modeles.SM_bon_lit{Entity := E}
        "radio" => Modeles.SM_radio{Entity := E}
        "lits_superposes" => Modeles.SM_lits_superposes{Entity := E}
        "salle_d_entrainement" => Modeles.SM_salle_d_entrainement{Entity := E}
        "chauffage_electrique" => Modeles.SM_chauffage_electrique{Entity := E}
        "centre_de_commande" => Modeles.SM_centre_de_commande{Entity := E}
        "infirmerie_de_pointe" => Modeles.SM_infirmerie_de_pointe{Entity := E}
        "mur_peint_bleu" => Modeles.SM_mur_peint_bleu{Entity := E}
        "mur_peint_rouge" => Modeles.SM_mur_peint_rouge{Entity := E}
        "mur_peint_blanc" => Modeles.SM_mur_peint_blanc{Entity := E}
        "mur_peint_jaune" => Modeles.SM_mur_peint_jaune{Entity := E}
        "lampe" => Modeles.SM_lampe{Entity := E}
        "enseigne_lumineuse" => Modeles.SM_enseigne_lumineuse{Entity := E}
        "ecran_geant" => Modeles.SM_ecran_geant{Entity := E}
        "piscine" => Modeles.SM_piscine{Entity := E}
        "monument" => Modeles.SM_monument{Entity := E}
        "barricade_en_pierre" => Modeles.SM_barricade_en_pierre{Entity := E}
        "chaudron_d_huile" => Modeles.SM_chaudron_d_huile{Entity := E}
        "barricade_en_metal" => Modeles.SM_barricade_en_metal{Entity := E}
        "barbeles_electriques" => Modeles.SM_barbeles_electriques{Entity := E}
        "lames_tournantes" => Modeles.SM_lames_tournantes{Entity := E}
        "mur_electrifie" => Modeles.SM_mur_electrifie{Entity := E}
        "mur_aimante" => Modeles.SM_mur_aimante{Entity := E}
        "barricade_blindee" => Modeles.SM_barricade_blindee{Entity := E}
        "mur_laser" => Modeles.SM_mur_laser{Entity := E}
        "barricade_irradiee" => Modeles.SM_barricade_irradiee{Entity := E}
        "fosse" => Modeles.SM_fosse{Entity := E}
        "mine" => Modeles.SM_mine{Entity := E}
        "mine_electrique" => Modeles.SM_mine_electrique{Entity := E}
        "mine_a_acide" => Modeles.SM_mine_a_acide{Entity := E}
        "plaque_electrique" => Modeles.SM_plaque_electrique{Entity := E}
        "mine_gelante" => Modeles.SM_mine_gelante{Entity := E}
        "mine_a_fragmentation" => Modeles.SM_mine_a_fragmentation{Entity := E}
        "mine_a_plasma" => Modeles.SM_mine_a_plasma{Entity := E}
        "porte_en_pierre" => Modeles.SM_encadrement_pierre{Entity := E}
        "porte_en_metal" => Modeles.SM_encadrement_metal{Entity := E}
        "herse" => Modeles.SM_encadrement_pierre{Entity := E}
        "sas_blinde" => Modeles.SM_encadrement_acier{Entity := E}
        "portail_militaire" => Modeles.SM_encadrement_blinde{Entity := E}
        "porte_a_energie" => Modeles.SM_encadrement_acier{Entity := E}
        "catapulte" => Modeles.SM_catapulte{Entity := E}
        "arbalete_fixe" => Modeles.SM_arbalete_fixe{Entity := E}
        "canon_de_rempart" => Modeles.SM_canon_de_rempart{Entity := E}
        "tourelle_automatique_niv_1" => Modeles.SM_tourelle_automatique_niv_1{Entity := E}
        "tourelle_automatique_niv_2" => Modeles.SM_tourelle_automatique_niv_2{Entity := E}
        "tourelle_automatique_niv_3" => Modeles.SM_tourelle_automatique_niv_3{Entity := E}
        "tourelle_a_pompe" => Modeles.SM_tourelle_a_pompe{Entity := E}
        "tourelle_a_acide" => Modeles.SM_tourelle_a_acide{Entity := E}
        "tourelle_lance_flammes" => Modeles.SM_tourelle_lance_flammes{Entity := E}
        "tourelle_lance_missiles" => Modeles.SM_tourelle_lance_missiles{Entity := E}
        "tourelle_givrante" => Modeles.SM_tourelle_givrante{Entity := E}
        "tourelle_mitrailleuse" => Modeles.SM_tourelle_mitrailleuse{Entity := E}
        "tourelle_lourde" => Modeles.SM_tourelle_lourde{Entity := E}
        "nid_de_drones" => Modeles.SM_nid_de_drones{Entity := E}
        "tourelle_tesla" => Modeles.SM_tourelle_tesla{Entity := E}
        "tourelle_laser" => Modeles.SM_tourelle_laser{Entity := E}
        "tourelle_a_plasma" => Modeles.SM_tourelle_a_plasma{Entity := E}
        "projecteur" => Modeles.SM_projecteur{Entity := E}
        "sirene_leurre" => Modeles.SM_sirene_leurre{Entity := E}
        "ventilateur" => Modeles.SM_ventilateur{Entity := E}
        "robot_de_reparation" => Modeles.SM_robot_de_reparation{Entity := E}
        "drone_de_surveillance" => Modeles.SM_drone_de_surveillance{Entity := E}
        "champ_de_force" => Modeles.SM_champ_de_force{Entity := E}
        "canon_a_joueurs" => Modeles.SM_canon_a_joueurs{Entity := E}
        "teleporteur" => Modeles.SM_teleporteur{Entity := E}
        "baliste_geante" => Modeles.SM_baliste_geante{Entity := E}
        "aimant_geant" => Modeles.SM_aimant_geant{Entity := E}
        "foreuse_chauffante" => Modeles.SM_foreuse_chauffante{Entity := E}
        "canon_a_impulsion" => Modeles.SM_canon_a_impulsion{Entity := E}
        "purificateur_d_air" => Modeles.SM_purificateur_d_air{Entity := E}
        "sol_metal" => Modeles.SM_sol_metal{Entity := E}
        "mur_metal" => Modeles.SM_mur_metal{Entity := E}
        "encadrement_metal" => Modeles.SM_encadrement_metal{Entity := E}
        "fenetre_metal" => Modeles.SM_fenetre_metal{Entity := E}
        "escalier_metal" => Modeles.SM_rampe_metal{Entity := E}
        "sol_acier" => Modeles.SM_sol_acier{Entity := E}
        "mur_acier" => Modeles.SM_mur_acier{Entity := E}
        "encadrement_acier" => Modeles.SM_encadrement_acier{Entity := E}
        "fenetre_acier" => Modeles.SM_fenetre_acier{Entity := E}
        "escalier_acier" => Modeles.SM_rampe_acier{Entity := E}
        "sol_blinde" => Modeles.SM_sol_blinde{Entity := E}
        "mur_blinde" => Modeles.SM_mur_blinde{Entity := E}
        "encadrement_blinde" => Modeles.SM_encadrement_blinde{Entity := E}
        "fenetre_blinde" => Modeles.SM_fenetre_blinde{Entity := E}
        "escalier_blinde" => Modeles.SM_rampe_blinde{Entity := E}
        _ =>
            false?
            Modeles.SM_sol{Entity := E}

# La partie qui bouge d'une porte.
BattantDe(E:entity, Id:string)<transacts><decides>:mesh_component =
    case (Id):
        "porte_en_bois" => Modeles.SM_porte{Entity := E}
        "porte_en_pierre" => Modeles.SM_porte_pierre{Entity := E}
        "porte_en_metal" => Modeles.SM_porte_metal{Entity := E}
        "herse" => Modeles.SM_herse{Entity := E}
        "sas_blinde" => Modeles.SM_porte_sas{Entity := E}
        "portail_militaire" => Modeles.SM_porte_militaire{Entity := E}
        "porte_a_energie" => Modeles.SM_porte_energie{Entity := E}
        _ =>
            false?
            Modeles.SM_porte{Entity := E}

# Ce que les marchands vendent et reprennent, par lots, en pièces.
article := struct<computes>:
    Id:string
    Genre:string
    Niveau:int
    Lot:int
    Achat:int
    Vente:int

Articles:[]article = array:
    article{Id := "bois", Genre := "vie", Niveau := 1, Lot := 20, Achat := 36, Vente := 9}
    article{Id := "pierre", Genre := "metal", Niveau := 1, Lot := 20, Achat := 36, Vente := 9}
    article{Id := "fibre", Genre := "vie", Niveau := 1, Lot := 20, Achat := 36, Vente := 9}
    article{Id := "viande", Genre := "vie", Niveau := 1, Lot := 20, Achat := 36, Vente := 9}
    article{Id := "os", Genre := "vie", Niveau := 1, Lot := 20, Achat := 36, Vente := 9}
    article{Id := "tissu", Genre := "vie", Niveau := 1, Lot := 20, Achat := 36, Vente := 9}
    article{Id := "cuir", Genre := "vie", Niveau := 1, Lot := 20, Achat := 36, Vente := 9}
    article{Id := "ferraille", Genre := "metal", Niveau := 10, Lot := 20, Achat := 70, Vente := 17}
    article{Id := "charbon", Genre := "metal", Niveau := 8, Lot := 20, Achat := 65, Vente := 16}
    article{Id := "cuivre", Genre := "metal", Niveau := 25, Lot := 10, Achat := 65, Vente := 16}
    article{Id := "soufre", Genre := "metal", Niveau := 20, Lot := 10, Achat := 55, Vente := 13}
    article{Id := "plastique", Genre := "vie", Niveau := 20, Lot := 10, Achat := 55, Vente := 13}
    article{Id := "verre", Genre := "vie", Niveau := 12, Lot := 20, Achat := 80, Vente := 20}
    article{Id := "caoutchouc", Genre := "vie", Niveau := 11, Lot := 20, Achat := 75, Vente := 18}
    article{Id := "eau", Genre := "vie", Niveau := 1, Lot := 20, Achat := 36, Vente := 9}
    article{Id := "graine", Genre := "vie", Niveau := 1, Lot := 20, Achat := 36, Vente := 9}
    article{Id := "legume", Genre := "vie", Niveau := 1, Lot := 20, Achat := 36, Vente := 9}
    article{Id := "conserve", Genre := "vie", Niveau := 14, Lot := 20, Achat := 85, Vente := 21}
    article{Id := "cle_usb", Genre := "technique", Niveau := 26, Lot := 10, Achat := 65, Vente := 16}
    article{Id := "batterie", Genre := "technique", Niveau := 26, Lot := 10, Achat := 65, Vente := 16}
    article{Id := "ressort", Genre := "metal", Niveau := 13, Lot := 20, Achat := 80, Vente := 20}
    article{Id := "tuyau", Genre := "metal", Niveau := 11, Lot := 20, Achat := 75, Vente := 18}
    article{Id := "huile", Genre := "vie", Niveau := 18, Lot := 10, Achat := 50, Vente := 12}
    article{Id := "acide", Genre := "technique", Niveau := 8, Lot := 20, Achat := 65, Vente := 16}
    article{Id := "spore_lumineuse", Genre := "technique", Niveau := 8, Lot := 20, Achat := 65, Vente := 16}
    article{Id := "os_durci", Genre := "metal", Niveau := 14, Lot := 20, Achat := 85, Vente := 21}
    article{Id := "nerf_electrique", Genre := "technique", Niveau := 26, Lot := 10, Achat := 65, Vente := 16}
    article{Id := "vase_noire", Genre := "technique", Niveau := 20, Lot := 10, Achat := 55, Vente := 13}
    article{Id := "acier_magnetique", Genre := "metal", Niveau := 34, Lot := 10, Achat := 80, Vente := 20}
    article{Id := "petrole_brut", Genre := "technique", Niveau := 34, Lot := 10, Achat := 80, Vente := 20}
    article{Id := "givre_vif", Genre := "technique", Niveau := 46, Lot := 10, Achat := 105, Vente := 26}
    article{Id := "alliage_militaire", Genre := "metal", Niveau := 58, Lot := 10, Achat := 125, Vente := 31}
    article{Id := "cristal_toxique", Genre := "technique", Niveau := 70, Lot := 10, Achat := 150, Vente := 37}
    article{Id := "corde", Genre := "vie", Niveau := 4, Lot := 10, Achat := 110, Vente := 27}
    article{Id := "lingot_de_fer", Genre := "metal", Niveau := 10, Lot := 10, Achat := 85, Vente := 21}
    article{Id := "clou", Genre := "metal", Niveau := 11, Lot := 20, Achat := 41, Vente := 10}
    article{Id := "planche", Genre := "vie", Niveau := 11, Lot := 5, Achat := 175, Vente := 43}
    article{Id := "roue", Genre := "metal", Niveau := 12, Lot := 5, Achat := 120, Vente := 30}
    article{Id := "engrenage", Genre := "metal", Niveau := 15, Lot := 10, Achat := 100, Vente := 25}
    article{Id := "ciment", Genre := "metal", Niveau := 16, Lot := 10, Achat := 50, Vente := 12}
    article{Id := "canon", Genre := "metal", Niveau := 20, Lot := 5, Achat := 270, Vente := 67}
    article{Id := "poudre", Genre := "technique", Niveau := 20, Lot := 10, Achat := 140, Vente := 35}
    article{Id := "mecanisme_d_arme", Genre := "technique", Niveau := 22, Lot := 2, Achat := 170, Vente := 42}
    article{Id := "moteur_simple", Genre := "metal", Niveau := 23, Lot := 2, Achat := 325, Vente := 81}
    article{Id := "chassis_leger", Genre := "metal", Niveau := 23, Lot := 2, Achat := 255, Vente := 63}
    article{Id := "explosif", Genre := "technique", Niveau := 26, Lot := 2, Achat := 180, Vente := 45}
    article{Id := "fil_de_cuivre", Genre := "technique", Niveau := 27, Lot := 10, Achat := 50, Vente := 12}
    article{Id := "carte_mere", Genre := "technique", Niveau := 31, Lot := 5, Achat := 200, Vente := 50}
    article{Id := "polymere", Genre := "vie", Niveau := 35, Lot := 10, Achat := 185, Vente := 46}
    article{Id := "lingot_d_acier", Genre := "metal", Niveau := 35, Lot := 10, Achat := 160, Vente := 40}
    article{Id := "fibre_de_carbone", Genre := "vie", Niveau := 38, Lot := 5, Achat := 125, Vente := 31}
    article{Id := "circuit_avance", Genre := "technique", Niveau := 38, Lot := 2, Achat := 285, Vente := 71}
    article{Id := "moteur_puissant", Genre := "metal", Niveau := 39, Lot := 1, Achat := 675, Vente := 168}
    article{Id := "tissu_renforce", Genre := "vie", Niveau := 40, Lot := 5, Achat := 120, Vente := 30}
    article{Id := "chassis_lourd", Genre := "metal", Niveau := 40, Lot := 1, Achat := 420, Vente := 105}
    article{Id := "solvant", Genre := "vie", Niveau := 42, Lot := 10, Achat := 175, Vente := 43}
    article{Id := "lingot_magnetique", Genre := "metal", Niveau := 44, Lot := 5, Achat := 230, Vente := 57}
    article{Id := "moteur_electrique", Genre := "technique", Niveau := 44, Lot := 2, Achat := 305, Vente := 76}
    article{Id := "essence", Genre := "technique", Niveau := 47, Lot := 5, Achat := 100, Vente := 25}
    article{Id := "batterie_haute_capacite", Genre := "technique", Niveau := 49, Lot := 5, Achat := 285, Vente := 71}
    article{Id := "acier_composite", Genre := "metal", Niveau := 50, Lot := 5, Achat := 205, Vente := 51}
    article{Id := "ordinateur", Genre := "technique", Niveau := 50, Lot := 1, Achat := 685, Vente := 171}
    article{Id := "chenille", Genre := "metal", Niveau := 55, Lot := 1, Achat := 280, Vente := 70}
    article{Id := "filtre", Genre := "vie", Niveau := 56, Lot := 2, Achat := 145, Vente := 36}
    article{Id := "carburant_lourd", Genre := "technique", Niveau := 59, Lot := 5, Achat := 215, Vente := 53}
    article{Id := "canon_lourd", Genre := "metal", Niveau := 59, Lot := 1, Achat := 1140, Vente := 285}
    article{Id := "lingot_militaire", Genre := "metal", Niveau := 60, Lot := 2, Achat := 160, Vente := 40}
    article{Id := "noyau_thermique", Genre := "technique", Niveau := 64, Lot := 1, Achat := 325, Vente := 81}
    article{Id := "lingot_irradie", Genre := "metal", Niveau := 70, Lot := 2, Achat := 265, Vente := 66}
    article{Id := "lentille", Genre := "technique", Niveau := 72, Lot := 5, Achat := 275, Vente := 68}
    article{Id := "puce_ia", Genre := "technique", Niveau := 73, Lot := 1, Achat := 2660, Vente := 665}

# Ce qui existe dans Fortnite garde l'image de Fortnite : armes à lancer, repas, soins, munitions.
ImageFortniteDe(Id:string)<transacts><decides>:entity =
    case (Id):
        "fleche" => AmmoArrows_BR_CH2S6_Common{}
        "bandage" => Bandage_BR_PreSeason_Common{}
        "legumes_grilles" => Corn_BR_CH2S3_Common{}
        "viande_grillee" => Meat_BR_CH2S6_Uncommon{}
        "soupe" => Cabbage_BR_CH2S3_Common{}
        "petite_potion_de_bouclier" => SmallShieldPotion_BR_CH1S2_Uncommon{}
        "balle_legere" => AmmoLightBullets_BR_PreSeason_Common{}
        "balle_grossiere" => AmmoMediumBullets_BR_PreSeason_Common{}
        "balle_lourde" => AmmoHeavyBullets_BR_PreSeason_Common{}
        "cartouche" => AmmoShells_BR_PreSeason_Common{}
        "mitraille" => AmmoShells_BR_PreSeason_Common{}
        "roquette" => AmmoRockets_BR_PreSeason_Common{}
        "fronde" => Stone_BR_PreSeason_Common{}
        "sarbacane" => PoisonDartTrap_BR_CH1S8_Uncommon{}
        "hachette_de_lancer" => LumpOfCoal_BR_CH2S1_Common{}
        "javelot" => BottleRockets_BR_CH1S7_Uncommon{}
        "bolas" => Flashbang_Ballistic_V1_Common{}
        "cor_de_guerre" => BassBoost_BR_CH6S3_Epic{}
        "couteaux_de_lancer" => RustyCan_BR_CH2S1_Common{}
        "leurre_sonore" => BoomBox_BR_CH1S7_Epic{}
        "cocktail_incendiaire" => FireflyJar_BR_CH2S3_Rare{}
        "bombe_a_clous" => Dynamite_BR_CH1S6_Uncommon{}
        "fumigene" => SmokeGrenade_BR_CH1S1_Uncommon{}
        "grenade" => Grenade_BR_PreSeason_Common{}
        "grenade_electrique" => ShieldBreakerEMP_BR_CH4S4_Rare{}
        "grenade_incendiaire" => FireGrenade_Ballistic_V1_Common{}
        "bombe_collante" => Clinger_BR_CH1S3_Uncommon{}
        "grenade_givrante" => ChillerGrenade_BR_CH1S7_Common{}
        "grenade_ii" => FragGrenade_Ballistic_V1_Common{}
        "grenade_tesla" => OverdriveGrenade_BR_CH7S2_Rare{}
        "grenade_a_impulsion" => ImpulseGrenade_BR_CH1S2_Rare{}
        "grenade_toxique" => StinkBomb_BR_CH1S4_Rare{}
        "grenade_a_implosion" => ShockwaveGrenade_BR_CH1S5_Epic{}
        "disque_a_energie" => UnstableBounceGrenade_BR_CH6S3_Exotic{}
        "balise_de_frappe" => AirStrike_BR_CH1S9_Legendary{}
        "ragout" => RoastedChicken_Creative_V1_Uncommon{}
        "pain" => Banana_BR_CH1S8_Common{}
        "barre_energetique" => Pepper_BR_CH1S8_Common{}
        "trousse_de_soin" => MedKit_BR_PreSeason_Uncommon{}
        "potion_de_bouclier" => ShieldPotion_BR_PreSeason_Rare{}
        "festin" => PizzaParty_BR_CH3S1_Epic{}
        "stimulant" => SpicyFish_BR_CH2S4_Rare{}
        "pizza" => PizzaSlice_BR_CH3S1_Rare{}
        "seringue_de_combat" => MedMist_BR_CH3S1_Uncommon{}
        "chocolat_chaud" => ThermalFish_BR_CH2S4_Legendary{}
        "grande_potion_de_bouclier" => SlurpJuice_BR_CH1S1_Legendary{}
        "ration_militaire" => BananaOfTheGods_BR_CH5S2_Legendary{}
        "pilule_antitoxique" => Herb_Creative_V1_Common{}
        "banquet_du_survivant" => ChugJug_BR_CH1S2_Legendary{}
        _ => ItemNouveau[Id]
