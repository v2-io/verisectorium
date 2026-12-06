#!/usr/bin/env python3
"""First-order mutants of an Alloy source file: one token replaced per mutant.

usage: mutate.py FILE.als MAX SEED  ->  writes FILE__mNNN.als beside FILE, prints a JSON manifest line per mutant.

Sites are tokens outside comments, outside `open`/`module` lines, and outside the
scope part of commands (text from `run`/`check` up to the end of that command's
line is left alone when it has no braces; with braces, the formula inside is a
site but the `for ...` tail is not). Mutants that do not parse are discarded
later by the runner, not here.
"""
import sys, re, random, json, os

SWAPS = {
    'all': ['some'], 'some': ['all', 'no', 'one', 'lone'], 'no': ['some'], 'lone': ['one', 'some'], 'one': ['lone', 'some'],
    'set': ['some', 'lone'],
    '+': ['-', '&'], '-': ['+', '&'], '&': ['+', '-'],
    'in': ['=', '!in'], '=': ['in', '!='], '!=': ['='],
    '^': ['*', ''], '*': ['^', ''], '~': [''],
    'and': ['or'], 'or': ['and'], '&&': ['||'], '||': ['&&'],
    'implies': ['iff', 'and'], '=>': ['<=>', '&&'], 'iff': ['implies'], '<=>': ['=>'],
    'not': [''], '!': [''],
    '<': ['<=', '>'], '>': ['>=', '<'], '<=': ['<'], '>=': ['>'], '=<': ['<'],
    'always': ['eventually'], 'eventually': ['always'], 'after': [''], 'historically': ['once'], 'once': ['historically'],
    'disj': [''],
    '++': ['+'], '<:': [':>'], ':>': ['<:'],
}
TOK = re.compile(r"""/\*.*?\*/|//[^\n]*|--[^\n]*|"[^"\n]*"(?![A-Za-z0-9_])|[A-Za-z_][A-Za-z0-9_'"]*|<=>|=>|<=|>=|=<|!=|&&|\|\||\+\+|<:|:>|->|\d+|\s+|.""", re.S)


def sites(src):
    out = []
    pos = 0
    line_start_kw = None
    toks = []
    for m in TOK.finditer(src):
        toks.append((m.start(), m.group(0)))
    # mark regions to skip: open/module lines; command tails
    skip = [False] * len(toks)
    i = 0
    n = len(toks)
    # line-based skip for open/module
    line_begin = True; cur_skip_line = False
    depth = 0
    in_cmd = False; cmd_depth0 = 0; cmd_seen_brace = False
    for i, (st, t) in enumerate(toks):
        if '\n' in t and t.strip() == '':
            line_begin = True; cur_skip_line = False
            if in_cmd and (cmd_seen_brace and depth == cmd_depth0):
                in_cmd = False
            elif in_cmd and not cmd_seen_brace:
                in_cmd = False
            continue
        if t.strip() == '':
            continue
        if line_begin:
            line_begin = False
            if t in ('open', 'module'):
                cur_skip_line = True
            if t in ('run', 'check') and depth == 0:
                in_cmd = True; cmd_depth0 = depth; cmd_seen_brace = False
        if t == '{':
            depth += 1
            if in_cmd: cmd_seen_brace = True
        elif t == '}':
            depth -= 1
        if cur_skip_line:
            skip[i] = True
        if in_cmd and (not cmd_seen_brace or (depth == cmd_depth0 and t != '}')):
            skip[i] = True   # command name and `for ...` tail
    for i, (st, t) in enumerate(toks):
        if skip[i] or t not in SWAPS: continue
        # `some`/`one`/`lone`/`set`/`no`/`all` etc. are all fair game; unary minus etc. will just fail to parse or typecheck
        # skip the '*' / '-' inside comments (already separate tokens) and '=' in `let x = ...` is allowed
        for rep in SWAPS[t]:
            out.append((st, t, rep))
    return out


def main():
    path, mx, seed = sys.argv[1], int(sys.argv[2]), int(sys.argv[3])
    src = open(path).read()
    ss = sites(src)
    rnd = random.Random(seed)
    rnd.shuffle(ss)
    stem = path[:-4]
    for k, (st, t, rep) in enumerate(ss[:mx]):
        mut = src[:st] + (rep if rep else ' ') + src[st + len(t):]
        line = src.count('\n', 0, st) + 1
        q = f'{stem}__m{k:03d}.als'
        open(q, 'w').write(mut)
        print(json.dumps({'orig': path, 'mutant': q, 'line': line, 'from': t, 'to': rep,
                          'ctx': src[max(0, src.rfind(chr(10), 0, st) + 1): src.find(chr(10), st) if src.find(chr(10), st) >= 0 else len(src)].strip()[:200],
                          'nsites': len(ss)}))


if __name__ == '__main__':
    main()
