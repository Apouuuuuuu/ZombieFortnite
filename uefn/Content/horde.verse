# Ce qui rend la horde vivante : elle apprend de nos défenses, certaines nuits sont rouges,
# des migrations traversent la carte, et des repaires sont à vider dans chaque région.

using { /Fortnite.com/AI }
using { /Fortnite.com/Characters }
using { /Fortnite.com/Game }
using { /Verse.org/Random }
using { /Verse.org/SceneGraph }
using { /Verse.org/Simulation }
using { /Verse.org/SpatialMath }

# Ce que la horde apprend quand une défense a trop tué pendant un siège.
adaptation := struct<computes>:
    # La cause des morts : voir Jeu.Cause.
    Contre:string
    Nom:string
    Conseil:string

LesAdaptations:[]adaptation = array:
    adaptation{Contre := "piege", Nom := "Elle se protège des pièges", Conseil := "sors les tourelles ou les explosifs"}
    adaptation{Contre := "tourelle", Nom := "Elle brouille les tourelles", Conseil := "compte sur tes pièges et tes armes"}
    adaptation{Contre := "feu", Nom := "Elle arrive détrempée, le feu prend mal", Conseil := "l'électricité lui fait deux fois plus mal"}
    adaptation{Contre := "explosion", Nom := "Elle avance dispersée, les explosions touchent moins", Conseil := "vise un par un"}
    adaptation{Contre := "arme", Nom := "Elle court plus vite vers toi", Conseil := "ralentis-la avec des barbelés et du froid"}

