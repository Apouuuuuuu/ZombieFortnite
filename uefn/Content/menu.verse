# Les deux menus du joueur : l'arbre de technologies et la fabrication.

using { /Fortnite.com/UI }
using { /UnrealEngine.com/Temporary/UI }
using { /Verse.org/Colors }
using { /Verse.org/Simulation }

LignesParPage:int = 6

page_menu := enum{Technologies, Fabrication}

menu_joueur := class:
    Jeu:jeu_zombie_device
    Joueur:player
    var Page:page_menu = page_menu.Technologies
    # Niveau affiché dans l'arbre, ou numéro de page dans la fabrication.
    var Numero:int = 1
    var Affiche:?widget = false

    Ouvrir(Laquelle:page_menu):void =
        Sac := LireSauvegarde(Joueur)
        set Page = Laquelle
        set Numero = if (Laquelle = page_menu.Technologies) then Min(NiveauDe(Sac.Xp), NiveauMax) else 1
        Dessiner()

    Fermer():void =
        if (Ancien := Affiche?, Interface := GetPlayerUI[Joueur]):
            Interface.RemoveWidget(Ancien)
        set Affiche = false

    Dessiner():void =
        Fermer()
        if (Interface := GetPlayerUI[Joueur]):
            Nouveau := if (Page = page_menu.Technologies) then PageTechnologies() else PageFabrication()
            set Affiche = option{Nouveau}
            Interface.AddWidget(Nouveau, player_ui_slot{ZOrder := 10, InputMode := ui_input_mode.All})

    # ---------- Technologies ----------

    PageTechnologies():canvas =
        Sac := LireSauvegarde(Joueur)
        Niveau := NiveauDe(Sac.Xp)
        Points := PointsRestants(Sac)
        var Cases:[]canvas_slot = Cadre("Technologies du niveau {Numero}", "Tu es niveau {Niveau}. Points à dépenser : {Points}")
        Liste := for (T : ToutesTechnos, T.Niveau = Numero) do T
        for (I -> T : Liste):
            var Actif:logic = false
            Bouton := 
                if (Connait[Sac, T.Id]) then "Débloqué"
                else if (not T.Pret?) then "Bientôt"
                else if (T.Niveau > Niveau) then "Niveau {T.Niveau}"
                else if (Points < T.Points) then "Coûte {T.Points}"
                else "Débloquer ({T.Points})"
            if (not Connait[Sac, T.Id], T.Pret?, T.Niveau <= Niveau, Points >= T.Points):
                set Actif = true
            set Cases += Ligne(I, T.Nom, "Se fabrique avec {TexteCout(T.Cout)}", Bouton, Actif, clic{Menu := Self, Action := action_menu.Debloquer, Id := T.Id})
        set Cases += Pied(if (Numero > 1) then true else false, if (Numero < NiveauMax) then true else false, "Niveau précédent", "Niveau suivant")
        canvas{Slots := Cases}

    # ---------- Fabrication ----------

    PageFabrication():canvas =
        Sac := LireSauvegarde(Joueur)
        Liste := Jeu.RecettesConnues(Sac)
        Pages := if (P := Ceil[Liste.Length * 1.0 / (LignesParPage * 1.0)]) then Max(1, P) else 1
        if (Numero > Pages) then set Numero = Pages
        var Cases:[]canvas_slot = Cadre("Fabriquer", if (Liste.Length = 0) then "Débloque d'abord une technologie." else "Page {Numero} sur {Pages}")
        for (I := 0..LignesParPage - 1, T := Liste[(Numero - 1) * LignesParPage + I]):
            Possible := if (Payer[Sac.Objets, T.Cout]) then true else false
            StationLa := if (T.Station = "" or Combien(Sac, T.Station) > 0) then true else false
            DejaFait := if (Jeu.UnSeul[T.Id], Combien(Sac, T.Id) > 0) then true else false
            Bouton := 
                if (DejaFait?) then "Déjà fait"
                else if (not StationLa?) then "Station manquante"
                else if (not Possible?) then "Il en manque"
                else "Fabriquer"
            Detail := if (StationLa?) then TexteAvoir(Sac, T.Cout) else "Il faut d'abord : {NomObjet(T.Station)}"
            Actif := if (Possible?, StationLa?, not DejaFait?) then true else false
            Titre := if (T.Quantite > 1) then "{T.Nom} (x{T.Quantite})" else T.Nom
            set Cases += Ligne(I, Titre, Detail, Bouton, Actif, clic{Menu := Self, Action := action_menu.Fabriquer, Id := T.Id})
        set Cases += Pied(if (Numero > 1) then true else false, if (Numero < Pages) then true else false, "Page précédente", "Page suivante")
        canvas{Slots := Cases}

    # ---------- Morceaux d'écran ----------

    Cadre(Titre:string, SousTitre:string):[]canvas_slot =
        array:
            Poser(color_block{DefaultColor := MakeColorFromSRGBValues(23, 25, 28), DefaultOpacity := 0.94}, -620.0, -430.0, 1240.0, 860.0, 0)
            Poser(color_block{DefaultColor := MakeColorFromSRGBValues(204, 58, 16), DefaultOpacity := 1.0}, -620.0, -430.0, 1240.0, 110.0, 1)
            Poser(Texte(Titre, 40.0), -590.0, -418.0, 1180.0, 56.0, 2)
            Poser(Texte(SousTitre, 24.0), -590.0, -364.0, 1180.0, 36.0, 2)

    Ligne(Rang:int, Titre:string, Detail:string, Bouton:string, Actif:logic, Clic:clic):[]canvas_slot =
        Haut := -300.0 + 96.0 * Rang
        B := button_regular{DefaultText := TexteLibre(Bouton)}
        B.SetEnabled(Actif)
        B.OnClick().Subscribe(Clic.Quand)
        array:
            Poser(Texte(Titre, 28.0), -590.0, Haut, 820.0, 40.0, 2)
            Poser(Texte(Detail, 20.0), -590.0, Haut + 40.0, 820.0, 34.0, 2)
            Poser(B, 250.0, Haut + 6.0, 340.0, 62.0, 3)

    Pied(Avant:logic, Apres:logic, TexteAvant:string, TexteApres:string):[]canvas_slot =
        A := button_quiet{DefaultText := TexteLibre(TexteAvant)}
        A.SetEnabled(Avant)
        A.OnClick().Subscribe(clic{Menu := Self, Action := action_menu.Precedent, Id := ""}.Quand)
        S := button_quiet{DefaultText := TexteLibre(TexteApres)}
        S.SetEnabled(Apres)
        S.OnClick().Subscribe(clic{Menu := Self, Action := action_menu.Suivant, Id := ""}.Quand)
        F := button_loud{DefaultText := TexteLibre("Fermer")}
        F.OnClick().Subscribe(clic{Menu := Self, Action := action_menu.Fermer, Id := ""}.Quand)
        array:
            Poser(A, -590.0, 335.0, 340.0, 66.0, 3)
            Poser(S, -230.0, 335.0, 340.0, 66.0, 3)
            Poser(F, 250.0, 335.0, 340.0, 66.0, 3)

    Texte(Contenu:string, Taille:float):text_block =
        text_block{DefaultText := TexteLibre(Contenu), DefaultTextColor := NamedColors.White, DefaultTextSize := Taille}

    # Positions en pixels depuis le centre de l'écran.
    Poser(Quoi:widget, X:float, Y:float, Largeur:float, Hauteur:float, Couche:type{_N:int where 0 <= _N, _N <= 100}):canvas_slot =
        Centre := (/UnrealEngine.com/Temporary/UI:)vector2{X := 0.5, Y := 0.5}
        canvas_slot{
            Anchors := anchors{Minimum := Centre, Maximum := Centre},
            Offsets := margin{Left := X, Top := Y, Right := Largeur, Bottom := Hauteur},
            Alignment := (/UnrealEngine.com/Temporary/UI:)vector2{X := 0.0, Y := 0.0},
            SizeToContent := false,
            ZOrder := Couche,
            Widget := Quoi}

