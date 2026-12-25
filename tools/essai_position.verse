using { /Fortnite.com/AI }
using { /Fortnite.com/Characters }
using { /Fortnite.com/Game }
using { /Verse.org/Simulation }
using { /Verse.org/SpatialMath }

essai := class:
    Jeu:jeu_zombie_device

    Faire()<suspends>:void =
        loop:
            if (J := Jeu.Joueurs()[0], P := J.GetFortCharacter[], P.IsActive[]) then break
            Sleep(0.5)
        Sleep(10.0)
        if (J := Jeu.Joueurs()[0], P := J.GetFortCharacter[]):
            Corps := PositionCorps(P)
            Camera := P.GetGlobalViewTransform()
            Devant := Camera.Rotation.GetForwardAxis()
            Plat := vector3{Left := Devant.Left, Up := 0.0, Forward := Devant.Forward}.MakeUnitVector()
            Print("ESSAI10 camera a {Floor[Distance(Corps, Camera.Translation)] or 0} cm du corps")
            Jeu.PoserObjet("bois", Corps + Plat * 220.0 + vector3{Left := 0.0, Up := -90.0, Forward := 0.0}, -1)
            Jeu.PoserObjet("pierre", Corps + Plat * 600.0 + vector3{Left := 0.0, Up := -90.0, Forward := 0.0}, -1)
            Sleep(2.0)
            Print("ESSAI10 bois {Combien(LireSauvegarde(J), "bois")} pierre {Combien(LireSauvegarde(J), "pierre")} mission {LireSauvegarde(J).MissionCompte}")
            Venu := Jeu.Generer(0, Corps + Plat * 500.0 + vector3{Left := 0.0, Up := 60.0, Forward := 0.0}, 60.0)
            if (Z := Venu?, C := Z.GetFortCharacter[]):
                if (T := zombie_comportement[Z.GetNPCBehavior[]]):
                    T.Facher(60.0)
                for (N := 1..10):
                    Sleep(1.5)
                    Print("ESSAI10 zombie a {Floor[Distance(PositionCorps(C), PositionCorps(P))] or 0} cm, moi {P.GetHealth()}")
            Print("ESSAI10 fini")
