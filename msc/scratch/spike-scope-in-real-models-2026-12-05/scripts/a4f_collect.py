#!/usr/bin/env python3
"""Join groups with sweep output into one table per challenge.

usage: a4f_collect.py STEM...
Reads runs/raw/a4f-groups-STEM.json and every runs/raw/a4f-sweep*-STEM.jsonl.
Writes runs/a4f-table-STEM.jsonl, one line per distinct (hidden check, text of the predicates it reaches):

  label, key, file, i, n_entries
  rec        what the platform recorded: 1 = counterexample found (wrong), 0 = none (accepted)
  orig       my re-run of the original command under Alloy 6.2, command-line defaults
  cmd        the original command as Alloy prints it
  usesInt    the model text mentions #, Int or integer functions
  u, minN    uniform `for n` sweep, regime u: wrap-around allowed, bitwidth wide enough to count n^3 tuples.
             For rows that use no integers this is the same run as w and f.
  w, minW    regime w: bitwidth as written (default 4), wrap-around allowed (the command-line default)
  f, minF    regime f: bitwidth as written, overflow forbidden (the GUI default); only swept for n <= 6
  mono       is u monotone in n
  vec        locally minimal per-signature scopes at minN (greedy, in declaration order), regime u.
             vec_final true: from the last pass, which lowers abstract top-level signatures too; false: an earlier
             pass that skipped them
  sz         signature sizes in the counterexample Alloy returned at that vector (or at minN if vec_final is false)
  incomplete a request for this row hit the time limit (so some n are missing)
Keys of u/w/f are "n" for static models and "n,k" (k = max steps) when steps were swept.
"""
import json, sys, os, collections, glob, itertools
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from usesint import uses_int
BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def first_sat(d):
    ns = sorted(set(int(k.split(',')[0]) for k, v in d.items() if v == 1))
    return ns[0] if ns else None


for stem in sys.argv[1:]:
    groups = json.load(open(f'{BASE}/runs/raw/a4f-groups-{stem}.json'))
    # Rows whose executions are a student's own `run` command carrying a hidden check's name are not answers to the
    # exercise. The grouping step did not test for that (cross-model audit, 2026-12-06); they are dropped here.
    is_run = set()
    for l in open(f'{BASE}/data/a4f-index/{stem}.jsonl'):
        e = json.loads(l)
        if e['sat'] in (0, 1) and not e.get('cmd_c'): is_run.add((e['file'], e['cmd_i']))
    groups = {k: g for k, g in groups.items() if (g['file'], g['i']) not in is_run}
    res = collections.defaultdict(lambda: {'u': {}, 'w': {}, 'f': {}, 'orig': None, 'vec': None, 'vec2': None, 'incomplete': False,
                                           'errs': [], 'usesInt': None, 'sz': {}})
    paths = sorted(glob.glob(f'{BASE}/runs/raw/a4f-sweep*-{stem}.jsonl'))
    extra = f'{BASE}/runs/raw/a4f-sweepB-sample.jsonl'   # scopes 7-8 for a random sample of accepted rows, all challenges in one file
    if os.path.exists(extra): paths.append(extra)
    for l in itertools.chain.from_iterable(open(p) for p in paths):
        j = l.find('{"file"')
        if j < 0:
            if l.startswith('{"timeout"') or l.startswith('{"died"'): j = 0
            else: continue                    # native solver chatter on stdout
        r = json.loads(l[j:])                # a result line can be glued to the tail of solver chatter
        if 'timeout' in r or 'died' in r:
            a = r['req'].split('\t')
            if f'/{stem}/' in a[1]: res[(a[1], int(a[2]))]['incomplete'] = True
            continue
        if f'/{stem}/' not in r['file']: continue
        x = res[(r['file'], r['i'])]
        if 'parse_error' in r:
            x['errs'].append(r['parse_error'][:200]); continue
        t = r.get('t')
        val = r['sat'] if 'sat' in r else 'E'
        if val == 'E': x['errs'].append(r.get('error', '')[:200])
        if t == 'orig':
            x['orig'] = val; x['cmd'] = r.get('cmd'); x['usesInt'] = r.get('usesInt')
        elif t in ('u', 'w', 'uw', 'u2'):
            key = str(r['n']) if 'k' not in r else f"{r['n']},{r['k']}"
            for reg in {'u': ('f',), 'w': ('w',), 'uw': ('u', 'w', 'f'), 'u2': ('u',)}[t]:
                x[reg][key] = val
            if t in ('uw', 'u2') and val == 1 and 'sz' in r: x['sz'][key] = r['sz']
        elif t == 'vec': x['vec'] = r['vec']
        elif t == 'vec2': x['vec2'] = r['vec']
        elif t == 'vec3' and r.get('sat') == 1: x['vec3'] = r['vec']; x['vec3sz'] = r.get('sz')
    n = 0
    with open(f'{BASE}/runs/a4f-table-{stem}.jsonl', 'w') as f:
        for g in groups.values():
            x = res.get((g['file'], g['i']))
            if x is None: continue
            rec = 1 if g['rec_sat'][1] else 0
            x['usesInt'] = uses_int(open(g['file']).read())
            if not x['usesInt']:
                # no integers: the three regimes coincide; the w runs (present for every n) stand for all of them
                for k2, v2 in x['w'].items(): x['u'].setdefault(k2, v2); x['f'].setdefault(k2, v2)
            u = x['u']
            ns = sorted(set(int(k.split(',')[0]) for k, v in u.items() if v in (0, 1)))
            satn = set(int(k.split(',')[0]) for k, v in u.items() if v == 1)
            minN = min(satn) if satn else None
            mono = all(m in satn for m in ns if minN is not None and m >= minN)
            row = {'stem': stem, 'label': g['label'], 'key': g['key'], 'file': os.path.relpath(g['file'], BASE), 'i': g['i'],
                   'n_entries': g['n'], 'rec': rec, 'orig': x['orig'], 'cmd': x.get('cmd'), 'usesInt': x['usesInt'],
                   'u': u, 'minN': minN, 'maxN': max(ns) if ns else None, 'w': x['w'], 'minW': first_sat(x['w']),
                   'f': x['f'], 'minF': first_sat(x['f']), 'mono': mono,
                   'vec': x.get('vec3') or (x['vec2'] if x['usesInt'] else x['vec']), 'vec_final': 'vec3' in x,
                   'incomplete': x['incomplete'], 'errs': x['errs'][:2],
                   'sz': x.get('vec3sz') or x['sz'].get(str(minN))}
            f.write(json.dumps(row) + '\n'); n += 1
    print(stem, n, 'rows from', len(paths), 'sweep files')
