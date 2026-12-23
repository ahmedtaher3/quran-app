# prophets/check.py on this folder, plus what only the companions need: no
# fitna, and no "thabit" without the author's own verdict in the cited text.
# Usage: python3 check.py [stage ...]
import json, os, re, subprocess, sys, glob
HERE = os.path.dirname(os.path.abspath(__file__))
os.chdir(HERE)
code = subprocess.run([sys.executable, '../prophets/check.py', *sys.argv[1:]],
                      env=os.environ | {'BOOK_DIR': HERE}).returncode
FITNA = r'صفين|صفّين|وقعة الجمل|يوم الجمل|معركة الجمل|موقعة الجمل|الفئة الباغية|التحكيم|أهل الشام على|كربلاء|سقيفة|السقيفة|فدك|مالك بن نويرة|ابن سبأ'
VERDICT = r'متفق عليه|متفق على|البخاري|مسلم|الصحيح|صحيح|صحح|حسن|جيد|قال تعالى|قال الله|قوله تعالى|بقوله|فأنزل الله|نزلت|أنزل الله|[{﴿]|متواتر|إسناده قوي|ثابت|ثبت|رواته ثقات|رجاله ثقات|البخارى|الشيخان|أخرجاه'
RAW = {os.path.basename(f)[:-5]: json.load(open(f))['paras'] for f in glob.glob('raw/*.json')}
bad = 0
for f in [f'out/{s}.json' for s in sys.argv[1:]] or sorted(glob.glob('out/*.json')):
    d = json.load(open(f)); sid = d['id']
    if not 1 <= len(d['events']) <= 7: print(sid, 'events', len(d['events'])); bad = 1
    for m in set(re.findall(FITNA, json.dumps(d, ensure_ascii=False))): print(f'{sid}: fitna word "{m}"'); bad = 1
    items = [(e['id'], x) for e in d['events'] for k in ('cards', 'facts') for x in e.get(k, [])] + [(n, p) for n, p in d.get('people', {}).items()]
    items += [(e['id'], x | {'grade': 'thabit'}) for e in d['events'] for x in e.get('hadith', [])]
    for w, x in items:
        src = ' '.join(RAW.get(r['ch'], {}).get(str(p), '') for r in x.get('refs', []) for p in r['p'])
        if x.get('grade') == 'thabit' and not re.search(VERDICT, re.sub(r'[ً-ْ]', '', src)):
            print(f'{sid}: {w} "{(x.get("title") or x.get("label") or x.get("text", ""))[:40]}": thabit, but no verdict or verse in the cited text'); bad = 1
sys.exit(code or bad)
