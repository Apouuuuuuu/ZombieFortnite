# Les menus du joueur : technologies, fabrication, construction, équipement.

using { /Fortnite.com/UI }
using { /UnrealEngine.com/Temporary/UI }
using { /Verse.org/Assets }
using { /Verse.org/Colors }
using { /Verse.org/Simulation }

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

page_menu := enum{Technologies, Fabrication, Construction, Equipement, Sac, Defis, Broyeur, Garage, Voyage, Marchand}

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
        # Les technologies se lisent par écrans de quatre niveaux : on ouvre sur celui du joueur.
        set Numero = if (Laquelle = page_menu.Technologies, P := Quotient[Min(NiveauDe(Sac.Xp), NiveauMax) - 1, NiveauxParEcran]) then P + 1 else 1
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
                page_menu.Sac => PageSac()
                page_menu.Defis => PageDefis()
                page_menu.Garage => PageGarage()
                page_menu.Voyage => PageVoyage()
                page_menu.Marchand => PageMarchand()
            set Affiche = option{Nouveau}
            Interface.AddWidget(Nouveau, player_ui_slot{ZOrder := 10, InputMode := ui_input_mode.All})

    # ---------- Technologies ----------

    # L'écran des technologies, à la façon de Palworld : une rangée par niveau, le niveau à gauche, une carte par
    # technologie avec son prix en points dans le coin, la technologie spéciale dans une colonne violette à droite,
    # et les points qu'il reste en bas à gauche.
    PageTechnologies():canvas =
        Sac := LireSauvegarde(Joueur)
        Niveau := NiveauDe(Sac.Xp)
        Points := PointsRestants(Sac)
        Speciaux := SpeciauxRestants(Sac)
        Ecrans := if (E := Ceil[NiveauMax * 1.0 / (NiveauxParEcran * 1.0)]) then E else 1
        if (Numero > Ecrans) then set Numero = Ecrans
        if (Numero < 1) then set Numero = 1
        Premier := (Numero - 1) * NiveauxParEcran + 1
        Sombre := MakeColorFromSRGBValues(15, 19, 25)
        var Cases:[]canvas_slot = Onglets() + array:
            Poser(color_block{DefaultColor := Sombre, DefaultOpacity := 0.96}, -620.0, -430.0, 1240.0, 860.0, 0)
            Poser(color_block{DefaultColor := MakeColorFromSRGBValues(24, 32, 42), DefaultOpacity := 1.0}, -620.0, -430.0, 1240.0, 96.0, 1)
            Poser(color_block{DefaultColor := CouleurTechno(), DefaultOpacity := 1.0}, -620.0, -334.0, 1240.0, 4.0, 1)
            Poser(Texte("Technologies", 40.0), -590.0, -420.0, 600.0, 56.0, 2)
            Poser(TexteDe("Niveaux {Premier} à {Min(NiveauMax, Premier + NiveauxParEcran - 1)}. Tu es niveau {Niveau}.", 22.0, MakeColorFromSRGBValues(190, 198, 208)), -590.0, -368.0, 800.0, 32.0, 2)
            Poser(TexteDe("Technologie spéciale", 18.0, CouleurSpeciale()), 424.0, -366.0, 190.0, 28.0, 2)
        for (R := 0..NiveauxParEcran - 1, L := Premier + R, L <= NiveauMax):
            Haut := -322.0 + 162.0 * R
            Ouvert := if (L <= Niveau) then true else false
            # Le niveau, à gauche.
            set Cases += array:
                Poser(color_block{DefaultColor := if (Ouvert?) then CouleurTechno() else MakeColorFromSRGBValues(44, 48, 56), DefaultOpacity := if (Ouvert?) then 0.9 else 1.0}, -612.0, Haut, 84.0, 152.0, 1)
                Poser(TexteDe("Niv.", 16.0, if (Ouvert?) then NamedColors.Black else MakeColorFromSRGBValues(150, 156, 166)), -600.0, Haut + 28.0, 70.0, 24.0, 2)
                Poser(TexteDe("{L}", 44.0, if (Ouvert?) then NamedColors.Black else MakeColorFromSRGBValues(150, 156, 166)), -602.0, Haut + 50.0, 80.0, 60.0, 2)
            # La colonne violette de la technologie spéciale.
            set Cases += array{Poser(color_block{DefaultColor := CouleurSpeciale(), DefaultOpacity := 0.35}, 414.0, Haut, 198.0, 152.0, 1)}
            var Rang:int = 0
            for (T : ToutesTechnos, T.Niveau = L):
                if (T.Special?):
                    set Cases += Carte(T, Sac, Niveau, Speciaux, 418.0, Haut + 4.0, 190.0, 144.0)
                else if (Rang < 5):
                    set Cases += Carte(T, Sac, Niveau, Points, -518.0 + 186.0 * Rang, Haut, 178.0, 152.0)
                    set Rang += 1
        # En bas à gauche : ce qu'il reste à dépenser.
        set Cases += array:
            Poser(color_block{DefaultColor := CouleurTechno(), DefaultOpacity := 1.0}, -606.0, 338.0, 22.0, 22.0, 2)
            Poser(Texte("Points de technologie", 20.0), -574.0, 334.0, 250.0, 30.0, 2)
            Poser(TexteDe("{Points}", 28.0, MakeColorFromSRGBValues(120, 230, 235)), -318.0, 328.0, 90.0, 38.0, 2)
            Poser(color_block{DefaultColor := CouleurSpeciale(), DefaultOpacity := 1.0}, -606.0, 374.0, 22.0, 22.0, 2)
            Poser(Texte("Points spéciaux", 20.0), -574.0, 370.0, 250.0, 30.0, 2)
            Poser(TexteDe("{Speciaux}", 28.0, MakeColorFromSRGBValues(200, 150, 255)), -318.0, 364.0, 90.0, 38.0, 2)
        A := button_quiet{DefaultText := TexteLibre("Niveaux avant")}
        A.SetEnabled(if (Numero > 1) then true else false)
        A.OnClick().Subscribe(clic{Menu := Self, Action := action_menu.Precedent, Id := ""}.Quand)
        S := button_quiet{DefaultText := TexteLibre("Niveaux après")}
        S.SetEnabled(if (Numero < Ecrans) then true else false)
        S.OnClick().Subscribe(clic{Menu := Self, Action := action_menu.Suivant, Id := ""}.Quand)
        F := button_loud{DefaultText := TexteLibre("Fermer")}
        F.OnClick().Subscribe(clic{Menu := Self, Action := action_menu.Fermer, Id := ""}.Quand)
        set Cases += array:
            Poser(A, -210.0, 335.0, 270.0, 66.0, 3)
            Poser(S, 70.0, 335.0, 270.0, 66.0, 3)
            Poser(F, 350.0, 335.0, 250.0, 66.0, 3)
        canvas{Slots := Cases}

    # Une carte : le nom, le prix en points dans le coin, ce qu'il faudra pour la fabriquer, et le bouton ou l'état.
    Carte(T:techno, Sac:sauvegarde_joueur, Niveau:int, Bourse:int, X:float, Y:float, Largeur:float, Hauteur:float):[]canvas_slot =
        Connue := if (Connait[Sac, T.Id]) then true else false
        Ouverte := if (T.Niveau <= Niveau, T.Pret?) then true else false
        Payable := if (Ouverte?, not Connue?, Bourse >= T.Points) then true else false
        Fond := 
            if (Connue?) then MakeColorFromSRGBValues(16, 92, 104)
            else if (Ouverte?) then MakeColorFromSRGBValues(52, 58, 68)
            else MakeColorFromSRGBValues(30, 33, 39)
        Encre := if (Connue? or Ouverte?) then NamedColors.White else MakeColorFromSRGBValues(128, 134, 144)
        Pastille := if (T.Special?) then CouleurSpeciale() else CouleurTechno()
        Besoin := "{if (GenreDe[T.Id]) then "Base : " else if (Jeu.EstDesMurs[T.Id]) then "Par morceau : " else ""}{TexteCout(T.Cout)}"
        var Cases:[]canvas_slot = array:
            Poser(color_block{DefaultColor := Fond, DefaultOpacity := 1.0}, X, Y, Largeur, Hauteur, 2)
            Poser(TexteDe(Couper(T.Nom, 13, 3), 17.0, Encre), X + 10.0, Y + 6.0, Largeur - 52.0, 66.0, 3)
            Poser(TexteDe(Couper(Besoin, 24, 2), 13.0, MakeColorFromSRGBValues(176, 184, 194)), X + 10.0, Y + 72.0, Largeur - 16.0, 36.0, 3)
        # Le prix, dans le coin : une pastille de la couleur des points qu'il demande.
        if (not Connue?):
            set Cases += array:
                Poser(color_block{DefaultColor := Pastille, DefaultOpacity := if (Ouverte?) then 1.0 else 0.45}, X + Largeur - 40.0, Y + 6.0, 34.0, 30.0, 3)
                Poser(TexteDe("{T.Points}", 20.0, NamedColors.Black), X + Largeur - 30.0, Y + 8.0, 24.0, 26.0, 4)
        if (Payable?):
            # Un mot court : le texte des boutons est gros, "Débloquer" ne tient pas dans une carte.
            B := button_quiet{DefaultText := TexteLibre("Payer")}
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

    # ---------- Fabrication ----------

    # Des cartes, quatre par rangée : l'image de l'objet, ce qu'il coûte en petites images (ce qu'on a sur ce qu'il faut,
    # en vert ou en rouge), et les boutons. Ce qu'on peut fabriquer tout de suite vient en premier.
    PageFabrication():canvas =
        Sac := LireSauvegarde(Joueur)
        Toutes := Jeu.RecettesConnues(Sac)
        Pretes := for (T : Toutes, Faisable[Sac, T]) do T
        Autres := for (T : Toutes, not Faisable[Sac, T]) do T
        Liste := Pretes + Autres
        ParPage := 8
        Pages := if (P := Ceil[Liste.Length * 1.0 / 8.0]) then Max(1, P) else 1
        if (Numero > Pages) then set Numero = Pages
        if (Numero < 1) then set Numero = 1
        var Cases:[]canvas_slot = Onglets() + array:
            Poser(color_block{DefaultColor := MakeColorFromSRGBValues(15, 19, 25), DefaultOpacity := 0.96}, -620.0, -430.0, 1240.0, 860.0, 0)
            Poser(color_block{DefaultColor := MakeColorFromSRGBValues(24, 32, 42), DefaultOpacity := 1.0}, -620.0, -430.0, 1240.0, 96.0, 1)
            Poser(color_block{DefaultColor := MakeColorFromSRGBValues(110, 220, 120), DefaultOpacity := 1.0}, -620.0, -334.0, 1240.0, 4.0, 1)
            Poser(Texte("Fabriquer", 40.0), -590.0, -420.0, 500.0, 56.0, 2)
            Poser(TexteDe(if (Liste.Length = 0) then "Débloque d'abord une technologie." else "{Pretes.Length} à fabriquer tout de suite, sur {Liste.Length} recettes. Page {Numero} sur {Pages}.", 20.0, MakeColorFromSRGBValues(190, 198, 208)), -590.0, -368.0, 1000.0, 30.0, 2)
        for (I := 0..ParPage - 1, T := Liste[(Numero - 1) * ParPage + I], Colonne := Mod[I, 4], Rang := Quotient[I, 4]):
            set Cases += CarteRecette(Sac, T, -590.0 + 297.0 * Colonne, -318.0 + 318.0 * Rang)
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
        Creer := button_quiet{DefaultText := TexteLibre("Créer")}
        Creer.SetEnabled(Pret)
        Creer.OnClick().Subscribe(clic{Menu := Self, Action := action_menu.Fabriquer, Id := T.Id}.Quand)
        var Cases:[]canvas_slot = array:
            Poser(Image(Icones.T_case, MakeColorFromSRGBValues(34, 40, 49)), X, Y, 289.0, 310.0, 1)
            Poser(Image(Icones.T_bord, if (Pret?) then Vert else MakeColorFromSRGBValues(70, 78, 90)), X, Y, 289.0, 310.0, 2)
            Poser(TexteAligne(Couper("{T.Nom}{if (T.Quantite > 1) then " x{T.Quantite}" else ""}", 15, 2), 20.0, NamedColors.White, text_justification.Left), X + 112.0, Y + 12.0, 170.0, 54.0, 4)
            Poser(TexteAligne(Couper(Etat, 22, 2), 15.0, if (Pret?) then Vert else if (DejaFait?) then Gris else MakeColorFromSRGBValues(255, 190, 110), text_justification.Left), X + 112.0, Y + 66.0, 170.0, 40.0, 4)
            Poser(Creer, X + 10.0, Y + 212.0, if (Jeu.UnSeul[T.Id]) then 269.0 else 150.0, 44.0, 5)
        if (not Jeu.UnSeul[T.Id]):
            Tout := button_quiet{DefaultText := TexteLibre("Max")}
            Tout.SetEnabled(Pret)
            Tout.OnClick().Subscribe(clic{Menu := Self, Action := action_menu.FabriquerMax, Id := T.Id}.Quand)
            set Cases += array:
                Poser(Tout, X + 166.0, Y + 212.0, 113.0, 44.0, 5)
                Poser(TexteAligne("x{Combien(Sac, T.Id)}", 18.0, NamedColors.White, text_justification.Right), X + 12.0, Y + 82.0, 94.0, 24.0, 5)
        # Une chaîne peut refaire l'objet toute seule, chaque minute.
        if (not Jeu.UnSeul[T.Id], Boucles[T.Station], Jeu.Base().Nombre(T.Station) > 0):
            EnBoucle := if (Jeu.Dans[Sac.EnBoucle, T.Id]) then true else false
            Auto := button_quiet{DefaultText := TexteLibre(if (EnBoucle?) then "Arrêt" else "Auto")}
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
                set Cases += array{Poser(Image(Vue, NamedColors.White), Ix, Iy, 38.0, 38.0, 3)}
            else:
                set Cases += array{Poser(TexteAligne(if (L := NomObjet(C.Id).Slice[0, 2]) then L else "?", 16.0, Gris, text_justification.Center), Ix, Iy + 8.0, 38.0, 22.0, 3)}
            set Cases += array{Poser(TexteAligne("{if (Ai > 99) then "99+" else "{Ai}"}/{C.Nombre}", 16.0, if (Ai >= C.Nombre) then Vert else Rouge, text_justification.Left), Ix + 39.0, Iy + 8.0, 52.0, 24.0, 4)}
        Cases

    # ---------- Construction ----------

    # Des cartes, cinq par rangée : la photo du modèle, ce qu'il coûte en petites images, combien on en a posé.
    # La première carte sert à démonter.
    PageConstruction():canvas =
        Sac := LireSauvegarde(Joueur)
        Liste := Jeu.PiecesConnues(Sac)
        ParPage := 10
        Pages := if (P := Ceil[(Liste.Length + 1) * 1.0 / 10.0]) then Max(1, P) else 1
        if (Numero > Pages) then set Numero = Pages
        if (Numero < 1) then set Numero = 1
        var Cases:[]canvas_slot = Onglets() + array:
            Poser(color_block{DefaultColor := MakeColorFromSRGBValues(15, 19, 25), DefaultOpacity := 0.96}, -620.0, -430.0, 1240.0, 860.0, 0)
            Poser(color_block{DefaultColor := MakeColorFromSRGBValues(24, 32, 42), DefaultOpacity := 1.0}, -620.0, -430.0, 1240.0, 96.0, 1)
            Poser(color_block{DefaultColor := MakeColorFromSRGBValues(255, 170, 60), DefaultOpacity := 1.0}, -620.0, -334.0, 1240.0, 4.0, 1)
            Poser(Texte("Construire", 40.0), -590.0, -420.0, 500.0, 56.0, 2)
            Poser(TexteDe(if (Liste.Length = 0) then "Débloque d'abord un établi ou la construction en bois." else "Choisis, puis vise l'endroit dans ta base. Page {Numero} sur {Pages}.", 20.0, MakeColorFromSRGBValues(190, 198, 208)), -590.0, -368.0, 1000.0, 30.0, 2)
        for (I := 0..ParPage - 1, Colonne := Mod[I, 5], Etage := Quotient[I, 5]):
            Rang := (Numero - 1) * ParPage + I
            X := -590.0 + 237.5 * Colonne
            Y := -318.0 + 318.0 * Etage
            if (Rang = 0):
                set Cases += CarteDemonter(X, Y)
            else if (G := Liste[Rang - 1]):
                set Cases += CartePiece(Sac, G, X, Y)
        set Cases += Pied(if (Numero > 1) then true else false, if (Numero < Pages) then true else false, "Page précédente", "Page suivante")
        canvas{Slots := Cases}

    CarteDemonter(X:float, Y:float):[]canvas_slot =
        Rouge := MakeColorFromSRGBValues(255, 120, 110)
        B := button_quiet{DefaultText := TexteLibre("Démonter")}
        B.OnClick().Subscribe(clic{Menu := Self, Action := action_menu.Construire, Id := ""}.Quand)
        array:
            Poser(Image(Icones.T_case, MakeColorFromSRGBValues(34, 40, 49)), X, Y, 229.0, 310.0, 1)
            Poser(Image(Icones.T_bord, Rouge), X, Y, 229.0, 310.0, 2)
            Poser(TexteAligne("X", 80.0, Rouge, text_justification.Center), X + 59.0, Y + 14.0, 110.0, 100.0, 3)
            Poser(TexteAligne("Démonter", 19.0, NamedColors.White, text_justification.Center), X + 8.0, Y + 124.0, 213.0, 26.0, 4)
            Poser(TexteAligne("Récupère un morceau\nde ta base, sans perte", 14.0, MakeColorFromSRGBValues(190, 198, 208), text_justification.Center), X + 8.0, Y + 170.0, 213.0, 44.0, 4)
            Poser(B, X + 8.0, Y + 256.0, 213.0, 42.0, 5)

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
        B := button_quiet{DefaultText := TexteLibre("Poser")}
        B.SetEnabled(Possible)
        B.OnClick().Subscribe(clic{Menu := Self, Action := action_menu.Construire, Id := G.Id}.Quand)
        Etat := if (Trop?) then "{G.Maxi} au maximum" else if (Reserve > 0) then "{Reserve} en réserve" else if (G.Maxi < 50) then "{Posees} sur {G.Maxi}" else if (Posees > 0) then "{Posees} posé{if (Posees > 1) then "s" else ""}" else ""
        var Cases:[]canvas_slot = array:
            Poser(Image(Icones.T_case, MakeColorFromSRGBValues(34, 40, 49)), X, Y, 229.0, 310.0, 1)
            Poser(Image(Icones.T_bord, if (Possible?) then Vert else MakeColorFromSRGBValues(70, 78, 90)), X, Y, 229.0, 310.0, 2)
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
                    set Cases += array{Poser(Image(Vue, NamedColors.White), Ix, Iy, 30.0, 30.0, 3)}
                else:
                    set Cases += array{Poser(TexteAligne(if (L := NomObjet(C.Id).Slice[0, 2]) then L else "?", 14.0, Gris, text_justification.Center), Ix, Iy + 5.0, 30.0, 20.0, 3)}
                set Cases += array{Poser(TexteAligne("{if (Ai > 99) then "99+" else "{Ai}"}/{C.Nombre}", 13.0, if (Ai >= C.Nombre) then Vert else Rouge, text_justification.Left), Ix + 31.0, Iy + 6.0, 42.0, 22.0, 4)}
        Cases

    NombreDePages(Lignes:int)<transacts>:int =
        if (P := Ceil[Lignes * 1.0 / (LignesParPage * 1.0)]) then P else 1

    # ---------- Équipement ----------

    # Des cartes, comme pour fabriquer : l'image, ce que c'est, et un à trois boutons.
    # Pour une arme : la porter ou la ranger, l'améliorer à la forge (son prix en petites images), la recharger.
    PageEquipement():canvas =
        Sac := LireSauvegarde(Joueur)
        Armes := for (Id : ArmesPortees, Combien(Sac, Id) > 0) do Id
        Neuves := for (A : ArmesNouvelles, Combien(Sac, A.Id) > 0) do A.Id
        Jets := for (A : ArmesDeJet + JetsNouveaux, Combien(Sac, A.Id) > 0) do A.Id
        Fleches := for (Id : Fleches4, Combien(Sac, Id) > 0) do Id
        Effets := for (Id : array{"effet_feu", "effet_electricite", "effet_acide", "effet_froid"}, Combien(Sac, Id) > 0) do Id
        Manger := for (P : Prises, Combien(Sac, P.Id) > 0) do P.Id
        Divers := for (Id : array{"gourde", "antidote"}, Combien(Sac, Id) > 0) do Id
        Gadgets := for (Id : array{"jumelles", "drone_eclaireur", "detecteur_de_metaux", "scanner", "cape_optique"}, Combien(Sac, Id) > 0) do Id
        Liste := Manger + Divers + Neuves + Armes + Jets + Fleches + Effets + Gadgets
        ParPage := 8
        Pages := if (P := Ceil[Liste.Length * 1.0 / 8.0]) then Max(1, P) else 1
        if (Numero > Pages) then set Numero = Pages
        if (Numero < 1) then set Numero = 1
        var Cases:[]canvas_slot = Onglets() + array:
            Poser(color_block{DefaultColor := MakeColorFromSRGBValues(15, 19, 25), DefaultOpacity := 0.96}, -620.0, -430.0, 1240.0, 860.0, 0)
            Poser(color_block{DefaultColor := MakeColorFromSRGBValues(24, 32, 42), DefaultOpacity := 1.0}, -620.0, -430.0, 1240.0, 96.0, 1)
            Poser(color_block{DefaultColor := MakeColorFromSRGBValues(80, 160, 255), DefaultOpacity := 1.0}, -620.0, -334.0, 1240.0, 4.0, 1)
            Poser(Texte("Équipement", 40.0), -590.0, -420.0, 500.0, 56.0, 2)
            Poser(TexteDe(if (Liste.Length = 0) then "Rien à équiper pour le moment : fabrique une arme ou un repas." else "{Sac.Equipement.Length} objet{if (Sac.Equipement.Length > 1) then "s" else ""} dans la barre sur {Emplacements(Sac)}. La forge demande un établi dans ta base. Page {Numero} sur {Pages}.", 20.0, MakeColorFromSRGBValues(190, 198, 208)), -590.0, -368.0, 1100.0, 30.0, 2)
        for (I := 0..ParPage - 1, Id := Liste[(Numero - 1) * ParPage + I], Colonne := Mod[I, 4], Etage := Quotient[I, 4]):
            X := -590.0 + 297.0 * Colonne
            Y := -318.0 + 318.0 * Etage
            Rien:[]ingredient = array{}
            if (Jeu.Dans[Manger, Id]):
                set Cases += CarteObjet(Sac, Id, "{NomObjet(Id)} x{Combien(Sac, Id)}", "Repas ou soin", Rien, array{("Prendre", true, clic{Menu := Self, Action := action_menu.Prendre, Id := Id})}, X, Y)
            else if (Jeu.Dans[Gadgets, Id]):
                set Cases += CarteObjet(Sac, Id, NomObjet(Id), "Appareil", Rien, array{("Utiliser", true, clic{Menu := Self, Action := action_menu.Gadget, Id := Id})}, X, Y)
            else if (Jeu.Dans[Effets, Id]):
                Choisi := if (Sac.EffetArme = Id) then true else false
                set Cases += CarteObjet(Sac, Id, NomObjet(Id), if (Choisi?) then "En service sur toutes tes armes" else "Sur toutes tes armes, un seul à la fois", Rien, array{(if (Choisi?) then "Retirer" else "Utiliser", true, clic{Menu := Self, Action := action_menu.Effet, Id := if (Choisi?) then "" else Id})}, X, Y)
            else if (Jeu.Dans[Armes, Id] or Jeu.Dans[Neuves, Id]):
                Porte := if (Jeu.Dans[Sac.Equipement, Id]) then true else false
                Place := if (Sac.Equipement.Length < Emplacements(Sac)) then true else false
                Forge := (if (RangForge(Sac, Id) >= 5) then "Forge" else "+{RangForge(Sac, Id) + 1}", true, clic{Menu := Self, Action := action_menu.Ameliorer, Id := Id})
                var Boutons:[]tuple(string, logic, clic) = array{(if (Porte?) then "Ranger" else if (Place?) then "Porter" else "Plein", if (Porte? or Place?) then true else false, clic{Menu := Self, Action := action_menu.Porter, Id := Id}), Forge}
                var Detail:string = if (Porte?) then "Dans la barre" else "Dans le sac"
                if (A := ArmePorteeDe[Id], A.Munition <> ""):
                    Stock := Combien(Sac, A.Munition)
                    set Detail = "{Detail}. {Stock} {NomObjet(A.Munition)}"
                    set Boutons += array{("Balles", if (Porte?, Stock > 0) then true else false, clic{Menu := Self, Action := action_menu.Charger, Id := A.Munition})}
                set Cases += CarteObjet(Sac, Id, NomForge(Sac, Id, NomObjet(Id)), Detail, Jeu.CoutForge(Sac, Id), Boutons, X, Y)
            else if (Jeu.Dans[Jets, Id]):
                Choisie := if (Sac.ArmeDeJet = Id) then true else false
                set Cases += CarteObjet(Sac, Id, "{NomForge(Sac, Id, NomObjet(Id))}{if (Combien(Sac, Id) > 1) then " x{Combien(Sac, Id)}" else ""}", if (Choisie?) then "Prête : viser pour lancer" else "Arme à lancer", Jeu.CoutForge(Sac, Id), array{(if (Choisie?) then "Choisie" else "Choisir", if (Choisie?) then false else true, clic{Menu := Self, Action := action_menu.Jet, Id := Id}), (if (RangForge(Sac, Id) >= 5) then "Forge" else "+{RangForge(Sac, Id) + 1}", true, clic{Menu := Self, Action := action_menu.Ameliorer, Id := Id})}, X, Y)
            else if (Jeu.Dans[Fleches, Id]):
                Choisie := if (Sac.FlecheSpeciale = Id) then true else false
                set Cases += CarteObjet(Sac, Id, "{NomObjet(Id)} x{Combien(Sac, Id)}", if (Choisie?) then "En service : une par tir réussi" else "Une par tir réussi", Rien, array{(if (Choisie?) then "Retirer" else "Utiliser", true, clic{Menu := Self, Action := action_menu.Fleche, Id := if (Choisie?) then "" else Id})}, X, Y)
            else if (Id = "antidote"):
                set Cases += CarteObjet(Sac, Id, "Antidote x{Combien(Sac, Id)}", "Soigne l'infection, +20 vie", Rien, array{("Prendre", true, clic{Menu := Self, Action := action_menu.Antidote, Id := Id})}, X, Y)
            else:
                set Cases += CarteObjet(Sac, Id, NomObjet(Id), "+25 vie contre 1 eau. Tu as {Combien(Sac, "eau")} eau.", Rien, array{("Boire", if (Combien(Sac, "eau") > 0) then true else false, clic{Menu := Self, Action := action_menu.Boire, Id := Id})}, X, Y)
        set Cases += Pied(if (Numero > 1) then true else false, if (Numero < Pages) then true else false, "Page précédente", "Page suivante")
        canvas{Slots := Cases}

    # Une carte d'équipement. Cout : le prix de la prochaine amélioration à la forge, s'il y en a une.
    CarteObjet(Sac:sauvegarde_joueur, Id:string, Titre:string, Detail:string, Cout:[]ingredient, Boutons:[]tuple(string, logic, clic), X:float, Y:float):[]canvas_slot =
        CarteAvecPrix(Sac, Id, Titre, Detail, if (RangForge(Sac, Id) >= 5) then "Reforger :" else "Améliorer :", Cout, Boutons, X, Y)

    # La même carte, avec le mot qui annonce le prix : « Améliorer : », « Prix : ».
    CarteAvecPrix(Sac:sauvegarde_joueur, Id:string, Titre:string, Detail:string, TitreCout:string, Cout:[]ingredient, Boutons:[]tuple(string, logic, clic), X:float, Y:float):[]canvas_slot =
        Vert := MakeColorFromSRGBValues(110, 220, 120)
        Rouge := MakeColorFromSRGBValues(255, 120, 110)
        Gris := MakeColorFromSRGBValues(150, 158, 170)
        DansBarre := if (Jeu.Dans[Sac.Equipement, Id]) then true else false
        var Cases:[]canvas_slot = array:
            Poser(Image(Icones.T_case, MakeColorFromSRGBValues(34, 40, 49)), X, Y, 289.0, 310.0, 1)
            Poser(Image(Icones.T_bord, if (DansBarre?) then NamedColors.Gold else MakeColorFromSRGBValues(70, 78, 90)), X, Y, 289.0, 310.0, 2)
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
                    set Cases += array{Poser(Image(Vue, NamedColors.White), Ix, Iy, 32.0, 32.0, 3)}
                else:
                    set Cases += array{Poser(TexteAligne(if (L := NomObjet(C.Id).Slice[0, 2]) then L else "?", 14.0, Gris, text_justification.Center), Ix, Iy + 6.0, 32.0, 20.0, 3)}
                set Cases += array{Poser(TexteAligne("{if (Ai > 99) then "99+" else "{Ai}"}/{C.Nombre}", 15.0, if (Ai >= C.Nombre) then Vert else Rouge, text_justification.Left), Ix + 34.0, Iy + 6.0, 55.0, 22.0, 4)}
        # Le premier bouton sur toute la largeur, les deux suivants côte à côte dessous.
        for (I -> D : Boutons, I < 3):
            B := button_quiet{DefaultText := TexteLibre(D(0))}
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

    # ---------- Défis du jour ----------

    PageDefis():canvas =
        Sac := LireSauvegarde(Joueur)
        Niveau := NiveauDe(Sac.Xp)
        Reste := MinutesAvantDemain()
        Serie := Jeu.Defis().Serie(Sac)
        Heures := if (H := Quotient[Reste, 60]) then H else 0
        Minutes := if (M := Mod[Reste, 60]) then M else 0
        var Cases:[]canvas_slot = Cadre("Défis du jour", "Les mêmes pour tout le monde. Nouveaux défis dans {Heures} h {Minutes} min.")
        for (I -> L : Jeu.Defis().Lignes(Joueur)):
            Haut := -290.0 + 120.0 * I
            Fait := L(3)
            Couleur := if (Fait?) then MakeColorFromSRGBValues(120, 220, 130) else NamedColors.White
            Part := (L(1) * 1.0) / (Max(1, L(2)) * 1.0)
            set Cases += array:
                Poser(color_block{DefaultColor := MakeColorFromSRGBValues(34, 38, 44), DefaultOpacity := 1.0}, -590.0, Haut, 1180.0, 108.0, 1)
                Poser(TexteDe(L(0), 28.0, Couleur), -570.0, Haut + 8.0, 820.0, 40.0, 2)
                Poser(TexteDe("Récompense : {Jeu.Defis().XpDe(Niveau)} XP et {Jeu.Defis().PiecesDe(Niveau)} pièces", 20.0, MakeColorFromSRGBValues(176, 184, 194)), -570.0, Haut + 50.0, 820.0, 30.0, 2)
                Poser(TexteDe(if (Fait?) then "FAIT" else "{L(1)} / {L(2)}", 30.0, Couleur), 300.0, Haut + 14.0, 270.0, 44.0, 2)
                Poser(color_block{DefaultColor := MakeColorFromSRGBValues(60, 66, 74), DefaultOpacity := 1.0}, -570.0, Haut + 88.0, 1140.0, 8.0, 2)
                Poser(color_block{DefaultColor := if (Fait?) then MakeColorFromSRGBValues(120, 220, 130) else NamedColors.Gold, DefaultOpacity := 1.0}, -570.0, Haut + 88.0, Max(1.0, 1140.0 * Part), 8.0, 3)
        Faits := Jeu.Defis().Faits(Sac)
        set Cases += array:
            Poser(TexteDe("Les trois défis ({Faits}/3) : +1 point de technologie, et une prime de pièces qui grossit avec la série.", 22.0, CouleurTechno()), -590.0, 84.0, 1180.0, 34.0, 2)
            Poser(TexteDe(if (Serie > 0) then "Série en cours : {Serie} jour{if (Serie > 1) then "s" else ""} de suite. Au 7e jour : +1 point spécial." else "Fais les trois plusieurs jours de suite : au 7e jour, +1 point spécial.", 22.0, CouleurSpeciale()), -590.0, 122.0, 1180.0, 34.0, 2)
        set Cases += Pied(false, false, "Page précédente", "Page suivante")
        canvas{Slots := Cases}

    # ---------- Sac : tout ce qu'on a, en trois colonnes ----------

    # L'inventaire, à la façon de Palworld : à gauche la barre Fortnite (ce qu'on a sous la main, touches 1 à 5), à côté le sac.
    # « + » sur une case du sac met l'objet dans la barre ; « X » dans la barre le renvoie au sac.
    PageSac():canvas =
        Sac := LireSauvegarde(Joueur)
        Portees := for (Id : ArmesPortees + (for (A : ArmesNouvelles) do A.Id), Combien(Sac, Id) > 0, not Jeu.Dans[Sac.Equipement, Id]) do Id
        Jets := for (A : ArmesDeJet + JetsNouveaux, Combien(Sac, A.Id) > 0) do A.Id
        Repas := for (P : Prises, Combien(Sac, P.Id) > 0) do P.Id
        Matieres := for (Id : Bruts + Composants, Combien(Sac, Id) > 0) do Id
        Liste := Portees + Jets + Repas + Matieres
        ParPage := 24
        Pages := if (P := Ceil[Liste.Length * 1.0 / 24.0]) then Max(1, P) else 1
        if (Numero > Pages) then set Numero = Pages
        if (Numero < 1) then set Numero = 1
        Contenance := Jeu.Capacite(Sac)
        Places := Emplacements(Sac)
        Libre := if (Sac.Equipement.Length < Places) then true else false
        var Cases:[]canvas_slot = Onglets() + array:
            Poser(color_block{DefaultColor := MakeColorFromSRGBValues(15, 19, 25), DefaultOpacity := 0.96}, -620.0, -430.0, 1240.0, 860.0, 0)
            Poser(color_block{DefaultColor := MakeColorFromSRGBValues(24, 32, 42), DefaultOpacity := 1.0}, -620.0, -430.0, 1240.0, 96.0, 1)
            Poser(color_block{DefaultColor := NamedColors.Gold, DefaultOpacity := 1.0}, -620.0, -334.0, 1240.0, 4.0, 1)
            Poser(Texte("Inventaire", 40.0), -590.0, -420.0, 400.0, 56.0, 2)
            Poser(TexteDe("{Liste.Length} sorte{if (Liste.Length > 1) then "s" else ""} d'objets, {Contenance} de chaque matériau au maximum.{if (Pages > 1) then " Page {Numero} sur {Pages}." else ""}", 20.0, MakeColorFromSRGBValues(190, 198, 208)), -590.0, -368.0, 860.0, 30.0, 2)
            Poser(Image(if (T := IconeDe["piece"]) then T else Icones.T_pastille, if (IconeDe["piece"]) then NamedColors.White else NamedColors.Gold), 330.0, -412.0, 52.0, 52.0, 2)
            Poser(TexteDe("{Combien(Sac, "piece")}", 36.0, NamedColors.Gold), 392.0, -412.0, 210.0, 50.0, 2)
            # La barre Fortnite
            Poser(TexteDe("BARRE FORTNITE", 20.0, NamedColors.Gold), -590.0, -322.0, 280.0, 28.0, 2)
            Poser(TexteDe("SAC", 20.0, NamedColors.Gold), -295.0, -322.0, 200.0, 28.0, 2)
        for (I := 0..4):
            Y := -290.0 + 121.0 * I
            if (Id := Sac.Equipement[I]):
                set Cases += CaseDeBarre(Sac, Id, I + 1, Y)
            else:
                Ferme := if (I >= Places) then true else false
                set Cases += array:
                    Poser(Image(Icones.T_case, MakeColorFromSRGBValues(24, 29, 36)), -590.0, Y, 280.0, 113.0, 1)
                    Poser(TexteAligne(if (Ferme?) then "Case fermée\nIl faut l'Étui supplémentaire" else "{I + 1}   Vide", 16.0, MakeColorFromSRGBValues(120, 128, 140), text_justification.Left), -572.0, Y + 34.0, 250.0, 50.0, 2)
        for (I := 0..ParPage - 1, Colonne := Mod[I, 6], Rang := Quotient[I, 6]):
            X := -295.0 + 147.5 * Colonne
            Y := -290.0 + 154.0 * Rang
            if (Id := Liste[(Numero - 1) * ParPage + I]):
                set Cases += CaseObjet(Sac, Id, Contenance, Libre, X, Y)
            else:
                set Cases += array{Poser(Image(Icones.T_case, MakeColorFromSRGBValues(24, 29, 36)), X, Y, 139.0, 148.0, 1)}
        set Cases += Pied(if (Numero > 1) then true else false, if (Numero < Pages) then true else false, "Page précédente", "Page suivante")
        canvas{Slots := Cases}

    # Une case de la barre Fortnite : l'image, le nom, la touche, et « X » pour renvoyer l'objet au sac.
    CaseDeBarre(Sac:sauvegarde_joueur, Id:string, Touche:int, Y:float):[]canvas_slot =
        Teinte := CouleurRarete(RareteDe(Id))
        Retirer := button_quiet{DefaultText := TexteLibre("X")}
        Retirer.OnClick().Subscribe(clic{Menu := Self, Action := action_menu.Porter, Id := Id}.Quand)
        var Cases:[]canvas_slot = array:
            Poser(Image(Icones.T_case, MakeColorFromSRGBValues(34, 40, 49)), -590.0, Y, 280.0, 113.0, 1)
            Poser(Image(Icones.T_bord, if (Jeu.Dans[Bruts, Id] or Jeu.Dans[Composants, Id]) then Teinte else NamedColors.Gold), -590.0, Y, 280.0, 113.0, 2)
            Poser(TexteAligne("{Touche}", 15.0, NamedColors.Gold, text_justification.Left), -580.0, Y + 6.0, 20.0, 20.0, 5)
            Poser(TexteAligne(Couper(NomForge(Sac, Id, NomObjet(Id)), 20, 2), 16.0, NamedColors.White, text_justification.Left), -488.0, Y + 12.0, 172.0, 46.0, 4)
            # Un bouton plus étroit que 96 ne montre plus son texte.
            Poser(Retirer, -420.0, Y + 62.0, 100.0, 42.0, 6)
        if (T := Jeu.ImagePour[Joueur, Id]):
            set Cases += array{Poser(Image(T, NamedColors.White), -580.0, Y + 14.0, 86.0, 86.0, 3)}
        else:
            Nom := NomObjet(Id)
            set Cases += array:
                Poser(color_block{DefaultColor := Teinte, DefaultOpacity := 0.22}, -576.0, Y + 18.0, 78.0, 78.0, 3)
                Poser(TexteAligne(if (L := Nom.Slice[0, 1]) then L else "?", 44.0, Teinte, text_justification.Center), -576.0, Y + 26.0, 78.0, 60.0, 4)
        Cases

    # Une case du sac. Sans image pour l'objet, sa première lettre dans un carré de couleur.
    CaseObjet(Sac:sauvegarde_joueur, Id:string, Contenance:int, Libre:logic, X:float, Y:float):[]canvas_slot =
        Nombre := Combien(Sac, Id)
        Matiere := if (Jeu.Dans[Bruts, Id] or Jeu.Dans[Composants, Id]) then true else false
        # La couleur de rareté est celle des matériaux ; le reste a un contour gris, et l'or dit « dans la barre ».
        Teinte := CouleurRarete(if (Matiere?) then RareteDe(Id) else 0)
        Plein := if (Matiere?, Nombre >= Contenance) then true else false
        DansBarre := if (Jeu.Dans[Sac.Equipement, Id]) then true else false
        Mettre := button_quiet{DefaultText := TexteLibre("+")}
        Mettre.SetEnabled(if (Libre?, not DansBarre?) then true else false)
        Mettre.OnClick().Subscribe(clic{Menu := Self, Action := action_menu.Porter, Id := Id}.Quand)
        var Cases:[]canvas_slot = array:
            Poser(Image(Icones.T_case, MakeColorFromSRGBValues(34, 40, 49)), X, Y, 139.0, 148.0, 1)
            Poser(Image(Icones.T_bord, if (DansBarre?) then NamedColors.Gold else Teinte), X, Y, 139.0, 148.0, 2)
            Poser(TexteAligne(Couper(NomForge(Sac, Id, NomObjet(Id)), 18, 1), 13.0, MakeColorFromSRGBValues(214, 220, 228), text_justification.Center), X + 4.0, Y + 84.0, 131.0, 20.0, 4)
            # « + » : mettre dans la barre Fortnite. Sur toute la largeur : plus étroit, un bouton ne montre plus son texte.
            Poser(Mettre, X + 8.0, Y + 105.0, 123.0, 38.0, 6)
        # Le nombre, pour ce qui se compte. Plein : il passe en or, avec « MAX » dans le coin.
        if (Nombre > 1 or Matiere?):
            set Cases += array{Poser(TexteAligne("{Nombre}", 22.0, if (Plein?) then NamedColors.Gold else NamedColors.White, text_justification.Right), X + 6.0, Y + 54.0, 125.0, 30.0, 5)}
        if (Plein?):
            set Cases += array{Poser(TexteAligne("MAX", 13.0, NamedColors.Gold, text_justification.Right), X + 60.0, Y + 8.0, 69.0, 20.0, 5)}
        if (T := Jeu.ImagePour[Joueur, Id]):
            set Cases += array{Poser(Image(T, NamedColors.White), X + 30.0, Y + 6.0, 78.0, 78.0, 3)}
        else:
            Nom := NomObjet(Id)
            set Cases += array:
                Poser(color_block{DefaultColor := Teinte, DefaultOpacity := 0.22}, X + 36.0, Y + 10.0, 68.0, 68.0, 3)
                Poser(TexteAligne(if (L := Nom.Slice[0, 1]) then L else "?", 40.0, Teinte, text_justification.Center), X + 36.0, Y + 16.0, 68.0, 56.0, 4)
        Cases

    Image(Laquelle:texture, Teinte:color):texture_block =
        texture_block{DefaultImage := Laquelle, DefaultTint := Teinte}

    TexteAligne(Contenu:string, Taille:float, Couleur:color, Cote:text_justification):text_block =
        text_block{DefaultText := TexteLibre(Contenu), DefaultTextColor := Couleur, DefaultTextSize := Taille, DefaultJustification := Cote, DefaultShadowOffset := option{(/UnrealEngine.com/Temporary/UI:)vector2{X := 1.5, Y := 1.5}}, DefaultShadowColor := NamedColors.Black, DefaultShadowOpacity := 0.9}

    # ---------- Garage et voyages ----------

    PageGarage():canvas =
        Sac := LireSauvegarde(Joueur)
        Liste := for (V : Vehicules, Combien(Sac, V.Id) > 0) do V
        Pages := if (P := Ceil[Liste.Length * 1.0 / 8.0]) then Max(1, P) else 1
        if (Numero > Pages) then set Numero = Pages
        if (Numero < 1) then set Numero = 1
        Essence := Combien(Sac, "essence")
        var Cases:[]canvas_slot = Entete("Garage", if (Liste.Length = 0) then "Aucun véhicule. Ils se fabriquent dans la page Craft, près du garage." else "Le véhicule arrive devant le garage. Tu as {Essence} essence. Page {Numero} sur {Pages}.", MakeColorFromSRGBValues(255, 170, 60))
        Rien:[]ingredient = array{}
        for (I := 0..7, V := Liste[(Numero - 1) * 8 + I], Colonne := Mod[I, 4], Etage := Quotient[I, 4]):
            Plein := if (Essence >= V.Essence) then true else false
            set Cases += CarteAvecPrix(Sac, V.Id, NomObjet(V.Id), if (V.Essence = 0) then "Roule sans essence" else "Vie : {if (N := Floor[V.Vie]) then N else 0}", "Par sortie :", if (V.Essence > 0) then array{ingredient{Id := "essence", Nombre := V.Essence}} else Rien, array{(if (Plein?) then "Sortir" else "Pas d'essence", Plein, clic{Menu := Self, Action := action_menu.Sortir, Id := V.Id})}, -590.0 + 297.0 * Colonne, -318.0 + 318.0 * Etage)
        set Cases += Pied(if (Numero > 1) then true else false, if (Numero < Pages) then true else false, "Page précédente", "Page suivante")
        canvas{Slots := Cases}

    # Le haut d'une page en cartes : fond sombre, titre, sous-titre et trait de couleur.
    Entete(Titre:string, SousTitre:string, Trait:color):[]canvas_slot =
        Onglets() + array:
            Poser(color_block{DefaultColor := MakeColorFromSRGBValues(15, 19, 25), DefaultOpacity := 0.96}, -620.0, -430.0, 1240.0, 860.0, 0)
            Poser(color_block{DefaultColor := MakeColorFromSRGBValues(24, 32, 42), DefaultOpacity := 1.0}, -620.0, -430.0, 1240.0, 96.0, 1)
            Poser(color_block{DefaultColor := Trait, DefaultOpacity := 1.0}, -620.0, -334.0, 1240.0, 4.0, 1)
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
                        Bouton := if (R = 0) then "Épuisé" else if (not Loge?) then "Sac plein" else "Acheter"
                        set Cases += CarteAvecPrix(Sac, V.Quoi.Id, "{NomObjet(V.Quoi.Id)} x{V.Quoi.Lot}", "{if (V.Affaire?) then "L'affaire du jour ! " else ""}Encore {R} lot{if (R > 1) then "s" else ""}. Tu en as {Combien(Sac, V.Quoi.Id)}.", "Prix :", array{ingredient{Id := "piece", Nombre := V.Prix}}, array{(Bouton, if (R > 0, Assez?, Loge?) then true else false, clic{Menu := Self, Action := action_menu.Acheter, Id := V.Quoi.Id})}, X, Y)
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
        B := button_quiet{DefaultText := TexteLibre("Broyer")}
        B.OnClick().Subscribe(clic{Menu := Self, Action := action_menu.Broyer, Id := Id}.Quand)
        var Cases:[]canvas_slot = array:
            Poser(Image(Icones.T_case, MakeColorFromSRGBValues(34, 40, 49)), X, Y, 289.0, 310.0, 1)
            Poser(Image(Icones.T_bord, MakeColorFromSRGBValues(70, 78, 90)), X, Y, 289.0, 310.0, 2)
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
                set Cases += array{Poser(Image(Vue, NamedColors.White), Ix, Iy, 32.0, 32.0, 3)}
            else:
                set Cases += array{Poser(TexteAligne(if (L := NomObjet(C.Id).Slice[0, 2]) then L else "?", 14.0, Gris, text_justification.Center), Ix, Iy + 6.0, 32.0, 20.0, 3)}
            set Cases += array{Poser(TexteAligne("+{C.Nombre}", 15.0, Vert, text_justification.Left), Ix + 34.0, Iy + 6.0, 55.0, 22.0, 4)}
        Cases

    # ---------- Morceaux d'écran ----------

    # Le haut des pages en lignes (défis, téléporteur) : le même habillage sombre que les pages en cartes.
    Cadre(Titre:string, SousTitre:string):[]canvas_slot =
        Entete(Titre, SousTitre, MakeColorFromSRGBValues(204, 58, 16))

    # Les six pages, au-dessus du cadre.
    Onglets():[]canvas_slot =
        for (I -> O : array{(page_menu.Technologies, "Technos", action_menu.VersTechnologies), (page_menu.Fabrication, "Craft", action_menu.VersFabrication), (page_menu.Construction, "Bâtir", action_menu.VersConstruction), (page_menu.Equipement, "Équiper", action_menu.VersEquipement), (page_menu.Sac, "Sac", action_menu.VersSac), (page_menu.Defis, "Défis", action_menu.VersDefis)}):
            B := button_regular{DefaultText := TexteLibre(O(1))}
            B.SetEnabled(if (O(0) = Page) then false else true)
            B.OnClick().Subscribe(clic{Menu := Self, Action := O(2), Id := ""}.Quand)
            # La largeur suit le mot (le texte des boutons est gros) : six onglets tiennent ainsi dans la largeur du cadre.
            Poser(B, LargeurOnglets(I), -500.0, LargeurOnglets(I + 1) - LargeurOnglets(I) - 5.0, 62.0, 3)

    # Où commence l'onglet de rang donné : 54 de marge et 28,6 par lettre, pour « Technos, Craft, Bâtir, Équiper, Sac, Défis ».
    LargeurOnglets(Rang:int)<transacts>:float =
        var X:float = -620.0
        for (I -> Lettres : array{7, 5, 5, 7, 3, 5}, I < Rang):
            set X += 54.0 + 28.6 * Lettres
        X

    Ligne(Rang:int, Titre:string, Detail:string, Bouton:string, Actif:logic, Clic:clic):[]canvas_slot =
        Haut := -300.0 + 96.0 * Rang
        B := button_regular{DefaultText := TexteLibre(Bouton)}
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
                Poser(Image(Icones.T_case, MakeColorFromSRGBValues(34, 40, 49)), -590.0, Haut - 2.0, 80.0, 80.0, 1)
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
            B := button_regular{DefaultText := TexteLibre(D(0))}
            B.SetEnabled(D(1))
            B.OnClick().Subscribe(D(2).Quand)
            set Cases += array{Poser(B, X, Haut + 6.0, L - 8.0, 62.0, 3)}
            set X += L
        Cases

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

action_menu := enum{Acheter, Vendre, Debloquer, Fabriquer, FabriquerMax, Boucle, Prendre, Gadget, Effet, Charger, Sortir, Voyager, VersSac, Construire, Porter, Jet, Fleche, Boire, Antidote, Broyer, Precedent, Suivant, Fermer, VersTechnologies, VersFabrication, VersConstruction, VersEquipement, VersDefis, Ameliorer}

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
            action_menu.Prendre => Menu.Jeu.Combat().Prendre(Menu.Joueur, Id)
            action_menu.Gadget =>
                Menu.Fermer()
                Menu.Jeu.UtiliserGadget(Menu.Joueur, Id)
            action_menu.Effet => Menu.Jeu.ChoisirEffet(Menu.Joueur, Id)
            action_menu.Charger => Menu.Jeu.Charger(Menu.Joueur, Id)
            action_menu.Sortir =>
                Menu.Fermer()
                for (V : Vehicules, V.Id = Id):
                    Menu.Jeu.Univers().Sortir(Menu.Joueur, V)
            action_menu.Voyager =>
                Menu.Fermer()
                Menu.Jeu.Univers().Voyager(Menu.Joueur, Id)
            action_menu.Acheter => Menu.Jeu.Commerce().Acheter(Menu.Joueur, Id)
            action_menu.Vendre => Menu.Jeu.Commerce().Vendre(Menu.Joueur, Id)
            action_menu.VersSac => Menu.Ouvrir(page_menu.Sac)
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
            action_menu.VersDefis => Menu.Ouvrir(page_menu.Defis)
            action_menu.Ameliorer => Menu.Jeu.Ameliorer(Menu.Joueur, Id)
            action_menu.Precedent => set Menu.Numero -= 1
            action_menu.Suivant => set Menu.Numero += 1
            action_menu.Fermer => Menu.Fermer()
        if (Action = action_menu.Acheter or Action = action_menu.Vendre or Action = action_menu.Debloquer or Action = action_menu.Fabriquer or Action = action_menu.FabriquerMax or Action = action_menu.Boucle or Action = action_menu.Prendre or Action = action_menu.Effet or Action = action_menu.Charger or Action = action_menu.Porter or Action = action_menu.Jet or Action = action_menu.Fleche or Action = action_menu.Boire or Action = action_menu.Antidote or Action = action_menu.Broyer or Action = action_menu.Precedent or Action = action_menu.Suivant or Action = action_menu.Ameliorer):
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
