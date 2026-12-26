# Le comportement d'un zombie : il va vers le joueur le plus proche et le frappe.

using { /Fortnite.com/AI }
using { /Fortnite.com/Animation/PlayAnimation }
using { /Fortnite.com/Characters }
using { /Fortnite.com/Game }
using { /Fortnite.com/Playspaces }
using { /Verse.org/Random }
using { /Verse.org/SceneGraph }
using { /Verse.org/Simulation }
using { /Verse.org/SpatialMath }

zombie_comportement := class(npc_behavior):
    var Degats:float = 8.0
    # Dégâts sur les murs, et ce que ce zombie fait en plus en touchant : acide, électricité, froid.
    var Casse:float = 20.0
    var Effet:string = ""
    # De milieu de corps à milieu de corps : collés, ils sont à environ 1 m.
    Portee:float = 200.0
    # Réglés par le jeu juste après l'apparition.
    var Vitesse:float = 0.6
    var Vue:float = 2500.0
    # Donné par le jeu : sert à casser ce qui barre la route.
    var Jeu:?jeu_zombie_device = false
    var BloqueJusqua:float = 0.0
    BloqueEvent:event() = event(){}

    # Force de la région où il est apparu : il frappe plus fort les joueurs trop faibles pour elle.
    var Danger:int = 0
    # Son agressivité : 0.4 mou, 1.0 normal, au-dessus de 2.0 enragé.
    var Rage:float = 1.0
    # Aux aguets : immobile tant que personne n'approche.
    var Guet:logic = false
    # Le Porteur : il fuit dès qu'il voit quelqu'un.
    var Fuyard:logic = false
    # En colère jusqu'à ce moment : il voit de loin et ne lâche plus.
    var FacheJusqua:float = 0.0
    var DernierCri:float = -60.0
    # Le joueur est sous sa cape : il ne le voit plus, sauf collé à lui.
    var AveugleJusqua:float = 0.0
    # Un marchand : il marche vers cet endroit et ne fait de mal à personne.
    var Etape:?vector3 = false

    var FuiteJusqua:float = 0.0
    var RalentiJusqua:float = 0.0
    # Un bruit ou une base à attaquer, à la place du joueur.
    var Appat:?vector3 = false
    var AppatJusqua:float = 0.0
    var FuiteDepuis:vector3 = vector3{Left := 0.0, Up := 0.0, Forward := 0.0}

    # Joue un des gestes de coup réglés sur l'appareil du jeu.
    Geste(Corps:fort_character):void =
        if (J := Jeu?, J.AnimsCoup.Length > 0, Anim := J.AnimsCoup[GetRandomInt(0, J.AnimsCoup.Length - 1)], Controleur := Corps.GetPlayAnimationController[]):
            Controleur.Play(Anim, ?BlendInTime := 0.08, ?BlendOutTime := 0.2)

    Fuir(Depuis:vector3, Secondes:float):void =
        set FuiteDepuis = Depuis
        set FuiteJusqua = GetSimulationElapsedTime() + Secondes
        BloqueEvent.Signal()

    Facher(Secondes:float):void =
        set FacheJusqua = Max(FacheJusqua, GetSimulationElapsedTime() + Secondes)

    # Étourdi, pris dans un piège ou dans des bolas.
    Bloquer(Secondes:float):void =
        set BloqueJusqua = Max(BloqueJusqua, GetSimulationElapsedTime() + Secondes)
        BloqueEvent.Signal()

    OnBegin<override>()<suspends>:void =
        if:
            Agent := GetAgent[]
            Corps := Agent.GetFortCharacter[]
            Entite := GetEntity[]
            Actions := Entite.GetComponent[npc_actions_component]
        then:
            loop:
                Attente := BloqueJusqua - GetSimulationElapsedTime()
                if (Attente > 0.0):
                    Actions.StopNavigation()
                    Sleep(Attente)
                set Actions.MovementSpeedMultiplier = if (RalentiJusqua > GetSimulationElapsedTime()) then 0.5 else Vitesse
                if (But := Etape?):
                    if (Distance(Position(Corps), But) > 260.0):
                        Bute := Marcher(Corps, Actions, MakeNavigationTarget(But), 60.0, 6.0)
                        if (Bute?):
                            SeDegager(Corps, Actions, But)
                    Sleep(0.4)
                else if (FuiteJusqua > GetSimulationElapsedTime()):
                    Ici := Position(Corps)
                    Loin := Ici + (Ici - FuiteDepuis).MakeUnitVector() * 2500.0
                    Marcher(Corps, Actions, MakeNavigationTarget(vector3{Left := Loin.Left, Up := Ici.Up, Forward := Loin.Forward}), 100.0, 2.0)
                    Sleep(0.1)
                else if (Bruit := Appat?, AppatJusqua > GetSimulationElapsedTime(), Distance(Position(Corps), Bruit) > 260.0, not JoueurColle[Corps]):
                    Bute := Marcher(Corps, Actions, MakeNavigationTarget(Bruit), 150.0, 4.0)
                    if (Bute?, BloqueJusqua < GetSimulationElapsedTime()):
                        Tape := TaperDevant(Corps)
                        if (not Tape?):
                            SeDegager(Corps, Actions, Bruit)
                    Sleep(0.1)
                else if (Cible := PlusProche[Corps]):
                    if (Fuyard?):
                        Fuir(Position(Cible(1)), 3.0)
                    # Il a vu quelqu'un : il ne lâche plus pendant 25 secondes, même si on sort de sa vue.
                    Facher(25.0)
                    Fache := true
                    # Les agressifs courent plus vite et crient pour appeler les autres.
                    if (RalentiJusqua < GetSimulationElapsedTime()):
                        set Actions.MovementSpeedMultiplier = Min(2.0, Vitesse * (0.95 + 0.22 * Min(2.6, Rage)) * (if (Fache?) then 1.1 else 1.0))
                    if (Rage >= 1.4, GetSimulationElapsedTime() - DernierCri > 25.0, J := Jeu?):
                        set DernierCri = GetSimulationElapsedTime()
                        J.Univers().Appeler(Position(Corps), 1500.0 + 600.0 * Rage, 10.0)
                    # Il suit le joueur sans s'arrêter : le but bouge avec lui, le chemin n'est pas refait à chaque seconde.
                    var Coince:logic = false
                    if (Distance(Position(Corps), Position(Cible(1))) > Portee):
                        set Coince = Marcher(Corps, Actions, MakeNavigationTarget(Cible(0)), 90.0, 6.0, ?Proie := option{Cible(1)})
                    Ecart := Distance(Position(Corps), Position(Cible(1)))
                    if (Fuyard? or BloqueJusqua > GetSimulationElapsedTime()):
                        Sleep(0.05)
                    else if (Ecart <= Portee, Cible(1).IsActive[]):
                        set Echecs = 0
                        Trop := if (J := Jeu?) then J.Univers().TropFort(Cible(0), Danger) else 0
                        # Le geste d'abord : le bras part, puis le coup porte.
                        if (J := Jeu?, J.AnimsCoup.Length > 0):
                            Geste(Corps)
                            Sleep(0.25)
                        # Le temps du geste, le joueur a pu reculer : le coup passe à côté.
                        if (Distance(Position(Corps), Position(Cible(1))) <= Portee + 60.0):
                            # En nommant l'auteur du coup, le jeu montre au joueur d'où il vient.
                            Cible(1).Damage(damage_args{Instigator := option{Corps}, Source := option{Corps}, Amount := Degats * (1.0 + 0.06 * Trop)})
                            if (J := Jeu?):
                                J.Mordu(Cible(0))
                                J.Univers().ToucheParZombie(Cible(0), Cible(1), Effet)
                        # Un mou frappe toutes les 1,6 s, un enragé presque deux fois par seconde.
                        Sleep(Max(0.55, 1.8 - 0.5 * Rage))
                    else if (Coince?):
                        # Un mur de la base lui barre la route : il le casse. Sinon il se dégage.
                        Tape := TaperDevant(Corps)
                        if (Tape?):
                            set Echecs = 0
                        # Le joueur est juste au-dessus, sur un rebord ou un toit : il l'atteint de justesse.
                        else if (Ecart <= Portee + 150.0, Cible(1).IsActive[], not Tranquille[Cible(1), 9999.0]):
                            Geste(Corps)
                            Cible(1).Damage(damage_args{Instigator := option{Corps}, Source := option{Corps}, Amount := Degats})
                            if (J := Jeu?):
                                J.Mordu(Cible(0))
                            Sleep(Max(0.8, 2.0 - 0.5 * Rage))
                        else:
                            SeDegager(Corps, Actions, Position(Cible(1)))
                else if (Guet?):
                    Actions.StopNavigation()
                    Sleep(0.5)
                else:
                    Roder(Corps, Actions)

    # Combien de fois de suite il s'est retrouvé coincé.
    var Echecs:int = 0

    # Marche vers un but, et rend vrai s'il est resté coincé. Il s'arrête quand il arrive, quand la durée est passée,
    # quand on le bloque, ou dès qu'il n'avance plus.
    Marcher(Corps:fort_character, Actions:npc_actions_component, But:navigation_target, Pres:float, Duree:float, ?Proie:?fort_character = false, ?Allure:movement_type = movement_type.Running)<suspends>:logic =
        var Coince:logic = false
        race:
            BloqueEvent.Await()
            block:
                Actions.NavigateTo(But, ?MovementType := Allure, ?ReachRadius := Pres, ?AllowPartialPath := true)
                # Le chemin s'arrête là : le but est peut-être hors d'atteinte. On laisse le compteur ci-dessous en juger.
                Sleep(Duree)
            block:
                Debut := GetSimulationElapsedTime()
                var Avant:vector3 = Position(Corps)
                var Sur_place:float = 0.0
                loop:
                    Sleep(0.25)
                    Ici := Position(Corps)
                    if (P := Proie?, Distance(Ici, Position(P)) <= Portee) then break
                    if (GetSimulationElapsedTime() - Debut > Duree) then break
                    # Moins de 20 cm en un quart de seconde : il pousse contre quelque chose.
                    if (Distance(Ici, Avant) < 20.0) then set Sur_place += 0.25 else set Sur_place = 0.0
                    set Avant = Ici
                    if (Sur_place >= 1.0):
                        set Coince = true
                        break
        Coince

    # Il frappe le morceau de base le plus proche. Rend faux s'il n'y en a pas.
    TaperDevant(Corps:fort_character)<suspends>:logic =
        if (J := Jeu?, P := J.Base().PieceProche[Position(Corps)]):
            Geste(Corps)
            Sleep(0.25)
            J.Base().Abimer(P, Casse)
            Sleep(0.9)
            true
        else:
            false

    # Coincé contre un décor. D'abord un pas de côté ; puis il saute par-dessus ; enfin, si personne ne le regarde de près,
    # il repart d'un autre endroit. Un zombie qui pousse un arbre ne fait peur à personne.
    SeDegager(Corps:fort_character, Actions:npc_actions_component, But:vector3)<suspends>:void =
        set Echecs += 1
        Ici := Position(Corps)
        Plat := vector3{Left := But.Left - Ici.Left, Up := 0.0, Forward := But.Forward - Ici.Forward}
        Long := Max(1.0, Sqrt(Plat.Left * Plat.Left + Plat.Forward * Plat.Forward))
        Vers := vector3{Left := Plat.Left / Long, Up := 0.0, Forward := Plat.Forward / Long}
        Sens := if (GetRandomInt(0, 1) = 0) then 1.0 else -1.0
        Cote := vector3{Left := Vers.Forward * Sens, Up := 0.0, Forward := -Vers.Left * Sens}
        if (Echecs >= 4, J := Jeu?, J.Univers().LoinDeTous(Ici) > 1300.0):
            Regard := (But - Ici).MakeUnitVector()
            if (Corps.TeleportTo[J.EndroitPourZombie(But, Regard), Corps.GetGlobalViewTransform().Rotation]) {}
            set Echecs = 0
            Sleep(0.3)
        else if (Mod[Echecs, 2] = 0):
            # Un bond par-dessus la clôture, le muret ou la voiture.
            Corps.SetLinearVelocity(Vers * 520.0 + vector3{Left := 0.0, Up := 780.0, Forward := 0.0})
            Sleep(0.9)
        else:
            Marcher(Corps, Actions, MakeNavigationTarget(Ici + Cote * 450.0 + Vers * 120.0), 60.0, 1.6)

    # Personne en vue : il traîne, en se rapprochant peu à peu du joueur le plus proche.
    Roder(Corps:fort_character, Actions:npc_actions_component)<suspends>:void =
        Ici := Position(Corps)
        var Vers:vector3 = vector3{Left := 0.0, Up := 0.0, Forward := 0.0}
        if (Espace := Corps.GetPlayspaceDuZombie[]):
            var Mini:float = 12000.0
            for (Joueur : Espace.GetPlayers(), Perso := Joueur.GetFortCharacter[], Perso.IsActive[], not Tranquille[Perso, 9999.0]):
                Lui := Position(Perso)
                Ecart := Distance(Ici, Lui)
                if (Ecart < Mini):
                    set Mini = Ecart
                    set Vers = (Lui - Ici) * (700.0 / Max(1.0, Ecart))
        Ailleurs := Ici + Vers + vector3{Left := GetRandomFloat(-800.0, 800.0), Up := 0.0, Forward := GetRandomFloat(-800.0, 800.0)}
        Bute := Marcher(Corps, Actions, MakeNavigationTarget(vector3{Left := Ailleurs.Left, Up := Ici.Up, Forward := Ailleurs.Forward}), 100.0, 5.0, ?Allure := movement_type.Walking)
        if (Bute?):
            SeDegager(Corps, Actions, Ailleurs)
        else:
            set Echecs = 0
        Sleep(GetRandomFloat(0.2, 1.2))

    # Le milieu du corps. La vue d'un joueur est sa caméra, 3 m derrière lui : avec elle, un zombie en face ne touchait jamais.
    Position(Corps:fort_character)<transacts>:vector3 = PositionCorps(Corps)

    JoueurColle(Corps:fort_character)<transacts><decides>:void =
        Cible := PlusProche[Corps]
        Distance(Position(Corps), Position(Cible(1))) < 500.0

    # Le joueur vivant le plus proche, s'il est assez près pour être vu.
    PlusProche(Corps:fort_character)<transacts><decides>:tuple(agent, fort_character) =
        Espace := Corps.GetPlayspaceDuZombie[]
        var Meilleur:?tuple(agent, fort_character) = false
        var Mini:float = if (AveugleJusqua > GetSimulationElapsedTime()) then 150.0 else if (FacheJusqua > GetSimulationElapsedTime()) then Max(Vue, 9000.0) else Vue
        for (Joueur : Espace.GetPlayers(), Perso := Joueur.GetFortCharacter[], Perso.IsActive[]):
            Ecart := Distance(Position(Corps), Position(Perso))
            if (Ecart < Mini, not Tranquille[Perso, Ecart]):
                set Mini = Ecart
                set Meilleur = option{(Joueur, Perso)}
        Meilleur?

    # Le jour, personne ne vient chercher un joueur dans sa base : seul un zombie fâché, ou collé à lui, s'en prend à lui.
    # C'est là qu'on lit le menu, qu'on fabrique et qu'on construit sans se faire mordre dans le dos.
    Tranquille(Perso:fort_character, Ecart:float)<transacts><decides>:void =
        J := Jeu?
        not J.Nuit?
        not J.Univers().BossEnCours?
        FacheJusqua < GetSimulationElapsedTime()
        Ecart > 420.0
        Ici := Position(Perso)
        Abs(Ici.Left) < 2900.0
        Abs(Ici.Forward) < 2900.0

(Corps:fort_character).GetPlayspaceDuZombie()<transacts><decides>:fort_playspace =
    Agent := Corps.GetAgent[]
    Agent.GetPlayspaceForEntity[]
