# Les objets Fortnite posés pendant la partie : murs, machines, coffres, étals. Aucun modèle à nous.
# formes.verse (généré) dit quel objet va avec quelle pièce ; l'appareil du jeu porte les fiches (Fiches)
# et la réserve de murs, sols et escaliers rangée sous la carte (Reserve).

using { /Fortnite.com/Devices }
using { /UnrealEngine.com/BasicShapes }
using { /Verse.org/SceneGraph }
using { /Verse.org/Simulation }
using { /Verse.org/SpatialMath }

# Fortnite refuse plus de 200 objets créés en cours de partie : on s'arrête un peu avant.
CreesMaxi:int = 190

objet_fortnite := class<unique>:
    Prop:creative_prop
    Forme:forme
    # Son rang dans la réserve, ou -1 s'il a été créé sur le moment.
    Rang:int

magasin := class:
    Jeu:jeu_zombie_device
    var Pris:[int]logic = map{}
    var Crees:int = 0

    # Personne ne casse la réserve ni la base à coups de pioche : c'est le jeu qui compte les dégâts des zombies.
    Preparer():void =
        for (P : Jeu.Reserve):
            set P.CanBeDamaged = false

    Place(F:forme, Ici:vector3, Degres:float, Fois:float)<transacts>:transform =
        Tourne := MakeRotationFromYawPitchRollDegrees(Degres + 90.0 * F.Quart, 0.0, 0.0)
        Decale := Tourne.GetForwardAxis() * (F.Avant * Fois) + Tourne.GetLeftAxis() * (F.Gauche * Fois) + vector3{Left := 0.0, Up := F.Haut * Fois, Forward := 0.0}
        T := F.Taille * Fois
        transform{Translation := Ici + Decale, Rotation := Tourne, Scale := vector3{Left := T, Up := T, Forward := T}}

    # Où l'on range un objet : enterré sous la base. Trop loin, Fortnite ne dit plus au joueur que l'objet a bougé,
    # et il reste affiché à son ancienne place.
    Dessous(Rang:int)<transacts>:vector3 =
        A := if (N := Mod[Rang, 40]) then N else 0
        B := if (N := Mod[Rang, 37]) then N else 0
        vector3{Left := -1000.0 + 50.0 * A, Up := Jeu.SolUp() - 1800.0, Forward := -1000.0 + 50.0 * B}

    # ---------- Aperçus ----------

    var ApercusPris:[int]logic = map{}

    PrendreApercu(Rang:int)<transacts><decides>:void =
        Jeu.Apercus[Rang]
        not ApercusPris[Rang]?
        set ApercusPris[Rang] = true

    # Combien de fois encore renvoyer un aperçu sous la base : un seul envoi peut se perdre en route.
    var AEnterrer:[int]int = map{}

    RendreApercu(Rang:int):void =
        if (set ApercusPris[Rang] = false) {}
        if (set AEnterrer[Rang] = 4) {}
        Enterrer(Rang, 4)

    Enterrer(Rang:int, Fois:int):void =
        if (Prop := Jeu.Apercus[Rang]):
            # Minuscule, et chaque fois un peu ailleurs : Fortnite n'envoie que ce qui change.
            Prop.SetGlobalTransform(transform{Translation := Dessous(Rang) + vector3{Left := 0.0, Up := -20.0 * Fois, Forward := 0.0}, Scale := vector3{Left := 0.02, Up := 0.02, Forward := 0.02}})

    Menage(Tenus:[]int):void =
        for (Rang -> Pris2 : ApercusPris, Pris2?):
            Encore := for (T : Tenus, T = Rang) do T
            if (Encore.Length = 0):
                RendreApercu(Rang)
        for (Rang -> Fois : AEnterrer, Fois > 0, not ApercusPris[Rang]?):
            if (set AEnterrer[Rang] = Fois - 1) {}
            Enterrer(Rang, Fois - 1)

    TeindreApercu(Prop:creative_prop, Rouge:logic):void =
        for (I := 0..5):
            Prop.SetMaterial(if (Rouge?) then Materiaux.M_FantomeRouge{} else Materiaux.M_Fantome{}, ?Index := I)

    # Combien il en reste à poser : ceux de la réserve sont comptés, les autres partagent la limite de Fortnite.
    Restants(Id:string)<transacts>:int =
        if (F := FormeDe[Id]):
            if (F.Debut >= 0):
                Libres := for (I := F.Debut..F.Debut + F.Nombre - 1, not Pris[I]?) do 1
                Libres.Length
            else:
                Max(0, CreesMaxi - Crees)
        else:
            0

    Sortir(Id:string, Ici:vector3, Degres:float, Fois:float):?objet_fortnite =
        var Rendu:?objet_fortnite = false
        if (F := FormeDe[Id]):
            Ou := Place(F, Ici, Degres, Fois)
            if (F.Debut >= 0):
                var Libre:int = -1
                for (I := F.Debut..F.Debut + F.Nombre - 1, Libre < 0, not Pris[I]?):
                    set Libre = I
                if (Prop := Jeu.Reserve[Libre]):
                    if (set Pris[Libre] = true) {}
                    Prop.SetGlobalTransform(Ou)
                    set Rendu = option{objet_fortnite{Prop := Prop, Forme := F, Rang := Libre}}
            else if (Crees < CreesMaxi, Fiche := Jeu.Fiches[F.Rang]):
                Essai := SpawnProp(Fiche, Ou)
                # Au-delà de cent objets, c'est le second appareil qui les crée.
                Cree := if (Essai(0)?) then Essai(0) else Jeu.AideObjets.Creer(Fiche, Ou)
                if (Prop := Cree?):
                    set Crees += 1
                    set Prop.CanBeDamaged = false
                    set Rendu = option{objet_fortnite{Prop := Prop, Forme := F, Rang := -1}}
        Rendu

    Deplacer(O:objet_fortnite, Ici:vector3, Degres:float, Fois:float):void =
        if (O.Prop.IsValid[]):
            O.Prop.SetGlobalTransform(Place(O.Forme, Ici, Degres, Fois))

    # Un mur retourne sous la carte, le reste disparaît.
    Ranger(O:objet_fortnite):void =
        if (O.Rang >= 0):
            O.Prop.SetGlobalTransform(transform{Translation := Dessous(O.Rang)})
            if (set Pris[O.Rang] = false) {}
        else if (O.Prop.IsValid[]):
            O.Prop.Dispose()
            set Crees = Max(0, Crees - 1)

    # Duree : combien de secondes il faut rester appuyé (0 : tout de suite).
    # Une boîte invisible autour de l'objet, qui porte le « E : ouvrir ». On passe à travers.
    Poignee(Id:string, Ici:vector3, Degres:float, Fois:float, Texte:string, ?Duree:float = 0.0):tuple(entity, basic_interactable_component) =
        E := entity{}
        D := if (T := TailleDe[Id]) then T else (1.0, 1.0, 1.0)
        Boite := cube{Entity := E}
        Traverser(Boite)
        set Boite.Visible = false
        set Boite.Queryable = true
        Action := if (Duree > 0.0) then basic_interactable_component{Entity := E, InteractableDuration := option{interactable_duration{InteractDuration := Duree}}} else basic_interactable_component{Entity := E}
        set Action.CanInteractMessage = TexteLibre(Texte)
        E.AddComponents(array{Boite})
        E.AddComponents(array{Action})
        Jeu.AjouterAuMonde(E)
        E.SetGlobalTransform(transform{Translation := Ici + vector3{Left := 0.0, Up := D(2) * 50.0 * Fois, Forward := 0.0}, Rotation := MakeRotationFromYawPitchRollDegrees(Degres, 0.0, 0.0), Scale := vector3{Left := (D(1) + 0.1) * Fois, Up := (D(2) + 0.1) * Fois, Forward := (D(0) + 0.1) * Fois}})
        Traverser(Boite)
        set Boite.Queryable = true
        (E, Action)

    Lumiere(Ici:vector3, Force:float, Portee:float):entity =
        Lampe := entity{}
        Ampoule := sphere_light_component{Entity := Lampe}
        set Ampoule.Intensity = Force
        set Ampoule.AttenuationRadius = option{Portee}
        Lampe.AddComponents(array{Ampoule})
        Jeu.AjouterAuMonde(Lampe)
        Lampe.SetGlobalTransform(transform{Translation := Ici})
        Lampe

# On passe à travers, et les zombies ne le contournent pas.
Traverser(M:mesh_component):void =
    set M.Collidable = false
    set M.Queryable = false
    set M.CanAffectNavigation = false

aide_objets_device := class(creative_device):
    Creer(Fiche:creative_prop_asset, Ou:transform):?creative_prop =
        SpawnProp(Fiche, Ou)(0)
