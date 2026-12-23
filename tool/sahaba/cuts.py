# Applies cuts/*.json (see CUTS.md) to a paragraph; run directly to list them.
import glob, json, os
HERE = os.path.dirname(os.path.abspath(__file__))


def load():
    all_ = {}
    for f in sorted(glob.glob(f'{HERE}/cuts/*.json')):
        for k, v in json.load(open(f)).items():
            all_.setdefault(k, []).extend(c for c in v if c not in all_.get(k, []))
    return all_


def apply(key, text, cuts):
    spans = []
    for a, b in cuts.get(key, []):
        assert text.count(a) == 1, f'{key}: start not found once: {a}'
        i = text.index(a)
        j = text.find(b, i)
        assert j >= 0, f'{key}: end not found after start: {b}'
        spans.append((i, j + len(b)))
    out, at = [], 0
    for i, j in sorted(spans):
        if i > at or not out:
            out.append(text[at:i].strip())
        at = max(at, j)
    out.append(text[at:].strip())
    return ' […] '.join(out).strip() if spans else text


if __name__ == '__main__':
    cuts = load()
    for k in cuts:
        ch, p = k.split('#')
        t = json.load(open(f'{HERE}/raw/{ch}.json'))['paras'][p]
        print(f'[{k}] LEFT: {apply(k, t, cuts)}')
        for a, b in cuts[k]:
            i = t.index(a)
            print('   CUT:', t[i:t.find(b, i) + len(b)])
    # cuts overlapping, touching and whole-paragraph
    t = 'a b c d e'
    assert apply('x', t, {'x': [['b', 'c'], ['c', 'd']]}) == 'a […] e'
    assert apply('x', t, {}) == t
