# Le monde : régions, sortes de zombies, boss, sièges, coffres, plans, survivants et véhicules.

using { /Fortnite.com/AI }
using { /Fortnite.com/Characters }
using { /Fortnite.com/Devices }
using { /Fortnite.com/Game }
using { /Fortnite.com/Vehicles }
using { /Verse.org/Random }
using { /Verse.org/SceneGraph }
using { /Verse.org/Simulation }
using { /Verse.org/SpatialMath }

# ---------- Régions ----------

region_du_monde := struct<computes>:
    Id:string
    Nom:string
    # Centre et demi-taille en mètres, dans les axes de l'éditeur.
    X:float
    Y:float
    LX:float
    LY:float
    # Plus c'est haut, plus les zombies sont forts.
    Danger:int
    # Leur humeur dans cette région : 0.6 calmes, 1.0 normaux, 1.8 enragés.
    Rage:float = 1.0

Regions:[]region_du_monde = array:
    region_du_monde{Id := "banlieue", Nom := "Banlieue", X := 0.0, Y := 0.0, LX := 150.0, LY := 165.0, Danger := 0, Rage := 0.6}
    region_du_monde{Id := "campagne", Nom := "Campagne", X := -318.0, Y := -280.0, LX := 150.0, LY := 120.0, Danger := 6, Rage := 0.7}
    region_du_monde{Id := "foret", Nom := "Grande forêt", X := 318.0, Y := 0.0, LX := 150.0, LY := 118.0, Danger := 10, Rage := 0.85}
    region_du_monde{Id := "centre", Nom := "Centre-ville", X := 0.0, Y := 268.0, LX := 140.0, LY := 100.0, Danger := 16, Rage := 1.0}
    region_du_monde{Id := "marais", Nom := "Marais", X := -318.0, Y := 0.0, LX := 150.0, LY := 118.0, Danger := 24, Rage := 1.1}
    region_du_monde{Id := "port", Nom := "Port industriel", X := -318.0, Y := 268.0, LX := 150.0, LY := 110.0, Danger := 34, Rage := 1.2}
    region_du_monde{Id := "montagne", Nom := "Montagne gelée", X := 0.0, Y := -300.0, LX := 155.0, LY := 120.0, Danger := 46, Rage := 1.3}
    region_du_monde{Id := "militaire", Nom := "Zone militaire", X := 318.0, Y := -280.0, LX := 150.0, LY := 120.0, Danger := 58, Rage := 1.5}
    region_du_monde{Id := "contamine", Nom := "Zone contaminée", X := 318.0, Y := 268.0, LX := 150.0, LY := 120.0, Danger := 70, Rage := 1.8}

LaRegion(Ici:vector3)<transacts>:region_du_monde =
    X := Ici.Forward / 100.0
    Y := -Ici.Left / 100.0
    var Trouvee:region_du_monde = region_du_monde{Id := "banlieue", Nom := "Banlieue", X := 0.0, Y := 0.0, LX := 150.0, LY := 165.0, Danger := 0, Rage := 0.6}
    var Mieux:float = 999.0
    for (R : Regions):
        Note := Max(Abs(X - R.X) / R.LX, Abs(Y - R.Y) / R.LY)
        if (Note < Mieux):
            set Mieux = Note
            set Trouvee = R
    Trouvee

RegionDe(Ici:vector3)<transacts>:string = LaRegion(Ici).Id

# Hauteur du terrain à peu près, d'après la grille de carte.verse.
SolConnu(Ici:vector3)<transacts>:float =
    # Entre quatre mesures, on prend la moyenne selon la distance : la pente est suivie.
    X := Max(0.0, Min(LignesHauteur * 1.0 - 1.0, (Ici.Forward / 100.0 + 480.0) / PasHauteur))
    Y := Max(0.0, Min(ColonnesHauteur * 1.0 - 1.0, (-Ici.Left / 100.0 + 430.0) / PasHauteur))
    if:
        I := Floor[X]
        J := Floor[Y]
        I2 := Min(LignesHauteur - 1, I + 1)
        J2 := Min(ColonnesHauteur - 1, J + 1)
        A := Hauteurs[I * ColonnesHauteur + J]
        B := Hauteurs[I2 * ColonnesHauteur + J]
        C := Hauteurs[I * ColonnesHauteur + J2]
        D := Hauteurs[I2 * ColonnesHauteur + J2]
    then:
        U := X - I * 1.0
        V := Y - J * 1.0
        10.0 * ((A * (1.0 - U) + B * U) * (1.0 - V) + (C * (1.0 - U) + D * U) * V)
    else:
        0.0

# ---------- Sortes de zombies ----------

espece := struct<computes>:
    Nom:string
    Vie:float
    Vitesse:float
    Degats:float
    Casse:float
    Effet:string
    # Ce qu'il laisse, et combien de fois sur cent.
    Butin:string
    Chance:int
    # Danger à partir duquel il apparaît. Au-dessus de 900 : jamais tout seul.
    Des:int
    # Régions où il apparaît (vide : partout), et seulement la nuit ou non.
    Zones:string
    Nuit:logic
    # Son caractère : à quelle distance il attaque, s'il court, s'il insiste, à quel rythme il frappe.
    Rage:float = 1.0
    # Il reste immobile et n'attaque que de tout près.
    Guet:logic = false

# Même ordre que les générateurs reliés à l'appareil.
Especes:[]espece = array:
    espece{Nom := "Rôdeur", Vie := 1.0, Vitesse := 1.0, Degats := 1.0, Casse := 1.0, Effet := "", Butin := "tissu", Chance := 0, Des := 0, Zones := "", Nuit := false, Rage := 0.7}
    espece{Nom := "Coureur", Vie := 0.7, Vitesse := 1.45, Degats := 0.9, Casse := 0.7, Effet := "", Butin := "cuir", Chance := 60, Des := 6, Zones := "", Nuit := false, Rage := 1.4}
    espece{Nom := "Cracheur", Vie := 0.9, Vitesse := 0.9, Degats := 1.0, Casse := 1.2, Effet := "acide", Butin := "acide", Chance := 85, Des := 4, Zones := "", Nuit := false, Rage := 0.9}
    espece{Nom := "Employé de bureau", Vie := 1.1, Vitesse := 1.0, Degats := 1.0, Casse := 1.0, Effet := "", Butin := "cle_usb", Chance := 90, Des := 10, Zones := "centre port", Nuit := false, Rage := 0.5}
    espece{Nom := "Démolisseur", Vie := 2.6, Vitesse := 0.8, Degats := 1.6, Casse := 4.0, Effet := "", Butin := "os_durci", Chance := 100, Des := 12, Zones := "", Nuit := false, Rage := 1.0}
    espece{Nom := "Gros", Vie := 2.2, Vitesse := 0.7, Degats := 1.5, Casse := 2.0, Effet := "", Butin := "huile", Chance := 100, Des := 9, Zones := "", Nuit := false, Rage := 0.5}
    espece{Nom := "Conducteur", Vie := 1.2, Vitesse := 1.1, Degats := 1.1, Casse := 1.0, Effet := "electrique", Butin := "nerf_electrique", Chance := 90, Des := 14, Zones := "", Nuit := false, Rage := 1.1}
    espece{Nom := "Nocturne", Vie := 1.0, Vitesse := 1.5, Degats := 1.2, Casse := 1.0, Effet := "", Butin := "spore_lumineuse", Chance := 80, Des := 5, Zones := "", Nuit := true, Rage := 1.7}
    espece{Nom := "Gelé", Vie := 1.5, Vitesse := 0.9, Degats := 1.2, Casse := 1.2, Effet := "froid", Butin := "givre_vif", Chance := 90, Des := 0, Zones := "montagne", Nuit := false, Rage := 0.7}
    espece{Nom := "Soldat", Vie := 1.8, Vitesse := 1.2, Degats := 1.4, Casse := 1.5, Effet := "", Butin := "alliage_militaire", Chance := 80, Des := 0, Zones := "militaire", Nuit := false, Rage := 1.5}
    espece{Nom := "Irradié", Vie := 1.7, Vitesse := 1.2, Degats := 1.5, Casse := 1.5, Effet := "toxique", Butin := "cristal_toxique", Chance := 85, Des := 0, Zones := "contamine", Nuit := false, Rage := 1.6}
    espece{Nom := "Le Livreur", Vie := 1.0, Vitesse := 1.3, Degats := 2.0, Casse := 3.0, Effet := "", Butin := "noyau_de_boss", Chance := 100, Des := 999, Zones := "", Nuit := false, Rage := 2.0}
    espece{Nom := "La Chorale", Vie := 1.0, Vitesse := 1.2, Degats := 2.0, Casse := 3.0, Effet := "electrique", Butin := "noyau_de_boss", Chance := 100, Des := 999, Zones := "", Nuit := false, Rage := 2.0}
    espece{Nom := "Le Noyé", Vie := 1.0, Vitesse := 1.1, Degats := 2.2, Casse := 3.0, Effet := "acide", Butin := "noyau_de_boss", Chance := 100, Des := 999, Zones := "", Nuit := false, Rage := 2.0}
    espece{Nom := "Le Ferrailleur", Vie := 1.0, Vitesse := 1.0, Degats := 2.6, Casse := 6.0, Effet := "", Butin := "noyau_de_boss", Chance := 100, Des := 999, Zones := "", Nuit := false, Rage := 2.0}
    espece{Nom := "L'Avalanche", Vie := 1.0, Vitesse := 1.1, Degats := 2.4, Casse := 5.0, Effet := "froid", Butin := "noyau_de_boss", Chance := 100, Des := 999, Zones := "", Nuit := false, Rage := 2.0}
    espece{Nom := "Le Général", Vie := 1.0, Vitesse := 1.4, Degats := 2.4, Casse := 5.0, Effet := "", Butin := "noyau_de_boss", Chance := 100, Des := 999, Zones := "", Nuit := false, Rage := 2.0}
    espece{Nom := "Le Premier", Vie := 1.0, Vitesse := 1.6, Degats := 2.8, Casse := 8.0, Effet := "toxique", Butin := "noyau_de_boss", Chance := 100, Des := 999, Zones := "", Nuit := false, Rage := 2.0}
    # Les générateurs de ceux-ci viennent après ceux des boss.
    espece{Nom := "Rôdeuse", Vie := 0.9, Vitesse := 1.1, Degats := 1.0, Casse := 0.9, Effet := "", Butin := "tissu", Chance := 30, Des := 0, Zones := "", Nuit := false, Rage := 0.9}
    espece{Nom := "Épouvantail", Vie := 1.3, Vitesse := 1.4, Degats := 1.5, Casse := 1.0, Effet := "", Butin := "fibre", Chance := 100, Des := 0, Zones := "campagne", Nuit := false, Rage := 1.8, Guet := true}
    espece{Nom := "Alligator", Vie := 1.9, Vitesse := 1.2, Degats := 1.8, Casse := 1.4, Effet := "", Butin := "cuir", Chance := 100, Des := 0, Zones := "marais", Nuit := false, Rage := 1.6, Guet := true}
    espece{Nom := "Boucher", Vie := 2.4, Vitesse := 1.0, Degats := 2.0, Casse := 2.0, Effet := "", Butin := "viande", Chance := 100, Des := 16, Zones := "centre port", Nuit := false, Rage := 1.5}
    espece{Nom := "Enragé", Vie := 1.4, Vitesse := 1.6, Degats := 1.6, Casse := 1.5, Effet := "", Butin := "os_durci", Chance := 80, Des := 44, Zones := "", Nuit := false, Rage := 2.2}

