# Les menus du joueur : inventaire, technologies, fabrication, construction.

using { /Fortnite.com/Characters }
using { /Fortnite.com/UI }
using { /UnrealEngine.com/Temporary/UI }
using { /Verse.org/Assets }
using { /Verse.org/Colors }
using { /Verse.org/Input }
using { /Verse.org/Input/UI }
using { /Verse.org/Simulation }
using { /Verse.org/SpatialMath }

LignesParPage:int = 6
NiveauxParEcran:int = 4

# Le bleu-vert des points de technologie et le violet des points spéciaux, comme dans Palworld.
# La couleur d'une rareté : gris, vert, bleu, violet, or.
CouleurRarete(Rarete:int)<transacts>:color =
    case (Rarete):
        1 => MakeColorFromSRGBValues(96, 200, 110)
        2 => MakeColorFromSRGBValues(80, 160, 255)
        3 => MakeColorFromSRGBValues(175, 110, 255)
        4 => MakeColorFromSRGBValues(255, 190, 60)
        _ => MakeColorFromSRGBValues(132, 140, 152)

CouleurTechno()<transacts>:color = MakeColorFromSRGBValues(0, 196, 204)
CouleurSpeciale()<transacts>:color = MakeColorFromSRGBValues(150, 90, 230)

# Coupe un texte aux espaces en lignes d'au plus Largeur lettres, et n'en garde que Lignes.
Couper(Contenu:string, Largeur:int, Lignes:int)<transacts>:string =
    var Resultat:string = ""
    var Ligne:string = ""
    var Mot:string = ""
    var Faites:int = 0
    for (I := 0..Contenu.Length, Faites < Lignes):
        Lettre := if (C := Contenu[I]) then C else ' '
        if (Lettre = ' '):
            if (Ligne.Length > 0, Ligne.Length + 1 + Mot.Length > Largeur):
                set Resultat += "{if (Faites > 0) then "\n" else ""}{Ligne}"
                set Faites += 1
                set Ligne = Mot
            else if (Mot.Length > 0):
                set Ligne = if (Ligne.Length > 0) then "{Ligne} {Mot}" else Mot
            set Mot = ""
        else:
            set Mot += array{Lettre}
    if (Faites < Lignes, Ligne.Length > 0):
        set Resultat += "{if (Faites > 0) then "\n" else ""}{Ligne}"
    Resultat

page_menu := enum{Technologies, Fabrication, Construction, Sac, Broyeur, Garage, Voyage, Marchand, Carte, Coffre, Recherche, Machine}

