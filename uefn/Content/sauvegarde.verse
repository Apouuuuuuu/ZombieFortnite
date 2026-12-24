# Ce que le jeu garde pour chaque joueur.

using { /Verse.org/Simulation }

# Une fois le jeu publié, on ne peut plus supprimer un champ : on en ajoute seulement.
sauvegarde_joueur := class<final><persistable>:
    Version:int = 3
    # Anciens compteurs du premier test, repris dans Objets.
    ClesUsb:int = 0
    CartesMeres:int = 0
    # Identifiant de l'objet et quantité.
    Objets:[string]int = map{}
    NuitsSurvecues:int = 0
    # Expérience totale et technologies achetées.
    Xp:int = 0
    Technos:[string]logic = map{}

var Sauvegardes:weak_map(player, sauvegarde_joueur) = map{}

ingredient := struct<computes>:
    Id:string
    Nombre:int

LireSauvegarde(Joueur:player)<transacts>:sauvegarde_joueur =
    if (S := Sauvegardes[Joueur]):
        if (S.ClesUsb > 0 or S.CartesMeres > 0):
            Copie(S, ?Objets := Ajouter(Ajouter(S.Objets, "cle_usb", S.ClesUsb), "carte_mere", S.CartesMeres))
        else:
            S
    else:
        sauvegarde_joueur{}

EcrireSauvegarde(Joueur:player, S:sauvegarde_joueur)<transacts><decides>:void =
    Joueur.IsActive[]
    set Sauvegardes[Joueur] = S

# La même sauvegarde avec un seul champ changé.
Copie(S:sauvegarde_joueur, ?Objets:[string]int)<transacts>:sauvegarde_joueur =
    sauvegarde_joueur{Objets := Objets, NuitsSurvecues := S.NuitsSurvecues, Xp := S.Xp, Technos := S.Technos}

AvecNuitDePlus(S:sauvegarde_joueur)<transacts>:sauvegarde_joueur =
    sauvegarde_joueur{Objets := S.Objets, NuitsSurvecues := S.NuitsSurvecues + 1, Xp := S.Xp, Technos := S.Technos}

AvecXp(S:sauvegarde_joueur, Gain:int)<transacts>:sauvegarde_joueur =
    sauvegarde_joueur{Objets := S.Objets, NuitsSurvecues := S.NuitsSurvecues, Xp := S.Xp + Gain, Technos := S.Technos}

AvecTechno(S:sauvegarde_joueur, Id:string)<transacts>:sauvegarde_joueur =
    var Nouvelles:[string]logic = S.Technos
    if (set Nouvelles[Id] = true) {}
    sauvegarde_joueur{Objets := S.Objets, NuitsSurvecues := S.NuitsSurvecues, Xp := S.Xp, Technos := Nouvelles}

Combien(S:sauvegarde_joueur, Id:string)<transacts>:int =
    if (N := S.Objets[Id]) then N else 0

Connait(S:sauvegarde_joueur, Id:string)<transacts><decides>:void =
    S.Technos[Id]?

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

# ---------- Niveaux et points ----------

# Expérience pour passer du niveau donné au suivant : court au début, plus long ensuite.
XpPourMonter(Niveau:int)<transacts>:int = 20 + 10 * Niveau

NiveauDe(Xp:int)<transacts>:int =
    var Niveau:int = 1
    var Reste:int = Xp
    loop:
        if (Niveau < 80, Reste >= XpPourMonter(Niveau)):
            set Reste -= XpPourMonter(Niveau)
            set Niveau += 1
        else:
            break
    Niveau

# Ce qu'il manque pour le niveau suivant.
XpManquante(Xp:int)<transacts>:int =
    var Total:int = 0
    for (N := 1..NiveauDe(Xp)):
        set Total += XpPourMonter(N)
    Total - Xp

# Les points gagnés avec les niveaux, moins ceux déjà dépensés.
PointsRestants(S:sauvegarde_joueur)<transacts>:int =
    var Points:int = PointsDepart + (NiveauDe(S.Xp) - 1) * PointsParNiveau
    for (T : ToutesTechnos, Connait[S, T.Id]):
        set Points -= T.Points
    Points
