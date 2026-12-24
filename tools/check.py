# -*- coding: utf-8 -*-
import re, collections
from data import *
rows=lambda t:[l.split("|") for l in t.strip().split("\n")]
alias={}; lvl={}; used=set(); err=[]
found_early={"essence":1,"poudre":1,"canon":5}
for l,n,p,_ in rows(RAW): alias[n.lower()]=alias[p.lower()]=n; lvl[n]=int(l)
for r in rows(COMP):
    l,n,p=r[0],r[1],r[2]; alias[n.lower()]=alias[p.lower()]=n; lvl[n]=found_early.get(n,int(l))
station={"À la main":1}
items=[]
for cat,t in (("Base",BASE),("Défenses",DEF),("Armes",WEAP),("Outils",TOOLS),("Soins",CONS),("Véhicules",VEH)):
    for r in rows(t):
        assert len(r)==7,(cat,r)
        ty,l,pt,n,st,rec,role=r
        items.append((cat,ty,int(l),pt,n,st,rec,role))
        if n.lower() not in alias: alias[n.lower()]=n; lvl[n]=int(l)
        if cat=="Base": station[n]=int(l)
def parse(rec,l,who):
    out=[]
    for part in rec.split(","):
        m=re.match(r"\s*(\d+) (.+?)\s*$",part)
        if not m: err.append((who,"illisible",part)); continue
        q,name=int(m[1]),m[2].lower()
        if name not in alias: err.append((who,"inconnu",name)); continue
        k=alias[name]; used.add(k); out.append((q,k))
        if lvl[k]>l: err.append((who,f"niv {l}",f"{k} dispo niv {lvl[k]}"))
    return out
R={}
for l,n,p,q,st,rec,_ in rows(COMP):
    R[n]=(int(q),parse(rec,int(l),n))
    if station.get(st,99)>int(l): err.append((n,"station",st,station.get(st)))
for c,ty,l,pt,n,st,rec,role in items:
    R.setdefault(n,(1,parse(rec,l,n)))
    if station.get(st,99)>l: err.append((n,"station",st,station.get(st)))
for l,n,q,st,rec,u in rows(AMMO):
    parse(rec,int(l),n)
    if station.get(st,99)>int(l): err.append((n,"station",st,station.get(st)))
names={i[4].lower() for i in items}
for l,n,q,st,rec,u in rows(AMMO):
    for w in u.split(", "):
        w2=w.lower()
        if w2 not in names and w2+" niv. 1" not in names: err.append((n,"arme inconnue",w))
for r in rows(OUTFIT):
    assert len(r)==8,r
    for x in r[3:7]: parse(x,int(r[0]),"tenue "+r[2])
for d in [k for k,v in collections.Counter(i[4] for i in items).items() if v>1]: err.append(("doublon",d))
for _,t_,_,_ in []: pass
tiers_lvl={"planche":1,"brique":4,"tôle":4,"plaque d'acier":11,"béton armé":20}
for k in tiers_lvl: used.add(k)
for t,m,l,_ in TIERS:
    k=alias[m.lower()]
    if lvl[k]>l: err.append((t,"construction",l,lvl[k]))
unused=[k for k in list(lvl) if k not in used and k not in {i[4] for i in items}]
pts=[i[3] for i in items]+[r[1] for r in rows(OUTFIT)]
num=[int(p) for p in pts if p.isdigit() and int(p)>0]
if __name__=="__main__":
    print("ERREURS",len(err)); [print(e) for e in err]
    print("jamais utilisés",unused)
    print("technos",len(num),"points",sum(num),collections.Counter(num))
    print("plans",[i[4] for i in items if i[3]=="P"],"mutation",[p for p in pts if p.endswith("M")])
    print({c:sum(1 for i in items if i[0]==c) for c in {i[0] for i in items}},"munitions",len(rows(AMMO)),"tenues",len(rows(OUTFIT)),"composants",len(rows(COMP)),"bruts",len(rows(RAW)))
    cum=0
    for a,b in ((1,8),(8,20),(20,34),(34,46),(46,58),(58,70),(70,81)):
        s=sum(int(i[3]) for i in items if i[3].isdigit() and a<=i[2]<b)+sum(int(r[1]) for r in rows(OUTFIT) if r[1].isdigit() and a<=int(r[0])<b)
        cum+=s; print(a,b,"coût",s,"cumul",cum,"gagnés",(b-1)*3)
    from functools import lru_cache
    @lru_cache(None)
    def raw(n):
        c=collections.Counter()
        if n not in R: c[n]=1; return c
        q,ing=R[n]
        for k,x in ing:
            for a,b in raw(x).items(): c[a]+=b*k/q
        return c
    for n in ["Forge","Moto","Tourelle automatique niv. 1","Fusil à pompe","Voiture","Forteresse roulante","Tourelle laser"]:
        print(n,{k:round(v,1) for k,v in raw(n).items()})
