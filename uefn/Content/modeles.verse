# Ce qu'on voit quand on lance une arme, et la rareté des matériaux. Tous les objets viennent de Fortnite (formes.verse).

using { /Verse.org/SceneGraph }
using { /Verse.org/Simulation }
using { /Verse.org/SpatialMath }

# L'objet Fortnite qui vole quand on lance une arme.
FormeLancee(Id:string)<transacts>:string =
    case (Id):
        "bolas" => "p_boule"
        "p_grenade" => "p_boule"
        "p_energie" => "p_boule"
        "p_disque" => "p_boule"
        "p_bouteille" => "p_bouteille"
        _ => "p_caillou"

NouvelleRotation(Quart:int)<transacts>:rotation =
    MakeRotationFromYawPitchRollDegrees(90.0 * Quart, 0.0, 0.0)

# La couleur dit la rareté : blanc, vert (se mange), bleu, violet (matière d'une région), or (butin d'un zombie spécial).
RareteDe(Id:string)<transacts>:int =
    case (Id):
        "bois" => 0
        "pierre" => 0
        "fibre" => 0
        "tissu" => 0
        "cuir" => 0
        "os" => 0
        "ferraille" => 0
        "viande" => 1
        "legume" => 1
        "graine" => 1
        "eau" => 1
        "conserve" => 1
        "vase_noire" => 3
        "givre_vif" => 3
        "cristal_toxique" => 3
        "alliage_militaire" => 3
        "batterie" => 3
        "cle_usb" => 3
        "essence" => 3
        _ => if (Bruts.Find[Id]) then 2 else 4

