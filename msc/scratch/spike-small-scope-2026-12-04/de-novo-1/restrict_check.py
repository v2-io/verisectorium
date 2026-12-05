#!/usr/bin/env python3
"""Direct test of 02 §1's expression rules, independent of the spike's fuzzers.

Instead of comparing two scopes of a random model, state the rule itself inside Alloy and let the solver
search every instance up to a scope for a violation. K is an arbitrary subset of A (the atoms kept).
For an expression e over r, q, P, A, iden, write eK for e with every base relation cut down to K.
  local     claim:  eK = e & K->K
  shrinking claim:  eK in e
  fact      claim:  F implies FK        (F one of: M in L | no M & L | all x: A | lone x.M)
Arms "bad-*" state claims 02 says are false, to show this test can see a failure.
usage: restrict_check.py <seed> <n-per-kind> <scope>
"""
import random, subprocess, sys, os, re
seed, n, scope = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3])
rnd = random.Random(seed)
here = os.path.dirname(os.path.abspath(__file__))
out = os.path.join(here, "runs", "restrict"); os.makedirs(out, exist_ok=True)

# expressions as trees so they can be printed twice (whole, and cut down to K)
BASE = ["r", "q", "PP", "PA", "AP", "ID"]
FULL = {"r": "r", "q": "q", "PP": "(P->P)", "PA": "(P->A)", "AP": "(A->P)", "ID": "(iden & A->A)"}
CUT  = {"r": "(r & K->K)", "q": "(q & K->K)", "PP": "((P&K)->(P&K))", "PA": "((P&K)->K)", "AP": "(K->(P&K))", "ID": "(iden & K->K)"}
def L(d=0):
    c = rnd.random()
    if d > 2 or c < 0.45: return ("b", rnd.choice(BASE))
    if c < 0.60: return ("+", L(d+1), L(d+1))
    if c < 0.75: return ("&", L(d+1), L(d+1))
    if c < 0.90: return ("-", L(d+1), L(d+1))
    return ("~", L(d+1))
def M(d=0):
    c = rnd.random()
    if d > 2 or c < 0.25: return L(d)
    if c < 0.50: return (".", M(d+1), M(d+1))
    if c < 0.62: return ("^", M(d+1))
    if c < 0.70: return ("*", M(d+1))
    if c < 0.78: return ("+", M(d+1), M(d+1))
    if c < 0.86: return ("&", M(d+1), M(d+1))
    if c < 0.94: return ("-", M(d+1), L(d+1))
    return ("~", M(d+1))
def show(e, tab):
    op = e[0]
    if op == "b": return tab[e[1]]
    if op == "~": return "~" + show(e[1], tab)
    if op == "^": return "^" + show(e[1], tab)
    if op == "*":  # *e is ^e + iden over everything; inside the kept world, iden is cut down too
        return "(^" + show(e[1], tab) + " + " + tab["ID"] + ")"
    return "(" + show(e[1], tab) + f" {op} " + show(e[2], tab) + ")"
def has_join(e): return e[0] in ".^*" or any(has_join(x) for x in e[1:] if isinstance(x, tuple))

claims = []   # (kind, text, expected)
for i in range(n):
    e = L();  claims.append(("local", f"{show(e, CUT)} = {show(e, FULL)} & K->K", "UNSAT"))
    e = M();  claims.append(("shrinking", f"{show(e, CUT)} in {show(e, FULL)}", "UNSAT"))
    m, l = M(), L()
    claims.append(("fact-in",   f"({show(m, FULL)} in {show(l, FULL)}) implies ({show(m, CUT)} in {show(l, CUT)})", "UNSAT"))
    claims.append(("fact-no",   f"(no {show(m, FULL)} & {show(l, FULL)}) implies (no {show(m, CUT)} & {show(l, CUT)})", "UNSAT"))
    m = M()
    claims.append(("fact-lone", f"(all x: A | lone x.{show(m, FULL)}) implies (all x: K | lone x.{show(m, CUT)})", "UNSAT"))
    # things 02 says do NOT survive: a shrinking expression treated as local; local-in-join; some-under-all
    e = M()
    while not has_join(e): e = M()
    claims.append(("bad-join-as-local", f"{show(e, CUT)} = {show(e, FULL)} & K->K", "SAT?"))
    m, l = M(), L()
    while not has_join(m): m = M()
    claims.append(("bad-local-in-join", f"({show(l, FULL)} in {show(m, FULL)}) implies ({show(l, CUT)} in {show(m, CUT)})", "SAT?"))
    claims.append(("bad-some-under-all", f"(all x: A | some x.{show(m, FULL)}) implies (all x: K | some x.{show(m, CUT)})", "SAT?"))

text = "sig A { r, q: set A }\nsig P in A {}\nsig K in A {}\n"
for i, (kind, c, _) in enumerate(claims):
    text += f"assert c{i} {{ {c} }}\nk{i}: check c{i} for {scope}\n"
path = os.path.join(out, f"restrict-{seed}-{scope}.als")
open(path, "w").write(text)
p = subprocess.run(["alloy", "exec", "-f", "-s", "glucose", "-t", "none", "-o", os.path.join(out, f"o-{seed}-{scope}"), path], capture_output=True, text=True)
log = p.stdout + p.stderr
open(path[:-4] + ".log", "w").write(log)
res = dict(re.findall(r"check k(\d+)\s.*?(UNSAT|SAT)\s*$", log, re.M))
tally = {}
for i, (kind, c, exp) in enumerate(claims):
    got = res.get(str(i), "?")
    tally[(kind, got)] = tally.get((kind, got), 0) + 1
    if exp == "UNSAT" and got != "UNSAT": print("VIOLATION", kind, f"c{i}", got, c)
for k, v in sorted(tally.items()): print(f"{k[0]:20} {k[1]:6} {v}")
