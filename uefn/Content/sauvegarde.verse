# Ce que le jeu garde pour chaque joueur.

using { /Verse.org/Simulation }

# Un morceau de la base. X et Y comptent en demi-cases de 2 m, Quart est la rotation (0 à 3).
piece_sauvee := struct<persistable>:
    Id:string
    X:int
    Y:int
    Etage:int
    Quart:int

# Une fois le jeu publié, on ne peut plus supprimer un champ : on en ajoute seulement.
sauvegarde_joueur := class<final><persistable>:
    Version:int = 7
    # Anciens compteurs du premier test, repris dans Objets.
    ClesUsb:int = 0
    CartesMeres:int = 0
    # Identifiant de l'objet et quantité.
    Objets:[string]int = map{}
    NuitsSurvecues:int = 0
    # Expérience totale et technologies achetées.
    Xp:int = 0
    Technos:[string]logic = map{}
    # La base, telle qu'elle est posée quand ce joueur est l'hôte.
    Pieces:[]piece_sauvee = array{}
    # Ce qu'il a sur lui (armes et outils Fortnite), son arme de jet et sa flèche spéciale.
    Equipement:[]string = array{}
    ArmeDeJet:string = ""
    FlecheSpeciale:string = ""
    # Effet du laboratoire en service, et ce que les chaînes refabriquent toutes seules.
    EffetArme:string = ""
    EnBoucle:[]string = array{}
    # Points trouvés dans le monde, en plus de ceux des niveaux : technologie et spéciaux.
    PointsTrouves:int = 0
    PointsSpeciaux:int = 0
    # Ce que la horde a appris de cette base.
    Adaptations:[]string = array{}
    # Le carnet de survie : numéro de l'objectif en cours, et ce qui a déjà été compté pour lui.
    Mission:int = 0
    MissionCompte:int = 0
    # La forge : armes améliorées à l'établi (identifiant, de +1 à +5) et leur qualité (1 rare, 2 épique, 3 légendaire).
    Ameliorations:[string]int = map{}
    Qualites:[string]int = map{}
    # Les défis du jour : le jour réel auquel ils appartiennent, où en est chacun des trois, ceux déjà payés (1),
    # le nombre de jours de suite où les trois ont été faits, et le dernier jour complet.
    DefiJour:int = 0
    DefiCompte:[]int = array{}
    DefiPayes:[]int = array{}
    DefiSerie:int = 0
    DefiDernier:int = 0
    # Ce qui est rangé dans les coffres de sa base, à part du sac.
    Coffre:[string]int = map{}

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

# Recopie tout ; on écrit avant les champs qui changent.
Reprendre<constructor>(S:sauvegarde_joueur)<transacts> := sauvegarde_joueur:
    Objets := S.Objets
    NuitsSurvecues := S.NuitsSurvecues
    Xp := S.Xp
    Technos := S.Technos
    Pieces := S.Pieces
    Equipement := S.Equipement
    ArmeDeJet := S.ArmeDeJet
    FlecheSpeciale := S.FlecheSpeciale
    EffetArme := S.EffetArme
    EnBoucle := S.EnBoucle
    PointsTrouves := S.PointsTrouves
    PointsSpeciaux := S.PointsSpeciaux
    Adaptations := S.Adaptations
    Mission := S.Mission
    MissionCompte := S.MissionCompte
    Ameliorations := S.Ameliorations
    Qualites := S.Qualites
    DefiJour := S.DefiJour
    DefiCompte := S.DefiCompte
    DefiPayes := S.DefiPayes
    DefiSerie := S.DefiSerie
    DefiDernier := S.DefiDernier
    Coffre := S.Coffre

Copie(S:sauvegarde_joueur, ?Objets:[string]int)<transacts>:sauvegarde_joueur =
    sauvegarde_joueur{Objets := Objets, Reprendre<constructor>(S)}

AvecNuitDePlus(S:sauvegarde_joueur)<transacts>:sauvegarde_joueur =
    sauvegarde_joueur{NuitsSurvecues := S.NuitsSurvecues + 1, Reprendre<constructor>(S)}

AvecXp(S:sauvegarde_joueur, Gain:int)<transacts>:sauvegarde_joueur =
    sauvegarde_joueur{Xp := S.Xp + Gain, Reprendre<constructor>(S)}

AvecTechno(S:sauvegarde_joueur, Id:string)<transacts>:sauvegarde_joueur =
    var Nouvelles:[string]logic = S.Technos
    if (set Nouvelles[Id] = true) {}
    sauvegarde_joueur{Technos := Nouvelles, Reprendre<constructor>(S)}

AvecPieces(S:sauvegarde_joueur, Pieces:[]piece_sauvee)<transacts>:sauvegarde_joueur =
    sauvegarde_joueur{Pieces := Pieces, Reprendre<constructor>(S)}

AvecEquipement(S:sauvegarde_joueur, Equipement:[]string)<transacts>:sauvegarde_joueur =
    sauvegarde_joueur{Equipement := Equipement, Reprendre<constructor>(S)}

AvecArmeDeJet(S:sauvegarde_joueur, Id:string)<transacts>:sauvegarde_joueur =
    sauvegarde_joueur{ArmeDeJet := Id, Reprendre<constructor>(S)}

AvecFleche(S:sauvegarde_joueur, Id:string)<transacts>:sauvegarde_joueur =
    sauvegarde_joueur{FlecheSpeciale := Id, Reprendre<constructor>(S)}

AvecEffet(S:sauvegarde_joueur, Id:string)<transacts>:sauvegarde_joueur =
    sauvegarde_joueur{EffetArme := Id, Reprendre<constructor>(S)}

