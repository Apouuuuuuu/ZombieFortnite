using { /Fortnite.com/Characters }
using { /Verse.org/SceneGraph }
using { /Verse.org/Simulation }
using { /Verse.org/SpatialMath }

essai := class:
    Jeu:jeu_zombie_device

    Compte(J:player, Quoi:string):void =
        S := LireSauvegarde(J)
        Print("ESSAI {Quoi} : bois sac {Combien(S, "bois")} coffre {DansCoffre(S, "bois")} ; pierre sac {Combien(S, "pierre")} coffre {DansCoffre(S, "pierre")} ; planche sac {Combien(S, "planche")} coffre {DansCoffre(S, "planche")} ; places sac {Jeu.Capacite(S)} coffre {Jeu.CapaciteCoffre()}")

    Faire()<suspends>:void =
        loop:
            if (J := Jeu.Joueurs()[0], P := J.GetFortCharacter[], P.IsActive[]) then break
            Sleep(0.5)
        Sleep(12.0)
        if (J := Jeu.Joueurs()[0], P := J.GetFortCharacter[]):
            Avant := LireSauvegarde(J)
            P.SetVulnerability(false)
            for (Id : Bruts + Composants, Id <> "piece"):
                Jeu.Donner(J, Id, 40)
            Jeu.Donner(J, "coffre_en_bois", 1)
            if (P.TeleportTo[vector3{Left := -300.0, Up := 120.0, Forward := -300.0}, NouvelleRotation(0)]) {}
            for (Id : array{"coffre_en_bois", "etabli", "forge", "tourelle_automatique_niv_1", "lit", "escalier_bois", "porte_en_bois"}):
                Print("ESSAI apercu {Id}")
                Jeu.Construire(J, Id)
                Sleep(5.0)
                if (C := Jeu.Chantiers[J]):
                    C.Fin.Signal()
                Sleep(0.5)
            for (T : array{("etabli", -4, 4, 0), ("coffre_en_bois", 0, 2, 0)}, G := GenreDe[T(0)]):
                Jeu.Base().Creer(piece_sauvee{Id := T(0), X := T(1), Y := T(2), Etage := 0, Quart := T(3)}, G)
            Compte(J, "depart")
            Print("ESSAI page sac")
            Jeu.OuvrirMenu(J, page_menu.Sac)
            Sleep(6.0)
            Print("ESSAI page coffre")
            Jeu.OuvrirMenu(J, page_menu.Coffre)
            Sleep(4.0)
            Jeu.Deposer(J, "bois")
            Compte(J, "bois depose")
            Sleep(4.0)
            Jeu.ToutDeposer(J)
            Compte(J, "tout depose")
            Sleep(5.0)
            Jeu.Retirer(J, "pierre")
            Compte(J, "pierre reprise")
            Sleep(4.0)
            if (EcrireSauvegarde[J, AvecTechno(LireSauvegarde(J), "planche")]) {}
            Jeu.Fabriquer(J, "planche", 1)
            Compte(J, "une planche avec le bois du coffre")
            Print("ESSAI page construction")
            Jeu.OuvrirMenu(J, page_menu.Construction)
            Sleep(5.0)
            Print("ESSAI page carte")
            Jeu.OuvrirMenu(J, page_menu.Carte)
            Sleep(6.0)
            if (M := Jeu.Menus[J]):
                M.Fermer()
            Print("ESSAI minute de production")
            Sleep(65.0)
            Compte(J, "apres une minute")
            if (EcrireSauvegarde[J, Avant]) {}
            Print("ESSAI fini")
