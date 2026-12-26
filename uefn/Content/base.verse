# La base : ce qui se construit, où, combien ça tient, et la sauvegarde.
# Même grille que Fortnite : des cases de 5,12 m et des étages de 3,84 m, avec les murs, sols et escaliers de Fortnite.

using { /Fortnite.com/Characters }
using { /Fortnite.com/Devices }
using { /Fortnite.com/Game }
using { /Fortnite.com/Itemization }
using { /UnrealEngine.com/Itemization }
using { /Verse.org/SceneGraph }
using { /Verse.org/Simulation }
using { /Verse.org/SpatialMath }

# Où va une pièce : au sol d'une case, posée sur une case, sur un bord de case, ou accrochée à un mur.
place_piece := enum{Plancher, Objet, Bord, Mural}

# Ce que fait une pièce aux zombies qui passent dessus.
piege := struct<computes>:
    Id:string
    Degats:float
    # Secondes pendant lesquelles le zombie reste pris.
    Bloque:float
    Rayon:float
    Effet:string = ""
    Courant:logic = false
    # Une mine : rayon de l'explosion. Zéro pour les autres.
    Explose:float = 0.0
    Usure:float = 5.0

genre_piece := struct<computes>:
    Id:string
    Nom:string
    # Technologie qui la débloque.
    Techno:string
    Place:place_piece
    Vie:float
    # Taille en mètres : largeur, profondeur, hauteur.
    Largeur:float
    Profondeur:float
    Hauteur:float
    # Vide : le coût de la technologie.
    Cout:[]ingredient
    # Combien au maximum dans une base.
    Maxi:int
    # Les zombies s'y attaquent quand elle leur barre la route.
    Cible:logic

DemiCase:float = 256.0
HauteurEtage:float = 384.0
# En demi-cases : la base fait onze cases de côté.
LimiteBase:int = 11
EtageMaxi:int = 3
PiecesMaxi:int = 350
# On ne fabrique avec les stations que près de la base, en unités.
RayonBase:float = 3600.0

# ---------- La barre de construction ----------

# Les matières, de la plus faible à la plus solide, et la technologie de chacune. Le bois est connu dès le départ.
matiere := struct<computes>:
    Nom:string
    Techno:string
    # Mur, porte, fenêtre, passage, sol, escalier, toit : dans l'ordre de la barre.
    Pieces:[]string

Matieres:[]matiere = array:
    matiere{Nom := "Bois", Techno := "construction_en_bois", Pieces := array{"mur_bois", "porte_en_bois", "fenetre_bois", "encadrement_bois", "sol_bois", "escalier_bois", "toit_en_bois"}}
    matiere{Nom := "Pierre", Techno := "construction_en_pierre", Pieces := array{"mur_pierre", "porte_en_pierre", "fenetre_pierre", "encadrement_pierre", "sol_pierre", "escalier_pierre", "toit_pierre"}}
    matiere{Nom := "Métal", Techno := "construction_en_metal", Pieces := array{"mur_metal", "porte_en_metal", "fenetre_metal", "encadrement_metal", "sol_metal", "escalier_metal", "toit_metal"}}
    matiere{Nom := "Acier", Techno := "construction_en_acier", Pieces := array{"mur_acier", "sas_blinde", "fenetre_acier", "encadrement_acier", "sol_acier", "escalier_acier", "toit_acier"}}
    matiere{Nom := "Blindé", Techno := "construction_en_blinde", Pieces := array{"mur_blinde", "portail_militaire", "fenetre_blinde", "encadrement_blinde", "sol_blinde", "escalier_blinde", "toit_blinde"}}

NomsDeBarre:[]string = array{"Mur", "Porte", "Fenêtre", "Passage", "Sol", "Escalier", "Toit", "Démonter"}

