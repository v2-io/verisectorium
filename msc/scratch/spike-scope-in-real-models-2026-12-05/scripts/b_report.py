#!/usr/bin/env python3
"""Report on the expert/benchmark models (population B).
Reads runs/raw/b-list.jsonl, b-auth.jsonl, b-shrink.jsonl, b-raise.jsonl. Writes runs/b-table.jsonl and prints a summary."""
import json, os, collections, re, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from rawio import records
BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
def rd(name):
    p = f'{BASE}/runs/raw/{name}'
    if not os.path.exists(p): return []
    return list(records(p))
rel = lambda f: os.path.relpath(f, f'{BASE}/data/b6')
meta = {(r['file'], r['j']): r for r in rd('b-list.jsonl') if r.get('t') == 'list' and 'j' in r}
rows = {k: {'file': rel(k[0]), 'j': k[1], 'label': m['label'], 'check': m['check'], 'cmd': m['cmd'], 'expects': m['expects'],
            'temporal': m['var'], 'auth': None} for k, m in meta.items()}
for r in rd('b-auth.jsonl'):
    if 'timeout' in r or 'died' in r:
        a = r['req'].split('\t'); rows[(a[1], int(a[2]))]['auth'] = 'timeout'; continue
    k = (r['file'], r['i'])
    if k not in rows: continue
    if 'sat' in r: rows[k]['auth'] = r['sat']; rows[k]['auth_ms'] = r['ms']; rows[k]['auth_sz'] = r.get('sz')
    elif 'error' in r: rows[k]['auth'] = 'error'; rows[k]['err'] = r['error'][:160]
for r in rd('b-shrink.jsonl'):
    if 'timeout' in r or 'died' in r:
        a = r['req'].split('\t'); rows[(a[1], int(a[2]))]['shrink_incomplete'] = True; continue
    k = (r['file'], r['i'])
    if r.get('t') == 'sfinal': rows[k]['shrunk'] = r['cmd2']; rows[k]['shrunk_sz'] = r.get('sz'); rows[k]['shrunk_len'] = r.get('len')
    elif r.get('t') == 's': rows[k].setdefault('shrink_trail', []).append([r.get('dim'), r.get('sat', 'E'), r['cmd2']])
for r in rd('b-raise.jsonl'):
    if 'timeout' in r or 'died' in r:
        a = r['req'].split('\t'); rows[(a[1], int(a[2]))].setdefault('raise_timeout', []).append(a[5]); continue
    k = (r['file'], r['i'])
    if r.get('t') == 'r': rows[k].setdefault('raise', {}).setdefault(r['what'], {})[str(r['d'])] = [r.get('sat', 'E'), r['cmd2'], r.get('ms')]
with open(f'{BASE}/runs/b-table.jsonl', 'w') as f:
    for r in rows.values(): f.write(json.dumps(r) + '\n')
R = list(rows.values())
c = collections.Counter()
for r in R:
    c[('check' if r['check'] else 'run', str(r['auth']))] += 1
print('commands at authored scope:', {f'{k[0]} {k[1]}': v for k, v in sorted(c.items())})
print()
print('## checks that fail at their authored scope, shrunk')
for r in R:
    if r['check'] and r['auth'] == 1:
        tot = sum(v for k, v in (r.get('shrunk_sz') or {}).items() if not k.endswith('/Ord')) if r.get('shrunk_sz') else None
        print(f"- {r['file']} :: {r['cmd']}\n      -> {r.get('shrunk', '(shrink incomplete)')}   atoms in instance: {tot}{'  (incomplete)' if r.get('shrink_incomplete') else ''}")
print()
print('## checks that pass at their authored scope and fail when scopes are raised')
n_raised = 0
for r in R:
    if r['check'] and r['auth'] == 0 and 'raise' in r:
        n_raised += 1
        for what, d in r['raise'].items():
            hits = [(int(k), v) for k, v in d.items() if v[0] == 1]
            if hits:
                k, v = min(hits)
                print(f"- [{what}+{k}] {r['file']} :: {r['cmd']}  ->  {v[1]}")
print('checks raised:', n_raised)
