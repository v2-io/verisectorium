#!/usr/bin/env python3
"""Per exercise: the scope its author wrote against the scope its wrong answers needed, and whether any accepted
answer escaped. Rewritten after the independent read (de-novo-feedback-1.md, finding 4):
  - an exercise is (challenge, label); its authored scope is the scope of the root model's hidden check
    (the first version keyed on each row's own command text, which split a few exercises in two);
  - only the 19 static challenges, and only exercises whose hidden check has a single uniform scope or the default;
  - rows in which the student changed the model's declarations are left out (runs/raw/a4f-altered.json);
  - an escape is an accepted row with a counterexample at a larger scope.
"At the edge" = some caught wrong answer needed the whole authored scope."""
import json, glob, os, re, collections, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from rawio import records
BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
names = json.load(open(f'{BASE}/data/a4f/names.json'))
TEMPORAL = set(open(f'{BASE}/runs/raw/temporal-stems.txt').read().split())
altered = json.load(open(f'{BASE}/runs/raw/a4f-altered.json'))
auth = {}
for r in records(f'{BASE}/runs/raw/a4f-floors.jsonl'):
    if r['file'].endswith('_true.als') and r.get('t') == 'u2' and r.get('n') == 0: pass
# authored scope of each hidden check, from the root model's own command text
for d in glob.glob(f'{BASE}/data/a4f-models/*/'):
    stem = os.path.basename(d.rstrip('/'))
    root = re.sub(r'/\*.*?\*/', ' ', open(d + '_root.als').read(), flags=re.S)
    for m in re.finditer(r'^\s*check\s+(\w+)\s*(\{)?', root, re.M):
        i = m.end()
        if m.group(2):
            depth = 1
            while i < len(root) and depth:
                depth += root[i] == '{'; depth -= root[i] == '}'; i += 1
        tail = root[i:root.find('\n', i) if root.find('\n', i) >= 0 else len(root)]
        tail = re.sub(r'//.*|--.*', '', tail).strip()
        mm = re.match(r'for\s+(\d+)\s*$', tail)
        auth[(stem, m.group(1))] = int(mm.group(1)) if mm else (3 if not tail.startswith('for') else None)
ex = collections.defaultdict(lambda: {'caught': collections.Counter(), 'esc': 0})
for f in sorted(glob.glob(f'{BASE}/runs/a4f-table-*.jsonl')):
    for l in open(f):
        r = json.loads(l)
        if r['stem'] in TEMPORAL or altered.get(r['stem'] + '|' + r['label'] + '|' + r['key']): continue
        a = auth.get((r['stem'], r['label']))
        if a is None: continue
        e = ex[(names[r['stem']], r['label'], a)]
        if r['rec'] == 1 and r['minN'] is not None: e['caught'][r['minN']] += 1
        if r['rec'] == 0 and r['minN'] is not None: e['esc'] += 1
t = collections.Counter()
for (ch, lab, a), e in ex.items():
    if not e['caught']: continue
    edge = max(e['caught']) >= a
    t[(a, edge, e['esc'] > 0)] += 1
print('static exercises with a single authored scope and at least one caught wrong answer:', sum(t.values()))
print('authored scope | at the edge: exercises, with an escape | not at the edge: exercises, with an escape')
tot = collections.Counter()
for a in sorted(set(k[0] for k in t)):
    e1 = t[(a, True, True)]; e0 = t[(a, True, False)]; n1 = t[(a, False, True)]; n0 = t[(a, False, False)]
    print(f'   for {a}        | {e1 + e0:3d}, {e1:2d}                          | {n1 + n0:3d}, {n1:2d}')
    tot['edge'] += e1 + e0; tot['edge_esc'] += e1; tot['not'] += n1 + n0; tot['not_esc'] += n1
print(f"   all          | {tot['edge']:3d}, {tot['edge_esc']:2d}                          | {tot['not']:3d}, {tot['not_esc']:2d}")