# ---------- Boss ----------

boss := struct<computes>:
    Id:string
    Nom:string
    Espece:int
    Region:string
    Vie:float
    # Son invention clé : sans elle, il se soigne plus vite qu'on ne le blesse.
    Invention:string
    Recompense:string
    Annonce:string
    Fin:string

LesBoss:[]boss = array:
    boss{Id := "boss_livreur", Nom := "Le Livreur", Espece := 11, Region := "banlieue", Vie := 2500.0, Invention := "baliste_geante", Recompense := "sac_du_livreur", Annonce := "Il livre encore. Il ne s'arrêtera pas.", Fin := "Le Livreur est tombé. La route du Centre-ville est libre."}
    boss{Id := "boss_chorale", Nom := "La Chorale", Espece := 12, Region := "centre", Vie := 7000.0, Invention := "grappin", Recompense := "revolver_dore", Annonce := "Toutes les voix de la ville dans une seule gorge.", Fin := "La Chorale s'est tue. Le Marais attend."}
    boss{Id := "boss_noye", Nom := "Le Noyé", Espece := 13, Region := "marais", Vie := 12000.0, Invention := "hydroglisseur", Recompense := "tromblon_du_pirate", Annonce := "L'eau monte autour de lui.", Fin := "Le Noyé ne remontera plus. Direction le Port."}
    boss{Id := "boss_ferrailleur", Nom := "Le Ferrailleur", Espece := 14, Region := "port", Vie := 20000.0, Invention := "aimant_geant", Recompense := "harpon_du_capitaine", Annonce := "Son armure pèse une tonne.", Fin := "Le Ferrailleur est en pièces. La Montagne est ouverte."}
    boss{Id := "boss_avalanche", Nom := "L'Avalanche", Espece := 15, Region := "montagne", Vie := 32000.0, Invention := "foreuse_chauffante", Recompense := "fusil_des_glaces", Annonce := "Le froid tombe d'un coup.", Fin := "L'Avalanche a fondu. Les militaires ont des réponses."}
    boss{Id := "boss_general", Nom := "Le Général", Espece := 16, Region := "militaire", Vie := 48000.0, Invention := "canon_a_impulsion", Recompense := "lance_roquettes_triple", Annonce := "Il donne encore des ordres.", Fin := "Le Général ne commande plus rien. Il reste le premier malade."}
    boss{Id := "boss_premier", Nom := "Le Premier", Espece := 17, Region := "contamine", Vie := 75000.0, Invention := "purificateur_d_air", Recompense := "faux_du_patient_zero", Annonce := "Tout a commencé avec lui.", Fin := "Le Premier est mort. Vous avez terminé l'histoire. Merci d'avoir tenu."}

# ---------- Survivants ----------

rescape := struct<computes>:
    Id:string
    Nom:string
    Metier:string
    Aide:string

Rescapes:[]rescape = array:
    rescape{Id := "rescape_1", Nom := "Marc", Metier := "fermier", Aide := "2 légumes et 1 graine par minute"}
    rescape{Id := "rescape_2", Nom := "Inès", Metier := "medecin", Aide := "soigne tout le monde dans la base"}
    rescape{Id := "rescape_3", Nom := "Paul", Metier := "forgeron", Aide := "2 lingots de fer par minute"}
    rescape{Id := "rescape_4", Nom := "Awa", Metier := "garde", Aide := "tire sur les zombies autour de la base"}
    rescape{Id := "rescape_5", Nom := "Hugo", Metier := "armurier", Aide := "moitié de munitions en plus quand on en fabrique"}
    rescape{Id := "rescape_6", Nom := "Lina", Metier := "ingenieur", Aide := "15 de courant en plus"}
    rescape{Id := "rescape_7", Nom := "Sami", Metier := "garde", Aide := "tire sur les zombies autour de la base"}
    rescape{Id := "rescape_8", Nom := "Rose", Metier := "macon", Aide := "répare les murs toutes les minutes"}
    rescape{Id := "rescape_9", Nom := "Yann", Metier := "mecano", Aide := "les véhicules sortent sans essence"}
    rescape{Id := "rescape_10", Nom := "Chloé", Metier := "garde", Aide := "tire sur les zombies autour de la base"}
    rescape{Id := "rescape_11", Nom := "Karim", Metier := "chimiste", Aide := "1 acide et 1 soufre par minute"}
    rescape{Id := "rescape_12", Nom := "Zoé", Metier := "garde", Aide := "tire sur les zombies autour de la base"}

# ---------- Butin des coffres ----------

butin := struct<computes>:
    Region:string
    Objets:[]ingredient

