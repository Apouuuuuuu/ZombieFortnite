# Le jeu : ramasser le jour, fabriquer, tenir la nuit.
# Un appareil à poser sur la carte (jeu_zombie_device), relié au ciel, aux annonces
# et au générateur de zombies (personnage NPC_Zombie, comportement dans zombie.verse).

using { /Fortnite.com/AI }
using { /Fortnite.com/Characters }
using { /Fortnite.com/Devices }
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
    DureeJour:float = 90.0
    @editable
    DureeNuit:float = 60.0
    # Zombies en même temps le jour, puis la première nuit, puis en plus à chaque nuit.
    @editable
    ZombiesJour:int = 3
    @editable
    ZombiesNuit:int = 8
    @editable
    ZombiesEnPlusParNuit:int = 3
    # Nombre d'objets posés autour du départ.
    @editable
    NombreObjets:int = 16

    var Nuit:logic = false
    var NumeroJour:int = 1
    var ZombiesVivants:int = 0
    var HeureTexte:[player]text_block = map{}
    var SacTexte:[player]text_block = map{}

    OnBegin<override>()<suspends>:void =
        Zombies.EliminatedEvent.Subscribe(QuandZombieElimine)
        GetPlayspace().PlayerAddedEvent().Subscribe(QuandJoueurArrive)
        for (Joueur : GetPlayspace().GetPlayers()):
            QuandJoueurArrive(Joueur)
        PoserLesStations()
        for (Numero := 1..NombreObjets):
            PoserObjetAuHasard()
        spawn { BoucleZombies() }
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
                if (EcrireSauvegarde[Joueur, MakeSauvegarde(Sac.Objets, Sac.NuitsSurvecues + 1)]) {}
            Zombies.DespawnAll(false)
            set ZombiesVivants = 0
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
                    # La nuit ils courent et sentent les joueurs de loin.
                    if (Comportement := zombie_comportement[Zombie.GetNPCBehavior[]]):
                        set Comportement.Vitesse = if (Nuit?) then 1.0 else 0.6
                        set Comportement.Vue = if (Nuit?) then 20000.0 else 2200.0
            Sleep(if (Nuit?) then 1.5 else 4.0)

    QuandZombieElimine(Resultat:device_ai_interaction_result):void =
        set ZombiesVivants = Max(0, ZombiesVivants - 1)
        # Pas de butin quand c'est le lever du jour qui les fait disparaître.
        if (Tueur := Resultat.Source?, Joueur := player[Tueur]):
            Butin := ButinDeZombie()
            # Le butin tombe là où le zombie est mort, sinon il va directement dans le sac.
            if (Zombie := Resultat.Target?, Corps := Zombie.GetFortCharacter[]):
                Ici := Corps.GetGlobalViewTransform().Translation
                PoserObjet(Butin, vector3{Left := Ici.Left, Up := SolUp() + 40.0, Forward := Ici.Forward}, false)
            else:
                Donner(Joueur, Butin, 1)

    ButinDeZombie()<transacts>:string =
        Tirage := GetRandomInt(1, 10)
        if (Tirage <= 4) then "tissu" else if (Tirage <= 7) then "ferraille" else if (Tirage <= 9) then "cle_usb" else "batterie"

    # ---------- Objets à ramasser ----------

    ObjetAuHasard()<transacts>:string =
        Liste := array{"bois", "bois", "bois", "pierre", "pierre", "ferraille", "ferraille", "tissu", "cle_usb"}
        if (Objet := Liste[GetRandomInt(0, Liste.Length - 1)]) then Objet else "bois"

    PoserObjetAuHasard():void =
        Depart := GetGlobalTransform().Translation
        PoserObjet(ObjetAuHasard(), AutourDe(vector3{Left := Depart.Left, Up := SolUp() + 40.0, Forward := Depart.Forward}, GetRandomFloat(700.0, 2800.0)), true)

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
        if (Id = "bois"):
            Visuel.AddComponents(array{cylinder{Entity := Visuel}})
            Visuel.SetLocalTransform(transform{Scale := vector3{Left := 0.2, Up := 0.6, Forward := 0.2}})
        else if (Id = "pierre"):
            Visuel.AddComponents(array{sphere{Entity := Visuel}})
            Visuel.SetLocalTransform(transform{Scale := vector3{Left := 0.4, Up := 0.3, Forward := 0.4}})
        else if (Id = "tissu"):
            Visuel.AddComponents(array{cone{Entity := Visuel}})
            Visuel.SetLocalTransform(transform{Scale := vector3{Left := 0.4, Up := 0.4, Forward := 0.4}})
        else:
            Visuel.AddComponents(array{cube{Entity := Visuel}})
            Visuel.SetLocalTransform(transform{Scale := if (Id = "cle_usb") then vector3{Left := 0.15, Up := 0.15, Forward := 0.4} else vector3{Left := 0.4, Up := 0.25, Forward := 0.4}})

    FaireRevenir()<suspends>:void =
        Sleep(20.0)
        PoserObjetAuHasard()

    # ---------- Stations ----------

    PoserLesStations():void =
        PoserStation(recette{Resultat := "carte_mere", Quantite := 1, Cout := array{ingredient{Id := "cle_usb", Nombre := 5}}}, vector3{Left := 300.0, Up := 50.0, Forward := 700.0})
        PoserStation(recette{Resultat := "munitions", Quantite := 20, Cout := array{ingredient{Id := "ferraille", Nombre := 2}}}, vector3{Left := -300.0, Up := 50.0, Forward := 700.0})

    PoserStation(Recette:recette, Decalage:vector3):void =
        Objet := entity{}
        Forme := cube{Entity := Objet}
        Interaction := basic_interactable_component{Entity := Objet}
        var Cout:string = ""
        for (I -> Besoin : Recette.Cout):
            set Cout += "{if (I > 0) then ", " else ""}{Besoin.Nombre} {NomObjet(Besoin.Id)}"
        set Interaction.CanInteractMessage = TexteLibre("Fabriquer {Recette.Quantite} {NomObjet(Recette.Resultat)} ({Cout})")
        Objet.AddComponents(array{Forme})
        Objet.AddComponents(array{Interaction})
        if (Monde := GetSimulationEntity[]):
            Monde.AddEntities(array{Objet})
        Objet.SetGlobalTransform(transform{Translation := GetGlobalTransform().Translation + Decalage, Scale := vector3{Left := 2.0, Up := 1.0, Forward := 1.0}})
        Interaction.SucceededEvent.Subscribe(station{Jeu := Self, Recette := Recette}.QuandUtilisee)

    Fabriquer(Joueur:player, Recette:recette):void =
        Sac := LireSauvegarde(Joueur)
        if (Reste := Payer[Sac.Objets, Recette.Cout]):
            if (Recette.Resultat = "munitions"):
                if (EcrireSauvegarde[Joueur, MakeSauvegarde(Reste, Sac.NuitsSurvecues)]):
                    DonnerMunitions(Joueur, Recette.Quantite)
            else if (EcrireSauvegarde[Joueur, MakeSauvegarde(Ajouter(Reste, Recette.Resultat, Recette.Quantite), Sac.NuitsSurvecues)]) {}
            Annonces.Show(Joueur, TexteLibre("Fabriqué : {NomObjet(Recette.Resultat)}"), ?DisplayTime := 2.0)
            Rafraichir(Joueur)
        else:
            Annonces.Show(Joueur, TexteLibre("Il te manque des matériaux"), ?DisplayTime := 2.0)

    # ---------- Joueurs ----------

    QuandJoueurArrive(Joueur:player):void =
        if (not SacTexte[Joueur], Interface := GetPlayerUI[Joueur]):
            Heure := text_block{DefaultTextColor := NamedColors.White, DefaultTextSize := 30.0}
            Sac := text_block{DefaultTextColor := NamedColors.White, DefaultTextSize := 22.0}
            if (set HeureTexte[Joueur] = Heure, set SacTexte[Joueur] = Sac) {}
            Interface.AddWidget(canvas{Slots := array{
                PlacerTexte(Heure, 0.5, 0.0, 70.0),
                PlacerTexte(Sac, 0.5, 0.0, 115.0)}})
        Rafraichir(Joueur)
        spawn { Equiper(Joueur) }

    PlacerTexte(Texte:text_block, X:float, Y:float, Haut:float):canvas_slot =
        Ancre := (/UnrealEngine.com/Temporary/UI:)vector2{X := X, Y := Y}
        canvas_slot{
            Anchors := anchors{Minimum := Ancre, Maximum := Ancre},
            Offsets := margin{Top := Haut},
            Alignment := (/UnrealEngine.com/Temporary/UI:)vector2{X := X, Y := 0.0},
            SizeToContent := true,
            Widget := Texte}

    # Donne le pistolet de départ à chaque réapparition.
    Equiper(Joueur:player)<suspends>:void =
        loop:
            if (Perso := Joueur.GetFortCharacter[], Perso.IsActive[]):
                Sleep(1.0)
                for (Sac : Joueur.FindDescendantComponents(inventory_component), not ADejaPistolet[Joueur]):
                    Sac.AddItemDistribute(CombatPistol_BR_CH2S8_Common{})
                DonnerMunitions(Joueur, 60)
                Perso.EliminatedEvent().Await()
            Sleep(1.0)

    ADejaPistolet(Joueur:player)<transacts><decides>:void =
        Pistolets := for (Sac : Joueur.FindDescendantComponents(inventory_component), Objet : Sac.GetItems(), CombatPistol_BR_CH2S8_Common[Objet]) do Objet
        Pistolets.Length > 0

    DonnerMunitions(Joueur:player, Nombre:int):void =
        Balles := AmmoLightBullets_BR_PreSeason_Common{}
        if (Pile := Balles.GetComponent[stackable_component]):
            Pile.SetStackSize(Nombre)
        for (Sac : Joueur.FindDescendantComponents(inventory_component), not Balles.GetParent[]):
            Sac.AddItemDistribute(Balles)

    Donner(Joueur:player, Id:string, Nombre:int):void =
        Sac := LireSauvegarde(Joueur)
        if (EcrireSauvegarde[Joueur, MakeSauvegarde(Ajouter(Sac.Objets, Id, Nombre), Sac.NuitsSurvecues)]):
            Rafraichir(Joueur)

    Rafraichir(Joueur:player):void =
        Sac := LireSauvegarde(Joueur)
        var Ligne:string = "Nuits survécues : {Sac.NuitsSurvecues}"
        for (Id : OrdreObjets, Nombre := Sac.Objets[Id], Nombre > 0):
            set Ligne += "    {NomObjet(Id)} : {Nombre}"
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
            Jeu.Donner(Joueur, Id, 1)
            if (Revient?):
                spawn { Jeu.FaireRevenir() }

station := class:
    Jeu:jeu_zombie_device
    Recette:recette

    QuandUtilisee(Agent:agent):void =
        if (Joueur := player[Agent]):
            Jeu.Fabriquer(Joueur, Recette)
