# Généré par tools/formes.py. L'objet Fortnite de chaque pièce : son rang dans la liste reliée à l'appareil, son décalage, sa taille.

using { /Verse.org/Simulation }

forme := struct<computes>:
    Rang:int
    Avant:float
    Gauche:float
    Haut:float
    Taille:float
    Quart:int
    # Où commence sa réserve sous la carte, et combien il y en a. -1 : créé sur le moment.
    Debut:int
    Nombre:int

FormeDe:[string]forme = map:
    "mur_bois" => forme{Rang := 0, Avant := 0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := 0, Nombre := 70}
    "fenetre_bois" => forme{Rang := 1, Avant := 0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := 70, Nombre := 16}
    "encadrement_bois" => forme{Rang := 2, Avant := 0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := 86, Nombre := 10}
    "porte_en_bois" => forme{Rang := 3, Avant := 0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := 96, Nombre := 12}
    "sol_bois" => forme{Rang := 4, Avant := -0.0, Gauche := 256.0, Haut := -12.0, Taille := 1.0, Quart := 0, Debut := 108, Nombre := 60}
    "escalier_bois" => forme{Rang := 5, Avant := 0.0, Gauche := 256.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := 168, Nombre := 14}
    "mur_pierre" => forme{Rang := 6, Avant := 0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := 182, Nombre := 45}
    "fenetre_pierre" => forme{Rang := 7, Avant := 0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := 227, Nombre := 10}
    "encadrement_pierre" => forme{Rang := 8, Avant := 0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := 237, Nombre := 6}
    "porte_en_pierre" => forme{Rang := 9, Avant := 0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := 243, Nombre := 8}
    "sol_pierre" => forme{Rang := 10, Avant := -0.0, Gauche := 256.0, Haut := -13.0, Taille := 1.0, Quart := 0, Debut := 251, Nombre := 36}
    "escalier_pierre" => forme{Rang := 11, Avant := 0.0, Gauche := 256.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := 287, Nombre := 8}
    "mur_metal" => forme{Rang := 12, Avant := 0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := 295, Nombre := 45}
    "fenetre_metal" => forme{Rang := 13, Avant := 0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := 340, Nombre := 10}
    "encadrement_metal" => forme{Rang := 14, Avant := 0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := 350, Nombre := 6}
    "porte_en_metal" => forme{Rang := 15, Avant := 0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := 356, Nombre := 8}
    "sol_metal" => forme{Rang := 16, Avant := -0.0, Gauche := 256.0, Haut := -16.0, Taille := 1.0, Quart := 0, Debut := 364, Nombre := 36}
    "escalier_metal" => forme{Rang := 17, Avant := 0.0, Gauche := 256.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := 400, Nombre := 8}
    "mur_acier" => forme{Rang := 18, Avant := 0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := 408, Nombre := 45}
    "fenetre_acier" => forme{Rang := 19, Avant := 0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := 453, Nombre := 10}
    "encadrement_acier" => forme{Rang := 20, Avant := 0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := 463, Nombre := 6}
    "sas_blinde" => forme{Rang := 21, Avant := 0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := 469, Nombre := 8}
    "sol_acier" => forme{Rang := 22, Avant := -0.0, Gauche := 256.0, Haut := -17.0, Taille := 1.0, Quart := 0, Debut := 477, Nombre := 36}
    "escalier_acier" => forme{Rang := 23, Avant := 0.0, Gauche := 256.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := 513, Nombre := 8}
    "mur_blinde" => forme{Rang := 24, Avant := 0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := 521, Nombre := 45}
    "fenetre_blinde" => forme{Rang := 25, Avant := 0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := 566, Nombre := 10}
    "encadrement_blinde" => forme{Rang := 26, Avant := 0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := 576, Nombre := 6}
    "portail_militaire" => forme{Rang := 27, Avant := 0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := 582, Nombre := 8}
    "sol_blinde" => forme{Rang := 28, Avant := -0.0, Gauche := 256.0, Haut := -8.0, Taille := 1.0, Quart := 0, Debut := 590, Nombre := 36}
    "escalier_blinde" => forme{Rang := 29, Avant := 0.0, Gauche := 256.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := 626, Nombre := 8}
    "herse" => forme{Rang := 30, Avant := 0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := 634, Nombre := 4}
    "porte_a_energie" => forme{Rang := 31, Avant := 0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := 638, Nombre := 4}
    "mur_peint_bleu" => forme{Rang := 32, Avant := 0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := 642, Nombre := 12}
    "mur_peint_rouge" => forme{Rang := 33, Avant := 0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := 654, Nombre := 12}
    "etabli" => forme{Rang := 34, Avant := -0.0, Gauche := 35.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "feu_de_camp" => forme{Rang := 35, Avant := -0.0, Gauche := 0.0, Haut := 2.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "coffre_en_bois" => forme{Rang := 36, Avant := -0.0, Gauche := -0.5, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "lit" => forme{Rang := 37, Avant := -4.5, Gauche := 3.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "potager" => forme{Rang := 38, Avant := 6.0, Gauche := 0.5, Haut := 6.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "torche_murale" => forme{Rang := 39, Avant := 1.1, Gauche := 24.8, Haut := 46.8, Taille := 0.55, Quart := 0, Debut := -1, Nombre := 0}
    "camp_de_bucherons" => forme{Rang := 40, Avant := 4.3, Gauche := 0.2, Haut := 4.0, Taille := 0.45, Quart := 0, Debut := -1, Nombre := 0}
    "carriere_de_pierre" => forme{Rang := 41, Avant := 5.0, Gauche := -11.8, Haut := 115.5, Taille := 0.42, Quart := 0, Debut := -1, Nombre := 0}
    "collecteur_d_eau" => forme{Rang := 42, Avant := 21.5, Gauche := 9.5, Haut := 1.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "pics_en_bois" => forme{Rang := 43, Avant := 3.3, Gauche := 25.4, Haut := 3.8, Taille := 0.939, Quart := 0, Debut := 666, Nombre := 10}
    "sacs_de_sable" => forme{Rang := 44, Avant := -126.0, Gauche := 0.5, Haut := 3.0, Taille := 1.0, Quart := 0, Debut := 676, Nombre := 10}
    "barricade_en_bois" => forme{Rang := 45, Avant := -67.0, Gauche := 14.0, Haut := 8.0, Taille := 1.0, Quart := 0, Debut := 686, Nombre := 10}
    "cloche_d_alarme" => forme{Rang := 46, Avant := -0.0, Gauche := 0.0, Haut := 281.6, Taille := 2.2, Quart := 0, Debut := -1, Nombre := 0}
    "douve_de_pieux" => forme{Rang := 47, Avant := -234.0, Gauche := 0.0, Haut := 0.0, Taille := 0.878, Quart := 0, Debut := 696, Nombre := 10}
    "forge" => forme{Rang := 48, Avant := -0.5, Gauche := -2.5, Haut := 1.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "canape" => forme{Rang := 49, Avant := 1.0, Gauche := 43.0, Haut := 1.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "etabli_renforce" => forme{Rang := 50, Avant := -0.0, Gauche := 35.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "table_de_soins" => forme{Rang := 51, Avant := -6.5, Gauche := 0.0, Haut := 1.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "barbeles" => forme{Rang := 52, Avant := -226.8, Gauche := -4.4, Haut := 2.6, Taille := 0.879, Quart := 0, Debut := 706, Nombre := 10}
    "broyeur" => forme{Rang := 53, Avant := -1.2, Gauche := 0.0, Haut := 0.0, Taille := 2.4, Quart := 0, Debut := -1, Nombre := 0}
    "tour_de_guet" => forme{Rang := 54, Avant := -0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "coffre_en_metal" => forme{Rang := 55, Avant := 4.6, Gauche := -0.7, Haut := 0.0, Taille := 1.313, Quart := 0, Debut := -1, Nombre := 0}
    "piege_a_ours" => forme{Rang := 56, Avant := 0.5, Gauche := 1.5, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := 716, Nombre := 10}
    "chausse_trappes" => forme{Rang := 57, Avant := 24.5, Gauche := 9.5, Haut := 1.0, Taille := 1.0, Quart := 0, Debut := 726, Nombre := 10}
    "filet_tombant" => forme{Rang := 58, Avant := -0.0, Gauche := 0.0, Haut := 166.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "socle_a_trophee" => forme{Rang := 59, Avant := -0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "marmite" => forme{Rang := 60, Avant := 14.5, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "atelier_d_armes" => forme{Rang := 61, Avant := -2.0, Gauche := -2.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "garage" => forme{Rang := 62, Avant := -0.0, Gauche := 246.6, Haut := -40.0, Taille := 0.952, Quart := 0, Debut := -1, Nombre := 0}
    "laboratoire" => forme{Rang := 63, Avant := -0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "chaine_d_assemblage" => forme{Rang := 64, Avant := 10.0, Gauche := -4.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "forge_a_acier" => forme{Rang := 65, Avant := -6.6, Gauche := -9.9, Haut := 5.7, Taille := 0.945, Quart := 0, Debut := -1, Nombre := 0}
    "chaine_d_armement" => forme{Rang := 66, Avant := -5.5, Gauche := 7.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "chaine_d_assemblage_ii" => forme{Rang := 67, Avant := 14.5, Gauche := 34.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "four_electrique" => forme{Rang := 68, Avant := -0.0, Gauche := 55.5, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "table_de_soins_electrique" => forme{Rang := 69, Avant := -11.0, Gauche := -1.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "cuisiniere_electrique" => forme{Rang := 70, Avant := 0.6, Gauche := 46.4, Haut := -1.2, Taille := 1.204, Quart := 0, Debut := -1, Nombre := 0}
    "raffinerie" => forme{Rang := 71, Avant := -0.0, Gauche := 0.0, Haut := -1.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "chaine_d_armement_ii" => forme{Rang := 72, Avant := -0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "raffinerie_avancee" => forme{Rang := 73, Avant := -223.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "four_geant" => forme{Rang := 74, Avant := -0.0, Gauche := 15.5, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "etabli_de_pointe" => forme{Rang := 75, Avant := -0.0, Gauche := -3.5, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "generateur_a_manivelle" => forme{Rang := 76, Avant := 2.5, Gauche := 13.5, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "generateur_a_essence" => forme{Rang := 77, Avant := 1.0, Gauche := 16.5, Haut := 1.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "generateur_a_charbon" => forme{Rang := 78, Avant := 12.5, Gauche := -2.5, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "batterie_de_stockage" => forme{Rang := 79, Avant := -0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "panneau_solaire" => forme{Rang := 80, Avant := -0.5, Gauche := -13.3, Haut := 2.8, Taille := 0.95, Quart := 0, Debut := -1, Nombre := 0}
    "eolienne" => forme{Rang := 81, Avant := -7.5, Gauche := 96.0, Haut := 94.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "grand_generateur" => forme{Rang := 82, Avant := 17.5, Gauche := 9.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "generateur_a_noyau" => forme{Rang := 83, Avant := -57.5, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "mine_de_ferraille" => forme{Rang := 84, Avant := 0.5, Gauche := 84.5, Haut := -22.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "pompe_a_eau" => forme{Rang := 85, Avant := -7.0, Gauche := 0.0, Haut := 2.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "serre" => forme{Rang := 86, Avant := 7.8, Gauche := 0.0, Haut := 0.0, Taille := 0.866, Quart := 0, Debut := -1, Nombre := 0}
    "tapis_roulant" => forme{Rang := 87, Avant := -0.0, Gauche := -240.1, Haut := 0.0, Taille := 0.938, Quart := 0, Debut := -1, Nombre := 0}
    "mine_de_charbon" => forme{Rang := 88, Avant := -0.0, Gauche := 84.0, Haut := -24.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "pompe_a_petrole" => forme{Rang := 89, Avant := 0.5, Gauche := 3.0, Haut := 6.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "foreuse" => forme{Rang := 90, Avant := -0.0, Gauche := 94.7, Haut := 1.6, Taille := 0.799, Quart := 0, Debut := -1, Nombre := 0}
    "mine_de_soufre" => forme{Rang := 91, Avant := -0.0, Gauche := -59.0, Haut := 8.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "derrick" => forme{Rang := 92, Avant := -2.5, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "extracteur_profond" => forme{Rang := 93, Avant := -0.0, Gauche := -7.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "duplicateur" => forme{Rang := 94, Avant := -0.0, Gauche := -8.5, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "ferme_automatique" => forme{Rang := 95, Avant := -1.0, Gauche := 13.5, Haut := 1.0, Taille := 0.998, Quart := 0, Debut := -1, Nombre := 0}
    "armurerie" => forme{Rang := 96, Avant := -2.6, Gauche := 1.3, Haut := 0.0, Taille := 2.6, Quart := 0, Debut := -1, Nombre := 0}
    "refrigerateur" => forme{Rang := 97, Avant := -0.0, Gauche := 60.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "citerne" => forme{Rang := 98, Avant := -0.0, Gauche := -4.5, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "coffre_en_acier" => forme{Rang := 99, Avant := 5.0, Gauche := 3.5, Haut := 4.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "coffre_blinde" => forme{Rang := 100, Avant := -0.0, Gauche := 54.0, Haut := 0.0, Taille := 1.368, Quart := 0, Debut := -1, Nombre := 0}
    "coffre_quantique" => forme{Rang := 101, Avant := 2.0, Gauche := 0.0, Haut := -1.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "table_de_cartes" => forme{Rang := 102, Avant := -0.0, Gauche := 0.0, Haut := 3.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "infirmerie" => forme{Rang := 103, Avant := -0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "bon_lit" => forme{Rang := 104, Avant := -107.0, Gauche := 139.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "radio" => forme{Rang := 105, Avant := -43.2, Gauche := -66.6, Haut := 0.0, Taille := 1.8, Quart := 0, Debut := -1, Nombre := 0}
    "lits_superposes" => forme{Rang := 106, Avant := -0.0, Gauche := 5.0, Haut := -1.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "salle_d_entrainement" => forme{Rang := 107, Avant := -0.0, Gauche := -3.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "chauffage_electrique" => forme{Rang := 108, Avant := -0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "centre_de_commande" => forme{Rang := 109, Avant := 108.5, Gauche := -96.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "infirmerie_de_pointe" => forme{Rang := 110, Avant := -0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "lampe" => forme{Rang := 111, Avant := -69.8, Gauche := -0.5, Haut := -1.0, Taille := 0.97, Quart := 0, Debut := -1, Nombre := 0}
    "enseigne_lumineuse" => forme{Rang := 112, Avant := -4.0, Gauche := 30.4, Haut := 115.2, Taille := 1.6, Quart := 0, Debut := -1, Nombre := 0}
    "ecran_geant" => forme{Rang := 113, Avant := -0.0, Gauche := 9.0, Haut := 107.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "piscine" => forme{Rang := 114, Avant := -0.0, Gauche := 0.5, Haut := 1.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "monument" => forme{Rang := 115, Avant := -0.0, Gauche := 9.0, Haut := 11.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "barricade_en_pierre" => forme{Rang := 116, Avant := -0.0, Gauche := 0.0, Haut := 0.9, Taille := 0.892, Quart := 0, Debut := 736, Nombre := 10}
    "chaudron_d_huile" => forme{Rang := 117, Avant := -2.4, Gauche := 0.8, Haut := 3.2, Taille := 1.6, Quart := 0, Debut := -1, Nombre := 0}
    "barricade_en_metal" => forme{Rang := 118, Avant := -130.5, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := 746, Nombre := 10}
    "barbeles_electriques" => forme{Rang := 119, Avant := 0.9, Gauche := 0.4, Haut := 8.9, Taille := 0.889, Quart := 0, Debut := -1, Nombre := 0}
    "lames_tournantes" => forme{Rang := 120, Avant := -2.8, Gauche := -240.1, Haut := 0.0, Taille := 0.938, Quart := 0, Debut := -1, Nombre := 0}
    "mur_electrifie" => forme{Rang := 121, Avant := 0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "mur_aimante" => forme{Rang := 122, Avant := 0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "barricade_blindee" => forme{Rang := 123, Avant := 1.4, Gauche := 31.9, Haut := 9.2, Taille := 0.925, Quart := 0, Debut := 756, Nombre := 10}
    "mur_laser" => forme{Rang := 124, Avant := 0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "barricade_irradiee" => forme{Rang := 125, Avant := -0.0, Gauche := 4.5, Haut := 10.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "fosse" => forme{Rang := 126, Avant := -0.0, Gauche := 230.4, Haut := 27.9, Taille := 0.9, Quart := 0, Debut := 766, Nombre := 10}
    "mine" => forme{Rang := 127, Avant := 0.1, Gauche := 66.4, Haut := 8.1, Taille := 0.26, Quart := 0, Debut := 776, Nombre := 10}
    "mine_electrique" => forme{Rang := 128, Avant := -0.0, Gauche := 0.0, Haut := 0.0, Taille := 0.45, Quart := 0, Debut := -1, Nombre := 0}
    "mine_a_acide" => forme{Rang := 129, Avant := -0.0, Gauche := 0.0, Haut := 0.0, Taille := 0.6, Quart := 0, Debut := -1, Nombre := 0}
    "plaque_electrique" => forme{Rang := 130, Avant := -0.0, Gauche := 0.0, Haut := 4.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "mine_a_fragmentation" => forme{Rang := 131, Avant := -0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.354, Quart := 0, Debut := -1, Nombre := 0}
    "catapulte" => forme{Rang := 132, Avant := -0.0, Gauche := 85.6, Haut := 1.7, Taille := 0.848, Quart := 2, Debut := -1, Nombre := 0}
    "arbalete_fixe" => forme{Rang := 133, Avant := -2.0, Gauche := -2.0, Haut := 1.0, Taille := 1.0, Quart := 2, Debut := -1, Nombre := 0}
    "canon_de_rempart" => forme{Rang := 134, Avant := -0.0, Gauche := 2.5, Haut := 0.0, Taille := 1.0, Quart := 2, Debut := -1, Nombre := 0}
    "tourelle_automatique_niv_1" => forme{Rang := 135, Avant := -0.0, Gauche := 85.9, Haut := 26.7, Taille := 0.62, Quart := 2, Debut := -1, Nombre := 0}
    "tourelle_automatique_niv_2" => forme{Rang := 136, Avant := -0.0, Gauche := 93.8, Haut := 34.0, Taille := 0.68, Quart := 2, Debut := -1, Nombre := 0}
    "tourelle_automatique_niv_3" => forme{Rang := 137, Avant := -0.0, Gauche := 103.5, Haut := 0.0, Taille := 0.5, Quart := 2, Debut := -1, Nombre := 0}
    "tourelle_a_pompe" => forme{Rang := 138, Avant := -0.0, Gauche := 0.0, Haut := 0.0, Taille := 0.7, Quart := 2, Debut := -1, Nombre := 0}
    "tourelle_a_acide" => forme{Rang := 139, Avant := -0.0, Gauche := -3.0, Haut := 0.0, Taille := 1.0, Quart := 2, Debut := -1, Nombre := 0}
    "tourelle_lance_flammes" => forme{Rang := 140, Avant := -0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 2, Debut := -1, Nombre := 0}
    "tourelle_lance_missiles" => forme{Rang := 141, Avant := 0.5, Gauche := 0.5, Haut := 0.0, Taille := 1.0, Quart := 2, Debut := -1, Nombre := 0}
    "tourelle_givrante" => forme{Rang := 142, Avant := -0.0, Gauche := -1.0, Haut := 3.9, Taille := 0.98, Quart := 2, Debut := -1, Nombre := 0}
    "tourelle_mitrailleuse" => forme{Rang := 143, Avant := -0.0, Gauche := 19.5, Haut := 0.0, Taille := 1.0, Quart := 2, Debut := -1, Nombre := 0}
    "tourelle_lourde" => forme{Rang := 144, Avant := -0.0, Gauche := 60.0, Haut := 0.0, Taille := 1.0, Quart := 2, Debut := -1, Nombre := 0}
    "nid_de_drones" => forme{Rang := 145, Avant := -0.0, Gauche := 0.0, Haut := -1.0, Taille := 1.0, Quart := 2, Debut := -1, Nombre := 0}
    "tourelle_tesla" => forme{Rang := 146, Avant := -0.0, Gauche := 33.5, Haut := 0.0, Taille := 1.0, Quart := 2, Debut := -1, Nombre := 0}
    "tourelle_laser" => forme{Rang := 147, Avant := -0.0, Gauche := 30.0, Haut := 6.0, Taille := 1.0, Quart := 2, Debut := -1, Nombre := 0}
    "tourelle_a_plasma" => forme{Rang := 148, Avant := -0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 2, Debut := -1, Nombre := 0}
    "projecteur" => forme{Rang := 149, Avant := -163.4, Gauche := 0.0, Haut := 0.0, Taille := 0.7, Quart := 0, Debut := -1, Nombre := 0}
    "sirene_leurre" => forme{Rang := 150, Avant := -0.0, Gauche := 7.5, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "ventilateur" => forme{Rang := 151, Avant := -0.0, Gauche := 2.5, Haut := 1.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "robot_de_reparation" => forme{Rang := 152, Avant := -1.6, Gauche := 10.4, Haut := 0.0, Taille := 1.6, Quart := 0, Debut := -1, Nombre := 0}
    "drone_de_surveillance" => forme{Rang := 153, Avant := -0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "champ_de_force" => forme{Rang := 154, Avant := -0.0, Gauche := 8.5, Haut := 2.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "canon_a_joueurs" => forme{Rang := 155, Avant := -0.0, Gauche := 0.7, Haut := 207.4, Taille := 0.36, Quart := 0, Debut := -1, Nombre := 0}
    "teleporteur" => forme{Rang := 156, Avant := 7.0, Gauche := 6.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "baliste_geante" => forme{Rang := 157, Avant := 16.0, Gauche := -11.5, Haut := 0.0, Taille := 1.0, Quart := 2, Debut := -1, Nombre := 0}
    "aimant_geant" => forme{Rang := 158, Avant := -2.5, Gauche := 34.5, Haut := 2.0, Taille := 1.0, Quart := 2, Debut := -1, Nombre := 0}
    "foreuse_chauffante" => forme{Rang := 159, Avant := -0.0, Gauche := 3.5, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "canon_a_impulsion" => forme{Rang := 160, Avant := -0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 2, Debut := -1, Nombre := 0}
    "purificateur_d_air" => forme{Rang := 161, Avant := 7.5, Gauche := 17.0, Haut := 1.0, Taille := 1.0, Quart := 0, Debut := -1, Nombre := 0}
    "x_coffre" => forme{Rang := 162, Avant := 0.0, Gauche := 15.0, Haut := 0.0, Taille := 1.0, Quart := 2, Debut := -1, Nombre := 0}
    "x_etal" => forme{Rang := 163, Avant := -6.0, Gauche := 18.5, Haut := 0.0, Taille := 1.0, Quart := 2, Debut := -1, Nombre := 0}
    "x_panneau" => forme{Rang := 164, Avant := 4.1, Gauche := 0.0, Haut := 0.0, Taille := 0.75, Quart := 2, Debut := -1, Nombre := 0}
    "x_nid" => forme{Rang := 165, Avant := -1.0, Gauche := -3.4, Haut := 276.7, Taille := 0.24, Quart := 2, Debut := -1, Nombre := 0}
    "x_plan" => forme{Rang := 166, Avant := -0.0, Gauche := 8.1, Haut := 36.9, Taille := 0.9, Quart := 2, Debut := -1, Nombre := 0}
    "mine_gelante" => forme{Rang := 167, Avant := 1.8, Gauche := 0.0, Haut := 0.0, Taille := 0.5, Quart := 0, Debut := -1, Nombre := 0}
    "mine_a_plasma" => forme{Rang := 168, Avant := -0.0, Gauche := 0.0, Haut := -0.5, Taille := 0.45, Quart := 0, Debut := -1, Nombre := 0}
    "x_usb" => forme{Rang := 169, Avant := -35.2, Gauche := 39.2, Haut := 0.0, Taille := 1.6, Quart := 2, Debut := -1, Nombre := 0}
    "p_caillou" => forme{Rang := 170, Avant := -0.4, Gauche := -0.4, Haut := 7.1, Taille := 0.09, Quart := 0, Debut := -1, Nombre := 0}
    "p_bouteille" => forme{Rang := 171, Avant := -0.0, Gauche := 0.0, Haut := 0.0, Taille := 0.7, Quart := 0, Debut := -1, Nombre := 0}
    "p_boule" => forme{Rang := 172, Avant := 0.6, Gauche := -0.8, Haut := 31.8, Taille := 0.3, Quart := 0, Debut := -1, Nombre := 0}
    "mur_peint_blanc" => forme{Rang := 173, Avant := 0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := 786, Nombre := 12}
    "mur_peint_jaune" => forme{Rang := 174, Avant := 0.0, Gauche := 0.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := 798, Nombre := 12}
    "x_munitions" => forme{Rang := 175, Avant := -0.0, Gauche := 0.5, Haut := 1.0, Taille := 1.0, Quart := 2, Debut := -1, Nombre := 0}
    "x_glaciere" => forme{Rang := 176, Avant := -0.0, Gauche := -0.8, Haut := 0.0, Taille := 1.5, Quart := 2, Debut := -1, Nombre := 0}
    "x_outils" => forme{Rang := 177, Avant := -0.0, Gauche := 4.2, Haut := 1.4, Taille := 1.4, Quart := 2, Debut := -1, Nombre := 0}
    "x_valise" => forme{Rang := 178, Avant := -0.0, Gauche := 1.4, Haut := 0.0, Taille := 1.35, Quart := 2, Debut := -1, Nombre := 0}
    "x_caisse" => forme{Rang := 179, Avant := -1.0, Gauche := 0.0, Haut := -25.0, Taille := 1.0, Quart := 2, Debut := -1, Nombre := 0}
    "toit_en_bois" => forme{Rang := 180, Avant := 0.0, Gauche := 256.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := 810, Nombre := 40}
    "toit_pierre" => forme{Rang := 181, Avant := 0.0, Gauche := 256.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := 850, Nombre := 24}
    "toit_metal" => forme{Rang := 182, Avant := 0.0, Gauche := 256.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := 874, Nombre := 24}
    "toit_acier" => forme{Rang := 183, Avant := 0.0, Gauche := 256.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := 898, Nombre := 24}
    "toit_blinde" => forme{Rang := 184, Avant := 0.0, Gauche := 256.0, Haut := 0.0, Taille := 1.0, Quart := 0, Debut := 922, Nombre := 24}

# Largeur, profondeur et hauteur en mètres.
TailleDe:[string]tuple(float, float, float) = map:
    "mur_bois" => (5.12, 0.4, 3.84)
    "fenetre_bois" => (5.12, 0.4, 3.84)
    "encadrement_bois" => (5.12, 0.4, 3.84)
    "porte_en_bois" => (5.12, 0.4, 3.84)
    "sol_bois" => (5.12, 5.12, 0.12)
    "escalier_bois" => (5.12, 5.12, 3.84)
    "mur_pierre" => (5.12, 0.4, 3.84)
    "fenetre_pierre" => (5.12, 0.4, 3.84)
    "encadrement_pierre" => (5.12, 0.4, 3.84)
    "porte_en_pierre" => (5.12, 0.4, 3.84)
    "sol_pierre" => (5.12, 5.12, 0.12)
    "escalier_pierre" => (5.12, 5.12, 3.84)
    "mur_metal" => (5.12, 0.4, 3.84)
    "fenetre_metal" => (5.12, 0.4, 3.84)
    "encadrement_metal" => (5.12, 0.4, 3.84)
    "porte_en_metal" => (5.12, 0.4, 3.84)
    "sol_metal" => (5.12, 5.12, 0.12)
    "escalier_metal" => (5.12, 5.12, 3.84)
    "mur_acier" => (5.12, 0.4, 3.84)
    "fenetre_acier" => (5.12, 0.4, 3.84)
    "encadrement_acier" => (5.12, 0.4, 3.84)
    "sas_blinde" => (5.12, 0.4, 3.84)
    "sol_acier" => (5.12, 5.12, 0.12)
    "escalier_acier" => (5.12, 5.12, 3.84)
    "mur_blinde" => (5.12, 0.4, 3.84)
    "fenetre_blinde" => (5.12, 0.4, 3.84)
    "encadrement_blinde" => (5.12, 0.4, 3.84)
    "portail_militaire" => (5.12, 0.4, 3.84)
    "sol_blinde" => (5.12, 5.12, 0.12)
    "escalier_blinde" => (5.12, 5.12, 3.84)
    "herse" => (5.12, 0.4, 3.84)
    "porte_a_energie" => (5.12, 0.4, 3.84)
    "mur_peint_bleu" => (5.12, 0.4, 3.84)
    "mur_peint_rouge" => (5.12, 0.4, 3.84)
    "etabli" => (2.56, 0.7, 2.24)
    "feu_de_camp" => (2.36, 2.32, 0.96)
    "coffre_en_bois" => (1.56, 0.99, 1.05)
    "lit" => (1.29, 3.24, 0.9)
    "potager" => (2.64, 1.29, 1.46)
    "torche_murale" => (0.35, 0.4, 1.2)
    "camp_de_bucherons" => (4.4, 1.0, 1.05)
    "carriere_de_pierre" => (3.86, 2.71, 2.36)
    "collecteur_d_eau" => (2.23, 1.47, 1.93)
    "pics_en_bois" => (4.8, 0.32, 1.75)
    "sacs_de_sable" => (2.78, 0.87, 1.0)
    "barricade_en_bois" => (1.58, 0.4, 1.69)
    "cloche_d_alarme" => (0.57, 0.53, 3.21)
    "douve_de_pieux" => (4.8, 0.58, 1.21)
    "forge" => (4.13, 4.35, 3.48)
    "canape" => (2.58, 0.86, 1.22)
    "etabli_renforce" => (2.56, 0.7, 0.88)
    "table_de_soins" => (2.43, 1.3, 1.08)
    "barbeles" => (4.8, 1.51, 1.39)
    "broyeur" => (0.98, 0.96, 1.44)
    "tour_de_guet" => (2.64, 2.64, 4.9)
    "coffre_en_metal" => (1.3, 1.19, 0.87)
    "piege_a_ours" => (1.61, 0.89, 0.66)
    "chausse_trappes" => (1.09, 1.37, 1.45)
    "filet_tombant" => (4.58, 0.46, 1.72)
    "socle_a_trophee" => (3.38, 3.38, 0.79)
    "marmite" => (1.69, 1.32, 2.48)
    "atelier_d_armes" => (2.28, 1.32, 1.84)
    "garage" => (4.42, 4.8, 3.69)
    "laboratoire" => (3.84, 1.02, 1.01)
    "chaine_d_assemblage" => (1.5, 0.78, 1.48)
    "forge_a_acier" => (4.8, 4.75, 3.55)
    "chaine_d_armement" => (0.67, 1.12, 2.13)
    "chaine_d_assemblage_ii" => (1.05, 2.26, 2.63)
    "four_electrique" => (1.92, 1.11, 1.92)
    "table_de_soins_electrique" => (2.4, 1.08, 1.11)
    "cuisiniere_electrique" => (0.98, 1.02, 1.3)
    "raffinerie" => (2.48, 1.88, 4.39)
    "chaine_d_armement_ii" => (3.14, 2.16, 1.57)
    "raffinerie_avancee" => (4.46, 2.0, 2.13)
    "four_geant" => (1.02, 1.25, 2.59)
    "etabli_de_pointe" => (2.56, 1.13, 0.9)
    "generateur_a_manivelle" => (1.03, 1.73, 1.25)
    "generateur_a_essence" => (0.72, 0.99, 1.27)
    "generateur_a_charbon" => (0.97, 0.77, 1.55)
    "batterie_de_stockage" => (1.32, 2.5, 1.58)
    "panneau_solaire" => (4.8, 1.84, 2.02)
    "eolienne" => (4.75, 2.08, 5.79)
    "grand_generateur" => (3.79, 1.8, 2.16)
    "generateur_a_noyau" => (2.81, 1.3, 1.71)
    "mine_de_ferraille" => (1.79, 2.21, 1.59)
    "pompe_a_eau" => (0.86, 0.44, 1.15)
    "serre" => (4.8, 0.78, 3.47)
    "tapis_roulant" => (1.58, 4.8, 2.8)
    "mine_de_charbon" => (1.78, 2.22, 1.95)
    "pompe_a_petrole" => (1.69, 2.94, 1.62)
    "foreuse" => (1.37, 4.8, 3.6)
    "mine_de_soufre" => (2.72, 2.74, 2.02)
    "derrick" => (2.99, 2.24, 3.97)
    "extracteur_profond" => (1.38, 1.5, 3.99)
    "duplicateur" => (0.66, 0.95, 1.69)
    "ferme_automatique" => (1.98, 2.23, 6.2)
    "armurerie" => (1.56, 1.17, 0.52)
    "refrigerateur" => (1.06, 1.2, 1.96)
    "citerne" => (1.44, 3.91, 1.99)
    "coffre_en_acier" => (2.92, 2.85, 1.11)
    "coffre_blinde" => (0.96, 1.08, 1.3)
    "coffre_quantique" => (1.26, 1.28, 1.27)
    "table_de_cartes" => (2.12, 2.44, 1.05)
    "infirmerie" => (2.52, 1.12, 1.11)
    "bon_lit" => (2.28, 2.78, 1.86)
    "radio" => (0.97, 1.4, 0.95)
    "lits_superposes" => (1.12, 2.44, 1.74)
    "salle_d_entrainement" => (2.08, 1.48, 1.38)
    "chauffage_electrique" => (0.86, 0.86, 2.05)
    "centre_de_commande" => (2.17, 1.92, 1.0)
    "infirmerie_de_pointe" => (0.96, 0.96, 2.3)
    "lampe" => (1.73, 4.8, 2.85)
    "enseigne_lumineuse" => (2.26, 0.67, 2.3)
    "ecran_geant" => (3.74, 0.28, 2.14)
    "piscine" => (2.22, 2.21, 0.62)
    "monument" => (1.96, 1.9, 3.17)
    "barricade_en_pierre" => (4.8, 2.5, 0.87)
    "chaudron_d_huile" => (1.14, 0.88, 1.34)
    "barricade_en_metal" => (2.75, 0.66, 1.45)
    "barbeles_electriques" => (4.8, 0.83, 4.05)
    "lames_tournantes" => (1.76, 4.8, 1.58)
    "mur_electrifie" => (5.12, 0.4, 3.84)
    "mur_aimante" => (5.12, 0.4, 3.84)
    "barricade_blindee" => (4.8, 1.47, 3.65)
    "mur_laser" => (5.12, 0.4, 3.84)
    "barricade_irradiee" => (2.44, 0.43, 1.27)
    "fosse" => (4.61, 4.61, 0.43)
    "mine" => (1.33, 1.33, 0.12)
    "mine_electrique" => (1.27, 1.17, 0.75)
    "mine_a_acide" => (0.18, 0.18, 0.77)
    "plaque_electrique" => (1.1, 0.6, 0.09)
    "mine_a_fragmentation" => (0.35, 0.35, 1.3)
    "catapulte" => (1.46, 4.8, 3.04)
    "arbalete_fixe" => (2.28, 1.32, 1.85)
    "canon_de_rempart" => (2.1, 3.61, 1.45)
    "tourelle_automatique_niv_1" => (1.56, 3.34, 1.05)
    "tourelle_automatique_niv_2" => (2.05, 3.75, 1.21)
    "tourelle_automatique_niv_3" => (2.23, 4.74, 2.27)
    "tourelle_a_pompe" => (3.04, 3.04, 0.21)
    "tourelle_a_acide" => (1.7, 1.14, 1.24)
    "tourelle_lance_flammes" => (1.8, 4.14, 2.96)
    "tourelle_lance_missiles" => (1.29, 1.29, 4.94)
    "tourelle_givrante" => (2.47, 4.8, 3.36)
    "tourelle_mitrailleuse" => (1.4, 1.41, 1.87)
    "tourelle_lourde" => (3.18, 2.96, 3.44)
    "nid_de_drones" => (1.62, 3.3, 1.68)
    "tourelle_tesla" => (1.2, 0.67, 1.7)
    "tourelle_laser" => (1.4, 1.2, 1.93)
    "tourelle_a_plasma" => (2.5, 2.5, 5.42)
    "projecteur" => (3.59, 0.42, 0.63)
    "sirene_leurre" => (0.38, 0.65, 3.3)
    "ventilateur" => (0.58, 0.59, 1.68)
    "robot_de_reparation" => (0.61, 0.5, 1.12)
    "drone_de_surveillance" => (1.54, 1.1, 0.67)
    "champ_de_force" => (1.6, 1.45, 2.97)
    "canon_a_joueurs" => (3.83, 1.04, 2.44)
    "teleporteur" => (1.86, 0.7, 1.6)
    "baliste_geante" => (1.62, 0.93, 1.56)
    "aimant_geant" => (2.43, 3.39, 4.93)
    "foreuse_chauffante" => (0.84, 1.79, 3.84)
    "canon_a_impulsion" => (1.3, 1.3, 2.56)
    "purificateur_d_air" => (3.87, 2.14, 3.6)
    "x_coffre" => (1.5, 0.9, 1.2)
    "x_etal" => (2.48, 1.29, 1.07)
    "x_panneau" => (3.31, 1.41, 4.28)
    "x_nid" => (5.35, 5.28, 4.02)
    "x_plan" => (0.88, 0.16, 0.74)
    "mine_gelante" => (0.69, 1.9, 1.13)
    "mine_a_plasma" => (1.27, 1.17, 0.74)
    "x_usb" => (0.99, 0.82, 0.43)
    "p_caillou" => (0.41, 0.26, 0.23)
    "p_bouteille" => (0.24, 0.18, 0.39)
    "p_boule" => (0.25, 0.3, 0.28)
    "mur_peint_blanc" => (5.12, 0.4, 3.84)
    "mur_peint_jaune" => (5.12, 0.4, 3.84)
    "x_munitions" => (1.72, 0.75, 0.68)
    "x_glaciere" => (1.11, 0.65, 0.6)
    "x_outils" => (1.26, 0.67, 0.69)
    "x_valise" => (1.27, 0.97, 0.47)
    "x_caisse" => (1.2, 1.16, 1.23)
    "toit_en_bois" => (5.12, 5.12, 2.0)
    "toit_pierre" => (5.12, 5.12, 2.0)
    "toit_metal" => (5.12, 5.12, 2.0)
    "toit_acier" => (5.12, 5.12, 2.0)
    "toit_blinde" => (5.12, 5.12, 2.0)