# Ce que chaque joueur est en train de poser.
constructeur := class<unique>:
    Jeu:jeu_zombie_device
    Joueur:player
    # Vide quand on démonte.
    var Genre:?genre_piece = false
    # Vrai avec la touche « construire » : on fait défiler les morceaux de mur. Faux pour une machine choisie dans le menu.
    var Barre:logic = false
    var Rang:int = 0
    var Matiere:int = 0
    Fin:event() = event(){}
    var Tour:int = 0
    var Visee:?piece_sauvee = false
    var ADemonter:?piece_vivante = false
    var EnCours:logic = false
    var DernierGeste:float = 0.0

    Tourner(Agent:agent):void =
        if (Agent = Joueur, T := Mod[Tour + 1, 4]):
            set Tour = T

    Poser(Agent:agent):void =
        # Le clic qui a choisi la pièce dans le menu, ou une touche encore enfoncée, ne pose rien.
        if (Agent = Joueur, GetSimulationElapsedTime() - Depart > 0.35):
            set DebutAppui = GetSimulationElapsedTime()
            Valider(0.2)

    # Quand on a commencé à appuyer : un clic un peu long ne doit pas poser deux murs.
    # Zéro : pas encore appuyé depuis que l'aperçu est là.
    var DebutAppui:float = 0.0
    var Depart:float = 0.0

    # Un appui long pose à la suite, comme dans Fortnite.
    Valider(Ecart:float):void =
        if (GetSimulationElapsedTime() - DernierGeste > Ecart):
            set DernierGeste = GetSimulationElapsedTime()
            if (G := Genre?):
                if (V := Visee?):
                    Jeu.Base().PoserPiece(Joueur, G, V)
            else if (P := ADemonter?):
                Jeu.Base().Demonter(Joueur, P)

    Suivant(Agent:agent):void =
        if (Agent = Joueur):
            Defiler(1)

    Precedent(Agent:agent):void =
        if (Agent = Joueur):
            Defiler(-1)

    Defiler(Pas:int):void =
        # Depuis une machine, on passe à la barre.
        if (not Barre?):
            set Barre = true
            set Rang = 0
        else:
            # On saute les morceaux qu'on ne sait pas encore faire.
            var Essais:int = 0
            loop:
                if (Rang + Pas < 0 or Rang + Pas >= NomsDeBarre.Length):
                    AutreMatiere(Pas)
                if (R := Mod[Rang + Pas + NomsDeBarre.Length, NomsDeBarre.Length]):
                    set Rang = R
                set Essais += 1
                if (Essais > NomsDeBarre.Length or Rang = NomsDeBarre.Length - 1 or SaitFaire[Rang]):
                    break
        Choisir()

    SaitFaire(R:int)<transacts><decides>:void =
        G := GenreDe[Matieres[Matiere].Pieces[R]]
        Connait[LireSauvegarde(Joueur), G.Techno]

    # Au bout de la barre, on passe à la matière suivante parmi celles qu'on connaît.
    AutreMatiere(Pas:int):void =
        Sac := LireSauvegarde(Joueur)
        var Trouve:logic = false
        for (I := 1..Matieres.Length, not Trouve?, N := Mod[Matiere + Pas * I + Matieres.Length * Matieres.Length, Matieres.Length], M := Matieres[N], Connait[Sac, M.Techno]):
            set Trouve = true
            set Matiere = N

    Choisir():void =
        set Tour = 0
        if (Barre?):
            set Genre = if (M := Matieres[Matiere], Id := M.Pieces[Rang], G := GenreDe[Id]) then option{G} else false
        Jeu.MontrerBarre(Joueur, Self)

    # L'aperçu : une boîte de lumière, verte ou rouge, qu'on traverse. Elle suit le regard jusqu'à ce qu'on arrête.
    Lancer()<suspends>:void =
        Bon := entity{}
        Mauvais := entity{}
        FormeBon := Modeles.SM_fantome{Entity := Bon}
        FormeMauvais := Modeles.SM_fantome_rouge{Entity := Mauvais}
        for (F : array{FormeBon, FormeMauvais}):
            Traverser(F)
        Bon.AddComponents(array{FormeBon})
        Mauvais.AddComponents(array{FormeMauvais})
        for (E : array{Bon, Mauvais}):
            Jeu.AjouterAuMonde(E)
        for (F : array{FormeBon, FormeMauvais}):
            Traverser(F)
        # Cachés sous la carte tant qu'on ne vise rien.
        Cachette := transform{Translation := vector3{Left := 0.0, Up := Jeu.SolUp() - 3000.0, Forward := 0.0}}
        Boutons := array{Jeu.BoutonPoser, Jeu.BoutonTourner, Jeu.BoutonSuivant, Jeu.BoutonPrecedent}
        for (Bouton : Boutons):
            Bouton.Register(Joueur)
        var Abos:[]cancelable = array:
            Jeu.BoutonPoser.PressedEvent.Subscribe(Poser)
            Jeu.BoutonTourner.PressedEvent.Subscribe(Tourner)
            Jeu.BoutonSuivant.PressedEvent.Subscribe(Suivant)
            Jeu.BoutonPrecedent.PressedEvent.Subscribe(Precedent)
        # Ce qu'il avait en main, pour le lui rendre en sortant.
        var Avant:[]entity = array{}
        for (Inventaire : Joueur.FindDescendantComponents(inventory_component)):
            set Avant += Inventaire.GetEquippedItems()
        # La pioche en main : le clic qui pose ne tire pas de balle, et on peut taper dès qu'on sort.
        for (Rangement : Joueur.FindDescendantComponents(fort_inventory_harvest_tool_component), Outil : Rangement.GetItems(), Fiche := Outil.GetComponent[item_component]):
            Fiche.Equip()
        set EnCours = true
        set Depart = GetSimulationElapsedTime()
        Jeu.Base().MontrerZone(1)
        Choisir()
        race:
            Fin.Await()
            loop:
                # Un autre chantier a pris la place : celui-ci s'arrête.
                if (Actuel := Jeu.Chantiers[Joueur], not Actuel = Self):
                    break
                if (Perso := Joueur.GetFortCharacter[], Perso.IsActive[]):
                    var Boite:transform = Cachette
                    var Bonne:logic = false
                    if (G := Genre?):
                        V := Jeu.Base().Viser(Perso, G, Tour)
                        set Visee = option{V}
                        Souci := Jeu.Base().Raison(Joueur, Perso, G, V)
                        set Bonne = if (Souci = "") then true else false
                        Place := Jeu.Base().Placement(V, G.Place)
                        set Boite = transform{Translation := Place.Translation, Rotation := Place.Rotation, Scale := vector3{Left := G.Profondeur + 0.08, Up := G.Hauteur + 0.04, Forward := G.Largeur + 0.04}}
                        Jeu.AiderBatir(Joueur, Self, G, Souci)
                        # Un mur, un sol, un escalier : on garde le doigt dessus et ça continue.
                        if (Bonne?, Barre?, Jeu.BoutonPoser.IsHeld[Joueur], DebutAppui > 0.0, GetSimulationElapsedTime() - DebutAppui > 0.45):
                            Valider(0.22)
                    else:
                        set ADemonter = Jeu.Base().PieceVisee(Perso)
                        if (P := ADemonter?):
                            Place := Jeu.Base().Placement(P.Donnee, P.Genre.Place)
                            set Boite = transform{Translation := Place.Translation, Rotation := Place.Rotation, Scale := vector3{Left := P.Genre.Profondeur + 0.12, Up := P.Genre.Hauteur + 0.06, Forward := P.Genre.Largeur + 0.12}}
                            Jeu.Aider(Joueur, "Démonter : {P.Genre.Nom}")
                        else:
                            Jeu.Aider(Joueur, "Regarde un morceau de la base à démonter")
                    # Le modèle de l'objet, en hologramme bleu, ou rouge quand on ne peut pas. Sans modèle libre, la boîte.
                    Montre := if (G := Genre?, V := Visee?) then Hologramme(G, V, Bonne) else Hologramme(false, Bonne)
                    # Le mur d'une porte a un trou : la boîte de lumière en dessine le battant, de la même couleur.
                    Battant := if (G := Genre?, EstUnePorte[G.Id]) then true else false
                    if (Montre?, Battant?, V := Visee?, G := Genre?):
                        Place := Jeu.Base().Placement(V, G.Place)
                        set Boite = transform{Translation := Place.Translation, Rotation := Place.Rotation, Scale := vector3{Left := 0.12, Up := 2.14, Forward := 1.4}}
                    Visible := if (Montre?, not Battant?) then false else true
                    Bon.SetGlobalTransform(if (Bonne?, Visible?) then Boite else Cachette)
                    Mauvais.SetGlobalTransform(if (Bonne? or not Visible?) then Cachette else Boite)
                else:
                    break
                Sleep(0.04)
        set EnCours = false
        set Genre = false
        LacherModele()
        Jeu.Base().MontrerZone(-1)
        spawn { RendreArme(Avant) }
        for (Abo : Abos):
            Abo.Cancel()
        for (Bouton : Boutons):
            Bouton.Unregister(Joueur)
        Bon.RemoveFromParent()
        Mauvais.RemoveFromParent()
        Jeu.CacherBarre(Joueur)
        Jeu.Aider(Joueur, "")

    # L'arme d'avant revient en main, une fois le clic relâché.
    RendreArme(Avant:[]entity)<suspends>:void =
        Sleep(0.3)
        if (not Jeu.EnChantier[Joueur], Joueur.IsActive[]):
            for (Objet : Avant, Fiche := Objet.GetComponent[item_component]):
                Fiche.Equip()

    # Le modèle d'aperçu tenu en ce moment : son rang dans formes.verse, et s'il est rouge.
    var Tenu:int = -1
    var EnRouge:logic = false

    LacherModele():void =
        if (Tenu >= 0):
            Jeu.Magasin().RendreApercu(Tenu)
        set Tenu = -1

    Hologramme(Rien:logic, Bonne:logic):logic =
        LacherModele()
        false

    Hologramme(G:genre_piece, V:piece_sauvee, Bonne:logic):logic =
        if (EnCours?, F := FormeDe[G.Id]):
            if (Tenu <> F.Rang):
                LacherModele()
                if (Jeu.Magasin().PrendreApercu[F.Rang]):
                    set Tenu = F.Rang
                    set EnRouge = false
                    if (Neuf := Jeu.Apercus[F.Rang]):
                        Jeu.Magasin().TeindreApercu(Neuf, false)
            if (Tenu = F.Rang, Prop := Jeu.Apercus[F.Rang]):
                Place := Jeu.Base().Placement(V, G.Place)
                Prop.SetGlobalTransform(Jeu.Magasin().Place(F, Place.Translation, 90.0 * V.Quart, 1.0))
                Rouge := if (Bonne?) then false else true
                if (not Rouge = EnRouge):
                    set EnRouge = Rouge
                    Jeu.Magasin().TeindreApercu(Prop, Rouge)
                true
            else:
                false
        else:
            false

