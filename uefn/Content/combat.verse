# Tout ce qui fait mal : explosions, feu, froid, électricité, tourelles. Et le courant de la base.

using { /Fortnite.com/AI }
using { /Fortnite.com/Characters }
using { /Fortnite.com/Devices }
using { /Fortnite.com/Game }
using { /Verse.org/Random }
using { /Verse.org/SceneGraph }
using { /Verse.org/Simulation }
using { /Verse.org/SpatialMath }

# Ce qui dure un moment sur un joueur : repas, stimulants, protections.
etat_joueur := class:
    var Vie:float = 0.0
    var VieJusqua:float = 0.0
    var Vitesse:float = 1.0
    var VitesseJusqua:float = 0.0
    var Degats:float = 0.0
    var DegatsJusqua:float = 0.0
    var ChaudJusqua:float = 0.0
    var AirJusqua:float = 0.0
    # Dernier endroit où il a été vu, pour le défibrillateur.
    var Ici:vector3 = vector3{Left := 0.0, Up := 200.0, Forward := 0.0}
    var Lampe:?entity = false
    var Drone:?objet_fortnite = false

combat := class:
    Jeu:jeu_zombie_device
    var Etats:[player]etat_joueur = map{}
    # Le courant de la base : produit, demandé, et s'il y en a assez.
    var Produit:int = 0
    var Demande:int = 0
    var Allume:logic = false
    # Les générateurs qui ont eu leur carburant cette minute.
    var EnPanne:logic = false
    var ManivelleJusqua:float = 0.0
    var AppelVide:float = -100.0
    var AppelCourant:float = -100.0
    var DernierPoint:float = -100.0

    Etat(Joueur:player):etat_joueur =
        if (E := Etats[Joueur]):
            E
        else:
            Nouveau := etat_joueur{}
            if (set Etats[Joueur] = Nouveau) {}
            Nouveau

    # ---------- Effets sur les zombies ----------

    Appliquer(Zombie:agent, Effet:string, Force:float, Auteur:?player):void =
        case (Effet):
            "feu" => Lent(Zombie, Force * 0.25, 4, "feu", Auteur)
            "saigne" => Lent(Zombie, Force * 0.15, 5, Jeu.Cause, Auteur)
            "acide" => Lent(Zombie, Force * 0.2, 8, "acide", Auteur)
            "toxique" => Lent(Zombie, Force * 0.2, 10, "toxique", Auteur)
            "froid" => Ralentir(Zombie, 4.0)
            "electrique" => Jeu.Bloquer(Zombie, 1.2)
            _ => {}

    Lent(Zombie:agent, Degats:float, Fois:int, Cause:string, Auteur:?player):void =
        spawn { Ronger(Zombie, Max(1.0, Degats), Fois, Cause, Auteur) }

    Ronger(Zombie:agent, Degats:float, Fois:int, Cause:string, Auteur:?player)<suspends>:void =
        for (N := 1..Fois):
            Sleep(1.0)
            Avant := Jeu.Cause
            set Jeu.Cause = Cause
            Jeu.Blesser(Zombie, Degats, Auteur)
            set Jeu.Cause = Avant

    Ralentir(Zombie:agent, Secondes:float):void =
        if (Comportement := zombie_comportement[Zombie.GetNPCBehavior[]]):
            set Comportement.RalentiJusqua = Max(Comportement.RalentiJusqua, GetSimulationElapsedTime() + Secondes)

    Attirer(Ici:vector3, Rayon:float, Secondes:float):void =
        for (Zombie : Jeu.Horde, Corps := Zombie.GetFortCharacter[], Distance(Corps.GetGlobalViewTransform().Translation, Ici) < Rayon):
            if (Comportement := zombie_comportement[Zombie.GetNPCBehavior[]]):
                set Comportement.Appat = option{Ici}
                set Comportement.AppatJusqua = GetSimulationElapsedTime() + Secondes

    # Les zombies touchés autour d'un point.
    Exploser(Centre:vector3, Rayon:float, Degats:float, Bloque:float, Effet:string, Auteur:?player):void =
        Eclater(Centre, if (Effet = "electrique") then 4 else if (Rayon > 550.0) then 3 else Tourner3())
        Avant := Jeu.Cause
        set Jeu.Cause = "explosion"
        for (Zombie : Jeu.Horde, Corps := Zombie.GetFortCharacter[], Corps.IsActive[]):
            Loin := Distance(Corps.GetGlobalViewTransform().Translation, Centre)
            if (Loin < Rayon + 60.0):
                Jeu.Blesser(Zombie, Degats * (1.0 - 0.5 * Loin / (Rayon + 60.0)), Auteur)
                if (Bloque > 0.0):
                    Jeu.Bloquer(Zombie, Bloque)
                Appliquer(Zombie, Effet, Degats, Auteur)
        set Jeu.Cause = Avant

    Disparaitre(Objet:entity, Secondes:float)<suspends>:void =
        Sleep(Secondes)
        Objet.RemoveFromParent()

    # Un éclat de Fortnite à cet endroit : 0 à 2 explosion moyenne, 3 grande, 4 électrique, 5 poussière.
    Eclater(Ici:vector3, Rang:int):void =
        if (V := Jeu.EffetsVisuels[Rang]):
            DeplacerAppareil(V, Ici.Forward, Ici.Left, Ici.Up, 0.0)
            V.Enable()
            V.Restart()

    # Trois appareils se relaient, pour que deux explosions à la suite se voient toutes les deux.
    var Relais:int = 0
    Tourner3():int =
        if (N := Mod[Relais + 1, 3]):
            set Relais = N
        Relais

    # Le feu ou la fumée qui reste au sol. Rend l'appareil, à éteindre ensuite.
    Allumer(Ici:vector3, Effet:string):?vfx_spawner_device =
        Rang := if (Effet = "feu") then 6 else if (Relais = 1) then 7 else 8
        Tourner3()
        if (V := Jeu.EffetsVisuels[Rang]):
            DeplacerAppareil(V, Ici.Forward, Ici.Left, Ici.Up, 0.0)
            V.Enable()
            option{V}
        else:
            false

    # Une flaque de feu, un nuage toxique, de la fumée ou un leurre qui sonne.
    Nuage(Centre:vector3, Rayon:float, Secondes:float, Effet:string, Force:float, Auteur:?player)<suspends>:void =
        Vu := Allumer(Centre, Effet)
        var Reste:float = Secondes
        loop:
            if (Reste <= 0.0) then break
            if (Effet = "leurre"):
                Attirer(Centre, 4500.0, 1.5)
            else:
                for (Zombie : Jeu.Horde, Corps := Zombie.GetFortCharacter[], Corps.IsActive[], Distance(Corps.GetGlobalViewTransform().Translation, Centre) < Rayon + 80.0):
                    if (Effet = "fumee"):
                        Jeu.Bloquer(Zombie, 1.0)
                    else:
                        Jeu.Blesser(Zombie, Max(6.0, Force * 0.3), Auteur)
                        if (Effet = "froid"):
                            Ralentir(Zombie, 2.0)
                        if (Effet = "electrique"):
                            Jeu.Bloquer(Zombie, 0.6)
            Sleep(1.0)
            set Reste -= 1.0
        if (V := Vu?):
            V.Disable()

    # ---------- Traits de tir ----------

    Trait(Depart:vector3, Arrivee:vector3, Nom:string):void =
        Objet := entity{}
        Forme := case (Nom):
            "tir_energie" => FormeTir(Modeles.SM_tir_energie{Entity := Objet})
            "tir_plasma" => FormeTir(Modeles.SM_tir_plasma{Entity := Objet})
            "tir_feu" => FormeTir(Modeles.SM_tir_feu{Entity := Objet})
            "tir_vert" => FormeTir(Modeles.SM_tir_vert{Entity := Objet})
            "tir_givre" => FormeTir(Modeles.SM_tir_givre{Entity := Objet})
            _ => FormeTir(Modeles.SM_tir{Entity := Objet})
        SansCollision(Forme)
        Objet.AddComponents(array{Forme})
        Jeu.AjouterAuMonde(Objet)
        Vers := Arrivee - Depart
        Long := Max(1.0, Distance(Arrivee, Depart))
        Objet.SetGlobalTransform(transform{Translation := Depart, Rotation := MakeShortestRotationBetween(vector3{Left := 0.0, Up := 0.0, Forward := 1.0}, Vers * (1.0 / Long)), Scale := vector3{Left := 1.0, Up := 1.0, Forward := Long / 100.0}})
        spawn { Disparaitre(Objet, 0.12) }

    FormeTir(M:mesh_component):mesh_component = M

    # ---------- Tourelles ----------

    PlusProcheZombie(Ici:vector3, Portee:float)<transacts><decides>:tuple(agent, vector3) =
        var Trouve:?tuple(agent, vector3) = false
        var Mieux:float = Portee
        for (Zombie : Jeu.Horde, Corps := Zombie.GetFortCharacter[], Corps.IsActive[]):
            Lui := Corps.GetGlobalViewTransform().Translation + vector3{Left := 0.0, Up := -40.0, Forward := 0.0}
            Loin := Distance(Lui, Ici)
            if (Loin < Mieux):
                set Mieux = Loin
                set Trouve = option{(Zombie, Lui)}
        Trouve?

    BoucleTourelles()<suspends>:void =
        loop:
            Sleep(0.25)
            if (Jeu.Horde.Length > 0):
                Maintenant := GetSimulationElapsedTime()
                # Une horde qui brouille les tourelles les fait tirer deux fois moins souvent.
                Lenteur := if (Jeu.HordeVivante().Connue["tourelle"]) then 2.0 else 1.0
                set Jeu.Cause = "tourelle"
                if (Maintenant - DernierPoint > 10.0):
                    set DernierPoint = Maintenant
                    for (P : Jeu.Base().Pieces, T := P.Tourelle?):
                        Pres := if (Z := PlusProcheZombie[P.Position, 1000000.0]) then Distance(Z(1), P.Position) else -1.0
                        var Sorte:string = "fausse"
                        if (D := P.Vraie?):
                            Visee := D.GetTarget()
                            set Sorte = if (Visee?) then "vraie, vise" else "vraie, sans cible"
                        Print("TOURELLE {Sorte} {T.Id} balles {P.Balles} courant {if (Allume?) then "oui" else "non"} produit {Produit} demande {Demande} zombie a {Pres} portee {T.Portee} horde {Jeu.Horde.Length}")
                # Les vraies tourelles : ouvertes quand elles ont du courant et des munitions, fermées sinon.
                for (P : Jeu.Base().Pieces, P.Debout?, D := P.Vraie?, T := P.Tourelle?):
                    if (T.Munition <> "", P.Balles <= 0):
                        Recharger(P, T)
                    Prete := if (Allume? or not DemandeDuCourant[T.Id], T.Munition = "" or P.Balles > 0) then true else false
                    if (Prete?, not P.VraieAllumee?):
                        D.Enable()
                        set P.VraieAllumee = true
                    else if (not Prete?, P.VraieAllumee?):
                        D.Disable()
                        set P.VraieAllumee = false
                    Visee := D.GetTarget()
                    if (Prete?, not Visee?, Cible := PlusProcheZombie[P.Position + vector3{Left := 0.0, Up := T.Hauteur, Forward := 0.0}, T.Portee]):
                        D.SetTarget(Cible(0))
                for (P : Jeu.Base().Pieces, T := P.Tourelle?, Maintenant - P.DernierTir >= T.Delai * Lenteur):
                    if (Allume? or not DemandeDuCourant[T.Id]):
                        TirerAvec(P, T, Maintenant)
                    else if (Maintenant - AppelCourant > 40.0, PlusProcheZombie[P.Position, T.Portee]):
                        set AppelCourant = Maintenant
                        Jeu.Dire(TexteLibre("{P.Genre.Nom} : à l'arrêt, la base manque de courant"), 4.0)
                set Jeu.Cause = "arme"

    DemandeDuCourant(Id:string)<transacts><decides>:void =
        CourantDe[Id] < 0

    TirerAvec(P:piece_vivante, T:tourelle, Maintenant:float):void =
        Bouche := P.Position + vector3{Left := 0.0, Up := T.Hauteur, Forward := 0.0}
        set Jeu.Cause = if (T.Effet = "feu") then "feu" else if (T.Effet = "electrique") then "electricite" else "tourelle"
        if (Cible := PlusProcheZombie[Bouche, T.Portee]):
            if (T.Munition <> "", P.Balles <= 0):
                Recharger(P, T)
            if (T.Munition = "" or P.Balles > 0):
                set P.DernierTir = Maintenant
                if (T.Munition <> ""):
                    set P.Balles -= 1
                # La vraie tourelle tourne et tire toute seule : pas de trait dessiné par-dessus.
                if (not P.Vraie?):
                    TournerVers(P, Cible(1))
                    Trait(Bouche, Cible(1), T.Tir)
                Hote := Jeu.Base().Hote
                if (T.Rayon > 0.0):
                    if (T.Degats >= 60.0):
                        Exploser(Cible(1), T.Rayon, T.Degats, 0.3, T.Effet, Hote)
                    else:
                        for (Zombie : Jeu.Horde, Corps := Zombie.GetFortCharacter[], Distance(Corps.GetGlobalViewTransform().Translation, Cible(1)) < T.Rayon):
                            Jeu.Blesser(Zombie, T.Degats, Hote)
                            Appliquer(Zombie, T.Effet, T.Degats, Hote)
                else:
                    Jeu.Blesser(Cible(0), T.Degats, Hote)
                    Appliquer(Cible(0), T.Effet, T.Degats, Hote)
            else if (Maintenant - AppelVide > 25.0):
                set AppelVide = Maintenant
                Jeu.Dire(TexteLibre("{P.Genre.Nom} : plus de munitions ({NomObjet(T.Munition)})"), 3.0)

    # La tourelle pivote vers ce qu'elle vise : sa gueule est la façade de l'objet Fortnite (voir tools/formes.py).
    TournerVers(P:piece_vivante, But:vector3):void =
        if (O := P.Corps?):
            Degres := ArcTan(But.Forward - P.Position.Forward, P.Position.Left - But.Left) * 180.0 / PiFloat
            Jeu.Magasin().Deplacer(O, P.Position, Degres - 90.0 * O.Forme.Quart, 1.0)

    # Prend les munitions chez l'hôte, ou chez celui qui recharge à la main.
    Recharger(P:piece_vivante, T:tourelle):void =
        for (Joueur : Jeu.Joueurs(), P.Balles < 100):
            RechargerAvec(Joueur, P, T)

    RechargerAvec(Joueur:player, P:piece_vivante, T:tourelle):void =
        if (Veut := Ceil[(100 - P.Balles) * 1.0 / (T.Coups * 1.0)], Veut > 0):
            Pris := Jeu.Prendre(Joueur, T.Munition, Veut)
            set P.Balles += Pris * T.Coups

    # ---------- Courant ----------

    # Compte ce qui est produit et demandé, cinq fois par minute.
    BoucleCourant()<suspends>:void =
        var Tour:int = 0
        loop:
            Compter(if (Mod[Tour, 12] = 0) then true else false)
            set Tour += 1
            Sleep(5.0)

    Compter(Minute:logic):void =
        var Plus:int = 0
        var Moins:int = 0
        Base := Jeu.Base()
        for (Id -> Valeur : CourantDe, N := Base.Nombre(Id), N > 0):
            if (Valeur < 0):
                set Moins += -Valeur * N
            else:
                set Plus += case (Id):
                    "generateur_a_manivelle" => if (ManivelleJusqua > GetSimulationElapsedTime()) then Valeur * N else 0
                    "panneau_solaire" => if (Jeu.Nuit?) then 0 else Valeur * N
                    "generateur_a_essence" => Bruler("essence", N, Valeur, Minute, 5)
                    "generateur_a_charbon" => Bruler("charbon", 2 * N, Valeur * N, Minute, 1)
                    "grand_generateur" => Bruler("essence", N, Valeur * N, Minute, 1)
                    "batterie_de_stockage" => if (Jeu.Nuit?) then 30 * N else 0
                    _ => Valeur * N
        # Chaque ingénieur rescapé fait tourner la base un peu mieux.
        if (Plus > 0, Jeu.Univers().AMetier["ingenieur"]):
            set Plus += 15
        Avant := Allume
        set Produit = Plus
        set Demande = Moins
        set Allume = if (Moins > 0, Plus >= Moins) then true else if (Moins = 0, Plus > 0) then true else false
        if (Avant?, not Allume?, Moins > 0):
            Jeu.Dire(TexteLibre("Coupure de courant : il faut {Moins}, la base en fait {Plus}"), 5.0)

    # Le carburant vient du sac de l'hôte. L'essence d'un petit générateur dure 5 minutes.
    var Reservoirs:[string]int = map{}
    Bruler(Carburant:string, Nombre:int, Valeur:int, Minute:logic, Minutes:int):int =
        Cle := "{Carburant}{Minutes}"
        var Reste:int = if (R := Reservoirs[Cle]) then R else 0
        if (Minute?):
            set Reste -= 1
        if (Reste < 0 or (Reste = 0 and Minute?) or (Reste = 0 and not Reservoirs[Cle])):
            # Le carburant se prend dans le coffre d'abord, puis dans le sac.
            if (Hote := Jeu.Base().Hote?, Combien(Jeu.SacAuComplet(Hote), Carburant) >= Nombre):
                Jeu.Prendre(Hote, Carburant, Nombre)
                set Reste = Minutes
        set Reste = Max(0, Reste)
        if (set Reservoirs[Cle] = Reste) {}
        Donne := if (Minutes = 5) then Valeur * Nombre else Valeur
        if (Reste > 0) then Donne else 0

    # ---------- Petits effets de tous les instants ----------

    # Deux fois par seconde : soins, froid, air toxique, lampes, drone, aimant.
    BoucleCorps()<suspends>:void =
        var Tour:int = 0
        loop:
            Sleep(0.5)
            set Tour += 1
            Base := Jeu.Base()
            for (Joueur : Jeu.Joueurs(), Perso := Joueur.GetFortCharacter[], Perso.IsActive[]):
                E := Etat(Joueur)
                Sac := LireSauvegarde(Joueur)
                Ici := Perso.GetGlobalViewTransform().Translation
                set E.Ici = Ici
                Maintenant := GetSimulationElapsedTime()
                var Soin:float = 0.0
                if (Infirmerie := Base.LePlusPresDe["infirmerie"], Distance(Infirmerie.Position, Ici) < 700.0):
                    set Soin += 1.5
                if (Allume?, Base.Nombre("infirmerie_de_pointe") > 0, Base.DansLaBase[Joueur]):
                    set Soin += 3.0
                if (Combien(Sac, "tenue_vivante") > 0):
                    set Soin += 1.5
                if (Jeu.Univers().AMetier["medecin"], Base.DansLaBase[Joueur]):
                    set Soin += 0.8
                if (Soin > 0.0, Perso.GetHealth() < Perso.GetMaxHealth()):
                    Perso.SetHealth(Min(Perso.GetMaxHealth(), Perso.GetHealth() + Soin))
                # Le froid de la montagne et l'air de la zone contaminée.
                Zone := RegionDe(Ici)
                Protege := if (Zone = "montagne") then Chaud(Sac, E, Ici) else if (Zone = "contamine") then Respire(Sac, E, Ici) else true
                if (not Protege?, Tour > 20, Perso.GetHealth() > 8.0):
                    Perso.SetHealth(Perso.GetHealth() - (if (Zone = "montagne") then 1.0 else 2.0))
                    if (Mod[Tour, 24] = 0):
                        Jeu.Dire(Joueur, TexteLibre(if (Zone = "montagne") then "Tu gèles : tenue grand froid, chocolat chaud ou chauffage" else "Air toxique : tenue filtrante, pilule ou purificateur"), 3.0)
                if (Combien(Sac, "coeur_de_givre") > 0):
                    for (Zombie : Jeu.Horde, Corps := Zombie.GetFortCharacter[], Distance(Corps.GetGlobalViewTransform().Translation, Ici) < 900.0):
                        Ralentir(Zombie, 1.0)
                if (Combien(Sac, "drone_de_combat") > 0, Mod[Tour, 2] = 0):
                    DroneTire(Joueur, E, Ici)
                Eclairer(Joueur, E, Sac, Ici)
                # La vie en plus d'un repas s'arrête à l'heure.
                if (E.Vie > 0.0, Maintenant > E.VieJusqua):
                    set E.Vie = 0.0
                    Jeu.AppliquerEquipement(Joueur, false)

    Chaud(Sac:sauvegarde_joueur, E:etat_joueur, Ici:vector3):logic =
        if (Combien(Sac, "grand_froid") > 0 or Combien(Sac, "motorisee") > 0 or Combien(Sac, "tenue_vivante") > 0 or E.ChaudJusqua > GetSimulationElapsedTime() or (Allume? and Jeu.Base().Nombre("chauffage_electrique") > 0 and Distance(Ici, vector3{Left := 0.0, Up := Ici.Up, Forward := 0.0}) < 4000.0)) then true else false

    Respire(Sac:sauvegarde_joueur, E:etat_joueur, Ici:vector3):logic =
        if (Combien(Sac, "filtrante") > 0 or Combien(Sac, "motorisee") > 0 or Combien(Sac, "tenue_vivante") > 0 or E.AirJusqua > GetSimulationElapsedTime() or (Allume? and Jeu.Base().Nombre("purificateur_d_air") > 0)) then true else false

    # Lampe frontale et lunettes de nuit : une lumière qui suit le joueur la nuit.
    Eclairer(Joueur:player, E:etat_joueur, Sac:sauvegarde_joueur, Ici:vector3):void =
        Lunettes := if (Combien(Sac, "lunettes_de_nuit") > 0) then true else false
        Veut := if (Jeu.Nuit?, (Lunettes? or Combien(Sac, "lampe_frontale") > 0)) then true else false
        if (Lampe := E.Lampe?):
            if (Veut?):
                Lampe.SetGlobalTransform(transform{Translation := Ici + vector3{Left := 0.0, Up := 60.0, Forward := 0.0}})
            else:
                Lampe.RemoveFromParent()
                set E.Lampe = false
        else if (Veut?):
            Nouvelle := entity{}
            Lumiere := sphere_light_component{Entity := Nouvelle}
            set Lumiere.Intensity = if (Lunettes?) then 160.0 else 60.0
            set Lumiere.AttenuationRadius = option{if (Lunettes?) then 6000.0 else 2200.0}
            Nouvelle.AddComponents(array{Lumiere})
            Jeu.AjouterAuMonde(Nouvelle)
            set E.Lampe = option{Nouvelle}

    DroneTire(Joueur:player, E:etat_joueur, Ici:vector3):void =
        Place := Ici + vector3{Left := 70.0, Up := 110.0, Forward := 70.0}
        if (Drone := E.Drone?):
            Jeu.Magasin().Deplacer(Drone, Place, 0.0, 0.5)
        else:
            set E.Drone = Jeu.Magasin().Sortir("nid_de_drones", Place, 0.0, 0.5)
        if (Cible := PlusProcheZombie[Place, 3000.0]):
            Trait(Place, Cible(1), "tir_energie")
            Jeu.Blesser(Cible(0), 90.0, option{Joueur})

    # ---------- Repas et soins ----------

    Prendre(Joueur:player, Id:string):void =
        for (P : Prises, P.Id = Id, Combien(LireSauvegarde(Joueur), Id) > 0):
            Jeu.Donner(Joueur, Id, -1)
            if (P.Equipe?):
                for (Autre : Jeu.Joueurs()):
                    Effets(Autre, P)
            else:
                Effets(Joueur, P)
            Jeu.Dire(Joueur, TexteLibre("{NomObjet(Id)} : c'est pris"), 2.0)

    Effets(Joueur:player, P:prise):void =
        E := Etat(Joueur)
        Fin := GetSimulationElapsedTime() + P.Duree
        if (P.Vie > 0.0):
            set E.Vie = Max(E.Vie, P.Vie)
            set E.VieJusqua = Fin
        if (P.Degats > 0.0):
            set E.Degats = P.Degats / 100.0
            set E.DegatsJusqua = Fin
        if (P.Chaud?):
            set E.ChaudJusqua = Fin
        if (P.Air?):
            set E.AirJusqua = Fin
        if (P.Vitesse > 1.0):
            Jeu.Accelerer(Joueur, P.Vitesse, P.Duree)
        Jeu.AppliquerEquipement(Joueur, false)
        if (Perso := Joueur.GetFortCharacter[], Perso.IsActive[]):
            if (P.Soin > 0.0):
                Perso.SetHealth(Min(Perso.GetMaxHealth(), Perso.GetHealth() + P.Soin))
            if (P.Bouclier > 0.0):
                if (Perso.GetMaxShield() < 100.0):
                    Perso.SetMaxShield(100.0)
                Perso.SetShield(Min(Max(100.0, Perso.GetMaxShield()), Perso.GetShield() + P.Bouclier))

    # Dégâts en plus : repas, viseur, trophées. 0,25 veut dire un quart en plus.
    DegatsEnPlus(Joueur:player, Loin:float):float =
        E := Etat(Joueur)
        Sac := LireSauvegarde(Joueur)
        Repas := if (E.DegatsJusqua > GetSimulationElapsedTime()) then E.Degats else 0.0
        Viseur := if (Loin > 600.0, Combien(Sac, "viseur") > 0) then 0.10 else 0.0
        Lunette := if (Loin > 2500.0, Combien(Sac, "lunette_de_precision") > 0) then 0.40 else 0.0
        Trophees := if (Jeu.Base().Nombre("socle_a_trophee") > 0) then 0.05 * Jeu.Univers().BossBattus(Sac) else 0.0
        Repas + Viseur + Lunette + Trophees
