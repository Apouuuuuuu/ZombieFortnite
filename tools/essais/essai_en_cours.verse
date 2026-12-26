using { /Fortnite.com/AI }
using { /Fortnite.com/Characters }
using { /Fortnite.com/Game }
using { /Fortnite.com/Itemization }
using { /Fortnite.com/Devices }
using { /UnrealEngine.com/Itemization }
using { /Verse.org/SceneGraph }
using { /Verse.org/Simulation }
using { /Verse.org/SpatialMath }

essai := class:
    Jeu:jeu_zombie_device

    Faire()<suspends>:void =
        loop:
            if (J := Jeu.Joueurs()[0], P := J.GetFortCharacter[], P.IsActive[]) then break
            Sleep(0.5)
        Sleep(8.0)
        if (J := Jeu.Joueurs()[0], P := J.GetFortCharacter[]):
            Avant := LireSauvegarde(J)
            Print("ESSAI depart xp {Avant.Xp} pieces {Avant.Pieces.Length} reserve {Jeu.Reserve.Length} fiches {Jeu.Fiches.Length} contenants {Jeu.Contenants.Length} effets {Jeu.EffetsVisuels.Length}")
            P.SetVulnerability(false)
            for (Id : array{"bois", "pierre", "ferraille", "planche", "lingot_de_fer"}):
                Jeu.Donner(J, Id, 200)
            if (EcrireSauvegarde[J, AvecTechno(AvecTechno(LireSauvegarde(J), "construction_en_bois"), "porte_en_bois")]) {}
            if (P.TeleportTo[vector3{Left := -300.0, Up := 120.0, Forward := -300.0}, NouvelleRotation(0)]) {}
            # Une petite maison : deux cases sur deux.
            Pose := for:
                T : array{("mur_bois", 5, 4, 0, 0), ("porte_en_bois", 5, 2, 0, 1), ("mur_bois", 4, 1, 0, 0), ("fenetre_bois", 6, 1, 0, 0), ("mur_bois", 4, 5, 0, 0), ("mur_pierre", 6, 5, 0, 0), ("sol_bois", 4, 2, 0, 0), ("sol_bois", 4, 4, 0, 0), ("sol_bois", 4, 4, 1, 0), ("escalier_bois", 2, 2, 0, 0), ("encadrement_bois", 1, 4, 0, 1)}
                G := GenreDe[T(0)]
            do (T, G)
            for (Q : Pose):
                T := Q(0)
                Jeu.Base().Creer(piece_sauvee{Id := T(0), X := T(1), Y := T(2), Etage := T(3), Quart := T(4)}, Q(1))
            for (T : array{("etabli", -4, 4, 0), ("forge", -4, 0, 1), ("coffre_en_bois", -2, -4, 2), ("lit", 2, -4, 3), ("feu_de_camp", -6, -4, 0), ("sacs_de_sable", 6, -4, 0)}, G := GenreDe[T(0)]):
                Jeu.Base().Creer(piece_sauvee{Id := T(0), X := T(1), Y := T(2), Etage := 0, Quart := T(3)}, G)
            Print("ESSAI maison {Jeu.Base().Pieces.Length}")
            for (Q : Jeu.Base().Pieces):
                Print("ESSAI piece {Q.Donnee.Id} corps {if (Q.Corps?) then "oui" else "NON"}")
            for (T : ToutesTechnos, not Jeu.ImagePour[J, T.Id], not (Jeu.EstDesMurs[T.Id])):
                Print("ESSAI sans image {T.Id}")
            for (Id : Bruts + Composants, not Jeu.ImagePour[J, Id]):
                Print("ESSAI sans image {Id}")
            spawn { Pages(J) }
            spawn { Suivre(J, P) }
            var N:int = 0
            loop:
                Sleep(1.0)
                set N += 1
                var Txt:string = ""
                for (R : J.FindDescendantComponents(fort_inventory_resources_component), I : R.GetItems()):
                    Nb := if (S := I.GetComponent[stackable_component]) then S.StackSize else -1
                    set Txt += " res {Nb} {if (M := Jeu.MatiereNative[I]) then M else "?"}"
                C := PositionCorps(P)
                if (L := Round[C.Left], F := Round[C.Forward], U := Round[C.Up], Mod[N, 10] = 0 or Txt <> ""):
                    Print("ESSAI {N} F{F} L{L} U{U} bois {Combien(LireSauvegarde(J), "bois")} pierre {Combien(LireSauvegarde(J), "pierre")} fer {Combien(LireSauvegarde(J), "ferraille")} main {Jeu.Arsenal().EnMain(J)} chantier {if (Jeu.EnChantier[J]) then "oui" else "non"} pieces {Jeu.Base().Pieces.Length} zombies {Jeu.Horde.Length}{Txt}")
                if (N > 1500) then break
            if (EcrireSauvegarde[J, Avant]) {}

    # Les pages du menu, une par une, pour les captures.
    Pages(J:player)<suspends>:void =
        Sleep(20.0)
        for (Pg : array{(page_menu.Technologies, "Technologies"), (page_menu.Fabrication, "Fabrication"), (page_menu.Construction, "Construction"), (page_menu.Carte, "Carte"), (page_menu.Sac, "Sac")}):
            Jeu.OuvrirMenu(J, Pg(0))
            Print("ESSAI page {Pg(1)}")
            Sleep(14.0)
        if (M := Jeu.Menus[J]):
            M.Fermer()
        Print("ESSAI page fini")
        # L'aperçu de l'établi : le robot marche dedans.
        Jeu.Donner(J, "etabli", 1)
        if (P := J.GetFortCharacter[], P.TeleportTo[vector3{Left := 1200.0, Up := 120.0, Forward := -1200.0}, NouvelleRotation(0)]) {}
        Sleep(1.0)
        Jeu.Construire(J, "etabli")
        Print("ESSAI apercu etabli {if (Jeu.EnChantier[J]) then "oui" else "non"}")
        Sleep(25.0)
        if (C := Jeu.Chantiers[J]) then C.Fin.Signal()
        Sleep(1.0)
        Audit(J)

    # Toutes les pièces puis toutes les armes, une par une : ce qui ne sort pas est écrit.
    Audit(J:player)<suspends>:void =
        var Bonnes:int = 0
        for (G : ToutesPieces + PiecesNouvelles):
            Jeu.Base().Creer(piece_sauvee{Id := G.Id, X := -9, Y := 9, Etage := 0, Quart := 0}, G)
            Sleep(0.12)
            L := Jeu.Base().Pieces
            if (P := L[L.Length - 1], P.Donnee.Id = G.Id):
                if (P.Corps?):
                    set Bonnes += 1
                else:
                    Print("ESSAI AUDIT sans corps {G.Id}")
                Jeu.Base().Effacer(P)
                set Jeu.Base().Pieces = for (A : L, A <> P) do A
            Sleep(0.05)
        Print("ESSAI AUDIT pieces bonnes {Bonnes}")
        var Armes:int = 0
        for (Id : ArmesPortees + (for (A : ArmesNouvelles) do A.Id)):
            Jeu.Arsenal().Reprendre(J, "")
            Jeu.Arsenal().Porter(J, Id)
            Sleep(0.15)
            if (L := Jeu.Arsenal().Portes[J], O := L[0], O.Item.GetParent[]):
                set Armes += 1
            else:
                Print("ESSAI AUDIT arme absente {Id}")
        Jeu.Arsenal().Reprendre(J, "")
        Print("ESSAI AUDIT armes bonnes {Armes}")

    # Combien de zombies avancent, combien restent plantés.
    Suivre(J:player, P:fort_character)<suspends>:void =
        var Avant:[agent]vector3 = map{}
        loop:
            Sleep(3.0)
            var Bouge:int = 0
            var Plante:int = 0
            var Colle:int = 0
            var Detail:string = ""
            Lui := PositionCorps(P)
            for (Z : Jeu.Horde, C := Z.GetFortCharacter[], C.IsActive[]):
                Ici := PositionCorps(C)
                Loin := Distance(Ici, Lui)
                if (V := Avant[Z]):
                    if (Loin < 260.0):
                        set Colle += 1
                    else if (Distance(V, Ici) < 40.0):
                        set Plante += 1
                        if (T := zombie_comportement[Z.GetNPCBehavior[]], L := Round[Loin], Fo := Round[Ici.Forward], Le := Round[Ici.Left]):
                            set Detail += " [{L} F{Fo} L{Le} e{T.Echecs}]"
                    else:
                        set Bouge += 1
                if (set Avant[Z] = Ici) {}
            Print("ESSAI zombies : {Bouge} avancent, {Colle} au contact, {Plante} plantes{Detail}")
