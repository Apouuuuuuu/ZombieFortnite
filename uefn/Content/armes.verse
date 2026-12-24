# Les armes : celles de Fortnite qu'on porte, les nôtres qu'on lance, et leurs effets sur les zombies.

using { /Fortnite.com/AI }
using { /Fortnite.com/Characters }
using { /Fortnite.com/Game }
using { /Fortnite.com/Itemization }
using { /Fortnite.com/Items }
using { /Fortnite.com/Weapons }
using { /UnrealEngine.com/Itemization }
using { /Verse.org/SceneGraph }
using { /Verse.org/Simulation }
using { /Verse.org/SpatialMath }

EmplacementsMaxi:int = 5

# Une arme qui se lance avec la commande « viser ».
arme_de_jet := struct<computes>:
    Id:string
    Degats:float
    # Unités par seconde, et chute.
    Vitesse:float
    Chute:float
    # Secondes entre deux lancers.
    Delai:float
    # Consomme ce matériau à chaque lancer. Vide : on la récupère toujours.
    Munition:string
    # Secondes pendant lesquelles le zombie touché ne bouge plus.
    Bloque:float

ArmesDeJet:[]arme_de_jet = array:
    arme_de_jet{Id := "fronde", Degats := 18.0, Vitesse := 3200.0, Chute := 900.0, Delai := 0.9, Munition := "pierre", Bloque := 1.0}
    arme_de_jet{Id := "sarbacane", Degats := 8.0, Vitesse := 4000.0, Chute := 500.0, Delai := 1.4, Munition := "fibre", Bloque := 5.0}
    arme_de_jet{Id := "hachette_de_lancer", Degats := 40.0, Vitesse := 2600.0, Chute := 1100.0, Delai := 1.8, Munition := "", Bloque := 0.4}
    arme_de_jet{Id := "javelot", Degats := 75.0, Vitesse := 3000.0, Chute := 1000.0, Delai := 3.5, Munition := "", Bloque := 0.6}
    arme_de_jet{Id := "bolas", Degats := 5.0, Vitesse := 2400.0, Chute := 900.0, Delai := 5.0, Munition := "", Bloque := 7.0}
    # Le cor ne lance rien : il fait fuir la horde, une fois par nuit environ.
    arme_de_jet{Id := "cor_de_guerre", Degats := 0.0, Vitesse := 0.0, Chute := 0.0, Delai := 300.0, Munition := "", Bloque := 0.0}
    arme_de_jet{Id := "couteaux_de_lancer", Degats := 32.0, Vitesse := 3600.0, Chute := 700.0, Delai := 0.7, Munition := "", Bloque := 0.0}

ArmeDeJetDe(Id:string)<transacts><decides>:arme_de_jet =
    Trouvees := for (A : ArmesDeJet, A.Id = Id) do A
    Trouvees[0]

# En plus des dégâts de l'arme Fortnite prêtée : dégâts, étourdissement, et deuxième zombie touché.
bonus_de_melee := struct<computes>:
    Id:string
    Degats:float
    Bloque:float
    Deuxieme:logic
    # Dégâts par seconde pendant 4 secondes.
    Saigne:float

BonusDeMelee:[]bonus_de_melee = array:
    bonus_de_melee{Id := "batte", Degats := 0.0, Bloque := 0.5, Deuxieme := false, Saigne := 0.0}
    bonus_de_melee{Id := "couteau_en_silex", Degats := 4.0, Bloque := 0.0, Deuxieme := false, Saigne := 0.0}
    bonus_de_melee{Id := "lance_en_pierre", Degats := 12.0, Bloque := 0.3, Deuxieme := false, Saigne := 0.0}
    bonus_de_melee{Id := "massue_en_os", Degats := 14.0, Bloque := 2.0, Deuxieme := false, Saigne := 0.0}
    bonus_de_melee{Id := "lance_en_os", Degats := 20.0, Bloque := 0.4, Deuxieme := true, Saigne := 0.0}
    bonus_de_melee{Id := "batte_cloutee", Degats := 28.0, Bloque := 0.8, Deuxieme := false, Saigne := 5.0}
    bonus_de_melee{Id := "poings_cloutes", Degats := 18.0, Bloque := 0.2, Deuxieme := false, Saigne := 0.0}
    bonus_de_melee{Id := "machette", Degats := 34.0, Bloque := 0.0, Deuxieme := false, Saigne := 0.0}
    bonus_de_melee{Id := "faux", Degats := 20.0, Bloque := 0.0, Deuxieme := true, Saigne := 0.0}
    bonus_de_melee{Id := "lance_en_metal", Degats := 38.0, Bloque := 0.4, Deuxieme := true, Saigne := 0.0}
    bonus_de_melee{Id := "fleau_d_armes", Degats := 42.0, Bloque := 1.6, Deuxieme := false, Saigne := 0.0}

