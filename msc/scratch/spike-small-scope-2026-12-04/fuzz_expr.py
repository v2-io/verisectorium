#!/usr/bin/env python3
"""Second attempt to break the baseline claim, at the level of relational expressions.

One signature A with fields r, q and a subset P. Two classes of binary expression:
  local  L: value in a sub-instance is exactly the original value cut down to the kept atoms
            (fields, + & - ~ and products of them; no join, no closure)
  mono   M: value in a sub-instance is contained in the original value
            (L, and join, closure, + & ~ of M, and M - L)
Facts allowed (claimed to survive deleting atoms):   M in L   |   no M   |   all x: A | lone x.M
Assertion: all a,b[,c] | clause, literals:  +/-(a->b in L)  and  +(a->b in M) only un-negated.
Claim under test: counterexample at scope k+3  =>  counterexample at scope k  (k = number of variables).

Arm "control" adds one fact from the forms the claim says are NOT safe:  L in M | some M | all x | some x.M
Arm "apart" adds acyclicity of r+q (itself a fact that survives deleting atoms). Arm "both" adds both;
with the same seed, "control" and "both" are the same models except for that one fact.
usage: fuzz_expr.py <arm> <count> <seed>
"""
import random, subprocess, sys, os, re
from concurrent.futures import ThreadPoolExecutor
arm, count, seed = sys.argv[1], int(sys.argv[2]), int(sys.argv[3])
rnd = random.Random(seed)
here = os.path.dirname(os.path.abspath(__file__))
out = os.path.join(here, "runs", "fuzz"); os.makedirs(out, exist_ok=True)

def L(d=0):
    c = rnd.random()
    if d > 2 or c < 0.45: return rnd.choice(["r", "q", "(P->P)", "(P->A)", "(A->P)", "(iden & A->A)"])
    if c < 0.60: return f"({L(d+1)} + {L(d+1)})"
    if c < 0.75: return f"({L(d+1)} & {L(d+1)})"
    if c < 0.90: return f"({L(d+1)} - {L(d+1)})"
    return f"~{L(d+1)}"
def M(d=0):
    c = rnd.random()
    if d > 2 or c < 0.30: return L(d)
    if c < 0.55: return f"({M(d+1)}.{M(d+1)})"
    if c < 0.70: return f"^{M(d+1)}"
    if c < 0.78: return f"({M(d+1)} + {M(d+1)})"
    if c < 0.86: return f"({M(d+1)} & {M(d+1)})"
    if c < 0.94: return f"({M(d+1)} - {L(d+1)})"
    return f"~{M(d+1)}"
def fact():
    c = rnd.random()
    if c < 0.5: return f"{M()} in {L()}"
    if c < 0.8: return f"no {M()} & {L()}"
    return f"all x: A | lone x.{M()}"
def control():
    c = rnd.random()
    if c < 0.4: return f"{L()} in {M(1) if False else '('+M()+'.'+M()+')'}"
    if c < 0.7: return f"some {M()}"
    return f"all x: A | some x.{M()}"
def model():
    t = "sig A { r: set A, q: set A }\nsig P in A {}\n"
    for _ in range(rnd.randint(1, 4)): t += f"fact {{ {fact()} }}\n"
    if arm in ("control", "both"): t += f"fact {{ {control()} }}\n"
    if arm in ("apart", "both"): t += "fact { no iden & ^(r + q) }\n"   # keeps forced atoms apart: no cycles at all
    k = rnd.randint(2, 3); vs = "abc"[:k]
    lits = []
    for _ in range(rnd.randint(1, 3)):
        x, y = rnd.choice(vs), rnd.choice(vs)
        if rnd.random() < 0.5: lits.append(f"({x}->{y} in {M()})")
        else: lits.append(("not " if rnd.random() < 0.5 else "") + f"({x}->{y} in {L()})")
    t += f"assert claim {{ all {', '.join(vs)}: A | {' or '.join(lits)} }}\n"
    t += f"tight: check claim for {k + int(os.environ.get('TIGHT_DELTA', '0'))}\nwide:  check claim for {k+3}\n"
    return t
def run(i):
    stem = f"expr-{arm}-{seed}-{i}"
    path = os.path.join(out, stem + ".als")
    p = subprocess.run(["alloy", "exec", "-f", "-t", "none", "-o", os.path.join(out, "o-" + stem), path],
                       capture_output=True, text=True)
    log = p.stdout + p.stderr
    open(os.path.join(out, stem + ".log"), "w").write(log)
    res = dict(re.findall(r"check (tight|wide)\s.*?(UNSAT|SAT)\s*$", log, re.M))
    return stem, res.get("tight", "?"), res.get("wide", "?")
for i in range(count):
    open(os.path.join(out, f"expr-{arm}-{seed}-{i}.als"), "w").write(model())
tally = {}
with ThreadPoolExecutor(6) as ex:
    for stem, t, w in ex.map(run, range(count)):
        tally[(t, w)] = tally.get((t, w), 0) + 1
        if (t, w) not in (("SAT", "SAT"), ("UNSAT", "UNSAT")): print("NOTE", stem, "tight", t, "wide", w, flush=True)
for k, v in sorted(tally.items()): print(f"tight={k[0]:6} wide={k[1]:6} {v}")
