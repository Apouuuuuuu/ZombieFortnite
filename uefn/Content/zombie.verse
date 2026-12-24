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

    OnBegin<override>()<suspends>:void =
        if:
            Agent := GetAgent[]
            Corps := Agent.GetFortCharacter[]
            Entite := GetEntity[]
            Actions := Entite.GetComponent[npc_actions_component]
        then:
            loop:
                set Actions.MovementSpeedMultiplier = Vitesse
                if (Cible := PlusProche[Corps]):
                    race:
                        block:
                            Actions.NavigateTo(MakeNavigationTarget(Cible(0)), ?MovementType := movement_types.Running, ?ReachRadius := 90.0, ?AllowPartialPath := true)
                            # Si le chemin est bloqué, on évite de recommencer sans pause.
                            Sleep(0.2)
                        Sleep(1.0)
                    if (Distance(Position(Corps), Position(Cible(1))) <= Portee, Cible(1).IsActive[]):
                        Cible(1).Damage(Degats)
                        Sleep(1.4)
                else:
                    Ici := Position(Corps)
                    Ailleurs := Ici + vector3{Left := GetRandomFloat(-600.0, 600.0), Up := 0.0, Forward := GetRandomFloat(-600.0, 600.0)}
                    race:
                        Actions.NavigateTo(MakeNavigationTarget(Ailleurs), ?MovementType := movement_types.Walking, ?AllowPartialPath := true)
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
