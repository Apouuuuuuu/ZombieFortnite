# Les menus du joueur : technologies, fabrication, construction, équipement.

using { /Fortnite.com/UI }
using { /UnrealEngine.com/Temporary/UI }
using { /Verse.org/Colors }
using { /Verse.org/Simulation }

LignesParPage:int = 6

page_menu := enum{Technologies, Fabrication, Construction, Equipement, Broyeur}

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
            Nouveau := case (Page):
                page_menu.Technologies => PageTechnologies()
                page_menu.Fabrication => PageFabrication()
                page_menu.Construction => PageConstruction()
                page_menu.Equipement => PageEquipement()
                page_menu.Broyeur => PageBroyeur()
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
            set Cases += Ligne(I, T.Nom, "{if (GenreDe[T.Id]) then "Se pose dans la base, coûte" else if (T.Id = "construction_en_bois" or T.Id = "construction_en_pierre") then "Sols, murs, fenêtres, escaliers. Chaque morceau coûte" else "Se fabrique avec"} {TexteCout(T.Cout)}", Bouton, Actif, clic{Menu := Self, Action := action_menu.Debloquer, Id := T.Id})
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
            StationLa := if (T.Station = "" or Jeu.Base().StationPrete[Joueur, T.Station]) then true else false
            DejaFait := if (Jeu.UnSeul[T.Id], Combien(Sac, T.Id) > 0) then true else false
            Bouton := 
                if (DejaFait?) then "Déjà fait"
                else if (not StationLa?) then (if (Jeu.Base().Nombre(T.Station) > 0) then "Retourne à la base" else "Station manquante")
                else if (not Possible?) then "Il en manque"
                else "Fabriquer"
            Detail := if (StationLa?) then TexteAvoir(Sac, T.Cout) else "Il faut près de toi, dans la base : {NomObjet(T.Station)}"
            Actif := if (Possible?, StationLa?, not DejaFait?) then true else false
            Titre := if (T.Quantite > 1) then "{T.Nom} (x{T.Quantite})" else T.Nom
            set Cases += Ligne(I, Titre, Detail, Bouton, Actif, clic{Menu := Self, Action := action_menu.Fabriquer, Id := T.Id})
        set Cases += Pied(if (Numero > 1) then true else false, if (Numero < Pages) then true else false, "Page précédente", "Page suivante")
        canvas{Slots := Cases}

    # ---------- Construction ----------

    PageConstruction():canvas =
        Sac := LireSauvegarde(Joueur)
        Liste := Jeu.PiecesConnues(Sac)
        Pages := Max(1, NombreDePages(Liste.Length + 1))
        if (Numero > Pages) then set Numero = Pages
        var Cases:[]canvas_slot = Cadre("Construire", if (Liste.Length = 0) then "Débloque d'abord un établi ou la construction en bois." else "Page {Numero} sur {Pages}. Choisis, puis vise l'endroit dans la base.")
        # La première ligne sert à démonter.
        for (I := 0..LignesParPage - 1):
            Rang := (Numero - 1) * LignesParPage + I
            if (Rang = 0):
                set Cases += Ligne(I, "Démonter", "Récupère un morceau de la base, sans perte", "Démonter", true, clic{Menu := Self, Action := action_menu.Construire, Id := ""})
            else if (G := Liste[Rang - 1]):
                Cout := CoutDe(G)
                Reserve := Combien(Sac, G.Id)
                Assez := if (Reserve > 0 or Payer[Sac.Objets, Cout]) then true else false
                Trop := if (Jeu.Base().Nombre(G.Id) >= G.Maxi) then true else false
                Detail := if (Reserve > 0) then "{Reserve} en réserve" else TexteAvoir(Sac, Cout)
                Bouton := if (Trop?) then "{G.Maxi} au maximum" else if (Assez?) then "Poser" else "Il en manque"
                set Cases += Ligne(I, G.Nom, Detail, Bouton, if (Assez?, not Trop?) then true else false, clic{Menu := Self, Action := action_menu.Construire, Id := G.Id})
        set Cases += Pied(if (Numero > 1) then true else false, if (Numero < Pages) then true else false, "Page précédente", "Page suivante")
        canvas{Slots := Cases}

    NombreDePages(Lignes:int)<transacts>:int =
        if (P := Ceil[Lignes * 1.0 / (LignesParPage * 1.0)]) then P else 1

    # ---------- Équipement ----------

    PageEquipement():canvas =
        Sac := LireSauvegarde(Joueur)
        Armes := for (Id : ArmesPortees, Combien(Sac, Id) > 0) do Id
        Jets := for (A : ArmesDeJet, Combien(Sac, A.Id) > 0) do A.Id
        Fleches := for (Id : array{"fleche_enflammee", "fleche_acide"}, Combien(Sac, Id) > 0) do Id
        Gourde := for (Id : array{"gourde", "antidote"}, Combien(Sac, Id) > 0) do Id
        Liste := Armes + Jets + Fleches + Gourde
        Pages := Max(1, NombreDePages(Liste.Length))
        if (Numero > Pages) then set Numero = Pages
        var Cases:[]canvas_slot = Cadre("Équipement", "{Sac.Equipement.Length} armes portées sur {EmplacementsMaxi}. Le sac garde {Jeu.Capacite(Sac)} de chaque matériau.")
        for (I := 0..LignesParPage - 1, Rang := (Numero - 1) * LignesParPage + I, Id := Liste[Rang]):
            if (Rang < Armes.Length):
                Portee := for (E : Sac.Equipement, E = Id) do 1
                Porte := if (Portee.Length > 0) then true else false
                Place := if (Sac.Equipement.Length < EmplacementsMaxi) then true else false
                set Cases += Ligne(I, NomObjet(Id), if (Porte?) then "Portée" else "Dans le sac", if (Porte?) then "Ranger" else if (Place?) then "Porter" else "Plus de place", if (Porte? or Place?) then true else false, clic{Menu := Self, Action := action_menu.Porter, Id := Id})
            else if (Rang < Armes.Length + Jets.Length):
                Choisie := if (Sac.ArmeDeJet = Id) then true else false
                set Cases += Ligne(I, NomObjet(Id), if (Choisie?) then "Prête à lancer" else "Arme de jet", if (Choisie?) then "Choisie" else "Choisir", if (Choisie?) then false else true, clic{Menu := Self, Action := action_menu.Jet, Id := Id})
            else if (Rang < Armes.Length + Jets.Length + Fleches.Length):
                Choisie := if (Sac.FlecheSpeciale = Id) then true else false
                set Cases += Ligne(I, "{NomObjet(Id)} ({Combien(Sac, Id)})", "Une par tir réussi", if (Choisie?) then "Ne plus utiliser" else "Utiliser", true, clic{Menu := Self, Action := action_menu.Fleche, Id := if (Choisie?) then "" else Id})
            else if (Id = "antidote"):
                set Cases += Ligne(I, "Antidote ({Combien(Sac, Id)})", "Soigne l'infection et rend 20 points de vie", "Prendre", true, clic{Menu := Self, Action := action_menu.Antidote, Id := Id})
            else:
                set Cases += Ligne(I, NomObjet(Id), "Rend 25 points de vie contre 1 eau ({Combien(Sac, "eau")} en stock)", "Boire", if (Combien(Sac, "eau") > 0) then true else false, clic{Menu := Self, Action := action_menu.Boire, Id := Id})
        set Cases += Pied(if (Numero > 1) then true else false, if (Numero < Pages) then true else false, "Page précédente", "Page suivante")
        canvas{Slots := Cases}

    # ---------- Broyeur ----------

    PageBroyeur():canvas =
        Sac := LireSauvegarde(Joueur)
        Rangees := for (Id : ArmesPortees, Combien(Sac, Id) > 0, not Jeu.Dans[Sac.Equipement, Id]) do Id
        Jets := for (A : ArmesDeJet, Combien(Sac, A.Id) > 0, A.Id <> Sac.ArmeDeJet) do A.Id
        Liste := Rangees + Jets
        Pages := Max(1, NombreDePages(Liste.Length))
        if (Numero > Pages) then set Numero = Pages
        var Cases:[]canvas_slot = Cadre("Broyeur", if (Liste.Length = 0) then "Rien à broyer : range d'abord une arme dans l'équipement." else "Rend la moitié des matériaux.")
        for (I := 0..LignesParPage - 1, Id := Liste[(Numero - 1) * LignesParPage + I]):
            set Cases += Ligne(I, NomObjet(Id), "Dans le sac", "Broyer", true, clic{Menu := Self, Action := action_menu.Broyer, Id := Id})
        set Cases += Pied(if (Numero > 1) then true else false, if (Numero < Pages) then true else false, "Page précédente", "Page suivante")
        canvas{Slots := Cases}

    # ---------- Morceaux d'écran ----------

    Cadre(Titre:string, SousTitre:string):[]canvas_slot =
        Onglets() + array:
            Poser(color_block{DefaultColor := MakeColorFromSRGBValues(23, 25, 28), DefaultOpacity := 0.94}, -620.0, -430.0, 1240.0, 860.0, 0)
            Poser(color_block{DefaultColor := MakeColorFromSRGBValues(204, 58, 16), DefaultOpacity := 1.0}, -620.0, -430.0, 1240.0, 110.0, 1)
            Poser(Texte(Titre, 40.0), -590.0, -418.0, 1180.0, 56.0, 2)
            Poser(Texte(SousTitre, 24.0), -590.0, -364.0, 1180.0, 36.0, 2)

    # Les quatre pages, au-dessus du cadre.
    Onglets():[]canvas_slot =
        for (I -> O : array{(page_menu.Technologies, "Technos", action_menu.VersTechnologies), (page_menu.Fabrication, "Fabriquer", action_menu.VersFabrication), (page_menu.Construction, "Construire", action_menu.VersConstruction), (page_menu.Equipement, "Équipement", action_menu.VersEquipement)}):
            B := button_regular{DefaultText := TexteLibre(O(1))}
            B.SetEnabled(if (O(0) = Page) then false else true)
            B.OnClick().Subscribe(clic{Menu := Self, Action := O(2), Id := ""}.Quand)
            Poser(B, -620.0 + 312.0 * I, -500.0, 304.0, 62.0, 3)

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

