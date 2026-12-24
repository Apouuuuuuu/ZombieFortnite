# Le comportement d'un zombie : il va vers le joueur le plus proche et le frappe.

using { /Fortnite.com/AI }
using { /Fortnite.com/Characters }
using { /Fortnite.com/Playspaces }
using { /Verse.org/Random }
using { /Verse.org/SceneGraph }
using { /Verse.org/Simulation }
using { /Verse.org/SpatialMath }

zombie_comportement := class(npc_behavior):
    Degats:float = 8.0
    # Un zombie collé au joueur est à environ 200 unités (épaisseur des deux corps).
    Portee:float = 270.0
    # Réglés par le jeu juste après l'apparition.
    var Vitesse:float = 0.6
    var Vue:float = 2500.0
    # Donné par le jeu : sert à casser ce qui barre la route.
    var Jeu:?jeu_zombie_device = false
    var BloqueJusqua:float = 0.0
    BloqueEvent:event() = event(){}

    var FuiteJusqua:float = 0.0
    var FuiteDepuis:vector3 = vector3{Left := 0.0, Up := 0.0, Forward := 0.0}

    Fuir(Depuis:vector3, Secondes:float):void =
        set FuiteDepuis = Depuis
        set FuiteJusqua = GetSimulationElapsedTime() + Secondes
        BloqueEvent.Signal()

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
                set Actions.MovementSpeedMultiplier = Vitesse
                if (FuiteJusqua > GetSimulationElapsedTime()):
                    Ici := Position(Corps)
                    Loin := Ici + (Ici - FuiteDepuis).MakeUnitVector() * 2500.0
                    race:
                        Actions.NavigateTo(MakeNavigationTarget(vector3{Left := Loin.Left, Up := Ici.Up, Forward := Loin.Forward}), ?MovementType := movement_types.Running, ?AllowPartialPath := true)
                        Sleep(2.0)
                    Sleep(0.1)
                else if (Cible := PlusProche[Corps]):
                    set Avant = Position(Corps)
                    race:
                        BloqueEvent.Await()
                        block:
                            Actions.NavigateTo(MakeNavigationTarget(Cible(0)), ?MovementType := movement_types.Running, ?ReachRadius := 90.0, ?AllowPartialPath := true)
                            # Si le chemin est bloqué, on évite de recommencer sans pause.
                            Sleep(0.2)
                        Sleep(1.0)
                    if (Distance(Position(Corps), Position(Cible(1))) <= Portee, Cible(1).IsActive[]):
                        Cible(1).Damage(Degats)
                        if (J := Jeu?):
                            J.Mordu(Cible(0))
                        Sleep(1.4)
                    # Il n'avance plus : il frappe le mur ou la barricade devant lui.
                    else if (Distance(Position(Corps), Avant) < 70.0, BloqueJusqua < GetSimulationElapsedTime(), J := Jeu?, P := J.Base().PieceProche[Position(Corps)]):
                        J.Base().Abimer(P, 20.0)
                        Sleep(1.2)
                else:
                    Ici := Position(Corps)
                    Ailleurs := Ici + vector3{Left := GetRandomFloat(-600.0, 600.0), Up := 0.0, Forward := GetRandomFloat(-600.0, 600.0)}
                    race:
                        Actions.NavigateTo(MakeNavigationTarget(Ailleurs), ?MovementType := movement_types.Walking, ?AllowPartialPath := true)
                        BloqueEvent.Await()
                        Sleep(3.0)
                    Sleep(1.0)

    Position(Corps:fort_character)<transacts>:vector3 = Corps.GetGlobalViewTransform().Translation

    # Le joueur vivant le plus proche, s'il est assez près pour être vu.
    PlusProche(Corps:fort_character)<transacts><decides>:tuple(agent, fort_character) =
        Espace := Corps.GetPlayspaceDuZombie[]
        var Meilleur:?tuple(agent, fort_character) = false
        var Mini:float = Vue
        for (Joueur : Espace.GetPlayers(), Perso := Joueur.GetFortCharacter[], Perso.IsActive[]):
            Ecart := Distance(Position(Corps), Position(Perso))
            if (Ecart < Mini):
                set Mini = Ecart
                set Meilleur = option{(Joueur, Perso)}
        Meilleur?

(Corps:fort_character).GetPlayspaceDuZombie()<transacts><decides>:fort_playspace =
    Agent := Corps.GetAgent[]
    Agent.GetPlayspaceForEntity[]
