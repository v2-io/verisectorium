#!/usr/bin/env python3
"""Score hypothesis H1: does max(m_true, m_false) of an exercise predict the scope its wrong answers need?
Only rows with a regime-u counterexample are used (integer-using rows need the wide-bitwidth phase)."""
import json, glob, os, collections
BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
names = json.load(open(f'{BASE}/data/a4f/names.json'))
fl = json.load(open(f'{BASE}/runs/a4f-floors.json'))
TEMPORAL = set(open(f'{BASE}/runs/raw/temporal-stems.txt').read().split())
ex = collections.Counter(); exs = collections.Counter(); per = collections.defaultdict(collections.Counter); ex_static = collections.Counter()
dirn = collections.Counter(); nofloor = 0
for f in sorted(glob.glob(f'{BASE}/runs/a4f-table-*.jsonl')):
    for l in open(f):
        r = json.loads(l)
        if r['minN'] is None: continue
        v = fl.get(r['stem'] + '|' + r['label'])
        if not v or v['m_true'] is None or v['m_false'] is None: nofloor += 1; continue
        floor = max(v['m_true'], v['m_false'])
        e = r['minN'] - floor
        ex[e] += 1; exs[e] += r['n_entries']
        if r['stem'] not in TEMPORAL: ex_static[e] += 1
        per[(names[r['stem']], r['label'], v['m_true'], v['m_false'])][e] += 1
n = sum(ex.values())
print('rows with a counterexample and known floors:', n, ' (no floor:', nofloor, ')')
print('excess = minN - max(m_true, m_false), by distinct row:')
cum = 0
for e in sorted(ex):
    cum += ex[e]; print(f'   {e:+d}: {ex[e]:6d}  cumulative {cum/n:.4f}')
ns = sum(ex_static.values()); cum = 0
print('the same for the 19 static challenges only:', ns, 'rows')
for e in sorted(ex_static):
    cum += ex_static[e]; print(f'   {e:+d}: {ex_static[e]:6d}  cumulative {cum/ns:.4f}')
worst = collections.Counter(max(c) for c in per.values())
print('exercises by their largest excess:', dict(sorted(worst.items())), ' of', len(per))
print('exercises with largest excess >= 2:')
for k, c in sorted(per.items()):
    if max(c) >= 2: print('  ', k, dict(sorted(c.items())))