# Ce qui prend une place dans la barre Fortnite, dans l'ordre des niveaux.
ArmesPortees:[]string = array{"batte", "torche", "couteau_en_silex", "lance_en_pierre", "arc", "massue_en_os", "boomerang", "corde_d_escalade", "lance_en_os", "batte_cloutee", "poings_cloutes", "machette", "arbalete", "arc_long", "faux", "arc_triple", "lance_en_metal", "fleau_d_armes"}

SePorte(Id:string)<transacts><decides>:void =
    Trouvees := for (A : ArmesPortees, A = Id) do 1
    Trouvees.Length > 0

# L'objet Fortnite prêté pour chacune de nos armes.
ItemDe(Id:string)<transacts><decides>:entity =
    case (Id):
        "batte" => BasicHammer_Creative_V1_Common{}
        "massue_en_os" => BasicHammer_Creative_V1_Common{}
        "batte_cloutee" => BasicHammer_Creative_V1_Common{}
        "fleau_d_armes" => BasicHammer_Creative_V1_Common{}
        "couteau_en_silex" => BasicSword_Creative_V1_Common{}
        "lance_en_pierre" => BasicSword_Creative_V1_Common{}
        "lance_en_os" => BasicSword_Creative_V1_Common{}
        "poings_cloutes" => BasicSword_Creative_V1_Common{}
        "machette" => BasicSword_Creative_V1_Common{}
        "lance_en_metal" => BasicSword_Creative_V1_Common{}
        "torche" => Torch_Creative_V1_Rare{}
        "arc" => MakeshiftBow_BR_CH2S6_Uncommon{}
        "arc_long" => PrimalBow_BR_CH2S6_Rare{}
        "arc_triple" => MechanicalBow_BR_CH2S6_Rare{}
        "arbalete" => Crossbow_BR_CH1S3_Rare{}
        "boomerang" => KineticBoomerang_BR_CH4S3_Epic{}
        "corde_d_escalade" => Grappler_BR_CH1S5_Epic{}
        "faux" => SidewaysScythe_BR_CH2S8_Common{}
        _ =>
            false?
            BasicHammer_Creative_V1_Common{}

objet_porte := struct:
    Id:string
    Item:entity

