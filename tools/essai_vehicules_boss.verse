using { /Fortnite.com/AI }
using { /Fortnite.com/Characters }
using { /Fortnite.com/Devices }
using { /Fortnite.com/Game }
using { /Fortnite.com/Vehicles }
using { /Verse.org/Simulation }
using { /Verse.org/SceneGraph }
using { /Verse.org/SpatialMath }

# Essai des 19 véhicules (ils sortent devant un garage posé pour l'essai) et des 6 boss après le Livreur
# (réveillés à leur nid avec leur invention dans le sac, puis achevés par l'essai). La sauvegarde est remise à la fin.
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
            Jeu.Donner(J, "essence", 200)
            if (Garage := Jeu.Base().LePlusPresDe["garage"]):
                if (P.TeleportTo[Garage.Position + vector3{Left := -650.0, Up := 150.0, Forward := -1300.0}, MakeRotationFromYawPitchRollDegrees(0.0, 0.0, 0.0)]) {}
                Print("ESSAI32 garage en {Garage.Position.Forward} {Garage.Position.Left} {Garage.Position.Up}")
            Sleep(2.0)
            var Sortis:int = 0
            for (V : Vehicules):
                Jeu.Univers().Sortir(J, V)
                Sleep(2.6)
                if (Appareil := Jeu.VehiculeDe[V.Appareil]):
                    if (Auto := Appareil.Vehicle?):
                        T := Auto.GetTransform().Translation
                        set Sortis += 1
                        Print("ESSAI32 vehicule {V.Id} ({NomObjet(V.Id)}) : sorti, vie {Auto.GetHealth()}, en {T.X} {T.Y} {T.Z}")
                    else:
                        Print("ESSAI32 vehicule {V.Id} ({NomObjet(V.Id)}) : PAS SORTI")
                    Sleep(1.2)
                    Appareil.DestroyVehicle()
                else:
                    Print("ESSAI32 vehicule {V.Id} : PAS D'APPAREIL {V.Appareil}")
            Print("ESSAI32 vehicules sortis {Sortis} sur {Vehicules.Length}")
            # Les boss, un par un.
            for (B : LesBoss, B.Id <> "boss_livreur", N : NidsDeBoss, N.Id = B.Id):
                Ici := vector3{Left := -N.Y, Up := N.Z, Forward := N.X}
                if (P.TeleportTo[Ici + vector3{Left := 350.0, Up := 400.0, Forward := -900.0}, MakeRotationFromYawPitchRollDegrees(0.0, 0.0, 0.0)]) {}
                Sleep(2.5)
                Jeu.Donner(J, B.Invention, 1)
                Jeu.Univers().Affronter(J, B, Ici)
                Sleep(6.0)
                if (Z := Jeu.Univers().BossAgent?, C := Z.GetFortCharacter[], C.IsActive[]):
                    Print("ESSAI32 boss {B.Nom} : apparu, vie {C.GetHealth()} sur {C.GetMaxHealth()}")
                    Sleep(6.0)
                    Print("ESSAI32 boss {B.Nom} : apres 6 s, vie {C.GetHealth()}")
                    C.Damage(9999999.0)
                else:
                    Print("ESSAI32 boss {B.Nom} : PAS APPARU")
                Sleep(3.5)
                Sac := LireSauvegarde(J)
                Print("ESSAI32 boss {B.Nom} : battu {if (Connait[Sac, B.Id]) then 1 else 0}, plan {NomObjet(B.Recompense)} {if (Connait[Sac, B.Recompense]) then 1 else 0}, noyaux {Combien(Sac, "noyau_de_boss")}, encore en cours {if (Jeu.Univers().BossEnCours?) then 1 else 0}")
            # On remet tout comme avant.
            Gardees := for (Piece : Jeu.Base().Pieces, not (Piece.Donnee.Id = "garage" and Piece.Donnee.X = 9 and Piece.Donnee.Y = 9)) do Piece
            for (Piece : Jeu.Base().Pieces, Piece.Donnee.Id = "garage", Piece.Donnee.X = 9, Piece.Donnee.Y = 9):
                Piece.Objet.RemoveFromParent()
            set Jeu.Base().Pieces = Gardees
            if (P.TeleportTo[vector3{Left := 0.0, Up := 500.0, Forward := 3600.0}, MakeRotationFromYawPitchRollDegrees(0.0, 0.0, 0.0)]) {}
            if (EcrireSauvegarde[J, Avant]) {}
            Jeu.Arsenal().ToutDonner(J)
            P.SetVulnerability(true)
            Jeu.Rafraichir(J)
            Print("ESSAI32 fini, pieces {Jeu.Base().Pieces.Length}")
