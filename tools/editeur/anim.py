# Fabrique les gestes de coup des zombies, sur le squelette des personnages Fortnite.
# Rien n'est repris d'une animation existante : chaque pose est calculée ici, os par os.
# ns={}; exec(open(...).read(), ns); ns['fabriquer']()
import unreal, math
RACINE = '/ce527335-62c8-4ca4-bee7-dc6a3851d4dc/Animations'
SQUELETTE = '/Game/Characters/Player/Male/Male_Avg_Base/Fortnite_M_Avg_Player_Skeleton'
PARENT = {'spine_01': 'pelvis', 'spine_02': 'spine_01', 'spine_03': 'spine_02', 'spine_04': 'spine_03', 'spine_05': 'spine_04',
          'clavicle_r': 'spine_05', 'upperarm_r': 'clavicle_r', 'lowerarm_r': 'upperarm_r', 'hand_r': 'lowerarm_r',
          'clavicle_l': 'spine_05', 'upperarm_l': 'clavicle_l', 'lowerarm_l': 'upperarm_l', 'hand_l': 'lowerarm_l',
          'neck_01': 'spine_05', 'neck_02': 'neck_01', 'head': 'neck_02'}
ORDRE = ['spine_01', 'spine_02', 'spine_03', 'spine_04', 'spine_05', 'clavicle_r', 'upperarm_r', 'lowerarm_r', 'clavicle_l', 'upperarm_l', 'lowerarm_l', 'neck_01', 'neck_02', 'head']
PISTES = ['spine_01', 'spine_03', 'upperarm_r', 'lowerarm_r', 'upperarm_l', 'lowerarm_l', 'neck_01']

def qmul(a, b):
    ax, ay, az, aw = a; bx, by, bz, bw = b
    return (aw*bx + ax*bw + ay*bz - az*by, aw*by - ax*bz + ay*bw + az*bx, aw*bz + ax*by - ay*bx + az*bw, aw*bw - ax*bx - ay*by - az*bz)
def qconj(q): return (-q[0], -q[1], -q[2], q[3])
def qnorm(q):
    n = math.sqrt(sum(v*v for v in q)) or 1.0
    return tuple(v/n for v in q)
def qaxe(axe, degres):
    a = math.radians(degres) / 2.0; s = math.sin(a)
    return (axe[0]*s, axe[1]*s, axe[2]*s, math.cos(a))
def vnorm(v):
    n = math.sqrt(sum(c*c for c in v)) or 1.0
    return tuple(c/n for c in v)
def qarc(a, b):
    a = vnorm(a); b = vnorm(b)
    c = (a[1]*b[2] - a[2]*b[1], a[2]*b[0] - a[0]*b[2], a[0]*b[1] - a[1]*b[0])
    w = 1.0 + a[0]*b[0] + a[1]*b[1] + a[2]*b[2]
    if w < 1e-6: return (1.0, 0.0, 0.0, 0.0)
    return qnorm((c[0], c[1], c[2], w))
def qrot(q, v):
    r = qmul(qmul(q, (v[0], v[1], v[2], 0.0)), qconj(q)); return (r[0], r[1], r[2])
def doux(t): return t*t*(3.0 - 2.0*t)
def melange(a, b, t): return tuple(a[i] + (b[i] - a[i])*t for i in range(len(a)))

def repos():
    sk = unreal.load_asset(SQUELETTE)
    pose = unreal.AnimPoseExtensions.get_reference_pose(sk)
    L, W = {}, {}
    for os_ in set(list(PARENT) + list(PARENT.values())):
        for D, esp in ((L, unreal.AnimPoseSpaces.LOCAL), (W, unreal.AnimPoseSpaces.WORLD)):
            t = unreal.AnimPoseExtensions.get_ref_bone_pose(pose, os_, esp)
            D[os_] = ((t.translation.x, t.translation.y, t.translation.z), (t.rotation.x, t.rotation.y, t.rotation.z, t.rotation.w))
    return sk, L, W

# Une pose : penche (degrés vers l'avant), tourne (degrés, + = épaule droite en arrière), et la direction de chaque bras et avant-bras
# dans le repère du corps : x négatif = sa droite, y = devant lui, z = le haut. None : comme au repos.
def calculer(L, W, pose):
    penche, tourne, bras = pose
    torse = qmul(qaxe((0, 0, 1), tourne), qaxe((1, 0, 0), -penche))
    demi = qmul(qaxe((0, 0, 1), tourne/2.0), qaxe((1, 0, 0), -penche/2.0))
    monde = {'pelvis': W['pelvis'][1]}
    local = {}
    for os_ in ORDRE:
        p = PARENT[os_]
        if os_ == 'spine_01': m = qmul(demi, W[os_][1])
        elif os_ == 'spine_03': m = qmul(torse, W[os_][1])
        elif os_ == 'neck_01':
            # La tête ne suit qu'à moitié : il regarde sa proie.
            m = qmul(demi, W[os_][1])
        elif os_ in bras and bras[os_] is not None:
            enfant = {'upperarm_r': 'lowerarm_r', 'lowerarm_r': 'hand_r', 'upperarm_l': 'lowerarm_l', 'lowerarm_l': 'hand_l'}[os_]
            d = tuple(W[enfant][0][i] - W[os_][0][i] for i in range(3))
            m = qmul(qarc(d, bras[os_]), W[os_][1])
        elif os_ in bras:
            # Au repos : le bras garde sa place par rapport au corps d'origine.
            m = W[os_][1]
        else:
            m = qmul(monde[p], L[os_][1])
        monde[os_] = qnorm(m)
        local[os_] = qnorm(qmul(qconj(monde[p]), monde[os_]))
    return local