ButinsDesCoffres:[]butin = array:
    butin{Region := "banlieue", Objets := array{ingredient{Id := "ferraille", Nombre := 20}, ingredient{Id := "tissu", Nombre := 10}, ingredient{Id := "clou", Nombre := 10}, ingredient{Id := "lingot_de_fer", Nombre := 5}, ingredient{Id := "conserve", Nombre := 2}, ingredient{Id := "acide", Nombre := 3}}}
    butin{Region := "campagne", Objets := array{ingredient{Id := "conserve", Nombre := 4}, ingredient{Id := "huile", Nombre := 4}, ingredient{Id := "graine", Nombre := 10}, ingredient{Id := "planche", Nombre := 8}, ingredient{Id := "poudre", Nombre := 6}, ingredient{Id := "essence", Nombre := 2}}}
    butin{Region := "foret", Objets := array{ingredient{Id := "corde", Nombre := 8}, ingredient{Id := "lingot_de_fer", Nombre := 12}, ingredient{Id := "canon", Nombre := 1}, ingredient{Id := "soufre", Nombre := 8}, ingredient{Id := "fleche_enflammee", Nombre := 10}, ingredient{Id := "essence", Nombre := 2}}}
    butin{Region := "centre", Objets := array{ingredient{Id := "cle_usb", Nombre := 4}, ingredient{Id := "batterie", Nombre := 3}, ingredient{Id := "mecanisme_d_arme", Nombre := 1}, ingredient{Id := "cuivre", Nombre := 10}, ingredient{Id := "plastique", Nombre := 6}, ingredient{Id := "trousse_de_soin", Nombre := 1}}}
    butin{Region := "marais", Objets := array{ingredient{Id := "vase_noire", Nombre := 6}, ingredient{Id := "carte_mere", Nombre := 1}, ingredient{Id := "explosif", Nombre := 2}, ingredient{Id := "huile", Nombre := 8}, ingredient{Id := "spore_lumineuse", Nombre := 4}, ingredient{Id := "essence", Nombre := 4}}}
    butin{Region := "port", Objets := array{ingredient{Id := "acier_magnetique", Nombre := 6}, ingredient{Id := "petrole_brut", Nombre := 8}, ingredient{Id := "lingot_d_acier", Nombre := 10}, ingredient{Id := "circuit_avance", Nombre := 2}, ingredient{Id := "moteur_simple", Nombre := 1}, ingredient{Id := "polymere", Nombre := 5}}}
    butin{Region := "montagne", Objets := array{ingredient{Id := "givre_vif", Nombre := 6}, ingredient{Id := "lingot_magnetique", Nombre := 8}, ingredient{Id := "batterie_haute_capacite", Nombre := 3}, ingredient{Id := "fibre_de_carbone", Nombre := 8}, ingredient{Id := "chocolat_chaud", Nombre := 2}, ingredient{Id := "moteur_electrique", Nombre := 1}}}
    butin{Region := "militaire", Objets := array{ingredient{Id := "alliage_militaire", Nombre := 8}, ingredient{Id := "ordinateur", Nombre := 2}, ingredient{Id := "acier_composite", Nombre := 10}, ingredient{Id := "canon_lourd", Nombre := 1}, ingredient{Id := "ration_militaire", Nombre := 2}, ingredient{Id := "carburant_lourd", Nombre := 3}}}
    butin{Region := "contamine", Objets := array{ingredient{Id := "cristal_toxique", Nombre := 8}, ingredient{Id := "noyau_thermique", Nombre := 2}, ingredient{Id := "lingot_militaire", Nombre := 10}, ingredient{Id := "filtre", Nombre := 3}, ingredient{Id := "lentille", Nombre := 1}, ingredient{Id := "puce_ia", Nombre := 1}}}

# ---------- Le monde en marche ----------

