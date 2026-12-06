#!/usr/bin/env python3
"""Summarize runs/a4f-table-*.jsonl.

A row is one distinct (hidden check, text of the predicates it reaches) in one challenge.
rec = what the platform recorded (1 = counterexample found = wrong, 0 = no counterexample = accepted).
minN = smallest uniform `for N` (0..max swept) at which the hidden check has a counterexample, with wrap-around
       allowed and a bitwidth wide enough to count n^3 tuples (regime u). None = none found up to the largest N
       that finished.
minW = the same with the command's own bitwidth (default 4) and wrap-around allowed.
"""
import json, sys, os, glob, collections, re
BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
names = json.load(open(f'{BASE}/data/a4f/names.json'))
files = sorted(glob.glob(f'{BASE}/runs/a4f-table-*.jsonl'))
if len(sys.argv) > 1:
    files = [f'{BASE}/runs/a4f-table-{s}.jsonl' for s in sys.argv[1:]]


def authored_overall(cmd):
    m = re.search(r' for (\d+)\s*$', cmd or '')
    if m: return int(m.group(1))
    if cmd and ' for ' not in cmd: return 3
    return None   # has `but` clauses


def maxn(row):
    ns = [int(k.split(',')[0]) for k, v in row['u'].items() if v in (0, 1)]
    return max(ns) if ns else None


tot = collections.Counter()
tot_w = collections.Counter(); tot_c = collections.Counter(); tot_ce = collections.Counter(); tot_cw = collections.Counter()
print('| challenge | rows | repro | wrong (rec=1): minN 0 / 1 / 2 / 3 / 4 / 5 / 6+ / none | accepted (rec=0) | of which differ at some N ≤ max | only under wrap-around |')
print('|---|---|---|---|---|---|---|')
allrows = []
for f in files:
    stem = os.path.basename(f)[10:-6]
    rows = [json.loads(l) for l in open(f)]
    allrows += rows
    ok = sum(1 for r in rows if r['orig'] == r['rec'])
    wrong = [r for r in rows if r['rec'] == 1]
    acc = [r for r in rows if r['rec'] == 0]
    h = collections.Counter()
    for r in wrong:
        m = r['minN']
        h['none' if m is None else ('6+' if m >= 6 else str(m))] += 1
    esc = [r for r in acc if r['minN'] is not None]
    wesc = [r for r in acc if r['minN'] is None and r['minW'] is not None]
    hs = ' / '.join(str(h.get(k, 0)) for k in ['0', '1', '2', '3', '4', '5', '6+', 'none'])
    print(f"| {names.get(stem, stem)} | {len(rows)} | {ok}/{len(rows)} | {hs} | {len(acc)} | {len(esc)} | {len(wesc)} |")
    for k, v in h.items(): tot[k] += v
print()
wrong = [r for r in allrows if r['rec'] == 1]
acc = [r for r in allrows if r['rec'] == 0]
esc = [r for r in acc if r['minN'] is not None]
print(f"rows {len(allrows)}; recorded wrong {len(wrong)}; recorded accepted {len(acc)}; accepted but differing at some swept N: {len(esc)}")
print('recorded-wrong minN histogram (rows):', dict(sorted(tot.items())))
hw = collections.Counter()
for r in wrong: hw[str(r['minN'])] += r['n_entries']
print('recorded-wrong minN histogram (submissions):', dict(sorted(hw.items())))
he = collections.Counter(); hea = collections.Counter()
for r in esc:
    he[r['minN']] += 1
    a = authored_overall(r['cmd'])
    hea[(a, r['minN'])] += 1
print('escapes by minN (rows):', dict(sorted(he.items())))
print('escapes by (authored uniform scope, minN):', {f'{a}->{m}': v for (a, m), v in sorted(hea.items(), key=lambda x: (str(x[0][0]), x[0][1]))})
# all truly-wrong rows = recorded wrong with a counterexample in the sweep + escapes
truly = [r for r in allrows if r['minN'] is not None]
ht = collections.Counter(r['minN'] for r in truly)
n = len(truly); cum = 0
print('all rows with a counterexample at some swept N (caught or not): n =', n)
for m in sorted(ht):
    cum += ht[m]
    print(f'   minN = {m}: {ht[m]:6d}   cumulative {cum / n:.4f}')
nonmono = [r for r in allrows if not r['mono']]
print('non-monotone rows:', len(nonmono))
inc = [r for r in allrows if r['incomplete']]
print('rows whose sweep timed out before the last N:', len(inc), ' max-N-reached histogram:', dict(collections.Counter(maxn(r) for r in inc)))
acc_none = [r for r in acc if r['minN'] is None]
print('accepted rows with no counterexample through max N reached:', dict(sorted(collections.Counter(maxn(r) for r in acc_none).items(), key=lambda x: str(x[0]))))
