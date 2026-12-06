#!/usr/bin/env python3
"""Population D: one-token mutants of expert/benchmark models against the checks that pass at their authored scope.
Reads runs/raw/d-manifest.jsonl, d-run.jsonl, b-raise.jsonl. Writes runs/d-table.jsonl, prints a summary.

For a (mutant, check) pair, d is the shift applied to every atom scope of the authored command (overall and
per-signature; Int and steps untouched): d = 0 is the authored scope. "Killed at d" = the check finds a counterexample."""
import json, os, sys, collections
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from rawio import records
BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
rel = lambda f: os.path.relpath(f, f'{BASE}/data/b6')
man = {}
for l in open(f'{BASE}/runs/raw/d-manifest.jsonl'):
    m = json.loads(l); man[m['mutant']] = m
# original checks that themselves fail when raised: their mutants cannot be scored above d = 0
orig_fail = collections.defaultdict(dict)
p = f'{BASE}/runs/raw/b-raise.jsonl'
if os.path.exists(p):
    for r in records(p):
        if r.get('t') == 'r' and r.get('what') == 'a' and r.get('sat') == 1:
            orig_fail[(r['file'], r['i'])][r['d']] = 1
pairs = collections.defaultdict(lambda: {'r': {}, 'p': None, 'err': None, 'timeout': False})
import itertools, glob
for r in itertools.chain.from_iterable(records(p) for p in sorted(glob.glob(f'{BASE}/runs/raw/d-run*.jsonl'))):
    if 'timeout' in r or 'died' in r:
        a = r['req'].split('\t'); pairs[(a[1], int(a[2]))]['timeout'] = True; continue
    k = (r['file'], r['i'])
    if 'parse_error' in r: pairs[k]['err'] = r['parse_error'][:120]; continue
    if r.get('t') == 'r': pairs[k]['r'][r['d']] = r.get('sat', 'E'); pairs[k].setdefault('cmd', {})[r['d']] = r.get('cmd2')
    elif r.get('t') == 'p': pairs[k]['p'] = r.get('sat', 'E')
rows = []
for (mf, j), x in pairs.items():
    m = man.get(mf)
    if not m: continue
    sat = sorted(d for d, v in x['r'].items() if v == 1)
    row = {'orig': rel(m['orig']), 'mutant': os.path.basename(mf), 'j': j, 'line': m['line'], 'from': m['from'], 'to': m['to'], 'ctx': m['ctx'],
           'invalid': bool(x['err']) or all(v == 'E' for v in x['r'].values()) and bool(x['r']), 'r': {str(d): v for d, v in sorted(x['r'].items())},
           'facts_sat_at_authored': x['p'], 'min_d': sat[0] if sat else None, 'timeout': x['timeout'],
           'authored': (x.get('cmd') or {}).get(0), 'orig_fails_above': sorted(orig_fail.get((m['orig'], j), {}))}
    rows.append(row)
with open(f'{BASE}/runs/d-table.jsonl', 'w') as f:
    for r in rows: f.write(json.dumps(r) + '\n')
valid = [r for r in rows if not r['invalid']]
print('pairs (mutant, check):', len(rows), ' of which the mutant does not compile:', len(rows) - len(valid))
bym = collections.defaultdict(list)
for r in valid: bym[(r['orig'], r['mutant'])].append(r)
print('compiling mutants:', len(bym), ' from', len(set(k[0] for k in bym)), 'files')
# per pair
h = collections.Counter()
for r in valid:
    if r['orig_fails_above']: h['(check fails on the unmutated model when raised: not scored)'] += 1; continue
    md = r['min_d']
    if md is None:
        if r['timeout'] and len(r['r']) < 6: h['unknown (timeout)'] += 1
        elif r['facts_sat_at_authored'] == 0: h['never, and the mutant has no instance at the authored scope'] += 1
        else: h['never within -3..+2'] += 1
    else: h[f'd = {md:+d}'] += 1
print('per (mutant, check) pair, smallest shift at which the check fails:')
for k in ['d = -3', 'd = -2', 'd = -1', 'd = +0', 'd = +1', 'd = +2', 'never within -3..+2', 'never, and the mutant has no instance at the authored scope', 'unknown (timeout)', '(check fails on the unmutated model when raised: not scored)']:
    print(f'   {k:65s} {h.get(k, 0)}')
killed = sum(h.get(f'd = {d:+d}', 0) for d in (-3, -2, -1, 0, 1, 2))
late = h.get('d = +1', 0) + h.get('d = +2', 0)
print(f'   of {killed} pairs killed somewhere in the window, {late} ({late/killed:.3%}) are killed only above the authored scope' if killed else '')
# per mutant: best check
hm = collections.Counter(); late_m = []
for k, rs in bym.items():
    rs = [r for r in rs if not r['orig_fails_above']]
    if not rs: continue
    mds = [r['min_d'] for r in rs if r['min_d'] is not None]
    if mds:
        b = min(mds); hm[f'd = {b:+d}'] += 1
        if b > 0: late_m.append((k, rs))
    elif all(r['facts_sat_at_authored'] == 0 for r in rs): hm['never; no instance at the authored scope'] += 1
    elif any(r['timeout'] for r in rs): hm['unknown (timeout)'] += 1
    else: hm['never within -3..+2'] += 1
print('per mutant, taking its most sensitive check:')
for k, v in sorted(hm.items()): print(f'   {k:50s} {v}')
print('mutants first caught above the authored scope:')
for k, rs in late_m:
    r = min((x for x in rs if x['min_d'] is not None), key=lambda x: x['min_d'])
    print(f"   {k[0]} line {r['line']}: {r['from']!r} -> {r['to']!r} | {r['ctx'][:80]} | {r['authored']} | d = +{r['min_d']}")
