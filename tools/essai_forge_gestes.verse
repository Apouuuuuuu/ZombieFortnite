using { /Fortnite.com/AI }
using { /Fortnite.com/Characters }
using { /Fortnite.com/Game }
using { /Verse.org/Simulation }
using { /Verse.org/SceneGraph }
using { /Verse.org/SpatialMath }

# Essai de la page Équiper (forge) et des gestes de coup des zombies.
essai := class:
    Jeu:jeu_zombie_device

    Faire()<suspends>:void =
        loop:
            if (J := Jeu.Joueurs()[0], P := J.GetFortCharacter[], P.IsActive[]) then break
            Sleep(0.5)
        Sleep(6.0)
        if (J := Jeu.Joueurs()[0]):
            Jeu.GagnerXp(J, 300)
            Jeu.Debloquer(J, "etabli")
            Jeu.Debloquer(J, "batte")
            Jeu.Debloquer(J, "couteau_en_silex")
            Jeu.Debloquer(J, "hachette_de_lancer")
            for (Id : array{"bois", "pierre", "os", "corde", "fibre"}):
                Jeu.Donner(J, Id, 120)
            Jeu.Donner(J, "piece", 400)
            Jeu.Donner(J, "camp_mobile", 1)
            Jeu.Fabriquer(J, "batte", 1)
            Jeu.Fabriquer(J, "couteau_en_silex", 1)
            Jeu.Fabriquer(J, "hachette_de_lancer", 2)
            for (N := 1..3):
                Jeu.Ameliorer(J, "batte")
            if (M := Jeu.Menus[J]):
                M.Ouvrir(page_menu.Equipement)
                Print("ESSAI17 equiper")
                Sleep(16.0)
                M.Fermer()
            if (P := J.GetFortCharacter[]):
                if (P.TeleportTo[vector3{Left := 0.0, Up := 500.0, Forward := 3600.0}, MakeRotationFromYawPitchRollDegrees(0.0, 0.0, 0.0)]) {}
                var Attente:int = 0
                loop:
                    if (Jeu.Horde.Length >= 2 or Attente > 40) then break
                    set Attente += 1
                    Sleep(1.0)
                Print("ESSAI17 dehors, {Jeu.AnimsCoup.Length} gestes, {Jeu.Horde.Length} zombies apres {Attente} s")
                for (N := 1..70):
                    Sleep(0.75)
                    P.SetHealth(P.GetMaxHealth())
                    Ici := PositionCorps(P)
                    var Rang:int = 0
                    var Pres:int = 0
                    for (Z : Jeu.Horde, C := Z.GetFortCharacter[], C.IsActive[], Rang < 3):
                        # On les amène devant le joueur, à portée de coup.
                        if (Distance(PositionCorps(C), Ici) > 420.0):
                            if (C.TeleportTo[Ici + vector3{Left := -150.0 + 150.0 * Rang, Up := 30.0, Forward := 300.0}, MakeRotationFromYawPitchRollDegrees(180.0, 0.0, 0.0)]) {}
                        else if (Tete := zombie_comportement[Z.GetNPCBehavior[]]):
                            Tete.Geste(C)
                            set Pres += 1
                        set Rang += 1
                    if (Mod[N, 8] = 0):
                        Print("ESSAI17 tour {N} : {Jeu.Horde.Length} zombies, {Pres} tout pres")
            Print("ESSAI17 fini")
