# Premier test : ramasser 5 clés USB, fabriquer une carte mère à l'établi,
# et retrouver ses objets en revenant dans la partie.
#
# Un seul appareil à poser sur la carte : il fait apparaître tout le reste autour de lui.

using { /Fortnite.com/Devices }
using { /Fortnite.com/Playspaces }
using { /Fortnite.com/UI }
using { /UnrealEngine.com/BasicShapes }
using { /UnrealEngine.com/Temporary/UI }
using { /Verse.org/Colors }
using { /Verse.org/SceneGraph }
using { /Verse.org/Simulation }
using { /Verse.org/SpatialMath }

# ---------- Sauvegarde ----------

# Ce qui est gardé pour chaque joueur, même après avoir quitté la partie.
# Une fois le jeu publié, on ne peut plus supprimer un champ : on en ajoute seulement.
sauvegarde_joueur := class<final><persistable>:
    Version:int = 1
    ClesUsb:int = 0
    CartesMeres:int = 0

var Sauvegardes:weak_map(player, sauvegarde_joueur) = map{}

LireSauvegarde(Joueur:player)<transacts>:sauvegarde_joueur =
    if (Sauvegarde := Sauvegardes[Joueur]):
        Sauvegarde
    else:
        sauvegarde_joueur{}

EcrireSauvegarde(Joueur:player, Sauvegarde:sauvegarde_joueur)<transacts><decides>:void =
    Joueur.IsActive[]
    set Sauvegardes[Joueur] = Sauvegarde

# ---------- Textes ----------

TexteRamasser<localizes>:message = "Ramasser la clé USB"
TexteFabriquer<localizes>(Cout:int):message = "Fabriquer une carte mère ({Cout} clés USB)"
TexteEffacer<localizes>:message = "Effacer ma sauvegarde (test)"
TexteCompteurs<localizes>(Cles:int, Cartes:int):message = "Clés USB : {Cles}    Cartes mères : {Cartes}"

# ---------- Objets posés dans le monde ----------

# Relie un objet du monde à l'action à lancer quand un joueur interagit avec.
cle_usb_au_sol := class:
    Jeu:premier_test_device
    Objet:entity
    Position:vector3

    QuandRamassee(Agent:agent):void =
        if (Joueur := player[Agent]):
            Jeu.RamasserCle(Joueur, Self)

# ---------- Appareil principal ----------

