#!/usr/bin/env python3
"""A model-side scope for each exercise that needs no student: mutate the REFERENCE predicate one token at a time
(scripts/mutate.py's operators), put each mutant in the student's place, and find the smallest scope at which the
hidden check tells it from the reference. Writes data/a4f-models/STEM/_refmut_LABEL_NNN.als and
runs/raw/a4f-refmut.tsv (sweepwide 0..6) and runs/raw/a4f-refmut-manifest.jsonl."""
import os, re, json, glob, sys, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from rawio import records
from mutate import sites
from a4f_show import body
BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
MAXM = 30
idx = {}
for r in records(f'{BASE}/runs/raw/a4f-floors.jsonl'):
    if r['file'].endswith('_true.als') and 'label' in r:
        idx[(r['file'].split('/')[-2], r['label'])] = r['i']
reqs = []; man = []
for (stem, label), ci in sorted(idx.items()):
    d = f'{BASE}/data/a4f-models/{stem}/'
    root = open(d + '_root.als').read()
    p = re.sub(r'(OK|Ok|ok)$', '', label)
    oname = p + 'o' if re.search(r'pred\s+' + re.escape(p) + r'o\b', root) else p + 'O'
    ob = body(root, oname)
    if ob is None: continue
    # locate the student's (non-secret) predicate paragraph
    m = None
    for mm in re.finditer(r'pred\s+' + re.escape(p) + r'\s*(\[[^\]]*\])?\s*\{', root):
        before = root[:mm.start()].rstrip().split('\n')[-1].strip()
        if before != '//SECRET': m = mm; break
    if not m: continue
    i = m.end(); depth = 1
    while i < len(root) and depth:
        depth += root[i] == '{'; depth -= root[i] == '}'; i += 1
    ss = sites(ob)
    random.Random(hash((stem, label)) & 0xffff).shuffle(ss)
    for k, (st, t, rep) in enumerate(ss[:MAXM]):
        mb = ob[:st] + (rep if rep else ' ') + ob[st + len(t):]
        f = f'{d}_refmut_{label}_{k:03d}.als'
        open(f, 'w').write(root[:m.end()] + '\n' + mb + '\n}' + root[i:])
        reqs.append(f'sweepwide\t{f}\t{ci}\t0\t6\t-\t0')
        man.append({'stem': stem, 'label': label, 'file': f, 'from': t, 'to': rep, 'ref': ob, 'mutant': mb, 'nsites': len(ss)})
open(f'{BASE}/runs/raw/a4f-refmut.tsv', 'w').write('\n'.join(reqs) + '\n')
with open(f'{BASE}/runs/raw/a4f-refmut-manifest.jsonl', 'w') as f:
    for x in man: f.write(json.dumps(x) + '\n')
print(len(idx), 'hidden checks;', len(set((x['stem'], x['label']) for x in man)), 'with mutants;', len(reqs), 'requests')
