#!/usr/bin/env python3
"""How many rows are answers in which the student changed something other than predicate bodies
(signature declarations, added facts, added functions)? Such a row is a different model from the exercise's.
Compares, per row, the student's code with every predicate and function body removed against the root's with
its secret paragraphs and bodies removed, after stripping comments and whitespace. Writes runs/a4f-altered.txt."""
import json, glob, os, re, collections, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from a4f_assemble import secret_paragraphs
BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
names = json.load(open(f'{BASE}/data/a4f/names.json'))
def strip_comments(t):
    t = re.sub(r'/\*.*?\*/', ' ', t, flags=re.S)
    return re.sub(r'//[^\n]*|--[^\n]*', ' ', t)
def skeleton(t):
    """remove pred/fun paragraphs (header and body) and commands; keep the rest, whitespace-free"""
    out = []; i = 0
    pat = re.compile(r'\b(pred|fun|check|run|assert)\b')
    while True:
        m = pat.search(t, i)
        if not m: out.append(t[i:]); break
        out.append(t[i:m.start()])
        j = t.find('{', m.end())
        nl = t.find('\n', m.end())
        if j < 0 or (m.group(1) in ('check', 'run') and nl >= 0 and nl < j and not t[m.end():nl].strip().endswith('{') and '{' not in t[m.end():nl] and re.match(r'\s*\w+\s+for\b|\s*\w+\s*$', t[m.end():nl] or '')):
            i = nl if nl >= 0 else len(t); continue
        d = 1; k = j + 1
        while k < len(t) and d:
            d += t[k] == '{'; d -= t[k] == '}'; k += 1
        # a command's scope tail
        if m.group(1) in ('check', 'run'):
            e = t.find('\n', k); k = e if e >= 0 else len(t)
        i = k
    return re.sub(r'\s+', '', ''.join(out))
tot = collections.Counter(); alt = collections.Counter(); alt_cex = collections.Counter(); ex = []
flag = {}; hist = collections.Counter(); hist_alt = collections.Counter(); esc_alt = []
for f in sorted(glob.glob(f'{BASE}/runs/a4f-table-*.jsonl')):
    stem = os.path.basename(f)[10:-6]
    root = open(f'{BASE}/data/a4f-models/{stem}/_root.als').read()
    for sp in secret_paragraphs(root): root = root.replace(sp, '')
    root = root.replace('//SECRET', '')
    rs = skeleton(strip_comments(root))
    for l in open(f):
        r = json.loads(l)
        code = open(f'{BASE}/{r["file"]}').read().split('// ---- secrets from root ----')[0]
        tot[stem] += 1
        a = skeleton(strip_comments(code)) != rs
        flag[stem + '|' + r['label'] + '|' + r['key']] = int(a)
        static = stem not in ('9jPK8KBWzjFmBx4Hb', 'FwCGymHmbqcziisH5')
        if static and r['minN'] is not None:
            (hist_alt if a else hist)[r['minN']] += 1
            if a and r['rec'] == 0: esc_alt.append((names[stem], r['label'], r['minN']))
        if a:
            alt[stem] += 1
            if r['minN'] is not None: alt_cex[stem] += 1
            if len(ex) < 6: ex.append((names[stem], r['label'], r['file']))
lines = ['rows whose code differs from the exercise outside predicate and function bodies:', '']
for s in sorted(tot): lines.append(f'  {names[s]:22s} {alt[s]:5d} of {tot[s]:5d}   ({alt_cex[s]} of them among rows with a counterexample)')
lines.append(f'  total                  {sum(alt.values()):5d} of {sum(tot.values()):5d}   ({sum(alt_cex.values())})')
lines += ['', 'static sets, smallest scope with a counterexample, rows that keep the exercise\'s declarations: ' + str(dict(sorted(hist.items()))),
          'the same for rows that changed them: ' + str(dict(sorted(hist_alt.items()))),
          'escapes (accepted, counterexample found) among rows that changed them: ' + str(esc_alt)]
json.dump(flag, open(f'{BASE}/runs/raw/a4f-altered.json', 'w'))
open(f'{BASE}/runs/a4f-altered.txt', 'w').write('\n'.join(lines) + '\n')
print('\n'.join(lines)); print(ex)
