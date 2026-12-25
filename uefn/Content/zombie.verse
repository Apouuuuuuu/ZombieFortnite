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
            var Avant:vector3 = Position(Corps)
            loop:
                Attente := BloqueJusqua - GetSimulationElapsedTime()
                if (Attente > 0.0):
                    Actions.StopNavigation()
                    Sleep(Attente)
                set Actions.MovementSpeedMultiplier = if (RalentiJusqua > GetSimulationElapsedTime()) then 0.5 else Vitesse
                if (But := Etape?):
                    if (Distance(Position(Corps), But) > 260.0):
                        race:
                            Actions.NavigateTo(MakeNavigationTarget(But), ?MovementType := movement_types.Running, ?ReachRadius := 60.0, ?AllowPartialPath := true)
                            Sleep(4.0)
                    Sleep(0.4)
                else if (FuiteJusqua > GetSimulationElapsedTime()):
                    Ici := Position(Corps)
                    Loin := Ici + (Ici - FuiteDepuis).MakeUnitVector() * 2500.0
                    race:
                        Actions.NavigateTo(MakeNavigationTarget(vector3{Left := Loin.Left, Up := Ici.Up, Forward := Loin.Forward}), ?MovementType := movement_types.Running, ?AllowPartialPath := true)
                        Sleep(2.0)
                    Sleep(0.1)
                else if (Bruit := Appat?, AppatJusqua > GetSimulationElapsedTime(), Distance(Position(Corps), Bruit) > 260.0, not JoueurColle[Corps]):
                    set Avant = Position(Corps)
                    race:
                        Actions.NavigateTo(MakeNavigationTarget(Bruit), ?MovementType := movement_types.Running, ?ReachRadius := 150.0, ?AllowPartialPath := true)
                        BloqueEvent.Await()
                        Sleep(1.2)
                    if (Distance(Position(Corps), Avant) < 70.0, BloqueJusqua < GetSimulationElapsedTime(), J := Jeu?, P := J.Base().PieceProche[Position(Corps)]):
                        J.Base().Abimer(P, Casse)
                        Sleep(1.2)
                    Sleep(0.1)
                else if (Cible := PlusProche[Corps]):
                    if (Fuyard?):
                        Fuir(Position(Cible(1)), 3.0)
                    set Avant = Position(Corps)
                    Fache := if (FacheJusqua > GetSimulationElapsedTime()) then true else false
                    # Les agressifs courent plus vite et crient pour appeler les autres.
                    if (RalentiJusqua < GetSimulationElapsedTime()):
                        set Actions.MovementSpeedMultiplier = Min(2.0, Vitesse * (0.8 + 0.22 * Min(2.6, Rage)) * (if (Fache?) then 1.15 else 1.0))
                    if (Rage >= 1.4, GetSimulationElapsedTime() - DernierCri > 25.0, J := Jeu?):
                        set DernierCri = GetSimulationElapsedTime()
                        J.Univers().Appeler(Position(Corps), 1500.0 + 600.0 * Rage, 10.0)
                    # Les mous hésitent.
                    if (Rage < 0.7, not Fache?, GetRandomInt(1, 5) = 1):
                        Actions.StopNavigation()
                        Sleep(1.8)
                    race:
                        BloqueEvent.Await()
                        block:
                            Actions.NavigateTo(MakeNavigationTarget(Cible(0)), ?MovementType := movement_types.Running, ?ReachRadius := 90.0, ?AllowPartialPath := true)
                            # Si le chemin est bloqué, on évite de recommencer sans pause.
                            Sleep(0.2)
                        Sleep(1.0)
                    if (not Fuyard?, BloqueJusqua < GetSimulationElapsedTime(), Distance(Position(Corps), Position(Cible(1))) <= Portee, Cible(1).IsActive[]):
                        Trop := if (J := Jeu?) then J.Univers().TropFort(Cible(0), Danger) else 0
                        # Le geste d'abord : le bras part, puis le coup porte.
                        if (J := Jeu?, J.AnimsCoup.Length > 0):
                            Geste(Corps)
                            Sleep(0.25)
                        # En nommant l'auteur du coup, le jeu montre au joueur d'où il vient.
                        Cible(1).Damage(damage_args{Instigator := option{Corps}, Source := option{Corps}, Amount := Degats * (1.0 + 0.06 * Trop)})
                        if (J := Jeu?):
                            J.Mordu(Cible(0))
                            J.Univers().ToucheParZombie(Cible(0), Cible(1), Effet)
                        # Un mou frappe toutes les 1,7 s, un enragé presque deux fois par seconde.
                        Sleep(Max(0.6, 1.9 - 0.5 * Rage))
                    # Il n'avance plus : il frappe le mur ou la barricade devant lui.
                    else if (Distance(Position(Corps), Avant) < 70.0, BloqueJusqua < GetSimulationElapsedTime(), J := Jeu?, P := J.Base().PieceProche[Position(Corps)]):
                        Geste(Corps)
                        J.Base().Abimer(P, Casse)
                        Sleep(1.2)
                    # Rien ne le bloque et il n'avance plus : le joueur est sur un rebord ou un socle. Il l'atteint quand même, de justesse.
                    else if (not Fuyard?, Distance(Position(Corps), Avant) < 70.0, BloqueJusqua < GetSimulationElapsedTime(), Distance(Position(Corps), Position(Cible(1))) <= Portee + 130.0, Cible(1).IsActive[], not Tranquille[Cible(1), 9999.0]):
                        Cible(1).Damage(damage_args{Instigator := option{Corps}, Source := option{Corps}, Amount := Degats})
                        if (J := Jeu?):
                            J.Mordu(Cible(0))
                        Sleep(Max(0.8, 2.1 - 0.5 * Rage))
                else if (Guet?):
                    Actions.StopNavigation()
                    Sleep(0.5)
                else:
                    Ici := Position(Corps)
                    Ailleurs := Ici + vector3{Left := GetRandomFloat(-600.0, 600.0), Up := 0.0, Forward := GetRandomFloat(-600.0, 600.0)}
                    race:
                        Actions.NavigateTo(MakeNavigationTarget(Ailleurs), ?MovementType := movement_types.Walking, ?AllowPartialPath := true)
                        BloqueEvent.Await()
                        Sleep(3.0)
                    Sleep(1.0)

    # Le milieu du corps. La vue d'un joueur est sa caméra, 3 m derrière lui : avec elle, un zombie en face ne touchait jamais.
    Position(Corps:fort_character)<transacts>:vector3 = PositionCorps(Corps)

    JoueurColle(Corps:fort_character)<transacts><decides>:void =
        Cible := PlusProche[Corps]
        Distance(Position(Corps), Position(Cible(1))) < 500.0

    # Le joueur vivant le plus proche, s'il est assez près pour être vu.
    PlusProche(Corps:fort_character)<transacts><decides>:tuple(agent, fort_character) =
        Espace := Corps.GetPlayspaceDuZombie[]
        var Meilleur:?tuple(agent, fort_character) = false
        var Mini:float = if (AveugleJusqua > GetSimulationElapsedTime()) then 150.0 else if (FacheJusqua > GetSimulationElapsedTime()) then Max(Vue, 7000.0) else Vue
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
