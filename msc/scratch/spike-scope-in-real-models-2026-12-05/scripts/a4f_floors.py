#!/usr/bin/env python3
"""Per exercise, two model-side quantities that involve no student at all:
  floor_true  : smallest uniform scope at which the hidden check has a counterexample when the student predicate is `true`
                (the root model as published: empty bodies). = smallest scope at which the reference property can FAIL in context.
  floor_false : the same with the student predicate `false` (`some none`). = smallest scope at which the reference can HOLD in context.
Writes data/a4f-models/STEM/_true.als and _false.als and runs/raw/a4f-floors.tsv (requests)."""
import os, re, json, glob
BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
reqs = []
for d in sorted(glob.glob(f'{BASE}/data/a4f-models/*/')):
    stem = os.path.basename(d.rstrip('/'))
    root = open(d + '_root.als').read()
    lines = root.split('\n')
    out = []; i = 0; secret_next = False
    while i < len(lines):
        ln = lines[i]
        if ln.strip() == '//SECRET':
            secret_next = True; out.append(ln); i += 1; continue
        m = re.match(r'\s*pred\s+(\w+)\s*(\[[^\]]*\])?\s*\{', ln)
        if m and not secret_next:
            depth = 0; j = i
            while j < len(lines):
                s = re.sub(r'//.*$|--.*$', '', lines[j])
                depth += s.count('{') - s.count('}')
                j += 1
                if depth == 0: break
            out.append(f'pred {m.group(1)} {m.group(2) or ""} {{ some none }}')
            i = j; secret_next = False; continue
        if ln.strip(): secret_next = False
        out.append(ln); i += 1
    open(d + '_true.als', 'w').write(root)
    open(d + '_false.als', 'w').write('\n'.join(out))
    ncheck = len(re.findall(r'^\s*(check|run)\b', root, re.M))
    for v in ('_true', '_false'):
        for j in range(ncheck):
            reqs.append(f"sweepwide\t{d}{v}.als\t{j}\t0\t8\t-\t1")
open(f'{BASE}/runs/raw/a4f-floors.tsv', 'w').write('\n'.join(reqs) + '\n')
print(len(reqs), 'requests')