# Les murs à porte : leur aperçu est un mur percé, sans battant.
EstUnePorte(Id:string)<transacts><decides>:void =
    Portes := for (P : array{"porte_en_bois", "porte_en_pierre", "porte_en_metal", "sas_blinde", "portail_militaire", "herse", "porte_a_energie"}, P = Id) do 1
    Portes.Length > 0

SansCollision(M:mesh_component):void =
    set M.Collidable = false
    set M.CanAffectNavigation = false

piece_vivante := class<unique>:
    Donnee:piece_sauvee
    Genre:genre_piece
    # La poignée invisible (utiliser, ouvrir) : une entité vide quand la pièce ne sert à rien de tel.
    Objet:entity
    # L'objet Fortnite qu'on voit.
    Corps:?objet_fortnite = false
    Lampe:?entity = false
    Position:vector3
    var Vie:float
    var Debout:logic = true
    Tourelle:?tourelle = false
    Piege:?piege = false
    var Balles:int = 30
    # Ce que la machine a produit et qu'on n'a pas encore pris.
    var Stock:int = 0
    # La vraie tourelle Fortnite qui tient sa place, et son rang dans la réserve.
    Vraie:?automated_turret_device = false
    RangVraie:int = -1
    var VraieAllumee:logic = false
    var DernierTir:float = 0.0
    Porte:logic = false
    var Ouverte:logic = false

