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
    if r.get('t') == 'sfinal': rows[k]['shrunk'] = r['cmd2']; rows[k]['shrunk_sz'] = r.get('sz'); rows[k]['shrunk_len'] = r.get('len'); rows[k]['shrunk_atoms'] = r.get('na')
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
def nums(cmd):
    # every scope number in a command as Alloy prints it; a command with no `for` has the default 3
    if not cmd: return []
    if ' for ' not in cmd: return [3]
    tail = cmd.split(' for ', 1)[1].split(' expect ')[0]
    out = []
    for part in re.split(r',| but ', tail):
        m = re.match(r'\s*(exactly\s+)?(\d+)(\.\.(\d+))?\s*(\S+)?', part)
        if m and (m.group(5) or '').lower() not in ('int', 'seq', 'steps'): out.append(int(m.group(4) or m.group(2)))
    return out
print('## checks that fail at their authored scope, shrunk')
ha = collections.Counter(); hs = collections.Counter(); hn = collections.Counter(); nfail = 0
for r in R:
    if r['check'] and r['auth'] == 1:
        nfail += 1
        a = max(nums(r['cmd']) or [0]); sh = max(nums(r.get('shrunk')) or [0]) if r.get('shrunk') else None
        r['authored_max'] = a; r['shrunk_max'] = sh
        ha[a] += 1; hs[sh] += 1; hn[r.get('shrunk_atoms')] += 1
        print(f"- {r['file']} :: {r['cmd']}\n      -> {r.get('shrunk', '(shrink incomplete)')}   top-level atoms in the instance found: {r.get('shrunk_atoms')}{'  (incomplete)' if r.get('shrink_incomplete') else ''}")
print('failing checks:', nfail)
print('largest atom-scope number in the authored command:', sorted(ha.items(), key=lambda x: (x[0] is None, x[0])))
print('largest atom-scope number after shrinking:        ', sorted(hs.items(), key=lambda x: (x[0] is None, x[0] or 0)))
with open(f'{BASE}/runs/b-table.jsonl', 'w') as f:
    for r in rows.values(): f.write(json.dumps(r) + '\n')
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
