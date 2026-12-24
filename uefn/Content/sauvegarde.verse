# Ce que le jeu garde pour chaque joueur, et les objets qu'il connaît.

using { /Verse.org/Simulation }

# Une fois le jeu publié, on ne peut plus supprimer un champ : on en ajoute seulement.
sauvegarde_joueur := class<final><persistable>:
    Version:int = 2
    # Anciens compteurs du premier test, repris dans Objets.
    ClesUsb:int = 0
    CartesMeres:int = 0
    # Identifiant de l'objet et quantité.
    Objets:[string]int = map{}
    NuitsSurvecues:int = 0

var Sauvegardes:weak_map(player, sauvegarde_joueur) = map{}

ingredient := struct:
    Id:string
    Nombre:int

recette := struct:
    Resultat:string
    Quantite:int
    Cout:[]ingredient

OrdreObjets:[]string = array{"bois", "pierre", "ferraille", "tissu", "cle_usb", "batterie", "carte_mere"}

NomObjet(Id:string):string =
    case (Id):
        "bois" => "Bois"
        "pierre" => "Pierre"
        "ferraille" => "Ferraille"
        "tissu" => "Tissu"
        "cle_usb" => "Clé USB"
        "batterie" => "Batterie"
        "carte_mere" => "Carte mère"
        "munitions" => "Balles légères"
        _ => Id

LireSauvegarde(Joueur:player)<transacts>:sauvegarde_joueur =
    if (S := Sauvegardes[Joueur]):
        if (S.ClesUsb > 0 or S.CartesMeres > 0):
            MakeSauvegarde(Ajouter(Ajouter(S.Objets, "cle_usb", S.ClesUsb), "carte_mere", S.CartesMeres), S.NuitsSurvecues)
        else:
            S
    else:
        sauvegarde_joueur{}

EcrireSauvegarde(Joueur:player, S:sauvegarde_joueur)<transacts><decides>:void =
    Joueur.IsActive[]
    set Sauvegardes[Joueur] = S

MakeSauvegarde(Objets:[string]int, Nuits:int)<transacts>:sauvegarde_joueur =
    sauvegarde_joueur{Objets := Objets, NuitsSurvecues := Nuits}

Ajouter(Objets:[string]int, Id:string, Nombre:int)<transacts>:[string]int =
    var Nouveaux:[string]int = Objets
    Avant := if (N := Objets[Id]) then N else 0
    if (set Nouveaux[Id] = Avant + Nombre) {}
    Nouveaux

# Échoue, sans rien retirer, s'il manque un seul matériau.
Payer(Objets:[string]int, Cout:[]ingredient)<transacts><decides>:[string]int =
    var Reste:[string]int = Objets
    for (Besoin : Cout):
        (Reste[Besoin.Id] or 0) >= Besoin.Nombre
    for (Besoin : Cout, Avant := Reste[Besoin.Id]):
        set Reste[Besoin.Id] = Avant - Besoin.Nombre
    Reste
