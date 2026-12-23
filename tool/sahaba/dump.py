# Prints every item of a stage beside the paragraphs it cites, for review.
# Usage: python3 dump.py stage ...
import json, sys
for sid in sys.argv[1:]:
    d = json.load(open(f'out/{sid}.json')); raw = {}
    def src(rs):
        for r in rs:
            t = raw.setdefault(r['ch'], json.load(open(f"raw/{r['ch']}.json"))['paras'])
            for p in r['p']: yield f"    [{r['ch']}#{p}] {t[str(p)]}"
    print(f"\n######## {sid} | {d['title']} | {d['years']}")
    for e in d['events']:
        print(f"\n=== {e['id']} | {e['title']} | {e['summary']} | {e.get('place', '')} | verses {e.get('verses', [])}")
        for k in ('cards', 'hadith', 'facts'):
            for x in e.get(k, []):
                print(f"\n- {k} [{x['grade']}] {x.get('title') or x.get('label', '')}: {x.get('text') or x.get('value')} || by: {x.get('by')} || khilaf: {x.get('khilaf')}", *src(x['refs']), sep='\n')
    for n, p in d.get('people', {}).items():
        print(f"\n- person [{p['grade']}] {n} ({p['role']}): {p['text']}", *src(p['refs']), sep='\n')
