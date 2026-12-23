# Lists Ibn Kathir's chapter pages under a volume prefix on ar.wikisource.
import json, sys, time, urllib.parse, urllib.request
UA = {'User-Agent': 'seerah-research-bot/0.1'}
def api(**q):
    q |= {'format': 'json'}
    for i in range(6):
        try:
            r = urllib.request.urlopen(urllib.request.Request(
                'https://ar.wikisource.org/w/api.php?' + urllib.parse.urlencode(q), headers=UA), timeout=30)
            return json.loads(r.read())
        except Exception as e:
            time.sleep(5 * (i + 1))
    raise SystemExit('api failed')
out = []
for vol in sys.argv[1:]:
    pre, cont = f'البداية والنهاية/{vol}/', {}
    while True:
        d = api(action='query', list='allpages', apprefix=pre, aplimit='max', **cont)
        out += [p['title'] for p in d['query']['allpages']]
        if 'continue' not in d: break
        cont = {'apcontinue': d['continue']['apcontinue']}; time.sleep(1)
print(json.dumps(out, ensure_ascii=False, indent=0))