base_du_joueur := class:
    Jeu:jeu_zombie_device
    var Pieces:[]piece_vivante = array{}
    # Celui dont la base est affichée et sauvegardée.
    var Hote:?player = false

    # ---------- La zone où l'on peut construire ----------

    # Un trait de lumière au sol en fait toujours le tour. Pendant qu'on construit, il devient une barrière bleue.
    var Traits:[]entity = array{}
    var Barrieres:[]entity = array{}
    var Batisseurs:int = 0

    PoserZone():void =
        set Traits = BordsDeZone(0.05, 0.12)
        set Barrieres = BordsDeZone(0.6, 0.06)
        CacherZone()

    BordsDeZone(Haut:float, Epais:float):[]entity =
        for (Cote := 0..3):
            E := entity{}
            M := Modeles.SM_fantome{Entity := E}
            Traverser(M)
            E.AddComponents(array{M})
            Jeu.AjouterAuMonde(E)
            Traverser(M)
            E.SetGlobalTransform(BordDeZone(Cote, Haut, Epais, 0.0))
            E

    BordDeZone(Cote:int, Haut:float, Epais:float, Dessous:float)<transacts>:transform =
        Loin := DemiCase * LimiteBase + 20.0
        Long := 2.0 * Loin / 100.0
        Signe := if (Cote = 0 or Cote = 2) then 1.0 else -1.0
        EnLeft := if (Cote < 2) then true else false
        transform:
            Translation := vector3{Left := if (EnLeft?) then Signe * Loin else 0.0, Up := Jeu.SolUp() + 3.0 - Dessous, Forward := if (EnLeft?) then 0.0 else Signe * Loin}
            Scale := vector3{Left := if (EnLeft?) then Epais else Long, Up := Haut, Forward := if (EnLeft?) then Long else Epais}

    MontrerZone(Plus:int):void =
        set Batisseurs = Max(0, Batisseurs + Plus)
        CacherZone()

    CacherZone():void =
        for (Cote -> E : Barrieres):
            E.SetGlobalTransform(BordDeZone(Cote, 0.6, 0.06, if (Batisseurs > 0) then 0.0 else 3000.0))

    # Le premier joueur arrivé apporte sa base, les autres jouent chez lui.
    Accueillir(Joueur:player):void =
        if (not Hote?):
            set Hote = option{Joueur}
            # On reprend au jour où l'hôte s'était arrêté.
            Jeu.ReprendreAuJour(LireSauvegarde(Joueur).NuitsSurvecues + 1)
            for (P : LireSauvegarde(Joueur).Pieces, G := GenreDe[P.Id]):
                Creer(P, G)

    Sauver():void =
        if (Joueur := Hote?):
            Liste := for (P : Pieces) do P.Donnee
            if (EcrireSauvegarde[Joueur, AvecPieces(LireSauvegarde(Joueur), Liste)]) {}

    Nombre(Id:string)<transacts>:int =
        Trouvees := for (P : Pieces, P.Donnee.Id = Id) do 1
        Trouvees.Length

    # Une station de la base est utilisable si le joueur est près de la base.
    StationPrete(Joueur:player, Station:string)<transacts><decides>:void =
        # Le camp mobile sert d'établi partout.
        if (Station = "etabli" or Station = "etabli_renforce", Combien(LireSauvegarde(Joueur), "camp_mobile") > 0) {} else:
            Nombre(Station) > 0 or UneMeilleure[Station]
            DansLaBase[Joueur]

    # Une station plus moderne fait aussi le travail de l'ancienne.
    UneMeilleure(Station:string)<transacts><decides>:void =
        Liste := MeilleuresStations[Station]
        La := for (S : Liste, Nombre(S) > 0) do 1
        La.Length > 0

    DansLaBase(Joueur:player)<transacts><decides>:void =
        Perso := Joueur.GetFortCharacter[]
        Lui := Perso.GetGlobalViewTransform().Translation
        Abs(Lui.Left) < RayonBase
        Abs(Lui.Forward) < RayonBase

    # ---------- Viser et vérifier ----------

    # Comme dans Fortnite, on part de la case où se tient le joueur. Un mur va sur le bord qu'il regarde, un sol ou un
    # escalier sur la case devant lui. En regardant en bas : sa propre case ; en l'air : l'étage du dessus.
    # Si la place est prise, on propose la suivante toute seule.
    Viser(Perso:fort_character, G:genre_piece, Tour:int)<transacts>:piece_sauvee =
        Vue := Perso.GetGlobalViewTransform()
        Avant := Vue.Rotation.GetForwardAxis()
        Corps := PositionCorps(Perso)
        Long := Max(0.01, Sqrt(Avant.Left * Avant.Left + Avant.Forward * Avant.Forward))
        VersL := Avant.Left / Long
        VersF := Avant.Forward / Long
        Pieds := Corps.Up - 90.0 - Jeu.SolUp()
        Etage0 := if (E := Floor[(Pieds + 60.0) / HauteurEtage]) then Max(0, E) else 0
        Haut := if (Avant.Up > 0.3) then true else false
        Bas := if (Avant.Up < -0.62) then true else false
        # Quart regarde le joueur : la face d'un objet, le bas d'un escalier.
        var Regard:int = 0
        var Mieux:float = -10.0
        for (Q := 0..3):
            Gauche := NouvelleRotation(Q).GetLeftAxis()
            Note := Gauche.Left * VersL + Gauche.Forward * VersF
            if (Note > Mieux):
                set Mieux = Note
                set Regard = Q
        Quart := if (Q2 := Mod[Regard + Tour, 4]) then Q2 else 0
        # La case du joueur, et le pas vers la case d'en face.
        CaseF := Arrondi(Corps.Forward / (2.0 * DemiCase))
        CaseL := Arrondi(Corps.Left / (2.0 * DemiCase))
        Face := NouvelleRotation(Regard).GetLeftAxis()
        PasF := Arrondi(Face.Forward)
        PasL := Arrondi(Face.Left)
        if (G.Place = place_piece.Bord or G.Place = place_piece.Mural):
            # R change le bord : on fait le tour de la case sans bouger.
            Cote := NouvelleRotation(Quart).GetLeftAxis()
            CoteF := Arrondi(Cote.Forward)
            CoteL := Arrondi(Cote.Left)
            # Trop près du bord, le mur nous tomberait dessus : on prend celui de la case suivante.
            Reste := DemiCase - ((Corps.Forward - 2.0 * DemiCase * CaseF) * CoteF + (Corps.Left - 2.0 * DemiCase * CaseL) * CoteL)
            Saut := if (Reste < 70.0) then 2 else 0
            Base0 := piece_sauvee{Id := G.Id, X := 2 * CaseF + CoteF * (1 + Saut), Y := 2 * CaseL + CoteL * (1 + Saut), Etage := Etage0, Quart := Quart}
            Dessus := piece_sauvee{Id := G.Id, X := Base0.X, Y := Base0.Y, Etage := Etage0 + 1, Quart := Quart}
            if (G.Place = place_piece.Mural):
                Base0
            else if (Haut?, not Occupee[G, Dessus]):
                Dessus
            else if (Avant.Up > -0.05, Occupee[G, Base0], not Occupee[G, Dessus]):
                Dessus
            else:
                Base0
        else if (G.Place = place_piece.Plancher or Grand[G]):
            # Sol et escalier : case entière.
            Niveau := if (Haut?) then Etage0 + 1 else Etage0
            Ici := piece_sauvee{Id := G.Id, X := 2 * CaseF, Y := 2 * CaseL, Etage := Niveau, Quart := Quart}
            Devant := piece_sauvee{Id := G.Id, X := 2 * (CaseF + PasF), Y := 2 * (CaseL + PasL), Etage := Niveau, Quart := Quart}
            Loin := piece_sauvee{Id := G.Id, X := 2 * (CaseF + 2 * PasF), Y := 2 * (CaseL + 2 * PasL), Etage := Niveau, Quart := Quart}
            # Un sol va d'abord sous nos pieds. Un escalier va devant, sauf si un mur nous en sépare : alors ici.
            if (not Occupee[G, Ici], G.Place = place_piece.Plancher or Bas? or Haut? or MurEntre[2 * CaseF + PasF, 2 * CaseL + PasL, Niveau]):
                Ici
            else if (not Occupee[G, Devant]):
                Devant
            else if (not Occupee[G, Loin]):
                Loin
            else:
                Devant
        else:
            # Une machine, un meuble, un piège : là où le viseur touche le sol, jamais sur nos pieds.
            SolDici := Jeu.SolUp() + HauteurEtage * Etage0
            Demi := Max(G.Largeur, G.Profondeur) * 50.0
            Vise := if (Avant.Up < -0.05) then (Vue.Translation.Up - SolDici) / (0.0 - Avant.Up) * Long - Sqrt((Vue.Translation.Left - Corps.Left) * (Vue.Translation.Left - Corps.Left) + (Vue.Translation.Forward - Corps.Forward) * (Vue.Translation.Forward - Corps.Forward)) else 500.0
            Distance0 := Max(Demi + 90.0, Min(560.0, Vise))
            piece_sauvee{Id := G.Id, X := Arrondi((Corps.Forward + VersF * Distance0) / DemiCase), Y := Arrondi((Corps.Left + VersL * Distance0) / DemiCase), Etage := Etage0, Quart := Quart}

    MurEntre(X:int, Y:int, Etage:int)<transacts><decides>:void =
        Murs := for (A : Pieces, A.Genre.Place = place_piece.Bord, A.Donnee.X = X, A.Donnee.Y = Y, A.Donnee.Etage = Etage) do 1
        Murs.Length > 0

    # Un escalier prend la case entière, comme un sol.
    Grand(G:genre_piece)<transacts><decides>:void =
        G.Place = place_piece.Objet
        G.Largeur > 5.0

    Arrondi(V:float)<transacts>:int = if (N := Floor[V + 0.5]) then N else 0

    Placement(P:piece_sauvee, Place:place_piece)<transacts>:transform =
        Tourne := NouvelleRotation(P.Quart)
        # Une torche se colle sur la face du mur tournée vers le joueur.
        Ecart := if (Place = place_piece.Mural) then Tourne.GetLeftAxis() * -24.0 else vector3{Left := 0.0, Up := 0.0, Forward := 0.0}
        Haut := if (Place = place_piece.Mural) then 150.0 else if (Place = place_piece.Objet, SolPose[P]) then 6.0 else 0.0
        transform{Translation := vector3{Left := DemiCase * P.Y, Up := Jeu.SolUp() + HauteurEtage * P.Etage + Haut, Forward := DemiCase * P.X} + Ecart, Rotation := Tourne}

    # Y a-t-il un plancher sur cette case ?
    SolPose(P:piece_sauvee)<transacts><decides>:void =
        Trouves := for (A : Pieces, A.Genre.Place = place_piece.Plancher, Abs(A.Donnee.X - P.X) <= 1, Abs(A.Donnee.Y - P.Y) <= 1, A.Donnee.Etage = P.Etage) do 1
        Trouves.Length > 0

    # Pourquoi on ne peut pas poser ici. Vide : c'est bon.
    Raison(Joueur:player, Perso:fort_character, G:genre_piece, V:piece_sauvee)<transacts>:string =
        Sac := Jeu.SacAuComplet(Joueur)
        if (Abs(V.X) > LimiteBase or Abs(V.Y) > LimiteBase):
            Ici := PositionCorps(Perso)
            Loin := Max(Abs(Ici.Left), Abs(Ici.Forward)) - 2700.0
            if (Loin > 100.0, M := Ceil[Loin / 100.0]) then "ta base est à {M} m, suis la boussole" else "hors de ta zone de construction"
        else if (V.Etage > EtageMaxi):
            "trop haut"
        else if (Pieces.Length >= PiecesMaxi):
            "la base est pleine ({PiecesMaxi} morceaux)"
        else if (Nombre(G.Id) >= G.Maxi):
            "{G.Maxi} au maximum"
        else if (not Connait[Sac, G.Techno], Combien(Sac, G.Id) = 0):
            "à débloquer dans les technologies"
        else if (Jeu.Magasin().Restants(G.Id) <= 0):
            "plus de place pour ce morceau, démonte-en un"
        else if (Occupee[G, V]):
            "la place est prise"
        else if (not Soutenue[G, V]):
            if (G.Place = place_piece.Mural) then "il faut un mur derrière" else "il faut un mur ou un sol en dessous"
        else if (Combien(Sac, G.Id) = 0, not Payer[Sac.Objets, CoutDe(G)]):
            "il manque des matériaux"
        else:
            ""

    Occupee(G:genre_piece, V:piece_sauvee)<transacts><decides>:void =
        Meuble := if (G.Place = place_piece.Objet, not Grand[G]) then true else false
        Genantes := for (A : Pieces, A.Donnee.Etage = V.Etage, Genent[G, V, A, Meuble]) do 1
        Genantes.Length > 0

    Genent(G:genre_piece, V:piece_sauvee, A:piece_vivante, Meuble:logic)<transacts><decides>:void =
        if (A.Genre.Place = place_piece.Objet, G.Place = place_piece.Objet):
            # Deux objets : leurs contours ne doivent pas se toucher. On tolère 12 cm.
            Moi := Emprise(G, V.Quart)
            Lui := Emprise(A.Genre, A.Donnee.Quart)
            Abs((A.Donnee.X - V.X) * DemiCase) < Moi(0) + Lui(0) - 12.0
            Abs((A.Donnee.Y - V.Y) * DemiCase) < Moi(1) + Lui(1) - 12.0
        else:
            # Un meuble ne se pose pas dans l'épaisseur d'un mur.
            A.Genre.Place = G.Place or (Meuble? and A.Genre.Place = place_piece.Bord)
            A.Donnee.X = V.X
            A.Donnee.Y = V.Y
            G.Place <> place_piece.Mural or A.Donnee.Quart = V.Quart

    # Demi-longueurs au sol, vers l'avant et vers la gauche de la carte.
    Emprise(G:genre_piece, Quart:int)<transacts>:tuple(float, float) =
        if (Mod[Quart, 2] = 0) then (G.Largeur * 50.0, G.Profondeur * 50.0) else (G.Profondeur * 50.0, G.Largeur * 50.0)

    Soutenue(G:genre_piece, V:piece_sauvee)<transacts><decides>:void =
        if (G.Place = place_piece.Mural):
            Murs := for (A : Pieces, A.Genre.Place = place_piece.Bord, A.Donnee.X = V.X, A.Donnee.Y = V.Y, A.Donnee.Etage = V.Etage) do 1
            Murs.Length > 0
        else if (V.Etage > 0):
            Appuis := for:
                A : Pieces
                A.Genre.Place = place_piece.Bord or A.Genre.Place = place_piece.Plancher or Grand[A.Genre]
                A.Donnee.Etage = V.Etage or A.Donnee.Etage = V.Etage - 1
                A.Genre.Place <> place_piece.Plancher or A.Donnee.Etage > 0
                Abs(A.Donnee.X - V.X) <= 2
                Abs(A.Donnee.Y - V.Y) <= 2
            do 1
            Appuis.Length > 0

    # Le morceau que le joueur regarde, à moins de 12 m.
    PieceVisee(Perso:fort_character)<transacts>:?piece_vivante =
        Vue := Perso.GetGlobalViewTransform()
        Avant := Vue.Rotation.GetForwardAxis()
        var Trouvee:?piece_vivante = false
        var Mieux:float = 300.0
        for (P : Pieces):
            Milieu := P.Position + vector3{Left := 0.0, Up := P.Genre.Hauteur * 50.0, Forward := 0.0}
            Vers := Milieu - Vue.Translation
            Loin := DotProduct(Vers, Avant)
            if (Loin > 0.0, Loin < 1300.0):
                Ecart := Distance(Milieu, Vue.Translation + Avant * Loin) + Loin * 0.12
                if (Ecart < Mieux):
                    set Mieux = Ecart
                    set Trouvee = option{P}
        Trouvee

    # ---------- Poser et démonter ----------

    PoserPiece(Joueur:player, G:genre_piece, V:piece_sauvee):void =
        if (Perso := Joueur.GetFortCharacter[], Raison(Joueur, Perso, G, V) = ""):
            Vrai := LireSauvegarde(Joueur)
            Sac := Jeu.SacAuComplet(Joueur)
            # Un morceau démonté se repose sans payer.
            Reserve := Combien(Sac, G.Id)
            var Reste:[string]int = Sac.Objets
            var Paye:logic = false
            if (Reserve > 0):
                set Reste = Ajouter(Sac.Objets, G.Id, -1)
                set Paye = true
            else if (Apres := Payer[Sac.Objets, CoutDe(G)]):
                set Reste = Apres
                set Paye = true
            if (Paye?):
                var Ecrit:logic = false
                if (EcrireSauvegarde[Joueur, Partager(Vrai, Reste, false)]):
                    set Ecrit = true
                if (Ecrit?):
                    Creer(V, G)
                    Sauver()
                    if (Reserve = 0):
                        Jeu.GagnerXp(Joueur, if (G.Place = place_piece.Objet, not Grand[G]) then 10 else 1)
                    Jeu.Rafraichir(Joueur)
                    if (C := Jeu.Chantiers[Joueur]):
                        if (C.Barre?):
                            # Avec la barre, on continue tant qu'on veut : seul le prix affiché change.
                            Jeu.MontrerBarre(Joueur, C)
                        else:
                            # Une machine se pose rarement deux fois de suite ; un piège, si. Plus rien à poser : on sort.
                            Sac2 := Jeu.SacAuComplet(Joueur)
                            Encore := if (Combien(Sac2, G.Id) > 0 or Payer[Sac2.Objets, CoutDe(G)]) then true else false
                            if (not Encore? or Nombre(G.Id) >= G.Maxi or G.Maxi <= 6):
                                C.Fin.Signal()
                                Jeu.Toast(Joueur, "Posé : {G.Nom}")

    Demonter(Joueur:player, P:piece_vivante):void =
        if (P.Debout?):
            Retirer(P)
            Jeu.Donner(Joueur, P.Donnee.Id, 1)

    Retirer(P:piece_vivante):void =
        Effacer(P)
        set Pieces = for (A : Pieces, A <> P) do A
        Sauver()

    Effacer(P:piece_vivante):void =
        set P.Debout = false
        P.Objet.RemoveFromParent()
        if (L := P.Lampe?):
            L.RemoveFromParent()
        if (O := P.Corps?):
            Jeu.Magasin().Ranger(O)
        if (D := P.Vraie?):
            D.Disable()
            DeplacerAppareil(D, -20000.0 + 400.0 * P.RangVraie, 13000.0, -3000.0, 0.0)
            if (set Jeu.VraiesPrises[P.RangVraie] = false) {}

    Creer(V:piece_sauvee, G:genre_piece):void =
        Place := Placement(V, G.Place)
        Degres := 90.0 * V.Quart
        LaTourelle := for (T : Tourelles, T.Id = V.Id) do T
        # Les tourelles automatiques sont les vraies de Fortnite : elles tournent, visent et tirent comme dans le jeu.
        var Vraie:?automated_turret_device = false
        var RangVraie:int = -1
        if (V.Id = "tourelle_automatique_niv_1" or V.Id = "tourelle_automatique_niv_2" or V.Id = "tourelle_automatique_niv_3", T := LaTourelle[0], Prise := Jeu.PrendreVraie[]):
            set Vraie = option{Prise(1)}
            set RangVraie = Prise(0)
            DeplacerAppareil(Prise(1), Place.Translation.Forward, Place.Translation.Left, Place.Translation.Up, Degres)
            Prise(1).SetDamage(1.0)
            Prise(1).SetTargetRange(Min(100.0, T.Portee / 100.0))
            Prise(1).SetActivationRange(Min(100.0, T.Portee / 100.0 + 5.0))
            if (Chef := Hote?):
                Prise(1).SetTeam(Chef)
            Prise(1).Disable()
        Aucun:?objet_fortnite = false
        Corps := if (Vraie?) then Aucun else Jeu.Magasin().Sortir(V.Id, Place.Translation, Degres, 1.0)
        LePiege := for (T : Pieges + PiegesNouveaux, T.Id = V.Id) do T
        # Ce qu'on peut faire avec : ouvrir un menu, dormir. Les portes s'ouvrent comme dans Fortnite.
        Simple := Jeu.TexteUtiliser(V.Id)
        Texte := if (Simple <> "") then Simple else if (Jeu.AUnEtat[V.Id]) then "Voir l'état" else ""
        var Lampe:?entity = false
        if (Eclaire[V.Id]):
            Lueur := Jeu.Magasin().Lumiere(Place.Translation + vector3{Left := 0.0, Up := 120.0, Forward := 0.0}, 40.0, 900.0)
            set Lampe = option{Lueur}
        var Poignee:entity = entity{}
        var Clic:?basic_interactable_component = false
        if (Texte <> ""):
            Prise := Jeu.Magasin().Poignee(V.Id, Place.Translation, Degres, 1.0, Texte)
            set Poignee = Prise(0)
            set Clic = option{Prise(1)}
        P := piece_vivante{Donnee := V, Genre := G, Objet := Poignee, Corps := Corps, Lampe := Lampe, Position := Place.Translation, Vraie := Vraie, RangVraie := RangVraie, Vie := G.Vie, Tourelle := if (T := LaTourelle[0]) then option{T} else false, Piege := if (T := LePiege[0]) then option{T} else false, Porte := if (Portes[V.Id]) then true else false}
        if (Bouton := Clic?):
            Bouton.SucceededEvent.Subscribe(piece_utilisee{Jeu := Jeu, Piece := P}.Quand)
        set Pieces += array{P}

    Eclaire(Id:string)<transacts><decides>:void =
        Id = "torche_murale" or Id = "feu_de_camp" or Id = "forge" or Jeu.Dans[Eclaires, Id]

    Portes(Id:string)<transacts><decides>:void =
        Id = "porte_en_bois" or Id = "porte_en_pierre" or Id = "porte_en_metal" or Id = "herse" or Id = "sas_blinde" or Id = "portail_militaire" or Id = "porte_a_energie"

    # ---------- Zombies ----------

    # Le morceau qui barre la route d'un zombie.
    PieceProche(Ici:vector3)<transacts><decides>:piece_vivante =
        var Trouvee:?piece_vivante = false
        var Mieux:float = 420.0
        for (P : Pieces, P.Genre.Cible?, not P.Ouverte?):
            Ecart := Distance(vector3{Left := Ici.Left, Up := P.Position.Up, Forward := Ici.Forward}, P.Position)
            if (Ecart < Mieux, Abs(Ici.Up - P.Position.Up) < 384.0):
                set Mieux = Ecart
                set Trouvee = option{P}
        Trouvee?

    Abimer(P:piece_vivante, Degats:float):void =
        if (P.Debout?):
            # Le champ de force arrête les trois quarts des coups.
            Champ := if (Jeu.Combat().Allume?, Nombre("champ_de_force") > 0) then 0.25 else 1.0
            set P.Vie -= Degats * Champ
            if (P.Vie <= 0.0):
                Retirer(P)
                Jeu.Dire(TexteLibre("Détruit : {P.Genre.Nom}"), 2.5)

    # Chaque minute, la base se remet un peu en état toute seule ; un robot ou un maçon va plus vite.
    Reparer(Part:float):void =
        for (P : Pieces, P.Vie < P.Genre.Vie):
            set P.Vie = Min(P.Genre.Vie, P.Vie + P.Genre.Vie * Part)

    BouclePieges()<suspends>:void =
        loop:
            Sleep(0.5)
            set Jeu.Cause = "piege"
            for (P : Pieces, T := P.Piege?, not T.Courant? or Jeu.Combat().Allume?):
                var Saute:logic = false
                for (Zombie : Jeu.Horde, not Saute?, Corps := Zombie.GetFortCharacter[], Corps.IsActive[]):
                    Lui := Corps.GetGlobalViewTransform().Translation
                    if (Distance(vector3{Left := Lui.Left, Up := P.Position.Up, Forward := Lui.Forward}, P.Position) < T.Rayon, Abs(Lui.Up - P.Position.Up) < 300.0):
                        if (T.Explose > 0.0):
                            set Saute = true
                        else:
                            if (T.Degats > 0.0):
                                Jeu.Blesser(Zombie, T.Degats, Hote)
                            if (T.Bloque > 0.0):
                                Jeu.Bloquer(Zombie, T.Bloque)
                            Jeu.Combat().Appliquer(Zombie, T.Effet, T.Degats, Hote)
                            if (T.Usure > 0.0):
                                Abimer(P, T.Usure)
                if (Saute?):
                    Retirer(P)
                    Jeu.Combat().Exploser(P.Position, T.Explose, T.Degats, T.Bloque, T.Effet, Hote)
            set Jeu.Cause = "arme"

    # La cloche prévient quand un zombie approche.
    BoucleCloche()<suspends>:void =
        loop:
            Sleep(1.5)
            if (Nombre("cloche_d_alarme") > 0):
                Proches := for (Z : Jeu.Horde, Corps := Z.GetFortCharacter[], Ici := Corps.GetGlobalViewTransform().Translation, Abs(Ici.Left) < 3400.0, Abs(Ici.Forward) < 3400.0) do 1
                if (Proches.Length > 0):
                    Jeu.Dire(TexteLibre("La cloche sonne : {Proches.Length} zombie(s) près de la base"), 3.0)
                    Sleep(40.0)

    LePlusPresDe(Id:string)<transacts><decides>:piece_vivante =
        Liste := for (P : Pieces, P.Donnee.Id = Id) do P
        Liste[0]

