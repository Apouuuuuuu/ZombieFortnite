# Généré par tools/verse_data.py à partir de tools/data.py. Ne pas modifier à la main.

techno := struct<computes>:
    Niveau:int
    Points:int
    Id:string
    Nom:string
    # Vide : se fabrique à la main.
    Station:string
    Quantite:int
    # Faux : prévu, mais pas encore dans le jeu.
    Pret:logic
    Cout:[]ingredient
    # Payée en points spéciaux : ceux des repaires et des boss.
    Special:logic = false

NiveauMax:int = 80
PointsDepart:int = 6
# Points de technologie gagnés en tout à chaque niveau (rang 0 : niveau 1). Chaque âge donne plus que le précédent.
PointsCumules:[]int = array{6, 12, 18, 24, 30, 36, 42, 48, 54, 62, 70, 78, 86, 94, 102, 110, 118, 126, 134, 142, 150, 158, 168, 178, 188, 198, 208, 219, 230, 241, 252, 263, 274, 285, 296, 307, 318, 329, 340, 351, 362, 373, 384, 395, 406, 417, 432, 447, 462, 477, 492, 507, 522, 537, 552, 567, 582, 597, 612, 631, 650, 669, 688, 707, 726, 745, 764, 783, 802, 827, 852, 877, 902, 927, 952, 977, 1002, 1027, 1052, 1077}
PointsGagnes(Niveau:int)<transacts>:int = if (P := PointsCumules[Niveau - 1]) then P else 0

# Le niveau où commence chaque âge.
Ages:[int]string = map{1 => "Âge de pierre", 10 => "Âge du fer", 23 => "Âge de la poudre", 28 => "Âge de l'électricité", 35 => "Âge de l'acier", 47 => "Âge du pétrole", 60 => "Âge militaire", 70 => "Âge du futur"}

