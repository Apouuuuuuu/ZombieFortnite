using { /Fortnite.com/AI }
using { /Fortnite.com/Characters }
using { /Fortnite.com/Game }
using { /Verse.org/Simulation }
using { /Verse.org/SceneGraph }
using { /Verse.org/SpatialMath }

# Essai des noms et des images repris de Fortnite : armes, armes à lancer, repas.
essai := class:
    Jeu:jeu_zombie_device

    Faire()<suspends>:void =
        loop:
            if (J := Jeu.Joueurs()[0], P := J.GetFortCharacter[], P.IsActive[]) then break
            Sleep(0.5)
        Sleep(6.0)
        if (J := Jeu.Joueurs()[0]):
            Jeu.GagnerXp(J, 300)
            for (Id : array{"arc", "faux", "pistolet", "fusil_a_pompe", "tronconneuse", "fronde", "sarbacane", "hachette_de_lancer", "javelot", "bolas", "cor_de_guerre", "couteaux_de_lancer", "leurre_sonore", "cocktail_incendiaire", "bombe_a_clous", "grenade", "grenade_electrique", "bombe_collante", "grenade_tesla", "disque_a_energie", "balise_de_frappe", "ragout", "pain", "barre_energetique", "trousse_de_soin", "potion_de_bouclier", "festin", "stimulant", "pizza", "seringue_de_combat", "chocolat_chaud", "grande_potion_de_bouclier", "ration_militaire", "pilule_antitoxique", "banquet_du_survivant"}):
                Jeu.Donner(J, Id, 3)
            Jeu.Debloquer(J, "batte")
            Jeu.Debloquer(J, "couteau_en_silex")
            Jeu.Donner(J, "bois", 30)
            Jeu.Donner(J, "pierre", 30)
            Jeu.Donner(J, "fibre", 30)
            Jeu.Fabriquer(J, "batte", 1)
            Jeu.Fabriquer(J, "couteau_en_silex", 1)
            Jeu.Arsenal().Basculer(J, "javelot")
            Jeu.Arsenal().Basculer(J, "ragout")
            var Sans:string = ""
            for (Id : array{"arc", "faux", "pistolet", "fronde", "sarbacane", "hachette_de_lancer", "javelot", "bolas", "cor_de_guerre", "couteaux_de_lancer", "leurre_sonore", "grenade_electrique", "grenade_tesla", "disque_a_energie", "ragout", "pain", "festin", "stimulant", "seringue_de_combat", "chocolat_chaud", "ration_militaire", "pilule_antitoxique", "banquet_du_survivant"}, not Jeu.ImageDe[Id]):
                set Sans += "{Id} "
            Print("ESSAI22 sans image : [{Sans}]")
            Sleep(6.0)
            if (M := Jeu.Menus[J]):
                M.Ouvrir(page_menu.Sac)
                Print("ESSAI22 sac 1")
                Sleep(22.0)
                set M.Numero = 2
                M.Dessiner()
                Print("ESSAI22 sac 2")
                Sleep(22.0)
                M.Fermer()
            Print("ESSAI22 fini")
