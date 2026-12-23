# Downloads every planned page and splits it into numbered paragraphs:
# raw/<stage>-<n>.json = {title, url, paras: {i: text}}. Cards cite
# "<stage>-<n>" + paragraph numbers; build.py ships the cited ones.
import html, json, os, re, time, urllib.parse, urllib.request
from plan import PLAN, BOOK
UA = {'User-Agent': 'seerah-research-bot/0.1'}

def api(**q):
    q |= {'format': 'json', 'formatversion': 2}
    for i in range(6):
        try:
            return json.loads(urllib.request.urlopen(urllib.request.Request(
                'https://ar.wikisource.org/w/api.php?' + urllib.parse.urlencode(q), headers=UA), timeout=60).read())
        except Exception:
            time.sleep(5 * (i + 1))
    raise SystemExit('api failed: ' + str(q))

def matches(pre):
    t = [x[len(BOOK):] for x in json.load(open('titles_saada.json'))]
    return [x for x in t if any(x == p or x.startswith(p + '/') or (x.startswith(p) and '/' not in x[len(p):]) for p in pre)]

def paras(h):
    h = re.sub(r'<(sup|style|script)[^>]*>.*?</\1>', '', h, flags=re.S)
    out = []
    for p in re.findall(r'<(?:p|dd|li|blockquote)[^>]*>(.*?)</(?:p|dd|li|blockquote)>', h, flags=re.S):
        s = re.sub(r'\s+', ' ', html.unescape(re.sub(r'<[^>]+>', '', p))).strip()
        if len(s) > 1: out += split(s)
    return out

def split(s, most=450):
    # ponytail: OCR pages run whole chapters into one <p>; cut at sentence
    # ends so a card can cite (and the app show) a few lines, not a page.
    out, cur = [], ''
    for part in re.split(r'(?<=[.؟!:])\s+', s):
        while len(part) > 2 * most:  # no full stop for a long stretch
            cut = part.rfind(' ', 0, most) + 1 or most
            cur and out.append(cur); cur = ''
            out.append(part[:cut].strip()); part = part[cut:]
        if cur and len(cur) + len(part) > most:
            out.append(cur); cur = ''
        cur = (cur + ' ' + part).strip()
    cur and out.append(cur)
    return out

os.makedirs('raw', exist_ok=True)
for sid, _, pre in PLAN:
    for n, t in enumerate(sorted(matches(pre), key=lambda x: (x.count('/'), x))):
        f = f'raw/{sid}-{n}.json'
        if os.path.exists(f): continue
        page = BOOK + t
        d = api(action='parse', page=page, prop='text', redirects=1)
        ps = paras(d['parse']['text'])
        json.dump({'title': t.split('/')[-1], 'url': 'https://ar.wikisource.org/wiki/' + urllib.parse.quote(page.replace(' ', '_')),
                   'paras': {i: p for i, p in enumerate(ps)}}, open(f, 'w'), ensure_ascii=False, indent=0)
        print(f, len(ps), sum(map(len, ps))); time.sleep(1)