def entre(cles, image):
    for i in range(len(cles) - 1):
        (a, pa), (b, pb) = cles[i], cles[i + 1]
        if a <= image <= b:
            t = doux((image - a) / float(b - a)) if b > a else 0.0
            return pa, pb, t
    return cles[-1][1], cles[-1][1], 0.0

def ecrire(nom, cles, images, sk, L, W):
    chemin = RACINE + '/' + nom
    if unreal.EditorAssetLibrary.does_asset_exist(chemin): unreal.EditorAssetLibrary.delete_asset(chemin)
    f = unreal.AnimSequenceFactory(); f.set_editor_property('target_skeleton', sk)
    seq = unreal.AssetToolsHelpers.get_asset_tools().create_asset(nom, RACINE, unreal.AnimSequence, f)
    c = seq.controller
    c.open_bracket(unreal.Text('geste'), False)
    c.set_frame_rate(unreal.FrameRate(30, 1), False)
    c.set_number_of_frames(unreal.FrameNumber(images), False)
    pistes = {os_: [] for os_ in PISTES}
    for image in range(images + 1):
        pa, pb, t = entre(cles, image)
        la, lb = calculer(L, W, pa), calculer(L, W, pb)
        for os_ in PISTES:
            qa, qb = la[os_], lb[os_]
            if sum(qa[i]*qb[i] for i in range(4)) < 0: qb = tuple(-v for v in qb)
            pistes[os_].append(qnorm(melange(qa, qb, t)))
    for os_ in PISTES:
        c.add_bone_curve(os_, False)
        pos = [unreal.Vector(*L[os_][0]) for _ in range(images + 1)]
        rot = [unreal.Quat(q[0], q[1], q[2], q[3]) for q in pistes[os_]]
        ech = [unreal.Vector(1, 1, 1) for _ in range(images + 1)]
        c.set_bone_track_keys(os_, pos, rot, ech, False)
    c.close_bracket(False)
    unreal.EditorAssetLibrary.save_loaded_asset(seq)
    return chemin + '.' + nom

def miroir(pose):
    penche, tourne, bras = pose
    def m(v): return None if v is None else (-v[0], v[1], v[2])
    return (penche, -tourne, {'upperarm_r': m(bras.get('upperarm_l')), 'lowerarm_r': m(bras.get('lowerarm_l')), 'upperarm_l': m(bras.get('upperarm_r')), 'lowerarm_l': m(bras.get('lowerarm_r'))})

REPOS = (0.0, 0.0, {'upperarm_r': None, 'lowerarm_r': None, 'upperarm_l': None, 'lowerarm_l': None})
# Un coup de griffe du bras droit : il arme en arrière, frappe devant lui à 0,27 s, finit en travers.
GRIFFE = [
    (0, REPOS),
    (4, (-5.0, 26.0, {'upperarm_r': (-0.55, -0.25, 0.80), 'lowerarm_r': (-0.10, 0.35, 0.93), 'upperarm_l': (0.25, 0.50, -0.83), 'lowerarm_l': (0.0, 0.80, -0.60)})),
    (8, (22.0, -30.0, {'upperarm_r': (0.15, 0.95, 0.25), 'lowerarm_r': (0.45, 0.85, -0.25), 'upperarm_l': (0.30, 0.30, -0.90), 'lowerarm_l': (0.10, 0.60, -0.80)})),
    (11, (26.0, -38.0, {'upperarm_r': (0.35, 0.75, -0.55), 'lowerarm_r': (0.60, 0.45, -0.65), 'upperarm_l': (0.30, 0.20, -0.93), 'lowerarm_l': (0.15, 0.50, -0.85)})),
    (18, REPOS)]
# Les deux bras levés puis abattus.
MASSUE = [
    (0, REPOS),
    (5, (-9.0, 0.0, {'upperarm_r': (-0.25, 0.15, 0.95), 'lowerarm_r': (-0.05, 0.45, 0.89), 'upperarm_l': (0.25, 0.15, 0.95), 'lowerarm_l': (0.05, 0.45, 0.89)})),
    (9, (28.0, 0.0, {'upperarm_r': (-0.10, 0.92, -0.05), 'lowerarm_r': (0.10, 0.85, -0.50), 'upperarm_l': (0.10, 0.92, -0.05), 'lowerarm_l': (-0.10, 0.85, -0.50)})),
    (12, (31.0, 0.0, {'upperarm_r': (-0.10, 0.70, -0.60), 'lowerarm_r': (0.10, 0.60, -0.80), 'upperarm_l': (0.10, 0.70, -0.60), 'lowerarm_l': (-0.10, 0.60, -0.80)})),
    (18, REPOS)]

def fabriquer():
    sk, L, W = repos()
    # La chaîne supposée est-elle la bonne ? monde(enfant) doit valoir monde(parent) x local(enfant).
    ecarts = []
    for os_, p in PARENT.items():
        pos = tuple(W[p][0][i] + qrot(W[p][1], L[os_][0])[i] for i in range(3))
        ecarts.append((os_, round(max(abs(pos[i] - W[os_][0][i]) for i in range(3)), 2)))
    faux = [e for e in ecarts if e[1] > 0.5]
    if faux: return ('chaine fausse', faux)
    faits = [ecrire('A_ZombieGriffeDroite', GRIFFE, 18, sk, L, W),
             ecrire('A_ZombieGriffeGauche', [(i, miroir(p)) for i, p in GRIFFE], 18, sk, L, W),
             ecrire('A_ZombieDeuxBras', MASSUE, 18, sk, L, W)]
    return faits
