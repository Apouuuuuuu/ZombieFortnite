# Les défis du jour : trois par jour réel, les mêmes pour tout le monde.
# Chaque défi paie de l'expérience et des pièces ; les trois, un point de technologie.
# Faire les trois plusieurs jours de suite fait monter la série, qui grossit la prime.

using { /Verse.org/Simulation }

defi := struct<computes>:
    # tuer, coffres, ramasser, fabriquer, nuits, xp, ameliorer, or
    Genre:string
    # Ce qu'il faut atteindre avant le niveau 10, avant le niveau 30, puis après.
    Petit:int
    Moyen:int
    Grand:int

LesDefis:[]defi = array:
    defi{Genre := "tuer", Petit := 15, Moyen := 30, Grand := 50}
    defi{Genre := "coffres", Petit := 2, Moyen := 3, Grand := 4}
    defi{Genre := "ramasser", Petit := 50, Moyen := 90, Grand := 140}
    defi{Genre := "fabriquer", Petit := 4, Moyen := 8, Grand := 12}
    defi{Genre := "nuits", Petit := 1, Moyen := 1, Grand := 1}
    defi{Genre := "xp", Petit := 200, Moyen := 700, Grand := 2000}
    defi{Genre := "ameliorer", Petit := 1, Moyen := 1, Grand := 2}
    defi{Genre := "or", Petit := 40, Moyen := 90, Grand := 200}

# Le jour réel, compté depuis 1970. Il change à minuit en temps universel (1 h du matin à Paris en hiver).
JourReel()<transacts>:int =
    if (J := Floor[GetSecondsSinceEpoch() / 86400.0]) then J else 0

# Ce qu'il reste avant les défis suivants, en minutes.
MinutesAvantDemain()<transacts>:int =
    Secondes := GetSecondsSinceEpoch()
    if (J := Floor[Secondes / 86400.0], M := Floor[((J + 1) * 86400.0 - Secondes) / 60.0]) then M else 0

# Les trois défis d'un jour : toujours trois différents (les écarts 3 et 5 ne retombent jamais sur le même, sur 8).
DefisDuJour(Jour:int)<transacts>:[]defi =
    for (Ecart : array{0, 3, 5}, Rang := Mod[Jour + Ecart, LesDefis.Length], D := LesDefis[Rang]) do D

ButDe(D:defi, Niveau:int)<transacts>:int =
    if (Niveau < 10) then D.Petit else if (Niveau < 30) then D.Moyen else D.Grand

TexteDe(D:defi, But:int)<transacts>:string =
    case (D.Genre):
        "tuer" => "Élimine {But} zombies"
        "coffres" => "Ouvre {But} coffres sur la carte"
        "ramasser" => "Ramasse {But} matériaux"
        "fabriquer" => "Fabrique {But} objets"
        "nuits" => "Tiens jusqu'au lever du jour"
        "xp" => "Gagne {But} points d'expérience"
        "ameliorer" => if (But > 1) then "Améliore {But} fois une arme à l'établi" else "Améliore une arme à l'établi (menu, page Équiper)"
        "or" => "Gagne {But} pièces"
        _ => ""

