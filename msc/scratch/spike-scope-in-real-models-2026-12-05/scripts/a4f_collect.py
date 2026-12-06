#!/usr/bin/env python3
"""Join groups with sweep output into one table per challenge.

usage: a4f_collect.py STEM...
Writes runs/a4f-table-STEM.jsonl, one line per distinct (command, predicate text):
  label, key, file, n_entries, rec (recorded: 1 wrong / 0 correct),
  orig (re-run of the original command under Alloy 6.2), cmd,
  u: {n: 1/0/'E'} static, or {"n,k": ...} when steps were swept; overflow forbidden, bitwidth scaled to n
  w, minW: the same with the command's own bitwidth and overflow allowed (Alloy's command-line default),
  minN (smallest uniform scope with a counterexample, None if none up to the max swept),
  mono (is u monotone in n), vec (locally minimal per-sig scopes at minN), incomplete (timeout)
"""
import json, sys, os, collections
BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
for stem in sys.argv[1:]:
    groups = json.load(open(f'{BASE}/runs/raw/a4f-groups-{stem}.json'))
    byfile = {(g['file'], g['i']): g for g in groups.values()}
    res = collections.defaultdict(lambda: {'u': {}, 'w': {}, 'orig': None, 'vec': None, 'incomplete': False, 'errs': []})
    import glob, itertools
    for l in itertools.chain.from_iterable(open(p) for p in sorted(glob.glob(f'{BASE}/runs/raw/a4f-sweep*-{stem}.jsonl'))):
        if not l.startswith('{'): continue   # native solver chatter on stdout
        r = json.loads(l)
        if 'timeout' in r or 'died' in r:
            a = r['req'].split('\t'); res[(a[1], int(a[2]))]['incomplete'] = True; continue
        k = (r['file'], r['i']); x = res[k]
        if 'parse_error' in r:
            x['errs'].append(r['parse_error'][:200]); continue
        t = r.get('t')
        val = r['sat'] if 'sat' in r else 'E'
        if val == 'E': x['errs'].append(r.get('error', '')[:200])
        if t == 'orig': x['orig'] = val; x['cmd'] = r.get('cmd')
        elif t in ('u', 'w', 'uw'):   # 'uw': the file uses no integers, so one run stands for both variants
            key = str(r['n']) if 'k' not in r else f"{r['n']},{r['k']}"
            for tt in (('u', 'w') if t == 'uw' else (t,)): x[tt][key] = val
            if t != 'w' and val == 1 and 'sz' in r: x.setdefault('sz', {})[key] = r['sz']
        elif t == 'vec': x['vec'] = r['vec']
    n = 0
    with open(f'{BASE}/runs/a4f-table-{stem}.jsonl', 'w') as f:
        for g in groups.values():
            x = res.get((g['file'], g['i']))
            if x is None: continue
            rec = 1 if g['rec_sat'][1] else 0
            ns = sorted(set(int(k.split(',')[0]) for k in x['u']))
            satn = [m for m in ns if any(v == 1 for k, v in x['u'].items() if int(k.split(',')[0]) == m)]
            minN = satn[0] if satn else None
            mono = all(m in satn for m in ns if minN is not None and m >= minN and
                       any(v != 'E' for k, v in x['u'].items() if int(k.split(',')[0]) == m))
            wn = sorted(set(int(k.split(',')[0]) for k, v in x['w'].items() if v == 1))
            row = {'minW': wn[0] if wn else None, 'w': x['w'], 'stem': stem, 'label': g['label'], 'key': g['key'], 'file': os.path.relpath(g['file'], BASE), 'i': g['i'],
                   'n_entries': g['n'], 'rec': rec, 'rec_counts': g['rec_sat'], 'orig': x['orig'], 'cmd': x.get('cmd'),
                   'u': x['u'], 'minN': minN, 'mono': mono, 'vec': x['vec'], 'incomplete': x['incomplete'],
                   'errs': x['errs'][:2], 'sz': x.get('sz', {}).get(str(minN))}
            f.write(json.dumps(row) + '\n'); n += 1
    print(stem, n, 'rows')