premier_test_device := class(creative_device):

    # Nombre de clés USB à dépenser pour une carte mère.
    @editable
    CoutCarteMere:int = 5

    # Temps avant qu'une clé ramassée réapparaisse, en secondes.
    @editable
    DelaiReapparition:float = 15.0

    var Compteurs:[player]text_block = map{}

    OnBegin<override>()<suspends>:void =
        Origine := GetGlobalTransform().Translation

        # 5 clés USB alignées devant l'appareil.
        for (Numero := 0..4):
            PoserCle(Origine + vector3{Left := (2.0 - Numero * 1.0) * 200.0, Up := 40.0, Forward := 400.0})

        # L'établi, puis la borne qui efface la sauvegarde.
        Etabli := PoserBloc(
            Origine + vector3{Left := 0.0, Up := 50.0, Forward := 800.0},
            vector3{Left := 2.5, Up := 1.0, Forward := 1.0},
            TexteFabriquer(CoutCarteMere))
        Etabli(1).SucceededEvent.Subscribe(QuandFabrique)

        Borne := PoserBloc(
            Origine + vector3{Left := -600.0, Up := 50.0, Forward := 800.0},
            vector3{Left := 0.5, Up := 1.0, Forward := 0.5},
            TexteEffacer)
        Borne(1).SucceededEvent.Subscribe(QuandEfface)

        # Affichage pour les joueurs présents et pour ceux qui arrivent ensuite.
        GetPlayspace().PlayerAddedEvent().Subscribe(QuandJoueurArrive)
        GetPlayspace().PlayerRemovedEvent().Subscribe(QuandJoueurPart)
        for (Joueur : GetPlayspace().GetPlayers()):
            QuandJoueurArrive(Joueur)

    # ----- Joueurs -----

    QuandJoueurArrive(Joueur:player):void =
        if (not Compteurs[Joueur], Interface := GetPlayerUI[Joueur]):
            Compteur := text_block{DefaultTextColor := NamedColors.White, DefaultTextSize := 32.0}
            if (set Compteurs[Joueur] = Compteur):
                Interface.AddWidget(canvas{Slots := array{
                    canvas_slot{
                        Anchors := anchors{
                            Minimum := (/UnrealEngine.com/Temporary/UI:)vector2{X := 0.5, Y := 0.0},
                            Maximum := (/UnrealEngine.com/Temporary/UI:)vector2{X := 0.5, Y := 0.0}},
                        Offsets := margin{Top := 80.0},
                        Alignment := (/UnrealEngine.com/Temporary/UI:)vector2{X := 0.5, Y := 0.0},
                        SizeToContent := true,
                        Widget := Compteur}}})
        Rafraichir(Joueur)

    QuandJoueurPart(Joueur:player):void =
        var Restants:[player]text_block = map{}
        for (Autre -> Compteur : Compteurs, Autre <> Joueur):
            if (set Restants[Autre] = Compteur) {}
        set Compteurs = Restants

    Rafraichir(Joueur:player):void =
        Sauvegarde := LireSauvegarde(Joueur)
        if (Compteur := Compteurs[Joueur]):
            Compteur.SetText(TexteCompteurs(Sauvegarde.ClesUsb, Sauvegarde.CartesMeres))

    # ----- Actions -----

    RamasserCle(Joueur:player, Cle:cle_usb_au_sol):void =
        Avant := LireSauvegarde(Joueur)
        # Le GetParent évite que deux joueurs ramassent la même clé.
        if:
            Cle.Objet.GetParent[]
            EcrireSauvegarde[Joueur, sauvegarde_joueur{
                ClesUsb := Avant.ClesUsb + 1,
                CartesMeres := Avant.CartesMeres}]
        then:
            Cle.Objet.RemoveFromParent()
            Rafraichir(Joueur)
            spawn { FaireReapparaitre(Cle.Position) }

    FaireReapparaitre(Position:vector3)<suspends>:void =
        Sleep(DelaiReapparition)
        PoserCle(Position)

    QuandFabrique(Agent:agent):void =
        if (Joueur := player[Agent]):
            Avant := LireSauvegarde(Joueur)
            if:
                Avant.ClesUsb >= CoutCarteMere
                EcrireSauvegarde[Joueur, sauvegarde_joueur{
                    ClesUsb := Avant.ClesUsb - CoutCarteMere,
                    CartesMeres := Avant.CartesMeres + 1}]
            then:
                Print("Carte mère fabriquée", ?Duration := 3.0)
                Rafraichir(Joueur)
            else:
                Print("Pas assez de clés USB", ?Duration := 3.0)

    QuandEfface(Agent:agent):void =
        if (Joueur := player[Agent], EcrireSauvegarde[Joueur, sauvegarde_joueur{}]):
            Print("Sauvegarde effacée", ?Duration := 3.0)
            Rafraichir(Joueur)

    # ----- Création des objets -----

    PoserCle(Position:vector3):void =
        Bloc := PoserBloc(Position, vector3{Left := 0.3, Up := 0.3, Forward := 0.6}, TexteRamasser)
        Cle := cle_usb_au_sol{Jeu := Self, Objet := Bloc(0), Position := Position}
        Bloc(1).SucceededEvent.Subscribe(Cle.QuandRamassee)

    # Pose un bloc avec lequel on peut interagir. Renvoie l'objet et son interaction.
    PoserBloc(Position:vector3, Taille:vector3, Texte:message):tuple(entity, basic_interactable_component) =
        Objet := entity{}
        Forme := cube{Entity := Objet}
        Interaction := basic_interactable_component{Entity := Objet}
        set Interaction.CanInteractMessage = Texte
        Objet.AddComponents(array{Forme})
        Objet.AddComponents(array{Interaction})
        if (Monde := GetSimulationEntity[]):
            Monde.AddEntities(array{Objet})
        Objet.SetGlobalTransform(transform{Translation := Position, Scale := Taille})
        (Objet, Interaction)