defis_du_jour := class:
    Jeu:jeu_zombie_device
    # Pour ne pas recompter pendant qu'on paie une récompense.
    var Occupe:[player]logic = map{}

    XpDe(Niveau:int)<transacts>:int = 40 + 12 * Niveau
    PiecesDe(Niveau:int)<transacts>:int = 20 + 2 * Niveau

    # Où en est le joueur aujourd'hui : les compteurs d'hier sont remis à zéro.
    Compteurs(Sac:sauvegarde_joueur)<transacts>:tuple([]int, []int) =
        if (Sac.DefiJour = JourReel(), Sac.DefiCompte.Length = 3, Sac.DefiPayes.Length = 3) then (Sac.DefiCompte, Sac.DefiPayes) else (array{0, 0, 0}, array{0, 0, 0})

    # La série tient si les trois défis d'hier (ou d'aujourd'hui) ont été faits.
    Serie(Sac:sauvegarde_joueur)<transacts>:int =
        if (Sac.DefiDernier >= JourReel() - 1) then Sac.DefiSerie else 0

    Faits(Sac:sauvegarde_joueur)<transacts>:int =
        var Total:int = 0
        for (P : Compteurs(Sac)(1), P > 0):
            set Total += 1
        Total

    # Quelque chose vient d'arriver : un zombie tué, un coffre ouvert, des pièces gagnées...
    Compter(Joueur:player, Genre:string, Nombre:int):void =
        if (not Occupe[Joueur]?, Nombre > 0):
            Sac := LireSauvegarde(Joueur)
            Jour := JourReel()
            Niveau := NiveauDe(Sac.Xp)
            Etat := Compteurs(Sac)
            var Compte:[]int = Etat(0)
            var Payes:[]int = Etat(1)
            var Gagnes:[]defi = array{}
            var Change:logic = false
            for (I -> D : DefisDuJour(Jour), D.Genre = Genre, Avant := Compte[I], Paye := Payes[I], Paye = 0):
                set Change = true
                if (set Compte[I] = Avant + Nombre) {}
                if (Avant + Nombre >= ButDe(D, Niveau)):
                    if (set Payes[I] = 1) {}
                    set Gagnes += array{D}
            if (Change?):
                var Restants:int = 0
                for (P : Payes, P = 0):
                    set Restants += 1
                Complet := if (Gagnes.Length > 0, Restants = 0) then true else false
                SerieAvant := Serie(Sac)
                NouvelleSerie := if (Complet?) then SerieAvant + 1 else Sac.DefiSerie
                Dernier := if (Complet?) then Jour else Sac.DefiDernier
                # On écrit avant de payer : les récompenses repassent par ici (expérience, pièces).
                if (set Occupe[Joueur] = true) {}
                var Ecrit:logic = false
                if (EcrireSauvegarde[Joueur, AvecDefis(Sac, Jour, Compte, Payes, NouvelleSerie, Dernier)]):
                    set Ecrit = true
                if (Ecrit?):
                    for (D : Gagnes):
                        Jeu.Dire(Joueur, TexteLibre("DÉFI DU JOUR RÉUSSI !\n{TexteDe(D, ButDe(D, Niveau))}\n+{XpDe(Niveau)} XP et {PiecesDe(Niveau)} pièces"), 4.0)
                        Jeu.SonObjectif.Play(Joueur)
                        Jeu.Donner(Joueur, "piece", PiecesDe(Niveau))
                        Jeu.GagnerXp(Joueur, XpDe(Niveau))
                    if (Complet?):
                        # Les trois : un point de technologie, et une prime qui grossit avec la série (jusqu'à 7 jours).
                        Prime := 25 * Min(7, NouvelleSerie)
                        if (EcrireSauvegarde[Joueur, AvecPoints(LireSauvegarde(Joueur), 1, if (Mod[NouvelleSerie, 7] = 0) then 1 else 0)]) {}
                        Jeu.Donner(Joueur, "piece", Prime)
                        Jeu.Toast(Joueur, "Les 3 défis du jour : +1 point de technologie")
                        Jeu.Toast(Joueur, "Série de {NouvelleSerie} jour{if (NouvelleSerie > 1) then "s" else ""} : +{Prime} pièces")
                        if (Mod[NouvelleSerie, 7] = 0):
                            Jeu.Toast(Joueur, "7 jours de suite : +1 point spécial")
                        Jeu.SonRare.Play(Joueur)
                if (set Occupe[Joueur] = false) {}
                Jeu.Rafraichir(Joueur)

    # La ligne de l'écran : « Défis du jour : 1/3 ».
    Resume(Joueur:player)<transacts>:string =
        "Défis du jour : {Faits(LireSauvegarde(Joueur))}/3 (menu, onglet Défis)"

    # Pour la page du menu : le texte, où on en est, le but, et si c'est payé.
    Lignes(Joueur:player)<transacts>:[]tuple(string, int, int, logic) =
        Sac := LireSauvegarde(Joueur)
        Niveau := NiveauDe(Sac.Xp)
        Etat := Compteurs(Sac)
        for (I -> D : DefisDuJour(JourReel()), Compte := Etat(0)[I], Paye := Etat(1)[I]):
            But := ButDe(D, Niveau)
            (TexteDe(D, But), Min(Compte, But), But, if (Paye > 0) then true else false)
