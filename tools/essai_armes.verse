using { /Fortnite.com/AI }
using { /Fortnite.com/Characters }
using { /Fortnite.com/Game }
using { /UnrealEngine.com/Itemization }
using { /Verse.org/Simulation }
using { /Verse.org/SceneGraph }
using { /Verse.org/SpatialMath }

# Essai des armes en main : une à la fois dans la barre, un zombie tenu devant le joueur, on compte ce qu'il perd.
# Pendant ce temps, quelqu'un (ou le robot de tools/editeur/jouer.py) choisit la première case de la barre et tire.
essai := class:
    Jeu:jeu_zombie_device

    Faire()<suspends>:void =
        loop:
            if (J := Jeu.Joueurs()[0], P := J.GetFortCharacter[], P.IsActive[]) then break
            Sleep(0.5)
        Sleep(6.0)
        if (J := Jeu.Joueurs()[0], P := J.GetFortCharacter[]):
            if (P.TeleportTo[vector3{Left := 0.0, Up := 500.0, Forward := 3600.0}, MakeRotationFromYawPitchRollDegrees(0.0, 0.0, 0.0)]) {}
            var Attente:int = 0
            loop:
                if (Jeu.Horde.Length >= 1 or Attente > 40) then break
                set Attente += 1
                Sleep(1.0)
            Print("ESSAI30 pret, {Jeu.Horde.Length} zombies")
            for (Id : array{"arc", "pistolet", "mitraillette_bricolee", "revolver", "fusil_de_precision", "mitraillette", "fusil_d_assaut", "lance_roquettes", "lance_flammes", "fusil_laser"}):
                if (EcrireSauvegarde[J, AvecEquipement(LireSauvegarde(J), array{})]) {}
                Jeu.Arsenal().ToutDonner(J)
                Jeu.Donner(J, Id, 1)
                if (A := ArmePorteeDe[Id], A.Munition <> ""):
                    Jeu.Donner(J, A.Munition, 300)
                Jeu.Arsenal().Basculer(J, Id)
                Sleep(0.4)
                # On la met en main nous-mêmes : la case de la barre où Fortnite la range n'est pas toujours la même.
                for (O : (Jeu.Arsenal().Portes[J] or array{}), O.Id = Id, Prise := O.Item.GetComponent[item_component]):
                    Prise.Equip()
                Loin := if (Id = "tronconneuse" or Id = "katana") then 190.0 else 420.0
                var Coups:int = 0
                var Total:float = 0.0
                var Avant:float = -1.0
                var Tenue:string = ""
                for (N := 1..36):
                    Sleep(0.25)
                    P.SetHealth(P.GetMaxHealth())
                    Ici := PositionCorps(P)
                    Main := Jeu.Arsenal().EnMain(J)
                    if (Main = Id):
                        set Tenue = Id
                    if (Z := Jeu.Horde[0], C := Z.GetFortCharacter[], C.IsActive[]):
                        # Le zombie est remis pile sous le viseur : la caméra est décalée par rapport au corps, et un tir fin passait à côté.
                        Camera := P.GetGlobalViewTransform()
                        Axe := Camera.Rotation.GetForwardAxis()
                        Recul := Distance(vector3{Left := Camera.Translation.Left, Up := Ici.Up, Forward := Camera.Translation.Forward}, Ici)
                        Point := Camera.Translation + Axe * (Loin + Recul)
                        Vise := vector3{Left := Point.Left, Up := Ici.Up + 10.0, Forward := Point.Forward}
                        La := PositionCorps(C)
                        if (C.GetHealth() < 2000.0):
                            C.SetMaxHealth(9000.0)
                            C.SetHealth(9000.0)
                            set Avant = -1.0
                        else:
                            Vie := C.GetHealth()
                            if (Avant > 0.0, Vie < Avant - 0.5):
                                set Coups += 1
                                set Total += Avant - Vie
                            set Avant = Vie
                        if (Distance(vector3{Left := La.Left, Up := Vise.Up, Forward := La.Forward}, Vise) > 30.0):
                            if (C.TeleportTo[Vise, MakeRotationFromYawPitchRollDegrees(180.0, 0.0, 0.0)]) {}
                            if (C.GetMaxHealth() < 9000.0):
                                C.SetMaxHealth(9000.0)
                                C.SetHealth(9000.0)
                                set Avant = -1.0
                        Jeu.Bloquer(Z, 2.0)
                Print("ESSAI30 {Id} ({NomObjet(Id)}) : en main {if (Tenue = Id) then 1 else 0}, touches {Coups}, degats {Total}")
            if (EcrireSauvegarde[J, AvecEquipement(LireSauvegarde(J), array{})]) {}
            Jeu.Arsenal().ToutDonner(J)
            Print("ESSAI30 fini")