action_menu := enum{Debloquer, Fabriquer, Construire, Porter, Jet, Fleche, Boire, Antidote, Broyer, Precedent, Suivant, Fermer, VersTechnologies, VersFabrication, VersConstruction, VersEquipement}

clic := class:
    Menu:menu_joueur
    Action:action_menu
    Id:string

    Quand(Message:widget_message):void =
        case (Action):
            action_menu.Debloquer => Menu.Jeu.Debloquer(Menu.Joueur, Id)
            action_menu.Fabriquer => Menu.Jeu.Fabriquer(Menu.Joueur, Id)
            action_menu.Construire =>
                Menu.Fermer()
                Menu.Jeu.Construire(Menu.Joueur, Id)
            action_menu.Porter => Menu.Jeu.Arsenal().Basculer(Menu.Joueur, Id)
            action_menu.Jet => Menu.Jeu.ChoisirJet(Menu.Joueur, Id)
            action_menu.Fleche => Menu.Jeu.ChoisirFleche(Menu.Joueur, Id)
            action_menu.Boire => Menu.Jeu.Boire(Menu.Joueur)
            action_menu.Antidote => Menu.Jeu.PrendreAntidote(Menu.Joueur)
            action_menu.Broyer => Menu.Jeu.Broyer(Menu.Joueur, Id)
            action_menu.VersTechnologies => Menu.Ouvrir(page_menu.Technologies)
            action_menu.VersFabrication => Menu.Ouvrir(page_menu.Fabrication)
            action_menu.VersConstruction => Menu.Ouvrir(page_menu.Construction)
            action_menu.VersEquipement => Menu.Ouvrir(page_menu.Equipement)
            action_menu.Precedent => set Menu.Numero -= 1
            action_menu.Suivant => set Menu.Numero += 1
            action_menu.Fermer => Menu.Fermer()
        if (Action = action_menu.Debloquer or Action = action_menu.Fabriquer or Action = action_menu.Porter or Action = action_menu.Jet or Action = action_menu.Fleche or Action = action_menu.Boire or Action = action_menu.Antidote or Action = action_menu.Broyer or Action = action_menu.Precedent or Action = action_menu.Suivant):
            Menu.Dessiner()

TexteCout(Cout:[]ingredient)<transacts>:string =
    var Resultat:string = ""
    for (I -> Besoin : Cout):
        set Resultat += "{if (I > 0) then ", " else ""}{Besoin.Nombre} {NomObjet(Besoin.Id)}"
    Resultat

# Exemple : « 3/5 Bois, 5/5 Pierre ».
TexteAvoir(Sac:sauvegarde_joueur, Cout:[]ingredient)<transacts>:string =
    var Resultat:string = ""
    for (I -> Besoin : Cout):
        set Resultat += "{if (I > 0) then ", " else ""}{Combien(Sac, Besoin.Id)}/{Besoin.Nombre} {NomObjet(Besoin.Id)}"
    Resultat
