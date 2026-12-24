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

    # Commandes. Tirer, viser et s'accroupir existent chez tout le monde, à la souris,
    # à la manette et sur mobile. Celles qu'on ajoute (« personnalisées ») peuvent n'avoir aucune touche.
    @editable
    BoutonMenu:input_trigger_device = input_trigger_device{}
    # Viser : arrête la construction, sinon lance l'arme de jet.
    @editable
    BoutonViser:input_trigger_device = input_trigger_device{}
    # Ces deux-là ne marchent que pendant la construction.
    @editable
    BoutonPoser:input_trigger_device = input_trigger_device{}
    @editable
    BoutonTourner:input_trigger_device = input_trigger_device{}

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
    # Nombre d'objets à ramasser en même temps sur la carte.
    # Au-delà, la carte rame.
    ZombiesMaxi:int = 28
    ObjetsSurLaCarte:int = 190
    # Le bouclier revient tout seul après ce temps sans être touché, en secondes.
    @editable
    AttenteBouclier:float = 10.0

    var Nuit:logic = false
    var NumeroJour:int = 1
    var ZombiesVivants:int = 0
    # Les zombies présents, pour les pièges.
    var Horde:[]agent = array{}
    # Dégâts venant de nous, à ne pas compter comme des coups d'arme.
    var MesCoups:[agent]int = map{}
    var HeureTexte:[player]text_block = map{}
    var SacTexte:[player]text_block = map{}
    var AideTexte:[player]text_block = map{}
    var BoussoleTexte:[player]text_block = map{}
    var Menus:[player]menu_joueur = map{}
    var Chantiers:[player]constructeur = map{}
    # Moment du dernier coup reçu, pour le bouclier.
    var DernierCoup:[player]float = map{}
    var Repose:[player]float = map{}
    # Jusqu'à quand chaque joueur est infecté par une morsure.
    var Infectes:[player]float = map{}
    var DernierAccroupi:[player]float = map{}
    var DerniereGorgee:[player]float = map{}
    # Endroits de la carte où un objet attend déjà.
    var LieuxPris:[int]logic = map{}
    # Quelqu'un a dormi : la nuit s'arrête.
    var Dormi:logic = false
    # Créés au démarrage, parce qu'ils ont besoin de l'appareil.
    var LaBase:?base_du_joueur = false
    var LArsenal:?arsenal = false
    Base()<transacts>:base_du_joueur = if (B := LaBase?) then B else base_du_joueur{Jeu := Self}
    Arsenal()<transacts>:arsenal = if (A := LArsenal?) then A else arsenal{Jeu := Self}

    AjouterAuMonde(Objet:entity):void =
        if (Monde := GetSimulationEntity[]):
            Monde.AddEntities(array{Objet})

    OnBegin<override>()<suspends>:void =
        set LaBase = option{base_du_joueur{Jeu := Self}}
        set LArsenal = option{arsenal{Jeu := Self}}
        Zombies.EliminatedEvent.Subscribe(QuandZombieElimine)
        BoutonMenu.PressedEvent.Subscribe(ToucheMenu)
        BoutonViser.PressedEvent.Subscribe(ToucheViser)
        GetPlayspace().PlayerAddedEvent().Subscribe(QuandJoueurArrive)
        for (Joueur : GetPlayspace().GetPlayers()):
            QuandJoueurArrive(Joueur)
        PoserLesBornes()
        for (Numero := 1..ObjetsSurLaCarte):
            PoserObjetAuHasard()
        spawn { BoucleZombies() }
        spawn { BoucleProduction() }
        spawn { BoucleBouclier() }
        spawn { BoucleParachute() }
        spawn { BoucleInfection() }
        spawn { BoucleBoussole() }
        spawn { Base().BouclePieges() }
        spawn { Base().BoucleCloche() }
        BoucleJourNuit()

    # ---------- Jour et nuit ----------

    BoucleJourNuit()<suspends>:void =
        loop:
            set Nuit = false
            Annonces.Show(TexteLibre("Jour {NumeroJour} : fouille et prépare-toi"), ?DisplayTime := 5.0)
            Compter(DureeJour, 7.0, 19.0, "Jour {NumeroJour}, nuit dans ")

            set Nuit = true
            set Dormi = false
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
            set MesCoups = map{}
            set NumeroJour += 1

    ReprendreAuJour(Jour:int):void =
        set NumeroJour = Max(NumeroJour, Jour)

    # Fait avancer l'heure du ciel et le compte à rebours.
    Compter(Duree:float, HeureDebut:float, HeureFin:float, Debut:string)<suspends>:void =
        var Ecoule:float = 0.0
        loop:
            if (Ecoule >= Duree or (Nuit? and Dormi?)) then break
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
            Limite := if (Nuit?) then Min(ZombiesMaxi, ZombiesNuit + (NumeroJour - 1) * ZombiesEnPlusParNuit) else ZombiesJour
            Joueurs := GetPlayspace().GetPlayers()
            if:
                ZombiesVivants < Limite
                Joueur := Joueurs[GetRandomInt(0, Joueurs.Length - 1)]
                Perso := Joueur.GetFortCharacter[]
                Perso.IsActive[]
            then:
                Centre := Perso.GetGlobalViewTransform().Translation
                Apparu := Zombies.SpawnAt(EndroitPourZombie(Centre))
                if (Zombie := Apparu?):
                    set ZombiesVivants += 1
                    set Horde += array{Zombie}
                    if (Corps := Zombie.GetFortCharacter[]):
                        Vie := Min(400.0, 60.0 + 8.0 * (NumeroJour - 1))
                        Corps.SetMaxHealth(Vie)
                        Corps.SetHealth(Vie)
                        Corps.DamagedEvent().Subscribe(zombie_touche{Jeu := Self, Zombie := Zombie, Corps := Corps}.Quand)
                    # La nuit ils courent et sentent les joueurs de loin.
                    if (Comportement := zombie_comportement[Zombie.GetNPCBehavior[]]):
                        set Comportement.Jeu = option{Self}
                        set Comportement.Vitesse = if (Nuit?) then 1.0 else 0.6
                        set Comportement.Vue = if (Nuit?) then 20000.0 else 2200.0
            Sleep(if (Nuit?) then 1.5 else 4.0)

    # Dehors, ni trop près ni trop loin du joueur, jamais dans la base.
    EndroitPourZombie(Centre:vector3)<transacts>:vector3 =
        var Choisi:vector3 = AutourDe(vector3{Left := Centre.Left, Up := SolUp() + 100.0, Forward := Centre.Forward}, 3000.0)
        var Trouve:logic = false
        for (Essai := 1..25, not Trouve?, L := LieuxDeLaCarte[GetRandomInt(0, LieuxDeLaCarte.Length - 1)], L.Zone = "foret" or L.Zone = "jardin" or L.Zone = "roche"):
            Ici := PositionDe(L)
            Ecart := Distance(vector3{Left := Ici.Left, Up := Centre.Up, Forward := Ici.Forward}, Centre)
            if (Ecart > 1800.0, Ecart < 4800.0):
                set Choisi = vector3{Left := Ici.Left, Up := SolUp() + Ici.Up + 100.0, Forward := Ici.Forward}
                set Trouve = true
        Choisi

    # Nos dégâts : pièges, lancers, poison. L'auteur touche l'expérience.
    Blesser(Zombie:agent, Degats:float, Auteur:?player):void =
        if (Corps := Zombie.GetFortCharacter[], Corps.IsActive[]):
            Avant := if (N := MesCoups[Zombie]) then N else 0
            if (set MesCoups[Zombie] = Avant + 1) {}
            if (Joueur := Auteur?, Perso := Joueur.GetFortCharacter[]):
                Corps.Damage(damage_args{Instigator := option{Perso}, Source := option{Perso}, Amount := Degats})
            else:
                Corps.Damage(Degats)

    Bloquer(Zombie:agent, Secondes:float):void =
        if (Comportement := zombie_comportement[Zombie.GetNPCBehavior[]]):
            Comportement.Bloquer(Secondes)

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
                PoserObjet(Butin, vector3{Left := Ici.Left, Up := Max(SolUp(), Ici.Up - 160.0), Forward := Ici.Forward}, -1)
            else:
                Donner(Joueur, Butin, 1)

    ButinDeZombie()<transacts>:string =
        # Les zombies de la nuit laissent parfois de l'acide, pour les flèches.
        if (Nuit?, GetRandomInt(1, 100) <= 15):
            return "acide"
        Tirage := GetRandomInt(1, 10)
        if (Tirage <= 4) then "tissu" else if (Tirage <= 7) then "os" else if (Tirage <= 9) then "cuir" else "viande"

    # ---------- Objets à ramasser ----------

    # Chaque endroit de la carte a ses matériaux. Le verre, les tuyaux, les ressorts
    # et le caoutchouc n'apparaissent qu'à l'approche de l'âge du fer.
    ObjetPour(Zone:string)<transacts>:string =
        Fer := if (NiveauDuGroupe() >= 8) then true else false
        Liste := case (Zone):
            "foret" => array{"bois", "bois", "bois", "bois", "bois", "fibre", "fibre", "fibre", "fibre", "graine", "os", "viande"}
            "roche" => array{"pierre", "pierre", "pierre", "pierre", "pierre", "charbon"}
            "maison" => array{"tissu", "tissu", "tissu", "cuir", "cuir", "legume", "eau", "eau", "bois", "os"} + (if (Fer?) then array{"verre", "verre", "tuyau", "ressort"} else array{})
            "jardin" => array{"graine", "graine", "legume", "legume", "fibre", "eau", "viande"}
            _ => array{"ferraille", "ferraille", "ferraille", "ferraille", "cuir", "tissu"} + (if (Fer?) then array{"caoutchouc", "caoutchouc", "ressort", "ferraille"} else array{})
        if (Objet := Liste[GetRandomInt(0, Liste.Length - 1)]) then Objet else "bois"

    NiveauDuGroupe()<transacts>:int =
        var Mieux:int = 1
        for (Joueur : GetPlayspace().GetPlayers()):
            set Mieux = Max(Mieux, NiveauDe(LireSauvegarde(Joueur).Xp))
        Mieux

    # Combien on en ramasse d'un coup. Les outils doublent leur matériau.
    QuantiteRamassee(Sac:sauvegarde_joueur, Id:string)<transacts>:int =
        case (Id):
            "bois" => if (Combien(Sac, "hache_en_fer") > 0) then 20 else if (Combien(Sac, "hache_en_pierre") > 0) then 10 else 5
            "pierre" => if (Combien(Sac, "pioche_en_fer") > 0) then 20 else if (Combien(Sac, "pioche_en_pierre") > 0) then 10 else 5
            "fibre" => 5
            "charbon" => 3
            "ferraille" => if (Combien(Sac, "pioche_en_fer") > 0) then 8 else 4
            "caoutchouc" => 2
            "tuyau" => 2
            "ressort" => 2
            "tissu" => 2
            "cuir" => 2
            "legume" => 2
            "graine" => 2
            "eau" => 2
            _ => 1

    PoserObjetAuHasard():void =
        var Pose:logic = false
        for (Essai := 1..20, not Pose?, N := GetRandomInt(0, LieuxDeLaCarte.Length - 1), not LieuxPris[N]?, L := LieuxDeLaCarte[N]):
            set Pose = true
            if (set LieuxPris[N] = true) {}
            Ici := PositionDe(L)
            PoserObjet(ObjetPour(L.Zone), vector3{Left := Ici.Left, Up := SolUp() + Ici.Up, Forward := Ici.Forward}, N)

    # Lieu : numéro de l'endroit de la carte, ou -1 pour ce qui tombe d'un zombie.
    PoserObjet(Id:string, Position:vector3, Lieu:int):void =
        Objet := entity{}
        Forme := ModeleObjet(Objet, Id)
        set Forme.Collidable = false
        set Forme.Queryable = true
        set Forme.CanAffectNavigation = false
        Interaction := basic_interactable_component{Entity := Objet}
        set Interaction.CanInteractMessage = TexteLibre("Ramasser : {NomObjet(Id)}")
        Objet.AddComponents(array{Forme})
        Objet.AddComponents(array{Interaction})
        if (Monde := GetSimulationEntity[]):
            Monde.AddEntities(array{Objet})
        Objet.SetGlobalTransform(transform{Translation := Position, Rotation := MakeRotationFromYawPitchRollDegrees(GetRandomFloat(0.0, 360.0), 0.0, 0.0), Scale := vector3{Left := 1.3, Up := 1.3, Forward := 1.3}})
        Interaction.SucceededEvent.Subscribe(objet_au_sol{Jeu := Self, Id := Id, Objet := Objet, Lieu := Lieu}.QuandRamasse)

    # Plus tard, un autre objet apparaît ailleurs sur la carte.
    FaireRevenir(Lieu:int)<suspends>:void =
        Sleep(GetRandomFloat(30.0, 70.0))
        if (set LieuxPris[Lieu] = false) {}
        PoserObjetAuHasard()

    # ---------- Panneaux et stations ----------

    # Les deux panneaux du départ ouvrent les menus, pour qui n'a pas de clavier.
    PoserLesBornes():void =
        PoserBorne("Ouvrir les technologies", page_menu.Technologies, 480.0)
        PoserBorne("Fabriquer et construire", page_menu.Fabrication, -480.0)

    PoserBorne(Texte:string, Page:page_menu, Cote:float):void =
        Objet := entity{}
        Interaction := basic_interactable_component{Entity := Objet}
        set Interaction.CanInteractMessage = TexteLibre(Texte)
        Objet.AddComponents(array{Modeles.SM_panneau{Entity := Objet}})
        Objet.AddComponents(array{Interaction})
        if (Monde := GetSimulationEntity[]):
            Monde.AddEntities(array{Objet})
        Objet.SetGlobalTransform(transform{Translation := vector3{Left := 2420.0, Up := SolUp(), Forward := Cote}, Rotation := NouvelleRotation(2)})
        Interaction.SucceededEvent.Subscribe(borne{Jeu := Self, Page := Page}.QuandUtilisee)

    # Ce qu'on peut faire avec une pièce de la base. Vide : rien.
    TexteUtiliser(Id:string):string =
        case (Id):
            "etabli" => "Fabriquer"
            "etabli_renforce" => "Fabriquer"
            "feu_de_camp" => "Cuisiner"
            "forge" => "Forger"
            "table_de_soins" => "Préparer des soins"
            "lit" => "Dormir"
            "porte_en_bois" => "Ouvrir ou fermer"
            "coffre_en_bois" => "Voir le sac et l'équipement"
            "canape" => "S'asseoir un moment"
            "tour_de_guet" => "Monter"
            "broyeur" => "Broyer une arme"
            "coffre_en_metal" => "Voir le sac et l'équipement"
            _ => ""

    UtiliserPiece(Joueur:player, Piece:piece_vivante):void =
        case (Piece.Donnee.Id):
            "lit" => Dormir(Joueur)
            "porte_en_bois" => Base().OuvrirPorte(Piece)
            "coffre_en_bois" => OuvrirMenu(Joueur, page_menu.Equipement)
            "broyeur" => OuvrirMenu(Joueur, page_menu.Broyeur)
            "tour_de_guet" =>
                if (Perso := Joueur.GetFortCharacter[], Perso.TeleportTo[Piece.Position + vector3{Left := 0.0, Up := 530.0, Forward := 0.0}, NouvelleRotation(0)]) {}
            "canape" =>
                if (set Repose[Joueur] = GetSimulationElapsedTime() + 600.0) {}
                AppliquerEquipement(Joueur, false)
                if (Perso := Joueur.GetFortCharacter[]):
                    Perso.Heal(20.0)
                Annonces.Show(Joueur, TexteLibre("Reposé : 20 points de vie de plus pendant 10 minutes"), ?DisplayTime := 3.0)
            "coffre_en_metal" => OuvrirMenu(Joueur, page_menu.Equipement)
            _ => OuvrirMenu(Joueur, page_menu.Fabrication)

    OuvrirMenu(Joueur:player, Page:page_menu):void =
        if (C := Chantiers[Joueur]):
            C.Fin.Signal()
        if (Menu := Menus[Joueur]):
            Menu.Ouvrir(Page)

    # On ne dort que la nuit, sans zombie autour.
    Dormir(Joueur:player):void =
        Proches := for (Z : Horde, Corps := Z.GetFortCharacter[], Ici := Corps.GetGlobalViewTransform().Translation, Abs(Ici.Left) < 3400.0, Abs(Ici.Forward) < 3400.0) do 1
        if (not Nuit?):
            Annonces.Show(Joueur, TexteLibre("On ne dort que la nuit. Tu reviendras ici si tu meurs."), ?DisplayTime := 3.0)
        else if (Proches.Length > 0):
            Annonces.Show(Joueur, TexteLibre("Impossible de dormir, {Proches.Length} zombie(s) près de la base"), ?DisplayTime := 3.0)
        else:
            set Dormi = true

    # ---------- Construire ----------

    # Sans identifiant : on démonte.
    Construire(Joueur:player, Id:string):void =
        if (C := Chantiers[Joueur]):
            C.Fin.Signal()
        spawn { Chantier(Joueur, Id) }

    Chantier(Joueur:player, Id:string)<suspends>:void =
        # Le temps que l'ancien aperçu et le menu se ferment.
        Sleep(0.15)
        C := constructeur{Jeu := Self, Joueur := Joueur, Genre := if (G := GenreDe[Id]) then option{G} else false}
        if (set Chantiers[Joueur] = C) {}
        C.Lancer()

    Aider(Joueur:player, Texte:string):void =
        if (Aide := AideTexte[Joueur]):
            Aide.SetText(TexteLibre(Texte))

    ToucheMenu(Agent:agent):void =
        if (Joueur := player[Agent]):
            OuvrirMenu(Joueur, if (Menu := Menus[Joueur]) then Menu.Page else page_menu.Technologies)

    # S'accroupir deux fois de suite ouvre le menu, avec n'importe quelle manette ou clavier.
    QuandAccroupi(Resultat:tuple(fort_character, logic)):void =
        if (Resultat(1)?, Agent := Resultat(0).GetAgent[], Joueur := player[Agent], not EnChantier[Joueur]):
            Maintenant := GetSimulationElapsedTime()
            Avant := if (D := DernierAccroupi[Joueur]) then D else -100.0
            if (set DernierAccroupi[Joueur] = Maintenant) {}
            if (Maintenant - Avant < 0.7):
                ToucheMenu(Agent)

    EnChantier(Joueur:player)<transacts><decides>:void =
        C := Chantiers[Joueur]
        C.EnCours?

    ToucheViser(Agent:agent):void =
        if (Joueur := player[Agent]):
            if (EnChantier[Joueur], C := Chantiers[Joueur]):
                C.Fin.Signal()
            else:
                Arsenal().Viser(Joueur)

    # Les machines travaillent toutes seules, une fois par minute.
    BoucleProduction()<suspends>:void =
        loop:
            Sleep(60.0)
            if (Base().Nombre("etabli_de_reparation") > 0):
                Base().Reparer(0.25)
            for (Joueur : GetPlayspace().GetPlayers()):
                Sac := LireSauvegarde(Joueur)
                var Objets:[string]int = Sac.Objets
                for (M : Machines, N := Base().Nombre(M.Id), N > 0, Avant := Combien(Sac, M.Donne)):
                    set Objets = Ajouter(Objets, M.Donne, Max(0, Min(M.Nombre * N, Capacite(Sac) - Avant)))
                if (EcrireSauvegarde[Joueur, Copie(Sac, ?Objets := Objets)]):
                    Rafraichir(Joueur)

    # ---------- Technologies et fabrication ----------

    Debloquer(Joueur:player, Id:string):void =
        Sac := LireSauvegarde(Joueur)
        for (T : ToutesTechnos, T.Id = Id, T.Pret?, not Connait[Sac, Id], T.Niveau <= NiveauDe(Sac.Xp), T.Points <= PointsRestants(Sac)):
            if (EcrireSauvegarde[Joueur, AvecTechno(Sac, Id)]):
                Annonces.Show(Joueur, TexteLibre("Débloqué : {T.Nom}"), ?DisplayTime := 2.0)
        Rafraichir(Joueur)

    # Ce qui se fabrique dans le menu : le reste se pose dans la base. Et les flèches avec l'arc.
    RecettesConnues(Sac:sauvegarde_joueur)<transacts>:[]techno =
        Connues := for (T : ToutesTechnos, T.Pret?, Connait[Sac, T.Id], not GenreDe[T.Id], T.Id <> "construction_en_bois", T.Id <> "construction_en_pierre") do T
        Connues + (if (Connait[Sac, "arc"]) then array{Fleches} else array{})

    Fleches:techno = techno{Niveau := 3, Points := 1, Id := "fleche", Nom := "Flèches", Station := "etabli", Quantite := 10, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 2}, ingredient{Id := "pierre", Nombre := 2}}}

    PiecesConnues(Sac:sauvegarde_joueur)<transacts>:[]genre_piece =
        for (G : ToutesPieces, Connait[Sac, G.Techno]) do G

    # Ce qu'on refait autant qu'on veut. Le reste ne se fabrique qu'une fois.
    SeRefait:[]string = array{"corde", "bandage", "legumes_grilles", "viande_grillee", "soupe", "fleche", "fleche_enflammee", "fleche_acide", "lingot_de_fer", "clou", "planche", "roue", "engrenage", "ciment", "antidote", "petite_potion_de_bouclier"}
    # Parmi eux, ce qui reste dans notre sac au lieu d'aller dans l'inventaire Fortnite.
    SeGarde:[]string = array{"corde", "fleche_enflammee", "fleche_acide", "lingot_de_fer", "clou", "planche", "roue", "engrenage", "ciment", "antidote"}

    Dans(Liste:[]string, Id:string)<transacts><decides>:void =
        Trouves := for (X : Liste, X = Id) do 1
        Trouves.Length > 0

    UnSeul(Id:string)<transacts><decides>:void = not Dans[SeRefait, Id]

    Fabriquer(Joueur:player, Id:string):void =
        Sac := LireSauvegarde(Joueur)
        for (T : RecettesConnues(Sac), T.Id = Id, T.Station = "" or Base().StationPrete[Joueur, T.Station], not (UnSeul[Id], Combien(Sac, Id) > 0)):
            if (Reste := Payer[Sac.Objets, T.Cout]):
                Garde := if (Dans[SeGarde, Id] or UnSeul[Id]) then Ajouter(Reste, Id, T.Quantite) else Reste
                var Ecrit:logic = false
                if (EcrireSauvegarde[Joueur, Copie(Sac, ?Objets := Garde)]):
                    set Ecrit = true
                if (Ecrit?):
                    DonnerObjetFortnite(Joueur, Id)
                    # Une nouvelle arme va directement en main s'il reste de la place.
                    if (SePorte[Id]):
                        Arsenal().Basculer(Joueur, Id)
                    if (ArmeDeJetDe[Id]):
                        ChoisirJet(Joueur, Id)
                    if (Id = "fleche_enflammee" or Id = "fleche_acide"):
                        ChoisirFleche(Joueur, Id)
                    AppliquerEquipement(Joueur, true)
                    Annonces.Show(Joueur, TexteLibre("Fabriqué : {T.Nom}"), ?DisplayTime := 2.0)
                    GagnerXp(Joueur, if (UnSeul[Id]) then 15 else 4)
        Rafraichir(Joueur)

    ChoisirJet(Joueur:player, Id:string):void =
        if (EcrireSauvegarde[Joueur, AvecArmeDeJet(LireSauvegarde(Joueur), Id)]) {}
        Rafraichir(Joueur)

    ChoisirFleche(Joueur:player, Id:string):void =
        if (EcrireSauvegarde[Joueur, AvecFleche(LireSauvegarde(Joueur), Id)]) {}
        Rafraichir(Joueur)

    # À partir du jour 4, une morsure sur dix infecte : on perd de la vie petit à petit.
    Mordu(Agent:agent):void =
        if (Joueur := player[Agent], NumeroJour >= 4, GetRandomInt(1, 100) <= 10):
            if (not (Infectes[Joueur] > GetSimulationElapsedTime())):
                if (set Infectes[Joueur] = GetSimulationElapsedTime() + 90.0) {}
                Annonces.Show(Joueur, TexteLibre("Infecté ! Prends un antidote, ou tiens 90 secondes."), ?DisplayTime := 4.0)

    BoucleInfection()<suspends>:void =
        loop:
            Sleep(5.0)
            for (Joueur : GetPlayspace().GetPlayers(), Infectes[Joueur] > GetSimulationElapsedTime(), Perso := Joueur.GetFortCharacter[], Perso.IsActive[]):
                if (Perso.GetHealth() > 12.0):
                    Perso.SetHealth(Perso.GetHealth() - 4.0)

    PrendreAntidote(Joueur:player):void =
        if (Combien(LireSauvegarde(Joueur), "antidote") > 0):
            Donner(Joueur, "antidote", -1)
            if (set Infectes[Joueur] = 0.0) {}
            if (Perso := Joueur.GetFortCharacter[]):
                Perso.Heal(20.0)

    # Rend la moitié des matériaux d'une arme rangée.
    Broyer(Joueur:player, Id:string):void =
        Sac := LireSauvegarde(Joueur)
        for (T : ToutesTechnos, T.Id = Id, Combien(Sac, Id) > 0):
            var Objets:[string]int = Ajouter(Sac.Objets, Id, -1)
            for (M : T.Cout, Moitie := Quotient[M.Nombre, 2], Moitie > 0):
                set Objets = Ajouter(Objets, M.Id, Moitie)
            if (EcrireSauvegarde[Joueur, Copie(Sac, ?Objets := Objets)]) {}
        Rafraichir(Joueur)

    # Les bottes à ressort lancent le joueur bien plus haut.
    QuandSaute(Perso:fort_character):void =
        if (Agent := Perso.GetAgent[], Joueur := player[Agent], Combien(LireSauvegarde(Joueur), "bottes_a_ressort") > 0):
            Elan := Perso.GetLinearVelocity()
            Perso.SetLinearVelocity(vector3{Left := Elan.Left, Up := 1150.0, Forward := Elan.Forward})

    # Une gorgée de gourde rend un peu de vie contre une eau.
    Boire(Joueur:player):void =
        Maintenant := GetSimulationElapsedTime()
        Avant := if (D := DerniereGorgee[Joueur]) then D else -100.0
        if (Combien(LireSauvegarde(Joueur), "eau") > 0, Maintenant - Avant > 8.0, Perso := Joueur.GetFortCharacter[], Perso.IsActive[]):
            if (set DerniereGorgee[Joueur] = Maintenant) {}
            Perso.Heal(25.0)
            Donner(Joueur, "eau", -1)

    GagnerXp(Joueur:player, Gain:int):void =
        Sac := LireSauvegarde(Joueur)
        Avant := NiveauDe(Sac.Xp)
        Apres := NiveauDe(Sac.Xp + Gain)
        # Séparé du test suivant : un test raté dans le même if annulerait l'écriture.
        if (EcrireSauvegarde[Joueur, AvecXp(Sac, Gain)]) {}
        if (Apres > Avant):
            Annonces.Show(Joueur, TexteLibre("Niveau {Apres} ! {PointsParNiveau} points de technologie en plus"), ?DisplayTime := 4.0)
        Rafraichir(Joueur)

    # Ce qui se consomme va dans l'inventaire de Fortnite. Les armes portées sont dans armes.verse.
    DonnerObjetFortnite(Joueur:player, Id:string):void =
        case (Id):
            "fleche" => DonnerItem(Joueur, AmmoArrows_BR_CH2S6_Common{}, 10)
            "bandage" => DonnerItem(Joueur, Bandage_BR_PreSeason_Common{}, 2)
            "legumes_grilles" => DonnerItem(Joueur, Corn_BR_CH2S3_Common{}, 1)
            "viande_grillee" => DonnerItem(Joueur, Meat_BR_CH2S6_Uncommon{}, 1)
            "soupe" => DonnerItem(Joueur, Cabbage_BR_CH2S3_Common{}, 2)
            "petite_potion_de_bouclier" => DonnerItem(Joueur, SmallShieldPotion_BR_CH1S2_Uncommon{}, 1)
            _ => {}

    DonnerItem(Joueur:player, Item:entity, Nombre:int):void =
        if (Nombre > 1, Pile := Item.GetComponent[stackable_component]):
            Pile.SetStackSize(Nombre)
        for (Sac : Joueur.FindDescendantComponents(inventory_component), not Item.GetParent[]):
            Sac.AddItemDistribute(Item)

    # ---------- Bouclier et tenue ----------

    BouclierMax(Sac:sauvegarde_joueur)<transacts>:float =
        if (Combien(Sac, "bouclier_de_fer") > 0) then 50.0 else if (Combien(Sac, "bouclier_de_cuir") > 0) then 25.0 else 0.0

    # Un moment sur le canapé donne 20 points de vie de plus pendant 10 minutes.
    VieDe(Joueur:player)<transacts>:float =
        Repos := if (R := Repose[Joueur], R > GetSimulationElapsedTime()) then 20.0 else 0.0
        VieMax(LireSauvegarde(Joueur)) + Repos

    VieMax(Sac:sauvegarde_joueur)<transacts>:float =
        if (Combien(Sac, "pompier") > 0) then 190.0 else if (Combien(Sac, "motard") > 0) then 165.0 else if (Combien(Sac, "chasseur") > 0) then 140.0 else if (Combien(Sac, "recuperation") > 0) then 120.0 else 100.0

    # Remplir : vrai à l'apparition ou quand on vient de fabriquer.
    AppliquerEquipement(Joueur:player, Remplir:logic):void =
        if (Perso := Joueur.GetFortCharacter[], Perso.IsActive[]):
            Sac := LireSauvegarde(Joueur)
            if (Perso.GetMaxHealth() <> VieDe(Joueur)):
                Perso.SetMaxHealth(VieDe(Joueur))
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

    # Le parachute freine tout seul les grandes chutes.
    BoucleParachute()<suspends>:void =
        loop:
            Sleep(0.1)
            for (Joueur : GetPlayspace().GetPlayers(), Perso := Joueur.GetFortCharacter[], Perso.IsActive[], Perso.IsInAir[]):
                Elan := Perso.GetLinearVelocity()
                if (Elan.Up < -850.0, Combien(LireSauvegarde(Joueur), "parachute") > 0):
                    Perso.SetLinearVelocity(vector3{Left := Elan.Left, Up := -500.0, Forward := Elan.Forward})

    # La boussole donne la direction et la distance de la base.
    BoucleBoussole()<suspends>:void =
        loop:
            Sleep(0.4)
            for (Joueur : GetPlayspace().GetPlayers(), Texte := BoussoleTexte[Joueur]):
                if (Combien(LireSauvegarde(Joueur), "boussole") > 0, Perso := Joueur.GetFortCharacter[], Perso.IsActive[]):
                    Vue := Perso.GetGlobalViewTransform()
                    Vers := vector3{Left := -Vue.Translation.Left, Up := 0.0, Forward := -Vue.Translation.Forward}
                    Loin := Sqrt(Vers.Left * Vers.Left + Vers.Forward * Vers.Forward)
                    if (Loin > 2500.0, Metres := Floor[Loin / 100.0]):
                        Devant := DotProduct(Vers, Vue.Rotation.GetForwardAxis()) / Loin
                        Gauche := DotProduct(Vers, Vue.Rotation.GetLeftAxis()) / Loin
                        Sens := if (Devant > 0.85) then "tout droit" else if (Devant < -0.7) then "derrière toi" else if (Gauche > 0.0) then "à gauche" else "à droite"
                        Texte.SetText(TexteLibre("Base : {Metres} m, {Sens}"))
                    else:
                        Texte.SetText(TexteLibre(""))

    NoterCoup(Joueur:player):void =
        if (set DernierCoup[Joueur] = GetSimulationElapsedTime()) {}

    # ---------- Joueurs ----------

    QuandJoueurArrive(Joueur:player):void =
        if (not SacTexte[Joueur], Interface := GetPlayerUI[Joueur]):
            Heure := text_block{DefaultTextColor := NamedColors.White, DefaultTextSize := 30.0}
            Sac := text_block{DefaultTextColor := NamedColors.White, DefaultTextSize := 20.0}
            Aide := text_block{DefaultTextColor := NamedColors.White, DefaultTextSize := 26.0}
            Boussole := text_block{DefaultTextColor := NamedColors.White, DefaultTextSize := 20.0}
            if (set HeureTexte[Joueur] = Heure, set SacTexte[Joueur] = Sac, set AideTexte[Joueur] = Aide, set BoussoleTexte[Joueur] = Boussole) {}
            if (set Menus[Joueur] = menu_joueur{Jeu := Self, Joueur := Joueur}) {}
            Interface.AddWidget(canvas{Slots := array{
                PlacerTexte(Heure, 0.5, 0.0, 14.0),
                PlacerTexte(Sac, 0.0, 0.0, 170.0),
                PlacerTexte(Boussole, 0.5, 0.0, 56.0),
                PlacerTexte(Aide, 0.5, 1.0, -230.0)}})
        Base().Accueillir(Joueur)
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
        var Mort:logic = false
        loop:
            if (Perso := Joueur.GetFortCharacter[], Perso.IsActive[]):
                Sleep(1.0)
                NoterCoup(Joueur)
                Coup := coup_recu{Jeu := Self, Joueur := Joueur}
                Abo1 := Perso.DamagedEvent().Subscribe(Coup.Quand)
                Abo2 := Perso.DamagedShieldEvent().Subscribe(Coup.Quand)
                Abo3 := Perso.JumpedEvent().Subscribe(QuandSaute)
                Abo4 := Perso.CrouchedEvent().Subscribe(QuandAccroupi)
                if (set Infectes[Joueur] = 0.0) {}
                AppliquerEquipement(Joueur, true)
                Arsenal().ToutDonner(Joueur)
                # Avec un lit, on revient dans la base au lieu du départ.
                if (Mort?, Lit := Base().LePlusPresDe["lit"]):
                    if (Perso.TeleportTo[Lit.Position + vector3{Left := 0.0, Up := 160.0, Forward := 0.0}, NouvelleRotation(0)]) {}
                Perso.EliminatedEvent().Await()
                Abo1.Cancel()
                Abo2.Cancel()
                Abo3.Cancel()
                Abo4.Cancel()
                set Mort = true
            Sleep(1.0)

    # Le sac garde 200 de chaque matériau, plus les coffres de la base, le petit sac et la charrette.
    Capacite(Sac:sauvegarde_joueur)<transacts>:int =
        Petit := if (Combien(Sac, "petit_sac") > 0) then 200 else 0
        Roulant := if (Combien(Sac, "charrette") > 0) then 600 else 0
        200 + Petit + Roulant + 200 * Base().Nombre("coffre_en_bois") + 500 * Base().Nombre("coffre_en_metal")

    # Un nombre négatif retire.
    Donner(Joueur:player, Id:string, Nombre:int):void =
        Sac := LireSauvegarde(Joueur)
        Avant := Combien(Sac, Id)
        Voulu := if (Dans[OrdreMateriaux, Id], Nombre > 0) then Max(Avant, Min(Avant + Nombre, Capacite(Sac))) else Max(0, Avant + Nombre)
        if (Voulu = Avant, Nombre > 0):
            Annonces.Show(Joueur, TexteLibre("Sac plein : {NomObjet(Id)}. Il faut un coffre de plus."), ?DisplayTime := 2.0)
        if (EcrireSauvegarde[Joueur, Copie(Sac, ?Objets := Ajouter(Sac.Objets, Id, Voulu - Avant))]):
            Rafraichir(Joueur)

    OrdreMateriaux:[]string = array{"bois", "pierre", "fibre", "tissu", "cuir", "os", "viande", "legume", "graine", "eau", "charbon", "ferraille", "acide", "corde", "lingot_de_fer", "clou", "planche", "roue", "engrenage", "ciment", "caoutchouc", "tuyau", "verre", "ressort", "conserve"}

    Rafraichir(Joueur:player):void =
        Sac := LireSauvegarde(Joueur)
        var Ligne:string = "Niveau {NiveauDe(Sac.Xp)}, encore {XpManquante(Sac.Xp)} XP\nPoints de technologie : {PointsRestants(Sac)}\nNuits survécues : {Sac.NuitsSurvecues}\nMenu : accroupis-toi deux fois\n"
        if (Sac.ArmeDeJet <> ""):
            set Ligne += "Viser : lancer ({NomObjet(Sac.ArmeDeJet)})\n"
        # Deux matériaux par ligne, pour ne pas descendre jusqu'à la barre de vie.
        var Rang:int = 0
        for (Id : OrdreMateriaux, Nombre := Sac.Objets[Id], Nombre > 0):
            set Ligne += if (Mod[Rang, 2] = 0) then "\n{NomObjet(Id)} {Nombre}" else "   {NomObjet(Id)} {Nombre}"
            set Rang += 1
        if (Texte := SacTexte[Joueur]):
            Texte.SetText(TexteLibre(Ligne))

    # ---------- Outils ----------

    # Le sol de la carte est à zéro ; les appareils sont rangés dessous.
    SolUp()<transacts>:float = 0.0

    AutourDe(Centre:vector3, Rayon:float)<transacts>:vector3 =
        Angle := GetRandomFloat(0.0, 2.0 * PiFloat)
        Centre + vector3{Left := Cos(Angle) * Rayon, Up := 0.0, Forward := Sin(Angle) * Rayon}

# ---------- Liens entre les objets du monde et le jeu ----------

objet_au_sol := class:
    Jeu:jeu_zombie_device
    Id:string
    Objet:entity
    Lieu:int

    QuandRamasse(Agent:agent):void =
        # GetParent évite que deux joueurs prennent le même objet.
        if (Joueur := player[Agent], Objet.GetParent[]):
            Objet.RemoveFromParent()
            Jeu.Donner(Joueur, Id, Jeu.QuantiteRamassee(LireSauvegarde(Joueur), Id))
            Jeu.GagnerXp(Joueur, 2)
            if (Lieu >= 0):
                spawn { Jeu.FaireRevenir(Lieu) }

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

# Ce que chaque machine donne à chaque joueur par minute.
machine := struct<computes>:
    Id:string
    Donne:string
    Nombre:int

Machines:[]machine = array:
    machine{Id := "camp_de_bucherons", Donne := "bois", Nombre := 5}
    machine{Id := "carriere_de_pierre", Donne := "pierre", Nombre := 5}
    machine{Id := "collecteur_d_eau", Donne := "eau", Nombre := 2}
    machine{Id := "potager", Donne := "legume", Nombre := 2}
