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

NiveauMax:int = 9
PointsDepart:int = 6
PointsParNiveau:int = 6

ToutesTechnos:[]techno = array:
    techno{Niveau := 1, Points := 1, Id := "etabli", Nom := "Établi", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 5}}}
    techno{Niveau := 1, Points := 1, Id := "batte", Nom := "Batte", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 5}}}
    techno{Niveau := 1, Points := 1, Id := "hache_en_pierre", Nom := "Hache en pierre", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 5}, ingredient{Id := "pierre", Nombre := 5}}}
    techno{Niveau := 1, Points := 1, Id := "pioche_en_pierre", Nom := "Pioche en pierre", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 5}, ingredient{Id := "pierre", Nombre := 5}}}
    techno{Niveau := 1, Points := 1, Id := "torche", Nom := "Torche", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 2}, ingredient{Id := "pierre", Nombre := 2}}}
    techno{Niveau := 2, Points := 1, Id := "etabli_de_reparation", Nom := "Établi de réparation", Station := "", Quantite := 1, Pret := false, Cout := array{ingredient{Id := "bois", Nombre := 10}, ingredient{Id := "pierre", Nombre := 10}}}
    techno{Niveau := 2, Points := 1, Id := "feu_de_camp", Nom := "Feu de camp", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 10}}}
    techno{Niveau := 2, Points := 1, Id := "couteau_en_silex", Nom := "Couteau en silex", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 2}, ingredient{Id := "pierre", Nombre := 4}, ingredient{Id := "fibre", Nombre := 2}}}
    techno{Niveau := 2, Points := 1, Id := "fronde", Nom := "Fronde", Station := "", Quantite := 1, Pret := false, Cout := array{ingredient{Id := "bois", Nombre := 5}, ingredient{Id := "fibre", Nombre := 5}, ingredient{Id := "cuir", Nombre := 1}}}
    techno{Niveau := 2, Points := 2, Id := "construction_en_bois", Nom := "Construction en bois", Station := "", Quantite := 1, Pret := false, Cout := array{ingredient{Id := "bois", Nombre := 3}}}
    techno{Niveau := 3, Points := 1, Id := "coffre_en_bois", Nom := "Coffre en bois", Station := "", Quantite := 1, Pret := false, Cout := array{ingredient{Id := "bois", Nombre := 15}, ingredient{Id := "pierre", Nombre := 5}}}
    techno{Niveau := 3, Points := 2, Id := "lance_en_pierre", Nom := "Lance en pierre", Station := "etabli", Quantite := 1, Pret := false, Cout := array{ingredient{Id := "bois", Nombre := 18}, ingredient{Id := "pierre", Nombre := 6}}}
    techno{Niveau := 3, Points := 1, Id := "arc", Nom := "Arc", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 30}, ingredient{Id := "fibre", Nombre := 15}, ingredient{Id := "pierre", Nombre := 5}}}
    techno{Niveau := 3, Points := 1, Id := "legumes_grilles", Nom := "Légumes grillés", Station := "feu_de_camp", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "legume", Nombre := 2}}}
    techno{Niveau := 3, Points := 1, Id := "viande_grillee", Nom := "Viande grillée", Station := "feu_de_camp", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "viande", Nombre := 1}}}
    techno{Niveau := 4, Points := 1, Id := "lit", Nom := "Lit", Station := "", Quantite := 1, Pret := false, Cout := array{ingredient{Id := "bois", Nombre := 20}, ingredient{Id := "fibre", Nombre := 5}, ingredient{Id := "tissu", Nombre := 2}}}
    techno{Niveau := 4, Points := 1, Id := "gourde", Nom := "Gourde", Station := "", Quantite := 1, Pret := false, Cout := array{ingredient{Id := "cuir", Nombre := 3}, ingredient{Id := "fibre", Nombre := 1}}}
    techno{Niveau := 4, Points := 1, Id := "bandage", Nom := "Bandage", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "tissu", Nombre := 2}, ingredient{Id := "fibre", Nombre := 2}}}
    techno{Niveau := 4, Points := 1, Id := "corde", Nom := "Corde", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "fibre", Nombre := 5}}}
    techno{Niveau := 4, Points := 2, Id := "recuperation", Nom := "Tenue récupération", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "tissu", Nombre := 5}, ingredient{Id := "fibre", Nombre := 16}, ingredient{Id := "cuir", Nombre := 1}}}
    techno{Niveau := 5, Points := 2, Id := "potager", Nom := "Potager", Station := "", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 10}, ingredient{Id := "pierre", Nombre := 10}, ingredient{Id := "graine", Nombre := 3}}}
    techno{Niveau := 5, Points := 1, Id := "porte_en_bois", Nom := "Porte en bois", Station := "", Quantite := 1, Pret := false, Cout := array{ingredient{Id := "bois", Nombre := 10}}}
    techno{Niveau := 5, Points := 1, Id := "massue_en_os", Nom := "Massue en os", Station := "etabli", Quantite := 1, Pret := false, Cout := array{ingredient{Id := "bois", Nombre := 10}, ingredient{Id := "os", Nombre := 6}}}
    techno{Niveau := 5, Points := 1, Id := "hachette_de_lancer", Nom := "Hachette de lancer", Station := "etabli", Quantite := 1, Pret := false, Cout := array{ingredient{Id := "bois", Nombre := 3}, ingredient{Id := "pierre", Nombre := 4}, ingredient{Id := "corde", Nombre := 1}}}
    techno{Niveau := 5, Points := 2, Id := "bouclier_de_cuir", Nom := "Bouclier de cuir", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "cuir", Nombre := 10}, ingredient{Id := "fibre", Nombre := 10}, ingredient{Id := "os", Nombre := 5}}}
    techno{Niveau := 6, Points := 1, Id := "torche_murale", Nom := "Torche murale", Station := "etabli", Quantite := 1, Pret := false, Cout := array{ingredient{Id := "bois", Nombre := 5}, ingredient{Id := "pierre", Nombre := 2}}}
    techno{Niveau := 6, Points := 2, Id := "sarbacane", Nom := "Sarbacane", Station := "etabli", Quantite := 1, Pret := false, Cout := array{ingredient{Id := "bois", Nombre := 10}, ingredient{Id := "fibre", Nombre := 5}}}
    techno{Niveau := 6, Points := 1, Id := "javelot", Nom := "Javelot", Station := "etabli", Quantite := 1, Pret := false, Cout := array{ingredient{Id := "bois", Nombre := 8}, ingredient{Id := "os", Nombre := 2}}}
    techno{Niveau := 6, Points := 1, Id := "corde_d_escalade", Nom := "Corde d'escalade", Station := "etabli", Quantite := 1, Pret := false, Cout := array{ingredient{Id := "corde", Nombre := 4}, ingredient{Id := "bois", Nombre := 4}}}
    techno{Niveau := 6, Points := 1, Id := "soupe", Nom := "Soupe", Station := "feu_de_camp", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "legume", Nombre := 3}, ingredient{Id := "eau", Nombre := 1}}}
    techno{Niveau := 7, Points := 2, Id := "camp_de_bucherons", Nom := "Camp de bûcherons", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 50}, ingredient{Id := "pierre", Nombre := 20}, ingredient{Id := "corde", Nombre := 5}}}
    techno{Niveau := 7, Points := 2, Id := "carriere_de_pierre", Nom := "Carrière de pierre", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "pierre", Nombre := 50}, ingredient{Id := "bois", Nombre := 20}, ingredient{Id := "corde", Nombre := 5}}}
    techno{Niveau := 7, Points := 1, Id := "pics_en_bois", Nom := "Pics en bois", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 10}, ingredient{Id := "pierre", Nombre := 5}}}
    techno{Niveau := 7, Points := 1, Id := "bolas", Nom := "Bolas", Station := "etabli", Quantite := 1, Pret := false, Cout := array{ingredient{Id := "pierre", Nombre := 3}, ingredient{Id := "corde", Nombre := 3}}}
    techno{Niveau := 7, Points := 2, Id := "parachute", Nom := "Parachute", Station := "etabli", Quantite := 1, Pret := false, Cout := array{ingredient{Id := "bois", Nombre := 10}, ingredient{Id := "tissu", Nombre := 4}}}
    techno{Niveau := 8, Points := 2, Id := "collecteur_d_eau", Nom := "Collecteur d'eau", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 20}, ingredient{Id := "cuir", Nombre := 4}, ingredient{Id := "corde", Nombre := 3}}}
    techno{Niveau := 8, Points := 1, Id := "sacs_de_sable", Nom := "Sacs de sable", Station := "etabli", Quantite := 1, Pret := false, Cout := array{ingredient{Id := "pierre", Nombre := 10}, ingredient{Id := "tissu", Nombre := 4}}}
    techno{Niveau := 8, Points := 2, Id := "lance_en_os", Nom := "Lance en os", Station := "etabli", Quantite := 1, Pret := false, Cout := array{ingredient{Id := "bois", Nombre := 15}, ingredient{Id := "os", Nombre := 8}, ingredient{Id := "corde", Nombre := 2}}}
    techno{Niveau := 8, Points := 2, Id := "radeau", Nom := "Radeau", Station := "etabli", Quantite := 1, Pret := false, Cout := array{ingredient{Id := "bois", Nombre := 40}, ingredient{Id := "corde", Nombre := 6}}}
    techno{Niveau := 8, Points := 1, Id := "fleche_enflammee", Nom := "Flèche enflammée", Station := "etabli", Quantite := 10, Pret := false, Cout := array{ingredient{Id := "bois", Nombre := 2}, ingredient{Id := "pierre", Nombre := 2}, ingredient{Id := "charbon", Nombre := 1}}}
    techno{Niveau := 9, Points := 1, Id := "cloche_d_alarme", Nom := "Cloche d'alarme", Station := "etabli", Quantite := 1, Pret := false, Cout := array{ingredient{Id := "bois", Nombre := 10}, ingredient{Id := "pierre", Nombre := 5}, ingredient{Id := "corde", Nombre := 2}}}
    techno{Niveau := 9, Points := 1, Id := "barricade_en_bois", Nom := "Barricade en bois", Station := "etabli", Quantite := 1, Pret := false, Cout := array{ingredient{Id := "bois", Nombre := 10}}}
    techno{Niveau := 9, Points := 2, Id := "douve_de_pieux", Nom := "Douve de pieux", Station := "etabli", Quantite := 1, Pret := false, Cout := array{ingredient{Id := "bois", Nombre := 40}, ingredient{Id := "pierre", Nombre := 10}}}
    techno{Niveau := 9, Points := 1, Id := "fleche_acide", Nom := "Flèche acide", Station := "etabli", Quantite := 10, Pret := false, Cout := array{ingredient{Id := "bois", Nombre := 2}, ingredient{Id := "pierre", Nombre := 2}, ingredient{Id := "acide", Nombre := 1}}}
    techno{Niveau := 9, Points := 2, Id := "chasseur", Nom := "Tenue chasseur", Station := "etabli", Quantite := 1, Pret := true, Cout := array{ingredient{Id := "cuir", Nombre := 21}, ingredient{Id := "os", Nombre := 11}, ingredient{Id := "corde", Nombre := 2}, ingredient{Id := "fibre", Nombre := 2}}}

NomObjet(Id:string):string =
    if (Nom := NomsObjets[Id]) then Nom else Id

NomsObjets:[string]string = map:
    "bois" => "Bois"
    "pierre" => "Pierre"
    "fibre" => "Fibre"
    "viande" => "Viande"
    "os" => "Os"
    "tissu" => "Tissu"
    "cuir" => "Cuir"
    "charbon" => "Charbon"
    "eau" => "Eau"
    "graine" => "Graine"
    "legume" => "Légume"
    "acide" => "Acide"
    "spore_lumineuse" => "Spore lumineuse"
    "noyau_de_boss" => "Noyau de boss"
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
    "fleche" => "Flèches"
