using { /Fortnite.com/AI }
using { /Fortnite.com/Characters }
using { /Fortnite.com/Game }
using { /Verse.org/Simulation }
using { /Verse.org/SceneGraph }
using { /Verse.org/SpatialMath }

# Essai à deux joueurs (le second est un joueur de test de l'île) : étal du marchand, part des alliés, mise à terre.
essai := class:
    Jeu:jeu_zombie_device

    Etat(Quoi:string, A:player, B:player):void =
        SA := LireSauvegarde(A)
        SB := LireSauvegarde(B)
        Print("ESSAI28 {Quoi} : moi xp {SA.Xp} pieces {Combien(SA, "piece")} coffres {if (N := Jeu.Univers().CoffresDuJour[A]) then N else 0} | allie xp {SB.Xp} pieces {Combien(SB, "piece")} objets {SB.Objets.Length}")

    Faire()<suspends>:void =
        loop:
            if (J := Jeu.Joueurs()[0], P := J.GetFortCharacter[], P.IsActive[]) then break
            Sleep(0.5)
        Sleep(8.0)
        var Patience:int = 0
        loop:
            if (Jeu.Joueurs().Length >= 2 or Patience > 12) then break
            set Patience += 1
            Sleep(1.0)
        Sleep(3.0)
        Print("ESSAI28 joueurs : {Jeu.Joueurs().Length} apres {Patience} s, menus {Jeu.Menus.Length}")
        var Hote:?player = false
        var Autre:?player = false
        for (J : Jeu.Joueurs()):
            if (Jeu.Menus[J], C := J.GetFortCharacter[]):
                Print("ESSAI28 joueur avec personnage, vie {C.GetHealth()}, actif {if (C.IsActive[]) then 1 else 0}")
        if (A := Jeu.Joueurs()[0]):
            set Hote = option{A}
        if (B := Jeu.Joueurs()[1]):
            set Autre = option{B}
        if (A := Hote?, PA := A.GetFortCharacter[]):
            # L'étal du marchand, pour le voir.
            if (Qui := LesMarchands[0], M := Jeu.Menus[A]):
                Jeu.GagnerXp(A, 700)
                Jeu.Commerce().Remplir(Qui)
                set Jeu.Commerce().Present = option{Qui}
                Jeu.Donner(A, "piece", 60)
                M.Ouvrir(page_menu.Marchand)
                Print("ESSAI28 marchand")
                Sleep(4.0)
                M.Fermer()
                Print("ESSAI28 ecran")
                Sleep(12.0)
                M.Fermer()
                set Jeu.Commerce().Present = false
            if (B := Autre?, PB := B.GetFortCharacter[], C := CoffresDuMonde[7]):
                Ou := PositionDe(C)
                if (PA.TeleportTo[Ou + vector3{Left := 0.0, Up := 100.0, Forward := -200.0}, MakeRotationFromYawPitchRollDegrees(0.0, 0.0, 0.0)]) {}
                if (PB.TeleportTo[Ou + vector3{Left := 250.0, Up := 100.0, Forward := -200.0}, MakeRotationFromYawPitchRollDegrees(0.0, 0.0, 0.0)]) {}
                Sleep(3.0)
                Print("ESSAI28 ecart {Distance(PositionCorps(PA), PositionCorps(PB))}")
                Etat("avant coffre", A, B)
                Faux := entity{}
                Lueur := entity{}
                Jeu.AjouterAuMonde(Faux)
                coffre_ouvert{Jeu := Jeu, Rang := 7, Ferme := false, Objet := Faux, Lueur := Lueur, Lieu := C}.Quand(A)
                Sleep(1.0)
                Etat("apres coffre", A, B)
                # Un zombie tué par l'hôte : l'allié doit toucher la moitié de l'expérience.
                var Attente:int = 0
                loop:
                    if (Jeu.Horde.Length >= 1 or Attente > 45) then break
                    set Attente += 1
                    Sleep(1.0)
                if (Z := Jeu.Horde[0], ZC := Z.GetFortCharacter[]):
                    if (ZC.TeleportTo[PositionCorps(PA) + vector3{Left := 0.0, Up := 20.0, Forward := 200.0}, MakeRotationFromYawPitchRollDegrees(180.0, 0.0, 0.0)]) {}
                    Sleep(0.5)
                    Etat("avant zombie", A, B)
                    Jeu.Blesser(Z, 5000.0, option{A})
                    Sleep(1.5)
                    Etat("apres zombie", A, B)
                else:
                    Print("ESSAI28 pas de zombie apres {Attente} s")
                # L'hôte tombe : avec un allié debout, il doit être à terre et non éliminé.
                PA.Damage(5000.0)
                Sleep(1.5)
                Print("ESSAI28 a terre : {if (PA.IsDownButNotOut[]) then 1 else 0}, actif {if (PA.IsActive[]) then 1 else 0}, vie {PA.GetHealth()}")
            else:
                Print("ESSAI28 pas de second joueur. Equipe : {Jeu.TailleEquipe(A)}")
                Sleep(6.0)
                PA.Damage(5000.0)
                Sleep(1.5)
                Print("ESSAI28 a terre : {if (PA.IsDownButNotOut[]) then 1 else 0}, actif {if (PA.IsActive[]) then 1 else 0}, vie {PA.GetHealth()}")
                Sleep(8.0)
        Print("ESSAI28 fini")
