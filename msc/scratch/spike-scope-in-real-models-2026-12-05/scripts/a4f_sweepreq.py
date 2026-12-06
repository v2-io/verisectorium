#!/usr/bin/env python3
"""From pass-1 key output, group submissions into distinct errors and build
pass-2 sweep requests (one representative file per distinct key).

usage: a4f_sweepreq.py STEM NMAX KSPEC [VEC]
Writes runs/raw/a4f-groups-STEM.json  (key -> representative, members, recorded sat counts)
       runs/raw/a4f-sweep-STEM.tsv
Only commands that are the root's own (secret) check commands are kept.
"""
import json, sys, os, re, collections
BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
stem, nmax, kspec = sys.argv[1], sys.argv[2], sys.argv[3]
vec = sys.argv[4] if len(sys.argv) > 4 else '1'
root = open(f'{BASE}/data/a4f-models/{stem}/_root.als').read()
root_checks = set(re.findall(r'^\s*check\s+(\w+)', root, re.M))
keyof = {}
meta = {}
for l in open(f'{BASE}/runs/raw/a4f-key-{stem}.jsonl'):
    r = json.loads(l)
    if 'key' in r:
        keyof[(r['file'], r['i'])] = (r['label'], r['key'])
        meta[(r['label'], r['key'])] = {k: r[k] for k in ('cmd', 'overall', 'bw', 'minp', 'maxp', 'nscopes', 'var')}
groups = collections.OrderedDict()
skipped = collections.Counter()
for l in open(f'{BASE}/data/a4f-index/{stem}.jsonl'):
    r = json.loads(l)
    if r['sat'] not in (0, 1):
        skipped['error entry'] += 1; continue
    k = keyof.get((r['file'], r['cmd_i']))
    if k is None:
        skipped['no key (parse error under Alloy 6.2)'] += 1; continue
    if k[0] not in root_checks:
        skipped['not a root check'] += 1; continue
    if r['cmd_n'] != k[0]:
        skipped['label mismatch'] += 1; continue
    if not r.get('cmd_c'):
        # a student's own `run` command that happens to carry a hidden check's name (found by the cross-model
        # audit of 2026-12-06; 22 such rows were in the first tables and are dropped by a4f_collect.py)
        skipped['a run command named like a hidden check'] += 1; continue
    g = groups.setdefault(k[0] + '|' + k[1], {'label': k[0], 'key': k[1], 'file': r['file'], 'i': r['cmd_i'],
                                             'n': 0, 'rec_sat': [0, 0], 'meta': meta[k]})
    g['n'] += 1
    g['rec_sat'][r['sat']] += 1
json.dump(groups, open(f'{BASE}/runs/raw/a4f-groups-{stem}.json', 'w'))
with open(f'{BASE}/runs/raw/a4f-sweep-{stem}.tsv', 'w') as f:
    for g in groups.values():
        f.write(f"sweep\t{g['file']}\t{g['i']}\t0\t{nmax}\t{kspec}\t{vec}\n")
mixed = sum(1 for g in groups.values() if g['rec_sat'][0] and g['rec_sat'][1])
print(stem, 'groups', len(groups), 'entries', sum(g['n'] for g in groups.values()), 'skipped', dict(skipped),
      'groups with mixed recorded sat', mixed)
