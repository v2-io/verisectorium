#!/usr/bin/env python3
"""Per exercise: the scope its author wrote against the scope its wrong answers needed.
Only exercises whose hidden check has a single uniform scope (or the default, 3) are compared."""
import json, glob, os, re, collections
BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
names = json.load(open(f'{BASE}/data/a4f/names.json'))
ex = collections.defaultdict(lambda: {'caught': collections.Counter(), 'esc': collections.Counter(), 'acc': 0, 'auth': None})
for f in sorted(glob.glob(f'{BASE}/runs/a4f-table-*.jsonl')):
    for l in open(f):
        r = json.loads(l)
        cmd = r['cmd'] or ''
        m = re.search(r' for (\d+)\s*$', cmd)
        a = int(m.group(1)) if m else (3 if ' for ' not in cmd else None)
        if a is None: continue
        e = ex[(names[r['stem']], r['label'], a)]
        if r['rec'] == 1 and r['minN'] is not None: e['caught'][r['minN']] += 1
        if r['rec'] == 0:
            e['acc'] += 1
            if r['minN'] is not None: e['esc'][r['minN']] += 1
slack = collections.Counter(); tight_esc = collections.Counter()
for k, e in ex.items():
    if not e['caught']: continue
    s = k[2] - max(e['caught'])
    slack[s] += 1
    tight_esc[(s, bool(e['esc']))] += 1
print('exercises with a uniform authored scope and at least one caught wrong answer:', sum(slack.values()))
print('authored scope minus the largest scope any caught wrong answer needed:', dict(sorted(slack.items())))
print('by that slack, how many exercises have an accepted answer that differs at a larger scope (escapes found so far):')
for s in sorted(slack):
    print(f'   slack {s}: {slack[s]} exercises, {tight_esc.get((s, True), 0)} with escapes')
ab = collections.Counter(k[2] for k in ex)
print('authored scopes over exercises:', dict(sorted(ab.items())))