AvecBoucle(S:sauvegarde_joueur, Liste:[]string)<transacts>:sauvegarde_joueur =
    sauvegarde_joueur{EnBoucle := Liste, Reprendre<constructor>(S)}

AvecPoints(S:sauvegarde_joueur, Technologie:int, Speciaux:int)<transacts>:sauvegarde_joueur =
    sauvegarde_joueur{PointsTrouves := S.PointsTrouves + Technologie, PointsSpeciaux := S.PointsSpeciaux + Speciaux, Reprendre<constructor>(S)}

AvecMission(S:sauvegarde_joueur, Numero:int, Compte:int)<transacts>:sauvegarde_joueur =
    sauvegarde_joueur{Mission := Numero, MissionCompte := Compte, Reprendre<constructor>(S)}

AvecAdaptations(S:sauvegarde_joueur, Liste:[]string)<transacts>:sauvegarde_joueur =
    sauvegarde_joueur{Adaptations := Liste, Reprendre<constructor>(S)}

AvecForge(S:sauvegarde_joueur, Objets:[string]int, Ameliorations:[string]int, Qualites:[string]int)<transacts>:sauvegarde_joueur =
    sauvegarde_joueur{Objets := Objets, Ameliorations := Ameliorations, Qualites := Qualites, Reprendre<constructor>(S)}

AvecDefis(S:sauvegarde_joueur, Jour:int, Compte:[]int, Payes:[]int, Serie:int, Dernier:int)<transacts>:sauvegarde_joueur =
    sauvegarde_joueur{DefiJour := Jour, DefiCompte := Compte, DefiPayes := Payes, DefiSerie := Serie, DefiDernier := Dernier, Reprendre<constructor>(S)}

# ---------- Forge ----------

NomsDeQualite:[]string = array{"", "Rare", "Épique", "Légendaire"}
BonusDeQualite:[]float = array{0.0, 0.15, 0.3, 0.5}

RangForge(S:sauvegarde_joueur, Id:string)<transacts>:int = if (N := S.Ameliorations[Id]) then N else 0
QualiteDe(S:sauvegarde_joueur, Id:string)<transacts>:int = if (N := S.Qualites[Id]) then N else 0

# Ce que l'arme fait en plus de ses dégâts : 10 % par amélioration, puis la qualité. 0.45 veut dire +45 %.
ForceDe(S:sauvegarde_joueur, Id:string)<transacts>:float =
    0.1 * RangForge(S, Id) + (if (B := BonusDeQualite[QualiteDe(S, Id)]) then B else 0.0)

# « Batte +3 (Épique) »
NomForge(S:sauvegarde_joueur, Id:string, Nom:string)<transacts>:string =
    Rang := RangForge(S, Id)
    Q := QualiteDe(S, Id)
    "{Nom}{if (Rang > 0) then " +{Rang}" else ""}{if (Q > 0, N := NomsDeQualite[Q]) then " ({N})" else ""}"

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

DansCoffre(S:sauvegarde_joueur, Id:string)<transacts>:int =
    if (N := S.Coffre[Id]) then N else 0

# Le sac et les coffres ensemble : ce dont on dispose dans sa base.
SacEtCoffre(S:sauvegarde_joueur)<transacts>:sauvegarde_joueur =
    var Tout:[string]int = S.Objets
    for (Id -> N : S.Coffre, N > 0):
        set Tout = Ajouter(Tout, Id, N)
    Copie(S, ?Objets := Tout)

# Remet à sa place ce qui reste après une dépense faite sur les deux ensemble : on puise d'abord dans le sac.
# Les gains vont dans le sac, ou dans les coffres quand c'est une machine qui produit.
Partager(S:sauvegarde_joueur, Reste:[string]int, AuCoffre:logic)<transacts>:sauvegarde_joueur =
    var Objets:[string]int = S.Objets
    var Coffre:[string]int = S.Coffre
    for (Id -> N : Reste):
        A := Combien(S, Id)
        C := DansCoffre(S, Id)
        Ecart := N - A - C
        if (Ecart > 0):
            if (AuCoffre?):
                if (set Coffre[Id] = C + Ecart) {}
            else:
                if (set Objets[Id] = A + Ecart) {}
        else if (Ecart < 0):
            DuSac := Min(A, -Ecart)
            if (set Objets[Id] = A - DuSac) {}
            if (C > 0):
                if (set Coffre[Id] = C + Ecart + DuSac) {}
    AvecCoffre(S, Objets, Coffre)

AvecCoffre(S:sauvegarde_joueur, Objets:[string]int, Coffre:[string]int)<transacts>:sauvegarde_joueur =
    sauvegarde_joueur{Objets := Objets, Coffre := Coffre, Reprendre<constructor>(S)}

# ---------- Niveaux et points ----------

# Expérience pour passer du niveau donné au suivant : 45 au niveau 1, 257 au niveau 9, 2 477 au niveau 39, 8 937 au niveau 79.
# En tout 255 950 : les dix premiers niveaux en une demi-heure, le niveau 80 après 60 à 70 heures.
XpPourMonter(Niveau:int)<transacts>:int = 30 + 14 * Niveau + (if (Q := Quotient[5 * Niveau * Niveau, 4]) then Q else 0)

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
    var Points:int = PointsGagnes(NiveauDe(S.Xp)) + S.PointsTrouves
    for (T : ToutesTechnos, not T.Special?, Connait[S, T.Id]):
        set Points -= T.Points
    Max(0, Points)

# Les points spéciaux viennent des repaires et des boss.
SpeciauxRestants(S:sauvegarde_joueur)<transacts>:int =
    var Points:int = S.PointsSpeciaux
    for (T : ToutesTechnos, T.Special?, Connait[S, T.Id]):
        set Points -= T.Points
    Max(0, Points)
