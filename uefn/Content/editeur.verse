# Les appareils Fortnite se déplacent encore avec les anciens axes (X, Y, Z) : c'est le seul endroit qui s'en sert.

using { /Fortnite.com/Vehicles }
using { /Fortnite.com/Devices }
using { /Fortnite.com/Characters }
using { /UnrealEngine.com/Temporary/SpatialMath }

DeplacerAppareil(Appareil:creative_object, Avant:float, Gauche:float, Haut:float, Tour:float):void =
    if (Appareil.TeleportTo[vector3{X := Avant, Y := -Gauche, Z := Haut}, MakeRotation(vector3{X := 0.0, Y := 0.0, Z := 1.0}, Tour * 0.0174533)]) {}

# Le véhicule est sur le côté ou sur le toit.
Renverse(Auto:fort_vehicle)<transacts><decides>:void =
    Haut := Auto.GetTransform().Rotation.RotateVector(vector3{X := 0.0, Y := 0.0, Z := 1.0})
    Haut.Z < 0.35

Redresser(Auto:fort_vehicle):void =
    Ou := Auto.GetTransform().Translation
    if (Auto.TeleportTo[Ou + vector3{X := 0.0, Y := 0.0, Z := 180.0}, IdentityRotation()]) {}

# Où est le corps d'un personnage (le milieu, à 90 cm du sol) : avant, droite, haut.
# GetGlobalViewTransform donne la caméra, qui est 3 m derrière un joueur : à ne pas prendre pour mesurer une distance courte.
CoordonneesCorps(Perso:fort_character)<transacts>:tuple(float, float, float) =
    T := Perso.GetTransform().Translation
    (T.X, T.Y, T.Z)

# Où se trouve un appareil : avant, droite, haut (les anciens X, Y, Z).
CoordonneesAppareil(Appareil:creative_object)<transacts>:tuple(float, float, float) =
    T := Appareil.GetTransform().Translation
    (T.X, T.Y, T.Z)
