# bash /tmp/dep2.sh [t]  : prépare /mnt/user-data/outputs/v.tgz (avec le test si « t »)
C=/home/claude/ZombieFortnite/uefn/Content; D=/tmp/v; rm -rf $D; mkdir -p $D; cp $C/*.verse $D/
if [ "$1" = "t" ]; then cp /tmp/essai.verse $D/essai.verse
  python3 - <<'P'
f='/tmp/v/jeu.verse'; s=open(f,encoding='utf-8').read(); a="        BoucleJourNuit()\n"
assert s.count(a)==1; s=s.replace(a,"        spawn { essai{Jeu := Self}.Faire() }\n"+a); open(f,'w',encoding='utf-8').write(s)
P
fi
tar czf /mnt/user-data/outputs/v.tgz -C $D . ; sleep 4; ls -la /mnt/user-data/outputs/v.tgz | awk '{print $5}'
