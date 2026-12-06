#!/usr/bin/env python3
"""Copy model trees into data/b6/, rewriting Alloy 4/5 source so Alloy 6 parses it:
primes in identifiers become double quotes, and identifiers that are Alloy 6
keywords get a double quote appended. Same idea as the Portus evaluation's
fix-models.sh, done per token instead of per substring. `open`/`module` lines
are left alone. Comments are rewritten too (harmless)."""
import os, re, sys, shutil
BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
KW = {'after', 'always', 'before', 'enabled', 'eventually', 'historically', 'invariant', 'modifies', 'once',
      'releases', 'since', 'steps', 'triggered', 'until', 'var'}
ident = re.compile(r"[A-Za-z_][A-Za-z0-9_']*")
def fix_tok(m):
    t = m.group(0).replace("'", '"')
    if t in KW: t += '"'
    return t
def fix(src):
    out = []
    for ln in src.split('\n'):
        if re.match(r'\s*(open|module)\b', ln): out.append(ln)
        else: out.append(ident.sub(fix_tok, ln))
    return '\n'.join(out)
srcs = ['expert', 'wf-catalyst/model-sets', 'wf-watform-models', 'arepair/experiments']
n = 0
for s in srcs:
    for dp, dn, fn in os.walk(os.path.join(BASE, 'data', s)):
        if '.git' in dp.split(os.sep): continue
        for f in fn:
            if not f.endswith('.als'): continue
            p = os.path.join(dp, f)
            q = os.path.join(BASE, 'data', 'b6', os.path.relpath(p, os.path.join(BASE, 'data')))
            os.makedirs(os.path.dirname(q), exist_ok=True)
            txt = open(p, encoding='utf-8', errors='replace').read()
            open(q, 'w').write(fix(txt)); n += 1
print(n, 'files')
