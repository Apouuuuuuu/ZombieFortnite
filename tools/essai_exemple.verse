using { /Fortnite.com/AI }
using { /Fortnite.com/Characters }
using { /Fortnite.com/Game }
using { /Verse.org/Simulation }
using { /Verse.org/SpatialMath }

essai := class:
    Jeu:jeu_zombie_device

    Riche(J:player, Depart:sauvegarde_joueur):void =
        var O:[string]int = map{}
        for (Id : Bruts + Composants):
            set O = Ajouter(O, Id, 9000)
        var Tech:[string]logic = map{}
        for (T : ToutesTechnos):
            if (set Tech[T.Id] = true) {}
        if (EcrireSauvegarde[J, sauvegarde_joueur{Objets := O, Technos := Tech, Xp := 34000, NuitsSurvecues := Depart.NuitsSurvecues}]) {}

    Remettre(J:player):void =
        var O:[string]int = LireSauvegarde(J).Objets
        for (Id : Bruts + Composants):
            if (set O[Id] = 9000) {}
        if (EcrireSauvegarde[J, Copie(LireSauvegarde(J), ?Objets := O)]) {}

    Faire()<suspends>:void =
        loop:
            if (J := Jeu.Joueurs()[0], P := J.GetFortCharacter[], P.IsActive[]) then break
            Sleep(0.5)
        Sleep(6.0)
        if (J := Jeu.Joueurs()[0], P := J.GetFortCharacter[]):
            Avant := LireSauvegarde(J)
            Print("ESSAI4 depart xp {Avant.Xp}")
            P.SetVulnerability(false)
            Riche(J, Avant)
            Print("ESSAI4 riche niveau {NiveauDe(LireSauvegarde(J).Xp)} technos {ToutesTechnos.Length}")
            if (P.TeleportTo[vector3{Left := 2350.0, Up := 1500.0, Forward := 0.0}, NouvelleRotation(1)]) {}
            # Toutes les pièces, une par case.
            var X:int = -10
            var Y:int = -10
            var Posees:int = 0
            LesPieces := ToutesPieces + PiecesNouvelles
            for (G : LesPieces, G.Place = place_piece.Objet, Y <= 10):
                Jeu.Base().Creer(piece_sauvee{Id := G.Id, X := X, Y := Y, Etage := 0, Quart := 0}, G)
                set Posees += 1
                Sleep(0.0)
                set X += 2
                if (X > 10):
                    set X = -10
                    set Y += 2
            Print("ESSAI4 pieces posees {Posees} sur {LesPieces.Length}, vivantes {Jeu.Base().Pieces.Length}")
            Sleep(3.0)
            # Tout fabriquer une fois.
            var Rates:int = 0
            var Bons:int = 0
            var K:int = 0
            for (T : Jeu.RecettesConnues(LireSauvegarde(J))):
                set K += 1
                Sleep(0.0)
                if (Mod[K, 12] = 0):
                    Remettre(J)
                    Sleep(0.0)
                A := Combien(LireSauvegarde(J), T.Id)
                Jeu.Fabriquer(J, T.Id, 1)
                B := Combien(LireSauvegarde(J), T.Id)
                if (B > A or T.Id = "fleche"):
                    set Bons += 1
                else:
                    set Rates += 1
                    Paye := if (Payer[LireSauvegarde(J).Objets, T.Cout]) then "payable" else "trop cher"
                    Station := if (T.Station = "" or Jeu.Base().StationPrete[J, T.Station]) then "" else " station {T.Station} absente"
                    Print("ESSAI4 RATE {T.Id} niveau {T.Niveau} {Paye}{Station}")
            Print("ESSAI4 fabriques {Bons} rates {Rates}")
            Print("ESSAI4 courant {Jeu.Combat().Demande} sur {Jeu.Combat().Produit} allume {if (Jeu.Combat().Allume?) then 1 else 0}, vie max {P.GetMaxHealth()} bouclier {P.GetMaxShield()}")
            Print("ESSAI4 VUE")
            Sleep(20.0)
            # Toutes les armes, une par une, en main.
            Sac := LireSauvegarde(J)
            if (EcrireSauvegarde[J, AvecEquipement(Sac, array{})]) {}
            Jeu.Arsenal().ToutDonner(J)
            var Vides:string = ""
            var Armes:int = 0
            for (A : ArmesNouvelles):
                Jeu.Arsenal().Basculer(J, A.Id)
                Sleep(0.05)
                var Trouve:logic = false
                if (L := Jeu.Arsenal().Portes[J]):
                    for (O : L, O.Id = A.Id, O.Item.GetParent[]):
                        set Trouve = true
                if (Trouve?):
                    set Armes += 1
                else:
                    set Vides += " {A.Id}({Combien(LireSauvegarde(J), A.Id)})"
                if (Jeu.Dans[LireSauvegarde(J).Equipement, A.Id]):
                    Jeu.Arsenal().Basculer(J, A.Id)
            Print("ESSAI4 armes en main {Armes} sur {ArmesNouvelles.Length}, vides :{Vides}")
            for (Piece : Jeu.Base().Pieces):
                Sleep(0.0)
                Jeu.UtiliserPiece(J, Piece)
                if (M := Jeu.Menus[J]):
                    M.Fermer()
            Print("ESSAI4 pieces utilisees")
            for (Piece : Jeu.Base().Pieces):
                Piece.Objet.RemoveFromParent()
            set Jeu.Base().Pieces = array{}
            if (EcrireSauvegarde[J, AvecXp(Avant, if (Avant.Xp < 5) then 1 else 0)]) {}
            P.SetVulnerability(true)
            Jeu.Arsenal().ToutDonner(J)
            Print("ESSAI4 fini")
