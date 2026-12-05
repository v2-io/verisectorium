#!/usr/bin/env python3
"""Try to break the baseline claim (G0) with random models.

Arm "universal": every fact is `all ... | clause` with no forced existence; reachability appears in facts only
negated. The assertion is `all v1..vk | clause`, reachability only un-negated (so its negation only says
"no path"). Claim under test: if a counterexample exists at a generous scope, one exists at the scope that
gives each signature exactly as many atoms as the assertion has variables of that signature.

Arm "control": the same, plus one fact that forces existence. The claim is NOT expected to hold there;
the arm is here to show the test can see a failure when there is one.

usage: fuzz.py <arm> <count> <seed>      writes runs/fuzz/<arm>-<seed>-<i>.als and .log, prints a tally.
"""
import random, subprocess, sys, os, re
from concurrent.futures import ThreadPoolExecutor

arm, count, seed = sys.argv[1], int(sys.argv[2]), int(sys.argv[3])
rnd = random.Random(seed)
here = os.path.dirname(os.path.abspath(__file__))
out = os.path.join(here, "runs", "fuzz"); os.makedirs(out, exist_ok=True)

HEADER = """sig A { r: set A, s: set B }
sig P in A {}
sig B { t: set B, u: lone A }
"""
def atoms(vs):
    """vs: list of (name, sig). returns list of (text, is_reach)"""
    res = []
    A = [v for v, g in vs if g == "A"]; B = [v for v, g in vs if g == "B"]
    for x in A:
        res.append((f"{x} in P", False))
        for y in A:
            res.append((f"{x}->{y} in r", False))
            if x < y: res.append((f"{x} = {y}", False))
            res.append((f"{y} in {x}.^r", True))
        for w in B:
            res.append((f"{x}->{w} in s", False)); res.append((f"{w}->{x} in u", False))
    for w in B:
        for v in B:
            res.append((f"{w}->{v} in t", False))
            if w < v: res.append((f"{w} = {v}", False))
            res.append((f"{v} in {w}.^t", True))
    return res

def clause(vs, reach_sign):
    """reach_sign: False -> reachability atoms only negated; True -> only un-negated."""
    lits = []
    pool = atoms(vs)
    for text, is_reach in rnd.sample(pool, min(len(pool), rnd.randint(1, 3))):
        neg = (not reach_sign) if is_reach else (rnd.random() < 0.5)
        lits.append(f"not ({text})" if neg else f"({text})")
    return " or ".join(lits)

def decl(vs): return ", ".join(f"{v}: {g}" for v, g in vs)
def vars_(n, names): return [(names[i], rnd.choice("AB")) for i in range(n)]

CONTROL = ["all x: A | some x.r", "all x: A | some x.s", "all w: B | some w.t", "all w: B | one w.u",
           "all x, y: A | x = y or y in x.^r", "all x: A | some w: B | w->x in u",
           "all x: A | some y: A | y != x and x->y in r"]

def model():
    text = HEADER
    for i in range(rnd.randint(2, 5)):
        vs = vars_(rnd.randint(1, 3), "xyz")
        text += f"fact {{ all {decl(vs)} | {clause(vs, False)} }}\n"
    if arm == "control":
        text += f"fact {{ {rnd.choice(CONTROL)} }}\n"
    vs = vars_(rnd.randint(2, 4), "abcd")
    nA = sum(1 for _, g in vs if g == "A"); nB = len(vs) - nA
    text += f"assert claim {{ all {decl(vs)} | {clause(vs, True)} }}\n"
    text += f"tight: check claim for {nA} A, {nB} B\n"
    text += f"wide:  check claim for {nA+3} A, {nB+3} B\n"
    return text

def run(i):
    stem = f"{arm}-{seed}-{i}"
    path = os.path.join(out, stem + ".als")
    p = subprocess.run(["alloy", "exec", "-f", "-t", "none", "-o", os.path.join(out, "o-" + stem), path],
                       capture_output=True, text=True)
    log = p.stdout + p.stderr
    open(os.path.join(out, stem + ".log"), "w").write(log)
    res = dict(re.findall(r"check (tight|wide)\s.*?(UNSAT|SAT)\s*$", log, re.M))
    return stem, res.get("tight", "?"), res.get("wide", "?")

for i in range(count):
    open(os.path.join(out, f"{arm}-{seed}-{i}.als"), "w").write(model())
tally = {}
with ThreadPoolExecutor(6) as ex:
    for stem, t, w in ex.map(run, range(count)):
        tally[(t, w)] = tally.get((t, w), 0) + 1
        if (t, w) not in (("SAT", "SAT"), ("UNSAT", "UNSAT")):
            print("NOTE", stem, "tight", t, "wide", w, flush=True)
for k, v in sorted(tally.items()): print(f"tight={k[0]:6} wide={k[1]:6} {v}")