monde := class:
    Jeu:jeu_zombie_device
    var BossEnCours:?boss = false
    var BossVie:float = 0.0
    var BossAgent:?agent = false
    var BossFini:event(logic) = event(logic){}
    var Siege:logic = false
    var MortsDuSiege:[player]logic = map{}
    var DerniereRegion:[player]string = map{}
    var CoffresOuverts:[int]logic = map{}
    # Combien de coffres chaque joueur a ouverts depuis ce matin : le premier du jour rapporte plus.
    var CoffresDuJour:[player]int = map{}
    var FonctionneDepuis:float = 0.0
    var Marques:[]entity = array{}
    # Les endroits de la carte rangés par carrés de 40 m, pour trouver vite ceux du coin.

    Commencer():void =
        Jeu.Base().PoserZone()
        for (I -> B : Jeu.Fouilles):
            B.InteractedWithEvent.Subscribe(fouille{Jeu := Jeu, Bouton := I}.Quand)
        spawn { BoucleFouilles() }
        for (P : PlansDuMonde):
            PoserPlan(P)
        for (N : NidsDeBoss, B : LesBoss, B.Id = N.Id):
            PoserNid(N, B)
        for (I -> S : Jeu.Survivants, R := Rescapes[I]):
            S.InteractedWithEvent.Subscribe(survivant_aborde{Jeu := Jeu, Rang := I, Qui := R}.Quand)

    # ---------- Zombies ----------

    CarreDe(Ici:vector3)<transacts>:int =
        if (I := Floor[(Ici.Forward / 100.0 + 600.0) / 40.0], J := Floor[(-Ici.Left / 100.0 + 600.0) / 40.0]) then I * 100 + J else 0

    # Les endroits à moins de 60 m environ.
    # Chacun vient avec un numéro à lui : celui de son carré, puis son rang dedans.
    # Le second nombre est l'endroit replié : Deplier le rend lisible.
    LieuxPresDe(Ici:vector3)<transacts>:[]tuple(int, int) =
        Centre := CarreDe(Ici)
        var Liste:[]tuple(int, int) = array{}
        for (I := -1..1, J := -1..1, Cle := Centre + I * 100 + J, L := LieuxParCarre[Cle]):
            set Liste += for (K -> E : L) do (Cle * 1000 + K, E)
        Liste

    # De combien la région dépasse le joueur. Avec 5 niveaux de retard, on tient encore.
    TropFort(Agent:agent, Danger:int)<transacts>:int =
        if (Joueur := player[Agent]) then Max(0, Danger - 5 - NiveauDe(LireSauvegarde(Joueur).Xp)) else 0

    # Combien de zombies il doit y avoir autour d'un joueur.
    Voulus(Ici:vector3)<transacts>:int =
        Amis := for (J : Jeu.Joueurs(), P := J.GetFortCharacter[], P.IsActive[], Distance(P.GetGlobalViewTransform().Translation, Ici) < 6000.0) do 1
        D := LaRegion(Ici).Danger
        Seul := if (Siege?) then 30 else if (Jeu.Nuit?) then Jeu.ZombiesNuit + (Jeu.NumeroJour - 1) * Jeu.ZombiesEnPlusParNuit else if (Jeu.NumeroJour = 1, D = 0) then 7 else Jeu.ZombiesJour + Jeu.Quotient0(D, 12)
        # Le tout premier jour, la banlieue est calme : le temps d'apprendre. Dans la base en plein jour, on est tranquille. Près d'un repaire vidé, un peu plus aussi.
        Calme := if (not Jeu.Nuit?, Abs(Ici.Left) < 2700.0, Abs(Ici.Forward) < 2700.0) then 3 else if (not Jeu.Nuit?, Jeu.HordeVivante().Liberee[Ici]) then Jeu.Quotient0(Seul, 2) else if (Jeu.HordeVivante().Rouge?) then Seul + 8 else Seul
        Min(Jeu.ZombiesMaxi - 2, Calme + 3 * Max(0, Amis.Length - 1))

    # Le jour, un zombie que plus personne n'approche disparaît et laisse sa place ailleurs.
    OublierLesLoin():void =
        if (not Siege?):
            Limite := if (Jeu.Nuit?) then 14000.0 else 8500.0
            for (Z : Jeu.Horde, not BossAgent? = Z, Corps := Z.GetFortCharacter[], Corps.IsActive[]):
                if (LoinDeTous(Corps.GetGlobalViewTransform().Translation) > Limite):
                    Corps.Damage(999999.0)

    # Une sorte au hasard parmi celles que l'endroit permet. Le rôdeur est le plus courant.
    ChoisirEspece(Ici:vector3)<transacts>:int =
        Zone := RegionDe(Ici)
        D := if (Q := Quotient[Jeu.NumeroJour, 2]) then LaRegion(Ici).Danger + Q else LaRegion(Ici).Danger
        var Choix:[]int = array{0, 0, 0}
        for (I -> E : Especes, E.Des <= D, I > 0, not E.Nuit? or Jeu.Nuit?, E.Zones = "" or Contient[E.Zones, Zone]):
            set Choix += array{I}
            # Dans leur région, les zombies à eux sont plus nombreux.
            if (E.Zones <> ""):
                set Choix += array{I, I}
        if (C := Choix[GetRandomInt(0, Choix.Length - 1)]) then C else 0

    Contient(Phrase:string, Mot:string)<transacts><decides>:void =
        Trouves := for (I := 0..Phrase.Length - Mot.Length, Phrase.Slice[I, I + Mot.Length] = Mot) do 1
        Trouves.Length > 0

    VieDuZombie(Rang:int, Ici:vector3)<transacts>:float =
        E := if (X := Especes[Rang]) then X.Vie else 1.0
        J := Jeu.NumeroJour * 1.0
        D := LaRegion(Ici).Danger * 1.0
        Siege2 := if (Siege?) then 1.25 else 1.0
        # Un joueur trop faible pour la région tombe sur des zombies bien plus durs.
        var Trop:int = 999
        for (Joueur : Jeu.Joueurs(), Perso := Joueur.GetFortCharacter[], Distance(Perso.GetGlobalViewTransform().Translation, Ici) < 12000.0):
            set Trop = Min(Trop, TropFort(Joueur, LaRegion(Ici).Danger))
        Ecart := if (Trop < 999) then 1.0 + 0.05 * Trop else 1.0
        Min(6000.0, (60.0 + 6.0 * (J - 1.0) + 7.0 * D) * E * Siege2 * Ecart)

    ReglerZombie(Zombie:agent, Rang:int, Ici:vector3):void =
        if (E := Especes[Rang], Comportement := zombie_comportement[Zombie.GetNPCBehavior[]]):
            Force := 1.0 + LaRegion(Ici).Danger * 0.022 + Jeu.NumeroJour * 0.015
            set Comportement.Jeu = option{Jeu}
            set Comportement.Danger = LaRegion(Ici).Danger
            set Comportement.Vitesse = Min(1.9, (if (Jeu.Nuit?) then 1.3 else 1.08 + LaRegion(Ici).Danger * 0.004) * E.Vitesse)
            # Son caractère, multiplié par l'humeur de la région. La nuit, tous sont plus nerveux.
            Rage := E.Rage * LaRegion(Ici).Rage + (if (Jeu.Nuit?) then 0.4 else 0.0)
            set Comportement.Rage = Rage
            set Comportement.Guet = if (Jeu.Nuit?) then false else E.Guet
            set Comportement.Vue = if (Jeu.Nuit?) then 20000.0 else if (E.Guet?) then 2400.0 else 4800.0 + 1500.0 * Rage
            set Comportement.Degats = 8.0 * E.Degats * Force
            set Comportement.Casse = 20.0 * E.Casse * Force
            set Comportement.Effet = E.Effet
            if (Jeu.HordeVivante().Connue["arme"]):
                set Comportement.Vitesse = Min(2.0, Comportement.Vitesse * 1.25)
            if (Siege?):
                set Comportement.Appat = option{vector3{Left := 0.0, Up := 60.0, Forward := 0.0}}
                set Comportement.AppatJusqua = GetSimulationElapsedTime() + 400.0

    # Un zombie agressif appelle ceux d'à côté : ils foncent tous.
    Appeler(Ici:vector3, Rayon:float, Secondes:float):void =
        for (Z : Jeu.Horde, C := Z.GetFortCharacter[], Distance(C.GetGlobalViewTransform().Translation, Ici) < Rayon, T := zombie_comportement[Z.GetNPCBehavior[]]):
            T.Facher(Secondes)

    # Ce qu'un coup de zombie fait en plus.
    ToucheParZombie(Agent:agent, Perso:fort_character, Effet:string):void =
        if (Joueur := player[Agent]):
            case (Effet):
                "acide" => spawn { Bruler(Perso, 2.0, 4) }
                "toxique" => spawn { Bruler(Perso, 3.0, 5) }
                "electrique" =>
                    if (Combien(LireSauvegarde(Joueur), "isolante") = 0):
                        spawn { Secouer(Perso, 0.7) }
                "froid" =>
                    if (Combien(LireSauvegarde(Joueur), "grand_froid") = 0):
                        spawn { Secouer(Perso, 0.5) }
                _ => {}

    Bruler(Perso:fort_character, Degats:float, Fois:int)<suspends>:void =
        for (N := 1..Fois):
            Sleep(1.0)
            if (Perso.IsActive[], Perso.GetHealth() > Degats + 1.0):
                Perso.SetHealth(Perso.GetHealth() - Degats)

    Secouer(Perso:fort_character, Secondes:float)<suspends>:void =
        Perso.PutInStasis(stasis_args{AllowTurning := true, AllowFalling := true})
        Sleep(Secondes)
        Perso.ReleaseFromStasis()

    ButinDe(Rang:int)<transacts>:?string =
        if (E := Especes[Rang], E.Chance > 0, GetRandomInt(1, 100) <= E.Chance) then option{E.Butin} else false

    # ---------- Régions ----------

    BoucleRegions()<suspends>:void =
        loop:
            Sleep(1.0)
            for (Joueur : Jeu.Joueurs(), Perso := Joueur.GetFortCharacter[], Perso.IsActive[]):
                R := LaRegion(Perso.GetGlobalViewTransform().Translation)
                Avant := if (D := DerniereRegion[Joueur]) then D else ""
                if (Avant <> R.Id):
                    if (set DerniereRegion[Joueur] = R.Id) {}
                    if (Avant <> ""):
                        Jeu.Dire(Joueur, TexteLibre("{R.Nom}{Avertir(Joueur, R)}"), 4.0)
            OublierLesLoin()

    Humeur(R:region_du_monde):string =
        if (R.Rage < 0.8) then "plutôt calmes" else if (R.Rage < 1.15) then "nerveux" else if (R.Rage < 1.4) then "agressifs" else "enragés"

    # On va où on veut : on prévient seulement que ça va faire mal.
    Avertir(Joueur:player, R:region_du_monde):string =
        Trop := TropFort(Joueur, R.Danger)
        Suite := if (Trop > 20) then ". Tu ne tiendras pas une minute ici" else if (Trop > 8) then ". C'est beaucoup trop dur pour toi" else if (Trop > 0) then ". Fais attention" else ""
        if (R.Danger > 0) then "\nZombies de niveau {R.Danger}, {Humeur(R)}. Tu es niveau {NiveauDe(LireSauvegarde(Joueur).Xp)}{Suite}" else ""

    LoinDeTous(Ici:vector3)<transacts>:float =
        var Mieux:float = 999999.0
        for (Joueur : Jeu.Joueurs(), Perso := Joueur.GetFortCharacter[]):
            set Mieux = Min(Mieux, Distance(Ici, Perso.GetGlobalViewTransform().Translation))
        Mieux

    # ---------- Coffres ----------

    # Les coffres et les caisses sont dans le niveau (Contenants, dans l'ordre de CoffresDuMonde). Une fois ouverts, ils
    # disparaissent jusqu'au lendemain. On ne crée l'action « ouvrir » et la lumière que pour ceux qui sont près d'un joueur :
    # il y en a des centaines, et tout créer d'un coup ferait ramer.
    var Prises2:[int]prise_de_coffre = map{}

    BoucleCoffres()<suspends>:void =
        loop:
            for (I -> C : CoffresDuMonde, not CoffresOuverts[I]?):
                Loin := LoinDeTous(PositionDe(C))
                if (P := Prises2[I]):
                    if (Loin > 8500.0):
                        Relacher(I)
                else if (Loin < 6500.0):
                    PreparerCoffre(I, C)
            Sleep(1.5)

    Relacher(Rang:int):void =
        if (P := Prises2[Rang]):
            P.Poignee.RemoveFromParent()
            P.Lueur.RemoveFromParent()
        var Reste:[int]prise_de_coffre = map{}
        for (K -> V : Prises2, K <> Rang):
            if (set Reste[K] = V) {}
        set Prises2 = Reste

    # Un coffre doré sur trois est fermé à clé. Les caisses ne le sont jamais.
    Verrouille(Rang:int, C:endroit)<transacts><decides>:void =
        C.Zone = "coffre"
        Mod[Rang, 3] = 2

    TexteDuCoffre(Rang:int, C:endroit):string =
        case (C.Zone):
            "coffre" => if (Verrouille[Rang, C]) then "Forcer le coffre (avec des crochets)" else "Ouvrir le coffre"
            "munitions" => "Fouiller la caisse de munitions"
            "glaciere" => "Fouiller la glacière"
            "outils" => "Fouiller la caisse à outils"
            "valise" => "Fouiller la valise"
            _ => "Fouiller la caisse"

    PreparerCoffre(Rang:int, C:endroit):void =
        Dore := if (C.Zone = "coffre") then true else false
        Lueur := Jeu.Magasin().Lumiere(PositionDe(C) + vector3{Left := 0.0, Up := 130.0, Forward := 0.0}, if (Dore?) then 45.0 else 12.0, if (Dore?) then 700.0 else 350.0)
        if (set Prises2[Rang] = prise_de_coffre{Poignee := entity{}, Lueur := Lueur}) {}

    # Le bouton de Fortnite posé sur chaque coffre proche d'un joueur : rang du coffre, ou -1 quand il est libre.
    var SurCoffre:[int]int = map{}

    BoucleFouilles()<suspends>:void =
        for (I -> B : Jeu.Fouilles):
            if (set SurCoffre[I] = -1) {}
        loop:
            # Ceux qu'on a quittés ou vidés redeviennent libres.
            for (I -> B : Jeu.Fouilles, Rang := SurCoffre[I], Rang >= 0, C := CoffresDuMonde[Rang]):
                if (CoffresOuverts[Rang]? or LoinDeTous(PositionDe(C)) > 1500.0):
                    Liberer(I)
            for (Rang -> C : CoffresDuMonde, not CoffresOuverts[Rang]?, LoinDeTous(PositionDe(C)) < 1100.0):
                Deja := for (I -> Ici : SurCoffre, Ici = Rang) do I
                Libres := for (I -> Ici : SurCoffre, Ici = -1) do I
                if (Deja.Length = 0, I := Libres[0], B := Jeu.Fouilles[I]):
                    if (set SurCoffre[I] = Rang) {}
                    B.SetInteractionText(TexteLibre(TexteDuCoffre(Rang, C)))
                    B.SetInteractionTime(if (C.Zone <> "coffre") then 1.0 else if (Verrouille[Rang, C]) then 3.0 else 1.5)
                    Ou := PositionDe(C)
                    DeplacerAppareil(B, Ou.Forward, Ou.Left, Ou.Up + 60.0, 0.0)
            Sleep(0.4)

    Liberer(I:int):void =
        if (set SurCoffre[I] = -1) {}
        if (B := Jeu.Fouilles[I]):
            DeplacerAppareil(B, -20000.0 + 300.0 * I, 12000.0, -3000.0, 0.0)

    # Le coffre se vide : il disparaît jusqu'au lendemain.
    Vider(Rang:int):void =
        if (set CoffresOuverts[Rang] = true) {}
        Relacher(Rang)
        if (Prop := Jeu.Contenants[Rang]):
            Prop.Hide()

    # Chaque matin, tout ce qui a été ouvert la veille est de nouveau plein. Rend leur nombre.
    RegarnirLesCoffres():int =
        var Remis:int = 0
        for (I -> C : CoffresDuMonde, CoffresOuverts[I]?):
            if (set CoffresOuverts[I] = false) {}
            if (Prop := Jeu.Contenants[I]):
                Prop.Show()
            set Remis += 1
        set CoffresDuJour = map{}
        Remis

    # Une caisse : chaque sorte a les matériaux de son genre, en quantité.
    Fouiller(Joueur:player, C:endroit, Fois:int):void =
        Region := RegionDe(PositionDe(C))
        Sac := LireSauvegarde(Joueur)
        Naturel := case (Region):
            "foret" => "foret"
            "marais" => "marais"
            "montagne" => "glace"
            "militaire" => "militaire"
            "contamine" => "toxique"
            "port" => "voiture"
            _ => "maison"
        Zone := case (C.Zone):
            "glaciere" => "jardin"
            "outils" => "voiture"
            "valise" => "maison"
            "munitions" => if (Region = "militaire") then "militaire" else "voiture"
            _ => Naturel
        # L'aimant de récolte sort deux objets de plus de chaque caisse.
        Aimant := if (Combien(Sac, "aimant_de_recolte") > 0) then 2 else 0
        for (T := 1..Fois + Aimant):
            Id := Jeu.ObjetPour(Zone, Region)
            Jeu.Donner(Joueur, Id, Jeu.QuantiteRamassee(Sac, Id) * GetRandomInt(2, 4))
        if (C.Zone = "munitions"):
            DonnerMunitions(Joueur, 2)

    # Des balles pour les armes qu'on a déjà. Sans arme à feu : des flèches.
    DonnerMunitions(Joueur:player, Fois:int):void =
        Sac := LireSauvegarde(Joueur)
        Utiles := for (A : ArmesNouvelles, A.Munition <> "", Combien(Sac, A.Id) > 0) do A.Munition
        for (T := 1..Fois):
            if (Id := Utiles[GetRandomInt(0, Utiles.Length - 1)]):
                Lot := if (R := Jeu.RecetteDe[Id]) then Max(6, R.Quantite * 2) else 12
                Jeu.Donner(Joueur, Id, Lot)
            else if (Combien(Sac, "arc") > 0):
                Jeu.DonnerObjetFortnite(Joueur, "fleche")

    # Dans un coffre doré, il y a parfois une arme : une que le joueur n'a pas, à sa portée ou un peu au-dessus.
    PeutEtreUneArme(Joueur:player, Chance:int):void =
        Sac := LireSauvegarde(Joueur)
        N := NiveauDe(Sac.Xp)
        if (GetRandomInt(1, 100) <= Chance):
            Possibles := for (A : ArmesNouvelles, Combien(Sac, A.Id) = 0, T := TechnoDe[A.Id], T.Niveau > 0, T.Niveau <= N + 4, T.Niveau >= N - 12) do A
            if (A := Possibles[GetRandomInt(0, Possibles.Length - 1)]):
                Jeu.Donner(Joueur, A.Id, 1)
                if (A.Munition <> ""):
                    Jeu.Donner(Joueur, A.Munition, if (R := Jeu.RecetteDe[A.Munition]) then Max(10, R.Quantite * 3) else 20)
                Jeu.SonRare.Play(Joueur)

    DonnerButin(Joueur:player, Region:string, Tirages:int):void =
        for (B : ButinsDesCoffres, B.Region = Region):
            for (T := 1..Tirages, O := B.Objets[GetRandomInt(0, B.Objets.Length - 1)]):
                Jeu.Donner(Joueur, O.Id, O.Nombre)
            for (R : Regions, R.Id = Region):
                Jeu.Donner(Joueur, "piece", 4 * Tirages + R.Danger)
            Jeu.SonPieces.Play(Joueur)

    # ---------- Plans ----------

    PoserPlan(P:cache_de_plan):void =
        Ici := vector3{Left := -P.Y, Up := P.Z, Forward := P.X}
        Prise := Jeu.Magasin().Poignee("x_plan", Ici, 0.0, 1.0, "Prendre le plan : {NomObjet(P.Id)}")
        Jeu.Magasin().Lumiere(Ici + vector3{Left := 0.0, Up := 90.0, Forward := 0.0}, 25.0, 500.0)
        Prise(1).SucceededEvent.Subscribe(plan_trouve{Jeu := Jeu, Id := P.Id}.Quand)

    # Chacun garde les plans qu'il a trouvés. Toute l'équipe présente apprend avec lui.
    Apprendre(Joueur:player, Id:string):void =
        for (Autre : Jeu.Joueurs()):
            Sac := LireSauvegarde(Autre)
            if (not Connait[Sac, Id]):
                if (EcrireSauvegarde[Autre, AvecTechno(Sac, Id)]) {}
                Jeu.GagnerXp(Autre, 150)
        Jeu.Dire(TexteLibre("Plan trouvé : {NomObjet(Id)}"), 4.0)
        Jeu.SonRare.Play()

    # ---------- Boss ----------

    BossBattus(Sac:sauvegarde_joueur)<transacts>:float =
        Battus := for (B : LesBoss, Connait[Sac, B.Id]) do 1
        Battus.Length * 1.0

    PoserNid(N:nid_de_boss, B:boss):void =
        Ici := vector3{Left := -N.Y, Up := N.Z, Forward := N.X}
        Prise := Jeu.Magasin().Poignee("x_nid", Ici, 0.0, 1.0, "Affronter {B.Nom}")
        Prise(1).SucceededEvent.Subscribe(nid_touche{Jeu := Jeu, Le := B, Ici := Ici}.Quand)

    Affronter(Joueur:player, B:boss, Ici:vector3):void =
        if (BossEnCours?):
            Jeu.Dire(Joueur, TexteLibre("Un boss est déjà réveillé"), 2.0)
        else:
            set BossEnCours = option{B}
            spawn { Combat(B, Ici) }

    ALInvention(B:boss):logic =
        var Oui:logic = if (Jeu.Base().Nombre(B.Invention) > 0) then true else false
        for (Joueur : Jeu.Joueurs(), Combien(LireSauvegarde(Joueur), B.Invention) > 0):
            set Oui = true
        Oui

    Combat(B:boss, Ici:vector3)<suspends>:void =
        Jeu.Dire(TexteLibre("{B.Nom}\n{B.Annonce}"), 5.0)
        Jeu.SonAlerte.Play()
        Sleep(3.0)
        Equipe := Max(1, Jeu.Joueurs().Length)
        Vie := B.Vie * (0.6 + 0.4 * Equipe)
        Invention := ALInvention(B)
        if (not Invention?):
            Jeu.Dire(TexteLibre("Il se soigne tout seul. Il faut son point faible : {NomObjet(B.Invention)}"), 6.0)
        Apparu := Jeu.Generer(B.Espece, Ici + vector3{Left := 350.0, Up := 140.0, Forward := 0.0}, Vie)
        if (Zombie := Apparu?, Corps := Zombie.GetFortCharacter[]):
            set BossAgent = option{Zombie}
            if (Comportement := zombie_comportement[Zombie.GetNPCBehavior[]]):
                set Comportement.Vue = 9000.0
                set Comportement.Vitesse = if (E := Especes[B.Espece]) then E.Vitesse else 1.2
            var Tour:int = 0
            loop:
                Sleep(1.0)
                set Tour += 1
                if (not Corps.IsActive[]) then break
                set BossVie = Corps.GetHealth()
                if (not Invention?):
                    Corps.SetHealth(Min(Vie, Corps.GetHealth() + Vie * 0.05))
                Lui := Corps.GetGlobalViewTransform().Translation
                # Toutes les 7 secondes, une onde de choc autour de lui.
                if (Mod[Tour, 7] = 0):
                    Onde(Lui, 12.0 + LaRegion(Ici).Danger * 0.35)
                # Toutes les 15 secondes, il appelle des renforts.
                if (Mod[Tour, 15] = 0):
                    for (N := 1..2):
                        Jeu.Generer(ChoisirEspece(Lui), Jeu.AutourDe(Lui, 700.0), VieDuZombie(0, Lui))
                # Plus personne près de lui : il se rendort.
                if (LoinDeTous(Lui) > 14000.0):
                    Corps.Damage(999999.0)
                    set BossEnCours = false
                    Jeu.Dire(TexteLibre("{B.Nom} s'est rendormi"), 3.0)
                    return
            Vaincu(B)
        set BossEnCours = false
        set BossAgent = false

    Onde(Lui:vector3, Degats:float):void =
        Jeu.Combat().Eclater(Lui + vector3{Left := 0.0, Up := -80.0, Forward := 0.0}, 5)
        for (Joueur : Jeu.Joueurs(), Perso := Joueur.GetFortCharacter[], Perso.IsActive[]):
            Ici := Perso.GetGlobalViewTransform().Translation
            Loin := Distance(Ici, Lui)
            if (Loin < 750.0, not Perso.IsInAir[]):
                Perso.Damage(Degats)
                Vers := (Ici - Lui) * (1.0 / Max(1.0, Loin))
                Perso.SetLinearVelocity(vector3{Left := Vers.Left * 900.0, Up := 500.0, Forward := Vers.Forward * 900.0})

    Vaincu(B:boss):void =
        Jeu.Dire(TexteLibre(B.Fin), 8.0)
        Jeu.SonNiveau.Play()
        for (Joueur : Jeu.Joueurs()):
            Sac := LireSauvegarde(Joueur)
            Premiere := if (Connait[Sac, B.Id]) then false else true
            if (EcrireSauvegarde[Joueur, AvecPoints(AvecTechno(Sac, B.Id), 0, if (Premiere?) then 5 else 1)]) {}
            Jeu.Donner(Joueur, "noyau_de_boss", 1)
            DonnerButin(Joueur, B.Region, 5)
            Jeu.GagnerXp(Joueur, if (Premiere?) then 1500 else 400)
            if (Premiere?):
                Sac2 := LireSauvegarde(Joueur)
                if (EcrireSauvegarde[Joueur, AvecTechno(Sac2, B.Recompense)]) {}
                Jeu.Dire(Joueur, TexteLibre("Nouveau plan : {NomObjet(B.Recompense)}"), 5.0)

    # ---------- Sièges ----------

    # La 3e nuit, puis toutes les 5 nuits : 3, 8, 13, 18...
    CestUnSiege()<transacts><decides>:void =
        Jeu.NumeroJour >= 3
        Mod[Jeu.NumeroJour - 3, 5] = 0

    DebutDeNuit():void =
        set MortsDuSiege = map{}
        if (CestUnSiege[], Jeu.Base().Pieces.Length > 0):
            set Siege = true
            Jeu.HordeVivante().DebutDuSiege()
            Jeu.Dire(TexteLibre("Nuit de siège : ils vont tous à la base"), 6.0)
            Jeu.SonAlerte.Play()

    NoterMort(Joueur:player):void =
        if (Siege?):
            if (set MortsDuSiege[Joueur] = true) {}

    FinDeNuit():void =
        if (Siege?):
            set Siege = false
            Vivants := for (J : Jeu.Joueurs(), not MortsDuSiege[J]?) do J
            if (Vivants.Length > 0):
                Jeu.Dire(TexteLibre("Siège repoussé ! Un coffre et de l'expérience pour tout le monde"), 6.0)
                Jeu.SonNiveau.Play()
                for (Joueur : Jeu.Joueurs()):
                    DonnerButin(Joueur, MeilleureRegion(Joueur), 4)
                    Jeu.GagnerXp(Joueur, 200 + 20 * Jeu.NumeroJour)
            else:
                Jeu.Dire(TexteLibre("La base a été pillée : un tiers des matériaux est perdu"), 6.0)
                for (Joueur : Jeu.Joueurs(), Combien(LireSauvegarde(Joueur), "coffre_blinde") = 0, Jeu.Base().Nombre("coffre_blinde") = 0):
                    Piller(Joueur)

    Piller(Joueur:player):void =
        Sac := LireSauvegarde(Joueur)
        var Objets:[string]int = Sac.Objets
        for (Id : Bruts + Composants, N := Sac.Objets[Id], Tiers := Quotient[N, 3], Tiers > 0):
            set Objets = Ajouter(Objets, Id, -Tiers)
        if (EcrireSauvegarde[Joueur, Copie(Sac, ?Objets := Objets)]) {}
        Jeu.Rafraichir(Joueur)

    # Le butin suit l'avancée dans l'histoire.
    MeilleureRegion(Joueur:player)<transacts>:string =
        Sac := LireSauvegarde(Joueur)
        var Region:string = "banlieue"
        for (B : LesBoss, Connait[Sac, B.Id]):
            set Region = B.Region
        Region

    # ---------- Survivants ----------

    # Où attendent ceux qu'on n'a pas encore ramenés.
    RescapesLibres()<transacts>:[]vector3 =
        for (I -> R : Rescapes, not Sauve[R.Id], S := Jeu.Survivants[I]) do PositionAppareil(S)

    Places()<transacts>:int = Jeu.Base().Nombre("lits_superposes") * 2 + Jeu.Base().Nombre("bon_lit")

    AMetier(Metier:string)<transacts><decides>:void =
        Trouves := for (R : Rescapes, R.Metier = Metier, Sauve[R.Id]) do 1
        Trouves.Length > 0

    # On compte ceux de l'hôte : ce sont eux qui vivent dans la base.
    Sauve(Id:string)<transacts><decides>:void =
        Hote := Jeu.Base().Hote?
        Connait[LireSauvegarde(Hote), Id]

    CombienSauves()<transacts>:int =
        Trouves := for (R : Rescapes, Sauve[R.Id]) do 1
        Trouves.Length

    Aborder(Joueur:player, Rang:int, R:rescape):void =
        if (Sauve[R.Id]):
            Jeu.Dire(Joueur, TexteLibre("{R.Nom}, {NomMetier(R.Metier)} : {R.Aide}"), 4.0)
        else if (CombienSauves() >= Places()):
            Jeu.Dire(Joueur, TexteLibre("{R.Nom} veut bien venir, mais il n'y a plus de lit. Construis des lits superposés."), 5.0)
        else if (Hote := Jeu.Base().Hote?):
            if (EcrireSauvegarde[Hote, AvecTechno(LireSauvegarde(Hote), R.Id)]) {}
            Jeu.GagnerXp(Joueur, 120)
            Jeu.Dire(TexteLibre("{R.Nom} rejoint la base. {NomMetier(R.Metier)} : {R.Aide}"), 6.0)
            Installer(Rang)

    NomMetier(M:string):string =
        case (M):
            "medecin" => "médecin"
            "ingenieur" => "ingénieure"
            "macon" => "maçonne"
            "mecano" => "mécano"
            _ => M

    # Les rescapés se tiennent en cercle autour du centre de la base.
    Installer(Rang:int):void =
        if (S := Jeu.Survivants[Rang]):
            Angle := Rang * 0.5236
            DeplacerAppareil(S, 2350.0 * Sin(Angle), 2350.0 * Cos(Angle), 4.0, Rang * 30.0)

    InstallerLesSauves():void =
        for (I -> R : Rescapes, Sauve[R.Id]):
            Installer(I)

    # Les gardes tirent. L'entraînement les rend une fois et demie plus forts.
    BoucleGardes()<suspends>:void =
        loop:
            Sleep(0.8)
            if (Jeu.Horde.Length > 0):
                Force := (25.0 + 2.0 * Jeu.NumeroJour) * (if (Jeu.Base().Nombre("salle_d_entrainement") > 0) then 1.5 else 1.0)
                for (I -> R : Rescapes, R.Metier = "garde", Sauve[R.Id]):
                    Angle := I * 0.5236
                    Bouche := vector3{Left := 2350.0 * Cos(Angle), Up := 130.0, Forward := 2350.0 * Sin(Angle)}
                    if (Cible := Jeu.Combat().PlusProcheZombie[Bouche, 3500.0]):
                        Jeu.Combat().Trait(Bouche, Cible(1), "tir")
                        Jeu.Blesser(Cible(0), Force, Jeu.Base().Hote)

    # ---------- Marques : jumelles, scanner, table de cartes ----------

    # Une boule brillante au-dessus de chaque chose trouvée, pendant un moment.
    Marquer(Ici:vector3, Rayon:float, Secondes:float, Zombies:logic, Coffres:logic)<suspends>:void =
        var Boules:[]entity = array{}
        var Points:[]vector3 = array{}
        if (Zombies?):
            for (Z : Jeu.Horde, C := Z.GetFortCharacter[]):
                set Points += array{C.GetGlobalViewTransform().Translation + vector3{Left := 0.0, Up := 120.0, Forward := 0.0}}
        if (Coffres?):
            for (I -> C : CoffresDuMonde, C.Zone = "coffre", not CoffresOuverts[I]?):
                set Points += array{PositionDe(C) + vector3{Left := 0.0, Up := 1400.0, Forward := 0.0}}
        for (P : Points, Distance(P, Ici) < Rayon):
            Boule := entity{}
            Forme := Modeles.SM_p_energie{Entity := Boule}
            SansCollision(Forme)
            Boule.AddComponents(array{Forme})
            Jeu.AjouterAuMonde(Boule)
            T := if (Coffres?) then 9.0 else 2.5
            Boule.SetGlobalTransform(transform{Translation := P, Scale := vector3{Left := T, Up := T, Forward := T}})
            set Boules += array{Boule}
        Sleep(Secondes)
        for (B : Boules):
            B.RemoveFromParent()

    # ---------- Véhicules ----------

    Sortir(Joueur:player, V:vehicule):void =
        Gratuit := if (AMetier["mecano"] or V.Essence = 0) then true else false
        if (not Gratuit?, Combien(LireSauvegarde(Joueur), "essence") < V.Essence):
            Jeu.Dire(Joueur, TexteLibre("Il faut {V.Essence} essence pour sortir ce véhicule"), 3.0)
        else if (Appareil := Jeu.VehiculeDe[V.Appareil], Garage := Jeu.Base().LePlusPresDe["garage"]):
            Paye := if (Gratuit?) then 0 else V.Essence
            if (Paye > 0):
                Jeu.Donner(Joueur, "essence", -Paye)
            spawn { Garer(Joueur, V, Appareil, Garage, Paye) }

    # Un gros véhicule met jusqu'à 4 secondes à apparaître : on attend 5 secondes avant de régler sa vie et ses armes
    # (avant, on regardait au bout d'une seconde, et 12 véhicules sur 19 gardaient la vie de Fortnite, sans leurs armes).
    # S'il n'apparaît pas, on essaie les trois autres côtés du garage, puis on rend l'essence et on le dit au joueur.
    Garer(Joueur:player, V:vehicule, Appareil:vehicle_spawner_device, Garage:piece_vivante, Paye:int)<suspends>:void =
        Tourne := NouvelleRotation(Garage.Donnee.Quart)
        Face := Tourne.GetLeftAxis()
        Long := Tourne.GetForwardAxis()
        Cotes := array{Face * -650.0, Face * 650.0, Long * 800.0, Long * -800.0}
        Appareil.Enable()
        var Essai:int = 0
        var Sorti:logic = false
        loop:
            if (Sorti? or Essai >= Cotes.Length) then break
            if (Decalage := Cotes[Essai]):
                Place := Garage.Position + Decalage + vector3{Left := 0.0, Up := 30.0, Forward := 0.0}
                DeplacerAppareil(Appareil, Place.Forward, Place.Left, Place.Up, 90.0 * Garage.Donnee.Quart)
                Sleep(0.3)
                Appareil.RespawnVehicle()
                var Attente:int = 0
                loop:
                    Sleep(0.5)
                    set Attente += 1
                    if (Appareil.Vehicle?):
                        set Sorti = true
                    if (Sorti? or Attente >= 10) then break
            set Essai += 1
        if (Auto := Appareil.Vehicle?):
            Sac := LireSauvegarde(Joueur)
            Blinde := if (Combien(Sac, "blindage") > 0) then 2.0 else 1.0
            Cote := if (Combien(Sac, "side_car") > 0) then 1.3 else 1.0
            Champ := if (Combien(Sac, "bouclier_de_vehicule") > 0) then 1000.0 else 0.0
            Auto.SetMaxHealth(V.Vie * Blinde * Cote + Champ)
            Auto.SetHealth(V.Vie * Blinde * Cote + Champ)
            spawn { Rouler(Joueur, Auto) }
        else:
            Appareil.Disable()
            if (Paye > 0):
                Jeu.Donner(Joueur, "essence", Paye)
            Jeu.Dire(Joueur, TexteLibre("Pas de place autour du garage : dégage un côté ou déplace-le"), 4.0)

    # Les armes du véhicule tirent tant que quelqu'un est dedans.
    Rouler(Joueur:player, Auto:fort_vehicle)<suspends>:void =
        var Tour:int = 0
        loop:
            Sleep(0.4)
            set Tour += 1
            if (Auto.GetHealth() <= 0.0 or Tour > 9000) then break
            # Le treuil remet le véhicule sur ses roues.
            if (Mod[Tour, 8] = 0, Combien(LireSauvegarde(Joueur), "treuil") > 0, Renverse[Auto]):
                Redresser(Auto)
            if (Auto.GetOccupants().Length > 0):
                Sac := LireSauvegarde(Joueur)
                Ici := Auto.GetTransform().Translation
                Lui := vector3{Left := -Ici.Y, Up := Ici.Z + 160.0, Forward := Ici.X}
                if (Combien(Sac, "tourelle_embarquee") > 0, Cible := Jeu.Combat().PlusProcheZombie[Lui, 3500.0]):
                    Jeu.Combat().Trait(Lui, Cible(1), "tir")
                    Jeu.Blesser(Cible(0), 45.0, option{Joueur})
                if (Combien(Sac, "lance_flammes_de_capot") > 0):
                    for (Z : Jeu.Horde, C := Z.GetFortCharacter[], Distance(C.GetGlobalViewTransform().Translation, Lui) < 700.0):
                        Jeu.Blesser(Z, 30.0, option{Joueur})
                if (Combien(Sac, "lance_roquettes_de_toit") > 0, Mod[Tour, 10] = 0, Cible := Jeu.Combat().PlusProcheZombie[Lui, 5000.0]):
                    Jeu.Combat().Trait(Lui, Cible(1), "tir_feu")
                    Jeu.Combat().Exploser(Cible(1), 600.0, 350.0, 0.8, "", option{Joueur})
                # Le turbo pousse fort, toutes les 12 secondes.
                if (Combien(Sac, "turbo") > 0, Mod[Tour, 30] = 0):
                    for (A : Auto.GetOccupants(), P := player[A]):
                        Jeu.Accelerer(P, 1.6, 4.0)

    # ---------- Voyages ----------

    # Le téléporteur emmène là où un boss a été battu, et ramène à la base.
    Voyager(Joueur:player, Region:string):void =
        if (Perso := Joueur.GetFortCharacter[], Perso.IsActive[]):
            for (N : NidsDeBoss, B : LesBoss, B.Id = N.Id, B.Region = Region):
                if (Perso.TeleportTo[vector3{Left := -N.Y + 900.0, Up := N.Z + 250.0, Forward := N.X}, NouvelleRotation(0)]) {}

