# Quel modèle 3D pour quel objet. Les modèles viennent de tools/modeles.py.

using { /Verse.org/SceneGraph }
using { /Verse.org/Simulation }
using { /Verse.org/SpatialMath }

# Ce qui se pose dans la base.
ModelePiece(E:entity, Id:string)<transacts><decides>:mesh_component =
    case (Id):
        "sol_bois" => Modeles.SM_sol{Entity := E}
        "mur_bois" => Modeles.SM_mur{Entity := E}
        "encadrement_bois" => Modeles.SM_encadrement{Entity := E}
        "fenetre_bois" => Modeles.SM_fenetre{Entity := E}
        "escalier_bois" => Modeles.SM_rampe{Entity := E}
        "porte_en_bois" => Modeles.SM_encadrement{Entity := E}
        "sol_pierre" => Modeles.SM_sol_pierre{Entity := E}
        "mur_pierre" => Modeles.SM_mur_pierre{Entity := E}
        "encadrement_pierre" => Modeles.SM_encadrement_pierre{Entity := E}
        "fenetre_pierre" => Modeles.SM_fenetre_pierre{Entity := E}
        "escalier_pierre" => Modeles.SM_rampe_pierre{Entity := E}
        "etabli" => Modeles.SM_etabli{Entity := E}
        "etabli_de_reparation" => Modeles.SM_etabli_de_reparation{Entity := E}
        "etabli_renforce" => Modeles.SM_etabli_renforce{Entity := E}
        "table_de_soins" => Modeles.SM_table_de_soins{Entity := E}
        "feu_de_camp" => Modeles.SM_feu_de_camp{Entity := E}
        "forge" => Modeles.SM_forge{Entity := E}
        "potager" => Modeles.SM_potager{Entity := E}
        "camp_de_bucherons" => Modeles.SM_camp_de_bucherons{Entity := E}
        "carriere_de_pierre" => Modeles.SM_carriere_de_pierre{Entity := E}
        "collecteur_d_eau" => Modeles.SM_collecteur_d_eau{Entity := E}
        "broyeur" => Modeles.SM_broyeur{Entity := E}
        "coffre_en_bois" => Modeles.SM_coffre{Entity := E}
        "coffre_en_metal" => Modeles.SM_coffre_en_metal{Entity := E}
        "lit" => Modeles.SM_lit{Entity := E}
        "canape" => Modeles.SM_canape{Entity := E}
        "cloche_d_alarme" => Modeles.SM_cloche{Entity := E}
        "torche_murale" => Modeles.SM_torche_murale{Entity := E}
        "socle_a_trophee" => Modeles.SM_socle_a_trophee{Entity := E}
        "tour_de_guet" => Modeles.SM_tour_de_guet{Entity := E}
        "barricade_en_bois" => Modeles.SM_barricade{Entity := E}
        "sacs_de_sable" => Modeles.SM_sacs_de_sable{Entity := E}
        "pics_en_bois" => Modeles.SM_pics{Entity := E}
        "douve_de_pieux" => Modeles.SM_douve{Entity := E}
        "barbeles" => Modeles.SM_barbeles{Entity := E}
        "piege_a_ours" => Modeles.SM_piege_a_ours{Entity := E}
        "chausse_trappes" => Modeles.SM_chausse_trappes{Entity := E}
        "filet_tombant" => Modeles.SM_filet_tombant{Entity := E}
        _ => ModeleNouveau[E, Id]

