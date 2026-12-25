# La base : ce qui se construit, où, combien ça tient, et la sauvegarde.
# Les pièces sont posées sur une grille de cases de 4 m, avec des étages de 3,2 m.

using { /Fortnite.com/Characters }
using { /Fortnite.com/Devices }
using { /Fortnite.com/Game }
using { /Fortnite.com/Input/Character }
using { /Verse.org/Input }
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

DemiCase:float = 200.0
HauteurEtage:float = 320.0
LimiteBase:int = 11
EtageMaxi:int = 3
PiecesMaxi:int = 350
# On ne fabrique avec les stations que près de la base, en unités.
RayonBase:float = 3300.0

# Ce que chaque joueur est en train de poser.
constructeur := class:
    Jeu:jeu_zombie_device
    Joueur:player
    # Vide quand on démonte.
    Genre:?genre_piece
    Fin:event() = event(){}
    var Tour:int = 0
    var Visee:?piece_sauvee = false
    var ADemonter:?piece_vivante = false

    var EnCours:logic = false

    var DernierGeste:float = 0.0

    Tourner(Agent:agent):void =
        if (Agent = Joueur, T := Mod[Tour + 1, 4]):
            set Tour = T

    # Le tir arrive par deux chemins, au cas où l'un des deux ne marche pas chez un joueur.
    Poser(Agent:agent):void =
        if (Agent = Joueur, GetSimulationElapsedTime() - DernierGeste > 0.25):
            set DernierGeste = GetSimulationElapsedTime()
            Valider()

    PoserAussi(R:tuple(player, logic)):void = Poser(R(0))
    TournerAussi(R:tuple(player, logic)):void = Tourner(R(0))

    Valider():void =
        if (G := Genre?):
            if (V := Visee?):
                Jeu.Base().PoserPiece(Joueur, G, V)
        else if (P := ADemonter?):
            Jeu.Base().Demonter(Joueur, P)

    # L'aperçu suit le regard jusqu'à ce qu'on arrête.
    Lancer()<suspends>:void =
        Apercu := entity{}
        Bon := entity{}
        Mauvais := entity{}
        FormeBon := Modeles.SM_fantome{Entity := Bon}
        FormeMauvais := Modeles.SM_fantome_rouge{Entity := Mauvais}
        for (F : array{FormeBon, FormeMauvais}):
            SansCollision(F)
        Bon.AddComponents(array{FormeBon})
        Mauvais.AddComponents(array{FormeMauvais})
        # Pour démonter, la boîte rouge est la racine : un enfant de racine vide ne s'affiche pas.
        RougeSeul := Modeles.SM_fantome_rouge{Entity := Apercu}
        if (G := Genre?):
            Boite := transform{Translation := vector3{Left := 0.0, Up := -2.0, Forward := 0.0}, Scale := vector3{Left := G.Profondeur + 0.06, Up := G.Hauteur + 0.06, Forward := G.Largeur + 0.06}}
            Bon.SetLocalTransform(Boite)
            Mauvais.SetLocalTransform(Boite)
            if (M := ModelePiece[Apercu, G.Id]):
                SansCollision(M)
                Apercu.AddComponents(array{M})
            Apercu.AddEntities(array{Bon, Mauvais})
        else:
            SansCollision(RougeSeul)
            Apercu.AddComponents(array{RougeSeul})
        Jeu.AjouterAuMonde(Apercu)
        # Cachés sous la carte tant qu'on ne vise rien.
        Cachette := vector3{Left := 0.0, Up := Jeu.SolUp() - 3000.0, Forward := 0.0}
        Boutons := array{Jeu.BoutonPoser, Jeu.BoutonTourner}
        for (Bouton : Boutons):
            Bouton.Register(Joueur)
        Abo1 := Jeu.BoutonPoser.PressedEvent.Subscribe(Poser)
        Abo2 := Jeu.BoutonTourner.PressedEvent.Subscribe(Tourner)
        var Autres:[]cancelable = array{}
        if (Entree := GetPlayerInput[Joueur]):
            set Autres = array{Entree.GetInputEvents(WeaponPrimary).TriggerActivationEvent.Subscribe(PoserAussi), Entree.GetInputEvents(Reload).TriggerActivationEvent.Subscribe(TournerAussi)}
        set EnCours = true
        race:
            Fin.Await()
            loop:
                if (Perso := Joueur.GetFortCharacter[], Perso.IsActive[]):
                    if (G := Genre?):
                        V := Jeu.Base().Viser(Perso, G, Tour)
                        set Visee = option{V}
                        Possible := Jeu.Base().Raison(Joueur, G, V)
                        Apercu.SetGlobalTransform(Jeu.Base().Placement(V, G.Place))
                        set FormeBon.Visible = if (Possible = "") then true else false
                        set FormeMauvais.Visible = if (Possible = "") then false else true
                        Jeu.Aider(Joueur, if (Possible = "") then "{G.Nom}\nTirer : poser     S'accroupir : tourner     Viser : arrêter" else "{G.Nom} : {Possible}\nS'accroupir : tourner     Viser : arrêter")
                    else:
                        set ADemonter = Jeu.Base().PieceVisee(Perso)
                        if (P := ADemonter?):
                            Place := Jeu.Base().Placement(P.Donnee, P.Genre.Place)
                            Apercu.SetGlobalTransform(transform{Translation := Place.Translation, Rotation := Place.Rotation, Scale := vector3{Left := P.Genre.Profondeur + 0.1, Up := P.Genre.Hauteur + 0.1, Forward := P.Genre.Largeur + 0.1}})
                            Jeu.Aider(Joueur, "Démonter : {P.Genre.Nom}\nTirer : récupérer     Viser : arrêter")
                        else:
                            Apercu.SetGlobalTransform(transform{Translation := Cachette})
                            Jeu.Aider(Joueur, "Regarde un morceau de la base à démonter\nViser : arrêter")
                else:
                    break
                Sleep(0.06)
        set EnCours = false
        Abo1.Cancel()
        Abo2.Cancel()
        for (Abo : Autres):
            Abo.Cancel()
        for (Bouton : Boutons):
            Bouton.Unregister(Joueur)
        Apercu.RemoveFromParent()
        Jeu.Aider(Joueur, "")

