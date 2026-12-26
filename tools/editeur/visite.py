# Dans l'éditeur, partie lancée : photographie l'écran du jeu à intervalles réguliers et mesure les performances.
#   ns['visite'](call_tool, secondes, pas) écrit Saved/visite/<n>.png et Saved/visite/mesures.json. Le script de test
#   (tools/essais/essai_visite.verse) promène le joueur de région en région pendant ce temps.
import asyncio, base64, glob, json, os, time
CID = 'b58cd46fa85d48078c0f2643185cb19b'
D = r"C:\Users\gagel\Documents\Fortnite Projects\ZombieFortnite\Saved\visite" + "\\"; os.makedirs(D, exist_ok=True)
P = 'SpatialProfilerToolset.ProfilerToolset.'
async def cliche(ct, nom, large=960):
    r = await ct('SceneCaptureToolset.SceneCaptureToolset.CaptureGameViewport', client_id=CID, maxResolution=large)
    d = r['image']; d = d.get('data') if hasattr(d, 'get') else getattr(d, 'data', None)
    if not d: return False
    open(D + nom + '.png', 'wb').write(base64.b64decode(d) if isinstance(d, str) else bytes(d)); return True
async def sources(ct):
    for c in await ct(P + 'ListClients'):
        if c['bIsAlive'] and not c['bIsAcquired']:
            try: await ct(P + 'AcquireSource', instanceId=c['instanceId'])
            except Exception as e: print(c['displayName'], repr(e)[:120])
    return [s for s in await ct(P + 'ListSources') if s['bIsAlive']]
async def mesurer(ct, commence=True):
    if commence:
        S = await sources(ct)
        for s in S:
            m = await ct(P + 'ListMetrics', source=s['handle']); await ct(P + 'SetEnabledMetrics', source=s['handle'], metricIds=[x['metric'] for x in m])
        await ct(P + 'ClearSamples'); await ct(P + 'StartSampling'); return [(s['label'], s['numAvailableQuantityMetrics']) for s in S]
    R = {}
    for s in await sources(ct):
        for x in await ct(P + 'ListMetrics', source=s['handle']):
            if not x['bHasData']: continue
            v = await ct(P + 'GetMetricStats', source=s['handle'], metric=x['metric']); h = await ct(P + 'GetMetricHotspots', source=s['handle'], metric=x['metric'], maxResults=3)
            R[s['label'] + ' / ' + x['label']] = dict(unite=x['unit'], seuil=x['thresholdValue'] if x['bHasThreshold'] else None, mediane=v['stats']['medianValue'], mini=v['stats']['minValue'], maxi=v['stats']['maxValue'], pires=[(round(i['location']['x'] / 100), round(i['location']['y'] / 100), i['value']) for i in h])
    json.dump(R, open(D + 'mesures.json', 'w'), indent=0, ensure_ascii=False); return R
async def visite(ct, duree, pas):
    t = time.time(); n = 0
    while time.time() - t < duree:
        d = time.time()
        try: await cliche(ct, '%03d_%d' % (n, d))
        except Exception as e: print(repr(e)[:100])
        n += 1; await asyncio.sleep(max(.1, pas - (time.time() - d)))
    return n
