using { /Fortnite.com/AI }
using { /Fortnite.com/Characters }
using { /Fortnite.com/Game }
using { /Verse.org/Simulation }
using { /Verse.org/SceneGraph }
using { /Verse.org/SpatialMath }

# Essai du sac en grille et du nouvel écran de jeu.
essai := class:
    Jeu:jeu_zombie_device

    Faire()<suspends>:void =
        loop:
            if (J := Jeu.Joueurs()[0], P := J.GetFortCharacter[], P.IsActive[]) then break
            Sleep(0.5)
        Sleep(6.0)
        if (J := Jeu.Joueurs()[0]):
            Jeu.GagnerXp(J, 300)
            for (I -> Id : Bruts + Composants, I < 44):
                Jeu.Donner(J, Id, 7 + 23 * I)
            Jeu.Donner(J, "piece", 345)
            Print("ESSAI18 pret")
            Sleep(10.0)
            if (M := Jeu.Menus[J]):
                M.Ouvrir(page_menu.Sac)
                Print("ESSAI18 sac")
                Sleep(40.0)
                M.Fermer()
            Print("ESSAI18 fini")
