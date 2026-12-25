using { /Fortnite.com/AI }
using { /Fortnite.com/Characters }
using { /Fortnite.com/Game }
using { /Verse.org/Simulation }
using { /Verse.org/SceneGraph }
using { /Verse.org/SpatialMath }

# Essai de la page Fabriquer en cartes.
essai := class:
    Jeu:jeu_zombie_device

    Faire()<suspends>:void =
        loop:
            if (J := Jeu.Joueurs()[0], P := J.GetFortCharacter[], P.IsActive[]) then break
            Sleep(0.5)
        Sleep(6.0)
        if (J := Jeu.Joueurs()[0]):
            Jeu.GagnerXp(J, 6000)
            for (T : ToutesTechnos, T.Niveau >= 1, T.Niveau <= 12, not T.Special?):
                Jeu.Debloquer(J, T.Id)
            for (Id : array{"bois", "pierre", "fibre", "os", "viande", "legume", "eau", "corde"}):
                Jeu.Donner(J, Id, 40)
            Jeu.Donner(J, "camp_mobile", 1)
            Sleep(4.0)
            if (M := Jeu.Menus[J]):
                M.Ouvrir(page_menu.Fabrication)
                Print("ESSAI23 craft 1")
                Sleep(25.0)
                set M.Numero = 3
                M.Dessiner()
                Print("ESSAI23 craft 3")
                Sleep(25.0)
                M.Fermer()
            Print("ESSAI23 fini")
