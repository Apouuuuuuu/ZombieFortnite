using { /Fortnite.com/Characters }
using { /Fortnite.com/Input }
using { /Fortnite.com/Input/Character }
using { /UnrealEngine.com/Temporary/UI }
using { /Verse.org/Input }
using { /Verse.org/Input/UI }
using { /Verse.org/SceneGraph }
using { /Verse.org/Simulation }
using { /Verse.org/SpatialMath }

essai := class:
    Jeu:jeu_zombie_device

    Faire()<suspends>:void =
        loop:
            if (J := Jeu.Joueurs()[0], P := J.GetFortCharacter[], P.IsActive[]) then break
            Sleep(0.5)
        Sleep(26.0)
        if (J := Jeu.Joueurs()[0], P := J.GetFortCharacter[]):
            P.SetVulnerability(false)
            for (Id : array{"bois", "pierre", "lingot_de_fer", "ciment", "lingot_d_acier", "lingot_militaire", "planche"}):
                Jeu.Donner(J, Id, 190)
            for (T : array{"construction_en_bois", "porte_en_bois", "toit_en_bois", "construction_en_pierre", "construction_en_metal", "construction_en_acier", "construction_en_blinde", "etabli", "forge", "coffre_en_bois", "lit", "potager", "torche_murale", "pics_en_bois"}):
                if (EcrireSauvegarde[J, AvecTechno(LireSauvegarde(J), T)]) {}
            if (P.TeleportTo[vector3{Left := -1900.0, Up := 120.0, Forward := 0.0}, NouvelleRotation(0)]) {}
            Print("ESSAI maisons")
            for (I -> M : Matieres, I < 5):
                X := -8 + 4 * I
                for (T : array{(1, X, 1, 0, 0), (0, X, 3, 0, 1), (2, X - 1, 2, 0, 1), (4, X, 2, 0, 0), (6, X, 2, 1, 0)}, Id := M.Pieces[T(0)], G := GenreDe[Id]):
                    Quart := if (T(1) = X) then 0 else 1
                    Jeu.Base().Creer(piece_sauvee{Id := Id, X := T(1), Y := T(2), Etage := T(3), Quart := Quart}, G)
                if (Id := M.Pieces[5], G := GenreDe[Id]):
                    Jeu.Base().Creer(piece_sauvee{Id := Id, X := X, Y := 6, Etage := 0, Quart := 0}, G)
            Print("ESSAI pieces {Jeu.Base().Pieces.Length}")
            for (Q : Jeu.Base().Pieces, not Q.Corps?):
                Print("ESSAI sans corps {Q.Donnee.Id}")
            Sleep(12.0)
            for (Id : array{"porte_en_bois", "toit_en_bois", "escalier_bois", "coffre_en_bois"}):
                Print("ESSAI apercu {Id}")
                Jeu.Construire(J, Id)
                Sleep(6.0)
                if (C := Jeu.Chantiers[J]):
                    C.Fin.Signal()
                Sleep(3.0)
            if (G := GenreDe["coffre_en_bois"]):
                Jeu.Base().Creer(piece_sauvee{Id := "coffre_en_bois", X := 0, Y := -4, Etage := 0, Quart := 0}, G)
            Print("ESSAI construire")
            Jeu.OuvrirMenu(J, page_menu.Construction)
            Sleep(6.0)
            if (M := Jeu.Menus[J]):
                set M.Rayon = "Stations"
                M.Dessiner()
                Sleep(5.0)
                Print("ESSAI recherche")
                set M.Cherche = "co"
                M.Ouvrir(page_menu.Recherche)
                Sleep(6.0)
                M.Ouvrir(page_menu.Technologies)
                Sleep(4.0)
            Print("ESSAI coffre : a la souris")
            Jeu.OuvrirMenu(J, page_menu.Coffre)
            if (Entree := GetPlayerInput[J]):
                Entree.AddInputMapping(TouchMapping)
                Entree.AddInputMapping(RangedWeaponMapping)
                Entree.GetInputEvents(PointerSelect).BeginDetectEvent.Subscribe(QuandPointe)
                Entree.GetInputEvents(PointerSelect).EndDetectEvent.Subscribe(QuandLache)
                Entree.GetInputEvents(WeaponPrimary).BeginDetectEvent.Subscribe(QuandGauche)
                Entree.GetInputEvents(WeaponPrimary).EndDetectEvent.Subscribe(QuandGaucheFin)
                Entree.GetInputEvents(WeaponSecondary).BeginDetectEvent.Subscribe(QuandDroit)
            loop:
                Sleep(1.0)
                if (M := Jeu.Menus[J]):
                    Print("SOURIS survole {M.Survole} coffre bois {DansCoffre(LireSauvegarde(J), "bois")} sac {Combien(LireSauvegarde(J), "bois")}")

    QuandPointe(T:tuple(player, vector3)):void = Print("SOURIS pointe {T(1).Left} {T(1).Up} {T(1).Forward}")
    QuandLache(T:tuple(player, float)):void = Print("SOURIS lache apres {T(1)}")
    QuandGauche(T:tuple(player, logic)):void = Print("SOURIS clic gauche")
    QuandGaucheFin(T:tuple(player, float)):void = Print("SOURIS clic gauche fini apres {T(1)}")
    QuandDroit(T:tuple(player, logic)):void = Print("SOURIS clic droit")
