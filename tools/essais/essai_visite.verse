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

    # Une visite de toutes les régions, à hauteur de joueur, puis une nuit dans une petite maison.
    Faire()<suspends>:void =
        loop:
            if (J := Jeu.Joueurs()[0], P := J.GetFortCharacter[], P.IsActive[]) then break
            Sleep(0.5)
        Sleep(6.0)
        if (J := Jeu.Joueurs()[0], P := J.GetFortCharacter[]):
            if (EcrireSauvegarde[J, sauvegarde_joueur{}]) {}
            P.SetVulnerability(false)
            Print("ESSAI visite debut")
            for (V : array{("banlieue 0", 0.0, 0.0), ("banlieue 1", 7000.0, 4500.0), ("banlieue 2", -7500.0, -5000.0), ("centre 0", 0.0, 26800.0), ("centre 1", 7000.0, 31300.0), ("centre 2", -7500.0, 21800.0), ("marais 0", -31800.0, 0.0), ("marais 1", -24800.0, 4500.0), ("marais 2", -39300.0, -5000.0), ("port 0", -31800.0, 26800.0), ("port 1", -24800.0, 31300.0), ("port 2", -39300.0, 21800.0), ("campagne 0", -31800.0, -28000.0), ("campagne 1", -24800.0, -23500.0), ("campagne 2", -39300.0, -33000.0), ("montagne 0", 0.0, -30000.0), ("montagne 1", 7000.0, -25500.0), ("montagne 2", -7500.0, -35000.0), ("militaire 0", 31800.0, -28000.0), ("militaire 1", 38800.0, -23500.0), ("militaire 2", 24300.0, -33000.0), ("foret 0", 31800.0, 0.0), ("foret 1", 38800.0, 4500.0), ("foret 2", 24300.0, -5000.0), ("contamine 0", 31800.0, 26800.0), ("contamine 1", 38800.0, 31300.0), ("contamine 2", 24300.0, 21800.0)}):
                Ou0 := vector3{Left := -V(2), Up := 0.0, Forward := V(1)}
                Haut := SolConnu(Ou0)
                var Fait:logic = false
                for (N := 0..7, not Fait?):
                    if (P.TeleportTo[vector3{Left := Ou0.Left + 350.0 * N, Up := Haut + 130.0, Forward := Ou0.Forward}, NouvelleRotation(Mod[N, 4] or 0)]):
                        set Fait = true
                    else:
                        Sleep(0.1)
                Print("ESSAI visite {V(0)} {if (Fait?) then "ok" else "RATE"}")
                Sleep(11.0)
            Print("ESSAI visite fin")
            if (P.TeleportTo[vector3{Left := -300.0, Up := 120.0, Forward := -300.0}, NouvelleRotation(0)]) {}
            if (EcrireSauvegarde[J, sauvegarde_joueur{}]) {}
            Print("ESSAI remise a zero")