# Où se trouve un appareil, dans les axes du jeu.
# Le milieu du corps d'un joueur ou d'un zombie (et non sa caméra).
PositionCorps(Perso:fort_character)<transacts>:vector3 =
    C := CoordonneesCorps(Perso)
    vector3{Left := -C(1), Up := C(2), Forward := C(0)}

PositionAppareil(Appareil:creative_object)<transacts>:vector3 =
    C := CoordonneesAppareil(Appareil)
    vector3{Left := -C(1), Up := C(2), Forward := C(0)}

# ---------- Marchands ----------

# Ils viennent à pied jusqu'à la base, déballent leur étal pour la journée et repartent avant la nuit.
marchand := struct<computes>:
    Nom:string
    Metier:string
    # Ce qu'il apporte : voir Articles dans donnees.verse.
    Genre:string
    Bonjour:string

LesMarchands:[]marchand = array:
    marchand{Nom := "Gaspard", Metier := "le ferrailleur", Genre := "metal", Bonjour := "Du métal et de la pierre, tout est lavé."}
    marchand{Nom := "Mona", Metier := "l'épicière", Genre := "vie", Bonjour := "Du bois, du tissu et de quoi manger."}
    marchand{Nom := "Viktor", Metier := "le contrebandier", Genre := "technique", Bonjour := "Ne demande pas d'où ça vient."}

