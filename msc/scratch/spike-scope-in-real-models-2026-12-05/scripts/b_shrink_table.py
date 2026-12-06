#!/usr/bin/env python3
"""Failing checks in the expert/benchmark models: authored scope against the shrunk scope, split into
signatures that stand for time (by name: Time, State, Event, Tick, Step, and names ending in State) and the rest.
Files with identical text (the book models appear in two of the sources) are counted once.
Writes runs/b-failing-checks.md."""
import json, os, re, hashlib, collections
BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TIME = re.compile(r'^(Time|State|Event|Tick|Step|\w*State|\w*Time)$')
# one model whose state signature has another name (noted by the cross-model audit, 2026-12-06)
TIME_BY_FILE = {'philosophers.als': {'Table'}}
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
def split(cmd, fname=''):
    o, per, bw = parse(cmd)
    extra = TIME_BY_FILE.get(os.path.basename(fname), set())
    t = [n for s, n in per.items() if TIME.match(s) or s in extra]
    x = [n for s, n in per.items() if not (TIME.match(s) or s in extra)]
    return (max(t) if t else None, max(x + ([o] if o is not None else [])) if (x or o is not None) else None, o, bw)
R = [json.loads(l) for l in open(f'{BASE}/runs/b-table.jsonl')]
seen = set(); rows = []
for r in R:
    if not (r['check'] and r['auth'] == 1): continue
    txt = open(f"{BASE}/data/b6/{r['file']}").read()
    key = (hashlib.md5(re.sub(r'\s+', ' ', txt).encode()).hexdigest(), r['cmd'])
    if key in seen: continue
    seen.add(key); rows.append(r)
def family(path):
    p = path.lower()
    for key, name in (('hotel', 'hotel locking'), ('elevator', 'elevator product line'), ('ptcris', 'PTCRIS synchronisation'),
                      ('addressbook', 'address book'), ('ringelection', 'ring election'), ('ringleader/ring.als', 'ring election'),
                      ('ringlead', 'ring election'), ('fullsub', 'mesh subdivision'), ('realbugs', 'ARepair faulty models')):
        if key in p: return name
    return os.path.basename(path)[:-4]
EVENTUALITY = re.compile(r'liveness|eventually|atleastone|mustconverge|progress|terminat', re.I)
out = ['# Checks that fail at their authored scope in the expert and benchmark models, shrunk', '',
       f'*{len(rows)} failing checks after counting identical files once. Shrinking lowers one scope number at a time (the overall number, then each per-signature number in written order) while the check still fails, and repeats until nothing lowers; the result is a local minimum, not proved global. "time" is the largest scope of a signature that stands for time or state by its name; "other" is the largest remaining atom scope, including the overall number when it is still in the command. "atoms" is the number of atoms in top-level signatures in the instance Alloy returned at the shrunk scope, which includes every `one sig` and so can be far larger than any scope number. Flags: E = the command says `expect 1` (the author expects a counterexample); B = the check is named Bad...; L = an eventuality by its name, whose failure at a short time scope is the trace ending and not an error; Z = written with an overall scope of 0. Built by `scripts/b_shrink_table.py` from `runs/b-table.jsonl`.*', '',
       '| family | model | check | flags | authored | shrunk | time: authored → shrunk | other: authored → shrunk | atoms |', '|---|---|---|---|---|---|---|---|---|']
ht = collections.Counter(); hx = collections.Counter(); hm = collections.Counter(); inc = 0
fam = collections.defaultdict(lambda: {'n': 0, 'time': [], 'other': [], 'files': set(), 'flags': collections.Counter()})
hx2 = collections.Counter(); ht2 = collections.Counter(); nflag = collections.Counter()
for r in sorted(rows, key=lambda r: (family(r['file']), r['file'])):
    if not r.get('shrunk'): inc += 1; continue
    ta, xa, oa, _ = split(r['cmd'], r['file']); ts, xs, os_, _ = split(r['shrunk'], r['file'])
    fl = ('E' if r.get('expects') == 1 else '') + ('B' if re.search(r'bad', r['label'], re.I) else '') + ('L' if EVENTUALITY.search(r['label']) else '') + ('Z' if oa == 0 else '')
    for c in fl: nflag[c] += 1
    if not fl: nflag['none'] += 1
    ht[ts] += 1; hx[xs] += 1; hm[max(ts or 0, xs or 0)] += 1
    if 'L' not in fl:
        ht2[ts] += 1
        if 'Z' not in fl: hx2[xs] += 1
    F = fam[family(r['file'])]; F['n'] += 1; F['files'].add(r['file'])
    if 'L' not in fl:
        if ts is not None: F['time'].append(ts)
        if 'Z' not in fl and xs is not None: F['other'].append(xs)
    short = '/'.join(r['file'].split('/')[-2:])
    out.append(f"| {family(r['file'])} | {short} | {r['label']} | {fl} | {r['cmd'].split(' for ', 1)[1] if ' for ' in r['cmd'] else 'default'} | {r['shrunk'].split(' for ', 1)[1] if ' for ' in r['shrunk'] else 'default'} | {ta if ta is not None else '-'} → {ts if ts is not None else '-'} | {xa} → {xs} | {r.get('shrunk_atoms')} |")
def hist(h): return ', '.join(f"{'-' if k is None else k}: {v}" for k, v in sorted(h.items(), key=lambda x: (x[0] is None, x[0] or 0)))
out += ['', f'Shrink did not finish within its time limit for {inc} further checks.', '',
        'Flags over the shrunk checks: ' + ', '.join(f'{k}: {v}' for k, v in sorted(nflag.items())),
        '', 'Largest "other" scope after shrinking, all shrunk checks: ' + hist(hx),
        '', 'The same leaving out checks written with overall scope 0 and eventualities: ' + hist(hx2),
        '', 'Largest "time" scope after shrinking (- = the check names no time signature), all shrunk checks: ' + hist(ht),
        '', 'The same leaving out eventualities: ' + hist(ht2),
        '', '## By model family', '',
        '| family | files | failing checks | largest time scope any non-eventuality check still needs | largest other scope |', '|---|---|---|---|---|']
for name, F in sorted(fam.items(), key=lambda x: -max(x[1]['time'] or [0])):
    out.append(f"| {name} | {len(F['files'])} | {F['n']} | {max(F['time']) if F['time'] else '-'} | {max(F['other']) if F['other'] else '-'} |")
withtime = [F for F in fam.values() if F['time']]
out += ['', f"Families with a failing non-eventuality check that names a time or state signature: {len(withtime)}; of those, needing 4 or more of it: {sum(1 for F in withtime if max(F['time']) >= 4)}; needing 1 to 3: {sum(1 for F in withtime if 1 <= max(F['time']) <= 3)}; needing none of it (shrunk to 0): {sum(1 for F in withtime if max(F['time']) == 0)}.", '',
        f"Families in all: {len(fam)}; largest other scope 3 or less in {sum(1 for F in fam.values() if F['other'] and max(F['other']) <= 3)} of the {sum(1 for F in fam.values() if F['other'])} that have a check not written at overall 0."]
open(f'{BASE}/runs/b-failing-checks.md', 'w').write('\n'.join(out) + '\n')
print('\n'.join(out[-(len(fam) + 16):])); print(len(rows), 'rows')
