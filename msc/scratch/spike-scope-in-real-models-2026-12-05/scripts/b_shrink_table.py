#!/usr/bin/env python3
"""Failing checks in the expert/benchmark models: authored scope against the shrunk scope, split into
signatures that stand for time (by name: Time, State, Event, Tick, Step, and names ending in State) and the rest.
Files with identical text (the book models appear in two of the sources) are counted once.
Writes runs/b-failing-checks.md."""
import json, os, re, hashlib, collections
BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TIME = re.compile(r'^(Time|State|Event|Tick|Step|\w*State|\w*Time)$')
def parse(cmd):
    """-> (overall or None, {sig: n}, int bitwidth or None)"""
    if not cmd or ' for ' not in cmd: return (3, {}, None)
    tail = cmd.split(' for ', 1)[1].split(' expect ')[0]
    overall = None; per = {}; bw = None
    for k, part in enumerate(re.split(r',| but ', tail)):
        m = re.match(r'\s*(exactly\s+)?(\d+)(\.\.(\d+))?\s*(\S+)?\s*$', part)
        if not m: continue
        n = int(m.group(4) or m.group(2)); name = m.group(5)
        if name is None: overall = n
        elif name.lower() == 'int': bw = n
        elif name.lower() in ('seq', 'steps'): pass
        else: per[name.split('/')[-1]] = n
    return (overall, per, bw)
def split(cmd):
    o, per, bw = parse(cmd)
    t = [n for s, n in per.items() if TIME.match(s)]
    x = [n for s, n in per.items() if not TIME.match(s)]
    return (max(t) if t else None, max(x + ([o] if o is not None else [])) if (x or o is not None) else None, o, bw)
R = [json.loads(l) for l in open(f'{BASE}/runs/b-table.jsonl')]
seen = set(); rows = []
for r in R:
    if not (r['check'] and r['auth'] == 1): continue
    txt = open(f"{BASE}/data/b6/{r['file']}").read()
    key = (hashlib.md5(re.sub(r'\s+', ' ', txt).encode()).hexdigest(), r['cmd'])
    if key in seen: continue
    seen.add(key); rows.append(r)
out = ['# Checks that fail at their authored scope in the expert and benchmark models, shrunk', '',
       f'*{len(rows)} failing checks after counting identical files once. Shrinking lowers one scope number at a time (the overall number, then each per-signature number in written order) while the check still fails, and repeats until nothing lowers; the result is a local minimum, not proved global. "time" is the largest scope of a signature that stands for time or state by its name; "other" is the largest remaining atom scope, including the overall number when it is still in the command. Built by `scripts/b_shrink_table.py` from `runs/b-table.jsonl`.*', '',
       '| model | check | authored | shrunk | time: authored → shrunk | other: authored → shrunk | atoms |', '|---|---|---|---|---|---|---|']
ht = collections.Counter(); hx = collections.Counter(); hm = collections.Counter(); inc = 0
for r in sorted(rows, key=lambda r: r['file']):
    if not r.get('shrunk'): inc += 1; continue
    ta, xa, oa, _ = split(r['cmd']); ts, xs, os_, _ = split(r['shrunk'])
    ht[ts] += 1; hx[xs] += 1; hm[max(ts or 0, xs or 0)] += 1
    short = '/'.join(r['file'].split('/')[-2:])
    out.append(f"| {short} | {r['label']} | {r['cmd'].split(' for ', 1)[1] if ' for ' in r['cmd'] else 'default'} | {r['shrunk'].split(' for ', 1)[1] if ' for ' in r['shrunk'] else 'default'} | {ta if ta is not None else '-'} → {ts if ts is not None else '-'} | {xa} → {xs} | {r.get('shrunk_atoms')} |")
out += ['', f'Shrink did not finish within its time limit for {inc} further checks.', '',
        'Largest "other" scope after shrinking: ' + ', '.join(f'{k}: {v}' for k, v in sorted(hx.items(), key=lambda x: (x[0] is None, x[0] or 0))),
        '', 'Largest "time" scope after shrinking (- = the check names no time signature): ' + ', '.join(f"{'-' if k is None else k}: {v}" for k, v in sorted(ht.items(), key=lambda x: (x[0] is None, x[0] or 0))),
        '', 'Largest scope number of either kind after shrinking: ' + ', '.join(f'{k}: {v}' for k, v in sorted(hm.items()))]
open(f'{BASE}/runs/b-failing-checks.md', 'w').write('\n'.join(out) + '\n')
print('\n'.join(out[-6:])); print(len(rows), 'rows')
