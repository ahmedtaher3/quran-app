# Flags verse refs whose ayah text Ibn Kathir does not quote in that stage's
# chapters: a wrong sura/ayah number shows up here. Usage: python3 verses.py
import glob, json, os
from check import norm
os.chdir(os.path.dirname(os.path.abspath(__file__)))
Q = {(a['sura'], a['id'] - sum(1 for b in [] )): a for a in []}
ayah = {}
n = {}
for a in json.load(open('../../assets/quran.json')):
    n[a['sura']] = n.get(a['sura'], 0) + 1
    ayah[(a['sura'], n[a['sura']])] = norm(a['text'].replace('ٱ', 'ا'))
alltext = set()
for f in glob.glob('raw/*.json'):
    for p in json.load(open(f))['paras'].values():
        alltext.update(norm(p))
bad = 0
for f in sorted(glob.glob('out/*.json')):
    sid = os.path.basename(f)[:-5]
    for ev in json.load(open(f))['events']:
        for v in ev.get('verses', []):
            for i in range(v['from'], v['to'] + 1):
                w = [x for x in ayah[(v['sura'], i)] if len(x) > 2]
                hit = sum(x in alltext for x in w) / max(len(w), 1)
                if hit < .5:
                    bad += 1
                    print(f"{ev['id']} {v['sura']}:{i} ({hit:.0%}) note={v.get('note')}")
                    break
print('flagged', bad)