piece_utilisee := class:
    Jeu:jeu_zombie_device
    Piece:piece_vivante

    Quand(Agent:agent):void =
        if (Joueur := player[Agent]):
            Jeu.UtiliserPiece(Joueur, Piece)

GenreDe(Id:string)<transacts><decides>:genre_piece =
    if (G := PiecesNouvelles[RangPiece[Id]]):
        G
    else:
        Trouves := for (G : ToutesPieces, G.Id = Id) do G
        Trouves[0]

CoutDe(G:genre_piece)<transacts>:[]ingredient =
    if (G.Cout.Length > 0):
        G.Cout
    else:
        if (T := TechnoDe[G.Id]) then T.Cout else array{}

Pieges:[]piege = array:
    piege{Id := "pics_en_bois", Degats := 12.0, Bloque := 0.0, Rayon := 170.0}
    piege{Id := "douve_de_pieux", Degats := 6.0, Bloque := 1.2, Rayon := 210.0}
    piege{Id := "barbeles", Degats := 4.0, Bloque := 0.8, Rayon := 200.0}
    piege{Id := "piege_a_ours", Degats := 40.0, Bloque := 3.0, Rayon := 95.0}
    piege{Id := "chausse_trappes", Degats := 9.0, Bloque := 0.4, Rayon := 190.0}
    piege{Id := "filet_tombant", Degats := 0.0, Bloque := 4.0, Rayon := 160.0}

