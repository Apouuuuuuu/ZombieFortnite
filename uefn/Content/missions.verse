# Le carnet de survie : un objectif à la fois, du premier bout de bois au dernier boss.
# Chaque objectif rapporte de l'expérience et des pièces, et la boussole montre où aller.

using { /Fortnite.com/Characters }
using { /Verse.org/Simulation }
using { /Verse.org/SpatialMath }

mission := struct<computes>:
    # ramasser, avoir, techno, plan, piece, invention, tuer, coffres, commerce, nuits, niveau, zone, boss, repaires, rescapes
    Genre:string
    Cible:string
    Nombre:int
    Texte:string
    Xp:int
    Pieces:int

LesMissions:[]mission = array:
    # ----- Banlieue : apprendre à ramasser, bâtir et tenir -----
    mission{Genre := "ramasser", Cible := "bois", Nombre := 10, Texte := "Ramasse 10 bois : marche sur les objets qui brillent", Xp := 20, Pieces := 5}
    mission{Genre := "ramasser", Cible := "pierre", Nombre := 10, Texte := "Ramasse 10 pierres (lueur blanche, près des rochers)", Xp := 20, Pieces := 5}
    mission{Genre := "techno", Cible := "etabli", Nombre := 1, Texte := "Ouvre le menu (2 appuis rapides sur s'accroupir) et débloque l'Établi", Xp := 25, Pieces := 5}
    mission{Genre := "piece", Cible := "etabli", Nombre := 1, Texte := "Pose l'Établi dans ta base : menu, page Bâtir", Xp := 30, Pieces := 10}
    mission{Genre := "avoir", Cible := "batte", Nombre := 1, Texte := "Débloque le Marteau en bois et fabrique-le : menu, page Craft", Xp := 30, Pieces := 10}
    mission{Genre := "tuer", Cible := "", Nombre := 3, Texte := "Élimine 3 zombies", Xp := 40, Pieces := 15}
    mission{Genre := "techno", Cible := "construction_en_bois", Nombre := 1, Texte := "Débloque la Construction en bois (niveau 2)", Xp := 30, Pieces := 10}
    mission{Genre := "piece", Cible := "mur_bois", Nombre := 4, Texte := "Pose 4 murs en bois autour de ton établi", Xp := 40, Pieces := 15}
    mission{Genre := "piece", Cible := "feu_de_camp", Nombre := 1, Texte := "Construis un Feu de camp : il éclaire la nuit et sert à cuisiner", Xp := 40, Pieces := 15}
    mission{Genre := "nuits", Cible := "", Nombre := 1, Texte := "Survis à ta première nuit", Xp := 60, Pieces := 25}
    mission{Genre := "piece", Cible := "coffre_en_bois", Nombre := 1, Texte := "Construis un Coffre en bois : ton sac passe de 200 à 400", Xp := 45, Pieces := 15}
    mission{Genre := "piece", Cible := "lit", Nombre := 1, Texte := "Construis un Lit : tu réapparaîtras dans ta base", Xp := 45, Pieces := 15}
    mission{Genre := "avoir", Cible := "arc", Nombre := 1, Texte := "Fabrique un Arc de fortune pour tuer de loin", Xp := 50, Pieces := 20}
    mission{Genre := "commerce", Cible := "", Nombre := 1, Texte := "Un marchand s'installe chaque jour devant la base : achète ou vends-lui quelque chose", Xp := 50, Pieces := 30}
    mission{Genre := "coffres", Cible := "", Nombre := 2, Texte := "Ouvre 2 coffres (suis la boussole)", Xp := 60, Pieces := 25}
    mission{Genre := "repaires", Cible := "", Nombre := 1, Texte := "Vide un repaire de zombies : trois vagues à tenir", Xp := 80, Pieces := 40}
    mission{Genre := "plan", Cible := "baliste_geante", Nombre := 1, Texte := "Trouve le plan de la Baliste géante", Xp := 80, Pieces := 40}
    mission{Genre := "invention", Cible := "baliste_geante", Nombre := 1, Texte := "Construis la Baliste géante : sans elle, le Livreur se soigne", Xp := 100, Pieces := 50}
    mission{Genre := "boss", Cible := "boss_livreur", Nombre := 1, Texte := "Réveille le Livreur dans son nid et bats-le", Xp := 300, Pieces := 150}
    # ----- Campagne et forêt : l'âge du fer -----
    mission{Genre := "zone", Cible := "campagne", Nombre := 1, Texte := "Va voir la Campagne : fermes, champs et épouvantails", Xp := 60, Pieces := 30}
    mission{Genre := "rescapes", Cible := "", Nombre := 1, Texte := "Trouve un rescapé et parle-lui : il lui faut un lit libre dans ta base", Xp := 100, Pieces := 50}
    mission{Genre := "piece", Cible := "potager", Nombre := 1, Texte := "Construis un Potager : il donne des légumes tout seul", Xp := 70, Pieces := 30}
    mission{Genre := "techno", Cible := "forge", Nombre := 1, Texte := "Atteins le niveau 10 et débloque la Forge", Xp := 80, Pieces := 40}
    mission{Genre := "piece", Cible := "forge", Nombre := 1, Texte := "Construis la Forge", Xp := 90, Pieces := 40}
    mission{Genre := "avoir", Cible := "lingot_de_fer", Nombre := 10, Texte := "Forge 10 lingots de fer avec de la ferraille", Xp := 90, Pieces := 40}
    mission{Genre := "piece", Cible := "etabli_renforce", Nombre := 1, Texte := "Construis l'Établi renforcé", Xp := 90, Pieces := 40}
    mission{Genre := "avoir", Cible := "batte_cloutee", Nombre := 1, Texte := "Fabrique un Marteau clouté", Xp := 90, Pieces := 40}
    mission{Genre := "zone", Cible := "foret", Nombre := 1, Texte := "Traverse la Grande forêt", Xp := 80, Pieces := 40}
    mission{Genre := "repaires", Cible := "", Nombre := 4, Texte := "Vide 4 repaires en tout", Xp := 150, Pieces := 80}
    mission{Genre := "nuits", Cible := "", Nombre := 3, Texte := "Tiens jusqu'à la 3e nuit : c'est ton premier siège", Xp := 150, Pieces := 80}
    mission{Genre := "techno", Cible := "construction_en_pierre", Nombre := 1, Texte := "Débloque la Construction en pierre (niveau 17)", Xp := 120, Pieces := 60}
    mission{Genre := "piece", Cible := "mur_pierre", Nombre := 6, Texte := "Pose 6 murs en pierre", Xp := 130, Pieces := 60}
    # ----- Centre-ville : la poudre -----
    mission{Genre := "zone", Cible := "centre", Nombre := 1, Texte := "Entre dans le Centre-ville", Xp := 120, Pieces := 60}
    mission{Genre := "piece", Cible := "atelier_d_armes", Nombre := 1, Texte := "Construis l'Atelier d'armes", Xp := 140, Pieces := 70}
    mission{Genre := "plan", Cible := "grappin", Nombre := 1, Texte := "Trouve le plan du Grappin", Xp := 150, Pieces := 80}
    mission{Genre := "invention", Cible := "grappin", Nombre := 1, Texte := "Fabrique le Grappin : le point faible de la Chorale", Xp := 160, Pieces := 80}
    mission{Genre := "boss", Cible := "boss_chorale", Nombre := 1, Texte := "Bats la Chorale", Xp := 500, Pieces := 250}
    mission{Genre := "piece", Cible := "garage", Nombre := 1, Texte := "Construis un Garage", Xp := 170, Pieces := 80}
    mission{Genre := "avoir", Cible := "mousquet", Nombre := 1, Texte := "Fabrique un Fusil de chasse rouillé : ta première arme à feu", Xp := 180, Pieces := 90}
    mission{Genre := "avoir", Cible := "moto", Nombre := 1, Texte := "Fabrique une Moto et sors-la du garage", Xp := 190, Pieces := 90}
    mission{Genre := "piece", Cible := "generateur_a_manivelle", Nombre := 1, Texte := "Installe un Générateur à manivelle : le courant arrive", Xp := 200, Pieces := 100}
    # ----- Marais -----
    mission{Genre := "zone", Cible := "marais", Nombre := 1, Texte := "Avance dans le Marais", Xp := 180, Pieces := 90}
    mission{Genre := "plan", Cible := "hydroglisseur", Nombre := 1, Texte := "Trouve le plan de l'Hydroglisseur", Xp := 220, Pieces := 110}
    mission{Genre := "invention", Cible := "hydroglisseur", Nombre := 1, Texte := "Fabrique l'Hydroglisseur", Xp := 230, Pieces := 110}
    mission{Genre := "boss", Cible := "boss_noye", Nombre := 1, Texte := "Bats le Noyé", Xp := 700, Pieces := 350}
    mission{Genre := "rescapes", Cible := "", Nombre := 4, Texte := "Accueille 4 rescapés dans ta base", Xp := 250, Pieces := 120}
    mission{Genre := "piece", Cible := "forge_a_acier", Nombre := 1, Texte := "Construis la Forge à acier", Xp := 260, Pieces := 120}
    # ----- Port industriel -----
    mission{Genre := "zone", Cible := "port", Nombre := 1, Texte := "Entre dans le Port industriel", Xp := 240, Pieces := 120}
    mission{Genre := "plan", Cible := "aimant_geant", Nombre := 1, Texte := "Trouve le plan de l'Aimant géant", Xp := 280, Pieces := 140}
    mission{Genre := "invention", Cible := "aimant_geant", Nombre := 1, Texte := "Construis l'Aimant géant", Xp := 290, Pieces := 140}
    mission{Genre := "boss", Cible := "boss_ferrailleur", Nombre := 1, Texte := "Bats le Ferrailleur", Xp := 900, Pieces := 450}
    mission{Genre := "repaires", Cible := "", Nombre := 12, Texte := "Vide 12 repaires en tout", Xp := 320, Pieces := 160}
    mission{Genre := "piece", Cible := "raffinerie", Nombre := 1, Texte := "Construis une Raffinerie : le pétrole devient de l'essence", Xp := 330, Pieces := 160}
    # ----- Montagne gelée -----
    mission{Genre := "zone", Cible := "montagne", Nombre := 1, Texte := "Monte dans la Montagne gelée, avec une tenue chaude ou du chocolat chaud", Xp := 300, Pieces := 150}
    mission{Genre := "plan", Cible := "foreuse_chauffante", Nombre := 1, Texte := "Trouve le plan de la Foreuse chauffante", Xp := 340, Pieces := 170}
    mission{Genre := "invention", Cible := "foreuse_chauffante", Nombre := 1, Texte := "Construis la Foreuse chauffante", Xp := 350, Pieces := 170}
    mission{Genre := "boss", Cible := "boss_avalanche", Nombre := 1, Texte := "Bats l'Avalanche", Xp := 1100, Pieces := 550}
    mission{Genre := "rescapes", Cible := "", Nombre := 8, Texte := "Accueille 8 rescapés", Xp := 380, Pieces := 190}
    # ----- Zone militaire -----
    mission{Genre := "zone", Cible := "militaire", Nombre := 1, Texte := "Entre dans la Zone militaire", Xp := 370, Pieces := 180}
    mission{Genre := "plan", Cible := "canon_a_impulsion", Nombre := 1, Texte := "Trouve le plan du Canon à impulsion", Xp := 400, Pieces := 200}
    mission{Genre := "invention", Cible := "canon_a_impulsion", Nombre := 1, Texte := "Construis le Canon à impulsion", Xp := 410, Pieces := 200}
    mission{Genre := "boss", Cible := "boss_general", Nombre := 1, Texte := "Bats le Général", Xp := 1300, Pieces := 650}
    mission{Genre := "piece", Cible := "etabli_de_pointe", Nombre := 1, Texte := "Construis l'Établi de pointe", Xp := 430, Pieces := 210}
    # ----- Zone contaminée -----
    mission{Genre := "zone", Cible := "contamine", Nombre := 1, Texte := "Entre dans la Zone contaminée, avec de quoi respirer", Xp := 420, Pieces := 210}
    mission{Genre := "plan", Cible := "purificateur_d_air", Nombre := 1, Texte := "Trouve le plan du Purificateur d'air", Xp := 450, Pieces := 220}
    mission{Genre := "invention", Cible := "purificateur_d_air", Nombre := 1, Texte := "Construis le Purificateur d'air", Xp := 460, Pieces := 230}
    mission{Genre := "boss", Cible := "boss_premier", Nombre := 1, Texte := "Bats le Premier, celui par qui tout a commencé", Xp := 2000, Pieces := 1000}
    # ----- Après l'histoire -----
    mission{Genre := "repaires", Cible := "", Nombre := 32, Texte := "Vide les 32 repaires de la carte", Xp := 800, Pieces := 500}
    mission{Genre := "rescapes", Cible := "", Nombre := 12, Texte := "Accueille les 12 rescapés", Xp := 800, Pieces := 500}
    mission{Genre := "niveau", Cible := "", Nombre := 80, Texte := "Atteins le niveau 80", Xp := 0, Pieces := 2000}