action_menu := enum{Debloquer, Fabriquer, Precedent, Suivant, Fermer}

clic := class:
    Menu:menu_joueur
    Action:action_menu
    Id:string

    Quand(Message:widget_message):void =
        case (Action):
            action_menu.Debloquer => Menu.Jeu.Debloquer(Menu.Joueur, Id)
            action_menu.Fabriquer => Menu.Jeu.Fabriquer(Menu.Joueur, Id)
            action_menu.Precedent => set Menu.Numero -= 1
            action_menu.Suivant => set Menu.Numero += 1
            action_menu.Fermer => Menu.Fermer()
        if (Action <> action_menu.Fermer):
            Menu.Dessiner()

TexteCout(Cout:[]ingredient):string =
    var Resultat:string = ""
    for (I -> Besoin : Cout):
        set Resultat += "{if (I > 0) then ", " else ""}{Besoin.Nombre} {NomObjet(Besoin.Id)}"
    Resultat

# Exemple : « 3/5 Bois, 5/5 Pierre ».
TexteAvoir(Sac:sauvegarde_joueur, Cout:[]ingredient):string =
    var Resultat:string = ""
    for (I -> Besoin : Cout):
        set Resultat += "{if (I > 0) then ", " else ""}{Combien(Sac, Besoin.Id)}/{Besoin.Nombre} {NomObjet(Besoin.Id)}"
    Resultat
