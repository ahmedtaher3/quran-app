# Merges out/<stage>.json (in PLAN order) into the app asset, same shape as
# assets/seerah/seerah.json. Ships only the paragraphs that are cited.
# Run check.py first.  Usage: python3 build.py
import glob, json, os, sys, urllib.parse

# BOOK_DIR: another section's folder with the same layout (tool/sahaba)
HERE = os.environ.get('BOOK_DIR') or os.path.dirname(os.path.abspath(__file__))
os.chdir(HERE)
sys.path.insert(0, HERE)
from plan import STAGES, SOURCE, book_of
try:
    import cuts  # tool/sahaba: passages next to a cited report that are out of scope
    CUTS = cuts.load()
except ImportError:
    cuts, CUTS = None, {}


def para(ch, p):
    t = raw[ch]['paras'][str(p)]
    return cuts.apply(f'{ch}#{p}', t, CUTS) if CUTS else t


DST = os.environ.get('DST', '../../assets/{0}/{0}.json'.format(os.path.basename(HERE)))

raw = {os.path.basename(f)[:-5]: json.load(open(f)) for f in glob.glob('raw/*.json')}
cited = {}


def take(rs):
    for r in rs or []:
        cited.setdefault(r['ch'], set()).update(r['p'])


stages, people = [], {}
for sid, title, _, era in STAGES:
    f = f'out/{sid}.json'
    if not os.path.exists(f):
        print('missing', f)
        continue
    d = json.load(open(f))
    for ev in d['events']:
        ev['year'] = 0  # the map's slider only, and only the Seerah has one
        for k in ('cards', 'facts', 'hadith', 'verses'):
            for x in ev.get(k, []):
                take(x.get('refs'))
    for n, p in d.get('people', {}).items():
        if n in people:
            print(f'person "{n}" in two files; keeping the first')
            continue
        people[n] = p
        take(p['refs'])
    stages.append({'id': sid, 'title': d.get('title') or title, 'years': d.get('years', ''),
                   'era': era, 'events': d['events']})

out = {
    'source': {'title': SOURCE[0], 'author': SOURCE[1],
               'url': 'https://ar.wikisource.org/wiki/' + urllib.parse.quote(SOURCE[2].replace(' ', '_'))},
    'stages': stages,
    'chapters': {k: {'title': raw[k]['title'], 'url': raw[k]['url'], **book_of(raw[k]),
                     'paras': {str(p): para(k, p) for p in sorted(ps)}}
                 for k, ps in sorted(cited.items())},
    'people': people,
    'aliases': {},
}
os.makedirs(os.path.dirname(DST), exist_ok=True)
json.dump(out, open(DST, 'w'), ensure_ascii=False, separators=(',', ':'))
n = sum(len(s['events']) for s in stages)
c = sum(len(e['cards']) for s in stages for e in s['events'])
print(f'{len(stages)} stages, {n} events, {c} cards, {len(people)} people, '
      f'{os.path.getsize(DST) // 1024} KB -> {DST}')
