# Downloads every planned page, split into numbered paragraphs:
# raw/<stage>-<n>.json = {title, url, paras}. Keeps files already there.
import json, os, sys, urllib.parse
from concurrent.futures import ThreadPoolExecutor
from list import api
from plan import STAGES
src = open('../prophets/fetch.py').read()   # reuse its paras()/split()
ns = {}
exec('import html, re\n' + src[src.index('def paras('):src.index("os.makedirs('raw'")], ns)
os.makedirs('raw', exist_ok=True)

def get(job):
    f, page = job
    if os.path.exists(f): return
    d = api(action='parse', page=page, prop='text', redirects=1)
    if 'parse' not in d: return print('MISSING', f, page)
    ps = ns['paras'](d['parse']['text'])
    book = page.split('/')[0].split(' (')[0]
    json.dump({'title': page.split('/')[-1], 'book': book,
               'url': 'https://ar.wikisource.org/wiki/' + urllib.parse.quote(page.replace(' ', '_')),
               'paras': {i: p for i, p in enumerate(ps)}}, open(f, 'w'), ensure_ascii=False, indent=0)
    print(f, len(ps), sum(map(len, ps)), flush=True)

with ThreadPoolExecutor(3) as ex:
    list_ = [(f'raw/{sid}-{n}.json', p) for sid, _, pages, _ in STAGES for n, p in enumerate(pages)]
    [*ex.map(get, list_)]