# Ce qui traîne par terre.
ModeleObjet(E:entity, Id:string)<transacts>:mesh_component =
    case (Id):
        "bois" => Modeles.SM_r_bois{Entity := E}
        "pierre" => Modeles.SM_r_pierre{Entity := E}
        "fibre" => Modeles.SM_r_fibre{Entity := E}
        "tissu" => Modeles.SM_r_tissu{Entity := E}
        "cuir" => Modeles.SM_r_cuir{Entity := E}
        "os" => Modeles.SM_r_os{Entity := E}
        "viande" => Modeles.SM_r_viande{Entity := E}
        "legume" => Modeles.SM_r_legume{Entity := E}
        "graine" => Modeles.SM_r_graine{Entity := E}
        "eau" => Modeles.SM_r_eau{Entity := E}
        "ferraille" => Modeles.SM_r_ferraille{Entity := E}
        "verre" => Modeles.SM_r_verre{Entity := E}
        "caoutchouc" => Modeles.SM_r_caoutchouc{Entity := E}
        "ressort" => Modeles.SM_r_ressort{Entity := E}
        "tuyau" => Modeles.SM_r_tuyau{Entity := E}
        "acide" => Modeles.SM_r_acide{Entity := E}
        "charbon" => Modeles.SM_r_charbon{Entity := E}
        "cuivre" => Modeles.SM_r_cuivre{Entity := E}
        "soufre" => Modeles.SM_r_soufre{Entity := E}
        "plastique" => Modeles.SM_r_plastique{Entity := E}
        "conserve" => Modeles.SM_r_conserve{Entity := E}
        "cle_usb" => Modeles.SM_r_cle_usb{Entity := E}
        "batterie" => Modeles.SM_r_batterie{Entity := E}
        "huile" => Modeles.SM_r_huile{Entity := E}
        "spore_lumineuse" => Modeles.SM_r_spore{Entity := E}
        "noyau_de_boss" => Modeles.SM_r_noyau{Entity := E}
        "os_durci" => Modeles.SM_r_os{Entity := E}
        "nerf_electrique" => Modeles.SM_r_nerf{Entity := E}
        "vase_noire" => Modeles.SM_r_vase{Entity := E}
        "acier_magnetique" => Modeles.SM_r_magnetique{Entity := E}
        "petrole_brut" => Modeles.SM_r_petrole{Entity := E}
        "givre_vif" => Modeles.SM_r_givre{Entity := E}
        "alliage_militaire" => Modeles.SM_r_alliage{Entity := E}
        "cristal_toxique" => Modeles.SM_r_cristal{Entity := E}
        "essence" => Modeles.SM_r_essence{Entity := E}
        _ => Modeles.SM_r_tissu{Entity := E}

# Ce qui vole quand on lance une arme.
ModeleProjectile(E:entity, Id:string)<transacts>:mesh_component =
    case (Id):
        "hachette_de_lancer" => Modeles.SM_p_caillou{Entity := E}
        "javelot" => Modeles.SM_p_javelot{Entity := E}
        "bolas" => Modeles.SM_p_grenade{Entity := E}
        "couteaux_de_lancer" => Modeles.SM_p_caillou{Entity := E}
        "sarbacane" => Modeles.SM_p_flechette{Entity := E}
        "p_grenade" => Modeles.SM_p_grenade{Entity := E}
        "p_bouteille" => Modeles.SM_p_bouteille{Entity := E}
        "p_energie" => Modeles.SM_p_energie{Entity := E}
        "p_disque" => Modeles.SM_p_disque{Entity := E}
        "p_rocher" => Modeles.SM_p_rocher{Entity := E}
        _ => Modeles.SM_p_caillou{Entity := E}

NouvelleRotation(Quart:int)<transacts>:rotation =
    MakeRotationFromYawPitchRollDegrees(90.0 * Quart, 0.0, 0.0)

# La couleur dit la rareté : blanc, vert (se mange), bleu, violet (matière d'une région), or (butin d'un zombie spécial).
RareteDe(Id:string)<transacts>:int =
    case (Id):
        "bois" => 0
        "pierre" => 0
        "fibre" => 0
        "tissu" => 0
        "cuir" => 0
        "os" => 0
        "ferraille" => 0
        "viande" => 1
        "legume" => 1
        "graine" => 1
        "eau" => 1
        "conserve" => 1
        "vase_noire" => 3
        "givre_vif" => 3
        "cristal_toxique" => 3
        "alliage_militaire" => 3
        "batterie" => 3
        "cle_usb" => 3
        "essence" => 3
        _ => if (Bruts.Find[Id]) then 2 else 4

ModeleLueur(E:entity, Rarete:int)<transacts>:mesh_component =
    case (Rarete):
        1 => Modeles.SM_lueur_vert{Entity := E}
        2 => Modeles.SM_lueur_bleu{Entity := E}
        3 => Modeles.SM_lueur_violet{Entity := E}
        4 => Modeles.SM_lueur_or{Entity := E}
        _ => Modeles.SM_lueur_blanc{Entity := E}
