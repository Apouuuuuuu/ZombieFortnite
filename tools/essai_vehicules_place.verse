using { /Fortnite.com/AI }
using { /Fortnite.com/Characters }
using { /Fortnite.com/Devices }
using { /Fortnite.com/Game }
using { /Fortnite.com/Vehicles }
using { /Verse.org/Simulation }
using { /Verse.org/SceneGraph }
using { /Verse.org/SpatialMath }

# Pourquoi 12 véhicules sur 19 ne sortent pas : on essaie trois façons, sur une place dégagée.
essai := class:
    Jeu:jeu_zombie_device

    La(Appareil:vehicle_spawner_device)<transacts>:string =
        if (Auto := Appareil.Vehicle?):
            T := Auto.GetTransform().Translation
            "oui en {T.X} {T.Y} {T.Z}"
        else:
            "non"

    Faire()<suspends>:void =
        loop:
            if (J := Jeu.Joueurs()[0], P := J.GetFortCharacter[], P.IsActive[]) then break
            Sleep(0.5)
        Sleep(6.0)
        if (J := Jeu.Joueurs()[0], P := J.GetFortCharacter[]):
            Avant := LireSauvegarde(J)
            P.SetVulnerability(false)
            for (G : ToutesPieces + PiecesNouvelles, G.Id = "garage"):
                Jeu.Base().Creer(piece_sauvee{Id := G.Id, X := 4, Y := 9, Etage := 0, Quart := 0}, G)
            Jeu.Donner(J, "essence", 300)
            if (Garage := Jeu.Base().LePlusPresDe["garage"]):
                if (P.TeleportTo[Garage.Position + vector3{Left := -650.0, Up := 150.0, Forward := -1500.0}, MakeRotationFromYawPitchRollDegrees(0.0, 0.0, 0.0)]) {}
                Print("ESSAI33 garage en {Garage.Position.Forward} {Garage.Position.Left} {Garage.Position.Up}")
                Sleep(2.0)
                for (V : Vehicules, V.Id <> "moto", V.Id <> "barque_a_moteur", V.Id <> "buggy", V.Id <> "caddie", V.Id <> "planche_de_surf", V.Id <> "hydroglisseur", V.Id <> "moto_du_fantome", Appareil := Jeu.VehiculeDe[V.Appareil]):
                    # 1. Comme le jeu le fait.
                    Jeu.Univers().Sortir(J, V)
                    Sleep(4.0)
                    Un := La(Appareil)
                    var Deux:string = "-"
                    var Trois:string = "-"
                    if (not Appareil.Vehicle?):
                        # 2. En laissant du temps entre l'allumage et la sortie.
                        Appareil.Enable()
                        Sleep(1.5)
                        Appareil.RespawnVehicle()
                        Sleep(4.0)
                        set Deux = La(Appareil)
                    if (not Appareil.Vehicle?):
                        # 3. Deux mètres et demi au-dessus du sol.
                        Place := Garage.Position + vector3{Left := -650.0, Up := 280.0, Forward := 0.0}
                        DeplacerAppareil(Appareil, Place.Forward, Place.Left, Place.Up, 0.0)
                        Sleep(1.0)
                        Appareil.RespawnVehicle()
                        Sleep(4.0)
                        set Trois = La(Appareil)
                    Print("ESSAI33 {V.Id} : normal {Un} | attente {Deux} | en l'air {Trois}")
                    Sleep(1.5)
                    Appareil.DestroyVehicle()
                    Appareil.Disable()
            Gardees := for (Piece : Jeu.Base().Pieces, not (Piece.Donnee.Id = "garage" and Piece.Donnee.X = 4 and Piece.Donnee.Y = 9)) do Piece
            for (Piece : Jeu.Base().Pieces, Piece.Donnee.Id = "garage", Piece.Donnee.X = 4, Piece.Donnee.Y = 9):
                Piece.Objet.RemoveFromParent()
            set Jeu.Base().Pieces = Gardees
            if (P.TeleportTo[vector3{Left := 0.0, Up := 500.0, Forward := 3600.0}, MakeRotationFromYawPitchRollDegrees(0.0, 0.0, 0.0)]) {}
            if (EcrireSauvegarde[J, Avant]) {}
            Jeu.Arsenal().ToutDonner(J)
            P.SetVulnerability(true)
            Jeu.Rafraichir(J)
            Print("ESSAI33 fini, pieces {Jeu.Base().Pieces.Length}")
