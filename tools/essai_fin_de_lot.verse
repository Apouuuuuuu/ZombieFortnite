using { /Fortnite.com/AI }
using { /Fortnite.com/Characters }
using { /Fortnite.com/Game }
using { /Verse.org/Simulation }
using { /Verse.org/SceneGraph }
using { /Verse.org/SpatialMath }

# Essai de fin de lot : l'arme qui sert de matériau quitte la barre, les pioches par niveau, et les pages
# Broyeur, Défis, Voyage, Garage et Sac pour les regarder. La sauvegarde du joueur est remise à la fin.
essai := class:
    Jeu:jeu_zombie_device

    Etat(J:player, Quand:string):void =
        Sac := LireSauvegarde(J)
        var Barre:string = ""
        for (O : (Jeu.Arsenal().Portes[J] or array{})):
            set Barre += "{O.Id} "
        var Equipe:string = ""
        for (Id : Sac.Equipement):
            set Equipe += "{Id} "
        Print("ESSAI31 {Quand} : arbalete {Combien(Sac, "arbalete")}, electrique {Combien(Sac, "arbalete_electrique")}, equipement [{Equipe}], barre [{Barre}]")

    Faire()<suspends>:void =
        loop:
            if (J := Jeu.Joueurs()[0], P := J.GetFortCharacter[], P.IsActive[]) then break
            Sleep(0.5)
        Sleep(6.0)
        if (J := Jeu.Joueurs()[0]):
            Avant := LireSauvegarde(J)
            var Tech:[string]logic = map{}
            for (T : ToutesTechnos):
                if (set Tech[T.Id] = true) {}
            if (EcrireSauvegarde[J, sauvegarde_joueur{Objets := Avant.Objets, Technos := Tech, Xp := Avant.Xp, NuitsSurvecues := Avant.NuitsSurvecues}]) {}
            for (G : ToutesPieces + PiecesNouvelles, G.Id = "atelier_d_armes"):
                Jeu.Base().Creer(piece_sauvee{Id := G.Id, X := 9, Y := 9, Etage := 0, Quart := 0}, G)
            Print("ESSAI31 atelier {Jeu.Base().Nombre("atelier_d_armes")}, station {if (Jeu.Base().StationPrete[J, "atelier_d_armes"]) then 1 else 0}")
            # 1. L'arbalète sert de matériau à l'arbalète électrique : elle doit quitter la barre.
            if (EcrireSauvegarde[J, AvecEquipement(LireSauvegarde(J), array{})]) {}
            Jeu.Arsenal().ToutDonner(J)
            Jeu.Donner(J, "arbalete", 1)
            Jeu.Donner(J, "nerf_electrique", 5)
            Jeu.Donner(J, "fil_de_cuivre", 4)
            Jeu.Arsenal().Basculer(J, "arbalete")
            Sleep(1.5)
            Etat(J, "avant")
            Jeu.Fabriquer(J, "arbalete_electrique", 1)
            Sleep(1.5)
            Etat(J, "apres")
            # 2. Les pioches : ce qu'on ramasse et ce qu'on tape, niveau par niveau.
            Print("ESSAI31 sans pioche : bois {Jeu.QuantiteRamassee(LireSauvegarde(J), "bois")}, pierre {Jeu.QuantiteRamassee(LireSauvegarde(J), "pierre")}, ferraille {Jeu.QuantiteRamassee(LireSauvegarde(J), "ferraille")}, coup +{Jeu.BonusDePioche(LireSauvegarde(J))}")
            for (Rang := 0..2):
                if (Recolte := array{"pioche_en_pierre", "pioche_en_fer", "pioche_en_acier"}[Rang], Combat := array{"hache_en_pierre", "hache_en_fer", "hache_en_acier"}[Rang]):
                    Jeu.Donner(J, Recolte, 1)
                    Jeu.Donner(J, Combat, 1)
                    Print("ESSAI31 {NomObjet(Recolte)} et {NomObjet(Combat)} : bois {Jeu.QuantiteRamassee(LireSauvegarde(J), "bois")}, pierre {Jeu.QuantiteRamassee(LireSauvegarde(J), "pierre")}, ferraille {Jeu.QuantiteRamassee(LireSauvegarde(J), "ferraille")}, coup +{Jeu.BonusDePioche(LireSauvegarde(J))}")
            # 3. Les pages à regarder.
            for (Id : array{"batte", "pistolet", "katana", "fusil_a_pompe", "machette", "grenade", "tronconneuse", "revolver", "mitraillette", "faux"}):
                Jeu.Donner(J, Id, 1)
            for (Id : array{"char_d_assaut", "forteresse_roulante", "moto_a_energie", "hydroglisseur", "moto_du_fantome", "sac_du_livreur", "extracteur_portatif", "lance_roquettes_de_toit"}):
                Jeu.Donner(J, Id, 1)
            Jeu.Donner(J, "essence", 40)
            if (M := Jeu.Menus[J]):
                M.Ouvrir(page_menu.Broyeur)
                Print("ESSAI31 page broyeur")
                Sleep(13.0)
                M.Ouvrir(page_menu.Defis)
                Print("ESSAI31 page defis")
                Sleep(13.0)
                M.Ouvrir(page_menu.Voyage)
                Print("ESSAI31 page voyage")
                Sleep(13.0)
                M.Ouvrir(page_menu.Garage)
                Print("ESSAI31 page garage")
                Sleep(13.0)
                M.Ouvrir(page_menu.Sac)
                Print("ESSAI31 page sac")
                Sleep(13.0)
                M.Fermer()
            # On remet tout comme avant.
            Gardees := for (Piece : Jeu.Base().Pieces, not (Piece.Donnee.Id = "atelier_d_armes" and Piece.Donnee.X = 9 and Piece.Donnee.Y = 9)) do Piece
            for (Piece : Jeu.Base().Pieces, Piece.Donnee.Id = "atelier_d_armes", Piece.Donnee.X = 9, Piece.Donnee.Y = 9):
                Piece.Objet.RemoveFromParent()
            set Jeu.Base().Pieces = Gardees
            if (EcrireSauvegarde[J, Avant]) {}
            Jeu.Arsenal().ToutDonner(J)
            Jeu.Rafraichir(J)
            Print("ESSAI31 fini, pieces {Jeu.Base().Pieces.Length}")
