# Robot qui tire, pour tools/essai_armes.verse. À lancer dans l'éditeur (execute_python) une fois « ESSAI30 pret » dans le journal :
#   ns={}; exec(open(r'...\Saved\jouer.py',encoding='utf-8').read(),ns); exec(open(r'...\Saved\tir.py',encoding='utf-8').read(),ns)
#   await ns['tirer'](call_tool, 66)          # armes à feu : un petit quart de tour à droite, puis un tir court
#   await ns['tirer_arc'](call_tool, 8.6)     # arc : la corde tenue une seconde, le quart de tour juste avant de lâcher
# L'essai remet le zombie sous le viseur toutes les 0,25 s, mais avec le décalage de la caméra il arrive 3 à 4 degrés
# à droite : sans ce quart de tour, seules les armes qui arrosent (fusils à pompe, plasma) touchent.
# S'arrêter avant le lance-roquettes : à 4 mètres, il tue aussi le joueur.
import asyncio, time

async def tirer(ct, secondes, etat=None, tourner=None, pencher=None, touche=None):
    g = globals()
    etat, tourner, pencher, touche = etat or g['etat'], tourner or g['tourner'], pencher or g['pencher'], touche or g['touche']
    a = await etat(ct)
    p = a[4] if a[4] < 180 else a[4] - 360
    await pencher(ct, -6 - p)
    debut, k = time.time(), 0
    while time.time() - debut < secondes:
        await asyncio.sleep(0.4)
        await tourner(ct, (2.5, 3.5, 4.5)[k % 3]); k += 1
        await touche(ct, 'LeftMouseButton', 0.3)

async def tirer_arc(ct, secondes, etat=None, tourner=None, pencher=None, touche=None):
    g = globals()
    etat, tourner, pencher, touche = etat or g['etat'], tourner or g['tourner'], pencher or g['pencher'], touche or g['touche']
    a = await etat(ct)
    p = a[4] if a[4] < 180 else a[4] - 360
    await pencher(ct, -5 - p)
    debut = time.time()
    while time.time() - debut < secondes:
        await asyncio.sleep(0.3)
        corde = asyncio.create_task(touche(ct, 'LeftMouseButton', 1.0))
        await asyncio.sleep(0.85)
        await tourner(ct, 3.5)
        await corde
