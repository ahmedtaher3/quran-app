# Lists every ar.wikisource page under the given title prefixes -> titles.json
# {prefix: [titles]}.  Usage: python3 list.py "سير أعلام النبلاء/" ...
import json, sys, time, urllib.parse, urllib.request
UA = {'User-Agent': 'seerah-research-bot/0.1'}

def api(**q):
    q |= {'format': 'json', 'formatversion': 2}
    for i in range(6):
        try:
            return json.loads(urllib.request.urlopen(urllib.request.Request(
                'https://ar.wikisource.org/w/api.php?' + urllib.parse.urlencode(q), headers=UA), timeout=30).read())
        except Exception:
            time.sleep(5 * (i + 1))
    raise SystemExit('api failed: ' + str(q))

if __name__ == '__main__':
    res = {}
    for pre in sys.argv[1:]:
        out, cont = [], {}
        while True:
            d = api(action='query', list='allpages', apprefix=pre, aplimit='max', apfilterredir='nonredirects', **cont)
            out += [p['title'] for p in d['query']['allpages']]
            if 'continue' not in d: break
            cont = {'apcontinue': d['continue']['apcontinue']}; time.sleep(1)
        res[pre] = out
        print(pre, len(out))
    json.dump(res, open('titles.json', 'w'), ensure_ascii=False, indent=0)