arsenal := class:
    Jeu:jeu_zombie_device
    # Ce qu'on a donné à chaque joueur.
    var Portes:[player][]objet_porte = map{}
    var DernierLancer:[player]float = map{}

    var DernierCor:[player]float = map{}

    CorPret(Joueur:player, Maintenant:float)<transacts><decides>:logic =
        Avant := if (D := DernierCor[Joueur]) then D else -1000.0
        Maintenant - Avant >= 300.0
        set DernierCor[Joueur] = Maintenant
        true

    # ---------- Porter ----------

    # Rend au joueur tout ce qu'il a choisi de porter.
    ToutDonner(Joueur:player):void =
        Reprendre(Joueur, "")
        for (Id : LireSauvegarde(Joueur).Equipement):
            Porter(Joueur, Id)

    Porter(Joueur:player, Id:string):void =
        if (Item := ItemDe[Id]):
            Jeu.DonnerItem(Joueur, Item, 1)
            Avant := if (P := Portes[Joueur]) then P else array{}
            if (set Portes[Joueur] = Avant + array{objet_porte{Id := Id, Item := Item}}) {}
            if (Id = "arc" or Id = "arc_long" or Id = "arc_triple" or Id = "arbalete"):
                Jeu.DonnerItem(Joueur, AmmoArrows_BR_CH2S6_Common{}, 15)

    # Id vide : reprend tout.
    Reprendre(Joueur:player, Id:string):void =
        if (Liste := Portes[Joueur]):
            for (P : Liste, Id = "" or P.Id = Id, P.Item.GetParent[]):
                for (Inventaire : Joueur.FindDescendantComponents(inventory_component)):
                    Inventaire.RemoveItem(P.Item)
                if (P.Item.GetParent[]):
                    P.Item.RemoveFromParent()
            Reste := for (P : Liste, Id <> "", P.Id <> Id) do P
            if (set Portes[Joueur] = Reste) {}

    # Choisir ou retirer une arme portée.
    Basculer(Joueur:player, Id:string):void =
        Sac := LireSauvegarde(Joueur)
        Porte := for (E : Sac.Equipement, E = Id) do 1
        if (Porte.Length > 0):
            Reste := for (E : Sac.Equipement, E <> Id) do E
            if (EcrireSauvegarde[Joueur, AvecEquipement(Sac, Reste)]) {}
            Reprendre(Joueur, Id)
        else if (Sac.Equipement.Length < EmplacementsMaxi, Combien(Sac, Id) > 0):
            if (EcrireSauvegarde[Joueur, AvecEquipement(Sac, Sac.Equipement + array{Id})]) {}
            Porter(Joueur, Id)

    # L'arme tenue en ce moment, si elle vient de nous.
    EnMain(Joueur:player):string =
        var Tenue:string = ""
        if (Liste := Portes[Joueur]):
            for (Inventaire : Joueur.FindDescendantComponents(inventory_component)):
                Tenus := Inventaire.GetEquippedItems()
                for (Item : Tenus, P : Liste, P.Item = Item):
                    set Tenue = P.Id
        Tenue

    # ---------- Lancer ----------

    # Avec un arc ou une arbalète en main, viser reste viser.
    Viser(Joueur:player):void =
        Arme := EnMain(Joueur)
        if (LireSauvegarde(Joueur).ArmeDeJet <> "", Arme <> "arc", Arme <> "arc_long", Arme <> "arc_triple", Arme <> "arbalete", Arme <> "boomerang", Arme <> "corde_d_escalade", Arme <> "faux"):
            Lancer(Joueur)

    Lancer(Joueur:player):void =
        Sac := LireSauvegarde(Joueur)
        Maintenant := GetSimulationElapsedTime()
        Avant := if (D := DernierLancer[Joueur]) then D else -100.0
        if (Arme := ArmeDeJetDe[Sac.ArmeDeJet], Combien(Sac, Arme.Id) > 0, Perso := Joueur.GetFortCharacter[], Perso.IsActive[]):
            # Le cor a sa propre attente, pour ne pas bloquer les autres armes.
            Pret := if (Arme.Id = "cor_de_guerre") then CorPret[Joueur, Maintenant] or false else (if (Maintenant - Avant >= Arme.Delai) then true else false)
            if (Pret?):
                if (Arme.Munition = "" or Combien(Sac, Arme.Munition) > 0):
                    if (set DernierLancer[Joueur] = Maintenant) {}
                    if (Arme.Munition <> ""):
                        Jeu.Donner(Joueur, Arme.Munition, -1)
                    if (Arme.Id = "cor_de_guerre"):
                        SoufflerDansLeCor(Perso)
                    else:
                        spawn { Vol(Joueur, Perso.GetGlobalViewTransform(), Arme) }
                else:
                    Jeu.Annonces.Show(Joueur, TexteLibre("Plus de munitions : {NomObjet(Arme.Munition)}"), ?DisplayTime := 1.5)
        else if (Sac.ArmeDeJet = ""):
            Jeu.Annonces.Show(Joueur, TexteLibre("Choisis une arme de jet dans l'équipement"), ?DisplayTime := 2.0)

    SoufflerDansLeCor(Perso:fort_character):void =
        Ici := Perso.GetGlobalViewTransform().Translation
        for (Zombie : Jeu.Horde, Corps := Zombie.GetFortCharacter[], Distance(Corps.GetGlobalViewTransform().Translation, Ici) < 3500.0):
            if (Comportement := zombie_comportement[Zombie.GetNPCBehavior[]]):
                Comportement.Fuir(Ici, 8.0)
        Jeu.Annonces.Show(TexteLibre("Le cor de guerre fait fuir la horde"), ?DisplayTime := 3.0)

    Vol(Joueur:player, Depart:transform, Arme:arme_de_jet)<suspends>:void =
        Objet := entity{}
        Forme := ModeleProjectile(Objet, Arme.Id)
        SansCollision(Forme)
        Objet.AddComponents(array{Forme})
        Jeu.AjouterAuMonde(Objet)
        var Ici:vector3 = Depart.Translation + Depart.Rotation.GetForwardAxis() * 90.0
        var Elan:vector3 = Depart.Rotation.GetForwardAxis() * Arme.Vitesse + vector3{Left := 0.0, Up := 120.0, Forward := 0.0}
        var Duree:float = 0.0
        var Touche:logic = false
        Pas := 0.03
        loop:
            Objet.SetGlobalTransform(transform{Translation := Ici, Rotation := Depart.Rotation, Scale := vector3{Left := 1.3, Up := 1.3, Forward := 1.3}})
            Sleep(Pas)
            set Duree += Pas
            Suivant := Ici + Elan * Pas
            # On teste le milieu du trajet aussi, pour ne pas traverser un zombie.
            for (Zombie : Jeu.Horde, not Touche?, Corps := Zombie.GetFortCharacter[], Corps.IsActive[]):
                Lui := Corps.GetGlobalViewTransform().Translation + vector3{Left := 0.0, Up := -40.0, Forward := 0.0}
                if (Distance(Lui, Suivant) < 95.0 or Distance(Lui, (Ici + Suivant) * 0.5) < 95.0):
                    set Touche = true
                    Jeu.Blesser(Zombie, Arme.Degats, option{Joueur})
                    if (Arme.Bloque > 0.0):
                        Jeu.Bloquer(Zombie, Arme.Bloque)
            set Ici = Suivant
            set Elan = Elan + vector3{Left := 0.0, Up := -Arme.Chute * Pas, Forward := 0.0}
            if (Touche? or Duree > 2.5 or Ici.Up < Jeu.SolUp()) then break
        # Plantée au sol un instant avant de revenir dans le sac.
        if (not Touche?):
            Sleep(1.0)
        Objet.RemoveFromParent()

    # ---------- Effets ----------

    # Un zombie vient d'être touché par une arme Fortnite.
    QuandTouche(Joueur:player, Zombie:agent, Corps:fort_character):void =
        if (Perso := Joueur.GetFortCharacter[]):
            Loin := Distance(Perso.GetGlobalViewTransform().Translation, Corps.GetGlobalViewTransform().Translation)
            Arme := EnMain(Joueur)
            for (B : BonusDeMelee, B.Id = Arme, Loin < 600.0):
                if (B.Degats > 0.0):
                    Jeu.Blesser(Zombie, B.Degats, option{Joueur})
                if (B.Bloque > 0.0):
                    Jeu.Bloquer(Zombie, B.Bloque)
                if (B.Saigne > 0.0):
                    spawn { Ronger(Joueur, Zombie, B.Saigne, 4) }
                if (B.Deuxieme?):
                    if (Autre := VoisinDe[Zombie, Corps, 280.0]):
                        Jeu.Blesser(Autre, B.Degats + 15.0, option{Joueur})
            # Les flèches spéciales, une par tir réussi.
            if (Arme = "arc" or Arme = "arc_long" or Arme = "arc_triple" or Arme = "arbalete"):
                Sac := LireSauvegarde(Joueur)
                if (Sac.FlecheSpeciale <> "", Combien(Sac, Sac.FlecheSpeciale) > 0):
                    Jeu.Donner(Joueur, Sac.FlecheSpeciale, -1)
                    if (Sac.FlecheSpeciale = "fleche_enflammee"):
                        spawn { Ronger(Joueur, Zombie, 7.0, 5) }
                        if (Autre := VoisinDe[Zombie, Corps, 350.0]):
                            spawn { Ronger(Joueur, Autre, 7.0, 4) }
                    else:
                        spawn { Ronger(Joueur, Zombie, 6.0, 10) }

    # Feu ou poison : des dégâts chaque seconde.
    Ronger(Joueur:player, Zombie:agent, Degats:float, Fois:int)<suspends>:void =
        for (N := 1..Fois):
            Sleep(1.0)
            Jeu.Blesser(Zombie, Degats, option{Joueur})

    VoisinDe(Zombie:agent, Corps:fort_character, Rayon:float)<transacts><decides>:agent =
        Ici := Corps.GetGlobalViewTransform().Translation
        Voisins := for (Z : Jeu.Horde, Z <> Zombie, C := Z.GetFortCharacter[], C.IsActive[], Distance(C.GetGlobalViewTransform().Translation, Ici) < Rayon) do Z
        Voisins[0]

# Suit les coups reçus par un zombie.
zombie_touche := class:
    Jeu:jeu_zombie_device
    Zombie:agent
    Corps:fort_character

    Quand(Resultat:damage_result):void =
        # Nos propres dégâts sont comptés à part, sinon ils se déclencheraient en boucle.
        if (Attente := Jeu.MesCoups[Zombie], Attente > 0):
            if (set Jeu.MesCoups[Zombie] = Attente - 1) {}
        else if (Auteur := Resultat.Instigator?, Agent := Auteur.GetInstigatorAgent[], Joueur := player[Agent]):
            Jeu.Arsenal().QuandTouche(Joueur, Zombie, Corps)
