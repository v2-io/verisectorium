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
# How the unmutated check behaves at each shift. A mutant's result at shift d counts only if the unmutated check
# passes at d: for d > 0 that needs a pass at every shift from 1 to d (runs/raw/b-raise.jsonl), for d < 0 a pass at
# d (runs/raw/b-lower.jsonl). (Before the independent read, a check that failed unmutated when raised was dropped
# entirely, which threw away its valid result at the authored scope.)
orig = collections.defaultdict(dict)
for name in ('b-raise.jsonl', 'b-lower.jsonl'):
    p = f'{BASE}/runs/raw/{name}'
    if os.path.exists(p):
        for r in records(p):
            if r.get('t') == 'r' and r.get('what') == 'a' and 'sat' in r: orig[(r['file'], r['i'])][r['d']] = r['sat']
def valid_shift(key, d):
    o = orig.get(key, {})
    if d == 0: return True
    if d > 0: return all(o.get(k) == 0 for k in range(1, d + 1))
    return o.get(d) == 0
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
    okey = (m['orig'], j)
    scored = {d: v for d, v in x['r'].items() if valid_shift(okey, d)}
    sat = sorted(d for d, v in scored.items() if v == 1)
    row = {'orig': rel(m['orig']), 'mutant': os.path.basename(mf), 'j': j, 'line': m['line'], 'from': m['from'], 'to': m['to'], 'ctx': m['ctx'],
           'invalid': bool(x['err']) or all(v == 'E' for v in x['r'].values()) and bool(x['r']), 'r': {str(d): v for d, v in sorted(x['r'].items())},
           'facts_sat_at_authored': x['p'], 'min_d': sat[0] if sat else None, 'timeout': x['timeout'],
           'authored': (x.get('cmd') or {}).get(0), 'scored_shifts': sorted(scored),
           'complete': len(x['r']) == 6}
    rows.append(row)
with open(f'{BASE}/runs/d-table.jsonl', 'w') as f:
    for r in rows: f.write(json.dumps(r) + '\n')
valid = [r for r in rows if not r['invalid']]
man_by_mutant = collections.defaultdict(set)
for m in man.values():
    for j in m['checks']: man_by_mutant[(rel(m['orig']), os.path.basename(m['mutant']))].add(j)
print('pairs (mutant, check) with results:', len(rows), ' of which the mutant does not compile:', len(rows) - len(valid))
bym = collections.defaultdict(list)
for r in valid: bym[(r['orig'], r['mutant'])].append(r)
full = {k for k, rs in bym.items() if {r['j'] for r in rs} >= man_by_mutant[k] and all(r['complete'] or r['min_d'] is not None for r in rs)}
print('compiling mutants:', len(bym), ' from', len(set(k[0] for k in bym)), 'files;  with every one of their checks run:', len(full))
def classify(rs):
    mds = [r['min_d'] for r in rs if r['min_d'] is not None]
    if mds: return min(mds)
    if all(r['facts_sat_at_authored'] == 0 for r in rs): return 'no instance'
    if any(r['timeout'] and not r['complete'] for r in rs): return 'unknown'
    return 'never'
for label, keys in (('all compiling mutants (smallest shift over the checks that were run)', list(bym)), ('only mutants with every check run', sorted(full))):
    hm = collections.Counter(classify(bym[k]) for k in keys)
    print(label + ':')
    for k in [-3, -2, -1, 0, 1, 2, 'never', 'no instance', 'unknown']:
        nm = {-3: 'caught at -3', -2: 'caught at -2', -1: 'caught at -1', 0: 'caught only at the authored scope', 1: 'first caught at +1', 2: 'first caught at +2',
              'never': 'not caught from -3 to +2 (the mutant has instances)', 'no instance': 'not caught; no instance at the authored scope', 'unknown': 'unknown (time limit)'}[k]
        print(f'   {nm:60s} {hm.get(k, 0)}')
    caught = sum(hm.get(k, 0) for k in (-3, -2, -1, 0, 1, 2)); late = hm.get(1, 0) + hm.get(2, 0)
    if caught: print(f'   caught somewhere: {caught}; only above the authored scope: {late} ({late / caught:.2%})')
print('mutants first caught above the authored scope:')
fam = collections.Counter()
for k in sorted(bym):
    c = classify(bym[k])
    if c in (1, 2):
        r = min((x for x in bym[k] if x['min_d'] is not None), key=lambda x: x['min_d'])
        fam[k[0].split('/')[-1]] += 1
        print(f"   {'[all checks run] ' if k in full else '[partly run]     '}{k[0]} line {r['line']}: {r['from']!r} -> {r['to']!r} | {r['ctx'][:70]} | {r['authored']} | d = +{r['min_d']}")
print('by file name:', dict(fam))
# the edge-of-scope sign, per check: does a check with a mutant caught only AT its scope more often have one caught above?
per = collections.defaultdict(collections.Counter)
for r in valid:
    md = r['min_d']
    per[(r['orig'], r['j'])]['late' if md is not None and md > 0 else 'edge' if md == 0 else 'below' if md is not None else 'none'] += 1
t = collections.Counter()
for k, c in per.items():
    if c['late'] + c['edge'] + c['below'] == 0: continue
    t[(c['edge'] > 0, c['late'] > 0)] += 1
print('checks that caught at least one mutant:', sum(t.values()))
print(f"   with a mutant caught only at the authored scope: {t[(True, True)] + t[(True, False)]}, of which have a late-caught mutant: {t[(True, True)]}")
print(f"   without one: {t[(False, True)] + t[(False, False)]}, of which have a late-caught mutant: {t[(False, True)]}")
