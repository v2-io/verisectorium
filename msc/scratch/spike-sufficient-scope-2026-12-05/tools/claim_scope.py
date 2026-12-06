#!/usr/bin/env python3
"""
Counting by tool what I first counted by hand (and miscounted): given the way a claim FAILS, written in a
small fixed vocabulary, say whether the pruning lemma covers it and what scope it gives.

A failure is one or more cases. A case names some nodes (with the signature each is declared in) and has a
body built from and / or / not / all over these atoms:

  exact (kept in both directions by pruning; any sign):
    ("sig", x, S)        x is in signature S
    ("top", x)           x has no holder
    ("above", x, y)      y is somewhere under x
    ("eq", x, y)
    ("samename", x, y)   ("samekind", x, y)   ("kindis", x, K)   ("nokind", x)
  exact only when y is one of the case's NAMED nodes (and then the holders of named nodes must be kept):
    ("inside", x, y)     y is directly inside x
    ("holding", y)       any statement about the set of (holder, name) or (holder, position) pairs holding y
  one-way (must appear un-negated):
    ("inside", x, y)     with y a for-all variable
    ("empty", x)         nothing is directly inside x
  needs the full kept set (not the light one):
    ("before", x, y)     x's side comes before y's among children

The body must have "all" only un-negated: a negated "all" is a "some", and what it says exists must be named.
This is the recipe of 10-the-pruning-lemma.md, which is argued there; this script only applies it.

What it knows of udon's rules: a Root is a top and not an attribute; an Attribute or a SimpleNode is never a top;
a top is never an attribute.

Usage: claim_scope.py        (prints the table for udon's six checks, defined at the bottom)
"""
import sys

EXACT = {"sig", "top", "above", "eq", "samename", "samekind", "kindis", "nokind"}
MAYBE_ATTRIBUTE = {"Node", "ComplexNode", "Attribute"}


def walk(f, positive, named, univ, notes):
    op = f[0]
    if op in ("and", "or"):
        for g in f[1:]: walk(g, positive, named, univ, notes)
    elif op == "not":
        walk(f[1], not positive, named, univ, notes)
    elif op == "all":
        if not positive: notes["reject"].append("a negated for-all (%s): it says something exists; name it instead" % f[1])
        walk(f[2], positive, named, univ | {f[1]}, notes)
    elif op in EXACT:
        pass
    elif op == "inside":
        y = f[2]
        if y in named: notes["holders"] = True
        elif not positive: notes["reject"].append("'not directly inside' for the for-all variable %s: pruning can create that holding" % y)
    elif op == "holding":
        if f[1] not in named: notes["reject"].append("a statement about how the for-all variable %s is held" % f[1])
        notes["holders"] = True
    elif op == "empty":
        if not positive: notes["reject"].append("'%s has something inside it' is a 'some': name the thing" % f[1])
    elif op == "before":
        notes["order"] = True
    else:
        notes["reject"].append("not in the vocabulary: %r" % (f,))


def top_level_conjuncts(f):
    if f[0] == "and":
        for g in f[1:]: yield from top_level_conjuncts(g)
    else:
        yield f


def case_scope(named, body):
    notes = dict(reject=[], holders=False, order=False)
    names = [n for n, _ in named]
    walk(body, True, set(names), set(), notes)
    if notes["reject"]: return None, "NOT COVERED: " + "; ".join(notes["reject"])
    conj = list(top_level_conjuncts(body))
    known_top = {n for n, s in named if s == "Root"} | {c[1] for c in conj if c[0] == "top"}
    not_attr = known_top | {n for n, s in named if s not in MAYBE_ATTRIBUTE} | \
               {c[1][1] for c in conj if c[0] == "not" and c[1][0] == "sig" and c[1][2] == "Attribute"}
    k = len(names)
    maybe_attr = [n for n in names if n not in not_attr]
    if not notes["holders"] and not notes["order"] and len(maybe_attr) <= 1:
        return k + len([n for n in names if n not in known_top]), "light: the %d named and the tops of the %d not known to be tops" % (k, len([n for n in names if n not in known_top]))
    if notes["holders"]: return 5 * k - 1, "full, with holders: 5k-1"
    return 4 * k - 1, "full: 4k-1"