en_vente := struct<computes>:
    Quoi:article
    Prix:int
    Affaire:logic

commerce := class:
    Jeu:jeu_zombie_device
    var Present:?marchand = false
    var Etal:[]en_vente = array{}
    var Reste:[string]int = map{}
    var Dernier:int = -1
    # Devant l'entrée de la base, à côté des panneaux.
    Place:vector3 = vector3{Left := 2650.0, Up := 0.0, Forward := 1150.0}

    Visite(Duree:float)<suspends>:void =
        Sleep(Duree * 0.08)
        # Jamais deux fois de suite le même.
        Rang := Jeu.Reste0(Dernier + GetRandomInt(1, LesMarchands.Length - 1), LesMarchands.Length)
        set Dernier = Rang
        if (Qui := LesMarchands[Rang]):
            Jeu.Dire(TexteLibre("{Qui.Nom}, {Qui.Metier}, arrive à la base"), 5.0)
            var Corps:?fort_character = false
            var Tete:?zombie_comportement = false
            if (G := Jeu.Marchands[Rang]):
                Venu := G.SpawnAt(Jeu.EndroitPourZombie(Place, vector3{Left := 0.0, Up := 1.0, Forward := 0.0}))
                if (Lui := Venu?, C := Lui.GetFortCharacter[], T := zombie_comportement[Lui.GetNPCBehavior[]]):
                    C.SetVulnerability(false)
                    set T.Etape = option{Place + vector3{Left := 190.0, Up := 90.0, Forward := 0.0}}
                    set T.Vitesse = 1.0
                    set Corps = option{C}
                    set Tete = option{T}
            # Il a 40 secondes pour venir à pied. S'il se coince en route, on l'aide.
            var Marche:float = 0.0
            loop:
                if (C := Corps?, C.IsActive[], Marche < 40.0, Distance(C.GetGlobalViewTransform().Translation, Place) > 450.0):
                    Sleep(1.0)
                    set Marche += 1.0
                else:
                    break
            # Derrière son étal, tourné vers la base.
            if (C := Corps?, C.TeleportTo[Place + vector3{Left := 190.0, Up := 110.0, Forward := 0.0}, NouvelleRotation(1)]) {}
            Remplir(Qui)
            set Present = option{Qui}
            Chariot := Deballer(Qui)
            Table := Jeu.Magasin().Sortir("x_etal", Place, 0.0, 1.0)
            Jeu.Dire(TexteLibre("{Qui.Nom} a ouvert son étal devant la base, jusqu'au soir"), 5.0)
            loop:
                Sleep(1.0)
                if (Jeu.Nuit? or Jeu.ResteDuJour < Duree * 0.1) then break
            set Present = false
            Chariot.RemoveFromParent()
            if (T := Table?):
                Jeu.Magasin().Ranger(T)
            for (Joueur -> M : Jeu.Menus, M.Page = page_menu.Marchand, M.Affiche?):
                M.Fermer()
            if (T := Tete?):
                set T.Etape = option{Place + vector3{Left := 5000.0, Up := 90.0, Forward := 0.0}}
            Sleep(12.0)
            if (G := Jeu.Marchands[Rang]):
                G.DespawnAll(false)

    # Six articles à la portée du groupe, et une affaire du jour un peu au-dessus de son niveau.
    Remplir(Qui:marchand):void =
        N := Jeu.NiveauDuGroupe()
        var Sac:[]article = for (A : Articles, A.Genre = Qui.Genre, A.Niveau <= N + 1) do A
        var Choix:[]en_vente = array{}
        set Reste = map{}
        for (Fois := 1..6, Sac.Length > 0, I := GetRandomInt(0, Sac.Length - 1), A := Sac[I], Moins := Sac.RemoveElement[I]):
            set Sac = Moins
            set Choix += array{en_vente{Quoi := A, Prix := A.Achat, Affaire := false}}
            if (set Reste[A.Id] = GetRandomInt(3, 6)) {}
        Rares := for (A : Articles, A.Niveau > N + 1, A.Niveau <= N + 12) do A
        if (Rares.Length > 0, A := Rares[GetRandomInt(0, Rares.Length - 1)]):
            set Choix = array{en_vente{Quoi := A, Prix := A.Achat + Jeu.Quotient0(A.Achat, 2), Affaire := true}} + Choix
            if (set Reste[A.Id] = 2) {}
        set Etal = Choix

    Deballer(Qui:marchand):entity =
        Prise := Jeu.Magasin().Poignee("x_etal", Place, 0.0, 1.0, "Commercer avec {Qui.Nom}")
        Prise(1).SucceededEvent.Subscribe(borne{Jeu := Jeu, Page := page_menu.Marchand}.QuandUtilisee)
        Prise(0)

    Acheter(Joueur:player, Id:string):void =
        if (Present?):
            for (V : Etal, V.Quoi.Id = Id, R := Reste[Id], R > 0):
                Sac := LireSauvegarde(Joueur)
                Place2 := Jeu.Capacite(Sac) - Combien(Sac, Id)
                if (Combien(Sac, "piece") >= V.Prix, Place2 >= V.Quoi.Lot):
                    if (set Reste[Id] = R - 1) {}
                    Jeu.Donner(Joueur, "piece", -V.Prix)
                    Jeu.Carnet().Compter(Joueur, "commerce")
                    Jeu.Donner(Joueur, Id, V.Quoi.Lot)

    Vendre(Joueur:player, Id:string):void =
        if (Present?):
            for (A : Articles, A.Id = Id, Combien(LireSauvegarde(Joueur), Id) >= A.Lot):
                Jeu.Donner(Joueur, Id, -A.Lot)
                Jeu.Donner(Joueur, "piece", A.Vente)
                Jeu.Carnet().Compter(Joueur, "commerce")

