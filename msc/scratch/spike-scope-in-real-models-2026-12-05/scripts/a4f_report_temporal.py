#!/usr/bin/env python3
"""Summarize the temporal challenges: tables whose u keys are "n,k" (n = uniform atom scope, k = max steps)."""
import json, sys, os, collections
BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
names = json.load(open(f'{BASE}/data/a4f/names.json'))
for stem in sys.argv[1:]:
    rows = [json.loads(l) for l in open(f'{BASE}/runs/a4f-table-{stem}.jsonl')]
    print('==', names.get(stem, stem), len(rows), 'rows;', sum(r['orig'] == r['rec'] for r in rows), 'reproduce the recorded verdict')
    hk = collections.Counter(); hn = collections.Counter(); hnk = collections.Counter(); esc = []; none = 0
    perlab = collections.defaultdict(collections.Counter)
    for r in rows:
        sat = [tuple(map(int, k.split(','))) for k, v in r['u'].items() if v == 1]
        if not sat:
            if r['rec'] == 1: none += 1
            continue
        mk = min(k for n, k in sat); mn = min(n for n, k in sat)
        r['minK'] = mk; r['minN2'] = mn
        if r['rec'] == 1:
            hk[mk] += 1; hn[mn] += 1; hnk[(mn, mk)] += 1; perlab[r['label']][mk] += 1
        else:
            esc.append((r['label'], mn, mk, r['file']))
    tot = sum(hk.values())
    print(' recorded wrong with a counterexample in the grid:', tot, '; recorded wrong with none:', none)
    cum = 0
    print(' smallest number of steps (any n <= 4):')
    for k in sorted(hk):
        cum += hk[k]; print(f'    k = {k:2d}: {hk[k]:5d}  cumulative {cum/tot:.4f}')
    cum = 0
    print(' smallest atom scope (any k <= 12):')
    for n in sorted(hn):
        cum += hn[n]; print(f'    n = {n}: {hn[n]:5d}  cumulative {cum/tot:.4f}')
    print(' exercises whose rows need the most steps:')
    for lab, c in sorted(perlab.items(), key=lambda x: -max(x[1])):
        if max(c) >= 4: print('   ', lab, dict(sorted(c.items())))
    print(' accepted rows with a counterexample somewhere in the grid:', len(esc))
    for e in esc[:20]: print('    ', e[0], 'min n', e[1], 'min k', e[2], os.path.basename(e[3]))
    inc = sum(1 for r in rows if r['incomplete'])
    print(' rows with a timed-out request:', inc)
