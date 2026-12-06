#!/usr/bin/env python3
"""Population E, read and not run: WatForm's alloy-llm-benchmark (https://github.com/WatForm/alloy-llm-benchmark)
ships score reports in which each model a language model wrote from an English description is compared with a
reference model by a semantic-difference tool at scopes 1, 2, ... in both directions. This script only parses
those reports (final-run/*/run-*/scores.txt) and tabulates the smallest scope at which a difference is reported.
Nothing here was re-run by me; what "scope" means is whatever their scoring script passes to the tool.
Writes runs/e-llm-scores.txt."""
import re, glob, os, collections
BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
root = f'{BASE}/data/wf-alloy-llm-benchmark/final-run'
pairs = []
for f in sorted(glob.glob(f'{root}/*/run-*/scores.txt')):
    llm = f.split('/')[-3]
    txt = open(f, errors='replace').read()
    for blk in re.split(r'\n(?=Model: )', txt)[1:]:
        name = blk.split('\n', 1)[0][7:].strip()
        valid = 'Final attempt syntax valid: yes' in blk
        res = {}
        for direction in ('original => output', 'output => original'):
            m = re.search(r'Direction: ' + re.escape(direction) + r'\n\s+Ringert \(SemDiff implication\): \d+/\d+\n((?:\s+scope_\d+: \S+\n)+)', blk)
            if not m: continue
            res[direction] = {int(a): b for a, b in re.findall(r'scope_(\d+): (\S+)', m.group(1))}
        pairs.append((llm, name, valid, res))
out = []
out.append(f'score reports: {len(glob.glob(root + "/*/run-*/scores.txt"))}; (language model, run, reference model) entries: {len(pairs)}')
ok = [p for p in pairs if p[2] and len(p[3]) == 2]
out.append(f'entries whose final attempt parses and that have both directions scored: {len(ok)}')
first = collections.Counter(); maxs = collections.Counter(); nonmono = 0; late = []
for llm, name, valid, res in ok:
    scopes = sorted(set(res['original => output']) & set(res['output => original']))
    if not scopes: continue
    maxs[max(scopes)] += 1
    differs = {k: (res['original => output'][k] != '1/1' or res['output => original'][k] != '1/1') for k in scopes}
    ds = [k for k in scopes if differs[k]]
    if not ds: first['no difference at any scored scope'] += 1; continue
    first[ds[0]] += 1
    if any(not differs[k] for k in scopes if k > ds[0]): nonmono += 1
    if ds[0] > 1: late.append((ds[0], max(scopes), llm, name))
out.append('largest scope scored, over entries: ' + str(dict(sorted(maxs.items()))))
out.append('smallest scope at which a difference from the reference is reported (either direction):')
n = sum(v for k, v in first.items() if isinstance(k, int)); cum = 0
for k in sorted(k for k in first if isinstance(k, int)):
    cum += first[k]; out.append(f'   scope {k}: {first[k]:5d}   cumulative {cum / n:.4f}')
out.append(f'   no difference at any scored scope: {first["no difference at any scored scope"]}')
out.append(f'entries with a difference at some scope and none at a larger scored scope (non-monotone): {nonmono}')
out.append('entries whose first difference is above scope 1, by reference model:')
c = collections.Counter((a, d) for d, mx, l, a in late)
for (a, d), v in sorted(c.items()): out.append(f'   {a}: first difference at scope {d}: {v} entries')
open(f'{BASE}/runs/e-llm-scores.txt', 'w').write('\n'.join(out) + '\n')
print('\n'.join(out))
