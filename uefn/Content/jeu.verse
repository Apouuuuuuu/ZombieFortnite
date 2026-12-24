# Le jeu : ramasser le jour, débloquer des technologies, fabriquer, tenir la nuit.
# Un appareil à poser sur la carte (jeu_zombie_device), relié au ciel, aux annonces
# et au générateur de zombies (personnage NPC_Zombie, comportement dans zombie.verse).

using { /Fortnite.com/AI }
using { /Fortnite.com/Characters }
using { /Fortnite.com/Devices }
using { /Fortnite.com/Game }
using { /Fortnite.com/Items }
using { /Fortnite.com/Playspaces }
using { /Fortnite.com/UI }
using { /Fortnite.com/Weapons }
using { /UnrealEngine.com/BasicShapes }
using { /UnrealEngine.com/Itemization }
using { /UnrealEngine.com/Temporary/UI }
using { /Verse.org/Colors }
using { /Verse.org/Random }
using { /Verse.org/SceneGraph }
using { /Verse.org/Simulation }
using { /Verse.org/SpatialMath }

# ---------- Textes ----------

TexteLibre<localizes>(Texte:string):message = "{Texte}"

# ---------- Appareil principal ----------

jeu_zombie_device := class(creative_device):

    # ----- Appareils reliés -----
    # Les créatures toutes faites de Fortnite n'apparaissent pas dans ce projet :
    # on utilise un personnage à nous.
    @editable
    Zombies:npc_spawner_device = npc_spawner_device{}
    @editable
    Ciel:day_sequence_device = day_sequence_device{}
    @editable
    Annonces:hud_message_device = hud_message_device{}

    # ----- Réglages -----
    # Durée du jour et de la nuit, en secondes. Courtes pour les tests (14 min et 6 min dans le vrai jeu).
    @editable
    DureeJour:float = 240.0
    @editable
    DureeNuit:float = 90.0
    # Zombies en même temps le jour, puis la première nuit, puis en plus à chaque nuit.
    @editable
    ZombiesJour:int = 3
    @editable
    ZombiesNuit:int = 5
    @editable
    ZombiesEnPlusParNuit:int = 2
    # Nombre d'objets posés autour du départ.
    @editable
    NombreObjets:int = 45
    # Le bouclier revient tout seul après ce temps sans être touché, en secondes.
    @editable
    AttenteBouclier:float = 10.0

    var Nuit:logic = false
    var NumeroJour:int = 1
    var ZombiesVivants:int = 0
    # Les zombies présents, pour les pièges.
    var Horde:[]agent = array{}
    var HeureTexte:[player]text_block = map{}
    var SacTexte:[player]text_block = map{}
    var Menus:[player]menu_joueur = map{}
    # Moment du dernier coup reçu, pour le bouclier.
    var DernierCoup:[player]float = map{}
    # Stations déjà posées dans la base.
    var StationsPosees:[string]logic = map{}

    OnBegin<override>()<suspends>:void =
        Zombies.EliminatedEvent.Subscribe(QuandZombieElimine)
        GetPlayspace().PlayerAddedEvent().Subscribe(QuandJoueurArrive)
        for (Joueur : GetPlayspace().GetPlayers()):
            QuandJoueurArrive(Joueur)
        PoserLesBornes()
        for (Numero := 1..NombreObjets):
            PoserObjetAuHasard()
        spawn { BoucleZombies() }
        spawn { BoucleProduction() }
        spawn { BoucleBouclier() }
        BoucleJourNuit()

    # ---------- Jour et nuit ----------

    BoucleJourNuit()<suspends>:void =
        loop:
            set Nuit = false
            Annonces.Show(TexteLibre("Jour {NumeroJour} : fouille et prépare-toi"), ?DisplayTime := 5.0)
            Compter(DureeJour, 7.0, 19.0, "Jour {NumeroJour}, nuit dans ")

            set Nuit = true
            Annonces.Show(TexteLibre("La nuit tombe, ils arrivent"), ?DisplayTime := 5.0)
            Compter(DureeNuit, 20.0, 29.0, "Nuit {NumeroJour}, lever du jour dans ")

            # Au matin les survivants marquent une nuit de plus et la horde disparaît.
            for (Joueur : GetPlayspace().GetPlayers(), Perso := Joueur.GetFortCharacter[], Perso.IsActive[]):
                Sac := LireSauvegarde(Joueur)
                if (EcrireSauvegarde[Joueur, AvecNuitDePlus(Sac)]) {}
                GagnerXp(Joueur, 60)
            Zombies.DespawnAll(false)
            set ZombiesVivants = 0
            set Horde = array{}
            set NumeroJour += 1

    # Fait avancer l'heure du ciel et le compte à rebours.
    Compter(Duree:float, HeureDebut:float, HeureFin:float, Debut:string)<suspends>:void =
        var Ecoule:float = 0.0
        loop:
            if (Ecoule >= Duree) then break
            Heure := HeureDebut + (HeureFin - HeureDebut) * (Ecoule / Duree)
            set Ciel.DayNightCycleTime = if (Heure >= 24.0) then Heure - 24.0 else Heure
            if (Reste := Ceil[Duree - Ecoule]):
                for (Joueur -> Texte : HeureTexte):
                    Texte.SetText(TexteLibre("{Debut}{EnMinutes(Reste)}"))
            Sleep(0.5)
            set Ecoule += 0.5

    EnMinutes(Secondes:int):string =
        if (M := Quotient[Secondes, 60], S := Mod[Secondes, 60]):
            if (S < 10) then "{M}:0{S}" else "{M}:{S}"
        else:
            ""

    # ---------- Zombies ----------

    # Garde le bon nombre de zombies : peu le jour, beaucoup la nuit.
    BoucleZombies()<suspends>:void =
        loop:
            Limite := if (Nuit?) then ZombiesNuit + (NumeroJour - 1) * ZombiesEnPlusParNuit else ZombiesJour
            Joueurs := GetPlayspace().GetPlayers()
            if:
                ZombiesVivants < Limite
                Joueur := Joueurs[GetRandomInt(0, Joueurs.Length - 1)]
                Perso := Joueur.GetFortCharacter[]
                Perso.IsActive[]
            then:
                Centre := Perso.GetGlobalViewTransform().Translation
                Rayon := if (Nuit?) then GetRandomFloat(2000.0, 2800.0) else GetRandomFloat(2600.0, 4000.0)
                Apparu := Zombies.SpawnAt(AutourDe(vector3{Left := Centre.Left, Up := SolUp() + 100.0, Forward := Centre.Forward}, Rayon))
                if (Zombie := Apparu?):
                    set ZombiesVivants += 1
                    set Horde += array{Zombie}
                    # La nuit ils courent et sentent les joueurs de loin.
                    if (Comportement := zombie_comportement[Zombie.GetNPCBehavior[]]):
                        set Comportement.Vitesse = if (Nuit?) then 1.0 else 0.6
                        set Comportement.Vue = if (Nuit?) then 20000.0 else 2200.0
            Sleep(if (Nuit?) then 1.5 else 4.0)

    QuandZombieElimine(Resultat:device_ai_interaction_result):void =
        set ZombiesVivants = Max(0, ZombiesVivants - 1)
        if (Mort := Resultat.Target?):
            set Horde = for (Z : Horde, Z <> Mort) do Z
        # Pas de butin quand c'est le lever du jour qui les fait disparaître.
        if (Tueur := Resultat.Source?, Joueur := player[Tueur]):
            GagnerXp(Joueur, 15)
            Butin := ButinDeZombie()
            # Le butin tombe là où le zombie est mort, sinon il va directement dans le sac.
            if (Zombie := Resultat.Target?, Corps := Zombie.GetFortCharacter[]):
                Ici := Corps.GetGlobalViewTransform().Translation
                PoserObjet(Butin, vector3{Left := Ici.Left, Up := SolUp() + 40.0, Forward := Ici.Forward}, false)
            else:
                Donner(Joueur, Butin, 1)

    ButinDeZombie()<transacts>:string =
        Tirage := GetRandomInt(1, 10)
        if (Tirage <= 4) then "tissu" else if (Tirage <= 7) then "os" else if (Tirage <= 9) then "cuir" else "viande"

    # ---------- Objets à ramasser ----------

    ObjetAuHasard()<transacts>:string =
        Liste := array{"bois", "bois", "bois", "bois", "pierre", "pierre", "pierre", "fibre", "fibre", "fibre", "tissu", "cuir", "cuir", "os", "viande", "legume", "graine", "eau"}
        if (Objet := Liste[GetRandomInt(0, Liste.Length - 1)]) then Objet else "bois"

    # Combien on en ramasse d'un coup. Les outils doublent leur matériau.
    QuantiteRamassee(Sac:sauvegarde_joueur, Id:string)<transacts>:int =
        case (Id):
            "bois" => if (Combien(Sac, "hache_en_pierre") > 0) then 10 else 5
            "pierre" => if (Combien(Sac, "pioche_en_pierre") > 0) then 10 else 5
            "fibre" => 5
            "tissu" => 2
            "cuir" => 2
            "legume" => 2
            "graine" => 2
            "eau" => 2
            _ => 1

    PoserObjetAuHasard():void =
        Depart := GetGlobalTransform().Translation
        PoserObjet(ObjetAuHasard(), AutourDe(vector3{Left := Depart.Left, Up := SolUp() + 40.0, Forward := Depart.Forward}, GetRandomFloat(700.0, 3200.0)), true)

    # Revient dit si un autre objet doit apparaître plus tard à la place.
    PoserObjet(Id:string, Position:vector3, Revient:logic):void =
        Objet := entity{}
        # Une grande zone invisible rend l'objet facile à viser.
        Zone := cube{Entity := Objet}
        set Zone.Visible = false
        set Zone.Collidable = false
        set Zone.Queryable = true
        Lumiere := sphere_light_component{Entity := Objet}
        set Lumiere.Intensity = 6.0
        set Lumiere.AttenuationRadius = option{300.0}
        Interaction := basic_interactable_component{Entity := Objet}
        set Interaction.CanInteractMessage = TexteLibre("Ramasser : {NomObjet(Id)}")
        Objet.AddComponents(array{Zone})
        Objet.AddComponents(array{Lumiere})
        Objet.AddComponents(array{Interaction})

        Visuel := entity{}
        AjouterForme(Visuel, Id)
        Objet.AddEntities(array{Visuel})
        if (Monde := GetSimulationEntity[]):
            Monde.AddEntities(array{Objet})
        Objet.SetGlobalTransform(transform{Translation := Position, Scale := vector3{Left := 1.3, Up := 1.3, Forward := 1.3}})
        Interaction.SucceededEvent.Subscribe(objet_au_sol{Jeu := Self, Id := Id, Objet := Objet, Revient := Revient}.QuandRamasse)

    # Une forme par matériau en attendant les vrais modèles.
    AjouterForme(Visuel:entity, Id:string):void =
        if (Id = "bois" or Id = "os"):
            Visuel.AddComponents(array{cylinder{Entity := Visuel}})
            Visuel.SetLocalTransform(transform{Scale := if (Id = "bois") then vector3{Left := 0.2, Up := 0.6, Forward := 0.2} else vector3{Left := 0.08, Up := 0.4, Forward := 0.08}})
        else if (Id = "pierre" or Id = "viande" or Id = "eau"):
            Visuel.AddComponents(array{sphere{Entity := Visuel}})
            Visuel.SetLocalTransform(transform{Scale := if (Id = "pierre") then vector3{Left := 0.45, Up := 0.35, Forward := 0.45} else vector3{Left := 0.25, Up := 0.25, Forward := 0.25}})
        else if (Id = "fibre" or Id = "legume" or Id = "graine"):
            Visuel.AddComponents(array{cone{Entity := Visuel}})
            Visuel.SetLocalTransform(transform{Scale := if (Id = "fibre") then vector3{Left := 0.35, Up := 0.7, Forward := 0.35} else vector3{Left := 0.25, Up := 0.3, Forward := 0.25}})
        else:
            Visuel.AddComponents(array{cube{Entity := Visuel}})
            Visuel.SetLocalTransform(transform{Scale := vector3{Left := 0.4, Up := 0.15, Forward := 0.4}})

    FaireRevenir()<suspends>:void =
        Sleep(20.0)
        PoserObjetAuHasard()

    # ---------- Bornes et stations ----------

    # Les deux bornes du départ ouvrent les menus.
    PoserLesBornes():void =
        PoserBorne("Ouvrir les technologies", page_menu.Technologies, vector3{Left := 300.0, Up := 80.0, Forward := 700.0}, vector3{Left := 1.2, Up := 1.6, Forward := 0.4})
        PoserBorne("Fabriquer", page_menu.Fabrication, vector3{Left := -300.0, Up := 50.0, Forward := 700.0}, vector3{Left := 2.0, Up := 1.0, Forward := 1.0})

    PoserBorne(Texte:string, Page:page_menu, Decalage:vector3, Taille:vector3):void =
        Objet := entity{}
        Forme := cube{Entity := Objet}
        Interaction := basic_interactable_component{Entity := Objet}
        set Interaction.CanInteractMessage = TexteLibre(Texte)
        Objet.AddComponents(array{Forme})
        Objet.AddComponents(array{Interaction})
        if (Monde := GetSimulationEntity[]):
            Monde.AddEntities(array{Objet})
        Objet.SetGlobalTransform(transform{Translation := GetGlobalTransform().Translation + Decalage, Scale := Taille})
        Interaction.SucceededEvent.Subscribe(borne{Jeu := Self, Page := Page}.QuandUtilisee)

    # Ce qui se pose dans la base apparaît derrière les bornes, une seule fois.
    PlacesStations:[]string = array{"etabli", "feu_de_camp", "potager", "camp_de_bucherons", "carriere_de_pierre", "collecteur_d_eau"}

    MontrerLesStations(Sac:sauvegarde_joueur):void =
        for (I -> Id : PlacesStations, Combien(Sac, Id) > 0, not StationsPosees[Id]):
            if (set StationsPosees[Id] = true) {}
            PoserBorne(NomObjet(Id), page_menu.Fabrication, vector3{Left := -750.0 + 300.0 * I, Up := 40.0, Forward := 1150.0}, vector3{Left := 1.4, Up := 0.8, Forward := 1.4})

    # Les machines travaillent toutes seules, une fois par minute.
    BoucleProduction()<suspends>:void =
        loop:
            Sleep(60.0)
            for (Joueur : GetPlayspace().GetPlayers()):
                Sac := LireSauvegarde(Joueur)
                var Objets:[string]int = Sac.Objets
                if (Combien(Sac, "camp_de_bucherons") > 0) then set Objets = Ajouter(Objets, "bois", 5)
                if (Combien(Sac, "carriere_de_pierre") > 0) then set Objets = Ajouter(Objets, "pierre", 5)
                if (Combien(Sac, "collecteur_d_eau") > 0) then set Objets = Ajouter(Objets, "eau", 1)
                if (Combien(Sac, "potager") > 0) then set Objets = Ajouter(Objets, "legume", 1)
                if (EcrireSauvegarde[Joueur, Copie(Sac, ?Objets := Objets)]):
                    Rafraichir(Joueur)

    # ---------- Technologies et fabrication ----------

    Debloquer(Joueur:player, Id:string):void =
        Sac := LireSauvegarde(Joueur)
        for (T : ToutesTechnos, T.Id = Id, T.Pret?, not Connait[Sac, Id], T.Niveau <= NiveauDe(Sac.Xp), T.Points <= PointsRestants(Sac)):
            if (EcrireSauvegarde[Joueur, AvecTechno(Sac, Id)]):
                Annonces.Show(Joueur, TexteLibre("Débloqué : {T.Nom}"), ?DisplayTime := 2.0)
        Rafraichir(Joueur)

    # Tout ce que le joueur a débloqué, et les flèches avec l'arc.
    RecettesConnues(Sac:sauvegarde_joueur)<transacts>:[]techno =
        Connues := for (T : ToutesTechnos, T.Pret?, Connait[Sac, T.Id]) do T
        Connues + (if (Connait[Sac, "arc"]) then array{Fleches} else array{})

    Fleches:techno = techno{Niveau := 3, Points := 1, Id := "fleche", Nom := "Flèches", Station := "etabli", Quantite := 10, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 2}, ingredient{Id := "pierre", Nombre := 2}}}

    # Ce qu'on ne fabrique qu'une fois.
    UnSeul(Id:string)<transacts><decides>:void =
        case (Id):
            "corde" => false?
            "pics_en_bois" => false?
            "bandage" => false?
            "legumes_grilles" => false?
            "viande_grillee" => false?
            "soupe" => false?
            "fleche" => false?
            _ => {}

    Fabriquer(Joueur:player, Id:string):void =
        Sac := LireSauvegarde(Joueur)
        for (T : RecettesConnues(Sac), T.Id = Id, T.Station = "" or Combien(Sac, T.Station) > 0, not (UnSeul[Id], Combien(Sac, Id) > 0)):
            if (Reste := Payer[Sac.Objets, T.Cout]):
                # Repas, soins et flèches vont dans l'inventaire de Fortnite, le reste dans la sauvegarde.
                Garde := if (Id = "corde" or UnSeul[Id]) then Ajouter(Reste, Id, T.Quantite) else Reste
                if (EcrireSauvegarde[Joueur, Copie(Sac, ?Objets := Garde)]):
                    DonnerObjetFortnite(Joueur, Id)
                    if (Id = "pics_en_bois") then PoserPics(Joueur)
                    AppliquerEquipement(Joueur, true)
                    MontrerLesStations(LireSauvegarde(Joueur))
                    Annonces.Show(Joueur, TexteLibre("Fabriqué : {T.Nom}"), ?DisplayTime := 2.0)
                    GagnerXp(Joueur, 10)
        Rafraichir(Joueur)

    GagnerXp(Joueur:player, Gain:int):void =
        Sac := LireSauvegarde(Joueur)
        Avant := NiveauDe(Sac.Xp)
        Apres := NiveauDe(Sac.Xp + Gain)
        # Séparé du test suivant : un test raté dans le même if annulerait l'écriture.
        if (EcrireSauvegarde[Joueur, AvecXp(Sac, Gain)]) {}
        if (Apres > Avant):
            Annonces.Show(Joueur, TexteLibre("Niveau {Apres} ! {PointsParNiveau} points de technologie en plus"), ?DisplayTime := 4.0)
        Rafraichir(Joueur)

    # L'équivalent Fortnite de nos objets, en attendant nos propres modèles.
    DonnerObjetFortnite(Joueur:player, Id:string):void =
        case (Id):
            "batte" => DonnerItem(Joueur, BasicHammer_Creative_V1_Common{}, 1)
            "couteau_en_silex" => DonnerItem(Joueur, BasicSword_Creative_V1_Common{}, 1)
            "torche" => DonnerItem(Joueur, Torch_Creative_V1_Rare{}, 1)
            "arc" =>
                DonnerItem(Joueur, MakeshiftBow_BR_CH2S6_Uncommon{}, 1)
                DonnerItem(Joueur, AmmoArrows_BR_CH2S6_Common{}, 10)
            "fleche" => DonnerItem(Joueur, AmmoArrows_BR_CH2S6_Common{}, 10)
            "bandage" => DonnerItem(Joueur, Bandage_BR_PreSeason_Common{}, 2)
            "legumes_grilles" => DonnerItem(Joueur, Corn_BR_CH2S3_Common{}, 1)
            "viande_grillee" => DonnerItem(Joueur, Meat_BR_CH2S6_Uncommon{}, 1)
            "soupe" => DonnerItem(Joueur, Cabbage_BR_CH2S3_Common{}, 2)
            _ => {}

    DonnerItem(Joueur:player, Item:entity, Nombre:int):void =
        if (Nombre > 1, Pile := Item.GetComponent[stackable_component]):
            Pile.SetStackSize(Nombre)
        for (Sac : Joueur.FindDescendantComponents(inventory_component), not Item.GetParent[]):
            Sac.AddItemDistribute(Item)

    # ---------- Pièges ----------

    # Les pics se posent là où est le joueur et cassent après 12 coups.
    PoserPics(Joueur:player):void =
        if (Perso := Joueur.GetFortCharacter[]):
            Ici := Perso.GetGlobalViewTransform().Translation
            Endroit := vector3{Left := Ici.Left, Up := SolUp() + 15.0, Forward := Ici.Forward}
            Piege := entity{}
            for (X := -1..1, Y := -1..1):
                Pointe := entity{}
                Forme := cone{Entity := Pointe}
                set Forme.Collidable = false
                Pointe.AddComponents(array{Forme})
                Pointe.SetLocalTransform(transform{Translation := vector3{Left := 60.0 * X, Up := 0.0, Forward := 60.0 * Y}, Scale := vector3{Left := 0.25, Up := 0.7, Forward := 0.25}})
                Piege.AddEntities(array{Pointe})
            if (Monde := GetSimulationEntity[]):
                Monde.AddEntities(array{Piege})
            Piege.SetGlobalTransform(transform{Translation := Endroit})
            spawn { BouclePics(Joueur, Piege, Endroit) }

    BouclePics(Joueur:player, Piege:entity, Endroit:vector3)<suspends>:void =
        var Coups:int = 12
        loop:
            Sleep(0.6)
            for (Zombie : Horde, Coups > 0, Corps := Zombie.GetFortCharacter[], Corps.IsActive[]):
                Lui := Corps.GetGlobalViewTransform().Translation
                if (Distance(vector3{Left := Lui.Left, Up := Endroit.Up, Forward := Lui.Forward}, Endroit) < 220.0):
                    set Coups -= 1
                    if (Perso := Joueur.GetFortCharacter[]):
                        Corps.Damage(damage_args{Instigator := option{Perso}, Source := option{Perso}, Amount := 25.0})
                    else:
                        Corps.Damage(25.0)
            if (Coups <= 0):
                Piege.RemoveFromParent()
                break

    # ---------- Bouclier et tenue ----------

    BouclierMax(Sac:sauvegarde_joueur)<transacts>:float =
        if (Combien(Sac, "bouclier_de_cuir") > 0) then 25.0 else 0.0

    VieMax(Sac:sauvegarde_joueur)<transacts>:float =
        if (Combien(Sac, "chasseur") > 0) then 140.0 else if (Combien(Sac, "recuperation") > 0) then 120.0 else 100.0

    # Remplir : vrai à l'apparition ou quand on vient de fabriquer.
    AppliquerEquipement(Joueur:player, Remplir:logic):void =
        if (Perso := Joueur.GetFortCharacter[], Perso.IsActive[]):
            Sac := LireSauvegarde(Joueur)
            if (Perso.GetMaxHealth() <> VieMax(Sac)):
                Perso.SetMaxHealth(VieMax(Sac))
            if (Perso.GetMaxShield() <> BouclierMax(Sac)):
                Perso.SetMaxShield(BouclierMax(Sac))
                if (Remplir?):
                    Perso.SetShield(BouclierMax(Sac))

    # Sans coup reçu pendant 10 secondes, la barre bleue se remplit en 5 secondes.
    BoucleBouclier()<suspends>:void =
        loop:
            Sleep(0.5)
            for (Joueur : GetPlayspace().GetPlayers(), Perso := Joueur.GetFortCharacter[], Perso.IsActive[]):
                Maxi := Perso.GetMaxShield()
                Coup := if (C := DernierCoup[Joueur]) then C else 0.0
                if (Perso.GetShield() < Maxi, GetSimulationElapsedTime() - Coup >= AttenteBouclier):
                    Perso.SetShield(Min(Maxi, Perso.GetShield() + Maxi / 10.0))

    NoterCoup(Joueur:player):void =
        if (set DernierCoup[Joueur] = GetSimulationElapsedTime()) {}

    # ---------- Joueurs ----------

    QuandJoueurArrive(Joueur:player):void =
        if (not SacTexte[Joueur], Interface := GetPlayerUI[Joueur]):
            Heure := text_block{DefaultTextColor := NamedColors.White, DefaultTextSize := 30.0}
            Sac := text_block{DefaultTextColor := NamedColors.White, DefaultTextSize := 22.0}
            if (set HeureTexte[Joueur] = Heure, set SacTexte[Joueur] = Sac) {}
            if (set Menus[Joueur] = menu_joueur{Jeu := Self, Joueur := Joueur}) {}
            Interface.AddWidget(canvas{Slots := array{
                PlacerTexte(Heure, 0.5, 0.0, 70.0),
                PlacerTexte(Sac, 0.0, 0.0, 170.0)}})
        MontrerLesStations(LireSauvegarde(Joueur))
        Rafraichir(Joueur)
        spawn { Equiper(Joueur) }

    PlacerTexte(Texte:text_block, X:float, Y:float, Haut:float):canvas_slot =
        Ancre := (/UnrealEngine.com/Temporary/UI:)vector2{X := X, Y := Y}
        canvas_slot{
            Anchors := anchors{Minimum := Ancre, Maximum := Ancre},
            Offsets := margin{Left := if (X = 0.0) then 40.0 else 0.0, Top := Haut},
            Alignment := (/UnrealEngine.com/Temporary/UI:)vector2{X := X, Y := 0.0},
            SizeToContent := true,
            Widget := Texte}

    # À chaque réapparition : la tenue, le bouclier et les armes déjà fabriquées.
    Equiper(Joueur:player)<suspends>:void =
        loop:
            if (Perso := Joueur.GetFortCharacter[], Perso.IsActive[]):
                Sleep(1.0)
                NoterCoup(Joueur)
                Coup := coup_recu{Jeu := Self, Joueur := Joueur}
                Abo1 := Perso.DamagedEvent().Subscribe(Coup.Quand)
                Abo2 := Perso.DamagedShieldEvent().Subscribe(Coup.Quand)
                AppliquerEquipement(Joueur, true)
                Sac := LireSauvegarde(Joueur)
                for (Id : array{"batte", "couteau_en_silex", "torche", "arc"}, Combien(Sac, Id) > 0):
                    DonnerObjetFortnite(Joueur, Id)
                Perso.EliminatedEvent().Await()
                Abo1.Cancel()
                Abo2.Cancel()
            Sleep(1.0)

    Donner(Joueur:player, Id:string, Nombre:int):void =
        Sac := LireSauvegarde(Joueur)
        if (EcrireSauvegarde[Joueur, Copie(Sac, ?Objets := Ajouter(Sac.Objets, Id, Nombre))]):
            Rafraichir(Joueur)

    OrdreMateriaux:[]string = array{"bois", "pierre", "fibre", "tissu", "cuir", "os", "viande", "legume", "graine", "eau", "corde"}

    Rafraichir(Joueur:player):void =
        Sac := LireSauvegarde(Joueur)
        var Ligne:string = "Niveau {NiveauDe(Sac.Xp)}, encore {XpManquante(Sac.Xp)} XP\nPoints de technologie : {PointsRestants(Sac)}\nNuits survécues : {Sac.NuitsSurvecues}\n"
        for (Id : OrdreMateriaux, Nombre := Sac.Objets[Id], Nombre > 0):
            set Ligne += "\n{NomObjet(Id)} : {Nombre}"
        if (Texte := SacTexte[Joueur]):
            Texte.SetText(TexteLibre(Ligne))

    # ---------- Outils ----------

    SolUp()<transacts>:float = GetGlobalTransform().Translation.Up

    AutourDe(Centre:vector3, Rayon:float)<transacts>:vector3 =
        Angle := GetRandomFloat(0.0, 2.0 * PiFloat)
        Centre + vector3{Left := Cos(Angle) * Rayon, Up := 0.0, Forward := Sin(Angle) * Rayon}

# ---------- Liens entre les objets du monde et le jeu ----------

objet_au_sol := class:
    Jeu:jeu_zombie_device
    Id:string
    Objet:entity
    Revient:logic

    QuandRamasse(Agent:agent):void =
        # GetParent évite que deux joueurs prennent le même objet.
        if (Joueur := player[Agent], Objet.GetParent[]):
            Objet.RemoveFromParent()
            Jeu.Donner(Joueur, Id, Jeu.QuantiteRamassee(LireSauvegarde(Joueur), Id))
            Jeu.GagnerXp(Joueur, 2)
            if (Revient?):
                spawn { Jeu.FaireRevenir() }

borne := class:
    Jeu:jeu_zombie_device
    Page:page_menu

    QuandUtilisee(Agent:agent):void =
        if (Joueur := player[Agent], Menu := Jeu.Menus[Joueur]):
            Menu.Ouvrir(Page)

coup_recu := class:
    Jeu:jeu_zombie_device
    Joueur:player

    Quand(Resultat:damage_result):void =
        Jeu.NoterCoup(Joueur)
