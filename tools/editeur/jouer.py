# Aides pour jouer depuis l'éditeur : ns={}; exec(open(...).read(), ns); await ns['aller'](call_tool, x, y)
import math, asyncio
CID = 'b58cd46fa85d48078c0f2643185cb19b'
async def etat(ct):
    a = await ct('FortGameplayToolset.FortPlayerToolset.GetLocalPlayerState', client_id=CID)
    return a['location']['x'], a['location']['y'], a['location']['z'], a['controlRotation']['yaw'], a['controlRotation']['pitch']
async def touche(ct, nom, duree=0.0, valeur=1):
    return await ct('InputToolset.InputToolset.ApplyInput', client_id=CID, request={'entries': [{'key': {'keyName': nom}, 'value': {'x': valeur, 'y': 0, 'z': 0}}], 'durationSeconds': duree})
async def tourner(ct, degres):
    if abs(degres) > 0.3: await touche(ct, 'MouseX', 0.0, degres * 39.1)
async def pencher(ct, degres):
    if abs(degres) > 0.3: await touche(ct, 'MouseY', 0.0, degres * 39.1)
async def face(ct, x, y):
    px, py, pz, yaw, pitch = await etat(ct)
    voulu = math.degrees(math.atan2(y - py, x - px)); d = (voulu - yaw + 540) % 360 - 180
    await tourner(ct, d); return math.hypot(x - px, y - py)
async def aller(ct, x, y, pres=250, maxi=40):
    for i in range(maxi):
        d = await face(ct, x, y)
        if d < pres: break
        await touche(ct, 'Z', min(1.2, max(0.15, d / 600)))
    return await etat(ct)
