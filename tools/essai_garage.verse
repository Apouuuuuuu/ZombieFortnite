using { /Fortnite.com/AI }
using { /Fortnite.com/Characters }
using { /Fortnite.com/Devices }
using { /Fortnite.com/Game }
using { /Fortnite.com/Vehicles }
using { /Verse.org/Simulation }
using { /Verse.org/SceneGraph }
using { /Verse.org/SpatialMath }

# Le garage posé contre une haie : le véhicule doit sortir d'un autre côté.
essai := class:
    Jeu:jeu_zombie_device

    Faire()<suspends>:void =
        loop:
            if (J := Jeu.Joueurs()[0], P := J.GetFortCharacter[], P.IsActive[]) then break
            Sleep(0.5)
        Sleep(6.0)
        if (J := Jeu.Joueurs()[0], P := J.GetFortCharacter[]):
            Avant := LireSauvegarde(J)
            P.SetVulnerability(false)
            for (G : ToutesPieces + PiecesNouvelles, G.Id = "garage"):
                Jeu.Base().Creer(piece_sauvee{Id := G.Id, X := 9, Y := 9, Etage := 0, Quart := 0}, G)
            Jeu.Donner(J, "essence", 50)
            if (Garage := Jeu.Base().LePlusPresDe["garage"]):
                if (P.TeleportTo[Garage.Position + vector3{Left := 0.0, Up := 150.0, Forward := -2200.0}, MakeRotationFromYawPitchRollDegrees(0.0, 0.0, 0.0)]) {}
                Sleep(2.0)
                for (V : Vehicules, V.Id = "quad" or V.Id = "camion" or V.Id = "char_d_assaut" or V.Id = "voiture" or V.Id = "autogire" or V.Id = "forteresse_roulante" or V.Id = "pick_up" or V.Id = "moto_a_energie", Appareil := Jeu.VehiculeDe[V.Appareil]):
                    Debut := Combien(LireSauvegarde(J), "essence")
                    Jeu.Univers().Sortir(J, V)
                    var Demis:int = 0
                    loop:
                        Sleep(0.5)
                        set Demis += 1
                        if (Appareil.Vehicle? or Demis >= 50) then break
                    Sleep(1.0)
                    if (Auto := Appareil.Vehicle?):
                        T := Auto.GetTransform().Translation
                        Print("ESSAI35 {V.Id} : sorti au bout de {Demis} demi-secondes en {T.X} {T.Y} {T.Z} (garage {Garage.Position.Forward} {0.0 - Garage.Position.Left}), vie {Auto.GetHealth()}, essence {Debut} -> {Combien(LireSauvegarde(J), "essence")}")
                    else:
                        Print("ESSAI35 {V.Id} : PAS SORTI, essence {Debut} -> {Combien(LireSauvegarde(J), "essence")}")
                    Sleep(4.0)
                    Appareil.DestroyVehicle()
                    Appareil.Disable()
            Gardees := for (Piece : Jeu.Base().Pieces, not (Piece.Donnee.Id = "garage" and Piece.Donnee.X = 9 and Piece.Donnee.Y = 9)) do Piece
            for (Piece : Jeu.Base().Pieces, Piece.Donnee.Id = "garage", Piece.Donnee.X = 9, Piece.Donnee.Y = 9):
                Piece.Objet.RemoveFromParent()
            set Jeu.Base().Pieces = Gardees
            if (P.TeleportTo[vector3{Left := 0.0, Up := 500.0, Forward := 3600.0}, MakeRotationFromYawPitchRollDegrees(0.0, 0.0, 0.0)]) {}
            if (EcrireSauvegarde[J, Avant]) {}
            Jeu.Arsenal().ToutDonner(J)
            P.SetVulnerability(true)
            Jeu.Rafraichir(J)
            Print("ESSAI35 fini, pieces {Jeu.Base().Pieces.Length}")