ToutesTechnos:[]techno = array:
    techno{Niveau := 1, Points := 1, Id := "etabli", Nom := "Établi", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 5}}}
    techno{Niveau := 1, Points := 1, Id := "porte_en_bois", Nom := "Porte en bois", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 10}}}
    techno{Niveau := 1, Points := 1, Id := "batte", Nom := "Marteau en bois", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 5}}}
    techno{Niveau := 1, Points := 1, Id := "gland", Nom := "Gland", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 5}, ingredient{Id := "pierre", Nombre := 5}}}
    techno{Niveau := 1, Points := 1, Id := "construction_en_bois", Nom := "Construction en bois", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 3}}}
    techno{Niveau := 2, Points := 1, Id := "feu_de_camp", Nom := "Feu de camp", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 10}}}
    techno{Niveau := 2, Points := 1, Id := "toit_en_bois", Nom := "Toit en bois", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 5}}}
    techno{Niveau := 2, Points := 1, Id := "couteau_en_silex", Nom := "Épée en silex", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 2}, ingredient{Id := "pierre", Nombre := 4}, ingredient{Id := "fibre", Nombre := 2}}}
    techno{Niveau := 2, Points := 1, Id := "fronde", Nom := "Briques à lancer", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "pierre", Nombre := 8}, ingredient{Id := "fibre", Nombre := 2}}}
    techno{Niveau := 2, Points := 1, Id := "torche", Nom := "Torche", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 2}, ingredient{Id := "pierre", Nombre := 2}}}
    techno{Niveau := 3, Points := 1, Id := "coffre_en_bois", Nom := "Coffre en bois", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 15}, ingredient{Id := "pierre", Nombre := 5}}}
    techno{Niveau := 3, Points := 2, Id := "lance_en_pierre", Nom := "Épée en pierre", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 18}, ingredient{Id := "pierre", Nombre := 6}}}
    techno{Niveau := 3, Points := 1, Id := "arc", Nom := "Arc de fortune", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 30}, ingredient{Id := "fibre", Nombre := 15}, ingredient{Id := "pierre", Nombre := 5}}}
    techno{Niveau := 3, Points := 1, Id := "legumes_grilles", Nom := "Maïs grillé", Station := "feu_de_camp", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "legume", Nombre := 2}}}
    techno{Niveau := 3, Points := 1, Id := "viande_grillee", Nom := "Viande grillée", Station := "feu_de_camp", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "viande", Nombre := 1}}}
    techno{Niveau := 4, Points := 1, Id := "lit", Nom := "Lit", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 20}, ingredient{Id := "fibre", Nombre := 5}, ingredient{Id := "tissu", Nombre := 2}}}
    techno{Niveau := 4, Points := 1, Id := "gourde", Nom := "Gourde", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "cuir", Nombre := 3}, ingredient{Id := "fibre", Nombre := 1}}}
    techno{Niveau := 4, Points := 1, Id := "bandage", Nom := "Bandage", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "tissu", Nombre := 2}, ingredient{Id := "fibre", Nombre := 2}}}
    techno{Niveau := 4, Points := 1, Id := "corde", Nom := "Corde", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "fibre", Nombre := 5}}}
    techno{Niveau := 4, Points := 2, Id := "recuperation", Nom := "Tenue récupération", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "tissu", Nombre := 5}, ingredient{Id := "fibre", Nombre := 16}, ingredient{Id := "cuir", Nombre := 1}}}
    techno{Niveau := 5, Points := 2, Id := "potager", Nom := "Potager", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 10}, ingredient{Id := "pierre", Nombre := 10}, ingredient{Id := "graine", Nombre := 3}}}
    techno{Niveau := 5, Points := 1, Id := "massue_en_os", Nom := "Marteau en os", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 10}, ingredient{Id := "os", Nombre := 6}}}
    techno{Niveau := 5, Points := 1, Id := "noix_de_coco", Nom := "Noix de coco", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 10}, ingredient{Id := "pierre", Nombre := 5}}}
    techno{Niveau := 5, Points := 1, Id := "hachette_de_lancer", Nom := "Morceau de charbon", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "pierre", Nombre := 6}, ingredient{Id := "bois", Nombre := 3}}}
    techno{Niveau := 5, Points := 2, Id := "bouclier_de_cuir", Nom := "Bouclier de cuir", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "cuir", Nombre := 10}, ingredient{Id := "fibre", Nombre := 10}, ingredient{Id := "os", Nombre := 5}}}
    techno{Niveau := 5, Points := 1, Id := "boomerang", Nom := "Boomerang", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 10}, ingredient{Id := "os", Nombre := 4}}, Special := true}
    techno{Niveau := 6, Points := 1, Id := "torche_murale", Nom := "Torche murale", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 5}, ingredient{Id := "pierre", Nombre := 2}}}
    techno{Niveau := 6, Points := 2, Id := "sarbacane", Nom := "Dards empoisonnés", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 6}, ingredient{Id := "os", Nombre := 4}, ingredient{Id := "fibre", Nombre := 3}}}
    techno{Niveau := 6, Points := 1, Id := "javelot", Nom := "Feux d'artifice", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 6}, ingredient{Id := "fibre", Nombre := 3}, ingredient{Id := "os", Nombre := 2}}}
    techno{Niveau := 6, Points := 1, Id := "corde_d_escalade", Nom := "Grappin", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "corde", Nombre := 4}, ingredient{Id := "bois", Nombre := 4}}}
    techno{Niveau := 6, Points := 1, Id := "soupe", Nom := "Soupe au chou", Station := "feu_de_camp", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "legume", Nombre := 3}, ingredient{Id := "eau", Nombre := 1}}}
    techno{Niveau := 7, Points := 2, Id := "camp_de_bucherons", Nom := "Camp de bûcherons", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 50}, ingredient{Id := "pierre", Nombre := 20}, ingredient{Id := "corde", Nombre := 5}}}
    techno{Niveau := 7, Points := 2, Id := "carriere_de_pierre", Nom := "Carrière de pierre", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "pierre", Nombre := 50}, ingredient{Id := "bois", Nombre := 20}, ingredient{Id := "corde", Nombre := 5}}}
    techno{Niveau := 7, Points := 1, Id := "pics_en_bois", Nom := "Pics en bois", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 10}, ingredient{Id := "pierre", Nombre := 5}}}
    techno{Niveau := 7, Points := 1, Id := "bolas", Nom := "Grenade flash", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "pierre", Nombre := 4}, ingredient{Id := "fibre", Nombre := 2}, ingredient{Id := "corde", Nombre := 1}}}
    techno{Niveau := 7, Points := 2, Id := "parachute", Nom := "Parachute", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 10}, ingredient{Id := "tissu", Nombre := 4}}}
    techno{Niveau := 8, Points := 2, Id := "collecteur_d_eau", Nom := "Collecteur d'eau", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 20}, ingredient{Id := "cuir", Nombre := 4}, ingredient{Id := "corde", Nombre := 3}}}
    techno{Niveau := 8, Points := 1, Id := "sacs_de_sable", Nom := "Sacs de sable", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "pierre", Nombre := 10}, ingredient{Id := "tissu", Nombre := 4}}}
    techno{Niveau := 8, Points := 2, Id := "lance_en_os", Nom := "Épée en os", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 15}, ingredient{Id := "os", Nombre := 8}, ingredient{Id := "corde", Nombre := 2}}}
    techno{Niveau := 8, Points := 2, Id := "planche_de_surf", Nom := "Planche de surf", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 40}, ingredient{Id := "corde", Nombre := 6}}}
    techno{Niveau := 8, Points := 1, Id := "fleche_enflammee", Nom := "Flèche enflammée", Station := "etabli", Quantite := 10, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 2}, ingredient{Id := "pierre", Nombre := 2}, ingredient{Id := "charbon", Nombre := 1}}}
    techno{Niveau := 9, Points := 1, Id := "cloche_d_alarme", Nom := "Cloche d'alarme", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 10}, ingredient{Id := "pierre", Nombre := 5}, ingredient{Id := "corde", Nombre := 2}}}
    techno{Niveau := 9, Points := 1, Id := "barricade_en_bois", Nom := "Barricade en bois", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 10}}}
    techno{Niveau := 9, Points := 2, Id := "douve_de_pieux", Nom := "Douve de pieux", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 40}, ingredient{Id := "pierre", Nombre := 10}}}
    techno{Niveau := 9, Points := 1, Id := "fleche_acide", Nom := "Flèche acide", Station := "etabli", Quantite := 10, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 2}, ingredient{Id := "pierre", Nombre := 2}, ingredient{Id := "acide", Nombre := 1}}}
    techno{Niveau := 9, Points := 2, Id := "chasseur", Nom := "Tenue chasseur", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "cuir", Nombre := 21}, ingredient{Id := "os", Nombre := 11}, ingredient{Id := "corde", Nombre := 2}, ingredient{Id := "fibre", Nombre := 2}}}
    techno{Niveau := 10, Points := 3, Id := "forge", Nom := "Forge", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "pierre", Nombre := 40}, ingredient{Id := "bois", Nombre := 20}, ingredient{Id := "charbon", Nombre := 5}}}
    techno{Niveau := 10, Points := 1, Id := "canape", Nom := "Canapé", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 20}, ingredient{Id := "cuir", Nombre := 6}}}
    techno{Niveau := 10, Points := 1, Id := "petit_sac", Nom := "Petit sac", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 5}, ingredient{Id := "fibre", Nombre := 10}, ingredient{Id := "cuir", Nombre := 3}}}
    techno{Niveau := 10, Points := 1, Id := "charrette", Nom := "Charrette", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 40}, ingredient{Id := "corde", Nombre := 5}, ingredient{Id := "os", Nombre := 5}}}
    techno{Niveau := 10, Points := 1, Id := "lingot_de_fer", Nom := "Lingot de fer", Station := "forge", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "ferraille", Nombre := 2}}}
    techno{Niveau := 10, Points := 1, Id := "cor_de_guerre", Nom := "Caisson de basses", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "ferraille", Nombre := 8}, ingredient{Id := "cuir", Nombre := 4}, ingredient{Id := "corde", Nombre := 2}}, Special := true}
    techno{Niveau := 11, Points := 3, Id := "etabli_renforce", Nom := "Établi renforcé", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 20}, ingredient{Id := "clou", Nombre := 10}, ingredient{Id := "lingot_de_fer", Nombre := 8}}}
    techno{Niveau := 11, Points := 1, Id := "batte_cloutee", Nom := "Marteau clouté", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 30}, ingredient{Id := "clou", Nombre := 5}}}
    techno{Niveau := 11, Points := 2, Id := "bombe_buisson", Nom := "Bombe buisson", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "fibre", Nombre := 10}, ingredient{Id := "charbon", Nombre := 3}}}
    techno{Niveau := 11, Points := 1, Id := "clou", Nom := "Clou", Station := "etabli", Quantite := 5, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 1}}}
    techno{Niveau := 11, Points := 1, Id := "planche", Nom := "Planche", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 10}, ingredient{Id := "fibre", Nombre := 5}, ingredient{Id := "clou", Nombre := 1}}}
    techno{Niveau := 12, Points := 2, Id := "table_de_soins", Nom := "Table de soins", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 30}, ingredient{Id := "clou", Nombre := 5}, ingredient{Id := "verre", Nombre := 3}}}
    techno{Niveau := 12, Points := 1, Id := "barbeles", Nom := "Barbelés", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 3}, ingredient{Id := "bois", Nombre := 2}}}
    techno{Niveau := 12, Points := 2, Id := "poings_cloutes", Nom := "Épée dentelée", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "cuir", Nombre := 5}, ingredient{Id := "clou", Nombre := 10}}}
    techno{Niveau := 12, Points := 2, Id := "bombe_boogie", Nom := "Bombe boogie", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "cuir", Nombre := 3}, ingredient{Id := "charbon", Nombre := 3}, ingredient{Id := "acide", Nombre := 2}}}
    techno{Niveau := 12, Points := 1, Id := "roue", Nom := "Roue", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "caoutchouc", Nombre := 3}, ingredient{Id := "lingot_de_fer", Nombre := 1}}}
    techno{Niveau := 13, Points := 2, Id := "broyeur", Nom := "Broyeur", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 50}, ingredient{Id := "pierre", Nombre := 20}, ingredient{Id := "lingot_de_fer", Nombre := 5}}}
    techno{Niveau := 13, Points := 2, Id := "tour_de_guet", Nom := "Tour de guet", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 60}, ingredient{Id := "clou", Nombre := 20}, ingredient{Id := "corde", Nombre := 3}}}
    techno{Niveau := 13, Points := 2, Id := "machette", Nom := "Épée en fer", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 20}, ingredient{Id := "lingot_de_fer", Nombre := 5}, ingredient{Id := "pierre", Nombre := 5}}}
    techno{Niveau := 13, Points := 1, Id := "antidote", Nom := "Antidote", Station := "table_de_soins", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "legume", Nombre := 2}, ingredient{Id := "acide", Nombre := 1}}}
    techno{Niveau := 13, Points := 2, Id := "caddie", Nom := "Caddie", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "roue", Nombre := 2}, ingredient{Id := "tuyau", Nombre := 5}, ingredient{Id := "corde", Nombre := 2}}}
    techno{Niveau := 14, Points := 2, Id := "coffre_en_metal", Nom := "Coffre en métal", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 10}, ingredient{Id := "lingot_de_fer", Nombre := 5}}}
    techno{Niveau := 14, Points := 1, Id := "piege_a_ours", Nom := "Piège à ours", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 5}, ingredient{Id := "ressort", Nombre := 1}}}
    techno{Niveau := 14, Points := 2, Id := "arbalete", Nom := "Arbalète", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 50}, ingredient{Id := "pierre", Nombre := 40}, ingredient{Id := "lingot_de_fer", Nombre := 10}, ingredient{Id := "clou", Nombre := 2}}}
    techno{Niveau := 14, Points := 2, Id := "arc_long", Nom := "Arc primitif", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 40}, ingredient{Id := "fibre", Nombre := 20}, ingredient{Id := "os", Nombre := 5}}}
    techno{Niveau := 14, Points := 2, Id := "motard", Nom := "Tenue motard", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "cuir", Nombre := 28}, ingredient{Id := "lingot_de_fer", Nombre := 7}, ingredient{Id := "fibre", Nombre := 20}, ingredient{Id := "caoutchouc", Nombre := 2}}}
    techno{Niveau := 15, Points := 1, Id := "chausse_trappes", Nom := "Chausse-trappes", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 5}}}
    techno{Niveau := 15, Points := 2, Id := "faux", Nom := "Faux", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 20}, ingredient{Id := "lingot_de_fer", Nombre := 8}}}
    techno{Niveau := 15, Points := 2, Id := "arc_triple", Nom := "Arc mécanique", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 40}, ingredient{Id := "fibre", Nombre := 20}, ingredient{Id := "lingot_de_fer", Nombre := 5}}}
    techno{Niveau := 15, Points := 1, Id := "boussole", Nom := "Boussole", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 2}, ingredient{Id := "verre", Nombre := 1}}}
    techno{Niveau := 15, Points := 1, Id := "engrenage", Nom := "Engrenage", Station := "forge", Quantite := 2, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 2}}}
    techno{Niveau := 15, Points := 2, Id := "bottes_a_ressort", Nom := "Bottes à ressort", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "cuir", Nombre := 10}, ingredient{Id := "ressort", Nombre := 6}, ingredient{Id := "lingot_de_fer", Nombre := 5}}, Special := true}
    techno{Niveau := 16, Points := 1, Id := "socle_a_trophee", Nom := "Socle à trophée", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 20}, ingredient{Id := "lingot_de_fer", Nombre := 5}}}
    techno{Niveau := 16, Points := 2, Id := "filet_tombant", Nom := "Filet tombant", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "corde", Nombre := 10}, ingredient{Id := "bois", Nombre := 10}, ingredient{Id := "clou", Nombre := 5}}}
    techno{Niveau := 16, Points := 2, Id := "lance_en_metal", Nom := "Épée longue", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 27}, ingredient{Id := "lingot_de_fer", Nombre := 10}}}
    techno{Niveau := 16, Points := 2, Id := "bouclier_de_fer", Nom := "Bouclier de fer", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 15}, ingredient{Id := "cuir", Nombre := 10}}}
    techno{Niveau := 16, Points := 1, Id := "ciment", Nom := "Ciment", Station := "etabli_renforce", Quantite := 10, Pret := true, Cout := array{ingredient{Id := "pierre", Nombre := 20}, ingredient{Id := "eau", Nombre := 2}, ingredient{Id := "charbon", Nombre := 1}}}
    techno{Niveau := 17, Points := 2, Id := "fleau_d_armes", Nom := "Marteau de guerre", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 10}, ingredient{Id := "lingot_de_fer", Nombre := 15}, ingredient{Id := "corde", Nombre := 2}}}
    techno{Niveau := 17, Points := 1, Id := "couteaux_de_lancer", Nom := "Canette rouillée", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "ferraille", Nombre := 3}, ingredient{Id := "conserve", Nombre := 1}}}
    techno{Niveau := 17, Points := 1, Id := "petite_potion_de_bouclier", Nom := "Petite potion de bouclier", Station := "table_de_soins", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "legume", Nombre := 3}, ingredient{Id := "eau", Nombre := 2}}}
    techno{Niveau := 17, Points := 3, Id := "construction_en_pierre", Nom := "Construction en pierre", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "pierre", Nombre := 3}, ingredient{Id := "ciment", Nombre := 1}}}
    techno{Niveau := 17, Points := 3, Id := "pompier", Nom := "Tenue pompier", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "cuir", Nombre := 35}, ingredient{Id := "verre", Nombre := 1}, ingredient{Id := "lingot_de_fer", Nombre := 10}, ingredient{Id := "charbon", Nombre := 4}, ingredient{Id := "tissu", Nombre := 5}, ingredient{Id := "caoutchouc", Nombre := 3}}}
    techno{Niveau := 18, Points := 2, Id := "marmite", Nom := "Marmite", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 15}, ingredient{Id := "bois", Nombre := 5}, ingredient{Id := "charbon", Nombre := 3}}}
    techno{Niveau := 18, Points := 3, Id := "atelier_d_armes", Nom := "Atelier d'armes", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 15}, ingredient{Id := "planche", Nombre := 15}, ingredient{Id := "clou", Nombre := 10}}}
    techno{Niveau := 18, Points := 2, Id := "hache_de_pompier", Nom := "Faux lourde", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 15}, ingredient{Id := "planche", Nombre := 2}}}
    techno{Niveau := 18, Points := 1, Id := "leurre_sonore", Nom := "Boombox", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 4}, ingredient{Id := "ressort", Nombre := 2}, ingredient{Id := "engrenage", Nombre := 1}}}
    techno{Niveau := 18, Points := 1, Id := "crochets", Nom := "Crochets", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 10}, ingredient{Id := "clou", Nombre := 5}}}
    techno{Niveau := 19, Points := 2, Id := "barricade_en_pierre", Nom := "Barricade en pierre", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "pierre", Nombre := 10}, ingredient{Id := "ciment", Nombre := 1}}}
    techno{Niveau := 19, Points := 3, Id := "catapulte", Nom := "Catapulte", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 80}, ingredient{Id := "lingot_de_fer", Nombre := 10}, ingredient{Id := "corde", Nombre := 10}}}
    techno{Niveau := 19, Points := 2, Id := "epee_courte", Nom := "Épée courte", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 12}, ingredient{Id := "cuir", Nombre := 2}}}
    techno{Niveau := 19, Points := 1, Id := "cocktail_incendiaire", Nom := "Bocal de lucioles", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "verre", Nombre := 1}, ingredient{Id := "huile", Nombre := 1}, ingredient{Id := "spore_lumineuse", Nombre := 1}}}
    techno{Niveau := 19, Points := 2, Id := "cape_de_camouflage", Nom := "Cape de camouflage", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "tissu", Nombre := 10}, ingredient{Id := "fibre", Nombre := 20}}}
    techno{Niveau := 20, Points := 2, Id := "fosse", Nom := "Fosse", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 20}, ingredient{Id := "corde", Nombre := 5}}}
    techno{Niveau := 20, Points := 2, Id := "arbalete_fixe", Nom := "Arbalète fixe", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 10}, ingredient{Id := "planche", Nombre := 3}, ingredient{Id := "pierre", Nombre := 15}, ingredient{Id := "clou", Nombre := 5}}}
    techno{Niveau := 20, Points := 1, Id := "ragout", Nom := "Poulet rôti", Station := "marmite", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "viande", Nombre := 3}, ingredient{Id := "legume", Nombre := 1}, ingredient{Id := "eau", Nombre := 1}}}
    techno{Niveau := 20, Points := 2, Id := "canon", Nom := "Canon", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "tuyau", Nombre := 2}, ingredient{Id := "lingot_de_fer", Nombre := 4}, ingredient{Id := "ressort", Nombre := 1}}}
    techno{Niveau := 20, Points := 2, Id := "poudre", Nom := "Poudre", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "charbon", Nombre := 2}, ingredient{Id := "soufre", Nombre := 1}}}
    techno{Niveau := 20, Points := 2, Id := "canon_a_joueurs", Nom := "Canon à joueurs", Station := "atelier_d_armes", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "canon", Nombre := 2}, ingredient{Id := "lingot_de_fer", Nombre := 40}, ingredient{Id := "poudre", Nombre := 10}}, Special := true}
    techno{Niveau := 21, Points := 1, Id := "table_de_cartes", Nom := "Table de cartes", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "planche", Nombre := 10}, ingredient{Id := "clou", Nombre := 5}, ingredient{Id := "tissu", Nombre := 3}}}
    techno{Niveau := 21, Points := 2, Id := "chaudron_d_huile", Nom := "Chaudron d'huile", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 15}, ingredient{Id := "huile", Nombre := 5}, ingredient{Id := "bois", Nombre := 10}}}
    techno{Niveau := 21, Points := 2, Id := "porte_en_pierre", Nom := "Porte en pierre", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "pierre", Nombre := 10}, ingredient{Id := "ciment", Nombre := 1}}}
    techno{Niveau := 21, Points := 3, Id := "arbalete_a_repetition", Nom := "Arbalète à répétition", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 40}, ingredient{Id := "lingot_de_fer", Nombre := 20}, ingredient{Id := "engrenage", Nombre := 4}}}
    techno{Niveau := 21, Points := 2, Id := "planeur", Nom := "Planeur", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "tissu", Nombre := 20}, ingredient{Id := "planche", Nombre := 5}, ingredient{Id := "tuyau", Nombre := 4}}}
    techno{Niveau := 22, Points := 3, Id := "garage", Nom := "Garage", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 30}, ingredient{Id := "lingot_de_fer", Nombre := 20}, ingredient{Id := "clou", Nombre := 10}}}
    techno{Niveau := 22, Points := 3, Id := "hallebarde", Nom := "Faux de guerre", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 25}, ingredient{Id := "lingot_de_fer", Nombre := 20}}}
    techno{Niveau := 22, Points := 1, Id := "jumelles", Nom := "Jumelles", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 10}, ingredient{Id := "verre", Nombre := 4}}}
    techno{Niveau := 22, Points := 2, Id := "trousse_de_soin", Nom := "Kit de soins", Station := "table_de_soins", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "tissu", Nombre := 5}, ingredient{Id := "legume", Nombre := 2}, ingredient{Id := "huile", Nombre := 2}}}
    techno{Niveau := 22, Points := 2, Id := "mecanisme_d_arme", Nom := "Mécanisme d'arme", Station := "atelier_d_armes", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 5}, ingredient{Id := "ressort", Nombre := 2}, ingredient{Id := "engrenage", Nombre := 2}}}
    techno{Niveau := 23, Points := 3, Id := "mousquet", Nom := "Fusil de chasse rouillé", Station := "atelier_d_armes", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "canon", Nombre := 1}, ingredient{Id := "lingot_de_fer", Nombre := 25}, ingredient{Id := "huile", Nombre := 5}, ingredient{Id := "planche", Nombre := 3}}}
    techno{Niveau := 23, Points := 1, Id := "pain", Nom := "Banane", Station := "marmite", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "graine", Nombre := 4}, ingredient{Id := "eau", Nombre := 1}}}
    techno{Niveau := 23, Points := 2, Id := "moteur_simple", Nom := "Moteur simple", Station := "garage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 10}, ingredient{Id := "engrenage", Nombre := 4}, ingredient{Id := "huile", Nombre := 2}}}
    techno{Niveau := 23, Points := 2, Id := "chassis_leger", Nom := "Châssis léger", Station := "garage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 10}, ingredient{Id := "tuyau", Nombre := 6}}}
    techno{Niveau := 23, Points := 3, Id := "cotte_de_mailles", Nom := "Tenue cotte de mailles", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 58}, ingredient{Id := "cuir", Nombre := 14}}}
    techno{Niveau := 24, Points := 3, Id := "tromblon", Nom := "Fusil à pompe rouillé", Station := "atelier_d_armes", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "canon", Nombre := 1}, ingredient{Id := "lingot_de_fer", Nombre := 30}, ingredient{Id := "huile", Nombre := 5}, ingredient{Id := "planche", Nombre := 3}}}
    techno{Niveau := 24, Points := 2, Id := "bombe_a_clous", Nom := "Dynamite", Station := "atelier_d_armes", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "poudre", Nombre := 3}, ingredient{Id := "corde", Nombre := 1}, ingredient{Id := "tuyau", Nombre := 1}}}
    techno{Niveau := 24, Points := 2, Id := "sac_moyen", Nom := "Sac moyen", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 20}, ingredient{Id := "fibre", Nombre := 50}, ingredient{Id := "cuir", Nombre := 20}}}
    techno{Niveau := 24, Points := 1, Id := "barre_energetique", Nom := "Piment", Station := "marmite", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "graine", Nombre := 4}, ingredient{Id := "eau", Nombre := 1}}}
    techno{Niveau := 24, Points := 3, Id := "moto", Nom := "Moto", Station := "garage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "roue", Nombre := 2}, ingredient{Id := "chassis_leger", Nombre := 1}, ingredient{Id := "moteur_simple", Nombre := 1}}}
    techno{Niveau := 25, Points := 3, Id := "mine_de_ferraille", Nom := "Mine de ferraille", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "pierre", Nombre := 50}, ingredient{Id := "lingot_de_fer", Nombre := 25}, ingredient{Id := "engrenage", Nombre := 4}}}
    techno{Niveau := 25, Points := 1, Id := "fumigene", Nom := "Grenade fumigène", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "charbon", Nombre := 2}, ingredient{Id := "soufre", Nombre := 1}, ingredient{Id := "tissu", Nombre := 1}}}
    techno{Niveau := 25, Points := 2, Id := "grenade", Nom := "Grenade", Station := "atelier_d_armes", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "pierre", Nombre := 10}, ingredient{Id := "poudre", Nombre := 1}}}
    techno{Niveau := 25, Points := 3, Id := "quad", Nom := "Quad", Station := "garage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "roue", Nombre := 4}, ingredient{Id := "chassis_leger", Nombre := 1}, ingredient{Id := "moteur_simple", Nombre := 1}, ingredient{Id := "lingot_de_fer", Nombre := 20}}}
    techno{Niveau := 25, Points := 3, Id := "etui_supplementaire", Nom := "Étui supplémentaire", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "cuir", Nombre := 20}, ingredient{Id := "tissu", Nombre := 10}, ingredient{Id := "lingot_de_fer", Nombre := 5}}, Special := true}
    techno{Niveau := 25, Points := 2, Id := "renforcee", Nom := "Tenue renforcée", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 80}, ingredient{Id := "cuir", Nombre := 22}, ingredient{Id := "tissu", Nombre := 5}}}
    techno{Niveau := 26, Points := 3, Id := "laboratoire", Nom := "Laboratoire", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 30}, ingredient{Id := "verre", Nombre := 10}, ingredient{Id := "huile", Nombre := 5}}}
    techno{Niveau := 26, Points := 2, Id := "infirmerie", Nom := "Infirmerie", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "tissu", Nombre := 20}, ingredient{Id := "planche", Nombre := 10}, ingredient{Id := "clou", Nombre := 15}}}
    techno{Niveau := 26, Points := 3, Id := "pistolet_bricole", Nom := "Pistolet usé", Station := "atelier_d_armes", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 35}, ingredient{Id := "huile", Nombre := 10}, ingredient{Id := "fibre", Nombre := 30}}}
    techno{Niveau := 26, Points := 2, Id := "effet_feu", Nom := "Effet feu", Station := "laboratoire", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "huile", Nombre := 5}, ingredient{Id := "soufre", Nombre := 3}}}
    techno{Niveau := 26, Points := 2, Id := "explosif", Nom := "Explosif", Station := "atelier_d_armes", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "poudre", Nombre := 4}, ingredient{Id := "lingot_de_fer", Nombre := 1}, ingredient{Id := "corde", Nombre := 1}}}
    techno{Niveau := 27, Points := 1, Id := "pots_de_peinture", Nom := "Pots de peinture", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "plastique", Nombre := 2}, ingredient{Id := "huile", Nombre := 1}}}
    techno{Niveau := 27, Points := 3, Id := "pistolet_a_silex", Nom := "Pistolet à silex", Station := "atelier_d_armes", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 15}, ingredient{Id := "huile", Nombre := 3}, ingredient{Id := "planche", Nombre := 2}}}
    techno{Niveau := 27, Points := 3, Id := "bouclier_renforce", Nom := "Bouclier renforcé", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 30}, ingredient{Id := "cuir", Nombre := 10}, ingredient{Id := "ressort", Nombre := 5}}}
    techno{Niveau := 27, Points := 2, Id := "coffre_supplementaire", Nom := "Coffre supplémentaire", Station := "garage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 20}, ingredient{Id := "planche", Nombre := 3}}}
    techno{Niveau := 27, Points := 2, Id := "fil_de_cuivre", Nom := "Fil de cuivre", Station := "forge", Quantite := 3, Pret := true, Cout := array{ingredient{Id := "cuivre", Nombre := 2}}}
    techno{Niveau := 28, Points := 1, Id := "generateur_a_manivelle", Nom := "Générateur à manivelle", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "planche", Nombre := 5}, ingredient{Id := "nerf_electrique", Nombre := 5}, ingredient{Id := "fil_de_cuivre", Nombre := 4}}}
    techno{Niveau := 28, Points := 3, Id := "canon_de_rempart", Nom := "Canon de rempart", Station := "atelier_d_armes", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "canon", Nombre := 2}, ingredient{Id := "lingot_de_fer", Nombre := 40}, ingredient{Id := "planche", Nombre := 10}}}
    techno{Niveau := 28, Points := 3, Id := "epee_a_deux_mains", Nom := "Grande faux", Station := "atelier_d_armes", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 40}, ingredient{Id := "cuir", Nombre := 5}}}
    techno{Niveau := 28, Points := 3, Id := "fusil_de_chasse", Nom := "Fusil de chasse", Station := "atelier_d_armes", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "canon", Nombre := 1}, ingredient{Id := "lingot_de_fer", Nombre := 35}, ingredient{Id := "planche", Nombre := 5}}}
    techno{Niveau := 28, Points := 4, Id := "voiture", Nom := "Voiture", Station := "garage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "roue", Nombre := 4}, ingredient{Id := "chassis_leger", Nombre := 2}, ingredient{Id := "moteur_simple", Nombre := 1}, ingredient{Id := "lingot_de_fer", Nombre := 40}, ingredient{Id := "verre", Nombre := 6}}}
    techno{Niveau := 29, Points := 3, Id := "generateur_a_essence", Nom := "Générateur à essence", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 50}, ingredient{Id := "nerf_electrique", Nombre := 10}, ingredient{Id := "fil_de_cuivre", Nombre := 6}}}
    techno{Niveau := 29, Points := 2, Id := "bon_lit", Nom := "Bon lit", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 50}, ingredient{Id := "tissu", Nombre := 10}, ingredient{Id := "clou", Nombre := 10}}}
    techno{Niveau := 29, Points := 1, Id := "lampe", Nom := "Lampe", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 10}, ingredient{Id := "clou", Nombre := 3}, ingredient{Id := "verre", Nombre := 2}}}
    techno{Niveau := 29, Points := 3, Id := "mitraillette_bricolee", Nom := "Mitraillette bricolée", Station := "atelier_d_armes", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 40}, ingredient{Id := "huile", Nombre := 10}, ingredient{Id := "fibre", Nombre := 30}}}
    techno{Niveau := 29, Points := 2, Id := "viseur", Nom := "Viseur", Station := "atelier_d_armes", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 10}, ingredient{Id := "verre", Nombre := 2}}}
    techno{Niveau := 30, Points := 2, Id := "pompe_a_eau", Nom := "Pompe à eau", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 40}, ingredient{Id := "tuyau", Nombre := 8}, ingredient{Id := "moteur_simple", Nombre := 1}}}
    techno{Niveau := 30, Points := 3, Id := "pistolet", Nom := "Pistolet", Station := "atelier_d_armes", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "mecanisme_d_arme", Nombre := 1}, ingredient{Id := "lingot_de_fer", Nombre := 30}, ingredient{Id := "huile", Nombre := 10}}}
    techno{Niveau := 30, Points := 2, Id := "effet_electricite", Nom := "Effet électricité", Station := "laboratoire", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "nerf_electrique", Nombre := 5}, ingredient{Id := "fil_de_cuivre", Nombre := 4}}}
    techno{Niveau := 30, Points := 2, Id := "lampe_frontale", Nom := "Lampe frontale", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 20}, ingredient{Id := "verre", Nombre := 2}, ingredient{Id := "batterie", Nombre := 1}}}
    techno{Niveau := 30, Points := 2, Id := "barque_a_moteur", Nom := "Barque à moteur", Station := "garage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "planche", Nombre := 10}, ingredient{Id := "moteur_simple", Nombre := 1}, ingredient{Id := "vase_noire", Nombre := 5}}}
    techno{Niveau := 30, Points := 3, Id := "gant_electrique", Nom := "Gant électrique", Station := "laboratoire", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 20}, ingredient{Id := "nerf_electrique", Nombre := 15}, ingredient{Id := "cuir", Nombre := 5}}, Special := true}
    techno{Niveau := 31, Points := 2, Id := "armurerie", Nom := "Armurerie", Station := "atelier_d_armes", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 20}, ingredient{Id := "planche", Nombre := 5}, ingredient{Id := "clou", Nombre := 10}}}
    techno{Niveau := 31, Points := 2, Id := "matraque_electrique", Nom := "Marteau électrique", Station := "atelier_d_armes", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 20}, ingredient{Id := "nerf_electrique", Nombre := 10}}}
    techno{Niveau := 31, Points := 1, Id := "projecteurs_de_toit", Nom := "Projecteurs de toit", Station := "garage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 10}, ingredient{Id := "verre", Nombre := 3}, ingredient{Id := "batterie", Nombre := 1}}}
    techno{Niveau := 31, Points := 2, Id := "carte_mere", Nom := "Carte mère", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "cle_usb", Nombre := 5}}}
    techno{Niveau := 31, Points := 3, Id := "isolante", Nom := "Tenue isolante", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 65}, ingredient{Id := "caoutchouc", Nombre := 33}, ingredient{Id := "vase_noire", Nombre := 11}}}
    techno{Niveau := 32, Points := 3, Id := "chaine_d_assemblage", Nom := "Chaîne d'assemblage", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 50}, ingredient{Id := "clou", Nombre := 20}, ingredient{Id := "ciment", Nombre := 10}, ingredient{Id := "planche", Nombre := 5}}}
    techno{Niveau := 32, Points := 2, Id := "radio", Nom := "Radio", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 10}, ingredient{Id := "carte_mere", Nombre := 1}, ingredient{Id := "batterie", Nombre := 1}}}
    techno{Niveau := 32, Points := 4, Id := "tourelle_automatique_niv_1", Nom := "Tourelle automatique niv. 1", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "carte_mere", Nombre := 1}, ingredient{Id := "canon", Nombre := 1}, ingredient{Id := "lingot_de_fer", Nombre := 20}}}
    techno{Niveau := 32, Points := 2, Id := "fusil_a_pompe_bricole", Nom := "Fusil à pompe bricolé", Station := "atelier_d_armes", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "canon", Nombre := 1}, ingredient{Id := "lingot_de_fer", Nombre := 40}, ingredient{Id := "huile", Nombre := 10}, ingredient{Id := "planche", Nombre := 3}}}
    techno{Niveau := 32, Points := 2, Id := "grenade_electrique", Nom := "Grenade IEM", Station := "atelier_d_armes", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "pierre", Nombre := 10}, ingredient{Id := "poudre", Nombre := 2}, ingredient{Id := "nerf_electrique", Nombre := 2}}}
    techno{Niveau := 33, Points := 2, Id := "lits_superposes", Nom := "Lits superposés", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 40}, ingredient{Id := "tissu", Nombre := 15}, ingredient{Id := "clou", Nombre := 15}}}
    techno{Niveau := 33, Points := 2, Id := "cloueuse", Nom := "Pistolet silencieux", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 15}, ingredient{Id := "ressort", Nombre := 2}, ingredient{Id := "batterie", Nombre := 1}}}
    techno{Niveau := 33, Points := 3, Id := "fusil_d_assaut_bricole", Nom := "Fusil d'assaut bricolé", Station := "atelier_d_armes", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "canon", Nombre := 1}, ingredient{Id := "mecanisme_d_arme", Nombre := 1}, ingredient{Id := "lingot_de_fer", Nombre := 45}, ingredient{Id := "huile", Nombre := 10}}}
    techno{Niveau := 33, Points := 2, Id := "side_car", Nom := "Side-car", Station := "garage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 20}, ingredient{Id := "roue", Nombre := 1}, ingredient{Id := "tuyau", Nombre := 1}}}
    techno{Niveau := 33, Points := 4, Id := "construction_en_metal", Nom := "Construction en métal", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 2}, ingredient{Id := "ciment", Nombre := 1}}}
    techno{Niveau := 34, Points := 3, Id := "generateur_a_charbon", Nom := "Générateur à charbon", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 50}, ingredient{Id := "ciment", Nombre := 20}, ingredient{Id := "fil_de_cuivre", Nombre := 6}}}
    techno{Niveau := 34, Points := 2, Id := "barricade_en_metal", Nom := "Barricade en métal", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 10}, ingredient{Id := "ciment", Nombre := 1}}}
    techno{Niveau := 34, Points := 2, Id := "mine", Nom := "Mine", Station := "atelier_d_armes", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 5}, ingredient{Id := "explosif", Nombre := 1}}}
    techno{Niveau := 34, Points := 2, Id := "grand_chargeur", Nom := "Grand chargeur", Station := "atelier_d_armes", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 15}, ingredient{Id := "ressort", Nombre := 2}}}
    techno{Niveau := 34, Points := 2, Id := "effet_acide", Nom := "Effet acide", Station := "laboratoire", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "acide", Nombre := 8}, ingredient{Id := "plastique", Nombre := 2}}}
    techno{Niveau := 35, Points := 4, Id := "forge_a_acier", Nom := "Forge à acier", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "pierre", Nombre := 100}, ingredient{Id := "ciment", Nombre := 30}, ingredient{Id := "charbon", Nombre := 15}}}
    techno{Niveau := 35, Points := 2, Id := "masse", Nom := "Masse", Station := "atelier_d_armes", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 30}, ingredient{Id := "planche", Nombre := 3}}}
    techno{Niveau := 35, Points := 3, Id := "batte_electrique", Nom := "Batte électrique", Station := "atelier_d_armes", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 20}, ingredient{Id := "lingot_de_fer", Nombre := 10}, ingredient{Id := "batterie", Nombre := 1}, ingredient{Id := "nerf_electrique", Nombre := 3}}}
    techno{Niveau := 35, Points := 2, Id := "polymere", Nom := "Polymère", Station := "chaine_d_assemblage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "huile", Nombre := 2}, ingredient{Id := "soufre", Nombre := 1}}}
    techno{Niveau := 35, Points := 2, Id := "lingot_d_acier", Nom := "Lingot d'acier", Station := "forge_a_acier", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "ferraille", Nombre := 2}, ingredient{Id := "charbon", Nombre := 2}}}
    techno{Niveau := 35, Points := 4, Id := "scie_en_os", Nom := "Tronçonneuse en os", Station := "laboratoire", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 30}, ingredient{Id := "os_durci", Nombre := 20}, ingredient{Id := "moteur_simple", Nombre := 1}}, Special := true}
    techno{Niveau := 36, Points := 2, Id := "salle_d_entrainement", Nom := "Salle d'entraînement", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 40}, ingredient{Id := "lingot_de_fer", Nombre := 20}, ingredient{Id := "caoutchouc", Nombre := 10}}}
    techno{Niveau := 36, Points := 2, Id := "barbeles_electriques", Nom := "Barbelés électriques", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 10}, ingredient{Id := "nerf_electrique", Nombre := 3}}}
    techno{Niveau := 36, Points := 2, Id := "porte_en_metal", Nom := "Porte en métal", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 10}, ingredient{Id := "ciment", Nombre := 1}}}
    techno{Niveau := 36, Points := 2, Id := "talkie_walkie", Nom := "Talkie-walkie", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 5}, ingredient{Id := "carte_mere", Nombre := 1}, ingredient{Id := "batterie", Nombre := 1}}}
    techno{Niveau := 36, Points := 2, Id := "potion_de_bouclier", Nom := "Potion de bouclier", Station := "table_de_soins", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "legume", Nombre := 5}, ingredient{Id := "huile", Nombre := 2}, ingredient{Id := "verre", Nombre := 1}}}
    techno{Niveau := 37, Points := 3, Id := "chaine_d_armement", Nom := "Chaîne d'armement", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 50}, ingredient{Id := "planche", Nombre := 20}, ingredient{Id := "clou", Nombre := 20}, ingredient{Id := "huile", Nombre := 10}}}
    techno{Niveau := 37, Points := 2, Id := "serre", Nom := "Serre", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 30}, ingredient{Id := "verre", Nombre := 20}, ingredient{Id := "graine", Nombre := 6}}}
    techno{Niveau := 37, Points := 2, Id := "tapis_roulant", Nom := "Tapis roulant", Station := "chaine_d_assemblage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 10}, ingredient{Id := "caoutchouc", Nombre := 4}, ingredient{Id := "engrenage", Nombre := 2}}}
    techno{Niveau := 37, Points := 2, Id := "projecteur", Nom := "Projecteur", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 20}, ingredient{Id := "verre", Nombre := 3}, ingredient{Id := "fil_de_cuivre", Nombre := 4}}}
    techno{Niveau := 37, Points := 2, Id := "sirene_leurre", Nom := "Sirène leurre", Station := "chaine_d_assemblage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 20}, ingredient{Id := "carte_mere", Nombre := 1}, ingredient{Id := "fil_de_cuivre", Nombre := 4}}}
    techno{Niveau := 38, Points := 3, Id := "arbalete_electrique", Nom := "Arbalète électrique", Station := "atelier_d_armes", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "arbalete", Nombre := 1}, ingredient{Id := "nerf_electrique", Nombre := 5}, ingredient{Id := "fil_de_cuivre", Nombre := 4}}}
    techno{Niveau := 38, Points := 2, Id := "grenade_incendiaire", Nom := "Grenade incendiaire", Station := "atelier_d_armes", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "huile", Nombre := 2}, ingredient{Id := "poudre", Nombre := 2}, ingredient{Id := "lingot_de_fer", Nombre := 1}}}
    techno{Niveau := 38, Points := 2, Id := "fibre_de_carbone", Nom := "Fibre de carbone", Station := "chaine_d_assemblage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "charbon", Nombre := 5}, ingredient{Id := "huile", Nombre := 1}}}
    techno{Niveau := 38, Points := 2, Id := "circuit_avance", Nom := "Circuit avancé", Station := "chaine_d_assemblage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "carte_mere", Nombre := 2}, ingredient{Id := "fil_de_cuivre", Nombre := 4}, ingredient{Id := "polymere", Nombre := 1}}}
    techno{Niveau := 38, Points := 1, Id := "fleche_explosive", Nom := "Flèche explosive", Station := "atelier_d_armes", Quantite := 5, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 2}, ingredient{Id := "lingot_de_fer", Nombre := 1}, ingredient{Id := "poudre", Nombre := 1}}}
    techno{Niveau := 39, Points := 3, Id := "tourelle_automatique_niv_2", Nom := "Tourelle automatique niv. 2", Station := "chaine_d_assemblage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "carte_mere", Nombre := 2}, ingredient{Id := "lingot_de_fer", Nombre := 20}}}
    techno{Niveau := 39, Points := 3, Id := "canon_a_clous", Nom := "Mitrailleuse légère", Station := "atelier_d_armes", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "canon", Nombre := 1}, ingredient{Id := "lingot_de_fer", Nombre := 40}, ingredient{Id := "batterie", Nombre := 1}, ingredient{Id := "moteur_simple", Nombre := 1}}}
    techno{Niveau := 39, Points := 2, Id := "explosif_a_distance", Nom := "Explosif à distance", Station := "atelier_d_armes", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 3}, ingredient{Id := "poudre", Nombre := 3}}}
    techno{Niveau := 39, Points := 3, Id := "bouclier_d_acier", Nom := "Bouclier d'acier", Station := "chaine_d_assemblage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 40}, ingredient{Id := "carte_mere", Nombre := 4}, ingredient{Id := "polymere", Nombre := 5}}}
    techno{Niveau := 39, Points := 2, Id := "moteur_puissant", Nom := "Moteur puissant", Station := "garage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "moteur_simple", Nombre := 1}, ingredient{Id := "lingot_d_acier", Nombre := 15}, ingredient{Id := "huile", Nombre := 4}, ingredient{Id := "circuit_avance", Nombre := 1}}}
    techno{Niveau := 40, Points := 2, Id := "grenade_blizzard", Nom := "Grenade blizzard", Station := "atelier_d_armes", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "poudre", Nombre := 4}, ingredient{Id := "lingot_d_acier", Nombre := 2}, ingredient{Id := "eau", Nombre := 5}}}
    techno{Niveau := 40, Points := 1, Id := "lampe_d_arme", Nom := "Lampe torche", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 5}, ingredient{Id := "verre", Nombre := 1}, ingredient{Id := "batterie", Nombre := 1}}}
    techno{Niveau := 40, Points := 4, Id := "buggy", Nom := "Buggy", Station := "garage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "roue", Nombre := 4}, ingredient{Id := "chassis_leger", Nombre := 1}, ingredient{Id := "moteur_simple", Nombre := 2}}}
    techno{Niveau := 40, Points := 2, Id := "tissu_renforce", Nom := "Tissu renforcé", Station := "chaine_d_assemblage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "tissu", Nombre := 10}, ingredient{Id := "cuir", Nombre := 1}}}
    techno{Niveau := 40, Points := 2, Id := "chassis_lourd", Nom := "Châssis lourd", Station := "garage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 20}, ingredient{Id := "tuyau", Nombre := 8}}}
    techno{Niveau := 40, Points := 4, Id := "arbalete_a_acide", Nom := "Arbalète à acide", Station := "laboratoire", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "arbalete", Nombre := 1}, ingredient{Id := "acide", Nombre := 20}, ingredient{Id := "os_durci", Nombre := 10}, ingredient{Id := "spore_lumineuse", Nombre := 10}}, Special := true}
    techno{Niveau := 41, Points := 4, Id := "mine_de_charbon", Nom := "Mine de charbon", Station := "chaine_d_assemblage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "pierre", Nombre := 70}, ingredient{Id := "charbon", Nombre := 50}, ingredient{Id := "lingot_d_acier", Nombre := 20}}}
    techno{Niveau := 41, Points := 2, Id := "mine_electrique", Nom := "Mine électrique", Station := "chaine_d_armement", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 5}, ingredient{Id := "nerf_electrique", Nombre := 2}, ingredient{Id := "explosif", Nombre := 1}}}
    techno{Niveau := 41, Points := 3, Id := "revolver", Nom := "Revolver", Station := "atelier_d_armes", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "mecanisme_d_arme", Nombre := 1}, ingredient{Id := "lingot_de_fer", Nombre := 40}, ingredient{Id := "polymere", Nombre := 5}}}
    techno{Niveau := 41, Points := 2, Id := "treuil", Nom := "Treuil", Station := "garage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 10}, ingredient{Id := "corde", Nombre := 3}, ingredient{Id := "engrenage", Nombre := 2}}}
    techno{Niveau := 41, Points := 3, Id := "lourde", Nom := "Tenue lourde", Station := "chaine_d_assemblage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 80}, ingredient{Id := "cuir", Nombre := 33}, ingredient{Id := "tissu_renforce", Nombre := 3}}}
    techno{Niveau := 42, Points := 3, Id := "herse", Nom := "Herse", Station := "chaine_d_assemblage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 15}, ingredient{Id := "engrenage", Nombre := 2}, ingredient{Id := "corde", Nombre := 2}}}
    techno{Niveau := 42, Points := 3, Id := "machette_chauffante", Nom := "Épée chauffante", Station := "chaine_d_armement", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 20}, ingredient{Id := "batterie", Nombre := 2}, ingredient{Id := "fil_de_cuivre", Nombre := 4}}}
    techno{Niveau := 42, Points := 3, Id := "fusil_de_precision", Nom := "Fusil de précision", Station := "chaine_d_armement", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "canon", Nombre := 1}, ingredient{Id := "lingot_d_acier", Nombre := 40}, ingredient{Id := "polymere", Nombre := 10}, ingredient{Id := "verre", Nombre := 2}}}
    techno{Niveau := 42, Points := 4, Id := "pick_up", Nom := "Pick-up", Station := "garage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "roue", Nombre := 4}, ingredient{Id := "chassis_lourd", Nombre := 1}, ingredient{Id := "moteur_puissant", Nombre := 1}, ingredient{Id := "lingot_d_acier", Nombre := 40}}}
    techno{Niveau := 42, Points := 2, Id := "solvant", Nom := "Solvant", Station := "table_de_soins", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "acide", Nombre := 3}, ingredient{Id := "huile", Nombre := 1}}}
    techno{Niveau := 43, Points := 5, Id := "chaine_d_assemblage_ii", Nom := "Chaîne d'assemblage II", Station := "chaine_d_assemblage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 100}, ingredient{Id := "ciment", Nombre := 30}, ingredient{Id := "circuit_avance", Nombre := 10}, ingredient{Id := "solvant", Nombre := 5}}}
    techno{Niveau := 43, Points := 2, Id := "batterie_de_stockage", Nom := "Batterie de stockage", Station := "chaine_d_assemblage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 50}, ingredient{Id := "batterie", Nombre := 10}, ingredient{Id := "solvant", Nombre := 5}}}
    techno{Niveau := 43, Points := 2, Id := "refrigerateur", Nom := "Réfrigérateur", Station := "chaine_d_assemblage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 50}, ingredient{Id := "polymere", Nombre := 20}, ingredient{Id := "circuit_avance", Nombre := 5}}}
    techno{Niveau := 43, Points := 3, Id := "lance_harpon", Nom := "Lance-harpon", Station := "chaine_d_armement", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 30}, ingredient{Id := "vase_noire", Nombre := 10}, ingredient{Id := "corde", Nombre := 5}, ingredient{Id := "ressort", Nombre := 3}}}
    techno{Niveau := 43, Points := 2, Id := "silencieux", Nom := "Silencieux", Station := "chaine_d_armement", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 10}, ingredient{Id := "polymere", Nombre := 5}}}
    techno{Niveau := 44, Points := 5, Id := "four_electrique", Nom := "Four électrique", Station := "chaine_d_assemblage_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 50}, ingredient{Id := "polymere", Nombre := 20}, ingredient{Id := "circuit_avance", Nombre := 5}}}
    techno{Niveau := 44, Points := 3, Id := "lames_tournantes", Nom := "Lames tournantes", Station := "chaine_d_assemblage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 20}, ingredient{Id := "engrenage", Nombre := 4}, ingredient{Id := "moteur_simple", Nombre := 1}}}
    techno{Niveau := 44, Points := 3, Id := "blindage", Nom := "Blindage", Station := "garage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 40}}}
    techno{Niveau := 44, Points := 2, Id := "lingot_magnetique", Nom := "Lingot magnétique", Station := "four_electrique", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "acier_magnetique", Nombre := 2}, ingredient{Id := "charbon", Nombre := 2}, ingredient{Id := "lingot_d_acier", Nombre := 1}}}
    techno{Niveau := 44, Points := 2, Id := "moteur_electrique", Nom := "Moteur électrique", Station := "chaine_d_assemblage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "acier_magnetique", Nombre := 2}, ingredient{Id := "fil_de_cuivre", Nombre := 6}, ingredient{Id := "lingot_d_acier", Nombre := 5}}}
    techno{Niveau := 45, Points := 3, Id := "table_de_soins_electrique", Nom := "Table de soins électrique", Station := "chaine_d_assemblage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 40}, ingredient{Id := "circuit_avance", Nombre := 10}, ingredient{Id := "fibre_de_carbone", Nombre := 10}}}
    techno{Niveau := 45, Points := 2, Id := "ventilateur", Nom := "Ventilateur", Station := "chaine_d_assemblage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 20}, ingredient{Id := "moteur_simple", Nombre := 1}}}
    techno{Niveau := 45, Points := 3, Id := "tronconneuse", Nom := "Tronçonneuse", Station := "atelier_d_armes", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 25}, ingredient{Id := "moteur_simple", Nombre := 1}, ingredient{Id := "huile", Nombre := 3}}}
    techno{Niveau := 45, Points := 4, Id := "lance_lames", Nom := "Lance-scie", Station := "chaine_d_armement", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 40}, ingredient{Id := "moteur_simple", Nombre := 1}, ingredient{Id := "ressort", Nombre := 4}}}
    techno{Niveau := 45, Points := 3, Id := "lunettes_de_nuit", Nom := "Lunettes de nuit", Station := "chaine_d_assemblage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 10}, ingredient{Id := "circuit_avance", Nombre := 2}, ingredient{Id := "verre", Nombre := 4}}}
    techno{Niveau := 45, Points := 5, Id := "bottes_de_ruee", Nom := "Bottes de ruée", Station := "chaine_d_assemblage_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_magnetique", Nombre := 20}, ingredient{Id := "moteur_electrique", Nombre := 2}, ingredient{Id := "spore_lumineuse", Nombre := 5}}, Special := true}
    techno{Niveau := 46, Points := 3, Id := "cuisiniere_electrique", Nom := "Cuisinière électrique", Station := "chaine_d_assemblage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 30}, ingredient{Id := "circuit_avance", Nombre := 5}}}
    techno{Niveau := 46, Points := 3, Id := "panneau_solaire", Nom := "Panneau solaire", Station := "chaine_d_assemblage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 20}, ingredient{Id := "verre", Nombre := 15}, ingredient{Id := "circuit_avance", Nombre := 4}}}
    techno{Niveau := 46, Points := 3, Id := "mitraillette", Nom := "Mitraillette", Station := "chaine_d_armement", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "mecanisme_d_arme", Nombre := 2}, ingredient{Id := "lingot_d_acier", Nombre := 40}, ingredient{Id := "polymere", Nombre := 10}}}
    techno{Niveau := 46, Points := 2, Id := "festin", Nom := "Pizza party", Station := "cuisiniere_electrique", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "graine", Nombre := 8}, ingredient{Id := "legume", Nombre := 5}, ingredient{Id := "viande", Nombre := 4}}}
    techno{Niveau := 46, Points := 4, Id := "grand_froid", Nom := "Tenue grand froid", Station := "chaine_d_assemblage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 50}, ingredient{Id := "cuir", Nombre := 45}, ingredient{Id := "tissu_renforce", Nombre := 13}, ingredient{Id := "caoutchouc", Nombre := 3}}}
    techno{Niveau := 47, Points := 4, Id := "raffinerie", Nom := "Raffinerie", Station := "chaine_d_assemblage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 40}, ingredient{Id := "tuyau", Nombre := 10}, ingredient{Id := "circuit_avance", Nombre := 5}}}
    techno{Niveau := 47, Points := 3, Id := "chauffage_electrique", Nom := "Chauffage électrique", Station := "chaine_d_assemblage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 30}, ingredient{Id := "circuit_avance", Nombre := 10}}}
    techno{Niveau := 47, Points := 3, Id := "arc_a_poulies", Nom := "Arc mécanique explosif", Station := "chaine_d_armement", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 30}, ingredient{Id := "fibre_de_carbone", Nombre := 15}, ingredient{Id := "polymere", Nombre := 5}}}
    techno{Niveau := 47, Points := 4, Id := "fourgon", Nom := "Fourgon", Station := "garage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "roue", Nombre := 4}, ingredient{Id := "chassis_lourd", Nombre := 1}, ingredient{Id := "moteur_puissant", Nombre := 1}, ingredient{Id := "lingot_d_acier", Nombre := 60}}}
    techno{Niveau := 47, Points := 2, Id := "essence", Nom := "Essence", Station := "raffinerie", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "petrole_brut", Nombre := 2}}}
    techno{Niveau := 48, Points := 4, Id := "pompe_a_petrole", Nom := "Pompe à pétrole", Station := "chaine_d_assemblage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 60}, ingredient{Id := "circuit_avance", Nombre := 10}, ingredient{Id := "moteur_electrique", Nombre := 2}}}
    techno{Niveau := 48, Points := 2, Id := "mine_a_acide", Nom := "Mine à acide", Station := "chaine_d_armement", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 5}, ingredient{Id := "acide", Nombre := 3}, ingredient{Id := "explosif", Nombre := 1}}}
    techno{Niveau := 48, Points := 4, Id := "double_pistolets", Nom := "Double pistolets", Station := "chaine_d_armement", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "mecanisme_d_arme", Nombre := 2}, ingredient{Id := "lingot_d_acier", Nombre := 40}, ingredient{Id := "polymere", Nombre := 5}}}
    techno{Niveau := 48, Points := 3, Id := "fusil_a_double_canon", Nom := "Fusil à double canon", Station := "chaine_d_armement", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "canon", Nombre := 2}, ingredient{Id := "lingot_d_acier", Nombre := 40}, ingredient{Id := "polymere", Nombre := 10}}}
    techno{Niveau := 48, Points := 3, Id := "grand_planeur", Nom := "Combinaison ailée", Station := "chaine_d_assemblage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 30}, ingredient{Id := "tissu_renforce", Nombre := 10}, ingredient{Id := "polymere", Nombre := 10}}}
    techno{Niveau := 49, Points := 2, Id := "citerne", Nom := "Citerne", Station := "chaine_d_assemblage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 30}, ingredient{Id := "tuyau", Nombre := 6}, ingredient{Id := "caoutchouc", Nombre := 4}}}
    techno{Niveau := 49, Points := 3, Id := "plaque_electrique", Nom := "Plaque électrique", Station := "chaine_d_assemblage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 20}, ingredient{Id := "nerf_electrique", Nombre := 5}, ingredient{Id := "circuit_avance", Nombre := 2}}}
    techno{Niveau := 49, Points := 4, Id := "marteau_pneumatique", Nom := "Marteau à onde de choc", Station := "chaine_d_armement", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 40}, ingredient{Id := "moteur_electrique", Nombre := 1}, ingredient{Id := "tuyau", Nombre := 4}}}
    techno{Niveau := 49, Points := 4, Id := "canon_a_glu", Nom := "Canon à glu", Station := "chaine_d_armement", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "canon", Nombre := 1}, ingredient{Id := "lingot_d_acier", Nombre := 30}, ingredient{Id := "huile", Nombre := 10}}}
    techno{Niveau := 49, Points := 2, Id := "batterie_haute_capacite", Nom := "Batterie haute capacité", Station := "chaine_d_assemblage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "nerf_electrique", Nombre := 1}, ingredient{Id := "lingot_d_acier", Nombre := 1}, ingredient{Id := "fibre_de_carbone", Nombre := 1}}}
    techno{Niveau := 50, Points := 4, Id := "mur_electrifie", Nom := "Mur électrifié", Station := "chaine_d_assemblage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 20}, ingredient{Id := "nerf_electrique", Nombre := 10}, ingredient{Id := "circuit_avance", Nombre := 4}}}
    techno{Niveau := 50, Points := 4, Id := "tourelle_automatique_niv_3", Nom := "Tourelle automatique niv. 3", Station := "chaine_d_assemblage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "carte_mere", Nombre := 2}, ingredient{Id := "lingot_d_acier", Nombre := 30}}}
    techno{Niveau := 50, Points := 3, Id := "carabine", Nom := "Fusil d'infanterie", Station := "chaine_d_armement", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "canon", Nombre := 1}, ingredient{Id := "mecanisme_d_arme", Nombre := 2}, ingredient{Id := "lingot_d_acier", Nombre := 45}, ingredient{Id := "polymere", Nombre := 15}}}
    techno{Niveau := 50, Points := 2, Id := "acier_composite", Nom := "Acier composite", Station := "four_electrique", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "ferraille", Nombre := 5}, ingredient{Id := "petrole_brut", Nombre := 2}}}
    techno{Niveau := 50, Points := 2, Id := "ordinateur", Nom := "Ordinateur", Station := "chaine_d_assemblage_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "acier_composite", Nombre := 3}, ingredient{Id := "circuit_avance", Nombre := 2}, ingredient{Id := "batterie_haute_capacite", Nombre := 2}, ingredient{Id := "fibre_de_carbone", Nombre := 2}}}
    techno{Niveau := 50, Points := 5, Id := "teleporteur", Nom := "Téléporteur", Station := "chaine_d_assemblage_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_magnetique", Nombre := 60}, ingredient{Id := "ordinateur", Nombre := 4}, ingredient{Id := "noyau_de_boss", Nombre := 1}}, Special := true}
    techno{Niveau := 51, Points := 4, Id := "foreuse", Nom := "Foreuse", Station := "chaine_d_assemblage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 50}, ingredient{Id := "pierre", Nombre := 100}, ingredient{Id := "moteur_simple", Nombre := 2}}}
    techno{Niveau := 51, Points := 3, Id := "coffre_en_acier", Nom := "Coffre en acier", Station := "chaine_d_assemblage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 10}, ingredient{Id := "clou", Nombre := 10}, ingredient{Id := "bois", Nombre := 10}}}
    techno{Niveau := 51, Points := 4, Id := "mur_aimante", Nom := "Mur aimanté", Station := "chaine_d_assemblage_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_magnetique", Nombre := 20}, ingredient{Id := "fil_de_cuivre", Nombre := 6}}}
    techno{Niveau := 51, Points := 4, Id := "fusil_a_pompe", Nom := "Fusil à pompe", Station := "chaine_d_armement", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "canon", Nombre := 1}, ingredient{Id := "mecanisme_d_arme", Nombre := 2}, ingredient{Id := "lingot_d_acier", Nombre := 50}, ingredient{Id := "polymere", Nombre := 20}, ingredient{Id := "fibre_de_carbone", Nombre := 10}}}
    techno{Niveau := 51, Points := 2, Id := "bombe_collante", Nom := "Grenade collante", Station := "chaine_d_armement", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "explosif", Nombre := 1}, ingredient{Id := "polymere", Nombre := 1}, ingredient{Id := "lingot_d_acier", Nombre := 1}}}
    techno{Niveau := 52, Points := 4, Id := "tourelle_a_pompe", Nom := "Tourelle à pompe", Station := "chaine_d_armement", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "canon", Nombre := 1}, ingredient{Id := "lingot_d_acier", Nombre := 30}, ingredient{Id := "circuit_avance", Nombre := 3}}}
    techno{Niveau := 52, Points := 4, Id := "fusil_d_assaut", Nom := "Fusil d'assaut", Station := "chaine_d_armement", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "canon", Nombre := 1}, ingredient{Id := "mecanisme_d_arme", Nombre := 3}, ingredient{Id := "lingot_magnetique", Nombre := 40}, ingredient{Id := "polymere", Nombre := 10}, ingredient{Id := "fibre_de_carbone", Nombre := 30}}}
    techno{Niveau := 52, Points := 2, Id := "marteau_piqueur", Nom := "Marteau-piqueur", Station := "chaine_d_assemblage_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_magnetique", Nombre := 30}, ingredient{Id := "moteur_electrique", Nombre := 1}}}
    techno{Niveau := 52, Points := 2, Id := "stimulant", Nom := "Poisson épicé", Station := "table_de_soins_electrique", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "viande", Nombre := 2}, ingredient{Id := "legume", Nombre := 2}, ingredient{Id := "nerf_electrique", Nombre := 1}}}
    techno{Niveau := 52, Points := 4, Id := "tourelle_embarquee", Nom := "Tourelle embarquée", Station := "garage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "canon", Nombre := 1}, ingredient{Id := "lingot_d_acier", Nombre := 30}, ingredient{Id := "circuit_avance", Nombre := 3}}}
    techno{Niveau := 53, Points := 3, Id := "eolienne", Nom := "Éolienne", Station := "chaine_d_assemblage_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 40}, ingredient{Id := "moteur_electrique", Nombre := 2}, ingredient{Id := "circuit_avance", Nombre := 5}}}
    techno{Niveau := 53, Points := 4, Id := "tourelle_a_acide", Nom := "Tourelle à acide", Station := "chaine_d_armement", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 30}, ingredient{Id := "acide", Nombre := 10}, ingredient{Id := "solvant", Nombre := 5}, ingredient{Id := "circuit_avance", Nombre := 3}}}
    techno{Niveau := 53, Points := 3, Id := "grand_sac", Nom := "Grand sac", Station := "chaine_d_assemblage_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "tissu_renforce", Nombre := 10}, ingredient{Id := "cuir", Nombre := 30}, ingredient{Id := "polymere", Nombre := 10}}}
    techno{Niveau := 53, Points := 2, Id := "pizza", Nom := "Part de pizza", Station := "cuisiniere_electrique", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "graine", Nombre := 4}, ingredient{Id := "legume", Nombre := 3}, ingredient{Id := "viande", Nombre := 2}}}
    techno{Niveau := 53, Points := 4, Id := "construction_en_acier", Nom := "Construction en acier", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 2}, ingredient{Id := "ciment", Nombre := 1}}}
    techno{Niveau := 54, Points := 4, Id := "mine_de_soufre", Nom := "Mine de soufre", Station := "chaine_d_assemblage_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "pierre", Nombre := 70}, ingredient{Id := "soufre", Nombre := 50}, ingredient{Id := "lingot_d_acier", Nombre := 30}}}
    techno{Niveau := 54, Points := 3, Id := "katana", Nom := "Katana", Station := "chaine_d_armement", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_magnetique", Nombre := 30}, ingredient{Id := "tissu_renforce", Nombre := 5}}}
    techno{Niveau := 54, Points := 3, Id := "lunette_de_precision", Nom := "Lunette de précision", Station := "chaine_d_armement", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_magnetique", Nombre := 10}, ingredient{Id := "verre", Nombre := 4}}}
    techno{Niveau := 54, Points := 4, Id := "bouclier_magnetique", Nom := "Bouclier magnétique", Station := "chaine_d_assemblage_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_magnetique", Nombre := 40}, ingredient{Id := "batterie_haute_capacite", Nombre := 5}, ingredient{Id := "circuit_avance", Nombre := 5}}}
    techno{Niveau := 54, Points := 3, Id := "seringue_de_combat", Nom := "Brume de soin", Station := "table_de_soins_electrique", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "spore_lumineuse", Nombre := 3}, ingredient{Id := "solvant", Nombre := 1}, ingredient{Id := "plastique", Nombre := 1}}}
    techno{Niveau := 55, Points := 5, Id := "chaine_d_armement_ii", Nom := "Chaîne d'armement II", Station := "chaine_d_assemblage_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 100}, ingredient{Id := "circuit_avance", Nombre := 10}, ingredient{Id := "batterie_haute_capacite", Nombre := 5}, ingredient{Id := "solvant", Nombre := 5}}}
    techno{Niveau := 55, Points := 2, Id := "grenade_givrante", Nom := "Grenade givrante", Station := "chaine_d_armement_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "poudre", Nombre := 2}, ingredient{Id := "givre_vif", Nombre := 2}, ingredient{Id := "lingot_d_acier", Nombre := 1}}}
    techno{Niveau := 55, Points := 2, Id := "effet_froid", Nom := "Effet froid", Station := "laboratoire", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "givre_vif", Nombre := 5}, ingredient{Id := "lingot_d_acier", Nombre := 2}}}
    techno{Niveau := 55, Points := 5, Id := "camion", Nom := "Camion", Station := "garage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "roue", Nombre := 6}, ingredient{Id := "chassis_lourd", Nombre := 2}, ingredient{Id := "moteur_puissant", Nombre := 1}, ingredient{Id := "lingot_magnetique", Nombre := 60}}}
    techno{Niveau := 55, Points := 2, Id := "chenille", Nom := "Chenille", Station := "garage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "caoutchouc", Nombre := 20}, ingredient{Id := "lingot_d_acier", Nombre := 10}}}
    techno{Niveau := 55, Points := 6, Id := "cur_de_givre", Nom := "Cœur de givre", Station := "laboratoire", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "givre_vif", Nombre := 30}, ingredient{Id := "spore_lumineuse", Nombre := 10}, ingredient{Id := "noyau_de_boss", Nombre := 1}}, Special := true}
    techno{Niveau := 56, Points := 2, Id := "mine_gelante", Nom := "Mine gelante", Station := "chaine_d_armement_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 5}, ingredient{Id := "givre_vif", Nombre := 3}, ingredient{Id := "explosif", Nombre := 1}}}
    techno{Niveau := 56, Points := 4, Id := "fusil_mitrailleur", Nom := "Fusil-mitrailleur", Station := "chaine_d_armement", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "canon", Nombre := 1}, ingredient{Id := "mecanisme_d_arme", Nombre := 3}, ingredient{Id := "lingot_magnetique", Nombre := 50}, ingredient{Id := "fibre_de_carbone", Nombre := 20}}}
    techno{Niveau := 56, Points := 2, Id := "chocolat_chaud", Nom := "Poisson thermique", Station := "cuisiniere_electrique", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "viande", Nombre := 3}, ingredient{Id := "eau", Nombre := 2}, ingredient{Id := "charbon", Nombre := 1}}}
    techno{Niveau := 56, Points := 3, Id := "turbo", Nom := "Turbo", Station := "garage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_magnetique", Nombre := 20}, ingredient{Id := "engrenage", Nombre := 4}, ingredient{Id := "essence", Nombre := 3}}}
    techno{Niveau := 56, Points := 2, Id := "filtre", Nom := "Filtre", Station := "table_de_soins_electrique", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "charbon", Nombre := 4}, ingredient{Id := "tissu_renforce", Nombre := 2}}}
    techno{Niveau := 57, Points := 4, Id := "derrick", Nom := "Derrick", Station := "chaine_d_assemblage_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_magnetique", Nombre := 100}, ingredient{Id := "circuit_avance", Nombre := 20}, ingredient{Id := "batterie_haute_capacite", Nombre := 10}}}
    techno{Niveau := 57, Points := 1, Id := "enseigne_lumineuse", Nom := "Enseigne lumineuse", Station := "chaine_d_assemblage_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 20}, ingredient{Id := "verre", Nombre := 5}, ingredient{Id := "circuit_avance", Nombre := 2}}}
    techno{Niveau := 57, Points := 4, Id := "sas_blinde", Nom := "Sas blindé", Station := "chaine_d_assemblage_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_magnetique", Nombre := 30}, ingredient{Id := "moteur_electrique", Nombre := 1}, ingredient{Id := "circuit_avance", Nombre := 2}}}
    techno{Niveau := 57, Points := 4, Id := "epee_tronconneuse", Nom := "Tronçonneuse lourde", Station := "chaine_d_armement_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_magnetique", Nombre := 40}, ingredient{Id := "moteur_puissant", Nombre := 1}, ingredient{Id := "acier_composite", Nombre := 10}}}
    techno{Niveau := 57, Points := 4, Id := "camp_mobile", Nom := "Camp mobile", Station := "chaine_d_assemblage_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_magnetique", Nombre := 20}, ingredient{Id := "tissu_renforce", Nombre := 20}, ingredient{Id := "batterie_haute_capacite", Nombre := 2}}}
    techno{Niveau := 58, Points := 5, Id := "raffinerie_avancee", Nom := "Raffinerie avancée", Station := "chaine_d_assemblage_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_magnetique", Nombre := 80}, ingredient{Id := "acier_composite", Nombre := 20}, ingredient{Id := "ordinateur", Nombre := 2}}}
    techno{Niveau := 58, Points := 4, Id := "grand_generateur", Nom := "Grand générateur", Station := "chaine_d_assemblage_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_magnetique", Nombre := 100}, ingredient{Id := "nerf_electrique", Nombre := 40}, ingredient{Id := "moteur_puissant", Nombre := 2}}}
    techno{Niveau := 58, Points := 3, Id := "grenade_ii", Nom := "Grenade à fragmentation", Station := "chaine_d_armement_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_magnetique", Nombre := 3}, ingredient{Id := "petrole_brut", Nombre := 3}, ingredient{Id := "poudre", Nombre := 1}}}
    techno{Niveau := 58, Points := 5, Id := "vehicule_a_chenilles", Nom := "Véhicule à chenilles", Station := "garage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "chenille", Nombre := 2}, ingredient{Id := "chassis_lourd", Nombre := 1}, ingredient{Id := "moteur_puissant", Nombre := 2}, ingredient{Id := "givre_vif", Nombre := 10}}}
    techno{Niveau := 58, Points := 2, Id := "pneus_cloutes", Nom := "Pneus cloutés", Station := "garage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "caoutchouc", Nombre := 15}, ingredient{Id := "clou", Nombre := 30}}}
    techno{Niveau := 59, Points := 5, Id := "lance_flammes", Nom := "Fusil Souffle du dragon", Station := "chaine_d_armement_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_magnetique", Nombre := 40}, ingredient{Id := "acier_composite", Nombre := 30}, ingredient{Id := "carburant_lourd", Nombre := 5}}}
    techno{Niveau := 59, Points := 4, Id := "drone_eclaireur", Nom := "Drone éclaireur", Station := "chaine_d_assemblage_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "acier_composite", Nombre := 20}, ingredient{Id := "moteur_electrique", Nombre := 1}, ingredient{Id := "ordinateur", Nombre := 1}}}
    techno{Niveau := 59, Points := 3, Id := "carburant_lourd", Nom := "Carburant lourd", Station := "raffinerie_avancee", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "petrole_brut", Nombre := 4}, ingredient{Id := "charbon", Nombre := 1}}}
    techno{Niveau := 59, Points := 3, Id := "canon_lourd", Nom := "Canon lourd", Station := "atelier_d_armes", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "canon", Nombre := 1}, ingredient{Id := "lingot_magnetique", Nombre := 15}, ingredient{Id := "acier_composite", Nombre := 5}}}
    techno{Niveau := 59, Points := 5, Id := "composite", Nom := "Tenue composite", Station := "chaine_d_assemblage_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "acier_composite", Nombre := 80}, ingredient{Id := "lingot_magnetique", Nombre := 60}, ingredient{Id := "tissu_renforce", Nombre := 5}}}
    techno{Niveau := 60, Points := 5, Id := "four_geant", Nom := "Four géant", Station := "chaine_d_assemblage_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "acier_composite", Nombre := 100}, ingredient{Id := "polymere", Nombre := 50}, ingredient{Id := "ordinateur", Nombre := 6}}}
    techno{Niveau := 60, Points := 4, Id := "tourelle_lance_flammes", Nom := "Tourelle lance-flammes", Station := "chaine_d_armement_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_magnetique", Nombre := 40}, ingredient{Id := "acier_composite", Nombre := 10}, ingredient{Id := "carburant_lourd", Nombre := 5}}}
    techno{Niveau := 60, Points := 3, Id := "pic_a_glace", Nom := "Épée de glace", Station := "chaine_d_armement_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_magnetique", Nombre := 30}, ingredient{Id := "givre_vif", Nombre := 15}}}
    techno{Niveau := 60, Points := 4, Id := "pistolet_laser", Nom := "Pistolet tactique", Station := "chaine_d_armement_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "acier_composite", Nombre := 30}, ingredient{Id := "batterie_haute_capacite", Nombre := 3}, ingredient{Id := "ordinateur", Nombre := 1}}}
    techno{Niveau := 60, Points := 3, Id := "lingot_militaire", Nom := "Lingot militaire", Station := "four_geant", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "alliage_militaire", Nombre := 2}, ingredient{Id := "acier_composite", Nombre := 1}}}
    techno{Niveau := 60, Points := 6, Id := "leurre_holographique", Nom := "Leurre", Station := "chaine_d_assemblage_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 20}, ingredient{Id := "ordinateur", Nombre := 3}, ingredient{Id := "verre", Nombre := 5}}, Special := true}
    techno{Niveau := 61, Points := 4, Id := "tourelle_lance_missiles", Nom := "Tourelle lance-missiles", Station := "chaine_d_armement_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 100}, ingredient{Id := "circuit_avance", Nombre := 20}, ingredient{Id := "ciment", Nombre := 50}, ingredient{Id := "clou", Nombre := 20}}}
    techno{Niveau := 61, Points := 5, Id := "tourelle_givrante", Nom := "Tourelle givrante", Station := "chaine_d_armement_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_magnetique", Nombre := 40}, ingredient{Id := "givre_vif", Nombre := 20}, ingredient{Id := "ordinateur", Nombre := 1}}}
    techno{Niveau := 61, Points := 3, Id := "arc_de_pointe", Nom := "Arc instable", Station := "chaine_d_armement_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "acier_composite", Nombre := 40}, ingredient{Id := "fibre_de_carbone", Nombre := 25}}}
    techno{Niveau := 61, Points := 5, Id := "lance_grenades", Nom := "Lance-grenades", Station := "chaine_d_armement_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_magnetique", Nombre := 75}, ingredient{Id := "acier_composite", Nombre := 40}, ingredient{Id := "fibre_de_carbone", Nombre := 15}}}
    techno{Niveau := 61, Points := 3, Id := "grande_potion_de_bouclier", Nom := "Jus Slurp", Station := "table_de_soins_electrique", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "eau", Nombre := 6}, ingredient{Id := "spore_lumineuse", Nombre := 2}, ingredient{Id := "solvant", Nombre := 1}}}
    techno{Niveau := 62, Points := 5, Id := "robot_de_reparation", Nom := "Robot de réparation", Station := "chaine_d_assemblage_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "acier_composite", Nombre := 30}, ingredient{Id := "moteur_electrique", Nombre := 2}, ingredient{Id := "ordinateur", Nombre := 2}}}
    techno{Niveau := 62, Points := 5, Id := "fusil_laser", Nom := "Fusil à impulsions", Station := "chaine_d_armement_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_magnetique", Nombre := 50}, ingredient{Id := "acier_composite", Nombre := 40}, ingredient{Id := "batterie_haute_capacite", Nombre := 5}, ingredient{Id := "ordinateur", Nombre := 3}}}
    techno{Niveau := 62, Points := 5, Id := "fusil_cryogenique", Nom := "Fusil silencieux cryogénique", Station := "chaine_d_armement_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "acier_composite", Nombre := 40}, ingredient{Id := "givre_vif", Nombre := 30}, ingredient{Id := "ordinateur", Nombre := 2}}}
    techno{Niveau := 62, Points := 4, Id := "decoupeuse_a_plasma", Nom := "Découpeuse à plasma", Station := "chaine_d_assemblage_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_magnetique", Nombre := 50}, ingredient{Id := "acier_composite", Nombre := 50}, ingredient{Id := "batterie_haute_capacite", Nombre := 20}, ingredient{Id := "ordinateur", Nombre := 4}}}
    techno{Niveau := 62, Points := 4, Id := "lance_flammes_de_capot", Nom := "Lance-flammes de capot", Station := "garage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "acier_composite", Nombre := 30}, ingredient{Id := "carburant_lourd", Nombre := 5}}}
    techno{Niveau := 63, Points := 5, Id := "mitrailleuse_rotative", Nom := "Minigun", Station := "chaine_d_armement_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "canon_lourd", Nombre := 1}, ingredient{Id := "lingot_magnetique", Nombre := 80}, ingredient{Id := "acier_composite", Nombre := 40}, ingredient{Id := "fibre_de_carbone", Nombre := 40}}}
    techno{Niveau := 63, Points := 5, Id := "lance_mines", Nom := "Lance-grenades de proximité", Station := "chaine_d_armement_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "canon_lourd", Nombre := 1}, ingredient{Id := "lingot_militaire", Nombre := 40}, ingredient{Id := "polymere", Nombre := 10}}}
    techno{Niveau := 63, Points := 3, Id := "aimant_de_recolte", Nom := "Aimant de récolte", Station := "chaine_d_assemblage_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_magnetique", Nombre := 30}, ingredient{Id := "batterie_haute_capacite", Nombre := 5}, ingredient{Id := "ordinateur", Nombre := 1}}}
    techno{Niveau := 63, Points := 3, Id := "detecteur_de_metaux", Nom := "Détecteur de métaux", Station := "chaine_d_assemblage_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "acier_composite", Nombre := 30}, ingredient{Id := "ordinateur", Nombre := 4}}}
    techno{Niveau := 63, Points := 5, Id := "tactique", Nom := "Tenue tactique", Station := "chaine_d_assemblage_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 105}, ingredient{Id := "acier_composite", Nombre := 35}, ingredient{Id := "tissu_renforce", Nombre := 10}, ingredient{Id := "caoutchouc", Nombre := 5}}}
    techno{Niveau := 64, Points := 4, Id := "coffre_blinde", Nom := "Coffre blindé", Station := "four_geant", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 20}, ingredient{Id := "fibre_de_carbone", Nombre := 20}, ingredient{Id := "ordinateur", Nombre := 2}}}
    techno{Niveau := 64, Points := 5, Id := "tourelle_mitrailleuse", Nom := "Tourelle mitrailleuse", Station := "chaine_d_armement_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "canon_lourd", Nombre := 1}, ingredient{Id := "lingot_militaire", Nombre := 40}, ingredient{Id := "moteur_electrique", Nombre := 2}}}
    techno{Niveau := 64, Points := 5, Id := "fusil_anti_blindage", Nom := "Fusil de précision lourd", Station := "chaine_d_armement_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "canon_lourd", Nombre := 1}, ingredient{Id := "lingot_magnetique", Nombre := 50}, ingredient{Id := "acier_composite", Nombre := 30}}}
    techno{Niveau := 64, Points := 2, Id := "ration_militaire", Nom := "Banane des dieux", Station := "cuisiniere_electrique", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "graine", Nombre := 6}, ingredient{Id := "spore_lumineuse", Nombre := 3}, ingredient{Id := "eau", Nombre := 2}}}
    techno{Niveau := 64, Points := 3, Id := "noyau_thermique", Nom := "Noyau thermique", Station := "four_geant", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "charbon", Nombre := 8}, ingredient{Id := "carburant_lourd", Nombre := 2}, ingredient{Id := "lingot_militaire", Nombre := 2}}}
    techno{Niveau := 65, Points := 5, Id := "etabli_de_pointe", Nom := "Établi de pointe", Station := "chaine_d_assemblage_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 50}, ingredient{Id := "ordinateur", Nombre := 10}, ingredient{Id := "batterie_haute_capacite", Nombre := 10}}}
    techno{Niveau := 65, Points := 2, Id := "ecran_geant", Nom := "Écran géant", Station := "chaine_d_assemblage_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "acier_composite", Nombre := 20}, ingredient{Id := "verre", Nombre := 10}, ingredient{Id := "ordinateur", Nombre := 1}}}
    techno{Niveau := 65, Points := 5, Id := "arbalete_magnetique", Nom := "Arbalète magnétique", Station := "chaine_d_armement_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 30}, ingredient{Id := "lingot_magnetique", Nombre := 20}, ingredient{Id := "ordinateur", Nombre := 2}}}
    techno{Niveau := 65, Points := 5, Id := "fusil_a_impulsion", Nom := "Fusil d'assaut à rafales", Station := "chaine_d_armement_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 50}, ingredient{Id := "batterie_haute_capacite", Nombre := 4}, ingredient{Id := "ordinateur", Nombre := 3}}}
    techno{Niveau := 65, Points := 4, Id := "sac_geant", Nom := "Sac géant", Station := "chaine_d_assemblage_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "tissu_renforce", Nombre := 20}, ingredient{Id := "cuir", Nombre := 40}, ingredient{Id := "fibre_de_carbone", Nombre := 20}}}
    techno{Niveau := 65, Points := 7, Id := "cape_optique", Nom := "Gantelets de camouflage", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 20}, ingredient{Id := "tissu_renforce", Nombre := 10}, ingredient{Id := "ordinateur", Nombre := 5}}, Special := true}
    techno{Niveau := 66, Points := 5, Id := "tourelle_lourde", Nom := "Tourelle lourde", Station := "chaine_d_armement_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "canon_lourd", Nombre := 1}, ingredient{Id := "lingot_militaire", Nombre := 40}, ingredient{Id := "ordinateur", Nombre := 2}}}
    techno{Niveau := 66, Points := 5, Id := "fouet_electrique", Nom := "Chaînes électriques", Station := "chaine_d_armement_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 20}, ingredient{Id := "nerf_electrique", Nombre := 10}, ingredient{Id := "batterie_haute_capacite", Nombre := 3}}}
    techno{Niveau := 66, Points := 5, Id := "mitraillette_laser", Nom := "Mitraillette compacte", Station := "chaine_d_armement_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 50}, ingredient{Id := "batterie_haute_capacite", Nombre := 5}, ingredient{Id := "ordinateur", Nombre := 3}}}
    techno{Niveau := 66, Points := 5, Id := "bouclier_militaire", Nom := "Bouclier militaire", Station := "chaine_d_assemblage_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 50}, ingredient{Id := "noyau_thermique", Nombre := 5}}}
    techno{Niveau := 66, Points := 5, Id := "blinde", Nom := "Blindé", Station := "garage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "roue", Nombre := 6}, ingredient{Id := "chassis_lourd", Nombre := 2}, ingredient{Id := "moteur_puissant", Nombre := 2}, ingredient{Id := "lingot_militaire", Nombre := 60}}}
    techno{Niveau := 67, Points := 5, Id := "barricade_blindee", Nom := "Barricade blindée", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 10}, ingredient{Id := "ciment", Nombre := 5}}}
    techno{Niveau := 67, Points := 3, Id := "mine_a_fragmentation", Nom := "Mine à fragmentation", Station := "chaine_d_armement_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 5}, ingredient{Id := "clou", Nombre := 20}, ingredient{Id := "explosif", Nombre := 2}}}
    techno{Niveau := 67, Points := 5, Id := "marteau_a_impact", Nom := "Marteau à impact", Station := "chaine_d_armement_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 40}, ingredient{Id := "noyau_thermique", Nombre := 2}}}
    techno{Niveau := 67, Points := 4, Id := "grenade_tesla", Nom := "Grenade surcharge", Station := "chaine_d_armement_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 2}, ingredient{Id := "nerf_electrique", Nombre := 3}, ingredient{Id := "batterie_haute_capacite", Nombre := 1}}}
    techno{Niveau := 67, Points := 5, Id := "construction_en_blinde", Nom := "Construction en blindé", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 2}, ingredient{Id := "ciment", Nombre := 1}}}
    techno{Niveau := 68, Points := 5, Id := "extracteur_profond", Nom := "Extracteur profond", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 60}, ingredient{Id := "moteur_electrique", Nombre := 4}, ingredient{Id := "noyau_thermique", Nombre := 2}}}
    techno{Niveau := 68, Points := 5, Id := "drone_de_surveillance", Nom := "Drone de surveillance", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 30}, ingredient{Id := "moteur_electrique", Nombre := 1}, ingredient{Id := "ordinateur", Nombre := 2}}}
    techno{Niveau := 68, Points := 5, Id := "lance_thermique", Nom := "Lame thermique", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 35}, ingredient{Id := "noyau_thermique", Nombre := 3}}}
    techno{Niveau := 68, Points := 5, Id := "fusil_a_pompe_a_energie", Nom := "Fusil à pompe de combat", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 80}, ingredient{Id := "noyau_thermique", Nombre := 5}, ingredient{Id := "ordinateur", Nombre := 8}}}
    techno{Niveau := 68, Points := 5, Id := "moto_blindee", Nom := "Moto blindée", Station := "garage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "roue", Nombre := 2}, ingredient{Id := "chassis_leger", Nombre := 1}, ingredient{Id := "moteur_puissant", Nombre := 1}, ingredient{Id := "lingot_militaire", Nombre := 30}}}
    techno{Niveau := 69, Points := 2, Id := "piscine", Nom := "Piscine", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "ciment", Nombre := 50}, ingredient{Id := "eau", Nombre := 30}, ingredient{Id := "verre", Nombre := 10}}}
    techno{Niveau := 69, Points := 5, Id := "lance_roquettes", Nom := "Lance-roquettes", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "canon_lourd", Nombre := 1}, ingredient{Id := "lingot_militaire", Nombre := 60}, ingredient{Id := "fibre_de_carbone", Nombre := 25}, ingredient{Id := "ordinateur", Nombre := 5}}}
    techno{Niveau := 69, Points := 5, Id := "canon_sonore", Nom := "Lance-ondes de choc", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 50}, ingredient{Id := "ordinateur", Nombre := 5}, ingredient{Id := "batterie_haute_capacite", Nombre := 5}}}
    techno{Niveau := 69, Points := 5, Id := "scanner", Nom := "Scanner", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 20}, ingredient{Id := "ordinateur", Nombre := 2}, ingredient{Id := "batterie_haute_capacite", Nombre := 1}}}
    techno{Niveau := 69, Points := 4, Id := "defibrillateur", Nom := "Défibrillateur", Station := "table_de_soins_electrique", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 10}, ingredient{Id := "batterie_haute_capacite", Nombre := 2}, ingredient{Id := "ordinateur", Nombre := 1}}}
    techno{Niveau := 70, Points := 6, Id := "mitrailleuse_laser", Nom := "Minigun à énergie", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "canon_lourd", Nombre := 1}, ingredient{Id := "lingot_militaire", Nombre := 60}, ingredient{Id := "noyau_thermique", Nombre := 3}, ingredient{Id := "ordinateur", Nombre := 5}}}
    techno{Niveau := 70, Points := 3, Id := "grenade_a_impulsion", Nom := "Grenade à impulsion", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 2}, ingredient{Id := "batterie_haute_capacite", Nombre := 1}, ingredient{Id := "poudre", Nombre := 1}}}
    techno{Niveau := 70, Points := 7, Id := "autogire", Nom := "Autogire", Station := "garage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "moteur_puissant", Nombre := 2}, ingredient{Id := "lingot_militaire", Nombre := 40}, ingredient{Id := "fibre_de_carbone", Nombre := 10}}}
    techno{Niveau := 70, Points := 3, Id := "lingot_irradie", Nom := "Lingot irradié", Station := "four_geant", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "cristal_toxique", Nombre := 2}, ingredient{Id := "lingot_militaire", Nombre := 1}}}
    techno{Niveau := 70, Points := 8, Id := "drone_de_combat", Nom := "Drone de combat", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_irradie", Nombre := 30}, ingredient{Id := "moteur_electrique", Nombre := 2}, ingredient{Id := "ordinateur", Nombre := 4}}, Special := true}
    techno{Niveau := 70, Points := 5, Id := "filtrante", Nom := "Tenue filtrante", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 75}, ingredient{Id := "filtre", Nombre := 10}, ingredient{Id := "tissu_renforce", Nombre := 10}, ingredient{Id := "caoutchouc", Nombre := 5}}}
    techno{Niveau := 71, Points := 5, Id := "centre_de_commande", Nom := "Centre de commande", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 40}, ingredient{Id := "ordinateur", Nombre := 6}}}
    techno{Niveau := 71, Points := 6, Id := "canon_electromagnetique", Nom := "Fusil à rail", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "canon_lourd", Nombre := 1}, ingredient{Id := "lingot_militaire", Nombre := 70}, ingredient{Id := "batterie_haute_capacite", Nombre := 10}, ingredient{Id := "ordinateur", Nombre := 5}}}
    techno{Niveau := 71, Points := 4, Id := "grenade_toxique", Nom := "Bombe puante", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "cristal_toxique", Nombre := 2}, ingredient{Id := "poudre", Nombre := 2}}}
    techno{Niveau := 71, Points := 5, Id := "planeur_a_reaction", Nom := "Ailes d'Icare", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 30}, ingredient{Id := "fibre_de_carbone", Nombre := 10}, ingredient{Id := "carburant_lourd", Nombre := 5}}}
    techno{Niveau := 71, Points := 5, Id := "sac_militaire", Nom := "Sac militaire", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 20}, ingredient{Id := "tissu_renforce", Nombre := 30}}}
    techno{Niveau := 72, Points := 5, Id := "portail_militaire", Nom := "Portail militaire", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 30}, ingredient{Id := "moteur_electrique", Nombre := 2}}}
    techno{Niveau := 72, Points := 6, Id := "nid_de_drones", Nom := "Nid de drones", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 50}, ingredient{Id := "moteur_electrique", Nombre := 4}, ingredient{Id := "ordinateur", Nombre := 6}}}
    techno{Niveau := 72, Points := 6, Id := "arc_a_energie", Nom := "Arc explosif", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_irradie", Nombre := 40}, ingredient{Id := "lentille", Nombre := 1}, ingredient{Id := "fibre_de_carbone", Nombre := 20}}}
    techno{Niveau := 72, Points := 5, Id := "canon_tesla", Nom := "Canon tesla", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 60}, ingredient{Id := "batterie_haute_capacite", Nombre := 15}, ingredient{Id := "nerf_electrique", Nombre := 20}}}
    techno{Niveau := 72, Points := 3, Id := "lentille", Nom := "Lentille", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "verre", Nombre := 4}, ingredient{Id := "cristal_toxique", Nombre := 2}}}
    techno{Niveau := 73, Points := 6, Id := "tourelle_tesla", Nom := "Tourelle tesla", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 50}, ingredient{Id := "batterie_haute_capacite", Nombre := 15}, ingredient{Id := "ordinateur", Nombre := 2}}}
    techno{Niveau := 73, Points := 6, Id := "fusil_d_assaut_lourd", Nom := "Fusil d'assaut lourd", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_irradie", Nombre := 60}, ingredient{Id := "fibre_de_carbone", Nombre := 40}, ingredient{Id := "ordinateur", Nombre := 4}}}
    techno{Niveau := 73, Points := 8, Id := "char_d_assaut", Nom := "Char d'assaut", Station := "garage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "chenille", Nombre := 2}, ingredient{Id := "chassis_lourd", Nombre := 3}, ingredient{Id := "moteur_puissant", Nombre := 3}, ingredient{Id := "canon_lourd", Nombre := 2}, ingredient{Id := "lingot_militaire", Nombre := 60}}}
    techno{Niveau := 73, Points := 5, Id := "lance_roquettes_de_toit", Nom := "Lance-roquettes de toit", Station := "garage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "canon_lourd", Nombre := 1}, ingredient{Id := "lingot_militaire", Nombre := 30}, ingredient{Id := "ordinateur", Nombre := 2}}}
    techno{Niveau := 73, Points := 3, Id := "puce_ia", Nom := "Puce IA", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_irradie", Nombre := 4}, ingredient{Id := "ordinateur", Nombre := 2}, ingredient{Id := "noyau_thermique", Nombre := 1}}}
    techno{Niveau := 74, Points := 5, Id := "gantelets_thermiques", Nom := "Gantelets thermiques", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 30}, ingredient{Id := "noyau_thermique", Nombre := 4}}}
    techno{Niveau := 74, Points := 4, Id := "grenade_a_implosion", Nom := "Grenade à onde de choc", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_militaire", Nombre := 3}, ingredient{Id := "noyau_thermique", Nombre := 1}}}
    techno{Niveau := 74, Points := 5, Id := "extracteur_portatif", Nom := "Extracteur portatif", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_irradie", Nombre := 40}, ingredient{Id := "puce_ia", Nombre := 2}}}
    techno{Niveau := 74, Points := 3, Id := "pilule_antitoxique", Nom := "Herbes", Station := "table_de_soins_electrique", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "fibre", Nombre := 6}, ingredient{Id := "cristal_toxique", Nombre := 2}, ingredient{Id := "filtre", Nombre := 1}}}
    techno{Niveau := 74, Points := 8, Id := "forteresse_roulante", Nom := "Forteresse roulante", Station := "garage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "chenille", Nombre := 4}, ingredient{Id := "chassis_lourd", Nombre := 4}, ingredient{Id := "moteur_puissant", Nombre := 4}, ingredient{Id := "lingot_irradie", Nombre := 60}, ingredient{Id := "puce_ia", Nombre := 4}}}
    techno{Niveau := 75, Points := 5, Id := "coffre_quantique", Nom := "Coffre quantique", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_irradie", Nombre := 40}, ingredient{Id := "puce_ia", Nombre := 4}}}
    techno{Niveau := 75, Points := 5, Id := "mur_laser", Nom := "Mur laser", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_irradie", Nombre := 30}, ingredient{Id := "lentille", Nombre := 3}}}
    techno{Niveau := 75, Points := 6, Id := "hache_a_plasma", Nom := "Faux à plasma", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_irradie", Nombre := 45}, ingredient{Id := "puce_ia", Nombre := 2}}}
    techno{Niveau := 75, Points := 6, Id := "pistolet_a_plasma", Nom := "Pistolet à rayon", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_irradie", Nombre := 35}, ingredient{Id := "puce_ia", Nombre := 2}}}
    techno{Niveau := 75, Points := 6, Id := "bouclier_ultime", Nom := "Bouclier ultime", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_irradie", Nombre := 30}, ingredient{Id := "puce_ia", Nombre := 5}}}
    techno{Niveau := 75, Points := 9, Id := "tenue_vivante", Nom := "Tenue vivante", Station := "laboratoire", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "os_durci", Nombre := 90}, ingredient{Id := "nerf_electrique", Nombre := 40}, ingredient{Id := "acide", Nombre := 10}, ingredient{Id := "noyau_de_boss", Nombre := 1}}, Special := true}
    techno{Niveau := 76, Points := 4, Id := "infirmerie_de_pointe", Nom := "Infirmerie de pointe", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_irradie", Nombre := 50}, ingredient{Id := "ordinateur", Nombre := 10}, ingredient{Id := "filtre", Nombre := 10}}}
    techno{Niveau := 76, Points := 4, Id := "mine_a_plasma", Nom := "Mine à plasma", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_irradie", Nombre := 5}, ingredient{Id := "noyau_thermique", Nombre := 1}}}
    techno{Niveau := 76, Points := 5, Id := "porte_a_energie", Nom := "Porte à énergie", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_irradie", Nombre := 30}, ingredient{Id := "lentille", Nombre := 1}, ingredient{Id := "puce_ia", Nombre := 1}}}
    techno{Niveau := 76, Points := 6, Id := "lame_a_energie", Nom := "Lame de l'infini", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_irradie", Nombre := 50}, ingredient{Id := "batterie_haute_capacite", Nombre := 30}, ingredient{Id := "puce_ia", Nombre := 3}}}
    techno{Niveau := 76, Points := 4, Id := "disque_a_energie", Nom := "Grenade rebondissante", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_irradie", Nombre := 10}, ingredient{Id := "lentille", Nombre := 1}}}
    techno{Niveau := 77, Points := 8, Id := "generateur_a_noyau", Nom := "Générateur à noyau", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_irradie", Nombre := 60}, ingredient{Id := "noyau_de_boss", Nombre := 3}, ingredient{Id := "puce_ia", Nombre := 5}}}
    techno{Niveau := 77, Points := 5, Id := "barricade_irradiee", Nom := "Barricade irradiée", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_irradie", Nombre := 15}, ingredient{Id := "ciment", Nombre := 10}}}
    techno{Niveau := 77, Points := 7, Id := "tourelle_laser", Nom := "Tourelle laser", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_irradie", Nombre := 50}, ingredient{Id := "lentille", Nombre := 4}, ingredient{Id := "puce_ia", Nombre := 4}}}
    techno{Niveau := 77, Points := 7, Id := "fusil_de_precision_a_plasma", Nom := "Fusil à rail à plasma", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_irradie", Nombre := 70}, ingredient{Id := "lentille", Nombre := 4}, ingredient{Id := "puce_ia", Nombre := 6}}}
    techno{Niveau := 77, Points := 7, Id := "lance_drones", Nom := "Lance-drones", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_irradie", Nombre := 60}, ingredient{Id := "moteur_electrique", Nombre := 3}, ingredient{Id := "puce_ia", Nombre := 5}}}
    techno{Niveau := 78, Points := 7, Id := "duplicateur", Nom := "Duplicateur", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_irradie", Nombre := 60}, ingredient{Id := "puce_ia", Nombre := 8}, ingredient{Id := "noyau_thermique", Nombre := 4}}}
    techno{Niveau := 78, Points := 8, Id := "champ_de_force", Nom := "Champ de force", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_irradie", Nombre := 80}, ingredient{Id := "lentille", Nombre := 6}, ingredient{Id := "puce_ia", Nombre := 6}}}
    techno{Niveau := 78, Points := 7, Id := "fusil_a_pompe_a_plasma", Nom := "Fusil à pompe à charge", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_irradie", Nombre := 70}, ingredient{Id := "noyau_thermique", Nombre := 4}, ingredient{Id := "puce_ia", Nombre := 4}}}
    techno{Niveau := 78, Points := 7, Id := "balise_de_frappe", Nom := "Frappe aérienne", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_irradie", Nombre := 5}, ingredient{Id := "puce_ia", Nombre := 1}, ingredient{Id := "explosif", Nombre := 2}}}
    techno{Niveau := 78, Points := 5, Id := "bouclier_de_vehicule", Nom := "Bouclier de véhicule", Station := "garage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_irradie", Nombre := 30}, ingredient{Id := "puce_ia", Nombre := 2}}}
    techno{Niveau := 79, Points := 4, Id := "ferme_automatique", Nom := "Ferme automatique", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_irradie", Nombre := 40}, ingredient{Id := "graine", Nombre := 20}, ingredient{Id := "puce_ia", Nombre := 4}}}
    techno{Niveau := 79, Points := 7, Id := "double_lame_a_energie", Nom := "Lame électrique", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_irradie", Nombre := 60}, ingredient{Id := "lentille", Nombre := 4}, ingredient{Id := "puce_ia", Nombre := 4}}}
    techno{Niveau := 79, Points := 7, Id := "canon_a_plasma", Nom := "Canon à plasma", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "canon_lourd", Nombre := 1}, ingredient{Id := "lingot_irradie", Nombre := 70}, ingredient{Id := "noyau_thermique", Nombre := 5}, ingredient{Id := "puce_ia", Nombre := 5}}}
    techno{Niveau := 79, Points := 3, Id := "banquet_du_survivant", Nom := "Jarre à gogo", Station := "cuisiniere_electrique", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "eau", Nombre := 8}, ingredient{Id := "spore_lumineuse", Nombre := 6}, ingredient{Id := "solvant", Nombre := 3}, ingredient{Id := "verre", Nombre := 2}}}
    techno{Niveau := 79, Points := 7, Id := "motorisee", Nom := "Tenue motorisée", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_irradie", Nombre := 115}, ingredient{Id := "lentille", Nombre := 2}, ingredient{Id := "puce_ia", Nombre := 5}, ingredient{Id := "moteur_electrique", Nombre := 5}}}
    techno{Niveau := 80, Points := 5, Id := "monument", Nom := "Monument", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "ciment", Nombre := 100}, ingredient{Id := "lingot_irradie", Nombre := 50}, ingredient{Id := "noyau_de_boss", Nombre := 1}}}
    techno{Niveau := 80, Points := 7, Id := "tourelle_a_plasma", Nom := "Tourelle à plasma", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_irradie", Nombre := 70}, ingredient{Id := "noyau_thermique", Nombre := 5}, ingredient{Id := "puce_ia", Nombre := 5}}}
    techno{Niveau := 80, Points := 7, Id := "fusil_a_plasma", Nom := "Fusil à plasma", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_irradie", Nombre := 80}, ingredient{Id := "batterie_haute_capacite", Nombre := 50}, ingredient{Id := "puce_ia", Nombre := 8}}}
    techno{Niveau := 80, Points := 8, Id := "canon_a_gravite", Nom := "Canon à gravité", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_irradie", Nombre := 100}, ingredient{Id := "noyau_thermique", Nombre := 10}, ingredient{Id := "puce_ia", Nombre := 10}}}
    techno{Niveau := 80, Points := 6, Id := "moto_a_energie", Nom := "Moto à énergie", Station := "garage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "roue", Nombre := 2}, ingredient{Id := "chassis_leger", Nombre := 1}, ingredient{Id := "moteur_electrique", Nombre := 4}, ingredient{Id := "lingot_irradie", Nombre := 20}, ingredient{Id := "puce_ia", Nombre := 2}}}
    techno{Niveau := 80, Points := 10, Id := "reacteur_dorsal", Nom := "Réacteur dorsal", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_irradie", Nombre := 60}, ingredient{Id := "noyau_thermique", Nombre := 10}, ingredient{Id := "puce_ia", Nombre := 10}}, Special := true}
    techno{Niveau := 0, Points := 0, Id := "baliste_geante", Nom := "Baliste géante", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 60}, ingredient{Id := "corde", Nombre := 10}, ingredient{Id := "os", Nombre := 10}}}
    techno{Niveau := 0, Points := 0, Id := "grappin", Nom := "Gant-grappin", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "fibre", Nombre := 30}, ingredient{Id := "lingot_de_fer", Nombre := 10}, ingredient{Id := "ressort", Nombre := 2}, ingredient{Id := "engrenage", Nombre := 4}}}
    techno{Niveau := 0, Points := 0, Id := "hydroglisseur", Nom := "Hydroglisseur", Station := "garage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "chassis_leger", Nombre := 1}, ingredient{Id := "moteur_simple", Nombre := 2}, ingredient{Id := "caoutchouc", Nombre := 20}, ingredient{Id := "vase_noire", Nombre := 15}}}
    techno{Niveau := 0, Points := 0, Id := "aimant_geant", Nom := "Aimant géant", Station := "chaine_d_assemblage_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "acier_magnetique", Nombre := 40}, ingredient{Id := "fil_de_cuivre", Nombre := 20}, ingredient{Id := "moteur_electrique", Nombre := 4}, ingredient{Id := "circuit_avance", Nombre := 4}}}
    techno{Niveau := 0, Points := 0, Id := "foreuse_chauffante", Nom := "Foreuse chauffante", Station := "chaine_d_assemblage_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "foreuse", Nombre := 1}, ingredient{Id := "givre_vif", Nombre := 30}, ingredient{Id := "moteur_electrique", Nombre := 4}, ingredient{Id := "acier_composite", Nombre := 20}}}
    techno{Niveau := 0, Points := 0, Id := "canon_a_impulsion", Nom := "Canon à impulsion", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "canon_lourd", Nombre := 1}, ingredient{Id := "lingot_militaire", Nombre := 40}, ingredient{Id := "batterie_haute_capacite", Nombre := 20}, ingredient{Id := "ordinateur", Nombre := 4}}}
    techno{Niveau := 0, Points := 0, Id := "purificateur_d_air", Nom := "Purificateur d'air", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_irradie", Nombre := 40}, ingredient{Id := "filtre", Nombre := 20}, ingredient{Id := "puce_ia", Nombre := 4}, ingredient{Id := "moteur_electrique", Nombre := 4}}}
    techno{Niveau := 0, Points := 0, Id := "arc_du_braconnier", Nom := "Arc du braconnier", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 40}, ingredient{Id := "cuir", Nombre := 10}, ingredient{Id := "corde", Nombre := 6}, ingredient{Id := "os", Nombre := 6}}}
    techno{Niveau := 0, Points := 0, Id := "batte_du_champion", Nom := "Batte du champion", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 30}, ingredient{Id := "cuir", Nombre := 5}}}
    techno{Niveau := 0, Points := 0, Id := "sac_du_livreur", Nom := "Sac du livreur", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "cuir", Nombre := 15}, ingredient{Id := "tissu", Nombre := 10}, ingredient{Id := "corde", Nombre := 4}}}
    techno{Niveau := 0, Points := 0, Id := "hache_du_bourreau", Nom := "Faux du bourreau", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 20}, ingredient{Id := "lingot_de_fer", Nombre := 30}, ingredient{Id := "cuir", Nombre := 5}}}
    techno{Niveau := 0, Points := 0, Id := "bouclier_du_policier", Nom := "Bouclier du policier", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 25}, ingredient{Id := "verre", Nombre := 6}, ingredient{Id := "cuir", Nombre := 5}}}
    techno{Niveau := 0, Points := 0, Id := "revolver_dore", Nom := "Six-coups doré", Station := "atelier_d_armes", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "mecanisme_d_arme", Nombre := 1}, ingredient{Id := "lingot_de_fer", Nombre := 30}, ingredient{Id := "huile", Nombre := 5}}}
    techno{Niveau := 0, Points := 0, Id := "tromblon_du_pirate", Nom := "Fusil à pompe du pirate", Station := "atelier_d_armes", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "canon", Nombre := 2}, ingredient{Id := "lingot_de_fer", Nombre := 30}, ingredient{Id := "vase_noire", Nombre := 10}}}
    techno{Niveau := 0, Points := 0, Id := "moto_du_fantome", Nom := "Moto du fantôme", Station := "garage", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "roue", Nombre := 2}, ingredient{Id := "chassis_leger", Nombre := 1}, ingredient{Id := "moteur_simple", Nombre := 2}, ingredient{Id := "spore_lumineuse", Nombre := 10}}}
    techno{Niveau := 0, Points := 0, Id := "harpon_du_capitaine", Nom := "Lance-harpon du capitaine", Station := "chaine_d_armement", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_d_acier", Nombre := 40}, ingredient{Id := "acier_magnetique", Nombre := 20}, ingredient{Id := "corde", Nombre := 5}}}
    techno{Niveau := 0, Points := 0, Id := "katana_rouge", Nom := "Katana rouge", Station := "chaine_d_armement", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_magnetique", Nombre := 40}, ingredient{Id := "tissu_renforce", Nombre := 10}}}
    techno{Niveau := 0, Points := 0, Id := "fusil_des_glaces", Nom := "Fusil silencieux des glaces", Station := "chaine_d_armement_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_magnetique", Nombre := 40}, ingredient{Id := "givre_vif", Nombre := 30}, ingredient{Id := "ordinateur", Nombre := 1}}}
    techno{Niveau := 0, Points := 0, Id := "mitrailleuse_du_bunker", Nom := "Minigun du bunker", Station := "chaine_d_armement_ii", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "canon_lourd", Nombre := 1}, ingredient{Id := "lingot_militaire", Nombre := 60}, ingredient{Id := "moteur_electrique", Nombre := 2}}}
    techno{Niveau := 0, Points := 0, Id := "lance_roquettes_triple", Nom := "Lance-roquettes quadruple", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "canon_lourd", Nombre := 1}, ingredient{Id := "lingot_militaire", Nombre := 80}, ingredient{Id := "ordinateur", Nombre := 5}}}
    techno{Niveau := 0, Points := 0, Id := "faux_du_patient_zero", Nom := "Faux du patient zéro", Station := "etabli_de_pointe", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_irradie", Nombre := 60}, ingredient{Id := "os_durci", Nombre := 20}, ingredient{Id := "noyau_de_boss", Nombre := 1}}}

NomObjet(Id:string)<transacts>:string =
    if (Nom := NomsObjets[Id]) then Nom else Id

NomsObjets:[string]string = map:
    "bois" => "Bois"
    "pierre" => "Pierre"
    "fibre" => "Fibre"
    "viande" => "Viande"
    "os" => "Os"
    "tissu" => "Tissu"
    "cuir" => "Cuir"
    "ferraille" => "Ferraille"
    "charbon" => "Charbon"
    "cuivre" => "Cuivre"
    "soufre" => "Soufre"
    "plastique" => "Plastique"
    "verre" => "Verre"
    "caoutchouc" => "Caoutchouc"
    "eau" => "Eau"
    "graine" => "Graine"
    "legume" => "Légume"
    "conserve" => "Conserve"
    "cle_usb" => "Clé USB"
    "batterie" => "Batterie"
    "ressort" => "Ressort"
    "tuyau" => "Tuyau"
    "huile" => "Huile"
    "acide" => "Acide"
    "spore_lumineuse" => "Spore lumineuse"
    "noyau_de_boss" => "Noyau de boss"
    "os_durci" => "Os durci"
    "nerf_electrique" => "Nerf électrique"
    "vase_noire" => "Vase noire"
    "acier_magnetique" => "Acier magnétique"
    "petrole_brut" => "Pétrole brut"
    "givre_vif" => "Givre vif"
    "alliage_militaire" => "Alliage militaire"
    "cristal_toxique" => "Cristal toxique"
    "etabli" => "Établi"
    "porte_en_bois" => "Porte en bois"
    "batte" => "Marteau en bois"
    "gland" => "Gland"
    "construction_en_bois" => "Construction en bois"
    "feu_de_camp" => "Feu de camp"
    "toit_en_bois" => "Toit en bois"
    "couteau_en_silex" => "Épée en silex"
    "fronde" => "Briques à lancer"
    "torche" => "Torche"
    "coffre_en_bois" => "Coffre en bois"
    "lance_en_pierre" => "Épée en pierre"
    "arc" => "Arc de fortune"
    "legumes_grilles" => "Maïs grillé"
    "viande_grillee" => "Viande grillée"
    "lit" => "Lit"
    "gourde" => "Gourde"
    "bandage" => "Bandage"
    "corde" => "Corde"
    "recuperation" => "Tenue récupération"
    "potager" => "Potager"
    "massue_en_os" => "Marteau en os"
    "noix_de_coco" => "Noix de coco"
    "hachette_de_lancer" => "Morceau de charbon"
    "bouclier_de_cuir" => "Bouclier de cuir"
    "boomerang" => "Boomerang"
    "torche_murale" => "Torche murale"
    "sarbacane" => "Dards empoisonnés"
    "javelot" => "Feux d'artifice"
    "corde_d_escalade" => "Grappin"
    "soupe" => "Soupe au chou"
    "camp_de_bucherons" => "Camp de bûcherons"
    "carriere_de_pierre" => "Carrière de pierre"
    "pics_en_bois" => "Pics en bois"
    "bolas" => "Grenade flash"
    "parachute" => "Parachute"
    "collecteur_d_eau" => "Collecteur d'eau"
    "sacs_de_sable" => "Sacs de sable"
    "lance_en_os" => "Épée en os"
    "planche_de_surf" => "Planche de surf"
    "fleche_enflammee" => "Flèche enflammée"
    "cloche_d_alarme" => "Cloche d'alarme"
    "barricade_en_bois" => "Barricade en bois"
    "douve_de_pieux" => "Douve de pieux"
    "fleche_acide" => "Flèche acide"
    "chasseur" => "Tenue chasseur"
    "forge" => "Forge"
    "canape" => "Canapé"
    "petit_sac" => "Petit sac"
    "charrette" => "Charrette"
    "lingot_de_fer" => "Lingot de fer"
    "cor_de_guerre" => "Caisson de basses"
    "etabli_renforce" => "Établi renforcé"
    "batte_cloutee" => "Marteau clouté"
    "bombe_buisson" => "Bombe buisson"
    "clou" => "Clou"
    "planche" => "Planche"
    "table_de_soins" => "Table de soins"
    "barbeles" => "Barbelés"
    "poings_cloutes" => "Épée dentelée"
    "bombe_boogie" => "Bombe boogie"
    "roue" => "Roue"
    "broyeur" => "Broyeur"
    "tour_de_guet" => "Tour de guet"
    "machette" => "Épée en fer"
    "antidote" => "Antidote"
    "caddie" => "Caddie"
    "coffre_en_metal" => "Coffre en métal"
    "piege_a_ours" => "Piège à ours"
    "arbalete" => "Arbalète"
    "arc_long" => "Arc primitif"
    "motard" => "Tenue motard"
    "chausse_trappes" => "Chausse-trappes"
    "faux" => "Faux"
    "arc_triple" => "Arc mécanique"
    "boussole" => "Boussole"
    "engrenage" => "Engrenage"
    "bottes_a_ressort" => "Bottes à ressort"
    "socle_a_trophee" => "Socle à trophée"
    "filet_tombant" => "Filet tombant"
    "lance_en_metal" => "Épée longue"
    "bouclier_de_fer" => "Bouclier de fer"
    "ciment" => "Ciment"
    "fleau_d_armes" => "Marteau de guerre"
    "couteaux_de_lancer" => "Canette rouillée"
    "petite_potion_de_bouclier" => "Petite potion de bouclier"
    "construction_en_pierre" => "Construction en pierre"
    "pompier" => "Tenue pompier"
    "marmite" => "Marmite"
    "atelier_d_armes" => "Atelier d'armes"
    "hache_de_pompier" => "Faux lourde"
    "leurre_sonore" => "Boombox"
    "crochets" => "Crochets"
    "barricade_en_pierre" => "Barricade en pierre"
    "catapulte" => "Catapulte"
    "epee_courte" => "Épée courte"
    "cocktail_incendiaire" => "Bocal de lucioles"
    "cape_de_camouflage" => "Cape de camouflage"
    "fosse" => "Fosse"
    "arbalete_fixe" => "Arbalète fixe"
    "ragout" => "Poulet rôti"
    "canon" => "Canon"
    "poudre" => "Poudre"
    "canon_a_joueurs" => "Canon à joueurs"
    "table_de_cartes" => "Table de cartes"
    "chaudron_d_huile" => "Chaudron d'huile"
    "porte_en_pierre" => "Porte en pierre"
    "arbalete_a_repetition" => "Arbalète à répétition"
    "planeur" => "Planeur"
    "garage" => "Garage"
    "hallebarde" => "Faux de guerre"
    "jumelles" => "Jumelles"
    "trousse_de_soin" => "Kit de soins"
    "mecanisme_d_arme" => "Mécanisme d'arme"
    "mousquet" => "Fusil de chasse rouillé"
    "pain" => "Banane"
    "moteur_simple" => "Moteur simple"
    "chassis_leger" => "Châssis léger"
    "cotte_de_mailles" => "Tenue cotte de mailles"
    "tromblon" => "Fusil à pompe rouillé"
    "bombe_a_clous" => "Dynamite"
    "sac_moyen" => "Sac moyen"
    "barre_energetique" => "Piment"
    "moto" => "Moto"
    "mine_de_ferraille" => "Mine de ferraille"
    "fumigene" => "Grenade fumigène"
    "grenade" => "Grenade"
    "quad" => "Quad"
    "etui_supplementaire" => "Étui supplémentaire"
    "renforcee" => "Tenue renforcée"
    "laboratoire" => "Laboratoire"
    "infirmerie" => "Infirmerie"
    "pistolet_bricole" => "Pistolet usé"
    "effet_feu" => "Effet feu"
    "explosif" => "Explosif"
    "pots_de_peinture" => "Pots de peinture"
    "pistolet_a_silex" => "Pistolet à silex"
    "bouclier_renforce" => "Bouclier renforcé"
    "coffre_supplementaire" => "Coffre supplémentaire"
    "fil_de_cuivre" => "Fil de cuivre"
    "generateur_a_manivelle" => "Générateur à manivelle"
    "canon_de_rempart" => "Canon de rempart"
    "epee_a_deux_mains" => "Grande faux"
    "fusil_de_chasse" => "Fusil de chasse"
    "voiture" => "Voiture"
    "generateur_a_essence" => "Générateur à essence"
    "bon_lit" => "Bon lit"
    "lampe" => "Lampe"
    "mitraillette_bricolee" => "Mitraillette bricolée"
    "viseur" => "Viseur"
    "pompe_a_eau" => "Pompe à eau"
    "pistolet" => "Pistolet"
    "effet_electricite" => "Effet électricité"
    "lampe_frontale" => "Lampe frontale"
    "barque_a_moteur" => "Barque à moteur"
    "gant_electrique" => "Gant électrique"
    "armurerie" => "Armurerie"
    "matraque_electrique" => "Marteau électrique"
    "projecteurs_de_toit" => "Projecteurs de toit"
    "carte_mere" => "Carte mère"
    "isolante" => "Tenue isolante"
    "chaine_d_assemblage" => "Chaîne d'assemblage"
    "radio" => "Radio"
    "tourelle_automatique_niv_1" => "Tourelle automatique niv. 1"
    "fusil_a_pompe_bricole" => "Fusil à pompe bricolé"
    "grenade_electrique" => "Grenade IEM"
    "lits_superposes" => "Lits superposés"
    "cloueuse" => "Pistolet silencieux"
    "fusil_d_assaut_bricole" => "Fusil d'assaut bricolé"
    "side_car" => "Side-car"
    "construction_en_metal" => "Construction en métal"
    "generateur_a_charbon" => "Générateur à charbon"
    "barricade_en_metal" => "Barricade en métal"
    "mine" => "Mine"
    "grand_chargeur" => "Grand chargeur"
    "effet_acide" => "Effet acide"
    "forge_a_acier" => "Forge à acier"
    "masse" => "Masse"
    "batte_electrique" => "Batte électrique"
    "polymere" => "Polymère"
    "lingot_d_acier" => "Lingot d'acier"
    "scie_en_os" => "Tronçonneuse en os"
    "salle_d_entrainement" => "Salle d'entraînement"
    "barbeles_electriques" => "Barbelés électriques"
    "porte_en_metal" => "Porte en métal"
    "talkie_walkie" => "Talkie-walkie"
    "potion_de_bouclier" => "Potion de bouclier"
    "chaine_d_armement" => "Chaîne d'armement"
    "serre" => "Serre"
    "tapis_roulant" => "Tapis roulant"
    "projecteur" => "Projecteur"
    "sirene_leurre" => "Sirène leurre"
    "arbalete_electrique" => "Arbalète électrique"
    "grenade_incendiaire" => "Grenade incendiaire"
    "fibre_de_carbone" => "Fibre de carbone"
    "circuit_avance" => "Circuit avancé"
    "fleche_explosive" => "Flèche explosive"
    "tourelle_automatique_niv_2" => "Tourelle automatique niv. 2"
    "canon_a_clous" => "Mitrailleuse légère"
    "explosif_a_distance" => "Explosif à distance"
    "bouclier_d_acier" => "Bouclier d'acier"
    "moteur_puissant" => "Moteur puissant"
    "grenade_blizzard" => "Grenade blizzard"
    "lampe_d_arme" => "Lampe torche"
    "buggy" => "Buggy"
    "tissu_renforce" => "Tissu renforcé"
    "chassis_lourd" => "Châssis lourd"
    "arbalete_a_acide" => "Arbalète à acide"
    "mine_de_charbon" => "Mine de charbon"
    "mine_electrique" => "Mine électrique"
    "revolver" => "Revolver"
    "treuil" => "Treuil"
    "lourde" => "Tenue lourde"
    "herse" => "Herse"
    "machette_chauffante" => "Épée chauffante"
    "fusil_de_precision" => "Fusil de précision"
    "pick_up" => "Pick-up"
    "solvant" => "Solvant"
    "chaine_d_assemblage_ii" => "Chaîne d'assemblage II"
    "batterie_de_stockage" => "Batterie de stockage"
    "refrigerateur" => "Réfrigérateur"
    "lance_harpon" => "Lance-harpon"
    "silencieux" => "Silencieux"
    "four_electrique" => "Four électrique"
    "lames_tournantes" => "Lames tournantes"
    "blindage" => "Blindage"
    "lingot_magnetique" => "Lingot magnétique"
    "moteur_electrique" => "Moteur électrique"
    "table_de_soins_electrique" => "Table de soins électrique"
    "ventilateur" => "Ventilateur"
    "tronconneuse" => "Tronçonneuse"
    "lance_lames" => "Lance-scie"
    "lunettes_de_nuit" => "Lunettes de nuit"
    "bottes_de_ruee" => "Bottes de ruée"
    "cuisiniere_electrique" => "Cuisinière électrique"
    "panneau_solaire" => "Panneau solaire"
    "mitraillette" => "Mitraillette"
    "festin" => "Pizza party"
    "grand_froid" => "Tenue grand froid"
    "raffinerie" => "Raffinerie"
    "chauffage_electrique" => "Chauffage électrique"
    "arc_a_poulies" => "Arc mécanique explosif"
    "fourgon" => "Fourgon"
    "essence" => "Essence"
    "pompe_a_petrole" => "Pompe à pétrole"
    "mine_a_acide" => "Mine à acide"
    "double_pistolets" => "Double pistolets"
    "fusil_a_double_canon" => "Fusil à double canon"
    "grand_planeur" => "Combinaison ailée"
    "citerne" => "Citerne"
    "plaque_electrique" => "Plaque électrique"
    "marteau_pneumatique" => "Marteau à onde de choc"
    "canon_a_glu" => "Canon à glu"
    "batterie_haute_capacite" => "Batterie haute capacité"
    "mur_electrifie" => "Mur électrifié"
    "tourelle_automatique_niv_3" => "Tourelle automatique niv. 3"
    "carabine" => "Fusil d'infanterie"
    "acier_composite" => "Acier composite"
    "ordinateur" => "Ordinateur"
    "teleporteur" => "Téléporteur"
    "foreuse" => "Foreuse"
    "coffre_en_acier" => "Coffre en acier"
    "mur_aimante" => "Mur aimanté"
    "fusil_a_pompe" => "Fusil à pompe"
    "bombe_collante" => "Grenade collante"
    "tourelle_a_pompe" => "Tourelle à pompe"
    "fusil_d_assaut" => "Fusil d'assaut"
    "marteau_piqueur" => "Marteau-piqueur"
    "stimulant" => "Poisson épicé"
    "tourelle_embarquee" => "Tourelle embarquée"
    "eolienne" => "Éolienne"
    "tourelle_a_acide" => "Tourelle à acide"
    "grand_sac" => "Grand sac"
    "pizza" => "Part de pizza"
    "construction_en_acier" => "Construction en acier"
    "mine_de_soufre" => "Mine de soufre"
    "katana" => "Katana"
    "lunette_de_precision" => "Lunette de précision"
    "bouclier_magnetique" => "Bouclier magnétique"
    "seringue_de_combat" => "Brume de soin"
    "chaine_d_armement_ii" => "Chaîne d'armement II"
    "grenade_givrante" => "Grenade givrante"
    "effet_froid" => "Effet froid"
    "camion" => "Camion"
    "chenille" => "Chenille"
    "cur_de_givre" => "Cœur de givre"
    "mine_gelante" => "Mine gelante"
    "fusil_mitrailleur" => "Fusil-mitrailleur"
    "chocolat_chaud" => "Poisson thermique"
    "turbo" => "Turbo"
    "filtre" => "Filtre"
    "derrick" => "Derrick"
    "enseigne_lumineuse" => "Enseigne lumineuse"
    "sas_blinde" => "Sas blindé"
    "epee_tronconneuse" => "Tronçonneuse lourde"
    "camp_mobile" => "Camp mobile"
    "raffinerie_avancee" => "Raffinerie avancée"
    "grand_generateur" => "Grand générateur"
    "grenade_ii" => "Grenade à fragmentation"
    "vehicule_a_chenilles" => "Véhicule à chenilles"
    "pneus_cloutes" => "Pneus cloutés"
    "lance_flammes" => "Fusil Souffle du dragon"
    "drone_eclaireur" => "Drone éclaireur"
    "carburant_lourd" => "Carburant lourd"
    "canon_lourd" => "Canon lourd"
    "composite" => "Tenue composite"
    "four_geant" => "Four géant"
    "tourelle_lance_flammes" => "Tourelle lance-flammes"
    "pic_a_glace" => "Épée de glace"
    "pistolet_laser" => "Pistolet tactique"
    "lingot_militaire" => "Lingot militaire"
    "leurre_holographique" => "Leurre"
    "tourelle_lance_missiles" => "Tourelle lance-missiles"
    "tourelle_givrante" => "Tourelle givrante"
    "arc_de_pointe" => "Arc instable"
    "lance_grenades" => "Lance-grenades"
    "grande_potion_de_bouclier" => "Jus Slurp"
    "robot_de_reparation" => "Robot de réparation"
    "fusil_laser" => "Fusil à impulsions"
    "fusil_cryogenique" => "Fusil silencieux cryogénique"
    "decoupeuse_a_plasma" => "Découpeuse à plasma"
    "lance_flammes_de_capot" => "Lance-flammes de capot"
    "mitrailleuse_rotative" => "Minigun"
    "lance_mines" => "Lance-grenades de proximité"
    "aimant_de_recolte" => "Aimant de récolte"
    "detecteur_de_metaux" => "Détecteur de métaux"
    "tactique" => "Tenue tactique"
    "coffre_blinde" => "Coffre blindé"
    "tourelle_mitrailleuse" => "Tourelle mitrailleuse"
    "fusil_anti_blindage" => "Fusil de précision lourd"
    "ration_militaire" => "Banane des dieux"
    "noyau_thermique" => "Noyau thermique"
    "etabli_de_pointe" => "Établi de pointe"
    "ecran_geant" => "Écran géant"
    "arbalete_magnetique" => "Arbalète magnétique"
    "fusil_a_impulsion" => "Fusil d'assaut à rafales"
    "sac_geant" => "Sac géant"
    "cape_optique" => "Gantelets de camouflage"
    "tourelle_lourde" => "Tourelle lourde"
    "fouet_electrique" => "Chaînes électriques"
    "mitraillette_laser" => "Mitraillette compacte"
    "bouclier_militaire" => "Bouclier militaire"
    "blinde" => "Blindé"
    "barricade_blindee" => "Barricade blindée"
    "mine_a_fragmentation" => "Mine à fragmentation"
    "marteau_a_impact" => "Marteau à impact"
    "grenade_tesla" => "Grenade surcharge"
    "construction_en_blinde" => "Construction blindée"
    "extracteur_profond" => "Extracteur profond"
    "drone_de_surveillance" => "Drone de surveillance"
    "lance_thermique" => "Lame thermique"
    "fusil_a_pompe_a_energie" => "Fusil à pompe de combat"
    "moto_blindee" => "Moto blindée"
    "piscine" => "Piscine"
    "lance_roquettes" => "Lance-roquettes"
    "canon_sonore" => "Lance-ondes de choc"
    "scanner" => "Scanner"
    "defibrillateur" => "Défibrillateur"
    "mitrailleuse_laser" => "Minigun à énergie"
    "grenade_a_impulsion" => "Grenade à impulsion"
    "autogire" => "Autogire"
    "lingot_irradie" => "Lingot irradié"
    "drone_de_combat" => "Drone de combat"
    "filtrante" => "Tenue filtrante"
    "centre_de_commande" => "Centre de commande"
    "canon_electromagnetique" => "Fusil à rail"
    "grenade_toxique" => "Bombe puante"
    "planeur_a_reaction" => "Ailes d'Icare"
    "sac_militaire" => "Sac militaire"
    "portail_militaire" => "Portail militaire"
    "nid_de_drones" => "Nid de drones"
    "arc_a_energie" => "Arc explosif"
    "canon_tesla" => "Canon tesla"
    "lentille" => "Lentille"
    "tourelle_tesla" => "Tourelle tesla"
    "fusil_d_assaut_lourd" => "Fusil d'assaut lourd"
    "char_d_assaut" => "Char d'assaut"
    "lance_roquettes_de_toit" => "Lance-roquettes de toit"
    "puce_ia" => "Puce IA"
    "gantelets_thermiques" => "Gantelets thermiques"
    "grenade_a_implosion" => "Grenade à onde de choc"
    "extracteur_portatif" => "Extracteur portatif"
    "pilule_antitoxique" => "Herbes"
    "forteresse_roulante" => "Forteresse roulante"
    "coffre_quantique" => "Coffre quantique"
    "mur_laser" => "Mur laser"
    "hache_a_plasma" => "Faux à plasma"
    "pistolet_a_plasma" => "Pistolet à rayon"
    "bouclier_ultime" => "Bouclier ultime"
    "tenue_vivante" => "Tenue vivante"
    "infirmerie_de_pointe" => "Infirmerie de pointe"
    "mine_a_plasma" => "Mine à plasma"
    "porte_a_energie" => "Porte à énergie"
    "lame_a_energie" => "Lame de l'infini"
    "disque_a_energie" => "Grenade rebondissante"
    "generateur_a_noyau" => "Générateur à noyau"
    "barricade_irradiee" => "Barricade irradiée"
    "tourelle_laser" => "Tourelle laser"
    "fusil_de_precision_a_plasma" => "Fusil à rail à plasma"
    "lance_drones" => "Lance-drones"
    "duplicateur" => "Duplicateur"
    "champ_de_force" => "Champ de force"
    "fusil_a_pompe_a_plasma" => "Fusil à pompe à charge"
    "balise_de_frappe" => "Frappe aérienne"
    "bouclier_de_vehicule" => "Bouclier de véhicule"
    "ferme_automatique" => "Ferme automatique"
    "double_lame_a_energie" => "Lame électrique"
    "canon_a_plasma" => "Canon à plasma"
    "banquet_du_survivant" => "Jarre à gogo"
    "motorisee" => "Tenue motorisée"
    "monument" => "Monument"
    "tourelle_a_plasma" => "Tourelle à plasma"
    "fusil_a_plasma" => "Fusil à plasma"
    "canon_a_gravite" => "Canon à gravité"
    "moto_a_energie" => "Moto à énergie"
    "reacteur_dorsal" => "Réacteur dorsal"
    "baliste_geante" => "Baliste géante"
    "grappin" => "Gant-grappin"
    "hydroglisseur" => "Hydroglisseur"
    "aimant_geant" => "Aimant géant"
    "foreuse_chauffante" => "Foreuse chauffante"
    "canon_a_impulsion" => "Canon à impulsion"
    "purificateur_d_air" => "Purificateur d'air"
    "arc_du_braconnier" => "Arc du braconnier"
    "batte_du_champion" => "Batte du champion"
    "sac_du_livreur" => "Sac du livreur"
    "hache_du_bourreau" => "Faux du bourreau"
    "bouclier_du_policier" => "Bouclier du policier"
    "revolver_dore" => "Six-coups doré"
    "tromblon_du_pirate" => "Fusil à pompe du pirate"
    "moto_du_fantome" => "Moto du fantôme"
    "harpon_du_capitaine" => "Lance-harpon du capitaine"
    "katana_rouge" => "Katana rouge"
    "fusil_des_glaces" => "Fusil silencieux des glaces"
    "mitrailleuse_du_bunker" => "Minigun du bunker"
    "lance_roquettes_triple" => "Lance-roquettes quadruple"
    "faux_du_patient_zero" => "Faux du patient zéro"
    "fleche" => "Flèches"
    "piece" => "Pièces"
    "caillou_taille" => "Éclat de brique"
    "flechette" => "Dard"
    "balle_grossiere" => "Balle grossière"
    "mitraille" => "Mitraille"
    "balle_legere" => "Balle légère"
    "bille_de_ferraille" => "Bille de ferraille"
    "cartouche" => "Cartouche"
    "balle_de_fusil" => "Balle de fusil"
    "harpon" => "Harpon"
    "lame_de_scie" => "Lame de scie"
    "fleche_renforcee" => "Flèche renforcée"
    "balle_d_assaut" => "Balle d'assaut"
    "reservoir_d_acide" => "Réservoir d'acide"
    "reservoir_de_flammes" => "Réservoir de flammes"
    "cartouche_laser" => "Cartouche laser"
    "missile" => "Missile"
    "obus_de_lance_grenades" => "Obus de lance-grenades"
    "fleche_de_pointe" => "Flèche de pointe"
    "cartouche_de_givre" => "Cartouche de givre"
    "balle_lourde" => "Balle lourde"
    "barre_magnetique" => "Barre magnétique"
    "cartouche_a_energie" => "Cartouche à énergie"
    "roquette" => "Roquette"
    "balle_d_assaut_lourde" => "Balle d'assaut lourde"
    "charge_de_plasma" => "Charge de plasma"

# Le nom sans accents, sans espaces et en minuscules, pour la page de recherche.
CleDe:[string]string = map:
    "etabli" => "etabli"
    "porte_en_bois" => "porteenbois"
    "batte" => "marteauenbois"
    "gland" => "gland"
    "construction_en_bois" => "constructionenbois"
    "feu_de_camp" => "feudecamp"
    "toit_en_bois" => "toitenbois"
    "couteau_en_silex" => "epeeensilex"
    "fronde" => "briquesalancer"
    "torche" => "torche"
    "coffre_en_bois" => "coffreenbois"
    "lance_en_pierre" => "epeeenpierre"
    "arc" => "arcdefortune"
    "legumes_grilles" => "maisgrille"
    "viande_grillee" => "viandegrillee"
    "lit" => "lit"
    "gourde" => "gourde"
    "bandage" => "bandage"
    "corde" => "corde"
    "recuperation" => "tenuerecuperation"
    "potager" => "potager"
    "massue_en_os" => "marteauenos"
    "noix_de_coco" => "noixdecoco"
    "hachette_de_lancer" => "morceaudecharbon"
    "bouclier_de_cuir" => "bouclierdecuir"
    "boomerang" => "boomerang"
    "torche_murale" => "torchemurale"
    "sarbacane" => "dardsempoisonnes"
    "javelot" => "feuxdartifice"
    "corde_d_escalade" => "grappin"
    "soupe" => "soupeauchou"
    "camp_de_bucherons" => "campdebucherons"
    "carriere_de_pierre" => "carrieredepierre"
    "pics_en_bois" => "picsenbois"
    "bolas" => "grenadeflash"
    "parachute" => "parachute"
    "collecteur_d_eau" => "collecteurdeau"
    "sacs_de_sable" => "sacsdesable"
    "lance_en_os" => "epeeenos"
    "planche_de_surf" => "planchedesurf"
    "fleche_enflammee" => "flecheenflammee"
    "cloche_d_alarme" => "clochedalarme"
    "barricade_en_bois" => "barricadeenbois"
    "douve_de_pieux" => "douvedepieux"
    "fleche_acide" => "flecheacide"
    "chasseur" => "tenuechasseur"
    "forge" => "forge"
    "canape" => "canape"
    "petit_sac" => "petitsac"
    "charrette" => "charrette"
    "lingot_de_fer" => "lingotdefer"
    "cor_de_guerre" => "caissondebasses"
    "etabli_renforce" => "etablirenforce"
    "batte_cloutee" => "marteaucloute"
    "bombe_buisson" => "bombebuisson"
    "clou" => "clou"
    "planche" => "planche"
    "table_de_soins" => "tabledesoins"
    "barbeles" => "barbeles"
    "poings_cloutes" => "epeedentelee"
    "bombe_boogie" => "bombeboogie"
    "roue" => "roue"
    "broyeur" => "broyeur"
    "tour_de_guet" => "tourdeguet"
    "machette" => "epeeenfer"
    "antidote" => "antidote"
    "caddie" => "caddie"
    "coffre_en_metal" => "coffreenmetal"
    "piege_a_ours" => "piegeaours"
    "arbalete" => "arbalete"
    "arc_long" => "arcprimitif"
    "motard" => "tenuemotard"
    "chausse_trappes" => "chaussetrappes"
    "faux" => "faux"
    "arc_triple" => "arcmecanique"
    "boussole" => "boussole"
    "engrenage" => "engrenage"
    "bottes_a_ressort" => "bottesaressort"
    "socle_a_trophee" => "socleatrophee"
    "filet_tombant" => "filettombant"
    "lance_en_metal" => "epeelongue"
    "bouclier_de_fer" => "bouclierdefer"
    "ciment" => "ciment"
    "fleau_d_armes" => "marteaudeguerre"
    "couteaux_de_lancer" => "canetterouillee"
    "petite_potion_de_bouclier" => "petitepotiondebouclier"
    "construction_en_pierre" => "constructionenpierre"
    "pompier" => "tenuepompier"
    "marmite" => "marmite"
    "atelier_d_armes" => "atelierdarmes"
    "hache_de_pompier" => "fauxlourde"
    "leurre_sonore" => "boombox"
    "crochets" => "crochets"
    "barricade_en_pierre" => "barricadeenpierre"
    "catapulte" => "catapulte"
    "epee_courte" => "epeecourte"
    "cocktail_incendiaire" => "bocaldelucioles"
    "cape_de_camouflage" => "capedecamouflage"
    "fosse" => "fosse"
    "arbalete_fixe" => "arbaletefixe"
    "ragout" => "pouletroti"
    "canon" => "canon"
    "poudre" => "poudre"
    "canon_a_joueurs" => "canonajoueurs"
    "table_de_cartes" => "tabledecartes"
    "chaudron_d_huile" => "chaudrondhuile"
    "porte_en_pierre" => "porteenpierre"
    "arbalete_a_repetition" => "arbaletearepetition"
    "planeur" => "planeur"
    "garage" => "garage"
    "hallebarde" => "fauxdeguerre"
    "jumelles" => "jumelles"
    "trousse_de_soin" => "kitdesoins"
    "mecanisme_d_arme" => "mecanismedarme"
    "mousquet" => "fusildechasserouille"
    "pain" => "banane"
    "moteur_simple" => "moteursimple"
    "chassis_leger" => "chassisleger"
    "cotte_de_mailles" => "tenuecottedemailles"
    "tromblon" => "fusilapomperouille"
    "bombe_a_clous" => "dynamite"
    "sac_moyen" => "sacmoyen"
    "barre_energetique" => "piment"
    "moto" => "moto"
    "mine_de_ferraille" => "minedeferraille"
    "fumigene" => "grenadefumigene"
    "grenade" => "grenade"
    "quad" => "quad"
    "etui_supplementaire" => "etuisupplementaire"
    "renforcee" => "tenuerenforcee"
    "laboratoire" => "laboratoire"
    "infirmerie" => "infirmerie"
    "pistolet_bricole" => "pistoletuse"
    "effet_feu" => "effetfeu"
    "explosif" => "explosif"
    "pots_de_peinture" => "potsdepeinture"
    "pistolet_a_silex" => "pistoletasilex"
    "bouclier_renforce" => "bouclierrenforce"
    "coffre_supplementaire" => "coffresupplementaire"
    "fil_de_cuivre" => "fildecuivre"
    "generateur_a_manivelle" => "generateuramanivelle"
    "canon_de_rempart" => "canonderempart"
    "epee_a_deux_mains" => "grandefaux"
    "fusil_de_chasse" => "fusildechasse"
    "voiture" => "voiture"
    "generateur_a_essence" => "generateuraessence"
    "bon_lit" => "bonlit"
    "lampe" => "lampe"
    "mitraillette_bricolee" => "mitraillettebricolee"
    "viseur" => "viseur"
    "pompe_a_eau" => "pompeaeau"
    "pistolet" => "pistolet"
    "effet_electricite" => "effetelectricite"
    "lampe_frontale" => "lampefrontale"
    "barque_a_moteur" => "barqueamoteur"
    "gant_electrique" => "gantelectrique"
    "armurerie" => "armurerie"
    "matraque_electrique" => "marteauelectrique"
    "projecteurs_de_toit" => "projecteursdetoit"
    "carte_mere" => "cartemere"
    "isolante" => "tenueisolante"
    "chaine_d_assemblage" => "chainedassemblage"
    "radio" => "radio"
    "tourelle_automatique_niv_1" => "tourelleautomatiqueniv1"
    "fusil_a_pompe_bricole" => "fusilapompebricole"
    "grenade_electrique" => "grenadeiem"
    "lits_superposes" => "litssuperposes"
    "cloueuse" => "pistoletsilencieux"
    "fusil_d_assaut_bricole" => "fusildassautbricole"
    "side_car" => "sidecar"
    "construction_en_metal" => "constructionenmetal"
    "generateur_a_charbon" => "generateuracharbon"
    "barricade_en_metal" => "barricadeenmetal"
    "mine" => "mine"
    "grand_chargeur" => "grandchargeur"
    "effet_acide" => "effetacide"
    "forge_a_acier" => "forgeaacier"
    "masse" => "masse"
    "batte_electrique" => "batteelectrique"
    "polymere" => "polymere"
    "lingot_d_acier" => "lingotdacier"
    "scie_en_os" => "tronconneuseenos"
    "salle_d_entrainement" => "salledentrainement"
    "barbeles_electriques" => "barbeleselectriques"
    "porte_en_metal" => "porteenmetal"
    "talkie_walkie" => "talkiewalkie"
    "potion_de_bouclier" => "potiondebouclier"
    "chaine_d_armement" => "chainedarmement"
    "serre" => "serre"
    "tapis_roulant" => "tapisroulant"
    "projecteur" => "projecteur"
    "sirene_leurre" => "sireneleurre"
    "arbalete_electrique" => "arbaleteelectrique"
    "grenade_incendiaire" => "grenadeincendiaire"
    "fibre_de_carbone" => "fibredecarbone"
    "circuit_avance" => "circuitavance"
    "fleche_explosive" => "flecheexplosive"
    "tourelle_automatique_niv_2" => "tourelleautomatiqueniv2"
    "canon_a_clous" => "mitrailleuselegere"
    "explosif_a_distance" => "explosifadistance"
    "bouclier_d_acier" => "bouclierdacier"
    "moteur_puissant" => "moteurpuissant"
    "grenade_blizzard" => "grenadeblizzard"
    "lampe_d_arme" => "lampetorche"
    "buggy" => "buggy"
    "tissu_renforce" => "tissurenforce"
    "chassis_lourd" => "chassislourd"
    "arbalete_a_acide" => "arbaleteaacide"
    "mine_de_charbon" => "minedecharbon"
    "mine_electrique" => "mineelectrique"
    "revolver" => "revolver"
    "treuil" => "treuil"
    "lourde" => "tenuelourde"
    "herse" => "herse"
    "machette_chauffante" => "epeechauffante"
    "fusil_de_precision" => "fusildeprecision"
    "pick_up" => "pickup"
    "solvant" => "solvant"
    "chaine_d_assemblage_ii" => "chainedassemblageii"
    "batterie_de_stockage" => "batteriedestockage"
    "refrigerateur" => "refrigerateur"
    "lance_harpon" => "lanceharpon"
    "silencieux" => "silencieux"
    "four_electrique" => "fourelectrique"
    "lames_tournantes" => "lamestournantes"
    "blindage" => "blindage"
    "lingot_magnetique" => "lingotmagnetique"
    "moteur_electrique" => "moteurelectrique"
    "table_de_soins_electrique" => "tabledesoinselectrique"
    "ventilateur" => "ventilateur"
    "tronconneuse" => "tronconneuse"
    "lance_lames" => "lancescie"
    "lunettes_de_nuit" => "lunettesdenuit"
    "bottes_de_ruee" => "bottesderuee"
    "cuisiniere_electrique" => "cuisiniereelectrique"
    "panneau_solaire" => "panneausolaire"
    "mitraillette" => "mitraillette"
    "festin" => "pizzaparty"
    "grand_froid" => "tenuegrandfroid"
    "raffinerie" => "raffinerie"
    "chauffage_electrique" => "chauffageelectrique"
    "arc_a_poulies" => "arcmecaniqueexplosif"
    "fourgon" => "fourgon"
    "essence" => "essence"
    "pompe_a_petrole" => "pompeapetrole"
    "mine_a_acide" => "mineaacide"
    "double_pistolets" => "doublepistolets"
    "fusil_a_double_canon" => "fusiladoublecanon"
    "grand_planeur" => "combinaisonailee"
    "citerne" => "citerne"
    "plaque_electrique" => "plaqueelectrique"
    "marteau_pneumatique" => "marteauaondedechoc"
    "canon_a_glu" => "canonaglu"
    "batterie_haute_capacite" => "batteriehautecapacite"
    "mur_electrifie" => "murelectrifie"
    "tourelle_automatique_niv_3" => "tourelleautomatiqueniv3"
    "carabine" => "fusildinfanterie"
    "acier_composite" => "aciercomposite"
    "ordinateur" => "ordinateur"
    "teleporteur" => "teleporteur"
    "foreuse" => "foreuse"
    "coffre_en_acier" => "coffreenacier"
    "mur_aimante" => "muraimante"
    "fusil_a_pompe" => "fusilapompe"
    "bombe_collante" => "grenadecollante"
    "tourelle_a_pompe" => "tourelleapompe"
    "fusil_d_assaut" => "fusildassaut"
    "marteau_piqueur" => "marteaupiqueur"
    "stimulant" => "poissonepice"
    "tourelle_embarquee" => "tourelleembarquee"
    "eolienne" => "eolienne"
    "tourelle_a_acide" => "tourelleaacide"
    "grand_sac" => "grandsac"
    "pizza" => "partdepizza"
    "construction_en_acier" => "constructionenacier"
    "mine_de_soufre" => "minedesoufre"
    "katana" => "katana"
    "lunette_de_precision" => "lunettedeprecision"
    "bouclier_magnetique" => "boucliermagnetique"
    "seringue_de_combat" => "brumedesoin"
    "chaine_d_armement_ii" => "chainedarmementii"
    "grenade_givrante" => "grenadegivrante"
    "effet_froid" => "effetfroid"
    "camion" => "camion"
    "chenille" => "chenille"
    "cur_de_givre" => "curdegivre"
    "mine_gelante" => "minegelante"
    "fusil_mitrailleur" => "fusilmitrailleur"
    "chocolat_chaud" => "poissonthermique"
    "turbo" => "turbo"
    "filtre" => "filtre"
    "derrick" => "derrick"
    "enseigne_lumineuse" => "enseignelumineuse"
    "sas_blinde" => "sasblinde"
    "epee_tronconneuse" => "tronconneuselourde"
    "camp_mobile" => "campmobile"
    "raffinerie_avancee" => "raffinerieavancee"
    "grand_generateur" => "grandgenerateur"
    "grenade_ii" => "grenadeafragmentation"
    "vehicule_a_chenilles" => "vehiculeachenilles"
    "pneus_cloutes" => "pneuscloutes"
    "lance_flammes" => "fusilsouffledudragon"
    "drone_eclaireur" => "droneeclaireur"
    "carburant_lourd" => "carburantlourd"
    "canon_lourd" => "canonlourd"
    "composite" => "tenuecomposite"
    "four_geant" => "fourgeant"
    "tourelle_lance_flammes" => "tourellelanceflammes"
    "pic_a_glace" => "epeedeglace"
    "pistolet_laser" => "pistolettactique"
    "lingot_militaire" => "lingotmilitaire"
    "leurre_holographique" => "leurre"
    "tourelle_lance_missiles" => "tourellelancemissiles"
    "tourelle_givrante" => "tourellegivrante"
    "arc_de_pointe" => "arcinstable"
    "lance_grenades" => "lancegrenades"
    "grande_potion_de_bouclier" => "jusslurp"
    "robot_de_reparation" => "robotdereparation"
    "fusil_laser" => "fusilaimpulsions"
    "fusil_cryogenique" => "fusilsilencieuxcryogenique"
    "decoupeuse_a_plasma" => "decoupeuseaplasma"
    "lance_flammes_de_capot" => "lanceflammesdecapot"
    "mitrailleuse_rotative" => "minigun"
    "lance_mines" => "lancegrenadesdeproximite"
    "aimant_de_recolte" => "aimantderecolte"
    "detecteur_de_metaux" => "detecteurdemetaux"
    "tactique" => "tenuetactique"
    "coffre_blinde" => "coffreblinde"
    "tourelle_mitrailleuse" => "tourellemitrailleuse"
    "fusil_anti_blindage" => "fusildeprecisionlourd"
    "ration_militaire" => "bananedesdieux"
    "noyau_thermique" => "noyauthermique"
    "etabli_de_pointe" => "etablidepointe"
    "ecran_geant" => "ecrangeant"
    "arbalete_magnetique" => "arbaletemagnetique"
    "fusil_a_impulsion" => "fusildassautarafales"
    "sac_geant" => "sacgeant"
    "cape_optique" => "ganteletsdecamouflage"
    "tourelle_lourde" => "tourellelourde"
    "fouet_electrique" => "chaineselectriques"
    "mitraillette_laser" => "mitraillettecompacte"
    "bouclier_militaire" => "boucliermilitaire"
    "blinde" => "blinde"
    "barricade_blindee" => "barricadeblindee"
    "mine_a_fragmentation" => "mineafragmentation"
    "marteau_a_impact" => "marteauaimpact"
    "grenade_tesla" => "grenadesurcharge"
    "construction_en_blinde" => "constructionenblinde"
    "extracteur_profond" => "extracteurprofond"
    "drone_de_surveillance" => "dronedesurveillance"
    "lance_thermique" => "lamethermique"
    "fusil_a_pompe_a_energie" => "fusilapompedecombat"
    "moto_blindee" => "motoblindee"
    "piscine" => "piscine"
    "lance_roquettes" => "lanceroquettes"
    "canon_sonore" => "lanceondesdechoc"
    "scanner" => "scanner"
    "defibrillateur" => "defibrillateur"
    "mitrailleuse_laser" => "minigunaenergie"
    "grenade_a_impulsion" => "grenadeaimpulsion"
    "autogire" => "autogire"
    "lingot_irradie" => "lingotirradie"
    "drone_de_combat" => "dronedecombat"
    "filtrante" => "tenuefiltrante"
    "centre_de_commande" => "centredecommande"
    "canon_electromagnetique" => "fusilarail"
    "grenade_toxique" => "bombepuante"
    "planeur_a_reaction" => "ailesdicare"
    "sac_militaire" => "sacmilitaire"
    "portail_militaire" => "portailmilitaire"
    "nid_de_drones" => "niddedrones"
    "arc_a_energie" => "arcexplosif"
    "canon_tesla" => "canontesla"
    "lentille" => "lentille"
    "tourelle_tesla" => "tourelletesla"
    "fusil_d_assaut_lourd" => "fusildassautlourd"
    "char_d_assaut" => "chardassaut"
    "lance_roquettes_de_toit" => "lanceroquettesdetoit"
    "puce_ia" => "puceia"
    "gantelets_thermiques" => "ganteletsthermiques"
    "grenade_a_implosion" => "grenadeaondedechoc"
    "extracteur_portatif" => "extracteurportatif"
    "pilule_antitoxique" => "herbes"
    "forteresse_roulante" => "forteresseroulante"
    "coffre_quantique" => "coffrequantique"
    "mur_laser" => "murlaser"
    "hache_a_plasma" => "fauxaplasma"
    "pistolet_a_plasma" => "pistoletarayon"
    "bouclier_ultime" => "bouclierultime"
    "tenue_vivante" => "tenuevivante"
    "infirmerie_de_pointe" => "infirmeriedepointe"
    "mine_a_plasma" => "mineaplasma"
    "porte_a_energie" => "porteaenergie"
    "lame_a_energie" => "lamedelinfini"
    "disque_a_energie" => "grenaderebondissante"
    "generateur_a_noyau" => "generateuranoyau"
    "barricade_irradiee" => "barricadeirradiee"
    "tourelle_laser" => "tourellelaser"
    "fusil_de_precision_a_plasma" => "fusilarailaplasma"
    "lance_drones" => "lancedrones"
    "duplicateur" => "duplicateur"
    "champ_de_force" => "champdeforce"
    "fusil_a_pompe_a_plasma" => "fusilapompeacharge"
    "balise_de_frappe" => "frappeaerienne"
    "bouclier_de_vehicule" => "bouclierdevehicule"
    "ferme_automatique" => "fermeautomatique"
    "double_lame_a_energie" => "lameelectrique"
    "canon_a_plasma" => "canonaplasma"
    "banquet_du_survivant" => "jarreagogo"
    "motorisee" => "tenuemotorisee"
    "monument" => "monument"
    "tourelle_a_plasma" => "tourelleaplasma"
    "fusil_a_plasma" => "fusilaplasma"
    "canon_a_gravite" => "canonagravite"
    "moto_a_energie" => "motoaenergie"
    "reacteur_dorsal" => "reacteurdorsal"
    "baliste_geante" => "balistegeante"
    "grappin" => "gantgrappin"
    "hydroglisseur" => "hydroglisseur"
    "aimant_geant" => "aimantgeant"
    "foreuse_chauffante" => "foreusechauffante"
    "canon_a_impulsion" => "canonaimpulsion"
    "purificateur_d_air" => "purificateurdair"
    "arc_du_braconnier" => "arcdubraconnier"
    "batte_du_champion" => "batteduchampion"
    "sac_du_livreur" => "sacdulivreur"
    "hache_du_bourreau" => "fauxdubourreau"
    "bouclier_du_policier" => "bouclierdupolicier"
    "revolver_dore" => "sixcoupsdore"
    "tromblon_du_pirate" => "fusilapompedupirate"
    "moto_du_fantome" => "motodufantome"
    "harpon_du_capitaine" => "lanceharponducapitaine"
    "katana_rouge" => "katanarouge"
    "fusil_des_glaces" => "fusilsilencieuxdesglaces"
    "mitrailleuse_du_bunker" => "minigundubunker"
    "lance_roquettes_triple" => "lanceroquettesquadruple"
    "faux_du_patient_zero" => "fauxdupatientzero"

# Rang de chaque technologie dans la liste, pour la retrouver sans tout parcourir.
RangTechno:[string]int = map:
    "etabli" => 0
    "porte_en_bois" => 1
    "batte" => 2
    "gland" => 3
    "construction_en_bois" => 4
    "feu_de_camp" => 5
    "toit_en_bois" => 6
    "couteau_en_silex" => 7
    "fronde" => 8
    "torche" => 9
    "coffre_en_bois" => 10
    "lance_en_pierre" => 11
    "arc" => 12
    "legumes_grilles" => 13
    "viande_grillee" => 14
    "lit" => 15
    "gourde" => 16
    "bandage" => 17
    "corde" => 18
    "recuperation" => 19
    "potager" => 20
    "massue_en_os" => 21
    "noix_de_coco" => 22
    "hachette_de_lancer" => 23
    "bouclier_de_cuir" => 24
    "boomerang" => 25
    "torche_murale" => 26
    "sarbacane" => 27
    "javelot" => 28
    "corde_d_escalade" => 29
    "soupe" => 30
    "camp_de_bucherons" => 31
    "carriere_de_pierre" => 32
    "pics_en_bois" => 33
    "bolas" => 34
    "parachute" => 35
    "collecteur_d_eau" => 36
    "sacs_de_sable" => 37
    "lance_en_os" => 38
    "planche_de_surf" => 39
    "fleche_enflammee" => 40
    "cloche_d_alarme" => 41
    "barricade_en_bois" => 42
    "douve_de_pieux" => 43
    "fleche_acide" => 44
    "chasseur" => 45
    "forge" => 46
    "canape" => 47
    "petit_sac" => 48
    "charrette" => 49
    "lingot_de_fer" => 50
    "cor_de_guerre" => 51
    "etabli_renforce" => 52
    "batte_cloutee" => 53
    "bombe_buisson" => 54
    "clou" => 55
    "planche" => 56
    "table_de_soins" => 57
    "barbeles" => 58
    "poings_cloutes" => 59
    "bombe_boogie" => 60
    "roue" => 61
    "broyeur" => 62
    "tour_de_guet" => 63
    "machette" => 64
    "antidote" => 65
    "caddie" => 66
    "coffre_en_metal" => 67
    "piege_a_ours" => 68
    "arbalete" => 69
    "arc_long" => 70
    "motard" => 71
    "chausse_trappes" => 72
    "faux" => 73
    "arc_triple" => 74
    "boussole" => 75
    "engrenage" => 76
    "bottes_a_ressort" => 77
    "socle_a_trophee" => 78
    "filet_tombant" => 79
    "lance_en_metal" => 80
    "bouclier_de_fer" => 81
    "ciment" => 82
    "fleau_d_armes" => 83
    "couteaux_de_lancer" => 84
    "petite_potion_de_bouclier" => 85
    "construction_en_pierre" => 86
    "pompier" => 87
    "marmite" => 88
    "atelier_d_armes" => 89
    "hache_de_pompier" => 90
    "leurre_sonore" => 91
    "crochets" => 92
    "barricade_en_pierre" => 93
    "catapulte" => 94
    "epee_courte" => 95
    "cocktail_incendiaire" => 96
    "cape_de_camouflage" => 97
    "fosse" => 98
    "arbalete_fixe" => 99
    "ragout" => 100
    "canon" => 101
    "poudre" => 102
    "canon_a_joueurs" => 103
    "table_de_cartes" => 104
    "chaudron_d_huile" => 105
    "porte_en_pierre" => 106
    "arbalete_a_repetition" => 107
    "planeur" => 108
    "garage" => 109
    "hallebarde" => 110
    "jumelles" => 111
    "trousse_de_soin" => 112
    "mecanisme_d_arme" => 113
    "mousquet" => 114
    "pain" => 115
    "moteur_simple" => 116
    "chassis_leger" => 117
    "cotte_de_mailles" => 118
    "tromblon" => 119
    "bombe_a_clous" => 120
    "sac_moyen" => 121
    "barre_energetique" => 122
    "moto" => 123
    "mine_de_ferraille" => 124
    "fumigene" => 125
    "grenade" => 126
    "quad" => 127
    "etui_supplementaire" => 128
    "renforcee" => 129
    "laboratoire" => 130
    "infirmerie" => 131
    "pistolet_bricole" => 132
    "effet_feu" => 133
    "explosif" => 134
    "pots_de_peinture" => 135
    "pistolet_a_silex" => 136
    "bouclier_renforce" => 137
    "coffre_supplementaire" => 138
    "fil_de_cuivre" => 139
    "generateur_a_manivelle" => 140
    "canon_de_rempart" => 141
    "epee_a_deux_mains" => 142
    "fusil_de_chasse" => 143
    "voiture" => 144
    "generateur_a_essence" => 145
    "bon_lit" => 146
    "lampe" => 147
    "mitraillette_bricolee" => 148
    "viseur" => 149
    "pompe_a_eau" => 150
    "pistolet" => 151
    "effet_electricite" => 152
    "lampe_frontale" => 153
    "barque_a_moteur" => 154
    "gant_electrique" => 155
    "armurerie" => 156
    "matraque_electrique" => 157
    "projecteurs_de_toit" => 158
    "carte_mere" => 159
    "isolante" => 160
    "chaine_d_assemblage" => 161
    "radio" => 162
    "tourelle_automatique_niv_1" => 163
    "fusil_a_pompe_bricole" => 164
    "grenade_electrique" => 165
    "lits_superposes" => 166
    "cloueuse" => 167
    "fusil_d_assaut_bricole" => 168
    "side_car" => 169
    "construction_en_metal" => 170
    "generateur_a_charbon" => 171
    "barricade_en_metal" => 172
    "mine" => 173
    "grand_chargeur" => 174
    "effet_acide" => 175
    "forge_a_acier" => 176
    "masse" => 177
    "batte_electrique" => 178
    "polymere" => 179
    "lingot_d_acier" => 180
    "scie_en_os" => 181
    "salle_d_entrainement" => 182
    "barbeles_electriques" => 183
    "porte_en_metal" => 184
    "talkie_walkie" => 185
    "potion_de_bouclier" => 186
    "chaine_d_armement" => 187
    "serre" => 188
    "tapis_roulant" => 189
    "projecteur" => 190
    "sirene_leurre" => 191
    "arbalete_electrique" => 192
    "grenade_incendiaire" => 193
    "fibre_de_carbone" => 194
    "circuit_avance" => 195
    "fleche_explosive" => 196
    "tourelle_automatique_niv_2" => 197
    "canon_a_clous" => 198
    "explosif_a_distance" => 199
    "bouclier_d_acier" => 200
    "moteur_puissant" => 201
    "grenade_blizzard" => 202
    "lampe_d_arme" => 203
    "buggy" => 204
    "tissu_renforce" => 205
    "chassis_lourd" => 206
    "arbalete_a_acide" => 207
    "mine_de_charbon" => 208
    "mine_electrique" => 209
    "revolver" => 210
    "treuil" => 211
    "lourde" => 212
    "herse" => 213
    "machette_chauffante" => 214
    "fusil_de_precision" => 215
    "pick_up" => 216
    "solvant" => 217
    "chaine_d_assemblage_ii" => 218
    "batterie_de_stockage" => 219
    "refrigerateur" => 220
    "lance_harpon" => 221
    "silencieux" => 222
    "four_electrique" => 223
    "lames_tournantes" => 224
    "blindage" => 225
    "lingot_magnetique" => 226
    "moteur_electrique" => 227
    "table_de_soins_electrique" => 228
    "ventilateur" => 229
    "tronconneuse" => 230
    "lance_lames" => 231
    "lunettes_de_nuit" => 232
    "bottes_de_ruee" => 233
    "cuisiniere_electrique" => 234
    "panneau_solaire" => 235
    "mitraillette" => 236
    "festin" => 237
    "grand_froid" => 238
    "raffinerie" => 239
    "chauffage_electrique" => 240
    "arc_a_poulies" => 241
    "fourgon" => 242
    "essence" => 243
    "pompe_a_petrole" => 244
    "mine_a_acide" => 245
    "double_pistolets" => 246
    "fusil_a_double_canon" => 247
    "grand_planeur" => 248
    "citerne" => 249
    "plaque_electrique" => 250
    "marteau_pneumatique" => 251
    "canon_a_glu" => 252
    "batterie_haute_capacite" => 253
    "mur_electrifie" => 254
    "tourelle_automatique_niv_3" => 255
    "carabine" => 256
    "acier_composite" => 257
    "ordinateur" => 258
    "teleporteur" => 259
    "foreuse" => 260
    "coffre_en_acier" => 261
    "mur_aimante" => 262
    "fusil_a_pompe" => 263
    "bombe_collante" => 264
    "tourelle_a_pompe" => 265
    "fusil_d_assaut" => 266
    "marteau_piqueur" => 267
    "stimulant" => 268
    "tourelle_embarquee" => 269
    "eolienne" => 270
    "tourelle_a_acide" => 271
    "grand_sac" => 272
    "pizza" => 273
    "construction_en_acier" => 274
    "mine_de_soufre" => 275
    "katana" => 276
    "lunette_de_precision" => 277
    "bouclier_magnetique" => 278
    "seringue_de_combat" => 279
    "chaine_d_armement_ii" => 280
    "grenade_givrante" => 281
    "effet_froid" => 282
    "camion" => 283
    "chenille" => 284
    "cur_de_givre" => 285
    "mine_gelante" => 286
    "fusil_mitrailleur" => 287
    "chocolat_chaud" => 288
    "turbo" => 289
    "filtre" => 290
    "derrick" => 291
    "enseigne_lumineuse" => 292
    "sas_blinde" => 293
    "epee_tronconneuse" => 294
    "camp_mobile" => 295
    "raffinerie_avancee" => 296
    "grand_generateur" => 297
    "grenade_ii" => 298
    "vehicule_a_chenilles" => 299
    "pneus_cloutes" => 300
    "lance_flammes" => 301
    "drone_eclaireur" => 302
    "carburant_lourd" => 303
    "canon_lourd" => 304
    "composite" => 305
    "four_geant" => 306
    "tourelle_lance_flammes" => 307
    "pic_a_glace" => 308
    "pistolet_laser" => 309
    "lingot_militaire" => 310
    "leurre_holographique" => 311
    "tourelle_lance_missiles" => 312
    "tourelle_givrante" => 313
    "arc_de_pointe" => 314
    "lance_grenades" => 315
    "grande_potion_de_bouclier" => 316
    "robot_de_reparation" => 317
    "fusil_laser" => 318
    "fusil_cryogenique" => 319
    "decoupeuse_a_plasma" => 320
    "lance_flammes_de_capot" => 321
    "mitrailleuse_rotative" => 322
    "lance_mines" => 323
    "aimant_de_recolte" => 324
    "detecteur_de_metaux" => 325
    "tactique" => 326
    "coffre_blinde" => 327
    "tourelle_mitrailleuse" => 328
    "fusil_anti_blindage" => 329
    "ration_militaire" => 330
    "noyau_thermique" => 331
    "etabli_de_pointe" => 332
    "ecran_geant" => 333
    "arbalete_magnetique" => 334
    "fusil_a_impulsion" => 335
    "sac_geant" => 336
    "cape_optique" => 337
    "tourelle_lourde" => 338
    "fouet_electrique" => 339
    "mitraillette_laser" => 340
    "bouclier_militaire" => 341
    "blinde" => 342
    "barricade_blindee" => 343
    "mine_a_fragmentation" => 344
    "marteau_a_impact" => 345
    "grenade_tesla" => 346
    "construction_en_blinde" => 347
    "extracteur_profond" => 348
    "drone_de_surveillance" => 349
    "lance_thermique" => 350
    "fusil_a_pompe_a_energie" => 351
    "moto_blindee" => 352
    "piscine" => 353
    "lance_roquettes" => 354
    "canon_sonore" => 355
    "scanner" => 356
    "defibrillateur" => 357
    "mitrailleuse_laser" => 358
    "grenade_a_impulsion" => 359
    "autogire" => 360
    "lingot_irradie" => 361
    "drone_de_combat" => 362
    "filtrante" => 363
    "centre_de_commande" => 364
    "canon_electromagnetique" => 365
    "grenade_toxique" => 366
    "planeur_a_reaction" => 367
    "sac_militaire" => 368
    "portail_militaire" => 369
    "nid_de_drones" => 370
    "arc_a_energie" => 371
    "canon_tesla" => 372
    "lentille" => 373
    "tourelle_tesla" => 374
    "fusil_d_assaut_lourd" => 375
    "char_d_assaut" => 376
    "lance_roquettes_de_toit" => 377
    "puce_ia" => 378
    "gantelets_thermiques" => 379
    "grenade_a_implosion" => 380
    "extracteur_portatif" => 381
    "pilule_antitoxique" => 382
    "forteresse_roulante" => 383
    "coffre_quantique" => 384
    "mur_laser" => 385
    "hache_a_plasma" => 386
    "pistolet_a_plasma" => 387
    "bouclier_ultime" => 388
    "tenue_vivante" => 389
    "infirmerie_de_pointe" => 390
    "mine_a_plasma" => 391
    "porte_a_energie" => 392
    "lame_a_energie" => 393
    "disque_a_energie" => 394
    "generateur_a_noyau" => 395
    "barricade_irradiee" => 396
    "tourelle_laser" => 397
    "fusil_de_precision_a_plasma" => 398
    "lance_drones" => 399
    "duplicateur" => 400
    "champ_de_force" => 401
    "fusil_a_pompe_a_plasma" => 402
    "balise_de_frappe" => 403
    "bouclier_de_vehicule" => 404
    "ferme_automatique" => 405
    "double_lame_a_energie" => 406
    "canon_a_plasma" => 407
    "banquet_du_survivant" => 408
    "motorisee" => 409
    "monument" => 410
    "tourelle_a_plasma" => 411
    "fusil_a_plasma" => 412
    "canon_a_gravite" => 413
    "moto_a_energie" => 414
    "reacteur_dorsal" => 415
    "baliste_geante" => 416
    "grappin" => 417
    "hydroglisseur" => 418
    "aimant_geant" => 419
    "foreuse_chauffante" => 420
    "canon_a_impulsion" => 421
    "purificateur_d_air" => 422
    "arc_du_braconnier" => 423
    "batte_du_champion" => 424
    "sac_du_livreur" => 425
    "hache_du_bourreau" => 426
    "bouclier_du_policier" => 427
    "revolver_dore" => 428
    "tromblon_du_pirate" => 429
    "moto_du_fantome" => 430
    "harpon_du_capitaine" => 431
    "katana_rouge" => 432
    "fusil_des_glaces" => 433
    "mitrailleuse_du_bunker" => 434
    "lance_roquettes_triple" => 435
    "faux_du_patient_zero" => 436

TechnoDe(Id:string)<transacts><decides>:techno = ToutesTechnos[RangTechno[Id]]
