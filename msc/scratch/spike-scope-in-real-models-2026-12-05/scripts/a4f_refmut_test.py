#!/usr/bin/env python3
"""Does a scope computed from the reference alone predict the scope student errors need?
For each exercise, `cmut` = the largest smallest-scope over one-token mutants of the reference predicate that the
hidden check can tell from the reference at some scope 0..6 (scripts/a4f_refmut.py). Compared, on the static sets
and on rows that keep the exercise's declarations, with constants and with max(m_true, m_false).
Writes runs/a4f-refmut.json (per exercise) and prints the comparison (runs/a4f-refmut-test.txt via reports.sh)."""
import json, glob, os, sys, collections, re
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from rawio import records
BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
names = json.load(open(f'{BASE}/data/a4f/names.json'))
TEMPORAL = set(open(f'{BASE}/runs/raw/temporal-stems.txt').read().split())
altered = json.load(open(f'{BASE}/runs/raw/a4f-altered.json'))
fl = json.load(open(f'{BASE}/runs/a4f-floors.json'))
man = {}
for l in open(f'{BASE}/runs/raw/a4f-refmut-manifest.jsonl'):
    m = json.loads(l); man[m['file']] = m
res = collections.defaultdict(dict)
for r in records(f'{BASE}/runs/raw/a4f-refmut.jsonl'):
    if r.get('t') == 'u2' and 'sat' in r: res[r['file']][r['n']] = r['sat']
per = collections.defaultdict(list)
for f, d in res.items():
    m = man.get(f)
    if not m: continue
    sat = [n for n, s in d.items() if s == 1]
    per[m['stem'] + '|' + m['label']].append(min(sat) if sat else None)
out = {}
for k, v in per.items():
    killed = [x for x in v if x is not None]
    out[k] = {'mutants': len(v), 'distinguishable': len(killed), 'cmut': max(killed) if killed else None,
              'hist': dict(sorted(collections.Counter(killed).items()))}
json.dump(out, open(f'{BASE}/runs/a4f-refmut.json', 'w'), indent=0)
print(f'exercises with reference mutants: {len(out)}; mutants: {sum(v["mutants"] for v in out.values())}; '
      f'distinguishable from the reference at some scope 0..6: {sum(v["distinguishable"] for v in out.values())}')
print('cmut over exercises:', dict(sorted(collections.Counter(v['cmut'] for v in out.values()).items(), key=str)))
# authored scope per exercise
auth = {}
for d in glob.glob(f'{BASE}/data/a4f-models/*/'):
    stem = os.path.basename(d.rstrip('/'))
    root = re.sub(r'/\*.*?\*/', ' ', open(d + '_root.als').read(), flags=re.S)
    for m in re.finditer(r'^\s*check\s+(\w+)\s*(\{)?', root, re.M):
        i = m.end()
        if m.group(2):
            depth = 1
            while i < len(root) and depth:
                depth += root[i] == '{'; depth -= root[i] == '}'; i += 1
        e = root.find('\n', i); tail = re.sub(r'//.*|--.*', '', root[i:e if e >= 0 else len(root)]).strip()
        mm = re.match(r'for\s+(\d+)\s*$', tail)
        auth[stem + '|' + m.group(1)] = int(mm.group(1)) if mm else (3 if not tail.startswith('for') else None)
rows = []; escapes = collections.defaultdict(int)
for f in sorted(glob.glob(f'{BASE}/runs/a4f-table-*.jsonl')):
    for l in open(f):
        r = json.loads(l)
        k = r['stem'] + '|' + r['label']
        if r['stem'] in TEMPORAL or r['minN'] is None or altered.get(k + '|' + r['key']): continue
        v = fl.get(k); c = out.get(k)
        if not v or v['m_true'] is None or v['m_false'] is None or not c or c['cmut'] is None: continue
        rows.append((r['minN'], max(v['m_true'], v['m_false']), c['cmut'], k, r['rec']))
        if r['rec'] == 0: escapes[k] += 1
n = len(rows)
print(f'static rows with a counterexample, unaltered declarations, in exercises with both numbers: {n}')
def score(name, pred):
    cover = sum(1 for r in rows if r[0] <= pred(r)); exact = sum(1 for r in rows if r[0] == pred(r))
    waste = sum(max(0, pred(r) - r[0]) for r in rows) / n
    print(f'   {name:38s} covers {cover / n:7.2%}   exact {exact / n:7.2%}   mean scope wasted {waste:.2f}')
print('a predictor "covers" a row when the row needs no more than the predicted scope:')
for c in (1, 2, 3, 4): score(f'constant {c}', lambda r, c=c: c)
score('max(m_true, m_false)', lambda r: r[1])
score('max(m_true, m_false) + 1', lambda r: r[1] + 1)
score('cmut (reference mutants)', lambda r: r[2])
score('cmut + 1', lambda r: r[2] + 1)
print('the exercises that leaked (an accepted answer has a counterexample above the authored scope):')
print('   exercise | authored | cmut | reference mutants by smallest scope | escapes')
warn = 0; tot = 0
for k, ne in sorted(escapes.items()):
    a = auth.get(k); c = out[k]
    tot += 1; warn += (a is not None and c['cmut'] > a)
    print(f"   {names[k.split('|')[0]]} {k.split('|')[1]} | {a} | {c['cmut']} | {c['hist']} | {ne}")
print(f'   in {warn} of {tot} a reference mutant needs more than the authored scope')
# how often would "cmut > authored" fire on exercises that did not leak?
fire = 0; quiet = 0
for k, c in out.items():
    if k.split('|')[0] in TEMPORAL or k in escapes or c['cmut'] is None: continue
    a = auth.get(k)
    if a is None: continue
    if c['cmut'] > a: fire += 1
    else: quiet += 1
print(f'exercises with no escape found: a reference mutant needs more than the authored scope in {fire}, not in {quiet}')