menu_joueur := class:
    Jeu:jeu_zombie_device
    Joueur:player
    var Page:page_menu = page_menu.Technologies
    # Premier niveau affiché dans les technologies, ou numéro de page ailleurs.
    var Numero:int = 1
    var Affiche:?widget = false
    # Les technologies défilent niveau par niveau : la toile, ses lignes, le texte et la barre à glisser.
    var ToileTechnos:?canvas = false
    var LignesTechnos:[]canvas = array{}
    var TexteTechnos:?text_block = false
    # La colonne de droite : le repère de la dizaine affichée.
    var Reperes:[]color_block = array{}
    var Cible:int = 1
    var EnDefil:logic = false
    # Ce qu'on a tapé dans la recherche, et le rayon ouvert dans Construire.
    var Cherche:string = ""
    var Rayon:string = ""
    # L'objet sous la souris (ou choisi à la manette), et ce que la touche F lui fait.
    var Survole:string = ""
    var Geste2:action_menu = action_menu.Choisir
    # Sa place dans la page du coffre : quand un objet part, le suivant arrive sous la souris sans qu'elle bouge.
    var SurvoleRang:int = -1
    # Combien de fois la page a été dessinée : une case de l'ancienne page qui s'efface ne compte plus.
    var Dessin:int = 0

    # Glisser un objet : on appuie sur sa case, il suit la souris, on le lâche de l'autre côté.
    var Tenu:string = ""
    var CoteTenu:action_menu = action_menu.Choisir
    var DepuisOu:vector3 = vector3{Left := 0.0, Up := 0.0, Forward := 0.0}
    var Jusque:vector3 = vector3{Left := 0.0, Up := 0.0, Forward := 0.0}
    # Le milieu de la case où l'on a appuyé, puis celui de l'image qui suit la souris.
    var Ancre:tuple(float, float) = (0.0, 0.0)
    var SurvoleOu:tuple(float, float) = (0.0, 0.0)
    var Fantome:?canvas = false
    var FantomeOu:tuple(float, float) = (0.0, 0.0)
    var FantomeQuand:float = 0.0
    var Glisse:logic = false
    var FinGlisse:float = -10.0
    var Souris:[]cancelable = array{}
    # Combien de points d'écran vaut une unité de la souris. Chaque appui sur une case le mesure un peu mieux.
    var Echelle:float = 48.7
    var Mesures:[]tuple(float, float, float, float) = array{}
    # Vers le bas de l'écran, la souris compte en plus ou en moins : mesuré aussi.
    var SensBas:float = -1.0

    # La souris n'est écoutée que dans la page du coffre.
    Ecouter(Oui:logic):void =
        if (Entree := GetPlayerInput[Joueur]):
            if (Oui?, Souris.Length = 0):
                Entree.AddInputMapping(TouchMapping)
                Gestes := Entree.GetInputEvents(PointerSelect)
                set Souris = array{Gestes.BeginDetectEvent.Subscribe(QuandPointe), Gestes.DetectionOngoingEvent.Subscribe(QuandGlisse), Gestes.TriggerActivationEvent.Subscribe(QuandBouge), Gestes.EndDetectEvent.Subscribe(QuandLache)}
            else if (not Oui?, Souris.Length > 0):
                Entree.RemoveInputMapping(TouchMapping)
                for (A : Souris):
                    A.Cancel()
                set Souris = array{}

    QuandPointe(T:tuple(player, vector3)):void =
        set Tenu = Survole
        set CoteTenu = Geste2
        set DepuisOu = T(1)
        set Jusque = T(1)
        set Ancre = SurvoleOu
        set Glisse = false
        if (Tenu <> ""):
            Mesurer(SurvoleOu(0), T(1).Left, SurvoleOu(1), T(1).Up)

    # Deux appuis sur des cases éloignées disent combien de points vaut une unité de souris.
    Mesurer(Case:float, Pointe:float, CaseBas:float, PointeHaut:float):void =
        Suite := Mesures + array{(Case, Pointe, CaseBas, PointeHaut)}
        set Mesures = if (Suite.Length > 10, Fin := Suite.Slice[Suite.Length - 10]) then Fin else Suite
        var Mieux:float = 0.0
        for (A : Mesures, B : Mesures, Ecart := Abs(A(1) - B(1)), Ecart > Mieux, Abs(A(0) - B(0)) > 200.0, Ecart > 0.5):
            K := (A(0) - B(0)) / (A(1) - B(1))
            if (K > 8.0, K < 250.0):
                set Mieux = Ecart
                set Echelle = K
        var MieuxBas:float = 0.0
        for (A : Mesures, B : Mesures, Ecart := Abs(A(3) - B(3)), Ecart > MieuxBas, Abs(A(2) - B(2)) > 120.0, Ecart > 0.5):
            set MieuxBas = Ecart
            set SensBas = if ((A(2) - B(2)) / (A(3) - B(3)) > 0.0) then 1.0 else -1.0

    QuandGlisse(T:tuple(player, vector3, float)):void = Suivre(T(1))
    QuandBouge(T:tuple(player, vector3)):void = Suivre(T(1))

    # Où est la souris, en points du menu.
    Sous()<transacts>:tuple(float, float) =
        (Ancre(0) + (Jusque.Left - DepuisOu.Left) * Echelle, Ancre(1) + (Jusque.Up - DepuisOu.Up) * Echelle * SensBas)

    Suivre(Ou:vector3):void =
        set Jusque = Ou
        if (Tenu <> ""):
            Ici := Sous()
            if (not Glisse?, Abs(Ici(0) - Ancre(0)) + Abs(Ici(1) - Ancre(1)) > 16.0):
                set Glisse = true
            Maintenant := GetSimulationElapsedTime()
            if (Glisse?, Maintenant - FantomeQuand > 0.04, Abs(Ici(0) - FantomeOu(0)) + Abs(Ici(1) - FantomeOu(1)) > 6.0):
                set FantomeQuand = Maintenant
                MontrerFantome(Ici)

    # L'objet tenu, dessiné sous la souris. Le côté où on peut le lâcher s'éclaire.
    MontrerFantome(Ici:tuple(float, float)):void =
        if (Laquelle := ToileVue?):
            Premier := if (Fantome?) then false else true
            CacherFantome()
            if (Premier?):
                X := if (CoteTenu = action_menu.Deposer) then -610.0 else 16.0
                Lueur := color_block{DefaultColor := NamedColors.Gold, DefaultOpacity := 0.14}
                Laquelle.AddWidget(Poser(Lueur, X, -298.0, 594.0, 624.0, 30))
            var Dedans:[]canvas_slot = array{Coin(Image(Icones.T_h_case_choisie, NamedColors.White), 0.0, 0.0, 76.0, 76.0, 1)}
            if (Vue := Jeu.ImagePour[Joueur, Tenu]):
                set Dedans += array{Coin(Image(Vue, NamedColors.White), 8.0, 8.0, 60.0, 60.0, 2)}
            Neuf := canvas{Slots := Dedans}
            Laquelle.AddWidget(Poser(Neuf, Ici(0) - 38.0, Ici(1) - 38.0, 76.0, 76.0, 60))
            set Fantome = option{Neuf}
            set FantomeOu = Ici

    CacherFantome():void =
        if (Laquelle := ToileVue?, Vieux := Fantome?):
            Laquelle.RemoveWidget(Vieux)

    QuandLache(T:tuple(player, float)):void =
        Quoi := Tenu
        Ici := Sous()
        set Tenu = ""
        if (Glisse?):
            set Glisse = false
            set Fantome = false
            Print("GLISSER {Quoi} lache en {Ici(0)} {Ici(1)} echelle {Echelle} sens {SensBas} souris {Jusque.Left} {Jusque.Up} depuis {DepuisOu.Left} {DepuisOu.Up}")
            set FinGlisse = GetSimulationElapsedTime()
            # Lâché de l'autre côté : il y va. Lâché du même côté : rien ne bouge.
            DansLeCoffre := if (Ici(0) < 8.0) then true else false
            if (Quoi <> "", Page = page_menu.Coffre, Affiche?):
                if (CoteTenu = action_menu.Deposer, DansLeCoffre?):
                    Jeu.Deposer(Joueur, Quoi)
                else if (CoteTenu = action_menu.Retirer, not DansLeCoffre?):
                    Jeu.Retirer(Joueur, Quoi)
                Dessiner()

    # ---------- Le nom de ce qu'on survole ----------

    var ToileVue:?canvas = false
    var Bulle:?canvas = false
    var NomVu:string = ""

    MontrerNom(Nom:string, X:float, Y:float):void =
        CacherNom(NomVu)
        if (Laquelle := ToileVue?):
            Large := 34.0 + 10.5 * Nom.Length
            # Reste dans le panneau, même pour une case du bord.
            Gauche := Max(-612.0, Min(612.0 - Large, X - Large * 0.5))
            Neuve := canvas{Slots := array{Coin(color_block{DefaultColor := NamedColors.Gold, DefaultOpacity := 1.0}, 0.0, 0.0, Large, 34.0, 1), Coin(color_block{DefaultColor := MakeColorFromSRGBValues(12, 16, 22), DefaultOpacity := 1.0}, 2.0, 2.0, Large - 4.0, 30.0, 2), Coin(TexteAligne(Nom, 17.0, NamedColors.White, text_justification.Center), 2.0, 5.0, Large - 4.0, 26.0, 3)}}
            Laquelle.AddWidget(Poser(Neuve, Gauche, Y - 38.0, Large, 34.0, 50))
            set Bulle = option{Neuve}
            set NomVu = Nom

    CacherNom(Nom:string):void =
        if (Laquelle := ToileVue?, Vieille := Bulle?, NomVu = Nom):
            Laquelle.RemoveWidget(Vieille)
            set Bulle = false

    # L'image d'un matériau dans un prix : la souris dessus dit son nom. À la manette, le curseur ne s'y arrête pas.
    PetiteImage(Vue:texture, Nom:string, X:float, Y:float, Cote:float, ?Teinte:color = NamedColors.White, ?Rangee:int = 0):canvas_slot =
        if (Entree := GetPlayerInput[Joueur], Entree.PreferredInputMethod = input_method.KeyboardAndMouse):
            B := button{Slot := button_slot{Widget := Image(Vue, Teinte), HorizontalAlignment := horizontal_alignment.Fill, VerticalAlignment := vertical_alignment.Fill}}
            Mot := survol_nom{Menu := Self, Nom := Nom, X := X + Cote * 0.5, Y := Y, Rangee := Rangee}
            B.HighlightEvent().Subscribe(Mot.Quand)
            B.UnhighlightEvent().Subscribe(Mot.Fini)
            Poser(B, X, Y, Cote, Cote, 5)
        else:
            Poser(Image(Vue, Teinte), X, Y, Cote, Cote, 3)

    # Une case vide du coffre ou du sac : on peut y lâcher un objet.
    CaseVide(Cote:action_menu, X:float, Y:float, Largeur:float, Hauteur:float):canvas_slot =
        B := button{Slot := button_slot{Widget := Image(Icones.T_h_case, NamedColors.White), HorizontalAlignment := horizontal_alignment.Fill, VerticalAlignment := vertical_alignment.Fill}}
        B.HighlightEvent().Subscribe(survol{Menu := Self, Action := Cote, Id := ""}.Quand)
        Poser(B, X, Y, Largeur, Hauteur, 1)

    # F au clavier, Y ou triangle à la manette : change de côté l'objet qu'on regarde.
    Transferer():void =
        if (Survole <> ""):
            case (Geste2):
                action_menu.Deposer => Jeu.Deposer(Joueur, Survole)
                action_menu.Retirer => Jeu.Retirer(Joueur, Survole)
                _ => Jeu.Arsenal().Basculer(Joueur, Survole)

    Ouvrir(Laquelle:page_menu):void =
        Sac := LireSauvegarde(Joueur)
        set Page = Laquelle
        # Les technologies s'ouvrent sur le niveau du joueur, avec celui d'avant au-dessus.
        set Numero = if (Laquelle = page_menu.Technologies) then PremierPossible(NiveauDe(Sac.Xp) - 1) else 1
        Dessiner()

    # Les touches de menu de Fortnite (Échap, I) ne sont branchées que pendant qu'un menu est ouvert.
    var Branche:logic = false
    Brancher(Oui:logic):void =
        if (Entree := GetPlayerInput[Joueur]):
            if (Oui?, not Branche?):
                Entree.AddInputMapping(MenuNavigationMapping)
                Entree.AddInputMapping(InventoryMenuMapping)
            else if (not Oui?, Branche?):
                Entree.RemoveInputMapping(MenuNavigationMapping)
                Entree.RemoveInputMapping(InventoryMenuMapping)
        set Branche = Oui

    Fermer():void =
        Enlever()
        Brancher(false)
        Ecouter(false)
        Jeu.CacherEcran(Joueur, false)

    Enlever():void =
        if (Ancien := Affiche?, Interface := GetPlayerUI[Joueur]):
            Interface.RemoveWidget(Ancien)
        set Affiche = false

    Dessiner():void =
        Ancien := Affiche
        Brancher(true)
        Jeu.CacherEcran(Joueur, true)
        Ecouter(if (Page = page_menu.Coffre) then true else false)
        if (Interface := GetPlayerUI[Joueur]):
            Nouveau := case (Page):
                page_menu.Technologies => PageTechnologies()
                page_menu.Fabrication => PageFabrication()
                page_menu.Construction => PageConstruction()
                page_menu.Broyeur => PageBroyeur()
                page_menu.Sac => PageSac()
                page_menu.Garage => PageGarage()
                page_menu.Voyage => PageVoyage()
                page_menu.Marchand => PageMarchand()
                page_menu.Carte => PageCarte()
                page_menu.Coffre => PageCoffre()
                page_menu.Recherche => PageRecherche()
                page_menu.Machine => PageMachine()
            set Affiche = option{Nouveau}
            set ToileVue = option{Nouveau}
            set Fantome = false
            set Dessin += 1
            set Bulle = false
            Interface.AddWidget(Nouveau, player_ui_slot{ZOrder := 10, InputMode := ui_input_mode.All})
            # L'ancienne page ne part qu'une fois la nouvelle à l'écran, sinon le menu clignote à chaque clic.
            if (Vieille := Ancien?):
                spawn { Remplacer(Vieille) }
            if (Page = page_menu.Carte):
                spawn { SuivreCarte(Nouveau) }

    Remplacer(Vieille:widget)<suspends>:void =
        Sleep(0.25)
        if (Interface := GetPlayerUI[Joueur]):
            Interface.RemoveWidget(Vieille)

    # ---------- Technologies ----------

    # L'écran des technologies, à la façon de Palworld : une rangée par niveau, le niveau à gauche, une carte par
    # technologie avec son prix en points dans le coin, la technologie spéciale dans une colonne violette à droite,
    # et les points qu'il reste en bas à gauche.
    PageTechnologies():canvas =
        Sac := LireSauvegarde(Joueur)
        Niveau := NiveauDe(Sac.Xp)
        Points := PointsRestants(Sac)
        Speciaux := SpeciauxRestants(Sac)
        set Numero = PremierPossible(Numero)
        set Cible = Numero
        Titre := TexteDe(TexteDesNiveaux(Niveau), 20.0, MakeColorFromSRGBValues(190, 198, 208))
        Chercher := Bouton("Rechercher", "bleu", true, ?Petit := false)
        Chercher.OnClick().Subscribe(clic{Menu := Self, Action := action_menu.VersRecherche, Id := ""}.Quand)
        var Cases:[]canvas_slot = Onglets() + array:
            Poser(Image(Icones.T_h_panneau, NamedColors.White), -640.0, -446.0, 1280.0, 892.0, 0)
            Poser(color_block{DefaultColor := CouleurTechno(), DefaultOpacity := 1.0}, -637.0, -334.0, 1274.0, 4.0, 1)
            Poser(Texte("Technologies", 40.0), -590.0, -420.0, 600.0, 56.0, 2)
            Poser(Titre, -590.0, -368.0, 980.0, 32.0, 2)
            Poser(TexteDe("Technologie spéciale", 18.0, CouleurSpeciale()), 362.0, -366.0, 190.0, 28.0, 2)
            Poser(Chercher, 330.0, -424.0, 280.0, 52.0, 3)
        set LignesTechnos = array{}
        for (R := 0..NiveauxParEcran - 1):
            Rangee := LigneTechno(Numero + R, Sac, Niveau, Points, Speciaux)
            set LignesTechnos += array{Rangee}
            set Cases += array{Poser(Rangee, -620.0, -322.0 + 162.0 * R, 1240.0, 152.0, 2)}
        # En bas à gauche : ce qu'il reste à dépenser.
        set Cases += array:
            Poser(color_block{DefaultColor := CouleurTechno(), DefaultOpacity := 1.0}, -606.0, 338.0, 22.0, 22.0, 2)
            Poser(Texte("Points de technologie", 20.0), -574.0, 334.0, 250.0, 30.0, 2)
            Poser(TexteDe("{Points}", 28.0, MakeColorFromSRGBValues(120, 230, 235)), -318.0, 328.0, 90.0, 38.0, 2)
            Poser(color_block{DefaultColor := CouleurSpeciale(), DefaultOpacity := 1.0}, -606.0, 374.0, 22.0, 22.0, 2)
            Poser(Texte("Points spéciaux", 20.0), -574.0, 370.0, 250.0, 30.0, 2)
            Poser(TexteDe("{Speciaux}", 28.0, MakeColorFromSRGBValues(200, 150, 255)), -318.0, 364.0, 90.0, 38.0, 2)
        set Cases += ColonneDeDefilement()
        F := Bouton(AvecTouche("Fermer", "Échap"), "jaune", true, ?Petit := false)
        # Échap ferme le menu.
        set F.TriggeringInputAction = option{Back}
        F.OnClick().Subscribe(clic{Menu := Self, Action := action_menu.Fermer, Id := ""}.Quand)
        set Cases += array:
            Poser(F, 350.0, 335.0, 250.0, 66.0, 3)
        Toile := canvas{Slots := Cases}
        set ToileTechnos = option{Toile}
        set TexteTechnos = option{Titre}
        Toile

    # Le plus haut niveau qu'on peut mettre en haut de l'écran sans laisser de vide en bas.
    PremierPossible(Niveau:int)<transacts>:int = Max(1, Min(Niveau, NiveauMax - NiveauxParEcran + 1))

    TexteDesNiveaux(Niveau:int):string =
        "Niveaux {Numero} à {Numero + NiveauxParEcran - 1}. Tu es niveau {Niveau}. Fais défiler avec les flèches de droite."

    # Une rangée : le niveau, ses cinq technologies, et la spéciale dans la colonne violette.
    LigneTechno(L:int, Sac:sauvegarde_joueur, Niveau:int, Points:int, Speciaux:int):canvas =
        # Tout se compte depuis le milieu de la rangée.
        Haut := -76.0
        Ouvert := if (L <= Niveau) then true else false
        Encre := if (Ouvert?) then NamedColors.White else MakeColorFromSRGBValues(150, 160, 180)
        var Cases:[]canvas_slot = array:
            Poser(Image(Icones.T_h_p_ecusson, if (Ouvert?) then NamedColors.White else MakeColorFromSRGBValues(100, 110, 132)), -622.0, -47.0, 94.0, 94.0, 1)
            Poser(TexteAligne("{L}", 32.0, Encre, text_justification.Center), -622.0, -22.0, 94.0, 46.0, 2)
            Poser(color_block{DefaultColor := CouleurSpeciale(), DefaultOpacity := 0.35}, 358.0, Haut, 186.0, 152.0, 1)
        var Rang:int = 0
        for (T : ToutesTechnos, T.Niveau = L):
            if (T.Special?):
                set Cases += Carte(T, Sac, Niveau, Speciaux, 362.0, Haut + 4.0, 178.0, 144.0, ?Rangee := L)
            else if (Rang < 5):
                set Cases += Carte(T, Sac, Niveau, Points, -524.0 + 176.0 * Rang, Haut, 170.0, 152.0, ?Rangee := L)
                set Rang += 1
        canvas{Slots := Cases}

    # ---------- L'état d'une machine, d'une tourelle, d'un générateur ----------

    var Machine:?piece_vivante = false

    PageMachine():canvas =
        Vert := MakeColorFromSRGBValues(110, 230, 100)
        Rouge := MakeColorFromSRGBValues(255, 110, 100)
        Jaune := MakeColorFromSRGBValues(255, 225, 26)
        var Cases:[]canvas_slot = array{}
        if (P := Machine?, P.Debout?):
            Id := P.Donnee.Id
            Sac := Jeu.SacAuComplet(Joueur)
            set Cases = Entete(P.Genre.Nom, if (D := DescriptionDe[Id]) then Couper(D, 110, 1) else "", Jaune)
            set Cases += array{Poser(Image(Icones.T_h_large, NamedColors.White), -600.0, -300.0, 330.0, 330.0, 1)}
            if (Vue := Jeu.ImageDe[Id]):
                set Cases += array{Poser(Image(Vue, NamedColors.White), -555.0, -255.0, 240.0, 240.0, 2)}
            Besoin := CourantDe[Id] or 0
            Fait := Jeu.Combat().Produit
            Voulu := Jeu.Combat().Demande
            Alimente := if (Besoin >= 0 or Jeu.Combat().Allume?) then true else false
            var Lignes:[]tuple(string, color) = array{}
            var Etat:string = "EN MARCHE"
            var Teinte:color = Vert
            if (Besoin < 0):
                set Lignes += array{("Demande {-Besoin} de courant. Ta base en produit {Fait} pour {Voulu} demandés.", if (Alimente?) then NamedColors.White else Rouge)}
            if (Besoin > 0):
                set Lignes += array{("Donne jusqu'à {Besoin} de courant. Ta base en produit {Fait} pour {Voulu} demandés.", NamedColors.White)}
            Sortes := Jeu.MachinesDe(Id)
            if (M := Sortes[0]):
                Plein := M.Nombre * 30
                var Rythme:string = ""
                var Dedans:string = ""
                for (I -> S : Sortes):
                    set Rythme += "{if (I > 0) then ", " else ""}{S.Nombre} {NomObjet(S.Donne)}"
                    set Dedans += "{if (I > 0) then ", " else ""}{P.Stock * S.Nombre} {NomObjet(S.Donne)}"
                set Lignes += array:
                    ("Produit par minute : {Rythme}.", NamedColors.White)
                    ("Dans la machine : {Dedans} (pleine à {Plein} {NomObjet(M.Donne)}).", if (P.Stock >= 30) then Jaune else NamedColors.White)
                    (if (Jeu.Base().Nombre("tapis_roulant") > 0) then "Ton tapis roulant envoie tout au coffre, chaque minute." else "Avec un tapis roulant dans la base, tout part au coffre tout seul.", MakeColorFromSRGBValues(170, 190, 220))
                if (P.Stock >= 30):
                    set Etat = "PLEINE : récupère la production"
                    set Teinte = Jaune
                Prend := Bouton(if (Sortes.Length > 1) then "Tout récupérer" else "Récupérer {P.Stock * M.Nombre} {NomObjet(M.Donne)}", "vert", if (P.Stock > 0) then true else false)
                Prend.OnClick().Subscribe(clic{Menu := Self, Action := action_menu.Recuperer, Id := ""}.Quand)
                set Cases += array{Poser(Prend, -230.0, 200.0, 520.0, 66.0, 3)}
                if (Vue := Jeu.ImageDe[M.Donne]):
                    set Cases += array{Poser(Image(Vue, NamedColors.White), 310.0, 196.0, 74.0, 74.0, 3)}
            if (T := P.Tourelle?):
                ParMinute := if (N := Round[60.0 / Max(0.1, T.Delai)]) then N else 0
                Metres := if (N := Round[T.Portee / 100.0]) then N else 0
                Coup := if (N := Round[T.Degats]) then N else 0
                set Lignes += array{("{Coup} dégâts par tir, {ParMinute} tirs par minute, portée {Metres} m.", NamedColors.White)}
                if (Z := Jeu.Combat().PlusProcheZombie[P.Position, 1000000.0], Pres := Round[Distance(Z(1), P.Position) / 100.0]):
                    set Lignes += array{("Zombie le plus proche : à {Pres} m.", if (Pres <= Metres) then Vert else MakeColorFromSRGBValues(170, 190, 220))}
                    if (Pres > Metres):
                        set Etat = "EN ATTENTE : aucun zombie à portée"
                        set Teinte = Jaune
                else:
                    set Lignes += array{("Aucun zombie dans les environs.", MakeColorFromSRGBValues(170, 190, 220))}
                    set Etat = "EN ATTENTE : aucun zombie à portée"
                    set Teinte = Jaune
                if (T.Munition <> ""):
                    Reserve := Combien(Sac, T.Munition)
                    set Lignes += array:
                        ("Tirs chargés : {P.Balles}. Munition : {NomObjet(T.Munition)}, tu en as {Reserve}.", if (P.Balles > 0) then NamedColors.White else Rouge)
                        ("Elle se recharge seule dans ton coffre, puis dans ton sac.", MakeColorFromSRGBValues(170, 190, 220))
                    if (P.Balles <= 0):
                        set Etat = "À L'ARRÊT : plus de munitions"
                        set Teinte = Rouge
                    Charge := Bouton("Recharger", "bleu", if (Reserve > 0, P.Balles < 100) then true else false)
                    Charge.OnClick().Subscribe(clic{Menu := Self, Action := action_menu.Recharger, Id := ""}.Quand)
                    set Cases += array{Poser(Charge, -230.0, 200.0, 340.0, 66.0, 3)}
                else:
                    set Lignes += array{("Aucune munition : elle tire tant qu'elle marche.", MakeColorFromSRGBValues(170, 190, 220))}
            if (not Alimente?):
                set Etat = "À L'ARRÊT : pas assez de courant"
                set Teinte = Rouge
            set Cases += array{Poser(TexteAligne(Etat, 34.0, Teinte, text_justification.Left), -230.0, -296.0, 820.0, 50.0, 3)}
            for (I -> L : Lignes):
                set Cases += array{Poser(TexteAligne(L(0), 22.0, L(1), text_justification.Left), -230.0, -226.0 + 46.0 * I, 830.0, 40.0, 3)}
        else:
            set Cases = Entete("Machine", "Elle n'est plus là.", Jaune)
        set Cases += array{Poser(BoutonFermer(), 250.0, 335.0, 340.0, 66.0, 3)}
        canvas{Slots := Cases}

    # ---------- Rechercher ----------

    # Fortnite n'offre aucune zone de texte aux îles : on tape avec les lettres à l'écran, à la souris ou à la manette.
    PageRecherche():canvas =
        Sac := LireSauvegarde(Joueur)
        Niveau := NiveauDe(Sac.Xp)
        Points := PointsRestants(Sac)
        Speciaux := SpeciauxRestants(Sac)
        # D'abord les noms qui commencent par ces lettres, puis ceux qui les contiennent.
        Debuts := for (T : ToutesTechnos, Cherche <> "", T.Niveau > 0, Cle := CleDe[T.Id], Commence[Cle, Cherche, 0]) do T
        Dedans := for (T : ToutesTechnos, Cherche <> "", T.Niveau > 0, Cle := CleDe[T.Id], not Commence[Cle, Cherche, 0], Contient[Cle, Cherche]) do T
        Liste := Debuts + Dedans
        ParPage := 18
        Pages := if (P := Ceil[Liste.Length * 1.0 / 18.0]) then Max(1, P) else 1
        if (Numero > Pages) then set Numero = Pages
        if (Numero < 1) then set Numero = 1
        var Cases:[]canvas_slot = Entete("Rechercher : {Majuscules(Cherche)}_", if (Cherche = "") then "Clique les premières lettres d'un objet." else "{Liste.Length} trouvé{if (Liste.Length > 1) then "s" else ""}. Page {Numero} sur {Pages}.", CouleurTechno())
        for (I -> Lettre : Lettres, Colonne := Mod[I, 13], Rang := Quotient[I, 13]):
            Touche := button{Slot := button_slot{Widget := canvas{Slots := array{Coin(Image(Icones.T_h_touche_bleu, NamedColors.White), 0.0, 0.0, 72.0, 52.0, 1), Coin(TexteAligne(Lettre(1), 26.0, NamedColors.White, text_justification.Center), 0.0, 8.0, 72.0, 38.0, 2)}}, HorizontalAlignment := horizontal_alignment.Fill, VerticalAlignment := vertical_alignment.Fill}}
            Touche.OnClick().Subscribe(clic{Menu := Self, Action := action_menu.Taper, Id := Lettre(0)}.Quand)
            set Cases += array{Poser(Touche, -606.0 + 76.0 * Colonne, -320.0 + 56.0 * Rang, 72.0, 52.0, 3)}
        Corrige := Bouton("Effacer", "bleu", true, ?Petit := false)
        Corrige.OnClick().Subscribe(clic{Menu := Self, Action := action_menu.Effacer, Id := ""}.Quand)
        Vide := Bouton("Vider", "bleu", true, ?Petit := false)
        Vide.OnClick().Subscribe(clic{Menu := Self, Action := action_menu.Vider, Id := ""}.Quand)
        set Cases += array{Poser(Corrige, 390.0, -320.0, 220.0, 52.0, 3), Poser(Vide, 390.0, -264.0, 220.0, 52.0, 3)}
        for (I := 0..ParPage - 1, T := Liste[(Numero - 1) * ParPage + I], Colonne := Mod[I, 6], Rang := Quotient[I, 6]):
            set Cases += Carte(T, Sac, Niveau, if (T.Special?) then Speciaux else Points, -606.0 + 204.0 * Colonne, -198.0 + 174.0 * Rang, 196.0, 166.0)
        set Cases += Pied(if (Numero > 1) then true else false, if (Numero < Pages) then true else false, "Page précédente", "Page suivante")
        canvas{Slots := Cases}

    Lettres:[]tuple(string, string) = array{("a", "A"), ("b", "B"), ("c", "C"), ("d", "D"), ("e", "E"), ("f", "F"), ("g", "G"), ("h", "H"), ("i", "I"), ("j", "J"), ("k", "K"), ("l", "L"), ("m", "M"), ("n", "N"), ("o", "O"), ("p", "P"), ("q", "Q"), ("r", "R"), ("s", "S"), ("t", "T"), ("u", "U"), ("v", "V"), ("w", "W"), ("x", "X"), ("y", "Y"), ("z", "Z")}

    Majuscules(Mot:string):string =
        var Rendu:string = ""
        for (I -> C : Mot, Lettre : Lettres, Lettre(0)[0] = C):
            set Rendu += Lettre(1)
        Rendu

    Commence(Mot:string, Bout:string, Depuis:int)<transacts><decides>:void =
        Mot.Slice[Depuis, Depuis + Bout.Length] = Bout

    Contient(Mot:string, Bout:string)<transacts><decides>:void =
        Trouves := for (I := 1..Mot.Length - Bout.Length, Commence[Mot, Bout, I]) do 1
        Trouves.Length > 0

    # ---------- Défiler ----------

    # À droite de la liste : monter, descendre, et une case par dizaine de niveaux pour y sauter.
    # Verse n'a pas de zone défilante, et la molette n'arrive pas aux menus d'une île.
    ColonneDeDefilement():[]canvas_slot =
        set Reperes = array{}
        var Cases:[]canvas_slot = array:
            Poser(BoutonDefile("▲", 30.0, 80.0, option{PreviousPage}, saut{Menu := Self, Pas := -3}), 552.0, -322.0, 62.0, 80.0, 3)
            Poser(BoutonDefile("▼", 30.0, 80.0, option{NextPage}, saut{Menu := Self, Pas := 3}), 552.0, 236.0, 62.0, 80.0, 3)
        for (D := 0..7):
            Fond := color_block{DefaultColor := NamedColors.Gold, DefaultOpacity := if (DizaineVue() = D) then 1.0 else 0.0}
            set Reperes += array{Fond}
            Y := -236.0 + 58.5 * D
            set Cases += array:
                Poser(BoutonDefile("{if (D = 0) then 1 else D * 10}", 20.0, 54.0, false, saut{Menu := Self, Vers := if (D = 0) then 1 else D * 10}), 552.0, Y, 62.0, 54.0, 3)
                Poser(Fond, 546.0, Y, 5.0, 54.0, 4)
        Cases

    DizaineVue()<transacts>:int = if (Q := Quotient[Numero, 10]) then Q else 0

    BoutonDefile(Mot:string, Taille:float, Hauteur:float, Touche:?input_action(logic), Effet:saut):button =
        Dedans := array:
            Coin(Image(Icones.T_h_touche_bleu, NamedColors.White), 0.0, 0.0, 62.0, Hauteur, 1)
            Coin(TexteAligne(Mot, Taille, NamedColors.White, text_justification.Center), 0.0, Hauteur * 0.5 - Taille * 0.72, 62.0, Taille * 1.5, 2)
        B := button{Slot := button_slot{Widget := canvas{Slots := Dedans}, HorizontalAlignment := horizontal_alignment.Fill, VerticalAlignment := vertical_alignment.Fill}}
        if (Touche?):
            set B.TriggeringInputAction = Touche
        B.OnClick().Subscribe(Effet.Quand)
        B

    # La main va plus vite que l'écran : on retient où elle veut aller, et la liste la rejoint.
    Defiler(Vers:int):void =
        set Cible = PremierPossible(Vers)
        if (not EnDefil?):
            set EnDefil = true
            spawn { Rejoindre() }

    Rejoindre()<suspends>:void =
        loop:
            if (Numero = Cible or not Affiche? or Page <> page_menu.Technologies):
                break
            MontrerNiveaux(Cible)
            Sleep(0.06)
        set EnDefil = false

    MontrerNiveaux(Premier:int):void =
        if (Toile := ToileTechnos?):
            Sac := LireSauvegarde(Joueur)
            Niveau := NiveauDe(Sac.Xp)
            Points := PointsRestants(Sac)
            Speciaux := SpeciauxRestants(Sac)
            Ecart := Premier - Numero
            set Numero = Premier
            for (Ancienne : LignesTechnos):
                Toile.RemoveWidget(Ancienne)
            # Une rangée déjà dessinée change juste de place ; seules les nouvelles sont fabriquées.
            Suivantes := for (R := 0..NiveauxParEcran - 1):
                if (Deja := LignesTechnos[R + Ecart]) then Deja else LigneTechno(Premier + R, Sac, Niveau, Points, Speciaux)
            for (R -> Rangee : Suivantes):
                Toile.AddWidget(Poser(Rangee, -620.0, -322.0 + 162.0 * R, 1240.0, 152.0, 2))
            set LignesTechnos = Suivantes
            if (T := TexteTechnos?):
                T.SetText(TexteLibre(TexteDesNiveaux(Niveau)))
            for (D -> Repere : Reperes):
                Repere.SetOpacity(if (DizaineVue() = D) then 1.0 else 0.0)

    # Une carte : le nom, le prix en points dans le coin, ce qu'il faudra pour la fabriquer, et le bouton ou l'état.
    Carte(T:techno, Sac:sauvegarde_joueur, Niveau:int, Bourse:int, X:float, Y:float, Largeur:float, Hauteur:float, ?Rangee:int = 0):[]canvas_slot =
        Connue := if (Connait[Sac, T.Id]) then true else false
        Ouverte := if (T.Niveau <= Niveau, T.Pret?) then true else false
        Payable := if (Ouverte?, not Connue?, Bourse >= T.Points) then true else false
        # Turquoise : débloquée. Bord vert : tu peux la prendre. Sombre : pas encore ton niveau.
        Fond := if (Connue?) then Icones.T_h_basse_bleu else if (Payable?) then Icones.T_h_basse_vert else Icones.T_h_basse
        Encre := if (Connue? or Ouverte?) then NamedColors.White else MakeColorFromSRGBValues(128, 134, 144)
        Pastille := if (T.Special?) then CouleurSpeciale() else CouleurTechno()
        var Cases:[]canvas_slot = array:
            Poser(Image(Fond, if (Connue? or Ouverte?) then NamedColors.White else MakeColorFromSRGBValues(108, 118, 140)), X, Y, Largeur, Hauteur, 2)
            Poser(TexteAligne(Couper(T.Nom, 21, 2), 14.0, Encre, text_justification.Center), X + 4.0, Y + 68.0, Largeur - 8.0, 38.0, 3)
        # L'image de ce qu'on débloque, éteinte tant que le niveau n'y est pas.
        if (Vue := ImageTechno[T.Id]):
            set Cases += array{Poser(Image(Vue, if (Connue? or Ouverte?) then NamedColors.White else MakeColorFromSRGBValues(110, 116, 126)), X + 6.0, Y + 4.0, 64.0, 64.0, 3)}
        # Ce qu'il faudra pour le fabriquer, en petites images.
        # L'un sous l'autre, entre l'image et le prix ; un quatrième passe à droite, sous le prix.
        for (I -> C : T.Cout, I < 4):
            Ix := X + 74.0 + (if (I = 3) then 52.0 else 0.0)
            Iy := Y + (if (T.Cout.Length < 3) then 14.0 else 3.0) + 22.0 * (if (I = 3) then 2 else I)
            if (Vue := Jeu.ImagePour[Joueur, C.Id]):
                set Cases += array{PetiteImage(Vue, NomObjet(C.Id), Ix, Iy, 22.0, ?Teinte := if (Connue? or Ouverte?) then NamedColors.White else MakeColorFromSRGBValues(110, 116, 126), ?Rangee := Rangee)}
            set Cases += array{Poser(TexteAligne("{C.Nombre}", 13.0, Encre, text_justification.Left), Ix + 23.0, Iy + 2.0, 30.0, 18.0, 4)}
        # Le prix, dans le coin : une pastille de la couleur des points qu'il demande.
        if (not Connue?):
            set Cases += array:
                Poser(color_block{DefaultColor := Pastille, DefaultOpacity := if (Ouverte?) then 1.0 else 0.45}, X + Largeur - 40.0, Y + 6.0, 34.0, 30.0, 3)
                Poser(TexteDe("{T.Points}", 20.0, NamedColors.Black), X + Largeur - 30.0, Y + 8.0, 24.0, 26.0, 4)
        if (Payable?):
            # Un mot court : le texte des boutons est gros, "Débloquer" ne tient pas dans une carte.
            B := Bouton("Payer", "vert", true, ?Petit := true)
            B.OnClick().Subscribe(clic{Menu := Self, Action := action_menu.Debloquer, Id := T.Id}.Quand)
            set Cases += array{Poser(B, X + 6.0, Y + Hauteur - 46.0, Largeur - 12.0, 42.0, 4)}
        else:
            Etat := 
                if (Connue?) then "Débloqué"
                else if (not T.Pret?) then "Bientôt"
                else if (T.Niveau > Niveau) then "Au niveau {T.Niveau}"
                else "Il manque {T.Points - Bourse} point{if (T.Points - Bourse > 1) then "s" else ""}"
            Teinte := 
                if (Connue?) then MakeColorFromSRGBValues(120, 230, 235)
                else if (Ouverte?) then MakeColorFromSRGBValues(255, 150, 120)
                else MakeColorFromSRGBValues(128, 134, 144)
            set Cases += array{Poser(TexteDe(Etat, 16.0, Teinte), X + 10.0, Y + Hauteur - 34.0, Largeur - 16.0, 26.0, 3)}
        Cases

    # L'image d'une technologie. Une matière de construction montre son mur.
    ImageTechno(Id:string)<transacts><decides>:texture =
        Murs := for (M : Matieres, M.Techno = Id, Mur := M.Pieces[0]) do Mur
        if (Mur := Murs[0]) then Jeu.ImageDe[Mur] else if (Id = "pots_de_peinture") then Jeu.ImageDe["mur_peint_bleu"] else Jeu.ImagePour[Joueur, Id]

    # ---------- Fabrication ----------

    # Des cartes, quatre par rangée : l'image de l'objet, ce qu'il coûte en petites images (ce qu'on a sur ce qu'il faut,
    # en vert ou en rouge), et les boutons. Ce qu'on peut fabriquer tout de suite vient en premier.
    PageFabrication():canvas =
        Sac := Jeu.SacAuComplet(Joueur)
        Toutes := Jeu.RecettesConnues(Sac)
        Pretes := for (T : Toutes, Faisable[Sac, T]) do T
        Autres := for (T : Toutes, not Faisable[Sac, T]) do T
        Liste := Pretes + Autres
        ParPage := 8
        Pages := if (P := Ceil[Liste.Length * 1.0 / 8.0]) then Max(1, P) else 1
        if (Numero > Pages) then set Numero = Pages
        if (Numero < 1) then set Numero = 1
        var Cases:[]canvas_slot = Onglets() + array:
            Poser(Image(Icones.T_h_panneau, NamedColors.White), -640.0, -446.0, 1280.0, 892.0, 0)
            Poser(color_block{DefaultColor := MakeColorFromSRGBValues(110, 220, 120), DefaultOpacity := 1.0}, -637.0, -334.0, 1274.0, 4.0, 1)
            Poser(Texte("Fabriquer", 40.0), -590.0, -420.0, 500.0, 56.0, 2)
            Poser(TexteDe(if (Liste.Length = 0) then "Débloque d'abord une technologie avec tes points." else "{Pretes.Length} à fabriquer tout de suite, sur {Liste.Length} recettes. Page {Numero} sur {Pages}.", 20.0, MakeColorFromSRGBValues(190, 198, 208)), -590.0, -368.0, 1000.0, 30.0, 2)
        for (I := 0..ParPage - 1, T := Liste[(Numero - 1) * ParPage + I], Colonne := Mod[I, 4], Rang := Quotient[I, 4]):
            set Cases += CarteRecette(Sac, T, -590.0 + 297.0 * Colonne, -318.0 + 318.0 * Rang)
        if (Liste.Length = 0):
            Vers := Bouton("Voir les technos", "jaune", true, ?Petit := false)
            Vers.OnClick().Subscribe(clic{Menu := Self, Action := action_menu.VersTechnologies, Id := ""}.Quand)
            set Cases += array:
                Poser(TexteAligne("Rien à fabriquer pour l'instant", 32.0, NamedColors.White, text_justification.Center), -500.0, -110.0, 1000.0, 46.0, 2)
                Poser(TexteAligne("Chaque niveau donne des points. Dépense-les dans les technologies :\nce que tu débloques arrive ici, avec ce qu'il coûte.", 20.0, MakeColorFromSRGBValues(190, 198, 208), text_justification.Center), -500.0, -56.0, 1000.0, 60.0, 2)
                Poser(Vers, -240.0, 34.0, 480.0, 66.0, 3)
        set Cases += Pied(if (Numero > 1) then true else false, if (Numero < Pages) then true else false, "Page précédente", "Page suivante")
        canvas{Slots := Cases}

    # On a les matériaux, la station est là, et ce n'est pas un objet unique déjà fait.
    Faisable(Sac:sauvegarde_joueur, T:techno)<transacts><decides>:void =
        Payer[Sac.Objets, T.Cout]
        T.Station = "" or Jeu.Base().StationPrete[Joueur, T.Station]
        not (Jeu.UnSeul[T.Id], Combien(Sac, T.Id) > 0)

    CarteRecette(Sac:sauvegarde_joueur, T:techno, X:float, Y:float):[]canvas_slot =
        Vert := MakeColorFromSRGBValues(110, 220, 120)
        Rouge := MakeColorFromSRGBValues(255, 120, 110)
        Gris := MakeColorFromSRGBValues(150, 158, 170)
        Pret := if (Faisable[Sac, T]) then true else false
        StationLa := if (T.Station = "" or Jeu.Base().StationPrete[Joueur, T.Station]) then true else false
        DejaFait := if (Jeu.UnSeul[T.Id], Combien(Sac, T.Id) > 0) then true else false
        Etat := 
            if (DejaFait?) then "Déjà fabriqué"
            else if (not StationLa?) then (if (Jeu.Base().Nombre(T.Station) > 0) then "Trop loin : {NomObjet(T.Station)}" else "Il faut : {NomObjet(T.Station)}")
            else if (Pret?) then "Prêt"
            else "Il manque des matériaux"
        Creer := Bouton("Créer", "vert", Pret, ?Petit := true)
        Creer.SetEnabled(Pret)
        Creer.OnClick().Subscribe(clic{Menu := Self, Action := action_menu.Fabriquer, Id := T.Id}.Quand)
        var Cases:[]canvas_slot = array:
            Poser(Image(if (Pret?) then Icones.T_h_large_vert else Icones.T_h_large, NamedColors.White), X, Y, 289.0, 310.0, 1)
            Poser(TexteAligne(Couper("{T.Nom}{if (T.Quantite > 1) then " x{T.Quantite}" else ""}", 15, 2), 20.0, NamedColors.White, text_justification.Left), X + 112.0, Y + 12.0, 170.0, 54.0, 4)
            Poser(TexteAligne(Couper(Etat, 22, 2), 15.0, if (Pret?) then Vert else if (DejaFait?) then Gris else MakeColorFromSRGBValues(255, 190, 110), text_justification.Left), X + 112.0, Y + 66.0, 170.0, 40.0, 4)
            Poser(Creer, X + 10.0, Y + 212.0, if (Jeu.UnSeul[T.Id]) then 269.0 else 150.0, 44.0, 5)
        if (not Jeu.UnSeul[T.Id]):
            Tout := Bouton("Max", "bleu", Pret, ?Petit := true)
            Tout.SetEnabled(Pret)
            Tout.OnClick().Subscribe(clic{Menu := Self, Action := action_menu.FabriquerMax, Id := T.Id}.Quand)
            set Cases += array:
                Poser(Tout, X + 166.0, Y + 212.0, 113.0, 44.0, 5)
                Poser(TexteAligne("x{Combien(Sac, T.Id)}", 18.0, NamedColors.White, text_justification.Right), X + 12.0, Y + 82.0, 94.0, 24.0, 5)
        # Une chaîne peut refaire l'objet toute seule, chaque minute.
        if (not Jeu.UnSeul[T.Id], Boucles[T.Station], Jeu.Base().Nombre(T.Station) > 0):
            EnBoucle := if (Jeu.Dans[Sac.EnBoucle, T.Id]) then true else false
            Auto := Bouton(if (EnBoucle?) then "Arrêt" else "Auto", "bleu", true, ?Petit := true)
            Auto.OnClick().Subscribe(clic{Menu := Self, Action := action_menu.Boucle, Id := T.Id}.Quand)
            set Cases += array:
                Poser(Auto, X + 10.0, Y + 260.0, 150.0, 42.0, 5)
                Poser(TexteAligne(if (EnBoucle?) then "se refait seul" else "chaque minute", 14.0, if (EnBoucle?) then Vert else Gris, text_justification.Left), X + 168.0, Y + 271.0, 112.0, 20.0, 4)
        if (Vue := Jeu.ImagePour[Joueur, T.Id]):
            set Cases += array{Poser(Image(Vue, NamedColors.White), X + 12.0, Y + 12.0, 94.0, 94.0, 3)}
        else:
            set Cases += array:
                Poser(color_block{DefaultColor := Gris, DefaultOpacity := 0.22}, X + 12.0, Y + 12.0, 94.0, 94.0, 3)
                Poser(TexteAligne(if (L := T.Nom.Slice[0, 1]) then L else "?", 52.0, Gris, text_justification.Center), X + 12.0, Y + 24.0, 94.0, 70.0, 4)
        # Ce que ça coûte : jusqu'à six matériaux, trois par rangée.
        for (I -> C : T.Cout, I < 6, Colonne := Mod[I, 3], Rang := Quotient[I, 3]):
            Ix := X + 9.0 + 89.0 * Colonne
            Iy := Y + 116.0 + 46.0 * Rang
            Ai := Combien(Sac, C.Id)
            if (Vue := Jeu.ImagePour[Joueur, C.Id]):
                set Cases += array{PetiteImage(Vue, NomObjet(C.Id), Ix, Iy, 38.0)}
            else:
                set Cases += array{Poser(TexteAligne(if (L := NomObjet(C.Id).Slice[0, 2]) then L else "?", 16.0, Gris, text_justification.Center), Ix, Iy + 8.0, 38.0, 22.0, 3)}
            set Cases += array{Poser(TexteAligne(Prix(Ai, C.Nombre), 16.0, if (Ai >= C.Nombre) then Vert else Rouge, text_justification.Left), Ix + 39.0, Iy + 8.0, 52.0, 24.0, 4)}
        Cases

    # ---------- Construction ----------

    # Des cartes, cinq par rangée : la photo du modèle, ce qu'il coûte en petites images, combien on en a posé.
    # La première carte sert à démonter.
    PageConstruction():canvas =
        Sac := Jeu.SacAuComplet(Joueur)
        Toutes := Jeu.PiecesConnues(Sac)
        # À gauche les rayons où l'on sait faire quelque chose : les matières, puis le reste.
        Noms := for (M : Matieres) do M.Nom
        Rayons := for (N : Noms + array{"Stations", "Machines", "Rangement", "Défense", "Courant", "Confort", "Déco"}, Quelques := (for (G : Toutes, RayonDUne(G) = N) do 1), Quelques.Length > 0) do N
        if (not Jeu.Dans[Rayons, Rayon]):
            set Rayon = if (R := Rayons[0]) then R else ""
        Liste := for (G : Toutes, RayonDUne(G) = Rayon) do G
        ParPage := 8
        Pages := if (P := Ceil[Liste.Length * 1.0 / 8.0]) then Max(1, P) else 1
        if (Numero > Pages) then set Numero = Pages
        if (Numero < 1) then set Numero = 1
        Orange := MakeColorFromSRGBValues(255, 170, 60)
        var Cases:[]canvas_slot = Entete("Construire", if (Rayon = "") then "Débloque d'abord un établi ou la construction en bois." else "Choisis, puis vise l'endroit dans ta base.{if (Pages > 1) then " Page {Numero} sur {Pages}." else ""}", Orange)
        for (I -> N : Rayons):
            set Cases += array{Poser(BoutonRayon(N, if (N = Rayon) then NamedColors.White else MakeColorFromSRGBValues(176, 186, 198), if (N = Rayon) then true else false, clic{Menu := Self, Action := action_menu.Rayon, Id := N}), -606.0, -318.0 + (if (Rayons.Length > 11) then 54.0 else 58.0) * I, 184.0, (if (Rayons.Length > 11) then 50.0 else 54.0), 3)}
        # Démonter : toujours tout en bas de la colonne.
        set Cases += array{Poser(BoutonRayon("Démonter", MakeColorFromSRGBValues(255, 120, 110), false, clic{Menu := Self, Action := action_menu.Construire, Id := ""}), -606.0, 342.0, 184.0, 54.0, 3)}
        for (I := 0..ParPage - 1, G := Liste[(Numero - 1) * ParPage + I], Colonne := Mod[I, 4], Etage := Quotient[I, 4]):
            set Cases += CartePiece(Sac, G, -408.0 + 255.0 * Colonne, -318.0 + 318.0 * Etage)
        if (Pages > 1):
            A := Bouton("Précédent", "bleu", if (Numero > 1) then true else false, ?Petit := false)
            A.SetEnabled(if (Numero > 1) then true else false)
            A.OnClick().Subscribe(clic{Menu := Self, Action := action_menu.Precedent, Id := ""}.Quand)
            S := Bouton("Suivant", "bleu", if (Numero < Pages) then true else false, ?Petit := false)
            S.SetEnabled(if (Numero < Pages) then true else false)
            S.OnClick().Subscribe(clic{Menu := Self, Action := action_menu.Suivant, Id := ""}.Quand)
            set Cases += array{Poser(A, -408.0, 335.0, 290.0, 66.0, 3), Poser(S, -100.0, 335.0, 290.0, 66.0, 3)}
        set Cases += array{Poser(BoutonFermer(), 250.0, 335.0, 340.0, 66.0, 3)}
        canvas{Slots := Cases}

    RayonDUne(G:genre_piece)<transacts>:string =
        Matiere := for (M : Matieres, Jeu.Dans[M.Pieces, G.Id]) do M.Nom
        if (M := Matiere[0]) then M else if (R := RayonDe[G.Techno]) then R else "Confort"

    BoutonRayon(Nom:string, Encre:color, Ouvert:logic, Effet:clic):button =
        Murs := for (M : Matieres, M.Nom = Nom, Mur := M.Pieces[0], T := Jeu.ImageDe[Mur]) do T
        Vue := 
            if (T := Murs[0]) then T
            else:
                case (Nom):
                    "Stations" => Icones.T_h_p_stations
                    "Machines" => Icones.T_h_p_machines
                    "Rangement" => Icones.T_h_p_rangement
                    "Défense" => Icones.T_h_p_defense
                    "Courant" => Icones.T_h_p_courant
                    "Démonter" => Icones.T_h_p_demonter
                    "Déco" => Icones.T_h_p_drapeau
                    _ => Icones.T_h_p_confort
        Dedans := array:
            Coin(Image(if (Ouvert?) then Icones.T_h_bouton_jaune else Icones.T_h_bouton_bleu, NamedColors.White), 0.0, 0.0, 184.0, 54.0, 1)
            Coin(Image(Vue, NamedColors.White), 14.0, 6.0, 42.0, 42.0, 3)
            Coin(TexteAligne(Nom, 19.0, if (Ouvert?) then MakeColorFromSRGBValues(16, 26, 48) else Encre, text_justification.Left), 62.0, 14.0, 118.0, 30.0, 3)
        B := button{Slot := button_slot{Widget := canvas{Slots := Dedans}, HorizontalAlignment := horizontal_alignment.Fill, VerticalAlignment := vertical_alignment.Fill}}
        B.OnClick().Subscribe(Effet.Quand)
        B

    CartePiece(Sac:sauvegarde_joueur, G:genre_piece, X:float, Y:float):[]canvas_slot =
        Vert := MakeColorFromSRGBValues(110, 220, 120)
        Rouge := MakeColorFromSRGBValues(255, 120, 110)
        Gris := MakeColorFromSRGBValues(150, 158, 170)
        Cout := CoutDe(G)
        Reserve := Combien(Sac, G.Id)
        Posees := Jeu.Base().Nombre(G.Id)
        Assez := if (Reserve > 0 or Payer[Sac.Objets, Cout]) then true else false
        Trop := if (Posees >= G.Maxi) then true else false
        Possible := if (Assez?, not Trop?) then true else false
        B := Bouton("Poser", "vert", Possible, ?Petit := true)
        B.SetEnabled(Possible)
        B.OnClick().Subscribe(clic{Menu := Self, Action := action_menu.Construire, Id := G.Id}.Quand)
        Etat := if (Trop?) then "{G.Maxi} au maximum" else if (Reserve > 0) then "{Reserve} en réserve" else if (G.Maxi < 50) then "{Posees} sur {G.Maxi}" else if (Posees > 0) then "{Posees} posé{if (Posees > 1) then "s" else ""}" else ""
        var Cases:[]canvas_slot = array:
            Poser(Image(if (Possible?) then Icones.T_h_carte_vert else Icones.T_h_carte, NamedColors.White), X, Y, 229.0, 310.0, 1)
            Poser(TexteAligne(Couper(G.Nom, 19, 2), 18.0, NamedColors.White, text_justification.Center), X + 8.0, Y + 120.0, 213.0, 46.0, 4)
            Poser(TexteAligne(Etat, 14.0, if (Trop?) then Rouge else Gris, text_justification.Center), X + 8.0, Y + 234.0, 213.0, 20.0, 4)
            Poser(B, X + 8.0, Y + 256.0, 213.0, 42.0, 5)
        if (Vue := Jeu.ImagePour[Joueur, G.Id]):
            set Cases += array{Poser(Image(Vue, NamedColors.White), X + 62.0, Y + 14.0, 104.0, 104.0, 3)}
        else:
            set Cases += array{Poser(TexteAligne(if (L := G.Nom.Slice[0, 1]) then L else "?", 60.0, Gris, text_justification.Center), X + 59.0, Y + 22.0, 110.0, 80.0, 4)}
        # Ce que ça coûte, sauf si on en a déjà en réserve.
        if (Reserve <= 0):
            for (I -> C : Cout, I < 6, Colonne := Mod[I, 3], Etage := Quotient[I, 3]):
                Ix := X + 8.0 + 72.0 * Colonne
                Iy := Y + 166.0 + 34.0 * Etage
                Ai := Combien(Sac, C.Id)
                if (Vue := Jeu.ImagePour[Joueur, C.Id]):
                    set Cases += array{PetiteImage(Vue, NomObjet(C.Id), Ix, Iy, 30.0)}
                else:
                    set Cases += array{Poser(TexteAligne(if (L := NomObjet(C.Id).Slice[0, 2]) then L else "?", 14.0, Gris, text_justification.Center), Ix, Iy + 5.0, 30.0, 20.0, 3)}
                set Cases += array{Poser(TexteAligne(Prix(Ai, C.Nombre), 13.0, if (Ai >= C.Nombre) then Vert else Rouge, text_justification.Left), Ix + 31.0, Iy + 6.0, 42.0, 22.0, 4)}
        Cases

    NombreDePages(Lignes:int)<transacts>:int =
        if (P := Ceil[Lignes * 1.0 / (LignesParPage * 1.0)]) then P else 1

    # ---------- Cartes avec un prix ----------

    # L'image, le nom, un détail, un prix annoncé par un mot (« Prix : », « Par sortie : ») et jusqu'à trois boutons.
    CarteAvecPrix(Sac:sauvegarde_joueur, Id:string, Titre:string, Detail:string, TitreCout:string, Cout:[]ingredient, Boutons:[]tuple(string, logic, clic), X:float, Y:float):[]canvas_slot =
        Vert := MakeColorFromSRGBValues(110, 220, 120)
        Rouge := MakeColorFromSRGBValues(255, 120, 110)
        Gris := MakeColorFromSRGBValues(150, 158, 170)
        DansBarre := if (Jeu.Dans[Sac.Equipement, Id]) then true else false
        var Cases:[]canvas_slot = array:
            Poser(Image(if (DansBarre?) then Icones.T_h_large_bleu else Icones.T_h_large, NamedColors.White), X, Y, 289.0, 310.0, 1)
            Poser(TexteAligne(Couper(Titre, 15, 2), 20.0, NamedColors.White, text_justification.Left), X + 112.0, Y + 12.0, 170.0, 54.0, 4)
            Poser(TexteAligne(Couper(Detail, 22, 2), 14.0, Gris, text_justification.Left), X + 112.0, Y + 66.0, 170.0, 40.0, 4)
        if (Vue := Jeu.ImagePour[Joueur, Id]):
            set Cases += array{Poser(Image(Vue, NamedColors.White), X + 12.0, Y + 12.0, 94.0, 94.0, 3)}
        else:
            set Cases += array:
                Poser(color_block{DefaultColor := Gris, DefaultOpacity := 0.22}, X + 12.0, Y + 12.0, 94.0, 94.0, 3)
                Poser(TexteAligne(if (L := NomObjet(Id).Slice[0, 1]) then L else "?", 52.0, Gris, text_justification.Center), X + 12.0, Y + 24.0, 94.0, 70.0, 4)
        # Le prix de la forge : « +1 » puis ce qu'il faut.
        if (Cout.Length > 0):
            set Cases += array{Poser(TexteAligne(TitreCout, 14.0, Gris, text_justification.Left), X + 12.0, Y + 112.0, 200.0, 20.0, 4)}
            for (I -> C : Cout, I < 6, Colonne := Mod[I, 3], Etage := Quotient[I, 3]):
                Ix := X + 9.0 + 89.0 * Colonne
                Iy := Y + 134.0 + 36.0 * Etage
                Ai := Combien(Sac, C.Id)
                if (Vue := Jeu.ImagePour[Joueur, C.Id]):
                    set Cases += array{PetiteImage(Vue, NomObjet(C.Id), Ix, Iy, 32.0)}
                else:
                    set Cases += array{Poser(TexteAligne(if (L := NomObjet(C.Id).Slice[0, 2]) then L else "?", 14.0, Gris, text_justification.Center), Ix, Iy + 6.0, 32.0, 20.0, 3)}
                set Cases += array{Poser(TexteAligne(Prix(Ai, C.Nombre), 15.0, if (Ai >= C.Nombre) then Vert else Rouge, text_justification.Left), Ix + 34.0, Iy + 6.0, 55.0, 22.0, 4)}
        # Le premier bouton sur toute la largeur, les deux suivants côte à côte dessous.
        for (I -> D : Boutons, I < 3):
            B := Bouton(D(0), "bleu", D(1), ?Petit := true)
            B.SetEnabled(D(1))
            B.OnClick().Subscribe(D(2).Quand)
            Seul := if (Boutons.Length = 2) then true else false
            # Un bouton plus étroit que son mot ne le montre plus : le petit « +1 » à gauche, le mot long à droite.
            if (I = 0):
                set Cases += array{Poser(B, X + 10.0, Y + 212.0, 269.0, 42.0, 5)}
            else if (I = 1):
                set Cases += array{Poser(B, X + 10.0, Y + 260.0, if (Seul?) then 269.0 else 96.0, 42.0, 5)}
            else:
                set Cases += array{Poser(B, X + 109.0, Y + 260.0, 170.0, 42.0, 5)}
        Cases

    # ---------- Inventaire ----------

    # Un seul inventaire, façon Palworld : à gauche la barre Fortnite (touches 1 à 5), au milieu le sac, à droite l'objet
    # choisi avec tout ce qu'on peut en faire. On clique une image pour la choisir ; on la reclique pour la passer
    # du sac à la barre, ou de la barre au sac.
    var Choisi:string = ""

    ListeDe(Sac:sauvegarde_joueur):[]string =
        Sorte := for (Id : ArmesPortees + (for (A : ArmesNouvelles) do A.Id), Combien(Sac, Id) > 0, not Jeu.Dans[Sac.Equipement, Id]) do Id
        Autres := for:
            Id : (for (A : ArmesDeJet + JetsNouveaux) do A.Id) + (for (P : Prises) do P.Id) + array{"antidote", "gourde"} + Fleches4 + array{"effet_feu", "effet_electricite", "effet_acide", "effet_froid"} + array{"jumelles", "drone_eclaireur", "detecteur_de_metaux", "scanner", "cape_optique"} + (for (M : Munitions) do M.Recette.Id) + Bruts + Composants
            Id <> "piece"
            Combien(Sac, Id) > 0
            not Jeu.Dans[Sac.Equipement, Id]
        do Id
        SansDouble(Sorte + Autres)

    PageSac():canvas =
        Sac := LireSauvegarde(Joueur)
        # Une seule page : neuf cases sur sept.
        Liste := ListeDe(Sac)
        ParPage := 63
        Contenance := Jeu.Capacite(Sac)
        Places := Emplacements(Sac)
        # Il y a toujours quelque chose de choisi, pour que la fiche de droite serve d'exemple.
        if (Choisi = "" or Combien(Sac, Choisi) <= 0):
            set Choisi = if (Id := Sac.Equipement[0]) then Id else if (Id := Liste[0]) then Id else ""
        var Cases:[]canvas_slot = Entete("Inventaire", "{Contenance} de chaque matériau au maximum. Clique un objet pour voir ce qu'il fait, reclique pour le changer de côté.", NamedColors.Gold) + array:
            Poser(Image(if (T := IconeDe["piece"]) then T else Icones.T_pastille, if (IconeDe["piece"]) then NamedColors.White else NamedColors.Gold), 380.0, -424.0, 48.0, 48.0, 2)
            Poser(TexteDe("{Combien(Sac, "piece")}", 32.0, NamedColors.Gold), 436.0, -422.0, 170.0, 44.0, 2)
            Poser(TexteDe("BARRE", 18.0, NamedColors.Gold), -598.0, -322.0, 150.0, 26.0, 2)
            Poser(TexteDe("SAC", 18.0, NamedColors.Gold), -468.0, -322.0, 200.0, 26.0, 2)
        for (I := 0..4):
            Y := -294.0 + 122.0 * I
            if (Id := Sac.Equipement[I]):
                set Cases += CaseCliquable(Sac, Id, Contenance, -598.0, Y, 114.0, 116.0, " ")
            else:
                Ferme := if (I >= Places) then true else false
                set Cases += array:
                    Poser(Image(if (Ferme?) then Icones.T_h_case_fermee else Icones.T_h_case, NamedColors.White), -598.0, Y, 114.0, 116.0, 1)
                    Poser(TexteAligne(if (Ferme?) then "Étui\nen plus" else "Libre", if (Ferme?) then 14.0 else 16.0, MakeColorFromSRGBValues(100, 108, 120), text_justification.Center), -594.0, Y + 40.0, 106.0, 44.0, 2)
        for (I := 0..ParPage - 1, Colonne := Mod[I, 9], Rang := Quotient[I, 9]):
            X := -468.0 + 82.6 * Colonne
            Y := -294.0 + 87.0 * Rang
            if (Id := Liste[I]):
                set Cases += CaseCliquable(Sac, Id, Contenance, X, Y, 78.0, 83.0, "")
            else:
                set Cases += array{Poser(Image(Icones.T_h_case, NamedColors.White), X, Y, 78.0, 83.0, 1)}
        set Cases += Fiche(Sac, Places)
        set Cases += array{Poser(BoutonTransferer(), -160.0, 335.0, 390.0, 66.0, 3), Poser(BoutonFermer(), 250.0, 335.0, 340.0, 66.0, 3)}
        canvas{Slots := Cases}

    SansDouble(Liste:[]string):[]string =
        var Vus:[string]logic = map{}
        for (Id : Liste, not Vus[Id]?, set Vus[Id] = true) do Id

    # Toute la case est un bouton : l'image, le nom et le nombre.
    CaseCliquable(Sac:sauvegarde_joueur, Id:string, Contenance:int, X:float, Y:float, Largeur:float, Hauteur:float, Touche:string, ?Action:action_menu = action_menu.Choisir, ?Place:int = -1):[]canvas_slot =
        Nombre := Combien(Sac, Id)
        Matiere := if (Jeu.Dans[Bruts, Id] or Jeu.Dans[Composants, Id]) then true else false
        Teinte := CouleurRarete(if (Matiere?) then RareteDe(Id) else 0)
        Plein := if (Matiere?, Nombre >= Contenance) then true else false
        # Une petite case ne montre que l'image et le nombre : le nom est dans la fiche.
        Petite := if (Largeur < 100.0) then true else false
        Cote := if (Petite?) then Largeur - 24.0 else 72.0
        LeChoisi := if (Choisi = Id, Action = action_menu.Choisir) then true else false
        var Dedans:[]canvas_slot = array:
            Coin(Image(if (LeChoisi?) then Icones.T_h_case_choisie else Icones.T_h_case, NamedColors.White), 0.0, 0.0, Largeur, Hauteur, 1)
            Coin(Image(Icones.T_h_bord, if (LeChoisi?) then NamedColors.Gold else if (Touche <> "") then NamedColors.White else Teinte), 0.0, 0.0, Largeur, Hauteur, 2)
            Coin(TexteAligne(if (Petite?) then "" else Couper(NomForge(Sac, Id, NomObjet(Id)), 18, 2), 11.0, MakeColorFromSRGBValues(214, 220, 228), text_justification.Center), 3.0, Hauteur - 34.0, Largeur - 6.0, 30.0, 4)
        if (T := Jeu.ImagePour[Joueur, Id]):
            set Dedans += array{Coin(Image(T, NamedColors.White), (Largeur - Cote) * 0.5, if (Petite?) then 5.0 else 8.0, Cote, Cote, 3)}
        else:
            set Dedans += array{Coin(TexteAligne(if (L := NomObjet(Id).Slice[0, 1]) then L else "?", if (Petite?) then 28.0 else 40.0, Teinte, text_justification.Center), 4.0, if (Petite?) then 14.0 else 22.0, Largeur - 8.0, 56.0, 3)}
        if (Nombre > 1 or Matiere?):
            set Dedans += array{Coin(TexteAligne("{Nombre}", if (Petite?) then 15.0 else 19.0, if (Plein?) then NamedColors.Gold else NamedColors.White, text_justification.Right), 6.0, Hauteur - (if (Petite?) then 25.0 else 60.0), Largeur - 14.0, 26.0, 5)}
        if (Touche <> ""):
            set Dedans += array{Coin(TexteAligne(Touche, 16.0, NamedColors.Gold, text_justification.Left), 9.0, 5.0, 24.0, 22.0, 5)}
        B := button{Slot := button_slot{Widget := canvas{Slots := Dedans}, HorizontalAlignment := horizontal_alignment.Fill, VerticalAlignment := vertical_alignment.Fill}}
        B.OnClick().Subscribe(clic{Menu := Self, Action := Action, Id := Id}.Quand)
        Dessus := survol{Menu := Self, Action := Action, Id := Id, Rang := Place, X := X + Largeur * 0.5, Y := Y, Dessin := Dessin}
        B.HighlightEvent().Subscribe(Dessus.Quand)
        B.UnhighlightEvent().Subscribe(Dessus.Fini)
        array{Poser(B, X, Y, Largeur, Hauteur, 3)}

    # Nos boutons : l'image penchée de Fortnite, étirée à la taille voulue, et un mot dessus. Éteint : plus sombre.
    Bouton(Mot:string, Sorte:string, Actif:logic, ?Petit:logic = false):button =
        Fond := 
            if (Petit?):
                case (Sorte):
                    "jaune" => Icones.T_h_petit_jaune
                    "vert" => Icones.T_h_petit_vert
                    "rouge" => Icones.T_h_petit_rouge
                    _ => Icones.T_h_petit_bleu
            else:
                case (Sorte):
                    "jaune" => Icones.T_h_bouton_jaune
                    "vert" => Icones.T_h_bouton_vert
                    "rouge" => Icones.T_h_bouton_rouge
                    _ => Icones.T_h_bouton_bleu
        Encre := if (not Actif?) then MakeColorFromSRGBValues(120, 136, 164) else if (Sorte = "jaune") then MakeColorFromSRGBValues(16, 26, 48) else NamedColors.White
        Ecrit := text_block{DefaultText := TexteLibre(Mot), DefaultTextColor := Encre, DefaultTextSize := if (Petit?) then 19.0 else 23.0, DefaultJustification := text_justification.Center}
        B := button{Slot := button_slot{Widget := overlay{Slots := array{overlay_slot{Widget := Image(Fond, if (Actif?) then NamedColors.White else MakeColorFromSRGBValues(74, 86, 110)), HorizontalAlignment := horizontal_alignment.Fill, VerticalAlignment := vertical_alignment.Fill}, overlay_slot{Widget := Ecrit, HorizontalAlignment := horizontal_alignment.Center, VerticalAlignment := vertical_alignment.Center}}}, HorizontalAlignment := horizontal_alignment.Fill, VerticalAlignment := vertical_alignment.Fill}}
        B.SetEnabled(Actif)
        B

    # Assez : le nombre demandé. Pas assez : ce qu'on a sur ce qu'il faut.
    Prix(Ai:int, Faut:int):string = if (Ai >= Faut) then "{Faut}" else "{Ai}/{Faut}"

    # Le clavier voit sa touche ; à la manette et au doigt, le mot suffit.
    AvecTouche(Mot:string, Touche:string):string =
        if (Entree := GetPlayerInput[Joueur], Entree.PreferredInputMethod = input_method.KeyboardAndMouse) then "{Mot}   [{Touche}]" else Mot

    BoutonTransferer():button =
        B := Bouton(AvecTouche("Changer de côté", "F"), "bleu", true, ?Petit := false)
        set B.TriggeringInputAction = option{Use}
        B.OnClick().Subscribe(clic{Menu := Self, Action := action_menu.Transferer, Id := ""}.Quand)
        B

    BoutonFermer():button =
        F := Bouton(AvecTouche("Fermer", "Échap"), "jaune", true, ?Petit := false)
        set F.TriggeringInputAction = option{Back}
        F.OnClick().Subscribe(clic{Menu := Self, Action := action_menu.Fermer, Id := ""}.Quand)
        F

    # ---------- Coffre ----------

    # À gauche ce qu'il y a dans les coffres de la base, à droite le sac. Un clic fait passer de l'un à l'autre.
    # Tous les coffres d'une base partagent leur contenu : on ouvre n'importe lequel.
    PageCoffre():canvas =
        Sac := LireSauvegarde(Joueur)
        Dedans := Copie(Sac, ?Objets := Sac.Coffre)
        Place := Jeu.CapaciteCoffre()
        ListeCoffre := ListeDe(Dedans)
        ListeSac := ListeDe(Sac)
        # Un coffre bien rempli a plusieurs pages ; le sac n'en a qu'une.
        Pages := if (P := Ceil[ListeCoffre.Length * 1.0 / 64.0]) then Max(1, P) else 1
        if (Numero > Pages) then set Numero = Pages
        if (Numero < 1) then set Numero = 1
        NbCases := Jeu.CasesCoffre()
        Limite := if (Jeu.ToutDebloque?) then "Mode essai : coffre sans limite (sinon {NbCases} cases)." else "{Jeu.CasesPrises(Sac)} cases prises sur {NbCases}, {Place} par matériau."
        var Cases:[]canvas_slot = Entete("Coffre", "{Limite} Clique un objet pour le changer de côté, ou glisse-le. À la manette : A, ou Y.", MakeColorFromSRGBValues(110, 220, 120)) + array:
            Poser(TexteDe("COFFRE", 18.0, MakeColorFromSRGBValues(110, 220, 120)), -606.0, -322.0, 300.0, 26.0, 2)
            Poser(TexteDe("SAC", 18.0, NamedColors.Gold), 20.0, -322.0, 300.0, 26.0, 2)
        if (SurvoleRang >= 0):
            if (Geste2 = action_menu.Retirer):
                set Survole = if (Suivant := ListeCoffre[(Numero - 1) * 64 + SurvoleRang]) then Suivant else ""
            else:
                set Survole = if (Suivant := ListeSac[SurvoleRang]) then Suivant else ""
        for (I := 0..63, Colonne := Mod[I, 8], Rang := Quotient[I, 8]):
            Y := -294.0 + 77.0 * Rang
            XC := -606.0 + 73.5 * Colonne
            XS := 20.0 + 73.5 * Colonne
            if (Id := ListeCoffre[(Numero - 1) * 64 + I]):
                set Cases += CaseCliquable(Dedans, Id, Place, XC, Y, 70.0, 73.0, "", ?Action := action_menu.Retirer, ?Place := I)
            else:
                if (not Jeu.ToutDebloque?, (Numero - 1) * 64 + I >= NbCases):
                    set Cases += array{Poser(Image(Icones.T_h_case_fermee, NamedColors.White), XC, Y, 70.0, 73.0, 1)}
                else:
                    set Cases += array{CaseVide(action_menu.Retirer, XC, Y, 70.0, 73.0)}
            if (Id := ListeSac[I]):
                set Cases += CaseCliquable(Sac, Id, Jeu.Capacite(Sac), XS, Y, 70.0, 73.0, "", ?Action := action_menu.Deposer, ?Place := I)
            else:
                set Cases += array{CaseVide(action_menu.Deposer, XS, Y, 70.0, 73.0)}
        if (Pages > 1):
            for (I -> P : array{(-262.0, "<", action_menu.Precedent), (-82.0, ">", action_menu.Suivant)}):
                Fleche := button{Slot := button_slot{Widget := canvas{Slots := array{Coin(Image(Icones.T_h_touche_jaune, NamedColors.White), 0.0, 0.0, 60.0, 30.0, 1), Coin(TexteAligne(P(1), 22.0, NamedColors.Black, text_justification.Center), 0.0, 0.0, 60.0, 28.0, 2)}}, HorizontalAlignment := horizontal_alignment.Fill, VerticalAlignment := vertical_alignment.Fill}}
                Fleche.OnClick().Subscribe(clic{Menu := Self, Action := P(2), Id := ""}.Quand)
                set Cases += array{Poser(Fleche, P(0), -327.0, 60.0, 30.0, 3)}
            set Cases += array{Poser(TexteAligne("Page {Numero} sur {Pages}", 16.0, NamedColors.White, text_justification.Center), -200.0, -322.0, 116.0, 24.0, 3)}
        Tout := Bouton("Déposer les matériaux", "bleu", true, ?Petit := false)
        Tout.OnClick().Subscribe(clic{Menu := Self, Action := action_menu.ToutDeposer, Id := ""}.Quand)
        set Cases += array:
            Poser(BoutonTransferer(), -600.0, 340.0, 390.0, 62.0, 3)
            Poser(Tout, -200.0, 340.0, 440.0, 62.0, 3)
            Poser(BoutonFermer(), 250.0, 340.0, 340.0, 62.0, 3)
        canvas{Slots := Cases}

    # Un premier clic choisit, le second change l'objet de côté.
    Cliquer(Id:string):void =
        if (Choisi = Id):
            Jeu.Arsenal().Basculer(Joueur, Id)
        else:
            set Choisi = Id

    # La fiche de l'objet choisi : grande image, ce que c'est, et les boutons.
    Fiche(Sac:sauvegarde_joueur, Places:int):[]canvas_slot =
        Gris := MakeColorFromSRGBValues(176, 184, 194)
        X := 288.0
        var Cases:[]canvas_slot = array:
            Poser(Image(Icones.T_h_fiche, NamedColors.White), X, -294.0, 318.0, 604.0, 1)
        if (Choisi <> ""):
            Id := Choisi
            EstArme := if (SePorte[Id]) then true else false
            DansBarre := if (Jeu.Dans[Sac.Equipement, Id]) then true else false
            Libre := if (Sac.Equipement.Length < Places) then true else false
            if (T := Jeu.ImagePour[Joueur, Id]):
                set Cases += array{Poser(Image(T, NamedColors.White), X + 14.0, -282.0, 110.0, 110.0, 3)}
            set Cases += array:
                Poser(TexteAligne(Couper(NomForge(Sac, Id, NomObjet(Id)), 15, 3), 20.0, NamedColors.White, text_justification.Left), X + 132.0, -282.0, 180.0, 80.0, 3)
                Poser(TexteAligne("Tu en as {Combien(Sac, Id)}", 15.0, NamedColors.Gold, text_justification.Left), X + 132.0, -198.0, 180.0, 22.0, 3)
                Poser(TexteAligne(Couper(if (D := DescriptionDe[Id]) then D else "", 36, 5), 14.0, Gris, text_justification.Left), X + 14.0, -162.0, 292.0, 100.0, 3)
            # Les boutons, de haut en bas.
            var Boutons:[]tuple(string, logic, clic) = array{(if (DansBarre?) then "Ranger" else if (Libre?) then "Équiper" else "Barre pleine", if (DansBarre? or Libre?) then true else false, clic{Menu := Self, Action := action_menu.Porter, Id := Id})}
            if (Mot := Geste[Sac, Id]):
                set Boutons = array{(Mot, true, clic{Menu := Self, Action := action_menu.Servir, Id := Id})} + Boutons
            Forge := if (EstArme? or ArmeDeJetDe[Id]) then true else false
            if (Forge?):
                set Boutons += array{(if (RangForge(Sac, Id) >= 5) then "Reforger" else "Améliorer +{RangForge(Sac, Id) + 1}", if (Payer[Sac.Objets, Jeu.CoutForge(Sac, Id)]) then true else false, clic{Menu := Self, Action := action_menu.Ameliorer, Id := Id})}
            for (I -> D : Boutons):
                B := Bouton(D(0), "bleu", D(1), ?Petit := true)
                B.SetEnabled(D(1))
                B.OnClick().Subscribe(D(2).Quand)
                set Cases += array{Poser(B, X + 14.0, -52.0 + 60.0 * I, 290.0, 54.0, 4)}
            Bas := -52.0 + 60.0 * Boutons.Length + 6.0
            # Le prix de la forge, en petites images.
            if (Forge?):
                for (I -> C : Jeu.CoutForge(Sac, Id), I < 6, Colonne := Mod[I, 3], Rang := Quotient[I, 3]):
                    Ix := X + 14.0 + 98.0 * Colonne
                    Iy := Bas + 38.0 * Rang
                    Ai := Combien(Sac, C.Id)
                    if (Vue := Jeu.ImagePour[Joueur, C.Id]):
                        set Cases += array{PetiteImage(Vue, NomObjet(C.Id), Ix, Iy, 32.0)}
                    set Cases += array{Poser(TexteAligne(Prix(Ai, C.Nombre), 15.0, if (Ai >= C.Nombre) then MakeColorFromSRGBValues(110, 220, 120) else MakeColorFromSRGBValues(255, 120, 110), text_justification.Left), Ix + 35.0, Iy + 6.0, 62.0, 22.0, 4)}
            if (A := ArmePorteeDe[Id], A.Munition <> ""):
                set Cases += array{Poser(TexteAligne("{Combien(Sac, A.Munition)} {NomObjet(A.Munition)} en réserve.\nElles passent toutes seules dans l'arme.", 14.0, Gris, text_justification.Left), X + 14.0, 262.0, 292.0, 40.0, 3)}
        Cases

    # Le mot du bouton qui sert de l'objet. Échoue pour ce qui ne sert pas directement.
    Geste(Sac:sauvegarde_joueur, Id:string)<transacts><decides>:string =
        Repas := for (P : Prises, P.Id = Id) do 1
        if (Repas.Length > 0 or Id = "antidote"):
            "Prendre"
        else if (Id = "gourde"):
            "Boire"
        else if (Id = "camp_mobile"):
            "Fabriquer"
        else if (Jeu.EstUnGadget[Id]):
            "Utiliser"
        else if (Jeu.EstUnEffet[Id]):
            if (Sac.EffetArme = Id) then "Retirer" else "Activer"
        else if (Jeu.Dans[Fleches4, Id]):
            if (Sac.FlecheSpeciale = Id) then "Retirer" else "Activer"
        else:
            ArmeDeJetDe[Id]
            if (Sac.ArmeDeJet = Id) then "Prêt à lancer" else "Lancer avec viser"

    # Une position comptée depuis le coin en haut à gauche de la case.
    Coin(Quoi:widget, X:float, Y:float, Largeur:float, Hauteur:float, Couche:type{_N:int where 0 <= _N, _N <= 100}):canvas_slot =
        Origine := (/UnrealEngine.com/Temporary/UI:)vector2{X := 0.0, Y := 0.0}
        canvas_slot{
            Anchors := anchors{Minimum := Origine, Maximum := Origine},
            Offsets := margin{Left := X, Top := Y, Right := Largeur, Bottom := Hauteur},
            Alignment := Origine,
            SizeToContent := false,
            ZOrder := Couche,
            Widget := Quoi}

    Image(Laquelle:texture, Teinte:color):texture_block =
        texture_block{DefaultImage := Laquelle, DefaultTint := Teinte}

    TexteAligne(Contenu:string, Taille:float, Couleur:color, Cote:text_justification):text_block =
        text_block{DefaultText := TexteLibre(Contenu), DefaultTextColor := Couleur, DefaultTextSize := Taille, DefaultJustification := Cote, DefaultShadowOffset := option{(/UnrealEngine.com/Temporary/UI:)vector2{X := 1.5, Y := 1.5}}, DefaultShadowColor := NamedColors.Black, DefaultShadowOpacity := 0.9}

    # ---------- Carte ----------

    # La carte du monde vue du ciel (tools/carte_image.py) : les régions et leur niveau conseillé, la base, les joueurs.
    # Le nord est en haut, comme sur la minicarte ; l'image couvre 860 m de large et 960 m de haut.
    CarteX:float = -612.0
    CarteY:float = -422.0
    CarteLarge:float = 756.0
    CarteHaute:float = 844.0

    # Où tombe un point du monde sur l'image, en pixels depuis le centre de l'écran.
    SurLaCarte(Ici:vector3)<transacts>:tuple(float, float) =
        (CarteX + Clamp((-Ici.Left / 100.0 + 430.0) / 860.0, 0.0, 1.0) * CarteLarge, CarteY + Clamp((480.0 - Ici.Forward / 100.0) / 960.0, 0.0, 1.0) * CarteHaute)

    # Vert : à ta portée. Orange : difficile. Rouge : bien trop fort pour toi.
    CouleurDanger(Danger:int, Niveau:int)<transacts>:color =
        if (Danger <= Niveau + 2) then MakeColorFromSRGBValues(120, 230, 120) else if (Danger <= Niveau + 12) then MakeColorFromSRGBValues(255, 180, 70) else MakeColorFromSRGBValues(255, 95, 85)

    PageCarte():canvas =
        Sac := LireSauvegarde(Joueur)
        Niveau := NiveauDe(Sac.Xp)
        Gris := MakeColorFromSRGBValues(190, 198, 208)
        var Cases:[]canvas_slot = Onglets() + array:
            Poser(Image(Icones.T_h_panneau, NamedColors.White), -640.0, -446.0, 1280.0, 892.0, 0)
            Poser(Image(Icones.T_carte_monde, NamedColors.White), CarteX, CarteY, CarteLarge, CarteHaute, 1)
            Poser(Texte("Carte", 40.0), 170.0, -420.0, 440.0, 56.0, 2)
            Poser(TexteDe("Tu es niveau {Niveau}. Vert : à ta portée,\norange : difficile, rouge : trop fort pour toi.", 16.0, Gris), 170.0, -366.0, 440.0, 46.0, 2)
        for (I -> R : Regions):
            Teinte := CouleurDanger(R.Danger, Niveau)
            Force := if (R.Danger = 0) then "Départ" else "Niveau {R.Danger}"
            Ou := SurLaCarte(vector3{Left := -100.0 * R.Y, Up := 0.0, Forward := 100.0 * R.X})
            Haut := -314.0 + 50.0 * I
            # Le nom du quartier de départ passe au-dessus, pour laisser voir la base et les joueurs.
            Bas := Ou(1) - (if (R.Danger = 0) then 70.0 else 0.0)
            set Cases += array:
                Poser(color_block{DefaultColor := NamedColors.Black, DefaultOpacity := 0.55}, Ou(0) - 92.0, Bas - 27.0, 184.0, 54.0, 2)
                Poser(TexteAligne(R.Nom, 18.0, NamedColors.White, text_justification.Center), Ou(0) - 92.0, Bas - 25.0, 184.0, 26.0, 3)
                Poser(TexteAligne(Force, 15.0, Teinte, text_justification.Center), Ou(0) - 92.0, Bas + 1.0, 184.0, 22.0, 3)
                Poser(color_block{DefaultColor := MakeColorFromSRGBValues(24, 58, 112), DefaultOpacity := 1.0}, 170.0, Haut, 440.0, 44.0, 1)
                Poser(color_block{DefaultColor := Teinte, DefaultOpacity := 1.0}, 170.0, Haut, 6.0, 44.0, 2)
                Poser(TexteDe(R.Nom, 20.0, NamedColors.White), 190.0, Haut + 9.0, 260.0, 30.0, 2)
                Poser(TexteAligne(Force, 18.0, Teinte, text_justification.Right), 440.0, Haut + 10.0, 156.0, 28.0, 2)
        # La légende, puis Fermer.
        F := Bouton(AvecTouche("Fermer", "Échap"), "jaune", true, ?Petit := false)
        set F.TriggeringInputAction = option{Back}
        F.OnClick().Subscribe(clic{Menu := Self, Action := action_menu.Fermer, Id := ""}.Quand)
        set Cases += array:
            Poser(Image(Icones.T_pastille, NamedColors.Gold), 176.0, 146.0, 22.0, 22.0, 2)
            Poser(TexteDe("Toi", 18.0, Gris), 208.0, 144.0, 180.0, 28.0, 2)
            Poser(Image(Icones.T_pastille, MakeColorFromSRGBValues(90, 180, 255)), 176.0, 180.0, 22.0, 22.0, 2)
            Poser(TexteDe("Ton équipe", 18.0, Gris), 208.0, 178.0, 180.0, 28.0, 2)
            Poser(Image(Icones.T_maison, MakeColorFromSRGBValues(120, 230, 120)), 394.0, 145.0, 24.0, 24.0, 2)
            Poser(TexteDe("Ta base", 18.0, Gris), 428.0, 144.0, 180.0, 28.0, 2)
            Poser(Image(Icones.T_crane, NamedColors.White), 394.0, 179.0, 24.0, 24.0, 2)
            Poser(TexteDe("Repaire vidé", 18.0, Gris), 428.0, 178.0, 180.0, 28.0, 2)
            Poser(Image(Icones.T_pastille, MakeColorFromSRGBValues(255, 80, 200)), 176.0, 214.0, 22.0, 22.0, 2)
            Poser(TexteDe("Ton objectif", 18.0, Gris), 208.0, 212.0, 180.0, 28.0, 2)
            Poser(TexteDe("{RepairesDuMonde.Length} repaires de zombies à vider, des coffres remplis\nchaque matin et des radios à trouver sur place.", 16.0, Gris), 170.0, 256.0, 440.0, 60.0, 2)
            Poser(F, 250.0, 335.0, 340.0, 66.0, 3)
        Maison := SurLaCarte(vector3{Left := 0.0, Up := 0.0, Forward := 0.0})
        set Cases += array{Poser(Image(Icones.T_maison, MakeColorFromSRGBValues(120, 230, 120)), Maison(0) - 14.0, Maison(1) - 40.0, 28.0, 28.0, 4)}
        # Le carré vert : la zone où l'on peut construire.
        Demi := DemiCase * LimiteBase
        Haut1 := SurLaCarte(vector3{Left := Demi, Up := 0.0, Forward := Demi})
        Bas1 := SurLaCarte(vector3{Left := -Demi, Up := 0.0, Forward := -Demi})
        Vert := MakeColorFromSRGBValues(120, 230, 120)
        for (T : array{(Haut1(0), Haut1(1), Bas1(0) - Haut1(0), 2.0), (Haut1(0), Bas1(1), Bas1(0) - Haut1(0) + 2.0, 2.0), (Haut1(0), Haut1(1), 2.0, Bas1(1) - Haut1(1)), (Bas1(0), Haut1(1), 2.0, Bas1(1) - Haut1(1))}):
            set Cases += array{Poser(color_block{DefaultColor := Vert, DefaultOpacity := 1.0}, T(0), T(1), T(2), T(3), 3)}
        # L'objectif en cours, le même que celui de la boussole.
        if (Corps := Joueur.GetFortCharacter[], But := Jeu.Carnet().Cible(Joueur, PositionCorps(Corps))?):
            La := SurLaCarte(But)
            set Cases += array:
                Poser(Image(Icones.T_pastille, NamedColors.Black), La(0) - 15.0, La(1) - 15.0, 30.0, 30.0, 4)
                Poser(Image(Icones.T_pastille, MakeColorFromSRGBValues(255, 80, 200)), La(0) - 12.0, La(1) - 12.0, 24.0, 24.0, 5)
        for (I -> E : RepairesDuMonde, Connait[Sac, "repaire_{I}"]):
            La := SurLaCarte(PositionDe(E))
            set Cases += array{Poser(Image(Icones.T_crane, NamedColors.White), La(0) - 9.0, La(1) - 9.0, 18.0, 18.0, 4)}
        canvas{Slots := Cases}

    # Les pastilles des joueurs bougent tant que la page est ouverte.
    SuivreCarte(Toile:canvas)<suspends>:void =
        var Posees:[]widget = array{}
        loop:
            if (Vue := Affiche?, Vue = Toile) {} else:
                break
            for (P : Posees):
                Toile.RemoveWidget(P)
            set Posees = array{}
            for (J : Jeu.Joueurs(), Corps := J.GetFortCharacter[], Corps.IsActive[]):
                La := SurLaCarte(PositionCorps(Corps))
                Moi := if (J = Joueur) then true else false
                Rond := if (Moi?) then 24.0 else 20.0
                Fond := Image(Icones.T_pastille, NamedColors.Black)
                Pastille := Image(Icones.T_pastille, if (Moi?) then NamedColors.Gold else MakeColorFromSRGBValues(90, 180, 255))
                Toile.AddWidget(Poser(Fond, La(0) - Rond / 2.0 - 3.0, La(1) - Rond / 2.0 - 3.0, Rond + 6.0, Rond + 6.0, 5))
                Toile.AddWidget(Poser(Pastille, La(0) - Rond / 2.0, La(1) - Rond / 2.0, Rond, Rond, 6))
                set Posees += array{Fond, Pastille}
            Sleep(0.5)

    # ---------- Garage et voyages ----------

    PageGarage():canvas =
        Sac := LireSauvegarde(Joueur)
        Liste := for (V : Vehicules, Combien(Sac, V.Id) > 0) do V
        Pages := if (P := Ceil[Liste.Length * 1.0 / 8.0]) then Max(1, P) else 1
        if (Numero > Pages) then set Numero = Pages
        if (Numero < 1) then set Numero = 1
        Essence := Combien(Sac, "essence")
        var Cases:[]canvas_slot = Entete("Garage", if (Liste.Length = 0) then "Aucun véhicule. Ils se fabriquent dans ta base, avec le garage posé." else "Le véhicule arrive devant le garage. Tu as {Essence} essence. Page {Numero} sur {Pages}.", MakeColorFromSRGBValues(255, 170, 60))
        Rien:[]ingredient = array{}
        for (I := 0..7, V := Liste[(Numero - 1) * 8 + I], Colonne := Mod[I, 4], Etage := Quotient[I, 4]):
            Plein := if (Essence >= V.Essence) then true else false
            set Cases += CarteAvecPrix(Sac, V.Id, NomObjet(V.Id), if (V.Essence = 0) then "Roule sans essence" else "Vie : {if (N := Floor[V.Vie]) then N else 0}", "Par sortie :", if (V.Essence > 0) then array{ingredient{Id := "essence", Nombre := V.Essence}} else Rien, array{(if (Plein?) then "Sortir" else "Pas d'essence", Plein, clic{Menu := Self, Action := action_menu.Sortir, Id := V.Id})}, -590.0 + 297.0 * Colonne, -318.0 + 318.0 * Etage)
        set Cases += Pied(if (Numero > 1) then true else false, if (Numero < Pages) then true else false, "Page précédente", "Page suivante")
        canvas{Slots := Cases}

    # Le haut d'une page en cartes : fond sombre, titre, sous-titre et trait de couleur.
    Entete(Titre:string, SousTitre:string, Trait:color):[]canvas_slot =
        Onglets() + array:
            Poser(Image(Icones.T_h_panneau, NamedColors.White), -640.0, -446.0, 1280.0, 892.0, 0)
            Poser(color_block{DefaultColor := Trait, DefaultOpacity := 1.0}, -637.0, -334.0, 1274.0, 4.0, 1)
            Poser(Texte(Titre, 40.0), -590.0, -420.0, 900.0, 56.0, 2)
            Poser(TexteDe(SousTitre, 20.0, MakeColorFromSRGBValues(190, 198, 208)), -590.0, -368.0, 1160.0, 30.0, 2)

    PageVoyage():canvas =
        Sac := LireSauvegarde(Joueur)
        Ouvertes := for (B : LesBoss, Connait[Sac, B.Id], R : Regions, R.Id = B.Region) do R
        var Cases:[]canvas_slot = Cadre("Téléporteur", if (Ouvertes.Length = 0) then "Bats un boss pour ouvrir sa région." else "Une région s'ouvre quand son boss est battu.")
        for (I -> R : Ouvertes, I < LignesParPage):
            set Cases += Ligne(I, R.Nom, "Zombies de force {R.Danger}", "Partir", true, clic{Menu := Self, Action := action_menu.Voyager, Id := R.Id})
        set Cases += Pied(false, false, "Page précédente", "Page suivante")
        canvas{Slots := Cases}

    # ---------- Marchand : d'abord ce qu'il vend, puis ce qu'il nous achète ----------

    PageMarchand():canvas =
        Sac := LireSauvegarde(Joueur)
        Boutique := Jeu.Commerce()
        Qui := if (M := Boutique.Present?) then "{M.Nom}, {M.Metier}" else "Marchand"
        Mot := if (M := Boutique.Present?) then M.Bonjour else "Il est reparti."
        AVendre := for (A : Articles, Combien(Sac, A.Id) >= A.Lot) do A
        PagesAchat := if (P := Ceil[Boutique.Etal.Length * 1.0 / 8.0]) then Max(1, P) else 1
        PagesVente := if (AVendre.Length > 0, P := Ceil[AVendre.Length * 1.0 / 8.0]) then P else 0
        Pages := PagesAchat + PagesVente
        if (Numero > Pages) then set Numero = Pages
        if (Numero < 1) then set Numero = 1
        Pieces := Combien(Sac, "piece")
        var Cases:[]canvas_slot = Entete("{Qui}{if (Numero > PagesAchat) then " t'achète" else " vend"}", "{Mot} Page {Numero} sur {Pages}.", NamedColors.Gold)
        set Cases += array:
            Poser(Image(if (T := IconeDe["piece"]) then T else Icones.T_pastille, if (IconeDe["piece"]) then NamedColors.White else NamedColors.Gold), 330.0, -412.0, 52.0, 52.0, 2)
            Poser(TexteDe("{Pieces}", 36.0, NamedColors.Gold), 392.0, -412.0, 210.0, 50.0, 2)
        Rien:[]ingredient = array{}
        if (Boutique.Present?):
            for (I := 0..7, Colonne := Mod[I, 4], Etage := Quotient[I, 4]):
                X := -590.0 + 297.0 * Colonne
                Y := -318.0 + 318.0 * Etage
                if (Numero <= PagesAchat):
                    if (V := Boutique.Etal[(Numero - 1) * 8 + I]):
                        R := if (N := Boutique.Reste[V.Quoi.Id]) then N else 0
                        Assez := if (Pieces >= V.Prix) then true else false
                        Loge := if (Jeu.Capacite(Sac) - Combien(Sac, V.Quoi.Id) >= V.Quoi.Lot) then true else false
                        Legende := if (R = 0) then "Épuisé" else if (not Loge?) then "Sac plein" else "Acheter"
                        set Cases += CarteAvecPrix(Sac, V.Quoi.Id, "{NomObjet(V.Quoi.Id)} x{V.Quoi.Lot}", "{if (V.Affaire?) then "L'affaire du jour ! " else ""}Encore {R} lot{if (R > 1) then "s" else ""}. Tu en as {Combien(Sac, V.Quoi.Id)}.", "Prix :", array{ingredient{Id := "piece", Nombre := V.Prix}}, array{(Legende, if (R > 0, Assez?, Loge?) then true else false, clic{Menu := Self, Action := action_menu.Acheter, Id := V.Quoi.Id})}, X, Y)
                else if (A := AVendre[(Numero - PagesAchat - 1) * 8 + I]):
                    set Cases += CarteAvecPrix(Sac, A.Id, "{NomObjet(A.Id)} x{A.Lot}", "Tu en as {Combien(Sac, A.Id)}. Il paie {A.Vente} pièce{if (A.Vente > 1) then "s" else ""} le lot.", "", Rien, array{("Vendre", true, clic{Menu := Self, Action := action_menu.Vendre, Id := A.Id})}, X, Y)
        set Cases += Pied(if (Numero > 1) then true else false, if (Numero < Pages) then true else false, "Page précédente", if (Numero = PagesAchat) then "Vendre mes objets" else "Page suivante")
        canvas{Slots := Cases}

    # ---------- Broyeur ----------

    # Des cartes : l'arme, et ce que le broyeur en rend (la moitié de sa recette).
    PageBroyeur():canvas =
        Sac := LireSauvegarde(Joueur)
        Toutes := ArmesPortees + (for (A : ArmesNouvelles) do A.Id)
        Rangees := for (Id : Toutes, Combien(Sac, Id) > 0, not Jeu.Dans[Sac.Equipement, Id]) do Id
        Jets := for (A : ArmesDeJet, Combien(Sac, A.Id) > 0, A.Id <> Sac.ArmeDeJet) do A.Id
        Liste := Rangees + Jets
        Pages := if (P := Ceil[Liste.Length * 1.0 / 8.0]) then Max(1, P) else 1
        if (Numero > Pages) then set Numero = Pages
        if (Numero < 1) then set Numero = 1
        var Cases:[]canvas_slot = Entete("Broyeur", if (Liste.Length = 0) then "Rien à broyer : retire d'abord l'arme de ta barre." else "Détruit l'arme et rend la moitié de ses matériaux. Page {Numero} sur {Pages}.", MakeColorFromSRGBValues(255, 120, 110))
        for (I := 0..7, Id := Liste[(Numero - 1) * 8 + I], Colonne := Mod[I, 4], Etage := Quotient[I, 4]):
            Rendu := for (T : ToutesTechnos, T.Id = Id, M : T.Cout, Moitie := Quotient[M.Nombre, 2], Moitie > 0) do ingredient{Id := M.Id, Nombre := Moitie}
            set Cases += CarteRendu(Sac, Id, Rendu, -590.0 + 297.0 * Colonne, -318.0 + 318.0 * Etage)
        set Cases += Pied(if (Numero > 1) then true else false, if (Numero < Pages) then true else false, "Page précédente", "Page suivante")
        canvas{Slots := Cases}

    CarteRendu(Sac:sauvegarde_joueur, Id:string, Rendu:[]ingredient, X:float, Y:float):[]canvas_slot =
        Vert := MakeColorFromSRGBValues(110, 220, 120)
        Gris := MakeColorFromSRGBValues(150, 158, 170)
        B := Bouton("Broyer", "vert", true, ?Petit := true)
        B.OnClick().Subscribe(clic{Menu := Self, Action := action_menu.Broyer, Id := Id}.Quand)
        var Cases:[]canvas_slot = array:
            Poser(Image(Icones.T_h_large, NamedColors.White), X, Y, 289.0, 310.0, 1)
            Poser(TexteAligne(Couper(NomForge(Sac, Id, NomObjet(Id)), 15, 2), 20.0, NamedColors.White, text_justification.Left), X + 112.0, Y + 12.0, 170.0, 54.0, 4)
            Poser(TexteAligne(if (Combien(Sac, Id) > 1) then "Tu en as {Combien(Sac, Id)}" else "Dans le sac", 14.0, Gris, text_justification.Left), X + 112.0, Y + 66.0, 170.0, 22.0, 4)
            Poser(TexteAligne(if (Rendu.Length > 0) then "Tu récupères :" else "Ne rend rien", 14.0, Gris, text_justification.Left), X + 12.0, Y + 112.0, 200.0, 20.0, 4)
            Poser(B, X + 10.0, Y + 256.0, 269.0, 42.0, 5)
        if (Vue := Jeu.ImagePour[Joueur, Id]):
            set Cases += array{Poser(Image(Vue, NamedColors.White), X + 12.0, Y + 12.0, 94.0, 94.0, 3)}
        for (I -> C : Rendu, I < 6, Colonne := Mod[I, 3], Etage := Quotient[I, 3]):
            Ix := X + 9.0 + 89.0 * Colonne
            Iy := Y + 134.0 + 36.0 * Etage
            if (Vue := Jeu.ImagePour[Joueur, C.Id]):
                set Cases += array{PetiteImage(Vue, NomObjet(C.Id), Ix, Iy, 32.0)}
            else:
                set Cases += array{Poser(TexteAligne(if (L := NomObjet(C.Id).Slice[0, 2]) then L else "?", 14.0, Gris, text_justification.Center), Ix, Iy + 6.0, 32.0, 20.0, 3)}
            set Cases += array{Poser(TexteAligne("+{C.Nombre}", 15.0, Vert, text_justification.Left), Ix + 34.0, Iy + 6.0, 55.0, 22.0, 4)}
        Cases

    # ---------- Morceaux d'écran ----------

    # Le haut des pages en lignes (défis, téléporteur) : le même habillage sombre que les pages en cartes.
    Cadre(Titre:string, SousTitre:string):[]canvas_slot =
        Entete(Titre, SousTitre, MakeColorFromSRGBValues(204, 58, 16))

    # Les quatre pages, au-dessus du cadre. Fabriquer n'y est pas : ça se fait depuis l'établi.
    Onglets():[]canvas_slot =
        Cache := button_quiet{DefaultText := TexteLibre("")}
        # La touche I, qui a ouvert le menu, le referme : un bouton minuscule, caché derrière le fond.
        set Cache.TriggeringInputAction = option{Inspect}
        Cache.OnClick().Subscribe(clic{Menu := Self, Action := action_menu.Fermer, Id := ""}.Quand)
        array{Poser(Cache, 0.0, 0.0, 2.0, 2.0, 0)} + for (I -> O : array{(page_menu.Sac, "Inventaire", action_menu.VersSac), (page_menu.Technologies, "Technos", action_menu.VersTechnologies), (page_menu.Construction, "Construire", action_menu.VersConstruction), (page_menu.Carte, "Carte", action_menu.VersCarte)}):
            Ici := if (O(0) = Page) then true else false
            Vue := case (O(1)):
                "Inventaire" => Icones.T_h_p_sac
                "Technos" => Icones.T_h_p_technos
                "Construire" => Icones.T_h_p_construire
                _ => Icones.T_h_p_carte_pliee
            Dedans := array:
                Coin(Image(if (Ici?) then Icones.T_h_onglet_jaune else Icones.T_h_onglet_bleu, NamedColors.White), 0.0, 0.0, 306.0, 60.0, 1)
                Coin(Image(Vue, NamedColors.White), 40.0, 6.0, 48.0, 48.0, 3)
                Coin(TexteAligne(O(1), 25.0, if (Ici?) then MakeColorFromSRGBValues(16, 26, 48) else NamedColors.White, text_justification.Left), 102.0, 13.0, 196.0, 36.0, 3)
            B := button{Slot := button_slot{Widget := canvas{Slots := Dedans}, HorizontalAlignment := horizontal_alignment.Fill, VerticalAlignment := vertical_alignment.Fill}}
            B.OnClick().Subscribe(clic{Menu := Self, Action := O(2), Id := ""}.Quand)
            Poser(B, -624.0 + 314.0 * I, -508.0, 306.0, 60.0, 3)

    Ligne(Rang:int, Titre:string, Detail:string, Legende:string, Actif:logic, Clic:clic):[]canvas_slot =
        Haut := -300.0 + 96.0 * Rang
        B := Bouton(Legende, "bleu", Actif, ?Petit := false)
        B.SetEnabled(Actif)
        B.OnClick().Subscribe(Clic.Quand)
        # L'image de l'objet à gauche, quand la ligne parle d'un objet qui en a une (marchand, garage, broyeur).
        Vue:?texture = if (T := Jeu.ImagePour[Joueur, Clic.Id]) then option{T} else false
        Marge := if (Vue?) then 90.0 else 0.0
        var Cases:[]canvas_slot = array:
            Poser(Texte(Titre, 28.0), -590.0 + Marge, Haut, 710.0 - Marge, 40.0, 2)
            Poser(Texte(Detail, 20.0), -590.0 + Marge, Haut + 40.0, 710.0 - Marge, 34.0, 2)
            Poser(B, 130.0, Haut + 6.0, 460.0, 62.0, 3)
        if (T := Vue?):
            set Cases += array:
                Poser(Image(Icones.T_h_case, NamedColors.White), -590.0, Haut - 2.0, 80.0, 80.0, 1)
                Poser(Image(T, NamedColors.White), -584.0, Haut + 4.0, 68.0, 68.0, 2)
        Cases

    # Deux ou trois petits boutons au lieu d'un grand.
    LigneLarge(Rang:int, Titre:string, Detail:string, Boutons:[]tuple(string, logic, clic)):[]canvas_slot =
        Haut := -300.0 + 96.0 * Rang
        # La largeur suit le texte, sinon il est coupé des deux côtés.
        Largeurs := for (D : Boutons) do 80.0 + 24.0 * D(0).Length
        var Total:float = 0.0
        for (L : Largeurs):
            set Total += L
        var X:float = 590.0 - Total
        var Cases:[]canvas_slot = array:
            Poser(Texte(Titre, 28.0), -590.0, Haut, X + 570.0, 40.0, 2)
            Poser(Texte(Detail, 20.0), -590.0, Haut + 40.0, X + 570.0, 34.0, 2)
        for (I -> D : Boutons, L := Largeurs[I]):
            B := Bouton(D(0), "bleu", D(1), ?Petit := true)
            B.SetEnabled(D(1))
            B.OnClick().Subscribe(D(2).Quand)
            set Cases += array{Poser(B, X, Haut + 6.0, L - 8.0, 62.0, 3)}
            set X += L
        Cases

    Pied(Avant:logic, Apres:logic, TexteAvant:string, TexteApres:string):[]canvas_slot =
        A := Bouton(TexteAvant, "bleu", Avant, ?Petit := false)
        A.SetEnabled(Avant)
        A.OnClick().Subscribe(clic{Menu := Self, Action := action_menu.Precedent, Id := ""}.Quand)
        S := Bouton(TexteApres, "bleu", Apres, ?Petit := false)
        S.SetEnabled(Apres)
        S.OnClick().Subscribe(clic{Menu := Self, Action := action_menu.Suivant, Id := ""}.Quand)
        F := Bouton(AvecTouche("Fermer", "Échap"), "jaune", true, ?Petit := false)
        # Échap ferme le menu.
        set F.TriggeringInputAction = option{Back}
        F.OnClick().Subscribe(clic{Menu := Self, Action := action_menu.Fermer, Id := ""}.Quand)
        array:
            Poser(A, -590.0, 335.0, 340.0, 66.0, 3)
            Poser(S, -230.0, 335.0, 340.0, 66.0, 3)
            Poser(F, 250.0, 335.0, 340.0, 66.0, 3)

    TexteDe(Contenu:string, Taille:float, Couleur:color):text_block =
        text_block{DefaultText := TexteLibre(Contenu), DefaultTextColor := Couleur, DefaultTextSize := Taille}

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

action_menu := enum{Recuperer, Recharger, VersRecherche, Taper, Effacer, Vider, Rayon, Transferer, Deposer, Retirer, ToutDeposer, Acheter, Vendre, Debloquer, Fabriquer, FabriquerMax, Boucle, Sortir, Voyager, VersSac, Construire, Porter, Choisir, Servir, Broyer, Precedent, Suivant, Fermer, VersTechnologies, VersFabrication, VersConstruction, VersCarte, Ameliorer}

# Un bouton de défilement : un pas, ou un niveau où sauter.
saut := class:
    Menu:menu_joueur
    Pas:int = 0
    Vers:int = 0

    Quand(Message:widget_message):void =
        Menu.Defiler(if (Vers > 0) then Vers else Menu.Cible + Pas)

# La souris passe sur une case, ou la manette s'y arrête.
survol := class:
    Menu:menu_joueur
    Action:action_menu
    Id:string
    Rang:int = -1
    X:float = 0.0
    Y:float = 0.0
    Dessin:int = 0

    Quand(Message:widget_message):void =
        set Menu.Survole = Id
        set Menu.Geste2 = Action
        set Menu.SurvoleRang = Rang
        set Menu.SurvoleOu = (X, Y + 36.0)
        if (Id <> ""):
            Menu.MontrerNom(NomObjet(Id), X, Y)

    Fini(Message:widget_message):void =
        Menu.CacherNom(NomObjet(Id))
        if (Dessin + 1 = Menu.Dessin, Menu.Survole = Id):
            set Menu.Survole = ""
            set Menu.SurvoleRang = -1

# La souris passe sur l'image d'un matériau. Rangee : le niveau, quand l'image est dans la liste des technologies.
survol_nom := class:
    Menu:menu_joueur
    Nom:string
    X:float
    Y:float
    Rangee:int

    Quand(Message:widget_message):void =
        Decale := if (Rangee > 0) then -246.0 + 162.0 * (Rangee - Menu.Numero) else 0.0
        Menu.MontrerNom(Nom, X, Y + Decale)

    Fini(Message:widget_message):void =
        Menu.CacherNom(Nom)

clic := class:
    Menu:menu_joueur
    Action:action_menu
    Id:string

    Quand(Message:widget_message):void =
        case (Action):
            action_menu.Debloquer => Menu.Jeu.Debloquer(Menu.Joueur, Id)
            action_menu.Fabriquer => Menu.Jeu.Fabriquer(Menu.Joueur, Id, 1)
            action_menu.FabriquerMax => Menu.Jeu.Fabriquer(Menu.Joueur, Id, 50)
            action_menu.Boucle => Menu.Jeu.MettreEnBoucle(Menu.Joueur, Id)
            action_menu.Choisir => Menu.Cliquer(Id)
            action_menu.Servir =>
                # Une arme à lancer : on la prépare, elle part avec « viser ». Un appareil se regarde sans le menu.
                if (ArmeDeJetDe[Id]):
                    Menu.Jeu.ChoisirJet(Menu.Joueur, Id)
                else if (Id = "camp_mobile"):
                    Menu.Ouvrir(page_menu.Fabrication)
                else:
                    if (Menu.Jeu.EstUnGadget[Id]):
                        Menu.Fermer()
                    Menu.Jeu.Utiliser(Menu.Joueur, Id)
            action_menu.Sortir =>
                Menu.Fermer()
                for (V : Vehicules, V.Id = Id):
                    Menu.Jeu.Univers().Sortir(Menu.Joueur, V)
            action_menu.Voyager =>
                Menu.Fermer()
                Menu.Jeu.Univers().Voyager(Menu.Joueur, Id)
            action_menu.Recuperer =>
                if (P := Menu.Machine?):
                    Menu.Jeu.Recuperer(Menu.Joueur, P)
            action_menu.Recharger =>
                if (P := Menu.Machine?, T := P.Tourelle?):
                    Menu.Jeu.Combat().RechargerAvec(Menu.Joueur, P, T)
            action_menu.VersRecherche =>
                set Menu.Cherche = ""
                Menu.Ouvrir(page_menu.Recherche)
            action_menu.Taper =>
                if (Menu.Cherche.Length < 14):
                    set Menu.Cherche += Id
                set Menu.Numero = 1
            action_menu.Effacer =>
                set Menu.Cherche = if (Court := Menu.Cherche.Slice[0, Menu.Cherche.Length - 1]) then Court else ""
                set Menu.Numero = 1
            action_menu.Vider =>
                set Menu.Cherche = ""
                set Menu.Numero = 1
            action_menu.Rayon =>
                set Menu.Rayon = Id
                set Menu.Numero = 1
            action_menu.Transferer => Menu.Transferer()
            # Un clic simple change l'objet de côté. Juste après un glisser, le clic ne compte pas : c'est le lâcher qui décide.
            action_menu.Deposer =>
                if (GetSimulationElapsedTime() - Menu.FinGlisse > 0.3) then Menu.Jeu.Deposer(Menu.Joueur, Id)
            action_menu.Retirer =>
                if (GetSimulationElapsedTime() - Menu.FinGlisse > 0.3) then Menu.Jeu.Retirer(Menu.Joueur, Id)
            action_menu.ToutDeposer => Menu.Jeu.ToutDeposer(Menu.Joueur)
            action_menu.Acheter => Menu.Jeu.Commerce().Acheter(Menu.Joueur, Id)
            action_menu.Vendre => Menu.Jeu.Commerce().Vendre(Menu.Joueur, Id)
            action_menu.VersSac => Menu.Ouvrir(page_menu.Sac)
            action_menu.Construire =>
                Menu.Fermer()
                Menu.Jeu.Construire(Menu.Joueur, Id)
            action_menu.Porter => Menu.Jeu.Arsenal().Basculer(Menu.Joueur, Id)
            action_menu.Broyer => Menu.Jeu.Broyer(Menu.Joueur, Id)
            action_menu.VersTechnologies => Menu.Ouvrir(page_menu.Technologies)
            action_menu.VersFabrication => Menu.Ouvrir(page_menu.Fabrication)
            action_menu.VersConstruction => Menu.Ouvrir(page_menu.Construction)
            action_menu.VersCarte => Menu.Ouvrir(page_menu.Carte)
            action_menu.Ameliorer => Menu.Jeu.Ameliorer(Menu.Joueur, Id)
            action_menu.Precedent => set Menu.Numero -= 1
            action_menu.Suivant => set Menu.Numero += 1
            action_menu.Fermer => Menu.Fermer()
        Redessine := case (Action):
            action_menu.Sortir => false
            action_menu.Voyager => false
            action_menu.Construire => false
            action_menu.Fermer => false
            action_menu.VersRecherche => false
            action_menu.VersSac => false
            action_menu.VersTechnologies => false
            action_menu.VersFabrication => false
            action_menu.VersConstruction => false
            action_menu.VersCarte => false
            _ => true
        if (Redessine?, Menu.Affiche?):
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
