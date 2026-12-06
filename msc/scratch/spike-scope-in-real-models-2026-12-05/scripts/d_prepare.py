#!/usr/bin/env python3
"""Population D: one-token mutants of the expert/benchmark models, against the checks that pass at their authored scope.
usage: d_prepare.py MUTANTS_PER_FILE MAXMS
Writes mutants beside the originals in data/b6 (names end __mNNN.als), runs/raw/d-manifest.jsonl, runs/raw/d-req.tsv.
Each request re-runs one passing check on one mutant with every atom scope shifted by d = -3..+2, plus a facts-only probe at d = 0."""
import json, os, sys, subprocess, collections, glob
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from rawio import records
BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
M = int(sys.argv[1]); MAXMS = int(sys.argv[2])
checks = collections.defaultdict(list)
iscmd = {}
for r in records(f'{BASE}/runs/raw/b-list.jsonl'):
    if r.get('t') == 'list' and 'j' in r: iscmd[(r['file'], r['j'])] = r['check']
for r in records(f'{BASE}/runs/raw/b-auth.jsonl'):
    if r.get('sat') == 0 and r['ms'] <= MAXMS and iscmd.get((r['file'], r['i'])) and '__m' not in r['file']:
        checks[r['file']].append(r['i'])
for old in glob.glob(f'{BASE}/data/b6/**/*__m[0-9][0-9][0-9].als', recursive=True): os.remove(old)
nm = nr = 0
with open(f'{BASE}/runs/raw/d-manifest.jsonl', 'w') as fm, open(f'{BASE}/runs/raw/d-req.tsv', 'w') as fr:
    for k, (f, js) in enumerate(sorted(checks.items())):
        out = subprocess.run([sys.executable, f'{BASE}/scripts/mutate.py', f, str(M), str(k)], capture_output=True, text=True).stdout
        for l in out.splitlines():
            m = json.loads(l); m['checks'] = js
            fm.write(json.dumps(m) + '\n'); nm += 1
            for j in js:
                fr.write(f"raise\t{m['mutant']}\t{j}\t-3\t2\tap\n"); nr += 1
print('files', len(checks), 'checks', sum(len(v) for v in checks.values()), 'mutants', nm, 'requests', nr)