ToutesPieces:[]genre_piece = array:
    genre_piece{Id := "sol_bois", Nom := "Sol ou toit en bois", Techno := "construction_en_bois", Place := place_piece.Plancher, Vie := 200.0, Largeur := 5.12, Profondeur := 5.12, Hauteur := 0.12, Maxi := 999, Cible := false, Cout := array{ingredient{Id := "bois", Nombre := 3}}}
    genre_piece{Id := "mur_bois", Nom := "Mur en bois", Techno := "construction_en_bois", Place := place_piece.Bord, Vie := 200.0, Largeur := 5.12, Profondeur := 0.4, Hauteur := 3.84, Maxi := 999, Cible := true, Cout := array{ingredient{Id := "bois", Nombre := 3}}}
    genre_piece{Id := "encadrement_bois", Nom := "Passage en bois", Techno := "construction_en_bois", Place := place_piece.Bord, Vie := 200.0, Largeur := 5.12, Profondeur := 0.4, Hauteur := 3.84, Maxi := 999, Cible := true, Cout := array{ingredient{Id := "bois", Nombre := 3}}}
    genre_piece{Id := "fenetre_bois", Nom := "Mur avec fenêtre en bois", Techno := "construction_en_bois", Place := place_piece.Bord, Vie := 200.0, Largeur := 5.12, Profondeur := 0.4, Hauteur := 3.84, Maxi := 999, Cible := true, Cout := array{ingredient{Id := "bois", Nombre := 3}}}
    genre_piece{Id := "escalier_bois", Nom := "Escalier en bois", Techno := "construction_en_bois", Place := place_piece.Objet, Vie := 200.0, Largeur := 5.12, Profondeur := 5.12, Hauteur := 3.84, Maxi := 999, Cible := false, Cout := array{ingredient{Id := "bois", Nombre := 5}}}
    genre_piece{Id := "porte_en_bois", Nom := "Mur avec porte en bois", Techno := "porte_en_bois", Place := place_piece.Bord, Vie := 250.0, Largeur := 5.12, Profondeur := 0.4, Hauteur := 3.84, Maxi := 999, Cible := true, Cout := array{}}
    genre_piece{Id := "sol_pierre", Nom := "Sol ou toit en pierre", Techno := "construction_en_pierre", Place := place_piece.Plancher, Vie := 600.0, Largeur := 5.12, Profondeur := 5.12, Hauteur := 0.12, Maxi := 999, Cible := false, Cout := array{ingredient{Id := "pierre", Nombre := 3}}}
    genre_piece{Id := "mur_pierre", Nom := "Mur en pierre", Techno := "construction_en_pierre", Place := place_piece.Bord, Vie := 600.0, Largeur := 5.12, Profondeur := 0.4, Hauteur := 3.84, Maxi := 999, Cible := true, Cout := array{ingredient{Id := "pierre", Nombre := 3}, ingredient{Id := "ciment", Nombre := 1}}}
    genre_piece{Id := "encadrement_pierre", Nom := "Passage en pierre", Techno := "construction_en_pierre", Place := place_piece.Bord, Vie := 600.0, Largeur := 5.12, Profondeur := 0.4, Hauteur := 3.84, Maxi := 999, Cible := true, Cout := array{ingredient{Id := "pierre", Nombre := 3}, ingredient{Id := "ciment", Nombre := 1}}}
    genre_piece{Id := "fenetre_pierre", Nom := "Mur avec fenêtre en pierre", Techno := "construction_en_pierre", Place := place_piece.Bord, Vie := 600.0, Largeur := 5.12, Profondeur := 0.4, Hauteur := 3.84, Maxi := 999, Cible := true, Cout := array{ingredient{Id := "pierre", Nombre := 3}, ingredient{Id := "ciment", Nombre := 1}}}
    genre_piece{Id := "escalier_pierre", Nom := "Escalier en pierre", Techno := "construction_en_pierre", Place := place_piece.Objet, Vie := 600.0, Largeur := 5.12, Profondeur := 5.12, Hauteur := 3.84, Maxi := 999, Cible := false, Cout := array{ingredient{Id := "pierre", Nombre := 5}}}
    genre_piece{Id := "toit_en_bois", Nom := "Toit pointu en bois", Techno := "toit_en_bois", Place := place_piece.Plancher, Vie := 200.0, Largeur := 5.12, Profondeur := 5.12, Hauteur := 2.0, Maxi := 999, Cible := false, Cout := array{ingredient{Id := "bois", Nombre := 3}}}
    genre_piece{Id := "toit_pierre", Nom := "Toit pointu en pierre", Techno := "construction_en_pierre", Place := place_piece.Plancher, Vie := 600.0, Largeur := 5.12, Profondeur := 5.12, Hauteur := 2.0, Maxi := 999, Cible := false, Cout := array{ingredient{Id := "pierre", Nombre := 3}}}
    genre_piece{Id := "etabli", Nom := "Établi", Techno := "etabli", Place := place_piece.Objet, Vie := 300.0, Largeur := 2.56, Profondeur := 0.7, Hauteur := 2.24, Maxi := 2, Cible := false, Cout := array{}}
    genre_piece{Id := "feu_de_camp", Nom := "Feu de camp", Techno := "feu_de_camp", Place := place_piece.Objet, Vie := 200.0, Largeur := 2.36, Profondeur := 2.32, Hauteur := 0.96, Maxi := 3, Cible := false, Cout := array{}}
    genre_piece{Id := "coffre_en_bois", Nom := "Coffre en bois", Techno := "coffre_en_bois", Place := place_piece.Objet, Vie := 200.0, Largeur := 1.56, Profondeur := 0.99, Hauteur := 1.05, Maxi := 8, Cible := false, Cout := array{}}
    genre_piece{Id := "lit", Nom := "Lit", Techno := "lit", Place := place_piece.Objet, Vie := 200.0, Largeur := 1.29, Profondeur := 3.24, Hauteur := 0.9, Maxi := 4, Cible := false, Cout := array{}}
    genre_piece{Id := "potager", Nom := "Potager", Techno := "potager", Place := place_piece.Objet, Vie := 200.0, Largeur := 2.64, Profondeur := 1.29, Hauteur := 1.46, Maxi := 3, Cible := false, Cout := array{}}
    genre_piece{Id := "torche_murale", Nom := "Torche murale", Techno := "torche_murale", Place := place_piece.Mural, Vie := 50.0, Largeur := 0.35, Profondeur := 0.4, Hauteur := 1.2, Maxi := 20, Cible := false, Cout := array{}}
    genre_piece{Id := "camp_de_bucherons", Nom := "Camp de bûcherons", Techno := "camp_de_bucherons", Place := place_piece.Objet, Vie := 300.0, Largeur := 4.4, Profondeur := 1.0, Hauteur := 1.05, Maxi := 3, Cible := false, Cout := array{}}
    genre_piece{Id := "carriere_de_pierre", Nom := "Carrière de pierre", Techno := "carriere_de_pierre", Place := place_piece.Objet, Vie := 300.0, Largeur := 3.86, Profondeur := 2.71, Hauteur := 2.36, Maxi := 3, Cible := false, Cout := array{}}
    genre_piece{Id := "collecteur_d_eau", Nom := "Vieux puits (déco)", Techno := "collecteur_d_eau", Place := place_piece.Objet, Vie := 300.0, Largeur := 2.23, Profondeur := 1.47, Hauteur := 1.93, Maxi := 3, Cible := false, Cout := array{}}
    genre_piece{Id := "pics_en_bois", Nom := "Pics en bois", Techno := "pics_en_bois", Place := place_piece.Objet, Vie := 150.0, Largeur := 4.8, Profondeur := 0.32, Hauteur := 1.75, Maxi := 40, Cible := false, Cout := array{}}
    genre_piece{Id := "sacs_de_sable", Nom := "Sacs de sable", Techno := "sacs_de_sable", Place := place_piece.Bord, Vie := 350.0, Largeur := 2.78, Profondeur := 0.87, Hauteur := 1.0, Maxi := 40, Cible := true, Cout := array{}}
    genre_piece{Id := "barricade_en_bois", Nom := "Barricade en bois", Techno := "barricade_en_bois", Place := place_piece.Objet, Vie := 350.0, Largeur := 1.58, Profondeur := 0.4, Hauteur := 1.69, Maxi := 40, Cible := true, Cout := array{}}
    genre_piece{Id := "cloche_d_alarme", Nom := "Cloche d'alarme", Techno := "cloche_d_alarme", Place := place_piece.Objet, Vie := 200.0, Largeur := 0.57, Profondeur := 0.53, Hauteur := 3.21, Maxi := 1, Cible := false, Cout := array{}}
    genre_piece{Id := "douve_de_pieux", Nom := "Douve de pieux", Techno := "douve_de_pieux", Place := place_piece.Objet, Vie := 400.0, Largeur := 4.8, Profondeur := 0.58, Hauteur := 1.21, Maxi := 40, Cible := false, Cout := array{}}
    genre_piece{Id := "forge", Nom := "Forge", Techno := "forge", Place := place_piece.Objet, Vie := 400.0, Largeur := 1.14, Profondeur := 0.88, Hauteur := 1.34, Maxi := 2, Cible := false, Cout := array{}}
    genre_piece{Id := "canape", Nom := "Canapé", Techno := "canape", Place := place_piece.Objet, Vie := 200.0, Largeur := 2.58, Profondeur := 0.86, Hauteur := 1.22, Maxi := 4, Cible := false, Cout := array{}}
    genre_piece{Id := "etabli_renforce", Nom := "Établi renforcé", Techno := "etabli_renforce", Place := place_piece.Objet, Vie := 400.0, Largeur := 2.56, Profondeur := 0.7, Hauteur := 0.88, Maxi := 2, Cible := false, Cout := array{}}
    genre_piece{Id := "table_de_soins", Nom := "Table de soins", Techno := "table_de_soins", Place := place_piece.Objet, Vie := 300.0, Largeur := 2.43, Profondeur := 1.3, Hauteur := 1.08, Maxi := 2, Cible := false, Cout := array{}}
    genre_piece{Id := "barbeles", Nom := "Barbelés", Techno := "barbeles", Place := place_piece.Bord, Vie := 300.0, Largeur := 4.8, Profondeur := 1.51, Hauteur := 1.39, Maxi := 40, Cible := false, Cout := array{}}
    genre_piece{Id := "broyeur", Nom := "Broyeur", Techno := "broyeur", Place := place_piece.Objet, Vie := 400.0, Largeur := 0.98, Profondeur := 0.96, Hauteur := 1.44, Maxi := 2, Cible := false, Cout := array{}}
    genre_piece{Id := "tour_de_guet", Nom := "Tour-réservoir", Techno := "tour_de_guet", Place := place_piece.Objet, Vie := 500.0, Largeur := 2.64, Profondeur := 2.64, Hauteur := 4.9, Maxi := 4, Cible := false, Cout := array{}}
    genre_piece{Id := "coffre_en_metal", Nom := "Coffre en métal", Techno := "coffre_en_metal", Place := place_piece.Objet, Vie := 400.0, Largeur := 1.3, Profondeur := 1.19, Hauteur := 0.87, Maxi := 6, Cible := false, Cout := array{}}
    genre_piece{Id := "piege_a_ours", Nom := "Piège à ours", Techno := "piege_a_ours", Place := place_piece.Objet, Vie := 200.0, Largeur := 1.61, Profondeur := 0.89, Hauteur := 0.66, Maxi := 30, Cible := false, Cout := array{}}
    genre_piece{Id := "chausse_trappes", Nom := "Chausse-trappes", Techno := "chausse_trappes", Place := place_piece.Objet, Vie := 250.0, Largeur := 1.09, Profondeur := 1.37, Hauteur := 1.45, Maxi := 30, Cible := false, Cout := array{}}
    genre_piece{Id := "filet_tombant", Nom := "Filet tombant", Techno := "filet_tombant", Place := place_piece.Bord, Vie := 250.0, Largeur := 4.58, Profondeur := 0.46, Hauteur := 1.72, Maxi := 20, Cible := false, Cout := array{}}
    genre_piece{Id := "socle_a_trophee", Nom := "Socle à trophée", Techno := "socle_a_trophee", Place := place_piece.Objet, Vie := 200.0, Largeur := 3.38, Profondeur := 3.38, Hauteur := 0.79, Maxi := 6, Cible := false, Cout := array{}}