carnet := class:
    Jeu:jeu_zombie_device
    var Occupe:[player]logic = map{}

    # Où en est le joueur dans l'objectif donné.
    Avancement(Joueur:player, Sac:sauvegarde_joueur, M:mission)<transacts>:int =
        case (M.Genre):
            "avoir" => Combien(Sac, M.Cible)
            "techno" => if (Connait[Sac, M.Cible]) then 1 else 0
            "plan" => if (Connait[Sac, M.Cible]) then 1 else 0
            "boss" => if (Connait[Sac, M.Cible]) then 1 else 0
            "piece" => Jeu.Base().Nombre(M.Cible)
            "invention" => if (Jeu.Base().Nombre(M.Cible) > 0 or Combien(Sac, M.Cible) > 0) then 1 else 0
            "nuits" => Sac.NuitsSurvecues
            "niveau" => NiveauDe(Sac.Xp)
            "zone" => if (Jeu.Univers().DerniereRegion[Joueur] = M.Cible) then 1 else 0
            "repaires" => Jeu.HordeVivante().VidesPar(Sac)
            "rescapes" => Jeu.Univers().CombienSauves()
            _ => Sac.MissionCompte

    # Avance tant que l'objectif en cours est rempli, et paie la récompense.
    Verifier(Joueur:player):void =
        if (not Occupe[Joueur]?):
            if (set Occupe[Joueur] = true) {}
            var Fois:int = 0
            loop:
                Sac := LireSauvegarde(Joueur)
                var Paye:?mission = false
                if (Fois < 3, M := LesMissions[Sac.Mission], Avancement(Joueur, Sac, M) >= M.Nombre):
                    if (EcrireSauvegarde[Joueur, AvecMission(Sac, Sac.Mission + 1, 0)]):
                        set Paye = option{M}
                if (M := Paye?):
                    set Fois += 1
                    Jeu.Dire(Joueur, TexteLibre("Objectif accompli !\n+{M.Xp} XP et {M.Pieces} pièces"), 3.5)
                    Jeu.SonObjectif.Play(Joueur)
                    Jeu.Donner(Joueur, "piece", M.Pieces)
                    Jeu.GagnerXp(Joueur, M.Xp)
                else:
                    break
            if (set Occupe[Joueur] = false) {}

    # Ce qu'on ramasse compte même si on le dépense aussitôt.
    Ramasse(Joueur:player, Id:string, Nombre:int):void =
        Sac := LireSauvegarde(Joueur)
        if (M := LesMissions[Sac.Mission], M.Genre = "ramasser", M.Cible = Id):
            if (EcrireSauvegarde[Joueur, AvecMission(Sac, Sac.Mission, Sac.MissionCompte + Nombre)]) {}
        Jeu.Defis().Compter(Joueur, "ramasser", Nombre)

    # Un zombie tué, un coffre ouvert, un achat : ce qui se compte.
    Compter(Joueur:player, Genre:string):void =
        Sac := LireSauvegarde(Joueur)
        if (M := LesMissions[Sac.Mission], M.Genre = Genre):
            if (EcrireSauvegarde[Joueur, AvecMission(Sac, Sac.Mission, Sac.MissionCompte + 1)]) {}
            Jeu.Rafraichir(Joueur)
        Jeu.Defis().Compter(Joueur, Genre, 1)

    # La ligne affichée en haut de l'écran.
    Ligne(Joueur:player)<transacts>:string =
        Sac := LireSauvegarde(Joueur)
        if (M := LesMissions[Sac.Mission]):
            Fait := Min(M.Nombre, Avancement(Joueur, Sac, M))
            "OBJECTIF {Sac.Mission + 1}/{LesMissions.Length}     +{M.Xp} XP, {M.Pieces} pièces\n{M.Texte}{if (M.Nombre > 1) then " ({Fait}/{M.Nombre})" else ""}"
        else:
            "Tous les objectifs sont accomplis. Bravo !"

    # La part faite de l'objectif en cours, de 0 à 1, pour la barre.
    Part(Joueur:player)<transacts>:float =
        Sac := LireSauvegarde(Joueur)
        if (M := LesMissions[Sac.Mission], M.Nombre > 0) then (Min(M.Nombre, Avancement(Joueur, Sac, M)) * 1.0) / (M.Nombre * 1.0) else 1.0

    # Où la boussole doit pointer pour l'objectif en cours.
    Cible(Joueur:player, Ici:vector3)<transacts>:?vector3 =
        Sac := LireSauvegarde(Joueur)
        var Ou:?vector3 = false
        if (M := LesMissions[Sac.Mission]):
            case (M.Genre):
                "ramasser" => set Ou = PlusPres(Ici, for (O : Jeu.Univers().ParTerre, O.Id = M.Cible, O.Objet.GetParent[]) do O.Ici)
                "zone" =>
                    for (R : Regions, R.Id = M.Cible):
                        set Ou = option{vector3{Left := -R.Y * 100.0, Up := 0.0, Forward := R.X * 100.0}}
                "plan" =>
                    for (P : PlansDuMonde, P.Id = M.Cible):
                        set Ou = option{vector3{Left := -P.Y, Up := P.Z, Forward := P.X}}
                "boss" =>
                    for (N : NidsDeBoss, N.Id = M.Cible):
                        set Ou = option{vector3{Left := -N.Y, Up := N.Z, Forward := N.X}}
                "repaires" => set Ou = PlusPres(Ici, for (I -> R : RepairesDuMonde, not Connait[Sac, "repaire_{I}"]) do PositionDe(R))
                "coffres" => set Ou = PlusPres(Ici, for (I -> C : CoffresDuMonde, not Jeu.Univers().CoffresOuverts[I]?) do PositionDe(C))
                "rescapes" => set Ou = PlusPres(Ici, Jeu.Univers().RescapesLibres())
                "commerce" =>
                    if (Jeu.Commerce().Present?):
                        set Ou = option{Jeu.Commerce().Place}
                "piece" => set Ou = option{vector3{Left := 0.0, Up := 0.0, Forward := 0.0}}
                "invention" => set Ou = option{vector3{Left := 0.0, Up := 0.0, Forward := 0.0}}
                _ => {}
        Ou

    PlusPres(Ici:vector3, Points:[]vector3)<transacts>:?vector3 =
        var Mieux:?vector3 = false
        var Mini:float = 9999999.0
        for (P : Points, D := Distance(vector3{Left := P.Left, Up := Ici.Up, Forward := P.Forward}, Ici), D < Mini):
            set Mini = D
            set Mieux = option{P}
        Mieux

    # « Objectif : 120 m, à gauche », ou rien quand on y est.
    Guide(Joueur:player, Vue:transform)<transacts>:string =
        if (But := Cible(Joueur, Vue.Translation)?):
            Direction := vector3{Left := But.Left - Vue.Translation.Left, Up := 0.0, Forward := But.Forward - Vue.Translation.Forward}
            Loin := Sqrt(Direction.Left * Direction.Left + Direction.Forward * Direction.Forward)
            Pres := if (M := LesMissions[LireSauvegarde(Joueur).Mission], M.Genre = "ramasser") then 300.0 else 1200.0
            if (Loin > Pres, Metres := Floor[Loin / 100.0]):
                Devant := DotProduct(Direction, Vue.Rotation.GetForwardAxis()) / Loin
                Gauche := DotProduct(Direction, Vue.Rotation.GetLeftAxis()) / Loin
                Sens := if (Devant > 0.9) then "tout droit" else if (Devant < -0.7) then "derrière toi" else if (Gauche > 0.0) then "à gauche" else "à droite"
                "Objectif : {Metres} m, {Sens}     "
            else:
                ""
        else:
            ""
