using { /Fortnite.com/AI }
using { /Fortnite.com/Characters }
using { /Fortnite.com/Game }
using { /Verse.org/Simulation }
using { /Verse.org/SceneGraph }
using { /Verse.org/SpatialMath }

# Essai des pages Bâtir et Fabriquer avec toutes les images.
essai := class:
    Jeu:jeu_zombie_device

    Faire()<suspends>:void =
        loop:
            if (J := Jeu.Joueurs()[0], P := J.GetFortCharacter[], P.IsActive[]) then break
            Sleep(0.5)
        Sleep(6.0)
        if (J := Jeu.Joueurs()[0]):
            Jeu.GagnerXp(J, 40000)
            for (T : ToutesTechnos, T.Niveau >= 1, T.Niveau <= 34, not T.Special?):
                Jeu.Debloquer(J, T.Id)
            for (Id : array{"bois", "pierre", "fibre", "os", "ferraille", "corde", "planche", "clou", "lingot_de_fer", "tissu"}):
                Jeu.Donner(J, Id, 60)
            Jeu.Donner(J, "camp_mobile", 1)
            Sleep(4.0)
            if (M := Jeu.Menus[J]):
                for (Page : array{3}):
                    M.Ouvrir(page_menu.Construction)
                    set M.Numero = Page
                    M.Dessiner()
                    Print("ESSAI26 batir {Page}")
                    Sleep(16.0)
                for (Id : array{"batte", "arc", "pistolet", "grenade", "fleche_enflammee", "gourde", "jumelles", "effet_feu", "ragout", "hachette_de_lancer"}):
                    Jeu.Donner(J, Id, 2)
                Jeu.Arsenal().Basculer(J, "batte")
                Jeu.Donner(J, "balle_legere", 40)
                M.Ouvrir(page_menu.Equipement)
                Print("ESSAI26 equiper 1")
                Sleep(16.0)
                set M.Numero = 2
                M.Dessiner()
                Print("ESSAI26 equiper 2")
                Sleep(16.0)
                for (Page : array{5}):
                    M.Ouvrir(page_menu.Fabrication)
                    set M.Numero = Page
                    M.Dessiner()
                    Print("ESSAI26 craft {Page}")
                    Sleep(16.0)
                M.Ouvrir(page_menu.Broyeur)
                Print("ESSAI26 broyeur")
                Sleep(14.0)
                M.Fermer()
            Print("ESSAI26 fini")
