using { /Fortnite.com/AI }
using { /Fortnite.com/Characters }
using { /Fortnite.com/Game }
using { /Verse.org/Simulation }
using { /Verse.org/SceneGraph }
using { /Verse.org/SpatialMath }

temoin_touche := class:
    Nom:string
    Quand(Agent:agent):void =
        Print("ESSAI15 temoin {Nom} touche")

# Quel enfant empêche d'utiliser un objet : une lueur, une lampe, un battant ?
essai := class:
    Jeu:jeu_zombie_device

    Temoin(Nom:string, Ou:vector3, Genre:int):void =
        Objet := entity{}
        Interaction := basic_interactable_component{Entity := Objet}
        set Interaction.CanInteractMessage = TexteLibre("Témoin {Nom}")
        Objet.AddComponents(array{Modeles.SM_coffre_au_tresor{Entity := Objet}})
        Objet.AddComponents(array{Interaction})
        Enfant := entity{}
        if (Genre = 1):
            Halo := ModeleLueur(Enfant, 2)
            set Halo.Collidable = false
            set Halo.Queryable = false
            Enfant.AddComponents(array{Halo})
            Objet.AddEntities(array{Enfant})
        else if (Genre = 2):
            Lumiere := sphere_light_component{Entity := Enfant}
            set Lumiere.Intensity = 40.0
            Enfant.AddComponents(array{Lumiere})
            Enfant.SetLocalTransform(transform{Translation := vector3{Left := 0.0, Up := 110.0, Forward := 0.0}})
            Objet.AddEntities(array{Enfant})
        else if (Genre = 3):
            Enfant.AddComponents(array{Modeles.SM_plan{Entity := Enfant}})
            Enfant.SetLocalTransform(transform{Translation := vector3{Left := 0.0, Up := 110.0, Forward := 0.0}})
            Objet.AddEntities(array{Enfant})
        else if (Genre = 4):
            Halo := ModeleLueur(Enfant, 3)
            set Halo.Collidable = false
            Enfant.AddComponents(array{Halo})
            Objet.AddEntities(array{Enfant})
        Jeu.AjouterAuMonde(Objet)
        Objet.SetGlobalTransform(transform{Translation := Ou})
        Interaction.SucceededEvent.Subscribe(temoin_touche{Nom := Nom}.Quand)

    Faire()<suspends>:void =
        loop:
            if (J := Jeu.Joueurs()[0], P := J.GetFortCharacter[], P.IsActive[]) then break
            Sleep(0.5)
        Sleep(5.0)
        if (J := Jeu.Joueurs()[0], P := J.GetFortCharacter[]):
            Ici := PositionCorps(P) + vector3{Left := 0.0, Up := -90.0, Forward := 0.0}
            Temoin("nu", Ici + vector3{Left := -500.0, Up := 0.0, Forward := 300.0}, 0)
            Temoin("lueur", Ici + vector3{Left := -250.0, Up := 0.0, Forward := 300.0}, 1)
            Temoin("lampe", Ici + vector3{Left := 0.0, Up := 0.0, Forward := 300.0}, 2)
            Temoin("battant", Ici + vector3{Left := 250.0, Up := 0.0, Forward := 300.0}, 3)
            Temoin("lueur visible", Ici + vector3{Left := 500.0, Up := 0.0, Forward := 300.0}, 4)
            Print("ESSAI15 pret")
