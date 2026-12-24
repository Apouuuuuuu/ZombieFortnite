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

NiveauMax:int = 17
PointsDepart:int = 6
PointsParNiveau:int = 6

ToutesTechnos:[]techno = array:
    techno{Niveau := 1, Points := 1, Id := "etabli", Nom := "Établi", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 5}}}
    techno{Niveau := 1, Points := 1, Id := "batte", Nom := "Batte", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 5}}}
    techno{Niveau := 1, Points := 1, Id := "hache_en_pierre", Nom := "Hache en pierre", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 5}, ingredient{Id := "pierre", Nombre := 5}}}
    techno{Niveau := 1, Points := 1, Id := "pioche_en_pierre", Nom := "Pioche en pierre", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 5}, ingredient{Id := "pierre", Nombre := 5}}}
    techno{Niveau := 1, Points := 1, Id := "torche", Nom := "Torche", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 2}, ingredient{Id := "pierre", Nombre := 2}}}
    techno{Niveau := 2, Points := 1, Id := "etabli_de_reparation", Nom := "Établi de réparation", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 10}, ingredient{Id := "pierre", Nombre := 10}}}
    techno{Niveau := 2, Points := 1, Id := "feu_de_camp", Nom := "Feu de camp", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 10}}}
    techno{Niveau := 2, Points := 1, Id := "couteau_en_silex", Nom := "Couteau en silex", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 2}, ingredient{Id := "pierre", Nombre := 4}, ingredient{Id := "fibre", Nombre := 2}}}
    techno{Niveau := 2, Points := 1, Id := "fronde", Nom := "Fronde", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 5}, ingredient{Id := "fibre", Nombre := 5}, ingredient{Id := "cuir", Nombre := 1}}}
    techno{Niveau := 2, Points := 2, Id := "construction_en_bois", Nom := "Construction en bois", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 3}}}
    techno{Niveau := 3, Points := 1, Id := "coffre_en_bois", Nom := "Coffre en bois", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 15}, ingredient{Id := "pierre", Nombre := 5}}}
    techno{Niveau := 3, Points := 2, Id := "lance_en_pierre", Nom := "Lance en pierre", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 18}, ingredient{Id := "pierre", Nombre := 6}}}
    techno{Niveau := 3, Points := 1, Id := "arc", Nom := "Arc", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 30}, ingredient{Id := "fibre", Nombre := 15}, ingredient{Id := "pierre", Nombre := 5}}}
    techno{Niveau := 3, Points := 1, Id := "legumes_grilles", Nom := "Légumes grillés", Station := "feu_de_camp", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "legume", Nombre := 2}}}
    techno{Niveau := 3, Points := 1, Id := "viande_grillee", Nom := "Viande grillée", Station := "feu_de_camp", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "viande", Nombre := 1}}}
    techno{Niveau := 4, Points := 1, Id := "lit", Nom := "Lit", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 20}, ingredient{Id := "fibre", Nombre := 5}, ingredient{Id := "tissu", Nombre := 2}}}
    techno{Niveau := 4, Points := 1, Id := "gourde", Nom := "Gourde", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "cuir", Nombre := 3}, ingredient{Id := "fibre", Nombre := 1}}}
    techno{Niveau := 4, Points := 1, Id := "bandage", Nom := "Bandage", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "tissu", Nombre := 2}, ingredient{Id := "fibre", Nombre := 2}}}
    techno{Niveau := 4, Points := 1, Id := "corde", Nom := "Corde", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "fibre", Nombre := 5}}}
    techno{Niveau := 4, Points := 2, Id := "recuperation", Nom := "Tenue récupération", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "tissu", Nombre := 5}, ingredient{Id := "fibre", Nombre := 16}, ingredient{Id := "cuir", Nombre := 1}}}
    techno{Niveau := 5, Points := 2, Id := "potager", Nom := "Potager", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 10}, ingredient{Id := "pierre", Nombre := 10}, ingredient{Id := "graine", Nombre := 3}}}
    techno{Niveau := 5, Points := 1, Id := "porte_en_bois", Nom := "Porte en bois", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 10}}}
    techno{Niveau := 5, Points := 1, Id := "massue_en_os", Nom := "Massue en os", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 10}, ingredient{Id := "os", Nombre := 6}}}
    techno{Niveau := 5, Points := 1, Id := "hachette_de_lancer", Nom := "Hachette de lancer", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 3}, ingredient{Id := "pierre", Nombre := 4}, ingredient{Id := "corde", Nombre := 1}}}
    techno{Niveau := 5, Points := 2, Id := "bouclier_de_cuir", Nom := "Bouclier de cuir", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "cuir", Nombre := 10}, ingredient{Id := "fibre", Nombre := 10}, ingredient{Id := "os", Nombre := 5}}}
    techno{Niveau := 5, Points := 1, Id := "boomerang", Nom := "Boomerang", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 10}, ingredient{Id := "os", Nombre := 4}}}
    techno{Niveau := 6, Points := 1, Id := "torche_murale", Nom := "Torche murale", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 5}, ingredient{Id := "pierre", Nombre := 2}}}
    techno{Niveau := 6, Points := 2, Id := "sarbacane", Nom := "Sarbacane", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 10}, ingredient{Id := "fibre", Nombre := 5}}}
    techno{Niveau := 6, Points := 1, Id := "javelot", Nom := "Javelot", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 8}, ingredient{Id := "os", Nombre := 2}}}
    techno{Niveau := 6, Points := 1, Id := "corde_d_escalade", Nom := "Corde d'escalade", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "corde", Nombre := 4}, ingredient{Id := "bois", Nombre := 4}}}
    techno{Niveau := 6, Points := 1, Id := "soupe", Nom := "Soupe", Station := "feu_de_camp", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "legume", Nombre := 3}, ingredient{Id := "eau", Nombre := 1}}}
    techno{Niveau := 7, Points := 2, Id := "camp_de_bucherons", Nom := "Camp de bûcherons", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 50}, ingredient{Id := "pierre", Nombre := 20}, ingredient{Id := "corde", Nombre := 5}}}
    techno{Niveau := 7, Points := 2, Id := "carriere_de_pierre", Nom := "Carrière de pierre", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "pierre", Nombre := 50}, ingredient{Id := "bois", Nombre := 20}, ingredient{Id := "corde", Nombre := 5}}}
    techno{Niveau := 7, Points := 1, Id := "pics_en_bois", Nom := "Pics en bois", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 10}, ingredient{Id := "pierre", Nombre := 5}}}
    techno{Niveau := 7, Points := 1, Id := "bolas", Nom := "Bolas", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "pierre", Nombre := 3}, ingredient{Id := "corde", Nombre := 3}}}
    techno{Niveau := 7, Points := 2, Id := "parachute", Nom := "Parachute", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 10}, ingredient{Id := "tissu", Nombre := 4}}}
    techno{Niveau := 8, Points := 2, Id := "collecteur_d_eau", Nom := "Collecteur d'eau", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 20}, ingredient{Id := "cuir", Nombre := 4}, ingredient{Id := "corde", Nombre := 3}}}
    techno{Niveau := 8, Points := 1, Id := "sacs_de_sable", Nom := "Sacs de sable", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "pierre", Nombre := 10}, ingredient{Id := "tissu", Nombre := 4}}}
    techno{Niveau := 8, Points := 2, Id := "lance_en_os", Nom := "Lance en os", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 15}, ingredient{Id := "os", Nombre := 8}, ingredient{Id := "corde", Nombre := 2}}}
    techno{Niveau := 8, Points := 2, Id := "radeau", Nom := "Radeau", Station := "etabli", Quantite := 1, Pret := false, Cout := array{ingredient{Id := "bois", Nombre := 40}, ingredient{Id := "corde", Nombre := 6}}}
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
    techno{Niveau := 10, Points := 1, Id := "cor_de_guerre", Nom := "Cor de guerre", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "os", Nombre := 10}, ingredient{Id := "cuir", Nombre := 5}, ingredient{Id := "corde", Nombre := 2}}}
    techno{Niveau := 11, Points := 3, Id := "etabli_renforce", Nom := "Établi renforcé", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 20}, ingredient{Id := "clou", Nombre := 10}, ingredient{Id := "lingot_de_fer", Nombre := 8}}}
    techno{Niveau := 11, Points := 1, Id := "batte_cloutee", Nom := "Batte cloutée", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 30}, ingredient{Id := "clou", Nombre := 5}}}
    techno{Niveau := 11, Points := 2, Id := "pioche_en_fer", Nom := "Pioche en fer", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 20}, ingredient{Id := "lingot_de_fer", Nombre := 15}}}
    techno{Niveau := 11, Points := 1, Id := "clou", Nom := "Clou", Station := "etabli", Quantite := 5, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 1}}}
    techno{Niveau := 11, Points := 1, Id := "planche", Nom := "Planche", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 10}, ingredient{Id := "fibre", Nombre := 5}, ingredient{Id := "clou", Nombre := 1}}}
    techno{Niveau := 12, Points := 2, Id := "table_de_soins", Nom := "Table de soins", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 30}, ingredient{Id := "clou", Nombre := 5}, ingredient{Id := "verre", Nombre := 3}}}
    techno{Niveau := 12, Points := 1, Id := "barbeles", Nom := "Barbelés", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 3}, ingredient{Id := "bois", Nombre := 2}}}
    techno{Niveau := 12, Points := 2, Id := "poings_cloutes", Nom := "Poings cloutés", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "cuir", Nombre := 5}, ingredient{Id := "clou", Nombre := 10}}}
    techno{Niveau := 12, Points := 2, Id := "hache_en_fer", Nom := "Hache en fer", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 20}, ingredient{Id := "lingot_de_fer", Nombre := 15}}}
    techno{Niveau := 12, Points := 1, Id := "roue", Nom := "Roue", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "caoutchouc", Nombre := 3}, ingredient{Id := "lingot_de_fer", Nombre := 1}}}
    techno{Niveau := 13, Points := 2, Id := "broyeur", Nom := "Broyeur", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 50}, ingredient{Id := "pierre", Nombre := 20}, ingredient{Id := "lingot_de_fer", Nombre := 5}}}
    techno{Niveau := 13, Points := 2, Id := "tour_de_guet", Nom := "Tour de guet", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 60}, ingredient{Id := "clou", Nombre := 20}, ingredient{Id := "corde", Nombre := 3}}}
    techno{Niveau := 13, Points := 2, Id := "machette", Nom := "Machette", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 20}, ingredient{Id := "lingot_de_fer", Nombre := 5}, ingredient{Id := "pierre", Nombre := 5}}}
    techno{Niveau := 13, Points := 1, Id := "antidote", Nom := "Antidote", Station := "table_de_soins", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "legume", Nombre := 2}, ingredient{Id := "acide", Nombre := 1}}}
    techno{Niveau := 13, Points := 2, Id := "velo", Nom := "Vélo", Station := "etabli", Quantite := 1, Pret := false, Cout := array{ingredient{Id := "roue", Nombre := 2}, ingredient{Id := "tuyau", Nombre := 5}, ingredient{Id := "corde", Nombre := 2}}}
    techno{Niveau := 14, Points := 2, Id := "coffre_en_metal", Nom := "Coffre en métal", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 10}, ingredient{Id := "lingot_de_fer", Nombre := 5}}}
    techno{Niveau := 14, Points := 1, Id := "piege_a_ours", Nom := "Piège à ours", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 5}, ingredient{Id := "ressort", Nombre := 1}}}
    techno{Niveau := 14, Points := 2, Id := "arbalete", Nom := "Arbalète", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 50}, ingredient{Id := "pierre", Nombre := 40}, ingredient{Id := "lingot_de_fer", Nombre := 10}, ingredient{Id := "clou", Nombre := 2}}}
    techno{Niveau := 14, Points := 2, Id := "arc_long", Nom := "Arc long", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 40}, ingredient{Id := "fibre", Nombre := 20}, ingredient{Id := "os", Nombre := 5}}}
    techno{Niveau := 14, Points := 2, Id := "motard", Nom := "Tenue motard", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "cuir", Nombre := 28}, ingredient{Id := "lingot_de_fer", Nombre := 7}, ingredient{Id := "fibre", Nombre := 20}, ingredient{Id := "caoutchouc", Nombre := 2}}}
    techno{Niveau := 15, Points := 1, Id := "chausse_trappes", Nom := "Chausse-trappes", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 5}}}
    techno{Niveau := 15, Points := 2, Id := "faux", Nom := "Faux", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 20}, ingredient{Id := "lingot_de_fer", Nombre := 8}}}
    techno{Niveau := 15, Points := 2, Id := "arc_triple", Nom := "Arc triple", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 40}, ingredient{Id := "fibre", Nombre := 20}, ingredient{Id := "lingot_de_fer", Nombre := 5}}}
    techno{Niveau := 15, Points := 1, Id := "boussole", Nom := "Boussole", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 2}, ingredient{Id := "verre", Nombre := 1}}}
    techno{Niveau := 15, Points := 1, Id := "engrenage", Nom := "Engrenage", Station := "forge", Quantite := 2, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 2}}}
    techno{Niveau := 15, Points := 2, Id := "bottes_a_ressort", Nom := "Bottes à ressort", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "cuir", Nombre := 10}, ingredient{Id := "ressort", Nombre := 6}, ingredient{Id := "lingot_de_fer", Nombre := 5}}}
    techno{Niveau := 16, Points := 1, Id := "socle_a_trophee", Nom := "Socle à trophée", Station := "etabli", Quantite := 1, Pret := false, Cout := array{ingredient{Id := "bois", Nombre := 20}, ingredient{Id := "lingot_de_fer", Nombre := 5}}}
    techno{Niveau := 16, Points := 2, Id := "filet_tombant", Nom := "Filet tombant", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "corde", Nombre := 10}, ingredient{Id := "bois", Nombre := 10}, ingredient{Id := "clou", Nombre := 5}}}
    techno{Niveau := 16, Points := 2, Id := "lance_en_metal", Nom := "Lance en métal", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 27}, ingredient{Id := "lingot_de_fer", Nombre := 10}}}
    techno{Niveau := 16, Points := 2, Id := "bouclier_de_fer", Nom := "Bouclier de fer", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 15}, ingredient{Id := "cuir", Nombre := 10}}}
    techno{Niveau := 16, Points := 1, Id := "ciment", Nom := "Ciment", Station := "etabli_renforce", Quantite := 10, Pret := true, Cout := array{ingredient{Id := "pierre", Nombre := 20}, ingredient{Id := "eau", Nombre := 2}, ingredient{Id := "charbon", Nombre := 1}}}
    techno{Niveau := 17, Points := 2, Id := "fleau_d_armes", Nom := "Fléau d'armes", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 10}, ingredient{Id := "lingot_de_fer", Nombre := 15}, ingredient{Id := "corde", Nombre := 2}}}
    techno{Niveau := 17, Points := 1, Id := "couteaux_de_lancer", Nom := "Couteaux de lancer", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "lingot_de_fer", Nombre := 3}, ingredient{Id := "cuir", Nombre := 1}}}
    techno{Niveau := 17, Points := 1, Id := "petite_potion_de_bouclier", Nom := "Petite potion de bouclier", Station := "table_de_soins", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "legume", Nombre := 3}, ingredient{Id := "eau", Nombre := 2}}}
    techno{Niveau := 17, Points := 3, Id := "construction_en_pierre", Nom := "Construction en pierre", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "pierre", Nombre := 3}, ingredient{Id := "ciment", Nombre := 1}}}
    techno{Niveau := 17, Points := 3, Id := "pompier", Nom := "Tenue pompier", Station := "etabli_renforce", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "cuir", Nombre := 35}, ingredient{Id := "verre", Nombre := 1}, ingredient{Id := "lingot_de_fer", Nombre := 10}, ingredient{Id := "charbon", Nombre := 4}, ingredient{Id := "tissu", Nombre := 5}, ingredient{Id := "caoutchouc", Nombre := 3}}}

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
    "soufre" => "Soufre"
    "plastique" => "Plastique"
    "verre" => "Verre"
    "caoutchouc" => "Caoutchouc"
    "eau" => "Eau"
    "graine" => "Graine"
    "legume" => "Légume"
    "conserve" => "Conserve"
    "ressort" => "Ressort"
    "tuyau" => "Tuyau"
    "huile" => "Huile"
    "acide" => "Acide"
    "spore_lumineuse" => "Spore lumineuse"
    "noyau_de_boss" => "Noyau de boss"
    "os_durci" => "Os durci"
    "vase_noire" => "Vase noire"
    "etabli" => "Établi"
    "batte" => "Batte"
    "hache_en_pierre" => "Hache en pierre"
    "pioche_en_pierre" => "Pioche en pierre"
    "torche" => "Torche"
    "etabli_de_reparation" => "Établi de réparation"
    "feu_de_camp" => "Feu de camp"
    "couteau_en_silex" => "Couteau en silex"
    "fronde" => "Fronde"
    "construction_en_bois" => "Construction en bois"
    "coffre_en_bois" => "Coffre en bois"
    "lance_en_pierre" => "Lance en pierre"
    "arc" => "Arc"
    "legumes_grilles" => "Légumes grillés"
    "viande_grillee" => "Viande grillée"
    "lit" => "Lit"
    "gourde" => "Gourde"
    "bandage" => "Bandage"
    "corde" => "Corde"
    "recuperation" => "Tenue récupération"
    "potager" => "Potager"
    "porte_en_bois" => "Porte en bois"
    "massue_en_os" => "Massue en os"
    "hachette_de_lancer" => "Hachette de lancer"
    "bouclier_de_cuir" => "Bouclier de cuir"
    "boomerang" => "Boomerang"
    "torche_murale" => "Torche murale"
    "sarbacane" => "Sarbacane"
    "javelot" => "Javelot"
    "corde_d_escalade" => "Corde d'escalade"
    "soupe" => "Soupe"
    "camp_de_bucherons" => "Camp de bûcherons"
    "carriere_de_pierre" => "Carrière de pierre"
    "pics_en_bois" => "Pics en bois"
    "bolas" => "Bolas"
    "parachute" => "Parachute"
    "collecteur_d_eau" => "Collecteur d'eau"
    "sacs_de_sable" => "Sacs de sable"
    "lance_en_os" => "Lance en os"
    "radeau" => "Radeau"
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
    "cor_de_guerre" => "Cor de guerre"
    "etabli_renforce" => "Établi renforcé"
    "batte_cloutee" => "Batte cloutée"
    "pioche_en_fer" => "Pioche en fer"
    "clou" => "Clou"
    "planche" => "Planche"
    "table_de_soins" => "Table de soins"
    "barbeles" => "Barbelés"
    "poings_cloutes" => "Poings cloutés"
    "hache_en_fer" => "Hache en fer"
    "roue" => "Roue"
    "broyeur" => "Broyeur"
    "tour_de_guet" => "Tour de guet"
    "machette" => "Machette"
    "antidote" => "Antidote"
    "velo" => "Vélo"
    "coffre_en_metal" => "Coffre en métal"
    "piege_a_ours" => "Piège à ours"
    "arbalete" => "Arbalète"
    "arc_long" => "Arc long"
    "motard" => "Tenue motard"
    "chausse_trappes" => "Chausse-trappes"
    "faux" => "Faux"
    "arc_triple" => "Arc triple"
    "boussole" => "Boussole"
    "engrenage" => "Engrenage"
    "bottes_a_ressort" => "Bottes à ressort"
    "socle_a_trophee" => "Socle à trophée"
    "filet_tombant" => "Filet tombant"
    "lance_en_metal" => "Lance en métal"
    "bouclier_de_fer" => "Bouclier de fer"
    "ciment" => "Ciment"
    "fleau_d_armes" => "Fléau d'armes"
    "couteaux_de_lancer" => "Couteaux de lancer"
    "petite_potion_de_bouclier" => "Petite potion de bouclier"
    "construction_en_pierre" => "Construction en pierre"
    "pompier" => "Tenue pompier"
    "fleche" => "Flèches"
