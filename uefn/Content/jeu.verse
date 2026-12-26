# Le jeu : ramasser le jour, débloquer des technologies, fabriquer, tenir la nuit.
# Un appareil à poser sur la carte (jeu_zombie_device), relié au ciel, aux annonces
# et au générateur de zombies (personnage NPC_Zombie, comportement dans zombie.verse).

using { /Fortnite.com/AI }
using { /Fortnite.com/Characters }
using { /Fortnite.com/Devices }
using { /Fortnite.com/Game }
using { /Fortnite.com/Itemization }
using { /Fortnite.com/Items }
using { /Fortnite.com/Playspaces }
using { /Fortnite.com/UI }
using { /Fortnite.com/Vehicles }
using { /Fortnite.com/Weapons }
using { /UnrealEngine.com/Itemization }
using { /UnrealEngine.com/Temporary/UI }
using { /Verse.org/Assets }
using { /Verse.org/Colors }
using { /Verse.org/Input }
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
    # Un générateur par sorte de zombie, dans l'ordre de la liste Especes (monde.verse).
    @editable
    Generateurs:[]npc_spawner_device = array{}
    @editable
    Survivants:[]character_device = array{}
    # Un générateur par marchand, dans l'ordre de LesMarchands (monde.verse).
    @editable
    Marchands:[]npc_spawner_device = array{}
    # Fait courir plus vite un moment.
    @editable
    Rapide:movement_modulator_device = movement_modulator_device{}
    # Les véhicules, rangés sous la carte jusqu'à ce qu'on les sorte du garage.
    @editable
    VDirtbike:vehicle_spawner_dirtbike_device = vehicle_spawner_dirtbike_device{}
    @editable
    VDirtbike2:vehicle_spawner_dirtbike_device = vehicle_spawner_dirtbike_device{}
    @editable
    VQuad:vehicle_spawner_quadcrasher_device = vehicle_spawner_quadcrasher_device{}
    @editable
    VSedan:vehicle_spawner_sedan_device = vehicle_spawner_sedan_device{}
    @editable
    VBoat:vehicle_spawner_boat_device = vehicle_spawner_boat_device{}
    @editable
    VAtk:vehicle_spawner_atk_device = vehicle_spawner_atk_device{}
    @editable
    VPickup:vehicle_spawner_pickup_truck_device = vehicle_spawner_pickup_truck_device{}
    @editable
    VTransport:vehicle_spawner_armored_transport_device = vehicle_spawner_armored_transport_device{}
    @editable
    VBigRig:vehicle_spawner_big_rig_device = vehicle_spawner_big_rig_device{}
    @editable
    VSuv:vehicle_spawner_valet_suv_device = vehicle_spawner_valet_suv_device{}
    @editable
    VBus:vehicle_spawner_armored_battle_bus_device = vehicle_spawner_armored_battle_bus_device{}
    @editable
    VSportbike:vehicle_spawner_sportbike_device = vehicle_spawner_sportbike_device{}
    @editable
    VHelico:vehicle_spawner_helicopter_device = vehicle_spawner_helicopter_device{}
    @editable
    VTank:vehicle_spawner_tank_device = vehicle_spawner_tank_device{}
    @editable
    VWarBus:vehicle_spawner_war_bus_device = vehicle_spawner_war_bus_device{}
    @editable
    VRocket:vehicle_spawner_rocketracing_device = vehicle_spawner_rocketracing_device{}
    @editable
    VCaddie:vehicle_spawner_shopping_cart_device = vehicle_spawner_shopping_cart_device{}
    @editable
    VSurf:vehicle_spawner_surfboard_device = vehicle_spawner_surfboard_device{}
    @editable
    VDrift:vehicle_spawner_driftboard_device = vehicle_spawner_driftboard_device{}
    @editable
    Ciel:day_sequence_device = day_sequence_device{}
    @editable
    Annonces:hud_message_device = hud_message_device{}
    # Les sons des grands moments. Les cinq premiers ne s'entendent que par le joueur concerné.
    @editable
    SonPieces:audio_player_device = audio_player_device{}
    @editable
    SonObjectif:audio_player_device = audio_player_device{}
    @editable
    SonNiveau:audio_player_device = audio_player_device{}
    @editable
    SonDebloque:audio_player_device = audio_player_device{}
    @editable
    SonRare:audio_player_device = audio_player_device{}
    @editable
    SonNuit:audio_player_device = audio_player_device{}
    @editable
    SonMatin:audio_player_device = audio_player_device{}
    @editable
    SonAlerte:audio_player_device = audio_player_device{}

    # Les gestes d'un zombie qui frappe : un au hasard à chaque coup. Vide : pas de geste.
    @editable
    AnimsCoup:[]animation_sequence = array{}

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
    # Pendant la construction : l'objet suivant et le précédent font défiler la barre (molette, manette).
    @editable
    BoutonSuivant:input_trigger_device = input_trigger_device{}
    @editable
    BoutonPrecedent:input_trigger_device = input_trigger_device{}
    # La touche « construire » de Fortnite ouvre et ferme la barre de construction.
    @editable
    BoutonBatir:input_trigger_device = input_trigger_device{}
    # Tirer avec un repas, un soin ou un appareil en main : on s'en sert.
    @editable
    BoutonUtiliser:input_trigger_device = input_trigger_device{}

    # ----- Les objets Fortnite (voir objets.verse) -----
    # Les modèles d'aperçu : un par sorte d'objet, en matière d'hologramme et sans collision, dans l'ordre de formes.verse.
    @editable
    Apercus:[]creative_prop = array{}
    # Les boutons de Fortnite, invisibles, qui se posent sur les coffres proches : ce sont eux qui font le cercle à remplir.
    @editable
    Fouilles:[]button_device = array{}

    # Les vraies tourelles automatiques de Fortnite, rangées sous la carte : une tourelle posée en prend une.
    @editable
    TourellesVraies:[]automated_turret_device = array{}
    var VraiesPrises:[int]logic = map{}

    PrendreVraie()<transacts><decides>:tuple(int, automated_turret_device) =
        Libres := for (I -> D : TourellesVraies, not VraiesPrises[I]?) do (I, D)
        Libre := Libres[0]
        set VraiesPrises[Libre(0)] = true
        Libre
    # Les fiches des objets créés pendant la partie, dans l'ordre de formes.verse.
    @editable
    Fiches:[]creative_prop_asset = array{}
    # Les murs, sols et escaliers déjà présents sous la carte, dans l'ordre de formes.verse.
    @editable
    Reserve:[]creative_prop = array{}
    # Les coffres et les caisses de la carte, dans l'ordre de CoffresDuMonde (carte.verse).
    @editable
    Contenants:[]creative_prop = array{}
    # Un second appareil qui crée des objets : Fortnite en permet 100 par appareil et 200 en tout.
    @editable
    AideObjets:aide_objets_device = aide_objets_device{}
    # Les explosions et la fumée de Fortnite, qu'on déplace là où il faut. Dans l'ordre : trois explosions moyennes, une
    # grande, une électrique, un nuage de poussière, puis le feu et deux brouillards qui durent.
    @editable
    EffetsVisuels:[]vfx_spawner_device = array{}

    # ----- Réglages -----
    # Durée du jour et de la nuit, en secondes. Courtes pour les tests (14 min et 6 min dans le vrai jeu).
    @editable
    DureeJour:float = 240.0
    @editable
    DureeNuit:float = 90.0
    # Zombies en même temps le jour, puis la première nuit, puis en plus à chaque nuit.
    @editable
    ZombiesJour:int = 9
    @editable
    ZombiesNuit:int = 8
    @editable
    ZombiesEnPlusParNuit:int = 2
    # Au-delà, la carte rame.
    ZombiesMaxi:int = 36
    # Le bouclier revient tout seul après ce temps sans être touché, en secondes.
    @editable
    AttenteBouclier:float = 10.0
    # Pour essayer les armes : chaque joueur qui arrive reçoit un jeu d'armes et leurs munitions. À décocher avant de publier.
    @editable
    ArmesDeTest:logic = false
    # Pour tout essayer : niveau 80, toutes les technologies, et les coffres pleins de tout. À décocher avant de publier.
    @editable
    ToutDebloque:logic = false

    var Nuit:logic = false
    var NumeroJour:int = 1
    var ZombiesVivants:int = 0
    # Les zombies présents, pour les pièges.
    var Horde:[]agent = array{}
    # Dégâts venant de nous, à ne pas compter comme des coups d'arme.
    var MesCoups:[agent]int = map{}
    var HeureTexte:[player]text_block = map{}
    # Le soleil ou la lune, à gauche de l'heure.
    var HeureImage:[player]texture_block = map{}
    var Messages:[player]canvas = map{}
    var SacTexte:[player]text_block = map{}
    var MissionTexte:[player]text_block = map{}
    var MissionBarre:[player]color_block = map{}
    # Les derniers objets ramassés, en cases : le fond, l'image, la quantité, et le nom pour ceux qui n'ont pas d'image.
    var GainsTexte:[player]text_block = map{}
    var XpBarre:[player]color_block = map{}
    var NiveauTexte:[player]text_block = map{}
    var XpTexte:[player]text_block = map{}
    var PointsTexte:[player]text_block = map{}
    var PointsFond:[player]color_block = map{}
    var SpeciauxTexte:[player]text_block = map{}
    # Ce qu'on vient de gagner, affiché quelques secondes à droite de l'écran.
    var Gains:[player][]tuple(string, float) = map{}
    var XpRecent:[player]tuple(int, float) = map{}
    var DernierMenu:[player]float = map{}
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
    # Quelqu'un a dormi : la nuit s'arrête.
    var Dormi:logic = false
    # Créés au démarrage, parce qu'ils ont besoin de l'appareil.
    var LaBase:?base_du_joueur = false
    var LArsenal:?arsenal = false
    Base()<transacts>:base_du_joueur = if (B := LaBase?) then B else base_du_joueur{Jeu := Self}
    Arsenal()<transacts>:arsenal = if (A := LArsenal?) then A else arsenal{Jeu := Self}
    var LeCombat:?combat = false
    var LeMonde:?monde = false
    Combat()<transacts>:combat = if (C := LeCombat?) then C else combat{Jeu := Self}
    var LeCommerce:?commerce = false
    var ResteDuJour:float = 0.0
    Commerce()<transacts>:commerce = if (C := LeCommerce?) then C else commerce{Jeu := Self}
    var LeCarnet:?carnet = false
    Carnet()<transacts>:carnet = if (C := LeCarnet?) then C else carnet{Jeu := Self}
    var LeMagasin:?magasin = false
    Magasin()<transacts>:magasin = if (M := LeMagasin?) then M else magasin{Jeu := Self}
    var LaHorde:?horde_vivante = false
    HordeVivante()<transacts>:horde_vivante = if (H := LaHorde?) then H else horde_vivante{Jeu := Self}
    # Ce qui a blessé chaque zombie en dernier : arme, piege, tourelle, feu, electricite, explosion.
    var Cause:string = "arme"
    var Causes:[agent]string = map{}
    Univers()<transacts>:monde = if (M := LeMonde?) then M else monde{Jeu := Self}

    Joueurs()<transacts>:[]player = GetPlayspace().GetPlayers()

    AjouterAuMonde(Objet:entity):void =
        if (Monde := GetSimulationEntity[]):
            Monde.AddEntities(array{Objet})

    OnBegin<override>()<suspends>:void =
        set LaBase = option{base_du_joueur{Jeu := Self}}
        set LArsenal = option{arsenal{Jeu := Self}}
        set LeCombat = option{combat{Jeu := Self}}
        set LeMonde = option{monde{Jeu := Self}}
        set LeCommerce = option{commerce{Jeu := Self}}
        set LaHorde = option{horde_vivante{Jeu := Self}}
        set LeCarnet = option{carnet{Jeu := Self}}
        set LeMagasin = option{magasin{Jeu := Self}}
        Magasin().Preparer()
        for (I -> G : Generateurs):
            G.EliminatedEvent.Subscribe(zombie_elimine{Jeu := Self, Rang := I}.Quand)
        BoutonMenu.PressedEvent.Subscribe(ToucheInventaire)
        BoutonViser.PressedEvent.Subscribe(ToucheViser)
        BoutonBatir.PressedEvent.Subscribe(ToucheBatir)
        BoutonUtiliser.PressedEvent.Subscribe(ToucheUtiliser)
        GetPlayspace().PlayerAddedEvent().Subscribe(QuandJoueurArrive)
        GetPlayspace().PlayerRemovedEvent().Subscribe(QuandJoueurPart)
        for (Joueur : GetPlayspace().GetPlayers()):
            QuandJoueurArrive(Joueur)
        Univers().Commencer()
        HordeVivante().Commencer()
        spawn { HordeVivante().BoucleMigration() }
        spawn { BoucleRecolte() }
        spawn { BoucleBalles() }
        spawn { Univers().BoucleCoffres() }
        spawn { BoucleZombies() }
        spawn { BoucleProduction() }
        spawn { BoucleBouclier() }
        spawn { BoucleParachute() }
        spawn { BoucleInfection() }
        spawn { BoucleBoussole() }
        spawn { BoucleEquipe() }
        spawn { Base().BouclePieges() }
        spawn { Base().BoucleCloche() }
        spawn { Combat().BoucleTourelles() }
        spawn { Combat().BoucleCourant() }
        spawn { Combat().BoucleCorps() }
        spawn { Univers().BoucleRegions() }
        spawn { Univers().BoucleGardes() }
        spawn { BoucleApercus() }
        BoucleJourNuit()

    # ---------- Annonces ----------

    # Nos annonces sont un texte à nous, en haut de l'écran : l'appareil de messages de Fortnite
    # gardait parfois une phrase une minute entière, au milieu de la vue.
    var AnnonceTexte:[player]text_block = map{}
    var AnnonceDe:[player]int = map{}

    Dire(Texte:message, Duree:float):void =
        for (Joueur : Joueurs()):
            Dire(Joueur, Texte, Duree)

    Dire(Agent:agent, Texte:message, Duree:float):void =
        if (Joueur := player[Agent], Bloc := AnnonceTexte[Joueur]):
            Bloc.SetText(Texte)
            Numero := (if (N := AnnonceDe[Joueur]) then N else 0) + 1
            if (set AnnonceDe[Joueur] = Numero) {}
            spawn { EffacerAnnonce(Joueur, Numero, Duree) }

    EffacerAnnonce(Joueur:player, Numero:int, Duree:float)<suspends>:void =
        Sleep(Duree)
        if (AnnonceDe[Joueur] = Numero, Bloc := AnnonceTexte[Joueur]):
            Bloc.SetText(TexteLibre(""))

    # ---------- Jour et nuit ----------

    BoucleJourNuit()<suspends>:void =
        loop:
            set Nuit = false
            # Au matin, le bilan de la nuit (siège, horde) passe d'abord : le message du jour attend son tour.
            if (NumeroJour = 1):
                Dire(TexteLibre("Jour 1 : le jour, ta base est sûre. Fouille autour et prépare la nuit"), 6.0)
            else:
                Univers().RegarnirLesCoffres()
                spawn { DireLeJour(NumeroJour) }
            set ResteDuJour = DureeJour
            if (NumeroJour >= 2):
                spawn { Commerce().Visite(DureeJour) }
            Compter(DureeJour, 7.0, 19.0, "Jour {NumeroJour}, nuit dans ")

            set Nuit = true
            set Dormi = false
            Dire(TexteLibre("La nuit tombe, ils arrivent"), 5.0)
            SonNuit.Play()
            Univers().DebutDeNuit()
            HordeVivante().DebutDeNuit()
            Compter(DureeNuit, 20.0, 29.0, "Nuit {NumeroJour}, lever du jour dans ")

            # Au matin les survivants marquent une nuit de plus et la horde disparaît.
            for (Joueur : GetPlayspace().GetPlayers(), Perso := Joueur.GetFortCharacter[], Perso.IsActive[]):
                Sac := LireSauvegarde(Joueur)
                if (EcrireSauvegarde[Joueur, AvecNuitDePlus(Sac)]) {}
                GagnerXp(Joueur, 60)
            SonMatin.Play()
            if (Univers().Siege?):
                spawn { HordeVivante().FinDuSiege() }
            Univers().FinDeNuit()
            HordeVivante().FinDeNuit()
            # Un boss réveillé reste là : lui ne craint pas le jour.
            for (I -> G : Generateurs, I < 11 or I > 17):
                G.DespawnAll(false)
            set Horde = for (Z : Horde, Univers().BossAgent? = Z) do Z
            set ZombiesVivants = Horde.Length
            set MesCoups = map{}
            set NumeroJour += 1

    DireLeJour(Jour:int)<suspends>:void =
        Sleep(7.0)
        if (not Nuit?):
            Dire(TexteLibre("Jour {Jour} : {Jour - 1} nuit{if (Jour > 2) then "s" else ""} de tenue{if (Jour > 2) then "s" else ""}\nLes coffres de la carte sont de nouveau pleins"), 7.0)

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
                for (Joueur -> Astre : HeureImage):
                    Astre.SetImage(if (Nuit?) then Icones.T_h_p_lune else Icones.T_h_p_soleil)
                for (Joueur -> Texte : HeureTexte):
                    Texte.SetText(TexteLibre("{Debut}{EnMinutes(Reste)}"))
            set ResteDuJour = Duree - Ecoule
            Sleep(0.5)
            set Ecoule += 0.5

    EnMinutes(Secondes:int):string =
        if (M := Quotient[Secondes, 60], S := Mod[Secondes, 60]):
            if (S < 10) then "{M}:0{S}" else "{M}:{S}"
        else:
            ""

    # ---------- Zombies ----------

    # Les zombies n'existent qu'autour des joueurs : ils apparaissent près de celui qui en a
    # le moins, et disparaissent quand on s'éloigne (OublierLesLoin dans monde.verse).
    # Le total reste sous ZombiesMaxi, quelle que soit la taille de la carte.
    BoucleZombies()<suspends>:void =
        loop:
            var Choisi:?fort_character = false
            var Manque:int = 0
            if (Horde.Length < ZombiesMaxi):
                for (Joueur : Joueurs(), Perso := Joueur.GetFortCharacter[], Perso.IsActive[]):
                    Ici := Perso.GetGlobalViewTransform().Translation
                    Autour := for (Z : Horde, C := Z.GetFortCharacter[], Distance(C.GetGlobalViewTransform().Translation, Ici) < 9000.0) do 1
                    Vide := Univers().Voulus(Ici) - Autour.Length
                    if (Vide > Manque):
                        set Manque = Vide
                        set Choisi = option{Perso}
            if (Perso := Choisi?):
                Vue := Perso.GetGlobalViewTransform()
                Ou := EndroitPourZombie(Vue.Translation, Vue.Rotation.GetForwardAxis())
                Rang := Univers().ChoisirEspece(Ou)
                Venu := Generer(Rang, Ou, Univers().VieDuZombie(Rang, Ou))
                if (Z := Venu?):
                    HordeVivante().PeutEtrePorteur(Z)
            Sleep(if (Nuit? or Manque > 3) then 1.2 else 2.4)

    # Fait apparaître un zombie d'une sorte donnée.
    Generer(Rang:int, Ou:vector3, Vie:float)<suspends>:?agent =
        var G:?npc_spawner_device = false
        if (Voulu := Generateurs[Rang]):
            set G = option{Voulu}
        else if (Simple := Generateurs[0]):
            set G = option{Simple}
        var Rendu:?agent = false
        if (Generateur := G?):
            Apparu := Generateur.SpawnAt(Ou)
            if (Zombie := Apparu?):
                set Rendu = option{Zombie}
                set ZombiesVivants += 1
                set Horde += array{Zombie}
                if (Corps := Zombie.GetFortCharacter[]):
                    Corps.SetMaxHealth(Vie)
                    Corps.SetHealth(Vie)
                    Corps.DamagedEvent().Subscribe(zombie_touche{Jeu := Self, Zombie := Zombie, Corps := Corps}.Quand)
                Univers().ReglerZombie(Zombie, Rang, Ou)
        Rendu

    # Dehors, à 25 ou 60 mètres, plutôt dans le dos, jamais dans la base.
    EndroitPourZombie(Centre:vector3, Regard:vector3)<transacts>:vector3 =
        Coin := Univers().LieuxPresDe(Centre)
        var Choisi:?vector3 = false
        var Cache:logic = false
        for (Essai := 1..40, not Cache?, C := Coin[GetRandomInt(0, Coin.Length - 1)], L := Deplier(C(1)), L.Zone <> "maison"):
            Ici := PositionDe(L)
            Ecart := Distance(vector3{Left := Ici.Left, Up := Centre.Up, Forward := Ici.Forward}, Centre)
            if (Ecart > 2500.0, Ecart < 6200.0, Abs(Ici.Left) > 2700.0 or Abs(Ici.Forward) > 2700.0):
                Devant := ((Ici.Left - Centre.Left) * Regard.Left + (Ici.Forward - Centre.Forward) * Regard.Forward) / Ecart
                if (Devant < 0.5):
                    set Cache = true
                if (Cache? or not Choisi?):
                    set Choisi = option{vector3{Left := Ici.Left, Up := SolUp() + Ici.Up + 100.0, Forward := Ici.Forward}}
        if (C := Choisi?):
            C
        else:
            Hasard := AutourDe(Centre, 3200.0)
            vector3{Left := Hasard.Left, Up := SolConnu(Hasard) + 160.0, Forward := Hasard.Forward}

    # Nos dégâts : pièges, lancers, poison. L'auteur touche l'expérience.
    Blesser(Zombie:agent, Degats:float, Auteur:?player):void =
        if (Corps := Zombie.GetFortCharacter[], Corps.IsActive[]):
            Avant := if (N := MesCoups[Zombie]) then N else 0
            if (set MesCoups[Zombie] = Avant + 1) {}
            if (set Causes[Zombie] = Cause) {}
            Vrais := Degats * HordeVivante().Reste(Cause)
            if (Joueur := Auteur?, Perso := Joueur.GetFortCharacter[]):
                Corps.Damage(damage_args{Instigator := option{Perso}, Source := option{Perso}, Amount := Vrais})
            else:
                Corps.Damage(Vrais)

    Bloquer(Zombie:agent, Secondes:float):void =
        if (Comportement := zombie_comportement[Zombie.GetNPCBehavior[]]):
            Comportement.Bloquer(Secondes)

    ZombieElimine(Rang:int, Resultat:device_ai_interaction_result):void =
        if (Mort := Resultat.Target?):
            set Horde = for (Z : Horde, Z <> Mort) do Z
            if (set MesCoups[Mort] = 0) {}
            HordeVivante().NoterMort(if (C := Causes[Mort]) then C else "arme")
        set ZombiesVivants = Horde.Length
        # Pas de butin quand c'est le lever du jour qui les fait disparaître.
        var Tueur:?player = false
        if (T := Resultat.Source?, J := player[T]):
            set Tueur = option{J}
        if (Zombie := Resultat.Target?, Corps := Zombie.GetFortCharacter[]):
            Ici := Corps.GetGlobalViewTransform().Translation
            if (Joueur := Tueur?):
                GagnerXp(Joueur, 15 + LaRegion(Ici).Danger)
                # En équipe, les alliés à moins de 40 m touchent la moitié de l'expérience.
                for (Allie : Joueurs(), Allie <> Joueur, Lui := Allie.GetFortCharacter[], Lui.IsActive[], Distance(PositionCorps(Lui), Ici) < 4000.0):
                    GagnerXp(Allie, Quotient0(15 + LaRegion(Ici).Danger, 2))
                Donner(Joueur, "piece", GetRandomInt(2, 4) + Quotient0(LaRegion(Ici).Danger, 5))
                Recevoir(Joueur, ButinDeZombie())
                HordeVivante().PorteurTue(Zombie, Joueur)
                Carnet().Compter(Joueur, "tuer")
                if (HordeVivante().Rouge?):
                    Recevoir(Joueur, ButinDeZombie())
                if (Special := Univers().ButinDe(Rang)?):
                    Recevoir(Joueur, Special)
        else if (Joueur := Tueur?):
            GagnerXp(Joueur, 15)
            Donner(Joueur, "piece", 3)
            Donner(Joueur, ButinDeZombie(), 1)

    ButinDeZombie()<transacts>:string =
        # Les zombies de la nuit laissent parfois de l'acide, pour les flèches.
        if (Nuit?, GetRandomInt(1, 100) <= 15):
            return "acide"
        Tirage := GetRandomInt(1, 10)
        if (Tirage <= 4) then "tissu" else if (Tirage <= 7) then "os" else if (Tirage <= 9) then "cuir" else "viande"

    # Rien ne traîne par terre : ce que lâche un zombie va droit dans le sac de celui qui l'a tué.
    Recevoir(Joueur:player, Id:string):void =
        Donner(Joueur, Id, QuantiteRamassee(LireSauvegarde(Joueur), Id))
        if (RareteDe(Id) >= 3):
            SonRare.Play(Joueur)

    # ---------- Ce qu'on trouve dans les caisses ----------

    # Chaque sorte de caisse a ses matériaux, et chaque région les siens en plus.
    ObjetPour(Zone:string, Region:string)<transacts>:string =
        N := NiveauDuGroupe()
        Fer := if (N >= 8) then true else false
        Poudre := if (N >= 17) then true else false
        Courant := if (N >= 23) then true else false
        Liste := case (Zone):
            "foret" => array{"bois", "bois", "bois", "bois", "bois", "fibre", "fibre", "fibre", "fibre", "graine", "os", "viande"}
            "roche" => array{"pierre", "pierre", "pierre", "pierre", "pierre", "charbon"} + (if (Poudre?) then array{"soufre", "ferraille"} else array{}) + (if (Courant?) then array{"cuivre"} else array{})
            "maison" => array{"tissu", "tissu", "tissu", "cuir", "cuir", "legume", "tissu", "bois", "bois", "os"} + (if (Fer?) then array{"verre", "verre", "tuyau", "ressort"} else array{}) + (if (Poudre?) then array{"conserve", "conserve", "plastique", "huile"} else array{}) + (if (Courant?) then array{"cle_usb", "cuivre"} else array{})
            "jardin" => array{"graine", "graine", "legume", "legume", "fibre", "legume", "viande"} + (if (Poudre?) then array{"conserve"} else array{})
            "marais" => array{"bois", "fibre", "vase_noire", "vase_noire", "vase_noire", "os"}
            "glace" => array{"givre_vif", "givre_vif", "pierre", "pierre"}
            "militaire" => array{"alliage_militaire", "alliage_militaire", "alliage_militaire", "ferraille", "conserve", "poudre"}
            "toxique" => array{"cristal_toxique", "cristal_toxique", "cristal_toxique", "soufre", "ferraille", "batterie"}
            _ => array{"ferraille", "ferraille", "ferraille", "ferraille", "cuir", "tissu"} + (if (Fer?) then array{"caoutchouc", "caoutchouc", "ressort", "ferraille"} else array{}) + (if (Poudre?) then array{"huile", "plastique", "essence"} else array{}) + (if (Courant?) then array{"batterie", "cuivre"} else array{})
        Region2 := case (Region):
            "marais" => array{"vase_noire", "vase_noire"}
            "port" => array{"acier_magnetique", "acier_magnetique", "petrole_brut", "petrole_brut"}
            "montagne" => array{"givre_vif"}
            "militaire" => array{"alliage_militaire"}
            "contamine" => array{"cristal_toxique"}
            "centre" => array{"plastique", "verre", "conserve"}
            "campagne" => array{"legume", "graine", "conserve", "huile"}
            _ => array{}
        Tout := if (Zone = "foret") then Liste else Liste + Region2
        if (Objet := Tout[GetRandomInt(0, Tout.Length - 1)]) then Objet else "bois"

    NiveauDuGroupe()<transacts>:int =
        var Mieux:int = 1
        for (Joueur : GetPlayspace().GetPlayers()):
            set Mieux = Max(Mieux, NiveauDe(LireSauvegarde(Joueur).Xp))
        Mieux

    # La pioche de base suit le joueur : plus forte aux niveaux 5, 12 et 40.
    ForcePioche(Sac:sauvegarde_joueur, Forces:[]int)<transacts>:int =
        N := NiveauDe(Sac.Xp)
        if (F := Forces[if (N >= 40) then 3 else if (N >= 12) then 2 else if (N >= 5) then 1 else 0]) then F else 0

    # Combien on en ramasse d'un coup. Les outils doublent leur matériau.
    QuantiteRamassee(Sac:sauvegarde_joueur, Id:string)<transacts>:int =
        Fort := if (Combien(Sac, "extracteur_portatif") > 0) then 100 else if (Combien(Sac, "decoupeuse_a_plasma") > 0) then 70 else if (Combien(Sac, "marteau_piqueur") > 0) then 50 else 0
        case (Id):
            "bois" => if (Fort > 0) then Fort else ForcePioche(Sac, array{5, 10, 20, 35})
            "pierre" => if (Fort > 0) then Fort else ForcePioche(Sac, array{5, 10, 20, 35})
            "ferraille" => if (Fort > 0) then Quotient0(Fort, 3) else ForcePioche(Sac, array{4, 6, 9, 14})
            "fibre" => 5
            "charbon" => 3 + Quotient0(Fort, 8)
            "soufre" => 3 + Quotient0(Fort, 8)
            "cuivre" => 3 + Quotient0(Fort, 8)
            "acier_magnetique" => 4 + Quotient0(Fort, 10)
            "alliage_militaire" => 4 + Quotient0(Fort, 10)
            "cristal_toxique" => 4 + Quotient0(Fort, 10)
            "givre_vif" => 3
            "petrole_brut" => 3
            "vase_noire" => 3
            "nerf_electrique" => 2
            "os_durci" => 2
            "cle_usb" => 2
            "plastique" => 3
            "conserve" => 2
            "huile" => 3
            "caoutchouc" => 3
            "tuyau" => 3
            "ressort" => 2
            "verre" => 2
            "tissu" => 2
            "cuir" => 2
            "legume" => 2
            "graine" => 2
            _ => 1

    Quotient0(A:int, B:int)<transacts>:int = if (Q := Quotient[A, B]) then Q else 0

    Reste0(A:int, B:int)<transacts>:int = if (M := Mod[A, B]) then M else 0

    # ---------- Récolter ----------

    # Les arbres, les rochers, les meubles et les voitures se cassent à la pioche, comme dans Fortnite. Ce qu'ils donnent
    # arrive dans les matériaux de Fortnite : on le verse aussitôt dans notre sac, multiplié par la pioche de récolte.
    BoucleRecolte()<suspends>:void =
        loop:
            Sleep(0.25)
            for (Joueur : Joueurs(), Rangement : Joueur.FindDescendantComponents(fort_inventory_resources_component)):
                for (Item : Rangement.GetItems(), Sorte := MatiereNative[Item]):
                    Nombre := if (Pile := Item.GetComponent[stackable_component]) then Pile.StackSize else 1
                    Rangement.RemoveItem(Item)
                    if (Nombre > 0):
                        Recolter(Joueur, Sorte, Nombre)

    MatiereNative(Item:entity)<transacts><decides>:string =
        if (Wood_BR_PreSeason_Common[Item]):
            "bois"
        else if (Stone_BR_PreSeason_Common[Item]):
            "pierre"
        else:
            Metal_BR_PreSeason_Common[Item]
            "ferraille"

    Recolter(Joueur:player, Id:string, Nombre:int):void =
        Sac := LireSauvegarde(Joueur)
        Fois := QuantiteRamassee(Sac, Id)
        Base0 := if (Id = "ferraille") then 4 else 5
        Gain := Max(1, Quotient0(Nombre * Fois, Base0 * (if (Id = "ferraille") then 2 else 1)))
        Carnet().Ramasse(Joueur, Id, Gain)
        Donner(Joueur, Id, Gain)
        GagnerXp(Joueur, 1)
        # Un coup sur trois donne un petit quelque chose en plus ; à chaque coup avec l'aimant de récolte.
        if (GetRandomInt(1, if (Combien(Sac, "aimant_de_recolte") > 0) then 1 else 3) = 1):
            N := NiveauDe(Sac.Xp)
            Liste := case (Id):
                "bois" => array{"fibre", "fibre", "fibre", "graine", "fibre"}
                "pierre" => array{"charbon", "charbon"} + (if (N >= 17) then array{"soufre", "soufre"} else array{}) + (if (N >= 23) then array{"cuivre", "cuivre"} else array{})
                _ => (if (N >= 8) then array{"caoutchouc", "ressort", "tuyau"} else array{"cuir", "tissu"}) + (if (N >= 17) then array{"huile", "plastique"} else array{})
            if (Plus := Liste[GetRandomInt(0, Liste.Length - 1)]):
                Donner(Joueur, Plus, QuantiteRamassee(Sac, Plus))

    # Les munitions de notre sac passent toutes seules dans les armes de la barre.
    BoucleBalles()<suspends>:void =
        loop:
            Sleep(2.0)
            for (Joueur : Joueurs(), Perso := Joueur.GetFortCharacter[], Perso.IsActive[]):
                for (Id : LireSauvegarde(Joueur).Equipement, A := ArmePorteeDe[Id], A.Munition <> "", A.Types <> "N", Combien(LireSauvegarde(Joueur), A.Munition) > 0):
                    Reste := BallesNatives(Joueur, A.Types)
                    if (Reste < 30):
                        Arsenal().Approvisionner(Joueur, A, 60)

    # Combien de balles Fortnite il reste au joueur pour cette sorte d'arme.
    BallesNatives(Joueur:player, Types:string):int =
        var Total:int = 0
        for (Rangement : Joueur.FindDescendantComponents(fort_inventory_ammo_component), Item : Rangement.GetItems(), Pile := Item.GetComponent[stackable_component]):
            Sorte := if (AmmoLightBullets_BR_PreSeason_Common[Item]) then "L" else if (AmmoMediumBullets_BR_PreSeason_Common[Item]) then "M" else if (AmmoHeavyBullets_BR_PreSeason_Common[Item]) then "H" else if (AmmoShells_BR_PreSeason_Common[Item]) then "C" else if (AmmoRockets_BR_PreSeason_Common[Item]) then "R" else if (AmmoArrows_BR_CH2S6_Common[Item]) then "F" else "?"
            if (Sorte[0] = Types[0]):
                set Total += Pile.StackSize
        Total

    # Ce qu'on peut faire avec une pièce de la base. Vide : rien.
    TexteUtiliser(Id:string):string =
        case (Id):
            "etabli" => "Fabriquer"
            "etabli_renforce" => "Fabriquer"
            "feu_de_camp" => "Cuisiner"
            "forge" => "Forger"
            "table_de_soins" => "Préparer des soins"
            "lit" => "Dormir"
            "coffre_en_bois" => "Ouvrir le coffre"
            "canape" => "S'asseoir un moment"
            "tour_de_guet" => "Monter"
            "broyeur" => "Broyer une arme"
            "coffre_en_metal" => "Ouvrir le coffre"
            _ => if (T := TextesUtiliser[Id]) then T else ""

    # Une machine peut sortir plusieurs matériaux : l'extracteur en donne quatre.
    MachinesDe(Id:string)<transacts>:[]machine =
        for (M : Machines + MachinesNouvelles, M.Id = Id) do M

    MachineDe(Id:string)<transacts><decides>:machine =
        MachinesDe(Id)[0]

    # Une machine, une tourelle, ou ce qui touche au courant : on peut regarder son état.
    AUnEtat(Id:string)<transacts><decides>:void =
        Sortes := (for (T : Tourelles, T.Id = Id) do 1) + (for (M : Machines + MachinesNouvelles, M.Id = Id) do 1) + (for (Cle -> V : CourantDe, Cle = Id) do 1)
        Sortes.Length > 0

    # Ce que la machine a produit va dans le sac de celui qui vient le chercher.
    Recuperer(Joueur:player, P:piece_vivante):void =
        if (P.Stock > 0):
            Sac := LireSauvegarde(Joueur)
            var Pris:int = 0
            for (M : MachinesDe(P.Donnee.Id)):
                N := Max(0, Min(P.Stock * M.Nombre, Capacite(Sac) - Combien(Sac, M.Donne)))
                if (N > 0):
                    Donner(Joueur, M.Donne, N)
                    set Pris += N
            if (Pris > 0):
                set P.Stock = 0
            else:
                Dire(Joueur, TexteLibre("Ton sac est plein"), 2.5)
        Rafraichir(Joueur)

    # Prend dans le coffre d'abord, puis dans le sac. Rend ce qui a été pris.
    Prendre(Joueur:player, Id:string, Voulu:int):int =
        Sac := LireSauvegarde(Joueur)
        DuCoffre := Max(0, Min(DansCoffre(Sac, Id), Voulu))
        DuSac := Max(0, Min(Combien(Sac, Id), Voulu - DuCoffre))
        if (DuCoffre + DuSac > 0, EcrireSauvegarde[Joueur, AvecCoffre(Sac, Ajouter(Sac.Objets, Id, -DuSac), Ajouter(Sac.Coffre, Id, -DuCoffre))]):
            DuCoffre + DuSac
        else:
            0

    # Chaque coffre apporte ses cases : le coffre en bois est petit, le dernier est immense.
    CasesCoffre()<transacts>:int =
        12 * Base().Nombre("coffre_en_bois") + 24 * Base().Nombre("coffre_en_metal") + 40 * Base().Nombre("coffre_en_acier") + 60 * Base().Nombre("coffre_blinde") + 96 * Base().Nombre("coffre_quantique") + 16 * Base().Nombre("armurerie") + 10 * Base().Nombre("refrigerateur") + 10 * Base().Nombre("citerne")

    CasesPrises(Sac:sauvegarde_joueur)<transacts>:int =
        Prises2 := for (Id -> N : Sac.Coffre, N > 0) do 1
        Prises2.Length

    UtiliserPiece(Joueur:player, Piece:piece_vivante):void =
        Simple := TexteUtiliser(Piece.Donnee.Id)
        if (Action := ActionsDe[Piece.Donnee.Id]):
            Agir(Joueur, Piece, Action)
        else if (AUnEtat[Piece.Donnee.Id], Simple = ""):
            if (Menu := Menus[Joueur]):
                set Menu.Machine = option{Piece}
            OuvrirMenu(Joueur, page_menu.Machine)
        else:
          case (Piece.Donnee.Id):
            "lit" => Dormir(Joueur)
            "coffre_en_bois" => OuvrirMenu(Joueur, page_menu.Coffre)
            "broyeur" => OuvrirMenu(Joueur, page_menu.Broyeur)
            "tour_de_guet" =>
                if (Perso := Joueur.GetFortCharacter[], Perso.TeleportTo[Piece.Position + vector3{Left := 0.0, Up := 530.0, Forward := 0.0}, NouvelleRotation(0)]) {}
            "canape" => SeReposer(Joueur)
            "coffre_en_metal" => OuvrirMenu(Joueur, page_menu.Coffre)
            _ => OuvrirMenu(Joueur, page_menu.Fabrication)

    Agir(Joueur:player, Piece:piece_vivante, Action:string):void =
        Maintenant := GetSimulationElapsedTime()
        case (Action):
            "garage" => OuvrirMenu(Joueur, page_menu.Garage)
            "voyage" =>
                if (Combat().Allume?) then OuvrirMenu(Joueur, page_menu.Voyage) else Dire(Joueur, TexteLibre("Le téléporteur a besoin de courant"), 2.5)
            "coffres" => spawn { Univers().Marquer(Piece.Position, 60000.0, 40.0, false, true) }
            "soigner" =>
                if (Perso := Joueur.GetFortCharacter[]):
                    Perso.Heal(50.0)
                if (set Infectes[Joueur] = 0.0) {}
            "dormir" => Dormir(Joueur)
            "reposer" => SeReposer(Joueur)
            "radio" => Dire(Joueur, TexteLibre(Nouvelles()), 6.0)
            "entrainer" => Dire(Joueur, TexteLibre("Les gardes tirent une fois et demie plus fort. Ils sont {Univers().CombienSauves()} rescapés dans la base."), 4.0)
            "etat" => Dire(Joueur, TexteLibre(EtatDeLaBase()), 8.0)
            "manivelle" =>
                set Combat().ManivelleJusqua = Maintenant + 600.0
                Dire(Joueur, TexteLibre("La manivelle tourne pour 10 minutes"), 2.5)
            "envol" =>
                if (Perso := Joueur.GetFortCharacter[], Perso.IsActive[]):
                    Face := NouvelleRotation(Piece.Donnee.Quart).GetLeftAxis()
                    Perso.SetLinearVelocity(vector3{Left := Face.Left * -4200.0, Up := 3400.0, Forward := Face.Forward * -4200.0})
                    spawn { Planer(Perso) }
            "sac" => OuvrirMenu(Joueur, page_menu.Coffre)
            _ => OuvrirMenu(Joueur, page_menu.Fabrication)

    # Après le canon, la chute est freinée jusqu'au sol.
    Planer(Perso:fort_character)<suspends>:void =
        Sleep(1.5)
        loop:
            Sleep(0.1)
            if (not Perso.IsActive[] or not Perso.IsInAir[]) then break
            Elan := Perso.GetLinearVelocity()
            if (Elan.Up < -700.0):
                Perso.SetLinearVelocity(vector3{Left := Elan.Left, Up := -550.0, Forward := Elan.Forward})

    SeReposer(Joueur:player):void =
        if (set Repose[Joueur] = GetSimulationElapsedTime() + 600.0) {}
        AppliquerEquipement(Joueur, false)
        if (Perso := Joueur.GetFortCharacter[]):
            Perso.Heal(20.0)
        Dire(Joueur, TexteLibre("Reposé : 20 points de vie de plus pendant 10 minutes"), 3.0)

    Nouvelles():string =
        Reste := if (NumeroJour < 3) then 3 - NumeroJour else if (M := Mod[NumeroJour - 3, 5]) then (if (M = 0) then 0 else 5 - M) else 0
        Dit := if (Reste = 0) then "Siège cette nuit !" else "Prochain siège dans {Reste} nuit(s)"
        Libres := Rescapes.Length - Univers().CombienSauves()
        "{Dit}\n{Libres} survivant(s) attendent encore quelque part"

    EtatDeLaBase():string =
        Tours := for (P : Base().Pieces, P.Tourelle?) do 1
        Abimees := for (P : Base().Pieces, P.Vie < P.Genre.Vie * 0.5) do 1
        "Courant : {Combat().Produit} produits, {Combat().Demande} demandés\n{Tours.Length} tourelle(s), {Base().Pieces.Length} morceaux dont {Abimees.Length} abîmés\n{Univers().CombienSauves()} rescapé(s) pour {Univers().Places()} place(s)"

    Accelerer(Joueur:player, Fois:float, Secondes:float):void =
        if (V := Rapide.Speed?):
            set V.SpeedMultiplier = Fois
            set V.Duration = Secondes
        Rapide.Activate(Joueur)

    VehiculeDe(Nom:string)<transacts><decides>:vehicle_spawner_device =
        case (Nom):
            "dirtbike" => VDirtbike
            "dirtbike2" => VDirtbike2
            "quadcrasher" => VQuad
            "sedan" => VSedan
            "boat" => VBoat
            "atk" => VAtk
            "pickup_truck" => VPickup
            "armored_transport" => VTransport
            "big_rig" => VBigRig
            "valet_suv" => VSuv
            "armored_battle_bus" => VBus
            "sportbike" => VSportbike
            "helicopter" => VHelico
            "tank" => VTank
            "war_bus" => VWarBus
            "rocketracing" => VRocket
            "shopping_cart" => VCaddie
            "surfboard" => VSurf
            "driftboard" => VDrift
            _ =>
                false?
                VDirtbike

    OuvrirMenu(Joueur:player, Page:page_menu):void =
        if (C := Chantiers[Joueur]):
            C.Fin.Signal()
        if (Menu := Menus[Joueur]):
            Menu.Ouvrir(Page)

    # On ne dort que la nuit, sans zombie autour.
    Dormir(Joueur:player):void =
        Proches := for (Z : Horde, Corps := Z.GetFortCharacter[], Ici := Corps.GetGlobalViewTransform().Translation, Abs(Ici.Left) < 3400.0, Abs(Ici.Forward) < 3400.0) do 1
        if (not Nuit?):
            Dire(Joueur, TexteLibre("On ne dort que la nuit. Tu reviendras ici si tu meurs."), 3.0)
        else if (Proches.Length > 0):
            Dire(Joueur, TexteLibre("Impossible de dormir, {Proches.Length} zombie(s) près de la base"), 3.0)
        else:
            set Dormi = true

    # ---------- Construire ----------

    # La touche « construire » ouvre le menu Construire ; pendant qu'on pose, elle arrête.
    ToucheBatir(Agent:agent):void =
        if (Joueur := player[Agent], Maintenant := GetSimulationElapsedTime(), Maintenant - (DernierMenu[Joueur] or -100.0) > 0.35):
            if (set DernierMenu[Joueur] = Maintenant) {}
            if (EnChantier[Joueur], C := Chantiers[Joueur]):
                C.Fin.Signal()
            else if (Menu := Menus[Joueur], Menu.Affiche?):
                Menu.Fermer()
            else:
                OuvrirConstruction(Joueur)

    OuvrirConstruction(Joueur:player):void =
        if (PiecesConnues(SacAuComplet(Joueur)).Length > 0):
            OuvrirMenu(Joueur, page_menu.Construction)
        else:
            Dire(Joueur, TexteLibre("Débloque d'abord la Construction en bois : elle coûte 1 point, au niveau 1"), 3.5)
            OuvrirMenu(Joueur, page_menu.Technologies)

    # Depuis le menu : une pièce choisie. Un mur, un sol ou un escalier ouvre la barre ; sans identifiant, on démonte.
    Construire(Joueur:player, Id:string):void =
        var Barre:logic = false
        var Rang:int = 0
        var Matiere:int = 0
        if (Id = ""):
            set Barre = true
            set Rang = NomsDeBarre.Length - 1
        for (I -> M : Matieres, K -> P : M.Pieces, P = Id):
            set Barre = true
            set Rang = K
            set Matiere = I
        Commencer(Joueur, Id, Barre, Matiere, ?Rang := Rang)

    Commencer(Joueur:player, Id:string, Barre:logic, Matiere:int, ?Rang:int = 0):void =
        if (C := Chantiers[Joueur]):
            C.Fin.Signal()
        # Deux clics rapides demandaient deux chantiers : le premier restait ouvert pour toujours, son aperçu avec,
        # et le tir restait pris. Seul le dernier demandé démarre.
        Numero := (NumeroChantier[Joueur] or 0) + 1
        if (set NumeroChantier[Joueur] = Numero) {}
        spawn { Chantier(Joueur, Id, Barre, Matiere, Rang, Numero) }

    var NumeroChantier:[player]int = map{}

    Chantier(Joueur:player, Id:string, Barre:logic, Matiere:int, Rang:int, Numero:int)<suspends>:void =
        # Le temps que l'ancien aperçu et le menu se ferment.
        Sleep(0.1)
        if (not NumeroChantier[Joueur] = Numero):
            return
        if (Menu := Menus[Joueur], Menu.Affiche?):
            Menu.Fermer()
        C := constructeur{Jeu := Self, Joueur := Joueur, Genre := (if (G := GenreDe[Id]) then option{G} else false), Barre := Barre, Matiere := Matiere, Rang := Rang}
        if (set Chantiers[Joueur] = C) {}
        C.Lancer()

    # ----- La barre de construction, en bas de l'écran -----

    var Barres:[player]canvas = map{}

    CacherBarre(Joueur:player):void =
        if (Interface := GetPlayerUI[Joueur], Ancienne := Barres[Joueur]):
            Interface.RemoveWidget(Ancienne)

    # Huit cases : les sept morceaux dans la matière choisie, et démonter. La case choisie est plus haute et dorée.
    MontrerBarre(Joueur:player, C:constructeur):void =
        CacherBarre(Joueur)
        if (Interface := GetPlayerUI[Joueur]):
            Sac := SacAuComplet(Joueur)
            Vert := MakeColorFromSRGBValues(110, 220, 120)
            Rouge := MakeColorFromSRGBValues(255, 120, 110)
            Gris := MakeColorFromSRGBValues(150, 158, 170)
            var Cases:[]canvas_slot = array{}
            if (C.Barre?, M := Matieres[C.Matiere]):
                for (I -> Nom : NomsDeBarre):
                    Choisi := if (I = C.Rang) then true else false
                    X := -448.0 + 112.0 * I
                    Y := if (Choisi?) then -262.0 else -250.0
                    set Cases += array:
                        PlacerBas(texture_block{DefaultImage := if (Choisi?) then Icones.T_h_case_choisie else Icones.T_h_case}, X, Y, 106.0, 118.0, 1)
                        PlacerBas(AuCentre(Nom, 15.0, if (Choisi?) then NamedColors.White else Gris), X + 2.0, Y + 74.0, 102.0, 20.0, 4)
                    if (Id := M.Pieces[I], G := GenreDe[Id], not Connait[Sac, G.Techno]):
                        if (T := ImageDe[Id]):
                            set Cases += array{PlacerBas(texture_block{DefaultImage := T, DefaultTint := MakeColorFromSRGBValues(60, 66, 76)}, X + 19.0, Y + 6.0, 68.0, 68.0, 3)}
                        set Cases += array{PlacerBas(AuCentre("à débloquer", 12.0, Gris), X + 2.0, Y + 95.0, 102.0, 18.0, 4)}
                    else if (Id := M.Pieces[I], G := GenreDe[Id]):
                        if (T := ImageDe[Id]):
                            set Cases += array{PlacerBas(texture_block{DefaultImage := T}, X + 19.0, Y + 6.0, 68.0, 68.0, 3)}
                        Cout := CoutDe(G)
                        if (B := Cout[0]):
                            Ai := Combien(Sac, B.Id) + (if (Combien(Sac, Id) > 0) then 999 else 0)
                            if (T := ImageDe[B.Id]):
                                set Cases += array{PlacerBas(texture_block{DefaultImage := T}, X + 26.0, Y + 93.0, 20.0, 20.0, 4)}
                            set Cases += array{PlacerBas(AuCentre("{B.Nombre}", 15.0, if (Ai >= B.Nombre) then Vert else Rouge), X + 44.0, Y + 93.0, 40.0, 20.0, 4)}
                    else:
                        set Cases += array{PlacerBas(AuCentre("X", 46.0, Rouge), X + 3.0, Y + 8.0, 100.0, 60.0, 3)}
                # La matière, et ce qu'on a en stock.
                if (Id := M.Pieces[0], G := GenreDe[Id], B := CoutDe(G)[0]):
                    set Cases += array{PlacerBas(AuCentre("{M.Nom} : tu as {Combien(Sac, B.Id)} {NomObjet(B.Id)}", 19.0, NamedColors.Gold), -300.0, -292.0, 600.0, 26.0, 4)}
            else if (G := C.Genre?):
                # Une machine : sa photo, son nom et ce qu'elle coûte.
                set Cases += array:
                    PlacerBas(texture_block{DefaultImage := Icones.T_h_plaque_carte}, -230.0, -256.0, 460.0, 120.0, 1)
                    PlacerBas(AuCentre(G.Nom, 20.0, NamedColors.White), -108.0, -246.0, 326.0, 28.0, 4)
                if (T := ImageDe[G.Id]):
                    set Cases += array{PlacerBas(texture_block{DefaultImage := T}, -206.0, -244.0, 96.0, 96.0, 3)}
                Reste := Combien(Sac, G.Id)
                if (Reste > 0):
                    set Cases += array{PlacerBas(AuCentre("Tu en as {Reste} dans le sac", 17.0, Vert), -108.0, -202.0, 326.0, 26.0, 4)}
                else:
                    for (I -> B : CoutDe(G), I < 4):
                        Ix := -104.0 + 82.0 * I
                        if (T := ImageDe[B.Id]):
                            set Cases += array{PlacerBas(texture_block{DefaultImage := T}, Ix, -208.0, 34.0, 34.0, 4)}
                        set Cases += array{PlacerBas(AuCentre("{B.Nombre}", 17.0, if (Combien(Sac, B.Id) >= B.Nombre) then Vert else Rouge), Ix + 32.0, -202.0, 44.0, 24.0, 4)}
            Aides := if (C.Barre?) then "Tirer : poser, reste appuyé pour enchaîner     Molette : changer de morceau, puis de matière\nS'accroupir : tourner     B : sortir" else "Tirer : poser     S'accroupir : tourner\nB : sortir     Molette : passer aux murs"
            set Cases += array{PlacerBas(AuCentre(Aides, 15.0, MakeColorFromSRGBValues(214, 220, 228)), -400.0, -126.0, 800.0, 46.0, 4)}
            Ecran := canvas{Slots := Cases}
            if (set Barres[Joueur] = Ecran) {}
            Interface.AddWidget(Ecran)

    # Pourquoi l'aperçu est rouge.
    AiderBatir(Joueur:player, C:constructeur, G:genre_piece, Souci:string):void =
        Aider(Joueur, if (Souci = "") then (if (C.Barre?) then "" else G.Nom) else "{G.Nom} : {Souci}")

    AuCentre(Contenu:string, Taille:float, Couleur:color):text_block =
        text_block{DefaultText := TexteLibre(Contenu), DefaultTextColor := Couleur, DefaultTextSize := Taille, DefaultJustification := text_justification.Center, DefaultShadowOffset := option{(/UnrealEngine.com/Temporary/UI:)vector2{X := 1.5, Y := 1.5}}, DefaultShadowColor := NamedColors.Black, DefaultShadowOpacity := 0.85}

    # Compté depuis le milieu du bas de l'écran.
    PlacerBas(Quoi:widget, X:float, Y:float, Largeur:float, Hauteur:float, Couche:type{_N:int where 0 <= _N, _N <= 100}):canvas_slot =
        Bas := (/UnrealEngine.com/Temporary/UI:)vector2{X := 0.5, Y := 1.0}
        canvas_slot{
            Anchors := anchors{Minimum := Bas, Maximum := Bas},
            Offsets := margin{Left := X, Top := Y, Right := Largeur, Bottom := Hauteur},
            Alignment := (/UnrealEngine.com/Temporary/UI:)vector2{X := 0.0, Y := 0.0},
            SizeToContent := false,
            ZOrder := Couche,
            Widget := Quoi}

    var DerniereAide:[player]string = map{}
    Aider(Joueur:player, Texte:string):void =
        if (Bloc := AideTexte[Joueur], not (DerniereAide[Joueur] or "?") = Texte):
            if (set DerniereAide[Joueur] = Texte) {}
            Bloc.SetText(TexteLibre(Texte))

    ToucheMenu(Agent:agent):void =
        if (Joueur := player[Agent], Maintenant := GetSimulationElapsedTime(), Maintenant - (DernierMenu[Joueur] or -100.0) > 0.6):
            if (set DernierMenu[Joueur] = Maintenant) {}
            OuvrirMenu(Joueur, if (Menu := Menus[Joueur], Menu.Page = page_menu.Technologies or Menu.Page = page_menu.Construction or Menu.Page = page_menu.Carte) then Menu.Page else page_menu.Sac)

    # L'image d'un objet : celle de Fortnite s'il existe dans Fortnite, sinon la nôtre ; pour une arme, à défaut, celle de l'objet Fortnite qui lui est prêté.
    var ImagesFortnite:[string]texture = map{}
    ImageDe(Id:string)<transacts><decides>:texture =
        if (T := ImagesFortnite[Id]) then T else if (ImageFortniteDe[Id], T := ImageFortnite[Id]) then T else if (T := IconeDe[Id]) then T else if (T := ImageFortnite[Id]) then T else if (T := Picto[Id]) then T else IconePiece[Id]

    ImagePour(Joueur:player, Id:string)<transacts><decides>:texture = ImageDe[Id]

    # Ce que la pioche de base ajoute à chaque coup donné à un zombie.
    BonusDePioche(Sac:sauvegarde_joueur)<transacts>:float = 1.0 * ForcePioche(Sac, array{0, 20, 45, 90})

    # Les boucliers et les tenues n'ont pas d'image à eux : le bouclier est la barre bleue de Fortnite, qui se remplit
    # toute seule, et une tenue donne de la vie en plus. Ils montrent le picto du bouclier et celui de la vie.
    Picto(Id:string)<transacts><decides>:texture =
        Nom := NomObjet(Id)
        if (Nom.Slice[0, 8] = "Bouclier") then IconeDe["bouclier"] else if (Nom.Slice[0, 5] = "Tenue") then IconeDe["vie"] else IconeDe["aucun"]

    # Ce qui existe déjà dans Fortnite garde l'image de Fortnite : les armes portées (ItemDe), et ce que liste
    # tools/noms_fortnite.py (ImageFortniteDe, généré) : armes à lancer, repas, soins, munitions.
    ObjetFortnite(Id:string)<transacts><decides>:entity =
        if (E := ImageFortniteDe[Id]) then E else ItemDe[Id]

    # Une munition à nous montre la balle Fortnite de l'arme qui s'en sert.
    BalleFortnite(Id:string)<transacts><decides>:entity =
        Sortes := for (A : ArmesNouvelles, A.Munition = Id, Lettre := A.Types[0]) do Lettre
        Sorte := Sortes[0]
        case (Sorte):
            'L' => AmmoLightBullets_BR_PreSeason_Common{}
            'M' => AmmoMediumBullets_BR_PreSeason_Common{}
            'H' => AmmoHeavyBullets_BR_PreSeason_Common{}
            'C' => AmmoShells_BR_PreSeason_Common{}
            'R' => AmmoRockets_BR_PreSeason_Common{}
            'F' => AmmoArrows_BR_CH2S6_Common{}
            _ => AmmoLightBullets_BR_PreSeason_Common{}

    ImageFortnite(Id:string)<transacts><decides>:texture =
        Item := if (O := ObjetFortnite[Id]) then O else BalleFortnite[Id]
        Image := Item.GetComponent[icon_component]
        T := Image.Icon
        set ImagesFortnite[Id] = T
        T

    # La touche d'inventaire de Fortnite ouvre le sac, et le referme.
    ToucheInventaire(Agent:agent):void =
        if (Joueur := player[Agent], Maintenant := GetSimulationElapsedTime(), Maintenant - (DernierMenu[Joueur] or -100.0) > 0.4):
            if (set DernierMenu[Joueur] = Maintenant) {}
            if (Menu := Menus[Joueur], Menu.Affiche?, Menu.Page = page_menu.Sac):
                Menu.Fermer()
            else:
                OuvrirMenu(Joueur, page_menu.Sac)

    # Deux appuis rapides sur « s'accroupir » ouvrent le menu : on s'accroupit et on se relève aussitôt.
    # Marche au clavier, à la manette et sur mobile, sans touche à régler.
    QuandAccroupi(Resultat:tuple(fort_character, logic)):void =
        if (Agent := Resultat(0).GetAgent[], Joueur := player[Agent], not EnChantier[Joueur]):
            Maintenant := GetSimulationElapsedTime()
            Avant := if (D := DernierAccroupi[Joueur]) then D else -100.0
            if (Maintenant - Avant < 0.45):
                if (set DernierAccroupi[Joueur] = -100.0) {}
                ToucheMenu(Agent)
            else:
                if (set DernierAccroupi[Joueur] = Maintenant) {}

    # Toutes les secondes : un aperçu que personne ne tient retourne sous la base, quoi qu'il se soit passé.
    BoucleApercus()<suspends>:void =
        loop:
            Sleep(1.0)
            Tenus := for (Joueur : Joueurs(), EnChantier[Joueur], C := Chantiers[Joueur], C.Tenu >= 0) do C.Tenu
            Magasin().Menage(Tenus)

    EnChantier(Joueur:player)<transacts><decides>:void =
        C := Chantiers[Joueur]
        C.EnCours?

    ToucheViser(Agent:agent):void =
        if (Joueur := player[Agent]):
            if (EnChantier[Joueur], C := Chantiers[Joueur]):
                C.Fin.Signal()
            else:
                Arsenal().Viser(Joueur)

    # Avec un repas, un soin ou un appareil en main, tirer sert à le prendre.
    ToucheUtiliser(Agent:agent):void =
        if (Joueur := player[Agent], not EnChantier[Joueur]):
            Tenu := Arsenal().EnMain(Joueur)
            if (Tenu <> "", not SePorte[Tenu]):
                Utiliser(Joueur, Tenu)

    # Ce que fait un objet quand on s'en sert, depuis le sac ou en main.
    Utiliser(Joueur:player, Id:string):void =
        Sac := LireSauvegarde(Joueur)
        if (Combien(Sac, Id) > 0):
            Repas := for (P : Prises, P.Id = Id) do 1
            if (Repas.Length > 0):
                Combat().Prendre(Joueur, Id)
            else if (Id = "antidote"):
                PrendreAntidote(Joueur)
            else if (Id = "gourde"):
                Boire(Joueur)
            else if (EstUnGadget[Id]):
                UtiliserGadget(Joueur, Id)
            else if (EstUnEffet[Id]):
                ChoisirEffet(Joueur, Id)
            else if (Dans[Fleches4, Id]):
                ChoisirFleche(Joueur, Id)
            else if (ArmeDeJetDe[Id]):
                if (Sac.ArmeDeJet <> Id):
                    ChoisirJet(Joueur, Id)
                Arsenal().Lancer(Joueur)
        # Le dernier est parti : sa place dans la barre se libère.
        if (Combien(LireSauvegarde(Joueur), Id) <= 0, Dans[LireSauvegarde(Joueur).Equipement, Id]):
            Arsenal().Basculer(Joueur, Id)

    EstUnGadget(Id:string)<transacts><decides>:void =
        Id = "jumelles" or Id = "drone_eclaireur" or Id = "detecteur_de_metaux" or Id = "scanner" or Id = "cape_optique"

    # Les machines travaillent toutes seules, une fois par minute.
    BoucleProduction()<suspends>:void =
        loop:
            Sleep(60.0)
            Base().Reparer(0.1)
            # Chaque machine remplit son propre stock : on vient le chercher, ou un tapis roulant l'envoie au coffre.
            # Le stock compte les minutes de production gardées : 30 au plus.
            for (P : Base().Pieces, P.Debout?, M := MachineDe[P.Donnee.Id]):
                if (not M.Courant? or Combat().Allume?):
                    set P.Stock = Min(30, P.Stock + 1)
            if (Base().Nombre("tapis_roulant") > 0, CapaciteCoffre() > 0, Hote := Base().Hote?):
                for (P : Base().Pieces, P.Stock > 0, Sortes := MachinesDe(P.Donnee.Id), Sortes.Length > 0):
                    Sac := LireSauvegarde(Hote)
                    var Range:[string]int = Sac.Coffre
                    for (M : Sortes):
                        set Range = Ajouter(Range, M.Donne, Max(0, Min(P.Stock * M.Nombre, CapaciteCoffre() - DansCoffre(Sac, M.Donne))))
                    if (EcrireSauvegarde[Hote, AvecCoffre(Sac, Sac.Objets, Range)]):
                        set P.Stock = 0
            for (Joueur : GetPlayspace().GetPlayers()):
                Sac := LireSauvegarde(Joueur)
                Ensemble := SacEtCoffre(Sac)
                var Objets:[string]int = Ensemble.Objets
                for (D : DonsDesRescapes, Univers().AMetier[D.Id]):
                    set Objets = Ajouter(Objets, D.Donne, D.Nombre)
                # La raffinerie sépare le pétrole : essence, plastique et huile.
                Raffineries := Base().Nombre("raffinerie") * 3 + Base().Nombre("raffinerie_avancee") * 6
                if (Raffineries > 0, Combat().Allume?, Brut := Objets["petrole_brut"], Fois := Quotient[Brut, 2]):
                    F := Min(Fois, Raffineries)
                    set Objets = Ajouter(Ajouter(Ajouter(Ajouter(Objets, "petrole_brut", -2 * F), "essence", F), "plastique", F), "huile", F)
                # Ce que les chaînes refabriquent toutes seules.
                for (Id : Sac.EnBoucle, T := RecetteDe[Id], Rythme := Boucles[T.Station], N := Base().Nombre(T.Station), N > 0, not Combat().DemandeDuCourant[T.Station] or Combat().Allume?):
                    var Fait:int = 0
                    loop:
                        if (Fait >= Rythme * N) then break
                        if (Reste := Payer[Objets, T.Cout]):
                            set Objets = Ajouter(Reste, Id, T.Quantite)
                            set Fait += 1
                        else:
                            break
                if (EcrireSauvegarde[Joueur, Partager(Sac, Objets, if (CapaciteCoffre() > 0) then true else false)]) {}
                # On dit ce que la base vient de rapporter : sinon on ne voit pas qu'elle travaille.
                var Produit:string = ""
                var Sortes:int = 0
                for (Id : Bruts + Composants, Sortes < 4, Apres := Objets[Id], Plus := Apres - Combien(Ensemble, Id), Plus > 0):
                    set Produit += "{if (Sortes > 0) then ", " else ""}+{Plus} {NomObjet(Id)}"
                    set Sortes += 1
                if (Sortes > 0):
                    Toast(Joueur, "Ta base : {Produit}")
                Rafraichir(Joueur)
            if (Univers().AMetier["macon"]):
                Base().Reparer(0.15)
            if (Base().Nombre("robot_de_reparation") > 0, Combat().Allume?):
                Base().Reparer(0.4)

    # ---------- Technologies et fabrication ----------

    Debloquer(Joueur:player, Id:string):void =
        Sac := LireSauvegarde(Joueur)
        for (T : ToutesTechnos, T.Id = Id, T.Niveau > 0, T.Pret?, not Connait[Sac, Id], T.Niveau <= NiveauDe(Sac.Xp), T.Points <= (if (T.Special?) then SpeciauxRestants(Sac) else PointsRestants(Sac))):
            if (EcrireSauvegarde[Joueur, AvecTechno(Sac, Id)]):
                Dire(Joueur, TexteLibre("Débloqué : {T.Nom}"), 2.0)
                SonDebloque.Play(Joueur)
        Rafraichir(Joueur)

    # Ce qui se fabrique dans le menu : le reste se pose dans la base. Et les flèches avec l'arc.
    RecettesConnues(Sac:sauvegarde_joueur)<transacts>:[]techno =
        Connues := for (Id -> Oui : Sac.Technos, T := TechnoDe[Id], T.Pret?, not GenreDe[Id], not EstDesMurs[Id]) do T
        Balles := for (M : Munitions, UneConnue[Sac, M.Armes]) do M.Recette
        Connues + (if (Connait[Sac, "arc"]) then array{Fleches} else array{}) + Balles

    UneConnue(Sac:sauvegarde_joueur, Armes:[]string)<transacts><decides>:void =
        Trouvees := for (A : Armes, Connait[Sac, A]) do 1
        Trouvees.Length > 0

    EstDesMurs(Id:string)<transacts><decides>:void =
        Id = "construction_en_bois" or Id = "construction_en_pierre" or Id = "construction_en_metal" or Id = "construction_en_acier" or Id = "construction_en_blinde" or Id = "pots_de_peinture"

    # La recette d'un objet, munitions comprises.
    RecetteDe(Id:string)<transacts><decides>:techno =
        if (T := TechnoDe[Id]):
            T
        else:
            Balles := for (M : Munitions, M.Recette.Id = Id) do M.Recette
            Balles[0]

    Fleches:techno = techno{Niveau := 3, Points := 1, Id := "fleche", Nom := "Flèches", Station := "etabli", Quantite := 10, Pret := true, Cout := array{ingredient{Id := "bois", Nombre := 2}, ingredient{Id := "pierre", Nombre := 2}}}

    PiecesConnues(Sac:sauvegarde_joueur)<transacts>:[]genre_piece =
        for (G : ToutesPieces + PiecesNouvelles, Connait[Sac, G.Techno]) do G

    # Ce qu'on refait autant qu'on veut. Le reste ne se fabrique qu'une fois.
    SeRefait:[]string = array{"corde", "bandage", "legumes_grilles", "viande_grillee", "soupe", "fleche", "fleche_enflammee", "fleche_acide", "lingot_de_fer", "clou", "planche", "roue", "engrenage", "ciment", "antidote", "petite_potion_de_bouclier"}
    # Parmi eux, ce qui reste dans notre sac au lieu d'aller dans l'inventaire Fortnite.
    SeGarde:[]string = array{"corde", "fleche_enflammee", "fleche_acide", "lingot_de_fer", "clou", "planche", "roue", "engrenage", "ciment", "antidote"}

    Dans(Liste:[]string, Id:string)<transacts><decides>:void =
        Trouves := for (X : Liste, X = Id) do 1
        Trouves.Length > 0

    UnSeul(Id:string)<transacts><decides>:void =
        not Dans[SeRefait, Id]
        not Dans[Refaits, Id]
        not Dans[Fleches4, Id]
        not EstMunition[Id]

    EstMunition(Id:string)<transacts><decides>:void =
        Trouvees := for (M : Munitions, M.Recette.Id = Id) do 1
        Trouvees.Length > 0

    Fabriquer(Joueur:player, Id:string, Fois:int):void =
        # Près de sa base, les matériaux des coffres comptent aussi.
        Vrai := LireSauvegarde(Joueur)
        Sac := SacAuComplet(Joueur)
        for (T : RecettesConnues(Sac), T.Id = Id, T.Station = "" or Base().StationPrete[Joueur, T.Station], not (UnSeul[Id], Combien(Sac, Id) > 0)):
            var Objets:[string]int = Sac.Objets
            var Fait:int = 0
            loop:
                if (Fait >= (if (UnSeul[Id]) then 1 else Fois)) then break
                if (Reste := Payer[Objets, T.Cout]):
                    set Objets = Reste
                    set Fait += 1
                else:
                    break
            if (Fait > 0):
                # L'armurier rescapé fait moitié plus de munitions.
                Bonus := if (EstMunition[Id], Univers().AMetier["armurier"]) then Quotient0(T.Quantite * Fait, 2) else 0
                Nombre := T.Quantite * Fait + Bonus
                Garde := if (Dans[SeGarde, Id] or Dans[Refaits, Id] or Dans[Fleches4, Id] or EstMunition[Id] or UnSeul[Id]) then Ajouter(Objets, Id, Nombre) else Objets
                var Ecrit:logic = false
                if (EcrireSauvegarde[Joueur, Partager(Vrai, Garde, false)]):
                    set Ecrit = true
                if (Ecrit?):
                    # Une arme qui a servi de matériau (l'arbalète, pour l'arbalète électrique) quitte la barre.
                    for (C : T.Cout, SePorte[C.Id], Combien(LireSauvegarde(Joueur), C.Id) <= 0, Dans[LireSauvegarde(Joueur).Equipement, C.Id]):
                        Arsenal().Basculer(Joueur, C.Id)
                    for (N := 1..Fait):
                        DonnerObjetFortnite(Joueur, Id)
                    # Une nouvelle arme va directement en main s'il reste de la place.
                    if (SePorte[Id], UnSeul[Id]):
                        Arsenal().Basculer(Joueur, Id)
                    if (ArmeDeJetDe[Id]):
                        ChoisirJet(Joueur, Id)
                    if (Dans[Fleches4, Id]):
                        ChoisirFleche(Joueur, Id)
                    if (EstMunition[Id]):
                        Charger(Joueur, Id)
                    if (EstUnEffet[Id]):
                        ChoisirEffet(Joueur, Id)
                    AppliquerEquipement(Joueur, true)
                    Dire(Joueur, TexteLibre("Fabriqué : {T.Nom}{if (Nombre > 1) then " x{Nombre}" else ""}"), 2.0)
                    GagnerXp(Joueur, if (UnSeul[Id]) then 15 + T.Niveau else Min(60, 4 * Fait))
                    # Une arme sort parfois meilleure que prévu.
                    if (SePorte[Id] or ArmeDeJetDe[Id]):
                        Forger(Joueur, Id, T.Nom)
        Rafraichir(Joueur)

    # ---------- Forge : qualité et améliorations ----------

    # La qualité tirée au sort : 0 normale, 1 rare, 2 épique, 3 légendaire. Un meilleur atelier donne plus de chances.
    TirerQualite()<transacts>:int =
        Tirage := GetRandomInt(1, 100)
        Chances := if (Base().Nombre("atelier_d_armes") > 0) then array{4, 16, 46} else if (Base().Nombre("etabli_renforce") > 0) then array{2, 10, 35} else array{1, 5, 23}
        if (L := Chances[0], Tirage <= L) then 3 else if (E := Chances[1], Tirage <= E) then 2 else if (R := Chances[2], Tirage <= R) then 1 else 0

    # Garde la meilleure qualité obtenue pour cette arme, et le dit.
    Forger(Joueur:player, Id:string, Nom:string):void =
        Sac := LireSauvegarde(Joueur)
        Tiree := TirerQualite()
        if (Tiree > QualiteDe(Sac, Id)):
            var Qualites:[string]int = Sac.Qualites
            if (set Qualites[Id] = Tiree) {}
            if (EcrireSauvegarde[Joueur, AvecForge(Sac, Sac.Objets, Sac.Ameliorations, Qualites)]) {}
            AnnoncerQualite(Joueur, Nom, Tiree)

    AnnoncerQualite(Joueur:player, Nom:string, Qualite:int):void =
        if (Mot := NomsDeQualite[Qualite], Bonus := BonusDeQualite[Qualite], Pour := Round[Bonus * 100.0]):
            Toast(Joueur, "{Nom} : qualité {Mot}, +{Pour} % de dégâts")
            if (Qualite >= 2):
                SonRare.Play(Joueur)

    # Ce que coûte le passage au rang donné : une part de la recette de l'arme, et des pièces.
    CoutAmelioration(Id:string, Rang:int)<transacts>:[]ingredient =
        Niveau := if (T := RecetteDe[Id]) then T.Niveau else 1
        Composition := if (T := RecetteDe[Id]) then (for (C : T.Cout, not SePorte[C.Id], not ArmeDeJetDe[C.Id], C.Id <> "piece") do ingredient{Id := C.Id, Nombre := Max(1, Quotient0(C.Nombre * Rang + 1, 2))}) else array{}
        Composition + array{ingredient{Id := "piece", Nombre := 10 * Rang + Quotient0(Niveau * Rang, 2)}}

    # Le prochain pas : +1 jusqu'à +5, puis on reforge pour tenter une meilleure qualité.
    CoutForge(Sac:sauvegarde_joueur, Id:string)<transacts>:[]ingredient =
        CoutAmelioration(Id, if (RangForge(Sac, Id) >= 5) then 3 else RangForge(Sac, Id) + 1)

    Ameliorer(Joueur:player, Id:string):void =
        Sac := LireSauvegarde(Joueur)
        Rang := RangForge(Sac, Id)
        Nom := NomObjet(Id)
        if (not Base().StationPrete[Joueur, "etabli"]):
            Dire(Joueur, TexteLibre("Pour améliorer une arme, il faut être dans ta base avec un établi"), 3.0)
        else if (Combien(Sac, Id) > 0):
            Cout := CoutForge(Sac, Id)
            if (Reste := Payer[Sac.Objets, Cout]):
                var Rangs:[string]int = Sac.Ameliorations
                if (Rang < 5):
                    if (set Rangs[Id] = Rang + 1) {}
                # Chaque passage à la forge est aussi une chance d'améliorer la qualité.
                Avant := QualiteDe(Sac, Id)
                Tiree := TirerQualite()
                var Qualites:[string]int = Sac.Qualites
                if (Tiree > Avant):
                    if (set Qualites[Id] = Tiree) {}
                var Ecrit:logic = false
                if (EcrireSauvegarde[Joueur, AvecForge(Sac, Reste, Rangs, Qualites)]):
                    set Ecrit = true
                if (Ecrit?):
                    if (Rang < 5):
                        Toast(Joueur, "{Nom} +{Rang + 1} : +{10 * (Rang + 1)} % de dégâts")
                        SonDebloque.Play(Joueur)
                    else if (Tiree <= Avant):
                        Toast(Joueur, "{Nom} reforgée : la qualité ne change pas")
                    if (Tiree > Avant):
                        AnnoncerQualite(Joueur, Nom, Tiree)
                    GagnerXp(Joueur, 10 + 5 * Rang)
            else:
                Dire(Joueur, TexteLibre("Il manque : {TexteAvoir(Sac, Cout)}"), 3.0)
        Rafraichir(Joueur)

    EstUnEffet(Id:string)<transacts><decides>:void =
        Id = "effet_feu" or Id = "effet_electricite" or Id = "effet_acide" or Id = "effet_froid"

    ChoisirEffet(Joueur:player, Id:string):void =
        if (EcrireSauvegarde[Joueur, AvecEffet(LireSauvegarde(Joueur), Id)]) {}
        Rafraichir(Joueur)

    # Met les munitions dans les armes portées qui les utilisent.
    Charger(Joueur:player, Munition:string):void =
        for (Id : LireSauvegarde(Joueur).Equipement, A := ArmePorteeDe[Id], A.Munition = Munition):
            Arsenal().Approvisionner(Joueur, A, 60)

    # Demander à une chaîne de refabriquer un objet toute seule, ou l'arrêter. Quatre à la fois.
    MettreEnBoucle(Joueur:player, Id:string):void =
        Sac := LireSauvegarde(Joueur)
        Liste := if (Dans[Sac.EnBoucle, Id]) then (for (X : Sac.EnBoucle, X <> Id) do X) else if (Sac.EnBoucle.Length < 4) then Sac.EnBoucle + array{Id} else Sac.EnBoucle
        if (EcrireSauvegarde[Joueur, AvecBoucle(Sac, Liste)]) {}

    # Jumelles, scanner et compagnie.
    UtiliserGadget(Joueur:player, Id:string):void =
        if (Perso := Joueur.GetFortCharacter[], Perso.IsActive[]):
            Ici := Perso.GetGlobalViewTransform().Translation
            case (Id):
                "jumelles" => spawn { Univers().Marquer(Ici, 9000.0, 12.0, true, false) }
                "drone_eclaireur" => spawn { Univers().Marquer(Ici, 20000.0, 25.0, true, true) }
                "detecteur_de_metaux" => spawn { Univers().Marquer(Ici, 16000.0, 30.0, false, true) }
                "scanner" => spawn { Univers().Marquer(Ici, 16000.0, 40.0, true, true) }
                "cape_optique" => spawn { Invisible(Perso) }
                _ => {}

    Invisible(Perso:fort_character)<suspends>:void =
        for (Z : Horde, C := zombie_comportement[Z.GetNPCBehavior[]]):
            set C.AveugleJusqua = GetSimulationElapsedTime() + 8.0
        Perso.Hide()
        Sleep(8.0)
        Perso.Show()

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
                Dire(Joueur, TexteLibre("Infecté ! Prends un antidote, ou tiens 90 secondes."), 4.0)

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
        # Les bottes de ruée lancent en avant quand on saute en courant.
        if (Agent := Perso.GetAgent[], Joueur := player[Agent], Combien(LireSauvegarde(Joueur), "bottes_de_ruee") > 0):
            Elan := Perso.GetLinearVelocity()
            Pas := Sqrt(Elan.Left * Elan.Left + Elan.Forward * Elan.Forward)
            if (Pas > 300.0):
                Perso.SetLinearVelocity(vector3{Left := Elan.Left / Pas * 2000.0, Up := Max(Elan.Up, 700.0), Forward := Elan.Forward / Pas * 2000.0})

    # Une gorgée de gourde rend un peu de vie, toutes les 30 secondes.
    Boire(Joueur:player):void =
        Maintenant := GetSimulationElapsedTime()
        Avant := if (D := DerniereGorgee[Joueur]) then D else -100.0
        if (Maintenant - Avant > 30.0, Perso := Joueur.GetFortCharacter[], Perso.IsActive[]):
            if (set DerniereGorgee[Joueur] = Maintenant) {}
            Perso.Heal(25.0)
        else:
            Dire(Joueur, TexteLibre("La gourde se remplit : encore quelques secondes"), 2.0)

    GagnerXp(Joueur:player, Gain:int):void =
        Sac := LireSauvegarde(Joueur)
        Avant := NiveauDe(Sac.Xp)
        Apres := NiveauDe(Sac.Xp + Gain)
        # Séparé du test suivant : un test raté dans le même if annulerait l'écriture.
        if (EcrireSauvegarde[Joueur, AvecXp(Sac, Gain)]) {}
        if (Gain > 0):
            Maintenant := GetSimulationElapsedTime()
            Cumul := if (X := XpRecent[Joueur], X(1) > Maintenant) then X(0) + Gain else Gain
            if (set XpRecent[Joueur] = (Cumul, Maintenant + 3.0)) {}
            DessinerGains(Joueur)
            spawn { EffacerGains(Joueur) }
        if (Apres > Avant):
            Points := PointsGagnes(Apres) - PointsGagnes(Avant)
            Neuves := for (T : ToutesTechnos, T.Niveau > Avant, T.Niveau <= Apres) do 1
            Age := if (A := Ages[Apres]) then "\n{A} : une nouvelle époque commence" else ""
            Dire(Joueur, TexteLibre("NIVEAU {Apres} !{Age}\n+{Points} points de technologie, {Neuves.Length} nouveautés à débloquer\nVie et bouclier rechargés"), 6.0)
            SonNiveau.Play(Joueur)
            for (Palier : array{5, 12, 40}, Avant < Palier, Apres >= Palier):
                Toast(Joueur, "Ta pioche ramasse plus et frappe plus fort")
            # Le menu cache les annonces : on le redit à droite, là où rien ne le couvre.
            Toast(Joueur, "NIVEAU {Apres} ! +{Points} points de technologie")
            # Monter de niveau remet d'aplomb : ça récompense, et ça sauve parfois la mise.
            if (Perso := Joueur.GetFortCharacter[], Perso.IsActive[]):
                Perso.SetHealth(Perso.GetMaxHealth())
                Perso.SetShield(Perso.GetMaxShield())
        Rafraichir(Joueur)

    # ---------- Ce qu'on vient de gagner ----------

    Toast(Joueur:player, Ligne:string):void =
        Maintenant := GetSimulationElapsedTime()
        Avant := for (G : (Gains[Joueur] or array{}), G(1) > Maintenant) do G
        Suite := Avant + array{(Ligne, Maintenant + 3.0)}
        Coupee := if (Suite.Length > 5, Fin := Suite.Slice[Suite.Length - 5]) then Fin else Suite
        if (set Gains[Joueur] = Coupee) {}
        DessinerGains(Joueur)
        spawn { EffacerGains(Joueur) }

    EffacerGains(Joueur:player)<suspends>:void =
        Sleep(3.1)
        DessinerGains(Joueur)

    DessinerGains(Joueur:player):void =
        if (Texte := GainsTexte[Joueur]):
            Maintenant := GetSimulationElapsedTime()
            var Ligne:string = if (X := XpRecent[Joueur], X(1) > Maintenant) then "+{X(0)} XP" else ""
            for (G : (Gains[Joueur] or array{}), G(1) > Maintenant):
                set Ligne += "{if (Ligne = "") then "" else "\n"}{G(0)}"
            Texte.SetText(TexteLibre(Ligne))

    # Les objets ramassés : leur image et leur nombre, en colonne à droite. Le même objet s'additionne.
    var Ramasses:[player][]tuple(string, int, float) = map{}
    var RamassesEcran:[player]canvas = map{}

    Ramasser(Joueur:player, Id:string, Nombre:int):void =
        if (ImagePour[Joueur, Id]):
            Maintenant := GetSimulationElapsedTime()
            Avant := for (R : (Ramasses[Joueur] or array{}), R(2) > Maintenant) do R
            var Deja:int = 0
            for (R : Avant, R(0) = Id):
                set Deja = R(1)
            Suite := (if (Deja > 0) then (for (R : Avant) do (if (R(0) = Id) then (Id, Deja + Nombre, Maintenant + 3.0) else R)) else Avant + array{(Id, Nombre, Maintenant + 3.0)})
            Coupee := if (Suite.Length > 6, Fin := Suite.Slice[Suite.Length - 6]) then Fin else Suite
            if (set Ramasses[Joueur] = Coupee) {}
            DessinerRamasses(Joueur)
            spawn { EffacerRamasses(Joueur) }
        else:
            Toast(Joueur, "+{Nombre} {NomObjet(Id)}")

    EffacerRamasses(Joueur:player)<suspends>:void =
        Sleep(3.1)
        DessinerRamasses(Joueur)

    DessinerRamasses(Joueur:player):void =
        if (Interface := GetPlayerUI[Joueur]):
            Ancien := RamassesEcran[Joueur] or canvas{Slots := array{}}
            Maintenant := GetSimulationElapsedTime()
            var Cases:[]canvas_slot = array{}
            var Rang:int = 0
            for (R : (Ramasses[Joueur] or array{}), R(2) > Maintenant, T := ImagePour[Joueur, R(0)]):
                Y := 60.0 * Rang
                set Rang += 1
                set Cases += array:
                    PlacerDroite(texture_block{DefaultImage := Icones.T_h_cadre_heure}, -156.0, Y, 132.0, 56.0, 1)
                    PlacerDroite(texture_block{DefaultImage := T}, -150.0, Y + 4.0, 48.0, 48.0, 2)
                    PlacerDroite(AuCentre("+{R(1)}", 24.0, NamedColors.White), -100.0, Y + 11.0, 72.0, 34.0, 3)
            Nouveau := canvas{Slots := Cases}
            if (set RamassesEcran[Joueur] = Nouveau) {}
            Interface.AddWidget(Nouveau)
            Interface.RemoveWidget(Ancien)

    # Compté depuis le bord droit de l'écran, sous la minicarte.
    PlacerDroite(Quoi:widget, X:float, Y:float, Largeur:float, Hauteur:float, Couche:type{_N:int where 0 <= _N, _N <= 100}):canvas_slot =
        Bord := (/UnrealEngine.com/Temporary/UI:)vector2{X := 1.0, Y := 0.38}
        canvas_slot{
            Anchors := anchors{Minimum := Bord, Maximum := Bord},
            Offsets := margin{Left := X, Top := Y, Right := Largeur, Bottom := Hauteur},
            Alignment := (/UnrealEngine.com/Temporary/UI:)vector2{X := 0.0, Y := 0.0},
            SizeToContent := false,
            ZOrder := Couche,
            Widget := Quoi}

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
        var Mieux:float = if (Combien(Sac, "bouclier_de_fer") > 0) then 50.0 else if (Combien(Sac, "bouclier_de_cuir") > 0) then 25.0 else 0.0
        for (Id -> Points : BoucliersNouveaux, Combien(Sac, Id) > 0):
            set Mieux = Max(Mieux, Points)
        Mieux

    # Un moment sur le canapé donne 20 points de vie de plus pendant 10 minutes.
    VieDe(Joueur:player)<transacts>:float =
        Repos := if (R := Repose[Joueur], R > GetSimulationElapsedTime()) then 20.0 else 0.0
        Repas := if (E := Combat().Etats[Joueur], E.VieJusqua > GetSimulationElapsedTime()) then E.Vie else 0.0
        VieMax(LireSauvegarde(Joueur)) + Repos + Repas

    VieMax(Sac:sauvegarde_joueur)<transacts>:float =
        var Mieux:float = if (Combien(Sac, "pompier") > 0) then 190.0 else if (Combien(Sac, "motard") > 0) then 165.0 else if (Combien(Sac, "chasseur") > 0) then 140.0 else if (Combien(Sac, "recuperation") > 0) then 120.0 else 100.0
        for (Id -> Vie : ViesDesTenues, Combien(Sac, Id) > 0):
            set Mieux = Max(Mieux, Vie)
        Mieux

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
                if (Perso.GetShield() < Maxi, GetSimulationElapsedTime() - Coup >= (if (Combien(LireSauvegarde(Joueur), "bouclier_du_policier") > 0) then AttenteBouclier * 0.5 else AttenteBouclier)):
                    Perso.SetShield(Min(Maxi, Perso.GetShield() + Maxi / 10.0))

    # Le parachute freine tout seul les grandes chutes.
    BoucleParachute()<suspends>:void =
        loop:
            Sleep(0.1)
            for (Joueur : GetPlayspace().GetPlayers(), Perso := Joueur.GetFortCharacter[], Perso.IsActive[], Perso.IsInAir[]):
                Elan := Perso.GetLinearVelocity()
                if (Elan.Up < -850.0, Combien(LireSauvegarde(Joueur), "parachute") > 0):
                    Perso.SetLinearVelocity(vector3{Left := Elan.Left, Up := -500.0, Forward := Elan.Forward})

    # La ligne sous l'heure : le boss en cours, la base (avec la boussole) et les copains (avec un talkie).
    BoucleBoussole()<suspends>:void =
        loop:
            Sleep(0.4)
            for (Joueur : Joueurs(), Texte := BoussoleTexte[Joueur], Perso := Joueur.GetFortCharacter[], Perso.IsActive[]):
                Sac := LireSauvegarde(Joueur)
                Camera := Perso.GetGlobalViewTransform()
                # La distance se compte depuis le corps, la direction depuis le regard.
                Vue := transform{Translation := PositionCorps(Perso), Rotation := Camera.Rotation, Scale := Camera.Scale}
                var Ligne:string = Carnet().Guide(Joueur, Vue)
                if (B := Univers().BossEnCours?, Vie := Floor[Univers().BossVie]):
                    set Ligne += "{B.Nom} : {Vie} points de vie     "
                if (Combien(Sac, "boussole") > 0):
                    set Ligne += Vers("Base", vector3{Left := 0.0, Up := 0.0, Forward := 0.0}, Vue)
                if (Combien(Sac, "talkie_walkie") > 0):
                    for (Autre : Joueurs(), Autre <> Joueur, Lui := Autre.GetFortCharacter[]):
                        set Ligne += Vers("Équipier", Lui.GetGlobalViewTransform().Translation, Vue)
                Texte.SetText(TexteLibre(Ligne))

    Vers(Nom:string, Cible:vector3, Vue:transform):string =
        Direction := vector3{Left := Cible.Left - Vue.Translation.Left, Up := 0.0, Forward := Cible.Forward - Vue.Translation.Forward}
        Loin := Sqrt(Direction.Left * Direction.Left + Direction.Forward * Direction.Forward)
        if (Loin > 2500.0, Metres := Floor[Loin / 100.0]):
            Devant := DotProduct(Direction, Vue.Rotation.GetForwardAxis()) / Loin
            Gauche := DotProduct(Direction, Vue.Rotation.GetLeftAxis()) / Loin
            Sens := if (Devant > 0.85) then "tout droit" else if (Devant < -0.7) then "derrière toi" else if (Gauche > 0.0) then "à gauche" else "à droite"
            "{Nom} : {Metres} m, {Sens}     "
        else:
            ""

    NoterCoup(Joueur:player):void =
        if (set DernierCoup[Joueur] = GetSimulationElapsedTime()) {}

    # ---------- Joueurs ----------

    QuandJoueurArrive(Joueur:player):void =
        # À plusieurs, Fortnite affiche la liste de l'équipe en haut à gauche : tout le monde redessine son écran plus bas.
        for (Chacun : Joueurs()):
            PoserEcran(Chacun)
        Base().Accueillir(Joueur)
        Univers().InstallerLesSauves()
        for (Chacun : Joueurs()):
            Rafraichir(Chacun)
        spawn { Equiper(Joueur) }
        if (ArmesDeTest? or ToutDebloque?):
            spawn { KitDeTest(Joueur) }

    # Niveau 80, toutes les technologies, et de tout dans les coffres. Les boss restent à battre.
    ToutDonner(Joueur:player):void =
        Sac := LireSauvegarde(Joueur)
        var Xp:int = 0
        for (N := 1..79):
            set Xp += XpPourMonter(N)
        var Technos:[string]logic = Sac.Technos
        for (T : ToutesTechnos):
            if (set Technos[T.Id] = true) {}
        # Dans le sac : de l'argent, et les sacs à dos qui l'agrandissent.
        var Objets:[string]int = Sac.Objets
        if (set Objets["piece"] = 9999) {}
        for (Id : (for (Un -> Plus : SacsNouveaux) do Un) + array{"petit_sac", "charrette", "coffre_supplementaire"}):
            if (set Objets[Id] = 1) {}
        var Coffre:[string]int = Sac.Coffre
        for (Id : Bruts + Composants):
            if (set Coffre[Id] = 5000) {}
        for (M : Munitions):
            if (set Coffre[M.Recette.Id] = 2000) {}
        for (Id : Fleches4):
            if (set Coffre[Id] = 500) {}
        for (A : ArmesDeJet + JetsNouveaux):
            if (set Coffre[A.Id] = 50) {}
        for (P : Prises):
            if (set Coffre[P.Id] = 20) {}
        for (Id : ArmesPortees + (for (A : ArmesNouvelles) do A.Id) + array{"antidote", "gourde", "jumelles", "drone_eclaireur", "detecteur_de_metaux", "scanner", "cape_optique", "effet_feu", "effet_electricite", "effet_acide", "effet_froid"}):
            if (Combien(Sac, Id) <= 0, set Coffre[Id] = 1) {}
        if (EcrireSauvegarde[Joueur, sauvegarde_joueur{Xp := Max(Sac.Xp, Xp), Technos := Technos, Objets := Objets, Coffre := Coffre, Reprendre<constructor>(Sac)}]):
            Print("TOUT DEBLOQUE niveau {NiveauDe(LireSauvegarde(Joueur).Xp)}")

    # Le jeu d'armes de test : une arme de chaque sorte dans le sac, 300 munitions pour chacune, quatre déjà dans la barre.
    # Rien n'est donné en double : ce qu'on a déjà reste tel quel.
    KitDeTest(Joueur:player)<suspends>:void =
        loop:
            if (Perso := Joueur.GetFortCharacter[], Perso.IsActive[]) then break
            Sleep(0.5)
        Sleep(6.0)
        if (ToutDebloque?):
            ToutDonner(Joueur)
        LeKit := array{"pistolet", "fusil_a_pompe", "fusil_d_assaut", "fusil_de_precision", "arc", "arbalete", "mousquet", "tromblon", "mitraillette_bricolee", "revolver", "mitraillette", "tronconneuse", "katana", "lance_flammes", "fusil_laser", "lance_roquettes", "canon_a_plasma", "fusil_a_plasma", "batte", "machette"}
        for (Id : LeKit):
            if (Combien(LireSauvegarde(Joueur), Id) <= 0):
                Donner(Joueur, Id, 1)
            if (A := ArmePorteeDe[Id], A.Munition <> "", Combien(LireSauvegarde(Joueur), A.Munition) < 300):
                Donner(Joueur, A.Munition, 300)
        for (Id : array{"pistolet", "fusil_a_pompe", "fusil_d_assaut", "fusil_de_precision"}):
            Sac := LireSauvegarde(Joueur)
            if (not Dans[Sac.Equipement, Id], Sac.Equipement.Length < Emplacements(Sac)):
                Arsenal().Basculer(Joueur, Id)
        # De quoi bâtir tout de suite : une relance de l'éditeur remet la partie à zéro.
        for (Id : array{"etabli", "construction_en_bois"}):
            Sac := LireSauvegarde(Joueur)
            if (not Connait[Sac, Id]):
                if (EcrireSauvegarde[Joueur, AvecTechno(Sac, Id)]) {}
        for (Id : array{"bois", "pierre", "ferraille"}):
            Manque := 150 - Combien(LireSauvegarde(Joueur), Id)
            if (Manque > 0):
                Donner(Joueur, Id, Manque)
        Rafraichir(Joueur)
        Dire(Joueur, TexteLibre(if (ToutDebloque?) then "Niveau 80, tout est débloqué.\nPose un coffre : il est plein de tout" else "Armes de test dans ton sac, avec 300 munitions chacune"), 5.0)
        Print("KIT DE TEST donne")

    QuandJoueurPart(Joueur:player):void =
        for (Chacun : Joueurs(), Chacun <> Joueur):
            PoserEcran(Chacun)
            Rafraichir(Chacun)

    # Combien ils sont dans l'équipe du joueur. Un joueur de test de l'île compte aussi : il n'est pas un « player »,
    # mais Fortnite l'affiche dans la liste d'équipe.
    TailleEquipe(Joueur:player)<transacts>:int =
        Equipes := GetPlayspace().GetTeamCollection()
        if (Equipe := Equipes.GetTeam[Joueur], Membres := Equipes.GetAgents[Equipe]) then Max(1, Membres.Length) else Max(1, Joueurs().Length)

    # Redessine l'écran quand l'équipe change de taille.
    var TailleVue:[player]int = map{}
    BoucleEquipe()<suspends>:void =
        loop:
            Sleep(2.0)
            for (Joueur : Joueurs(), Vue := TailleVue[Joueur], Vue <> TailleEquipe(Joueur)):
                PoserEcran(Joueur)
                Rafraichir(Joueur)

    # De combien descendre la colonne de gauche : rien en solo, la hauteur de la liste d'équipe sinon (70 par joueur).
    var Ecrans:[player]canvas = map{}
    PoserEcran(Joueur:player):void =
        Nombre := TailleEquipe(Joueur)
        if (set TailleVue[Joueur] = Nombre) {}
        D := if (Nombre <= 1) then 0.0 else 70.0 * Nombre - 30.0
        if (Interface := GetPlayerUI[Joueur]):
            if (Ancien := Ecrans[Joueur]):
                Interface.RemoveWidget(Ancien)
            Heure := AuCentre("", 23.0, NamedColors.White)
            Astre := texture_block{DefaultImage := if (Nuit?) then Icones.T_h_p_lune else Icones.T_h_p_soleil}
            if (set HeureImage[Joueur] = Astre) {}
            Sac := Libelle(MakeColorFromSRGBValues(214, 220, 228), 16.0)
            Aide := Libelle(NamedColors.White, 26.0)
            Boussole := Libelle(NamedColors.Gold, 22.0)
            Objectif := Libelle(NamedColors.White, 16.0)
            Gagne := Libelle(NamedColors.LightGreen, 26.0)
            Annonce := text_block{DefaultTextColor := NamedColors.White, DefaultTextSize := 30.0, DefaultJustification := text_justification.Center, DefaultShadowOffset := option{(/UnrealEngine.com/Temporary/UI:)vector2{X := 2.0, Y := 2.0}}, DefaultShadowColor := NamedColors.Black, DefaultShadowOpacity := 0.9}
            if (set AnnonceTexte[Joueur] = Annonce) {}
            # Le bloc du niveau, à la façon de Palworld : niveau, barre d'expérience, points de technologie en bleu-vert, points spéciaux en violet.
            Niveau := AuCentre("", 36.0, NamedColors.White)
            Xp := Libelle(MakeColorFromSRGBValues(200, 205, 212), 16.0)
            Points := Libelle(NamedColors.White, 21.0)
            Speciaux := Libelle(MakeColorFromSRGBValues(200, 205, 212), 16.0)
            Surligne := Pave(CouleurTechno(), 0.0, 214.0, 34.0)
            Barre := Pave(MakeColorFromSRGBValues(255, 225, 26), 1.0, 1.0, 12.0)
            if (set XpBarre[Joueur] = Barre, set NiveauTexte[Joueur] = Niveau, set XpTexte[Joueur] = Xp, set PointsTexte[Joueur] = Points, set PointsFond[Joueur] = Surligne, set SpeciauxTexte[Joueur] = Speciaux) {}
            if (set HeureTexte[Joueur] = Heure, set SacTexte[Joueur] = Sac, set AideTexte[Joueur] = Aide, set BoussoleTexte[Joueur] = Boussole, set MissionTexte[Joueur] = Objectif, set GainsTexte[Joueur] = Gagne) {}
            if (set DerniereAide[Joueur] = "") {}
            if (not Menus[Joueur]):
                if (set Menus[Joueur] = menu_joueur{Jeu := Self, Joueur := Joueur}) {}
            Avance := Pave(MakeColorFromSRGBValues(255, 225, 26), 1.0, 1.0, 8.0)
            if (set MissionBarre[Joueur] = Avance) {}
            Ecran := canvas{Slots := array{
                PlacerHaut(texture_block{DefaultImage := Icones.T_h_cadre_heure}, -165.0, 8.0, 330.0, 54.0),
                PlacerHaut(Astre, -158.0, 13.0, 44.0, 44.0),
                PlacerHaut(Heure, -108.0, 18.0, 268.0, 40.0),
                # Le niveau dans son écusson, l'expérience, et les points à dépenser.
                PlacerImage(texture_block{DefaultImage := Icones.T_h_plaque}, 24.0, 134.0 + D, 350.0, 132.0),
                PlacerImage(texture_block{DefaultImage := Icones.T_h_p_ecusson}, 46.0, 152.0 + D, 96.0, 96.0),
                PlacerBoite(Niveau, 46.0, 177.0 + D, 96.0, 48.0),
                PlacerEcrit(Xp, 154.0, 144.0 + D),
                PlacerBloc(Pave(MakeColorFromSRGBValues(28, 60, 112), 1.0, 206.0, 12.0), 154.0, 170.0 + D),
                PlacerBloc(Barre, 154.0, 170.0 + D),
                PlacerBloc(Surligne, 150.0, 190.0 + D),
                PlacerImage(texture_block{DefaultImage := Icones.T_h_p_point}, 154.0, 192.0 + D, 30.0, 30.0),
                PlacerEcrit(Points, 192.0, 193.0 + D),
                PlacerEcrit(Speciaux, 154.0, 230.0 + D),
                # Objectif : un drapeau, deux lignes et une barre d'avancement.
                PlacerImage(texture_block{DefaultImage := Icones.T_h_plaque_longue}, 24.0, 272.0 + D, 530.0, 86.0),
                PlacerImage(texture_block{DefaultImage := Icones.T_h_p_drapeau}, 44.0, 290.0 + D, 50.0, 50.0),
                PlacerEcrit(Objectif, 104.0, 281.0 + D),
                PlacerBloc(Pave(MakeColorFromSRGBValues(28, 60, 112), 1.0, 430.0, 8.0), 104.0, 340.0 + D),
                PlacerBloc(Avance, 104.0, 340.0 + D),
                PlacerEcrit(Sac, 32.0, 366.0 + D),
                PlacerTexte(Boussole, 0.5, 0.0, 68.0),
                PlacerTexte(Aide, 0.5, 1.0, -330.0)}}
            if (set Ecrans[Joueur] = Ecran) {}
            Interface.AddWidget(Ecran)
            # Les messages restent visibles pendant un menu : ils sont à part.
            if (Anciens := Messages[Joueur]):
                Interface.RemoveWidget(Anciens)
            Mots := canvas{Slots := array{PlacerTexte(Gagne, 0.9, 0.38, 0.0), PlacerTexte(Annonce, 0.5, 0.0, 118.0)}}
            if (set Messages[Joueur] = Mots) {}
            Interface.AddWidget(Mots, player_ui_slot{ZOrder := 20, InputMode := ui_input_mode.None})

    # Pendant un menu, les plaques de l'écran de jeu dépasseraient derrière.
    CacherEcran(Joueur:player, Cache:logic):void =
        if (Ecran := Ecrans[Joueur]):
            Ecran.SetVisibility(if (Cache?) then widget_visibility.Collapsed else widget_visibility.Visible)

    Libelle(Couleur:color, Taille:float):text_block =
        text_block{DefaultTextColor := Couleur, DefaultTextSize := Taille, DefaultShadowOffset := option{(/UnrealEngine.com/Temporary/UI:)vector2{X := 1.5, Y := 1.5}}, DefaultShadowColor := NamedColors.Black, DefaultShadowOpacity := 0.85}

    Pave(Couleur:color, Opacite:type{_X:float where 0.0 <= _X, _X <= 1.0}, Largeur:float, Hauteur:float):color_block =
        color_block{DefaultColor := Couleur, DefaultOpacity := Opacite, DefaultDesiredSize := (/UnrealEngine.com/Temporary/UI:)vector2{X := Largeur, Y := Hauteur}}

    # Un texte posé à un endroit précis, compté depuis le coin en haut à gauche.
    PlacerEcrit(Texte:text_block, Gauche:float, Haut:float):canvas_slot =
        Coin := (/UnrealEngine.com/Temporary/UI:)vector2{X := 0.0, Y := 0.0}
        canvas_slot{
            Anchors := anchors{Minimum := Coin, Maximum := Coin},
            Offsets := margin{Left := Gauche, Top := Haut},
            Alignment := Coin,
            SizeToContent := true,
            Widget := Texte}

    # Une image à la taille voulue.
    PlacerImage(Image:texture_block, Gauche:float, Haut:float, Largeur:float, Hauteur:float):canvas_slot =
        Coin := (/UnrealEngine.com/Temporary/UI:)vector2{X := 0.0, Y := 0.0}
        canvas_slot{
            Anchors := anchors{Minimum := Coin, Maximum := Coin},
            Offsets := margin{Left := Gauche, Top := Haut, Right := Largeur, Bottom := Hauteur},
            Alignment := Coin,
            SizeToContent := false,
            Widget := Image}

    # Une boîte de taille fixe, comptée depuis le coin en haut à gauche : le texte s'y centre.
    PlacerBoite(Quoi:widget, Gauche:float, Haut:float, Largeur:float, Hauteur:float):canvas_slot =
        Coin := (/UnrealEngine.com/Temporary/UI:)vector2{X := 0.0, Y := 0.0}
        canvas_slot{
            Anchors := anchors{Minimum := Coin, Maximum := Coin},
            Offsets := margin{Left := Gauche, Top := Haut, Right := Largeur, Bottom := Hauteur},
            Alignment := Coin,
            SizeToContent := false,
            ZOrder := 1,
            Widget := Quoi}

    # Comptée depuis le milieu du haut de l'écran.
    PlacerHaut(Quoi:widget, X:float, Y:float, Largeur:float, Hauteur:float):canvas_slot =
        Milieu := (/UnrealEngine.com/Temporary/UI:)vector2{X := 0.5, Y := 0.0}
        canvas_slot{
            Anchors := anchors{Minimum := Milieu, Maximum := Milieu},
            Offsets := margin{Left := X, Top := Y, Right := Largeur, Bottom := Hauteur},
            Alignment := (/UnrealEngine.com/Temporary/UI:)vector2{X := 0.0, Y := 0.0},
            SizeToContent := false,
            Widget := Quoi}

    PlacerBloc(Bloc:color_block, Gauche:float, Haut:float):canvas_slot =
        Coin := (/UnrealEngine.com/Temporary/UI:)vector2{X := 0.0, Y := 0.0}
        canvas_slot{
            Anchors := anchors{Minimum := Coin, Maximum := Coin},
            Offsets := margin{Left := Gauche, Top := Haut},
            Alignment := Coin,
            SizeToContent := true,
            Widget := Bloc}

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
                if (Mort?):
                    if (Combien(LireSauvegarde(Joueur), "defibrillateur") > 0):
                        # Le défibrillateur relève sur place, une fois.
                        Donner(Joueur, "defibrillateur", -1)
                        Mort2 := Combat().Etat(Joueur).Ici
                        if (Perso.TeleportTo[Mort2 + vector3{Left := 0.0, Up := 40.0, Forward := 0.0}, NouvelleRotation(0)]) {}
                    else if (Lit := LitDeLaBase[]):
                        if (Perso.TeleportTo[Lit.Position + vector3{Left := 0.0, Up := 160.0, Forward := 0.0}, NouvelleRotation(0)]) {}
                Perso.EliminatedEvent().Await()
                Univers().NoterMort(Joueur)
                Abo1.Cancel()
                Abo2.Cancel()
                Abo3.Cancel()
                Abo4.Cancel()
                set Mort = true
            Sleep(1.0)

    LitDeLaBase()<transacts><decides>:piece_vivante =
        if (L := Base().LePlusPresDe["bon_lit"]) then L else Base().LePlusPresDe["lit"]

    # Le sac garde 200 de chaque matériau, plus les coffres de la base, le petit sac et la charrette.
    Capacite(Sac:sauvegarde_joueur)<transacts>:int =
        Petit := if (Combien(Sac, "petit_sac") > 0) then 200 else 0
        Roulant := if (Combien(Sac, "charrette") > 0) then 600 else 0
        Malle := if (Combien(Sac, "coffre_supplementaire") > 0) then 800 else 0
        var Total:int = 200 + Petit + Roulant + Malle
        for (Id -> Plus : SacsNouveaux, Combien(Sac, Id) > 0):
            set Total += Plus
        Total

    # Ce que les coffres de la base gardent de chaque matériau. Zéro : pas de coffre.
    CapaciteCoffre()<transacts>:int =
        var Total:int = 500 * Base().Nombre("coffre_en_bois") + 1200 * Base().Nombre("coffre_en_metal")
        for (Id -> Plus : StockNouveau):
            set Total += Plus * Base().Nombre(Id)
        Total

    # Dans sa base, on se sert aussi dans ses coffres.
    SacAuComplet(Joueur:player)<transacts>:sauvegarde_joueur =
        Sac := LireSauvegarde(Joueur)
        if (Base().DansLaBase[Joueur]) then SacEtCoffre(Sac) else Sac

    UnMateriau(Id:string)<transacts><decides>:void = Dans[Bruts, Id] or Dans[Composants, Id]

    # Du sac au coffre. Les matériaux ont une limite, le reste non.
    Deposer(Joueur:player, Id:string):void =
        Sac := LireSauvegarde(Joueur)
        A := Combien(Sac, Id)
        C := DansCoffre(Sac, Id)
        N := if (UnMateriau[Id]) then Max(0, Min(A, CapaciteCoffre() - C)) else A
        if (C = 0, A > 0, not ToutDebloque?, CasesPrises(Sac) >= CasesCoffre()):
            Dire(Joueur, TexteLibre("Plus de case libre : pose un coffre plus grand"), 2.5)
        else if (N > 0, CapaciteCoffre() > 0, not Dans[Sac.Equipement, Id]):
            if (EcrireSauvegarde[Joueur, AvecCoffre(Sac, Ajouter(Sac.Objets, Id, -N), Ajouter(Sac.Coffre, Id, N))]) {}
        else if (A > 0):
            Dire(Joueur, TexteLibre("Coffre plein : {NomObjet(Id)}"), 2.0)
        Rafraichir(Joueur)

    # Du coffre au sac.
    Retirer(Joueur:player, Id:string):void =
        Sac := LireSauvegarde(Joueur)
        C := DansCoffre(Sac, Id)
        N := if (UnMateriau[Id]) then Max(0, Min(C, Capacite(Sac) - Combien(Sac, Id))) else C
        if (N > 0):
            if (EcrireSauvegarde[Joueur, AvecCoffre(Sac, Ajouter(Sac.Objets, Id, N), Ajouter(Sac.Coffre, Id, -N))]) {}
        else if (C > 0):
            Dire(Joueur, TexteLibre("Sac plein : {NomObjet(Id)}"), 2.0)
        Rafraichir(Joueur)

    ToutDeposer(Joueur:player):void =
        for (Id : Bruts + Composants, Id <> "piece", Combien(LireSauvegarde(Joueur), Id) > 0):
            Deposer(Joueur, Id)

    # Un nombre négatif retire.
    Donner(Joueur:player, Id:string, Nombre:int):void =
        Sac := LireSauvegarde(Joueur)
        Avant := Combien(Sac, Id)
        if (Nombre > 0):
            Ramasser(Joueur, Id, Nombre)
        Voulu := if (Dans[Bruts, Id] or Dans[Composants, Id], Nombre > 0) then Max(Avant, Min(Avant + Nombre, Capacite(Sac))) else Max(0, Avant + Nombre)
        if (Voulu = Avant, Nombre > 0):
            Dire(Joueur, TexteLibre("Sac plein : {NomObjet(Id)}. Range dans ton coffre."), 2.0)
        if (EcrireSauvegarde[Joueur, Copie(Sac, ?Objets := Ajouter(Sac.Objets, Id, Voulu - Avant))]):
            Rafraichir(Joueur)

    Rafraichir(Joueur:player):void =
        Sac := LireSauvegarde(Joueur)
        var Ligne:string = ""
        if (Ouverts := Univers().CoffresDuJour[Joueur], Ouverts > 0):
            set Ligne += "Coffres ouverts aujourd'hui : {Ouverts}\n"
        if (Sac.ArmeDeJet <> ""):
            Reste := if (A := ArmeDeJetDe[Sac.ArmeDeJet], A.Munition = A.Id) then ", {Combien(Sac, A.Id)}" else ""
            set Ligne += "Viser : lancer ({NomObjet(Sac.ArmeDeJet)}{Reste})\n"
        if (Combat().Produit > 0 or Combat().Demande > 0):
            set Ligne += "Courant : {Combat().Demande} sur {Combat().Produit}{if (Combat().Allume?) then "" else " (coupé)"}\n"
        if (Texte := SacTexte[Joueur]):
            Texte.SetText(TexteLibre(Ligne))
        # Le bloc du niveau : la barre pleine, on monte de niveau.
        Niveau := NiveauDe(Sac.Xp)
        Entier := XpPourMonter(Niveau)
        if (Barre := XpBarre[Joueur]):
            Fait := if (Niveau >= 80) then 1.0 else 1.0 - (XpManquante(Sac.Xp) * 1.0) / (Entier * 1.0)
            Barre.SetDesiredSize((/UnrealEngine.com/Temporary/UI:)vector2{X := Max(1.0, 206.0 * Fait), Y := 12.0})
        if (Texte := NiveauTexte[Joueur]):
            Texte.SetText(TexteLibre("{Niveau}"))
        if (Texte := XpTexte[Joueur]):
            Texte.SetText(TexteLibre(if (Niveau >= 80) then "niveau maximum" else "{Entier - XpManquante(Sac.Xp)} / {Entier} XP"))
        # Les points de technologie : surlignés tant qu'il reste quelque chose à débloquer avec.
        Points := PointsRestants(Sac)
        Speciaux := SpeciauxRestants(Sac)
        var Possibles:int = 0
        if (Points > 0 or Speciaux > 0):
            for (T : ToutesTechnos, T.Niveau >= 1, T.Niveau <= Niveau, T.Pret?, T.Points <= (if (T.Special?) then Speciaux else Points), not Connait[Sac, T.Id]):
                set Possibles += 1
        if (Texte := PointsTexte[Joueur]):
            Texte.SetText(TexteLibre("{Points} point{if (Points > 1) then "s" else ""}"))
            Texte.SetTextColor(if (Possibles > 0) then NamedColors.White else MakeColorFromSRGBValues(170, 176, 184))
        if (Fond := PointsFond[Joueur]):
            Fond.SetOpacity(if (Possibles > 0) then 0.45 else 0.0)
        if (Texte := SpeciauxTexte[Joueur]):
            if (Possibles > 0):
                Texte.SetText(TexteLibre("{Possibles} techno{if (Possibles > 1) then "s" else ""} à prendre : I"))
                Texte.SetTextColor(MakeColorFromSRGBValues(120, 230, 235))
            else if (Speciaux > 0):
                Texte.SetText(TexteLibre("Points spéciaux   {Speciaux}"))
                Texte.SetTextColor(MakeColorFromSRGBValues(200, 150, 255))
            else:
                Texte.SetText(TexteLibre("Menus : I     Construire : B"))
                Texte.SetTextColor(MakeColorFromSRGBValues(170, 176, 184))
        Carnet().Verifier(Joueur)
        if (Texte := MissionTexte[Joueur]):
            Texte.SetText(TexteLibre(Carnet().Ligne(Joueur)))
        if (Barre := MissionBarre[Joueur]):
            Barre.SetDesiredSize((/UnrealEngine.com/Temporary/UI:)vector2{X := Max(1.0, 430.0 * Carnet().Part(Joueur)), Y := 8.0})

    # ---------- Outils ----------

    # Le sol de la carte est à zéro ; les appareils sont rangés dessous.
    SolUp()<transacts>:float = 0.0

    AutourDe(Centre:vector3, Rayon:float)<transacts>:vector3 =
        Angle := GetRandomFloat(0.0, 2.0 * PiFloat)
        Centre + vector3{Left := Cos(Angle) * Rayon, Up := 0.0, Forward := Sin(Angle) * Rayon}

# ---------- Liens entre les objets du monde et le jeu ----------

zombie_elimine := class:
    Jeu:jeu_zombie_device
    Rang:int

    Quand(Resultat:device_ai_interaction_result):void =
        Jeu.ZombieElimine(Rang, Resultat)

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
    Courant:logic = false

DonsDesRescapes:[]machine = array:
    machine{Id := "fermier", Donne := "legume", Nombre := 2}
    machine{Id := "fermier", Donne := "graine", Nombre := 1}
    machine{Id := "forgeron", Donne := "lingot_de_fer", Nombre := 2}
    machine{Id := "chimiste", Donne := "acide", Nombre := 1}
    machine{Id := "chimiste", Donne := "soufre", Nombre := 1}

Machines:[]machine = array:
    machine{Id := "camp_de_bucherons", Donne := "bois", Nombre := 5}
    machine{Id := "carriere_de_pierre", Donne := "pierre", Nombre := 5}
    machine{Id := "potager", Donne := "legume", Nombre := 2}