SansCollision(M:mesh_component):void =
    set M.Collidable = false
    set M.CanAffectNavigation = false

piece_vivante := class<unique>:
    Donnee:piece_sauvee
    Genre:genre_piece
    Objet:entity
    Position:vector3
    var Vie:float
    Tourelle:?tourelle = false
    Piege:?piege = false
    var Balles:int = 30
    var DernierTir:float = 0.0
    var Battant:?entity = false
    var Ouverte:logic = false

base_du_joueur := class:
    Jeu:jeu_zombie_device
    var Pieces:[]piece_vivante = array{}
    # Celui dont la base est affichée et sauvegardée.
    var Hote:?player = false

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

    Viser(Perso:fort_character, G:genre_piece, Tour:int)<transacts>:piece_sauvee =
        Vue := Perso.GetGlobalViewTransform()
        Avant := Vue.Rotation.GetForwardAxis()
        Long := Max(0.01, Sqrt(Avant.Left * Avant.Left + Avant.Forward * Avant.Forward))
        VersL := Avant.Left / Long
        VersF := Avant.Forward / Long
        # Plus on regarde loin, plus on pose loin.
        Portee := if (Avant.Up < -0.6) then 230.0 else if (Avant.Up < -0.25) then 380.0 else 520.0
        CibleL := Vue.Translation.Left + VersL * Portee
        CibleF := Vue.Translation.Forward + VersF * Portee
        # Les yeux sont à environ 1,6 m du sol.
        Pieds := Vue.Translation.Up - Jeu.SolUp() - 100.0
        Etage0 := if (E := Floor[Pieds / HauteurEtage]) then Max(0, E) else 0
        Etage := if (Avant.Up > 0.35, G.Place <> place_piece.Objet) then Etage0 + 1 else Etage0
        # Le devant d'un modèle est à sa droite (moins Left) : on le tourne vers le joueur.
        var Quart:int = 0
        var Mieux:float = -10.0
        for (Q := 0..3):
            Gauche := NouvelleRotation(Q).GetLeftAxis()
            Note := Gauche.Left * VersL + Gauche.Forward * VersF
            if (Note > Mieux):
                set Mieux = Note
                set Quart = Q
        set Quart = if (Q2 := Mod[Quart + Tour, 4]) then Q2 else 0
        if (G.Place = place_piece.Plancher or G.Place = place_piece.Objet):
            piece_sauvee{Id := G.Id, X := 2 * Arrondi(CibleF / 400.0), Y := 2 * Arrondi(CibleL / 400.0), Etage := Etage, Quart := Quart}
        else:
            Face := NouvelleRotation(Quart).GetLeftAxis()
            if (Abs(Face.Left) > 0.5):
                piece_sauvee{Id := G.Id, X := 2 * Arrondi(CibleF / 400.0), Y := 2 * Arrondi((CibleL - 200.0) / 400.0) + 1, Etage := Etage, Quart := Quart}
            else:
                piece_sauvee{Id := G.Id, X := 2 * Arrondi((CibleF - 200.0) / 400.0) + 1, Y := 2 * Arrondi(CibleL / 400.0), Etage := Etage, Quart := Quart}

    Arrondi(V:float)<transacts>:int = if (N := Floor[V + 0.5]) then N else 0

    Placement(P:piece_sauvee, Place:place_piece)<transacts>:transform =
        Tourne := NouvelleRotation(P.Quart)
        # Une torche se colle sur la face du mur tournée vers le joueur.
        Ecart := if (Place = place_piece.Mural) then Tourne.GetLeftAxis() * -17.0 else vector3{Left := 0.0, Up := 0.0, Forward := 0.0}
        Haut := if (Place = place_piece.Mural) then 130.0 else if (Place = place_piece.Objet, SolPose[P]) then 12.0 else 0.0
        transform{Translation := vector3{Left := DemiCase * P.Y, Up := Jeu.SolUp() + HauteurEtage * P.Etage + Haut, Forward := DemiCase * P.X} + Ecart, Rotation := Tourne}

    # Y a-t-il un plancher sur cette case ?
    SolPose(P:piece_sauvee)<transacts><decides>:void =
        Trouves := for (A : Pieces, A.Genre.Place = place_piece.Plancher, A.Donnee.X = P.X, A.Donnee.Y = P.Y, A.Donnee.Etage = P.Etage) do 1
        Trouves.Length > 0

    # Pourquoi on ne peut pas poser ici. Vide : c'est bon.
    Raison(Joueur:player, G:genre_piece, V:piece_sauvee)<transacts>:string =
        Sac := LireSauvegarde(Joueur)
        if (Abs(V.X) > LimiteBase or Abs(V.Y) > LimiteBase):
            "trop loin de la base"
        else if (V.Etage > EtageMaxi):
            "trop haut"
        else if (Pieces.Length >= PiecesMaxi):
            "la base est pleine ({PiecesMaxi} morceaux)"
        else if (Nombre(G.Id) >= G.Maxi):
            "{G.Maxi} au maximum"
        else if (Occupee[G, V]):
            "la place est prise"
        else if (not Soutenue[G, V]):
            if (G.Place = place_piece.Mural) then "il faut un mur derrière" else "il faut un mur ou un sol en dessous"
        else if (Combien(Sac, G.Id) = 0, not Payer[Sac.Objets, CoutDe(G)]):
            "il manque des matériaux ({TexteAvoir(Sac, CoutDe(G))})"
        else:
            ""

    Occupee(G:genre_piece, V:piece_sauvee)<transacts><decides>:void =
        Genantes := for:
            A : Pieces
            A.Donnee.X = V.X
            A.Donnee.Y = V.Y
            A.Donnee.Etage = V.Etage
            A.Genre.Place = G.Place
            G.Place <> place_piece.Mural or A.Donnee.Quart = V.Quart
        do 1
        Genantes.Length > 0

    Soutenue(G:genre_piece, V:piece_sauvee)<transacts><decides>:void =
        if (G.Place = place_piece.Mural):
            Murs := for (A : Pieces, A.Genre.Place = place_piece.Bord, A.Donnee.X = V.X, A.Donnee.Y = V.Y, A.Donnee.Etage = V.Etage) do 1
            Murs.Length > 0
        else if (V.Etage > 0):
            Appuis := for:
                A : Pieces
                A.Genre.Place = place_piece.Bord or A.Genre.Place = place_piece.Plancher
                A.Donnee.Etage = V.Etage or A.Donnee.Etage = V.Etage - 1
                A.Genre.Place = place_piece.Bord or A.Donnee.Etage > 0
                Abs(A.Donnee.X - V.X) <= 2
                Abs(A.Donnee.Y - V.Y) <= 2
            do 1
            Appuis.Length > 0

    # Le morceau que le joueur regarde, à moins de 12 m.
    PieceVisee(Perso:fort_character)<transacts>:?piece_vivante =
        Vue := Perso.GetGlobalViewTransform()
        Avant := Vue.Rotation.GetForwardAxis()
        var Trouvee:?piece_vivante = false
        var Mieux:float = 280.0
        for (P : Pieces):
            Milieu := P.Position + vector3{Left := 0.0, Up := P.Genre.Hauteur * 50.0, Forward := 0.0}
            Vers := Milieu - Vue.Translation
            Loin := DotProduct(Vers, Avant)
            if (Loin > 0.0, Loin < 1200.0):
                Ecart := Distance(Milieu, Vue.Translation + Avant * Loin) + Loin * 0.1
                if (Ecart < Mieux):
                    set Mieux = Ecart
                    set Trouvee = option{P}
        Trouvee

    # ---------- Poser et démonter ----------

    PoserPiece(Joueur:player, G:genre_piece, V:piece_sauvee):void =
        if (Raison(Joueur, G, V) = ""):
            Sac := LireSauvegarde(Joueur)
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
                if (EcrireSauvegarde[Joueur, Copie(Sac, ?Objets := Reste)]):
                    set Ecrit = true
                if (Ecrit?):
                    Creer(V, G)
                    Sauver()
                    if (Reserve = 0):
                        Jeu.GagnerXp(Joueur, if (G.Place = place_piece.Objet) then 10 else 1)
                    Jeu.Rafraichir(Joueur)
                    # Plus rien à poser de ce genre : on sort du chantier, au lieu de laisser un fantôme rouge sur ce qu'on vient de bâtir.
                    Sac2 := LireSauvegarde(Joueur)
                    var Fini:logic = false
                    # Un atelier ou une machine se pose rarement deux fois de suite ; un mur ou un piège, si.
                    if (Nombre(G.Id) >= G.Maxi or (G.Place = place_piece.Objet and G.Maxi <= 6)):
                        set Fini = true
                    if (Combien(Sac2, G.Id) = 0, not Payer[Sac2.Objets, CoutDe(G)]):
                        set Fini = true
                    if (Fini?, C := Jeu.Chantiers[Joueur]):
                        C.Fin.Signal()
                        Jeu.Toast(Joueur, "Posé : {G.Nom}")

    Demonter(Joueur:player, P:piece_vivante):void =
        if (P.Objet.GetParent[]):
            Retirer(P)
            Jeu.Donner(Joueur, P.Donnee.Id, 1)

    Retirer(P:piece_vivante):void =
        P.Objet.RemoveFromParent()
        set Pieces = for (A : Pieces, A <> P) do A
        Sauver()

    Creer(V:piece_sauvee, G:genre_piece):void =
        Objet := entity{}
        if (Forme := ModelePiece[Objet, V.Id]):
            Objet.AddComponents(array{Forme})
        Place := Placement(V, G.Place)
        LaTourelle := for (T : Tourelles, T.Id = V.Id) do T
        LePiege := for (T : Pieges + PiegesNouveaux, T.Id = V.Id) do T
        P := piece_vivante{Donnee := V, Genre := G, Objet := Objet, Position := Place.Translation, Vie := G.Vie, Tourelle := if (T := LaTourelle[0]) then option{T} else false, Piege := if (T := LePiege[0]) then option{T} else false}
        # Ce qu'on peut faire avec : ouvrir un menu, une porte, dormir.
        Texte := if (T := LaTourelle[0], T.Munition <> "") then "Recharger" else Jeu.TexteUtiliser(V.Id)
        if (Texte <> ""):
            Interaction := basic_interactable_component{Entity := Objet}
            set Interaction.CanInteractMessage = TexteLibre(Texte)
            Objet.AddComponents(array{Interaction})
            Interaction.SucceededEvent.Subscribe(piece_utilisee{Jeu := Jeu, Piece := P}.Quand)
        Battant := entity{}
        if (Panneau := BattantDe[Battant, V.Id]):
            Battant.AddComponents(array{Panneau})
            Objet.AddEntities(array{Battant})
            set P.Battant = option{Battant}
        if (Eclaire[V.Id]):
            Lampe := entity{}
            Lumiere := sphere_light_component{Entity := Lampe}
            set Lumiere.Intensity = 40.0
            set Lumiere.AttenuationRadius = option{900.0}
            Lampe.AddComponents(array{Lumiere})
            Lampe.SetLocalTransform(transform{Translation := vector3{Left := if (V.Id = "torche_murale") then -45.0 else 0.0, Up := 110.0, Forward := 0.0}})
            Objet.AddEntities(array{Lampe})
        Jeu.AjouterAuMonde(Objet)
        Objet.SetGlobalTransform(Place)
        set Pieces += array{P}

    Eclaire(Id:string)<transacts><decides>:void =
        Id = "torche_murale" or Id = "feu_de_camp" or Id = "forge" or Jeu.Dans[Eclaires, Id]

    # La porte tourne autour de son gond, à gauche de l'ouverture.
    OuvrirPorte(P:piece_vivante):void =
        if (Battant := P.Battant?):
            set P.Ouverte = if (P.Ouverte?) then false else true
            Battant.SetLocalTransform(
                if (P.Ouverte?) then transform{Translation := vector3{Left := 78.0, Up := 0.0, Forward := -78.0}, Rotation := NouvelleRotation(1)}
                else transform{Translation := vector3{Left := 0.0, Up := 0.0, Forward := 0.0}})

    # ---------- Zombies ----------

    # Le morceau qui barre la route d'un zombie.
    PieceProche(Ici:vector3)<transacts><decides>:piece_vivante =
        var Trouvee:?piece_vivante = false
        var Mieux:float = 330.0
        for (P : Pieces, P.Genre.Cible?, not P.Ouverte?):
            Ecart := Distance(vector3{Left := Ici.Left, Up := P.Position.Up, Forward := Ici.Forward}, P.Position)
            if (Ecart < Mieux, Abs(Ici.Up - P.Position.Up) < 320.0):
                set Mieux = Ecart
                set Trouvee = option{P}
        Trouvee?

    Abimer(P:piece_vivante, Degats:float):void =
        if (P.Objet.GetParent[]):
            # Le champ de force arrête les trois quarts des coups.
            Champ := if (Jeu.Combat().Allume?, Nombre("champ_de_force") > 0) then 0.25 else 1.0
            set P.Vie -= Degats * Champ
            if (P.Vie <= 0.0):
                Retirer(P)
                Jeu.Dire(TexteLibre("Détruit : {P.Genre.Nom}"), 2.5)

    # Une fois par minute, l'établi de réparation remet la base en état.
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
    genre_piece{Id := "sol_bois", Nom := "Sol ou toit en bois", Techno := "construction_en_bois", Place := place_piece.Plancher, Vie := 200.0, Largeur := 4.0, Profondeur := 4.0, Hauteur := 0.12, Maxi := 999, Cible := false, Cout := array{ingredient{Id := "bois", Nombre := 3}}}
    genre_piece{Id := "mur_bois", Nom := "Mur en bois", Techno := "construction_en_bois", Place := place_piece.Bord, Vie := 200.0, Largeur := 4.0, Profondeur := 0.3, Hauteur := 3.2, Maxi := 999, Cible := true, Cout := array{ingredient{Id := "bois", Nombre := 3}}}
    genre_piece{Id := "encadrement_bois", Nom := "Passage en bois", Techno := "construction_en_bois", Place := place_piece.Bord, Vie := 200.0, Largeur := 4.0, Profondeur := 0.3, Hauteur := 3.2, Maxi := 999, Cible := true, Cout := array{ingredient{Id := "bois", Nombre := 3}}}
    genre_piece{Id := "fenetre_bois", Nom := "Mur avec fenêtre en bois", Techno := "construction_en_bois", Place := place_piece.Bord, Vie := 200.0, Largeur := 4.0, Profondeur := 0.3, Hauteur := 3.2, Maxi := 999, Cible := true, Cout := array{ingredient{Id := "bois", Nombre := 3}}}
    genre_piece{Id := "escalier_bois", Nom := "Escalier en bois", Techno := "construction_en_bois", Place := place_piece.Objet, Vie := 200.0, Largeur := 4.0, Profondeur := 4.0, Hauteur := 3.2, Maxi := 999, Cible := false, Cout := array{ingredient{Id := "bois", Nombre := 5}}}
    genre_piece{Id := "porte_en_bois", Nom := "Mur avec porte en bois", Techno := "porte_en_bois", Place := place_piece.Bord, Vie := 250.0, Largeur := 4.0, Profondeur := 0.3, Hauteur := 3.2, Maxi := 999, Cible := true, Cout := array{}}
    genre_piece{Id := "sol_pierre", Nom := "Sol ou toit en pierre", Techno := "construction_en_pierre", Place := place_piece.Plancher, Vie := 600.0, Largeur := 4.0, Profondeur := 4.0, Hauteur := 0.12, Maxi := 999, Cible := false, Cout := array{ingredient{Id := "pierre", Nombre := 3}}}
    genre_piece{Id := "mur_pierre", Nom := "Mur en pierre", Techno := "construction_en_pierre", Place := place_piece.Bord, Vie := 600.0, Largeur := 4.0, Profondeur := 0.36, Hauteur := 3.2, Maxi := 999, Cible := true, Cout := array{ingredient{Id := "pierre", Nombre := 3}, ingredient{Id := "ciment", Nombre := 1}}}
    genre_piece{Id := "encadrement_pierre", Nom := "Passage en pierre", Techno := "construction_en_pierre", Place := place_piece.Bord, Vie := 600.0, Largeur := 4.0, Profondeur := 0.4, Hauteur := 3.2, Maxi := 999, Cible := true, Cout := array{ingredient{Id := "pierre", Nombre := 3}, ingredient{Id := "ciment", Nombre := 1}}}
    genre_piece{Id := "fenetre_pierre", Nom := "Mur avec fenêtre en pierre", Techno := "construction_en_pierre", Place := place_piece.Bord, Vie := 600.0, Largeur := 4.0, Profondeur := 0.36, Hauteur := 3.2, Maxi := 999, Cible := true, Cout := array{ingredient{Id := "pierre", Nombre := 3}, ingredient{Id := "ciment", Nombre := 1}}}
    genre_piece{Id := "escalier_pierre", Nom := "Escalier en pierre", Techno := "construction_en_pierre", Place := place_piece.Objet, Vie := 600.0, Largeur := 4.0, Profondeur := 4.0, Hauteur := 3.2, Maxi := 999, Cible := false, Cout := array{ingredient{Id := "pierre", Nombre := 5}}}
    genre_piece{Id := "etabli", Nom := "Établi", Techno := "etabli", Place := place_piece.Objet, Vie := 300.0, Largeur := 1.9, Profondeur := 0.95, Hauteur := 1.8, Maxi := 2, Cible := false, Cout := array{}}
    genre_piece{Id := "etabli_de_reparation", Nom := "Établi de réparation", Techno := "etabli_de_reparation", Place := place_piece.Objet, Vie := 300.0, Largeur := 1.6, Profondeur := 0.95, Hauteur := 1.5, Maxi := 2, Cible := false, Cout := array{}}
    genre_piece{Id := "feu_de_camp", Nom := "Feu de camp", Techno := "feu_de_camp", Place := place_piece.Objet, Vie := 200.0, Largeur := 1.5, Profondeur := 1.5, Hauteur := 1.1, Maxi := 3, Cible := false, Cout := array{}}
    genre_piece{Id := "coffre_en_bois", Nom := "Coffre en bois", Techno := "coffre_en_bois", Place := place_piece.Objet, Vie := 200.0, Largeur := 1.2, Profondeur := 0.8, Hauteur := 0.95, Maxi := 8, Cible := false, Cout := array{}}
    genre_piece{Id := "lit", Nom := "Lit", Techno := "lit", Place := place_piece.Objet, Vie := 200.0, Largeur := 1.15, Profondeur := 2.2, Hauteur := 0.9, Maxi := 4, Cible := false, Cout := array{}}
    genre_piece{Id := "potager", Nom := "Potager", Techno := "potager", Place := place_piece.Objet, Vie := 200.0, Largeur := 2.7, Profondeur := 2.0, Hauteur := 0.6, Maxi := 3, Cible := false, Cout := array{}}
    genre_piece{Id := "torche_murale", Nom := "Torche murale", Techno := "torche_murale", Place := place_piece.Mural, Vie := 50.0, Largeur := 0.25, Profondeur := 0.4, Hauteur := 1.2, Maxi := 20, Cible := false, Cout := array{}}
    genre_piece{Id := "camp_de_bucherons", Nom := "Camp de bûcherons", Techno := "camp_de_bucherons", Place := place_piece.Objet, Vie := 300.0, Largeur := 3.4, Profondeur := 1.7, Hauteur := 2.5, Maxi := 3, Cible := false, Cout := array{}}
    genre_piece{Id := "carriere_de_pierre", Nom := "Carrière de pierre", Techno := "carriere_de_pierre", Place := place_piece.Objet, Vie := 300.0, Largeur := 2.7, Profondeur := 2.0, Hauteur := 1.5, Maxi := 3, Cible := false, Cout := array{}}
    genre_piece{Id := "collecteur_d_eau", Nom := "Collecteur d'eau", Techno := "collecteur_d_eau", Place := place_piece.Objet, Vie := 300.0, Largeur := 1.8, Profondeur := 1.8, Hauteur := 2.0, Maxi := 3, Cible := false, Cout := array{}}
    genre_piece{Id := "pics_en_bois", Nom := "Pics en bois", Techno := "pics_en_bois", Place := place_piece.Objet, Vie := 150.0, Largeur := 1.7, Profondeur := 2.1, Hauteur := 0.9, Maxi := 40, Cible := false, Cout := array{}}
    genre_piece{Id := "sacs_de_sable", Nom := "Sacs de sable", Techno := "sacs_de_sable", Place := place_piece.Bord, Vie := 350.0, Largeur := 2.4, Profondeur := 0.7, Hauteur := 0.9, Maxi := 40, Cible := true, Cout := array{}}
    genre_piece{Id := "barricade_en_bois", Nom := "Barricade en bois", Techno := "barricade_en_bois", Place := place_piece.Objet, Vie := 350.0, Largeur := 2.7, Profondeur := 2.0, Hauteur := 1.5, Maxi := 40, Cible := true, Cout := array{}}
    genre_piece{Id := "cloche_d_alarme", Nom := "Cloche d'alarme", Techno := "cloche_d_alarme", Place := place_piece.Objet, Vie := 200.0, Largeur := 1.6, Profondeur := 0.7, Hauteur := 2.4, Maxi := 1, Cible := false, Cout := array{}}
    genre_piece{Id := "douve_de_pieux", Nom := "Douve de pieux", Techno := "douve_de_pieux", Place := place_piece.Objet, Vie := 400.0, Largeur := 3.6, Profondeur := 1.5, Hauteur := 0.9, Maxi := 40, Cible := false, Cout := array{}}
    genre_piece{Id := "forge", Nom := "Forge", Techno := "forge", Place := place_piece.Objet, Vie := 400.0, Largeur := 2.8, Profondeur := 1.3, Hauteur := 2.8, Maxi := 2, Cible := false, Cout := array{}}
    genre_piece{Id := "canape", Nom := "Canapé", Techno := "canape", Place := place_piece.Objet, Vie := 200.0, Largeur := 2.2, Profondeur := 0.95, Hauteur := 1.0, Maxi := 4, Cible := false, Cout := array{}}
    genre_piece{Id := "etabli_renforce", Nom := "Établi renforcé", Techno := "etabli_renforce", Place := place_piece.Objet, Vie := 400.0, Largeur := 2.3, Profondeur := 1.05, Hauteur := 2.0, Maxi := 2, Cible := false, Cout := array{}}
    genre_piece{Id := "table_de_soins", Nom := "Table de soins", Techno := "table_de_soins", Place := place_piece.Objet, Vie := 300.0, Largeur := 1.8, Profondeur := 0.9, Hauteur := 1.3, Maxi := 2, Cible := false, Cout := array{}}
    genre_piece{Id := "barbeles", Nom := "Barbelés", Techno := "barbeles", Place := place_piece.Bord, Vie := 300.0, Largeur := 3.9, Profondeur := 1.0, Hauteur := 1.2, Maxi := 40, Cible := false, Cout := array{}}
    genre_piece{Id := "broyeur", Nom := "Broyeur", Techno := "broyeur", Place := place_piece.Objet, Vie := 400.0, Largeur := 2.3, Profondeur := 1.6, Hauteur := 1.8, Maxi := 2, Cible := false, Cout := array{}}
    genre_piece{Id := "tour_de_guet", Nom := "Tour de guet", Techno := "tour_de_guet", Place := place_piece.Objet, Vie := 500.0, Largeur := 3.4, Profondeur := 3.4, Hauteur := 7.2, Maxi := 4, Cible := false, Cout := array{}}
    genre_piece{Id := "coffre_en_metal", Nom := "Coffre en métal", Techno := "coffre_en_metal", Place := place_piece.Objet, Vie := 400.0, Largeur := 1.35, Profondeur := 0.9, Hauteur := 0.9, Maxi := 6, Cible := false, Cout := array{}}
    genre_piece{Id := "piege_a_ours", Nom := "Piège à ours", Techno := "piege_a_ours", Place := place_piece.Objet, Vie := 200.0, Largeur := 1.5, Profondeur := 1.2, Hauteur := 0.3, Maxi := 30, Cible := false, Cout := array{}}
    genre_piece{Id := "chausse_trappes", Nom := "Chausse-trappes", Techno := "chausse_trappes", Place := place_piece.Objet, Vie := 250.0, Largeur := 3.1, Profondeur := 2.9, Hauteur := 0.3, Maxi := 30, Cible := false, Cout := array{}}
    genre_piece{Id := "filet_tombant", Nom := "Filet tombant", Techno := "filet_tombant", Place := place_piece.Bord, Vie := 250.0, Largeur := 3.7, Profondeur := 0.5, Hauteur := 3.0, Maxi := 20, Cible := false, Cout := array{}}
    genre_piece{Id := "socle_a_trophee", Nom := "Socle à trophée", Techno := "socle_a_trophee", Place := place_piece.Objet, Vie := 200.0, Largeur := 0.9, Profondeur := 0.9, Hauteur := 1.5, Maxi := 6, Cible := false, Cout := array{}}
