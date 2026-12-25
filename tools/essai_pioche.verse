using { /Fortnite.com/AI }
using { /Fortnite.com/Characters }
using { /Fortnite.com/Game }
using { /Verse.org/Simulation }
using { /Verse.org/SceneGraph }
using { /Verse.org/SpatialMath }

# Essai de la pioche de combat : un zombie tenu devant le joueur, on note sa vie pendant que le joueur frappe.
essai := class:
    Jeu:jeu_zombie_device

    Faire()<suspends>:void =
        loop:
            if (J := Jeu.Joueurs()[0], P := J.GetFortCharacter[], P.IsActive[]) then break
            Sleep(0.5)
        Sleep(6.0)
        if (J := Jeu.Joueurs()[0], P := J.GetFortCharacter[]):
            Jeu.Donner(J, "bois", 60)
            Jeu.Donner(J, "pierre", 60)
            if (M := Jeu.Menus[J]):
                Jeu.Debloquer(J, "pioche_en_pierre")
                Jeu.Debloquer(J, "hache_en_pierre")
                M.Ouvrir(page_menu.Fabrication)
                Print("ESSAI24 craft")
                Sleep(14.0)
                M.Fermer()
            if (P.TeleportTo[vector3{Left := 0.0, Up := 500.0, Forward := 3600.0}, MakeRotationFromYawPitchRollDegrees(0.0, 0.0, 0.0)]) {}
            var Attente:int = 0
            loop:
                if (Jeu.Horde.Length >= 1 or Attente > 40) then break
                set Attente += 1
                Sleep(1.0)
            for (Phase := 1..2):
                if (Phase = 2):
                    Jeu.Fabriquer(J, "hache_en_pierre", 1)
                Print("ESSAI24 phase {Phase} : bonus {Jeu.BonusDePioche(LireSauvegarde(J))}")
                var Avant:float = -1.0
                for (N := 1..36):
                    Sleep(0.5)
                    P.SetHealth(P.GetMaxHealth())
                    Ici := PositionCorps(P)
                    if (Z := Jeu.Horde[0], C := Z.GetFortCharacter[], C.IsActive[]):
                        if (Distance(PositionCorps(C), Ici) > 260.0):
                            if (C.TeleportTo[Ici + vector3{Left := 0.0, Up := 20.0, Forward := 170.0}, MakeRotationFromYawPitchRollDegrees(180.0, 0.0, 0.0)]) {}
                            C.SetMaxHealth(2000.0)
                            C.SetHealth(2000.0)
                        Jeu.Bloquer(Z, 2.0)
                        Vie := C.GetHealth()
                        if (Avant > 0.0, Vie < Avant - 0.5):
                            Print("ESSAI24 phase {Phase} coup : -{Avant - Vie}")
                        set Avant = Vie
            Print("ESSAI24 fini")