def report(claims):
    print("%-26s %-6s  %s" % ("claim", "scope", "by case"))
    for name, cases in claims:
        rows = [case_scope(named, body) for named, body in cases]
        if any(r[0] is None for r in rows):
            print("%-26s %-6s  %s" % (name, "-", " | ".join(r[1] for r in rows if r[0] is None)))
        else:
            print("%-26s %-6d  %s" % (name, max(r[0] for r in rows), " | ".join("%d (%s)" % r for r in rows)))


N, C = "Node", "ComplexNode"
UDON = [
    ("UnderOneTop", [
        ([("n", N)], ("and", ("not", ("top", "n")), ("all", "t", ("or", ("not", ("top", "t")), ("not", ("above", "t", "n")))))),
        ([("n", N), ("t1", C), ("t2", C)], ("and", ("not", ("top", "n")), ("top", "t1"), ("top", "t2"), ("not", ("eq", "t1", "t2")), ("above", "t1", "n"), ("above", "t2", "n"))),
    ]),
    ("OneNameEach", [([("a", "Attribute")], ("holding", "a"))]),
    ("OnlyTheRootIsParentless", [
        ([("r", "Root"), ("n", N)], ("and", ("or", ("eq", "n", "r"), ("above", "r", "n")),
                                     ("or", ("and", ("top", "n"), ("not", ("eq", "n", "r"))), ("and", ("not", ("top", "n")), ("eq", "n", "r"))))),
    ]),
    ("EveryTopIsAnElement", [([("c", C)], ("and", ("top", "c"), ("not", ("sig", "c", "Element"))))]),
    ("ValuesAreNeverAlone", [([("v", "SimpleNode")], ("holding", "v"))]),
    ("RulesSame", [   # one case per rule that can fail while the other rule set holds
        ([("x", "SimpleNode")], ("holding", "x")),
        ([("x", "Element")], ("holding", "x")),
        ([("x", "Attribute")], ("holding", "x")),
        ([("r", "Root")], ("not", ("top", "r"))),
        ([("e", "Element")], ("or", ("and", ("sig", "e", "Root"), ("not", ("kindis", "e", "RootKind"))), ("and", ("not", ("sig", "e", "Root")), ("kindis", "e", "RootKind")))),
        ([("n", N)], ("above", "n", "n")),
    ]),
    # the three places the lemma stops, written the same way, to show the tool says no or counts honestly
    ("(nothing at position 4)", [([("x", N)], ("position", "x", 4))]),
    ("(K9 never under K1)", [([("a", "Element"), ("b", "Element")], ("and", ("kindis", "a", "K1"), ("kindis", "b", "K9"), ("above", "a", "b")))]),
    ("(a parent of p is no top)", [([("p", N)], ("all", "y", ("or", ("not", ("inside", "y", "p")), ("not", ("top", "y")))))]),
    ("(no element under q has attributes)", [([("q", N)], ("all", "y", ("all", "z", ("or", ("not", ("above", "q", "y")), ("not", ("inside", "y", "z")), ("not", ("sig", "z", "Attribute"))))))]),
]

if __name__ == "__main__":
    report(UDON)
    print()
    print("Note on '(K9 never under K1)': the count is for udon's rules as generated. With the schema rule of")
    print("specimens/u3d-kind-chain.als added, the lemma does not hold of the model at all, and this script does not know that:")
    print("it reads a claim, not the rules. tools/scope_report.rb is the half that reads the rules.")
    print()
    print("The scope is a number of nodes. As an Alloy command it is `for N but (N+1) Kind` (RootKind takes one atom of Kind's")
    print("scope; specimens/u10), unless the claim compares kinds only with the root's. And the light counts above assume the")
    print("generated rules as they stand: with 'values only under attributes' (an open question in the description; specimens/u11)")
    print("only the with-holders count, 5k-1, is argued to survive.")