horde_vivante := class:
    Jeu:jeu_zombie_device
    # Nombre de morts par cause pendant le siège en cours.
    var Morts:[string]int = map{}
    var Rouge:logic = false
    var RepaireEnCours:logic = false
    # Les Porteurs présents : brillent en bleu, fuient, et valent un point.
    var Porteurs:[agent]logic = map{}

    # ---------- La horde apprend ----------

    # La base est celle de l'hôte, la mémoire de la horde aussi.
    Apprises()<transacts>:[]string =
        if (Hote := Jeu.Base().Hote?) then LireSauvegarde(Hote).Adaptations else array{}

    Connue(Contre:string)<transacts><decides>:void =
        Jeu.Univers().Siege?
        Trouvees := for (A : Apprises(), A = Contre) do 1
        Trouvees.Length > 0

    # Ce qu'il reste d'un dégât quand la horde sait s'en protéger.
    Reste(Cause:string)<transacts>:float =
        if (Cause = "electricite", Connue["feu"]) then 2.0 else if (Cause = "arme" or Cause = "tourelle") then 1.0 else if (Connue[Cause]) then 0.5 else 1.0

    NoterMort(Cause:string):void =
        if (Jeu.Univers().Siege?):
            Avant := if (N := Morts[Cause]) then N else 0
            if (set Morts[Cause] = Avant + 1) {}

    DebutDuSiege():void =
        set Morts = map{}
        Noms := for (A : LesAdaptations, Connue[A.Contre]) do A.Nom
        if (Noms.Length > 0):
            spawn { Prevenir(Noms) }

    Prevenir(Noms:[]string)<suspends>:void =
        Sleep(7.0)
        for (Nom : Noms):
            Jeu.Annonces.Show(TexteLibre("La horde a appris. {Nom}"), ?DisplayTime := 5.0)
            Sleep(5.5)

    # Elle retient la défense qui a le plus tué. Deux souvenirs à la fois, le plus ancien s'efface.
    FinDuSiege()<suspends>:void =
        var Pire:string = ""
        var Mieux:int = 5
        for (Cause -> N : Morts, N > Mieux):
            set Mieux = N
            set Pire = Cause
        if (Pire <> "", Hote := Jeu.Base().Hote?):
            Sac := LireSauvegarde(Hote)
            Autres := for (A : Sac.Adaptations, A <> Pire) do A
            Gardees := if (Autres.Length > 1, Fin := Autres.Slice[Autres.Length - 1]) then Fin else Autres
            if (EcrireSauvegarde[Hote, AvecAdaptations(Sac, Gardees + array{Pire})]) {}
            Sleep(7.0)
            for (A : LesAdaptations, A.Contre = Pire):
                Jeu.Annonces.Show(TexteLibre("La horde a retenu la leçon ({Mieux} morts). Au prochain siège : {A.Nom}. Conseil : {A.Conseil}"), ?DisplayTime := 9.0)

    # ---------- Nuits rouges et migrations ----------

    DebutDeNuit():void =
        set Rouge = false
        if (not Jeu.Univers().Siege?, Jeu.NumeroJour >= 4, GetRandomInt(1, 100) <= 18):
            set Rouge = true
            Jeu.Annonces.Show(TexteLibre("Nuit rouge : ils sont bien plus nombreux, et leur butin est doublé"), ?DisplayTime := 6.0)

    FinDeNuit():void =
        set Rouge = false

    # Certains jours, un groupe traverse la carte. On peut l'éviter ou lui tomber dessus.
    BoucleMigration()<suspends>:void =
        loop:
            Sleep(GetRandomFloat(260.0, 480.0))
            Vivants := for (J : Jeu.Joueurs(), P := J.GetFortCharacter[], P.IsActive[]) do P
            if (not Jeu.Nuit?, Jeu.NumeroJour >= 2, not Jeu.Univers().BossEnCours?, not RepaireEnCours?, P := Vivants[GetRandomInt(0, Vivants.Length - 1)]):
                Migration(P)

    Migration(P:fort_character)<suspends>:void =
        Vue := P.GetGlobalViewTransform()
        Depart := Jeu.EndroitPourZombie(Vue.Translation, Vue.Rotation.GetForwardAxis())
        # Ils passent de l'autre côté du joueur et continuent tout droit.
        Vers := Vue.Translation + (Vue.Translation - Depart) * 1.2
        But := vector3{Left := Vers.Left, Up := SolConnu(Vers) + 90.0, Forward := Vers.Forward}
        Jeu.Annonces.Show(TexteLibre("Une migration traverse le coin. Laisse-la passer ou prends-la par surprise"), ?DisplayTime := 6.0)
        for (N := 1..9, Jeu.Horde.Length < Jeu.ZombiesMaxi):
            Ou := Jeu.AutourDe(Depart, GetRandomFloat(100.0, 700.0))
            Rang := Jeu.Univers().ChoisirEspece(Ou)
            Venu := Jeu.Generer(Rang, vector3{Left := Ou.Left, Up := SolConnu(Ou) + 150.0, Forward := Ou.Forward}, Jeu.Univers().VieDuZombie(Rang, Ou))
            if (Z := Venu?, T := zombie_comportement[Z.GetNPCBehavior[]]):
                set T.Appat = option{But}
                set T.AppatJusqua = GetSimulationElapsedTime() + 75.0
                set T.Vue = 900.0
            Sleep(0.4)

    # ---------- Le Porteur ----------

    # Une petite chance qu'un zombie du jour en soit un.
    PeutEtrePorteur(Zombie:agent):void =
        if (not Jeu.Nuit?, GetRandomInt(1, 100) <= 3):
            DevenirPorteur(Zombie)

    DevenirPorteur(Zombie:agent):void =
        if (Corps := Zombie.GetFortCharacter[], T := zombie_comportement[Zombie.GetNPCBehavior[]]):
            if (set Porteurs[Zombie] = true) {}
            set T.Fuyard = true
            set T.Vitesse = 1.25
            spawn { Briller(Corps) }

    Briller(Corps:fort_character)<suspends>:void =
        Boule := entity{}
        Forme := Modeles.SM_p_energie{Entity := Boule}
        SansCollision(Forme)
        Lumiere := sphere_light_component{Entity := Boule}
        set Lumiere.Intensity = 60.0
        set Lumiere.AttenuationRadius = option{900.0}
        Boule.AddComponents(array{Forme})
        Boule.AddComponents(array{Lumiere})
        Jeu.AjouterAuMonde(Boule)
        loop:
            if (not Corps.IsActive[]) then break
            Boule.SetGlobalTransform(transform{Translation := Corps.GetGlobalViewTransform().Translation + vector3{Left := 0.0, Up := 75.0, Forward := 0.0}, Scale := vector3{Left := 2.2, Up := 2.2, Forward := 2.2}})
            Sleep(0.05)
        Boule.RemoveFromParent()

    PorteurTue(Zombie:agent, Joueur:player):void =
        if (Porteurs[Zombie]?):
            if (set Porteurs[Zombie] = false) {}
            if (EcrireSauvegarde[Joueur, AvecPoints(LireSauvegarde(Joueur), 1, 0)]) {}
            Jeu.Annonces.Show(Joueur, TexteLibre("Porteur éliminé : 1 point de technologie"), ?DisplayTime := 4.0)
            Jeu.Rafraichir(Joueur)

    # ---------- Disques durs et repaires ----------

    Commencer():void =
        for (I -> D : DisquesDuMonde):
            PoserDisque(I, D)
        for (I -> R : RepairesDuMonde):
            PoserRepaire(I, R)

    PoserDisque(Rang:int, D:endroit):void =
        Objet := entity{}
        Interaction := basic_interactable_component{Entity := Objet}
        set Interaction.CanInteractMessage = TexteLibre("Lire le disque dur")
        Forme := Modeles.SM_r_cle_usb{Entity := Objet}
        SansCollision(Forme)
        set Forme.Queryable = true
        Objet.AddComponents(array{Forme})
        Objet.AddComponents(array{Interaction})
        Jeu.AjouterAuMonde(Objet)
        Objet.SetGlobalTransform(transform{Translation := PositionDe(D) + vector3{Left := 0.0, Up := 12.0, Forward := 0.0}, Scale := vector3{Left := 2.6, Up := 2.6, Forward := 2.6}})
        Interaction.SucceededEvent.Subscribe(disque_lu{Vivante := Self, Rang := Rang}.Quand)

    LireDisque(Joueur:player, Rang:int):void =
        Cle := "disque_{Rang}"
        Sac := LireSauvegarde(Joueur)
        if (Connait[Sac, Cle]):
            Jeu.Annonces.Show(Joueur, TexteLibre("Tu as déjà lu ce disque dur"), ?DisplayTime := 2.0)
        else:
            Gain := 1 + (if (M := Mod[Rang, 3]) then M else 0)
            if (EcrireSauvegarde[Joueur, AvecPoints(AvecTechno(Sac, Cle), Gain, 0)]) {}
            Jeu.Annonces.Show(Joueur, TexteLibre("Disque dur : {Gain} point(s) de technologie"), ?DisplayTime := 4.0)
            Jeu.GagnerXp(Joueur, 60)

    Vide(Rang:int)<transacts><decides>:void =
        Hote := Jeu.Base().Hote?
        Connait[LireSauvegarde(Hote), "repaire_{Rang}"]

    VidesPar(Sac:sauvegarde_joueur)<transacts>:int =
        Faits := for (I -> R : RepairesDuMonde, Connait[Sac, "repaire_{I}"]) do 1
        Faits.Length

    # Une zone libérée reste plus calme : deux fois moins de zombies le jour.
    Liberee(Ici:vector3)<transacts><decides>:void =
        Pres := for (I -> R : RepairesDuMonde, Distance(PositionDe(R), Ici) < 6500.0, Vide[I]) do 1
        Pres.Length > 0

    CombienVides(Region:string)<transacts>:tuple(int, int) =
        Tous := for (I -> R : RepairesDuMonde, R.Zone = Region) do I
        Faits := for (I : Tous, Vide[I]) do 1
        (Faits.Length, Tous.Length)

    PoserRepaire(Rang:int, R:endroit):void =
        Objet := entity{}
        Interaction := basic_interactable_component{Entity := Objet}
        set Interaction.CanInteractMessage = TexteLibre("Vider le repaire")
        Objet.AddComponents(array{Modeles.SM_nid{Entity := Objet}})
        Objet.AddComponents(array{Interaction})
        Jeu.AjouterAuMonde(Objet)
        Objet.SetGlobalTransform(transform{Translation := PositionDe(R), Scale := vector3{Left := 0.55, Up := 0.55, Forward := 0.55}})
        Interaction.SucceededEvent.Subscribe(repaire_touche{Vivante := Self, Rang := Rang, Lieu := R}.Quand)

    Attaquer(Joueur:player, Rang:int, R:endroit):void =
        if (RepaireEnCours? or Jeu.Univers().BossEnCours?):
            Jeu.Annonces.Show(Joueur, TexteLibre("Finis d'abord le combat en cours"), ?DisplayTime := 2.0)
        else:
            set RepaireEnCours = true
            spawn { Vider(Rang, R) }

    # Trois vagues. Il faut tout tuer sans s'éloigner.
    Vider(Rang:int, R:endroit)<suspends>:void =
        Ici := PositionDe(R)
        D := LaRegion(Ici).Danger
        var Perdu:logic = false
        for (Vague := 1..3, not Perdu?):
            Jeu.Annonces.Show(TexteLibre("Repaire : vague {Vague} sur 3"), ?DisplayTime := 3.0)
            var Groupe:[]fort_character = array{}
            Nombre := 2 + Vague + Jeu.Quotient0(D, 20) + 2 * Max(0, Jeu.Joueurs().Length - 1)
            for (N := 1..Nombre):
                Ou := Jeu.AutourDe(Ici, GetRandomFloat(500.0, 1100.0))
                Espece := Jeu.Univers().ChoisirEspece(Ou)
                Venu := Jeu.Generer(Espece, vector3{Left := Ou.Left, Up := SolConnu(Ou) + 160.0, Forward := Ou.Forward}, Jeu.Univers().VieDuZombie(Espece, Ou))
                if (Z := Venu?, C := Z.GetFortCharacter[]):
                    set Groupe += array{C}
                    if (T := zombie_comportement[Z.GetNPCBehavior[]]):
                        T.Facher(120.0)
                Sleep(0.35)
            var Temps:float = 0.0
            loop:
                Sleep(1.0)
                set Temps += 1.0
                Debout := for (C : Groupe, C.IsActive[]) do C
                if (Debout.Length = 0) then break
                if (Jeu.Univers().LoinDeTous(Ici) > 7000.0 or Temps > 150.0):
                    set Perdu = true
                    for (C : Debout):
                        C.Damage(999999.0)
                    break
        if (Perdu?):
            Jeu.Annonces.Show(TexteLibre("Le repaire tient toujours. Reviens mieux armé"), ?DisplayTime := 4.0)
        else:
            Recompenser(Rang, R)
        set RepaireEnCours = false

    Recompenser(Rang:int, R:endroit):void =
        Cle := "repaire_{Rang}"
        Region := LaRegion(PositionDe(R))
        for (Joueur : Jeu.Joueurs()):
            Sac := LireSauvegarde(Joueur)
            Premiere := if (Connait[Sac, Cle]) then false else true
            if (Premiere?):
                if (EcrireSauvegarde[Joueur, AvecPoints(AvecTechno(Sac, Cle), 0, 1)]) {}
            Jeu.Univers().DonnerButin(Joueur, Region.Id, if (Premiere?) then 5 else 2)
            Jeu.GagnerXp(Joueur, if (Premiere?) then 100 + 8 * Region.Danger else 40 + 2 * Region.Danger)
        Compte := CombienVides(Region.Id)
        Jeu.Annonces.Show(TexteLibre("Repaire vidé : 1 point spécial\n{Region.Nom} : {Compte(0)} repaires vidés sur {Compte(1)}"), ?DisplayTime := 6.0)

disque_lu := class:
    Vivante:horde_vivante
    Rang:int

    Quand(Agent:agent):void =
        if (Joueur := player[Agent]):
            Vivante.LireDisque(Joueur, Rang)

repaire_touche := class:
    Vivante:horde_vivante
    Rang:int
    Lieu:endroit

    Quand(Agent:agent):void =
        if (Joueur := player[Agent]):
            Vivante.Attaquer(Joueur, Rang, Lieu)
