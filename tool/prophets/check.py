# Checks out/<stage>.json files written from BRIEF.md. Prints problems;
# exit 1 if any. Usage: python3 check.py [stage ...]  (default: all in out/)
import glob, json, os, re, sys

HERE = os.environ.get('BOOK_DIR') or os.path.dirname(os.path.abspath(__file__))
os.chdir(HERE)
AYAHS = {s['number']: s['ayahs'] for s in json.load(open('../../assets/surah.json'))}
RAW = {os.path.basename(f)[:-5]: {int(k): v for k, v in json.load(open(f))['paras'].items()}
       for f in glob.glob('raw/*.json')}


def norm(s):
    s = re.sub(r'[ً-ٰٟۖ-ۭـ]', '', s)  # harakat, tatweel
    s = re.sub('[إأآٱ]', 'ا', s).replace('ى', 'ي').replace('ة', 'ه')
    return re.sub(r'[^ء-ي ]+', ' ', s).split()


def check(path, all_people, errs):
    sid = os.path.basename(path)[:-5]
    e = lambda m: errs.append(f'{sid}: {m}')
    try:
        d = json.load(open(path))
    except Exception as x:
        return e(f'bad json: {x}')

    def refs(where, rs, need=True):
        if need and not rs:
            e(f'{where}: no refs')
        text = []
        for r in rs or []:
            ch, ps = r.get('ch'), r.get('p')
            if ch not in RAW:
                e(f'{where}: unknown chapter {ch}'); continue
            if not ps or not all(isinstance(p, int) and p in RAW[ch] for p in ps):
                e(f'{where}: bad paragraphs {ch} {ps}'); continue
            text += [RAW[ch][p] for p in ps]
        return ' '.join(text)

    if d.get('id') != sid:
        e('id must equal the file name')
    for k in ('title', 'events'):
        if not d.get(k):
            e(f'missing {k}')
    ids = set()
    for ev in d.get('events', []):
        w = f"event {ev.get('id')}"
        if not re.fullmatch(sid + r'_[a-z0-9_]+', ev.get('id') or '') or ev['id'] in ids:
            e(f'{w}: id must be unique snake_case starting with "{sid}_"')
        ids.add(ev.get('id'))
        for k in ('title', 'summary', 'cards'):
            if not ev.get(k):
                e(f'{w}: missing {k}')
        if len(ev.get('summary', '')) > 300:
            e(f'{w}: summary over 300 chars')
        for i, c in enumerate(ev.get('cards', [])):
            cw = f'{w} card {i}'
            if c.get('grade') not in ('thabit', 'sira'):
                e(f'{cw}: grade must be thabit or sira')
            if not c.get('title') or not c.get('text'):
                e(f'{cw}: missing title/text')
            if len(c.get('text', '')) > 700:
                e(f'{cw}: text over 700 chars')
            if 'by' not in c:
                e(f'{cw}: missing by')
            refs(cw, c.get('refs'))
        for i, h in enumerate(ev.get('hadith', [])):
            hw = f'{w} hadith {i}'
            src = norm(refs(hw, h.get('refs')))
            q = norm(h.get('text', ''))
            if not q or ' '.join(q) not in ' '.join(src):
                e(f'{hw}: text is not word-for-word in the cited paragraphs')
            if not h.get('by') or not h.get('grade'):
                e(f'{hw}: missing by/grade')
        for i, v in enumerate(ev.get('verses', [])):
            vw = f'{w} verse {i}'
            s, a, b = v.get('sura'), v.get('from'), v.get('to')
            if s not in AYAHS or not (isinstance(a, int) and isinstance(b, int) and 1 <= a <= b <= AYAHS[s]):
                e(f'{vw}: bad range {s}:{a}-{b}')
            elif b - a > 20:
                e(f'{vw}: range over 20 ayahs')
        for i, f in enumerate(ev.get('facts', [])):
            fw = f'{w} fact {i}'
            if not f.get('label') or not f.get('value') or f.get('grade') not in ('thabit', 'sira'):
                e(f'{fw}: needs label, value, grade')
            refs(fw, f.get('refs'))
        for n in ev.get('people', []):
            if n not in all_people:
                e(f'{w}: person "{n}" has no bio in any people map')
        blob = json.dumps(ev, ensure_ascii=False)
        if re.search(r'(رقم|حديث)\s*[0-9٠-٩]+', blob):
            e(f'{w}: looks like a hadith number')
    for n, p in d.get('people', {}).items():
        pw = f'person {n}'
        if not p.get('role') or not p.get('text') or p.get('grade') not in ('thabit', 'sira'):
            e(f'{pw}: needs role, text, grade')
        if len(p.get('text', '')) > 400:
            e(f'{pw}: text over 400 chars')
        refs(pw, p.get('refs'))


def main():
    paths = [f'out/{s}.json' for s in sys.argv[1:]] or sorted(glob.glob('out/*.json'))
    people = {}
    for f in glob.glob('out/*.json'):
        try:
            people |= json.load(open(f)).get('people', {})
        except Exception:
            pass
    errs = []
    for p in paths:
        check(p, people, errs)
    print('\n'.join(errs) or f'OK ({len(paths)} files)')
    sys.exit(1 if errs else 0)


if __name__ == '__main__':
    main()