# ---------- Liens entre le monde et le jeu ----------

prise_de_coffre := struct:
    Poignee:entity
    Lueur:entity

# On est resté appuyé jusqu'au bout sur un bouton de fouille.
fouille := class:
    Jeu:jeu_zombie_device
    Bouton:int

    Quand(Agent:agent):void =
        Univers := Jeu.Univers()
        if (Rang := Univers.SurCoffre[Bouton], Rang >= 0, C := CoffresDuMonde[Rang]):
            coffre_ouvert{Jeu := Jeu, Rang := Rang, Ferme := if (Univers.Verrouille[Rang, C]) then true else false, Lieu := C}.Quand(Agent)

coffre_ouvert := class:
    Jeu:jeu_zombie_device
    Rang:int
    Ferme:logic
    Lieu:endroit

    Quand(Agent:agent):void =
        if (Joueur := player[Agent], not Jeu.Univers().CoffresOuverts[Rang]?):
            Sac := LireSauvegarde(Joueur)
            if (Ferme?, Combien(Sac, "crochets") = 0):
                Jeu.Dire(Joueur, TexteLibre("Fermé à clé. Les crochets se débloquent au niveau 18."), 3.0)
            else if (Lieu.Zone <> "coffre"):
                Jeu.Univers().Vider(Rang)
                Jeu.Univers().Fouiller(Joueur, Lieu, 3)
                Jeu.GagnerXp(Joueur, 8)
                Jeu.SonPieces.Play(Joueur)
                LesAllies := Allies(Joueur)
                for (Allie : LesAllies):
                    Jeu.Univers().Fouiller(Allie, Lieu, 2)
                Jeu.Rafraichir(Joueur)
            else:
                Jeu.Univers().Vider(Rang)
                # Le premier coffre de la journée rapporte deux tirages et le double d'expérience.
                Deja := if (N := Jeu.Univers().CoffresDuJour[Joueur]) then N else 0
                if (set Jeu.Univers().CoffresDuJour[Joueur] = Deja + 1) {}
                Premier := if (Deja = 0) then true else false
                Jeu.Univers().DonnerButin(Joueur, RegionDe(PositionDe(Lieu)), (if (Ferme?) then 5 else 3) + (if (Premier?) then 2 else 0))
                Jeu.Univers().DonnerMunitions(Joueur, 1)
                Jeu.Univers().PeutEtreUneArme(Joueur, if (Ferme?) then 45 else 20)
                Jeu.GagnerXp(Joueur, if (Premier?) then 50 else 25)
                if (Premier?):
                    Jeu.Toast(Joueur, "Premier coffre du jour : butin en plus !")
                # En équipe, les alliés à moins de 40 m ont leur part : personne ne se bat pour un coffre.
                LesAllies := Allies(Joueur)
                for (Allie : LesAllies):
                    Jeu.Univers().DonnerButin(Allie, RegionDe(PositionDe(Lieu)), 2)
                    Jeu.GagnerXp(Allie, 15)
                    Jeu.Toast(Allie, "Coffre ouvert par un allié : ta part du butin")
                Jeu.Carnet().Compter(Joueur, "coffres")
                Jeu.Rafraichir(Joueur)

    Allies(Joueur:player):[]player =
        for (Allie : Jeu.Joueurs(), Allie <> Joueur, Lui := Allie.GetFortCharacter[], Lui.IsActive[], Distance(PositionCorps(Lui), PositionDe(Lieu)) < 4000.0) do Allie

plan_trouve := class:
    Jeu:jeu_zombie_device
    Id:string

    Quand(Agent:agent):void =
        if (Joueur := player[Agent]):
            if (Connait[LireSauvegarde(Joueur), Id]):
                Jeu.Dire(Joueur, TexteLibre("Tu connais déjà ce plan : {NomObjet(Id)}"), 2.0)
            else:
                Jeu.Univers().Apprendre(Joueur, Id)

nid_touche := class:
    Jeu:jeu_zombie_device
    Le:boss
    Ici:vector3

    Quand(Agent:agent):void =
        if (Joueur := player[Agent]):
            Jeu.Univers().Affronter(Joueur, Le, Ici)

survivant_aborde := class:
    Jeu:jeu_zombie_device
    Rang:int
    Qui:rescape

    Quand(Agent:agent):void =
        if (Joueur := player[Agent]):
            Jeu.Univers().Aborder(Joueur, Rang, Qui)
