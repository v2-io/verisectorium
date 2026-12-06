# The pruning lemma for udon's tree

*2026-12-05, spike lead. The main new thing in this directory. Tags: **run** (a file in `specimens/` or `tools/`, output in `runs/`), **argued** (a derivation of mine written here, checked by no one else unless a later file says so), **read** (a primary, named).*

*Words that are mine and exist nowhere else: "pruning", "kept set", "step node", "meeting point" (the literature says least common ancestor), "pruning-stable". If any of this goes somewhere durable it should be restated in the model's words or the literature's.*

## Why something new is needed

The sibling spike's theorem (and the 2012 paper behind it) works by deleting atoms: if "facts and the claim fails" only needs the atoms it names, delete the rest. Udon's rules do not survive deleting atoms. Delete the holder of an attribute and the rule "an attribute has exactly one holder" is broken. Delete a middle child and the sequence has a hole.

But udon's rules survive a different operation. Delete a node **and hang what was under it from the nearest node that is left above**. A forest stays a forest. Every attribute still has a holder as long as the top of its tree was kept. What can go wrong is small and specific (two attributes with the same name arriving under one holder), and keeping a few more nodes prevents it.

## Setting

`specimens/u0-generated-udon-core.als`, which is `lower_alloy.rb tree.model.kdl` from udon's chikara spike, unedited. An **instance** is a finite instance of that file. In an instance every node has at most one holder (the node it is directly inside); a **top** is a node with none. Following holders upward from any node ends, after finitely many steps, at a top (finiteness and "nothing is inside itself"): the node's top. *x is above y* means y is in `x.^inside`. The **meeting point** of two nodes of one tree is the lowest node that is above-or-equal to both.

## The lemma

**Lemma (pruning).** Let M be an instance and W a set of k nodes of M, k at least 1. Let

- B = W, the holder of each node of W that has one, and the top of each node of W;
- K0 = B and the meeting point of every two nodes of B that are in one tree;
- K = K0 and, for every node x of K0 that is not a top, the **step node**: the node directly inside y on the way down to x, where y is the nearest node of K0 above x. (When y is x's holder the step node is x itself.)

Then K has at most 5k − 1 nodes, and there is an instance M′ whose nodes are exactly K, whose names and kinds are among M's, in which, for all x and y in K:

1. x has the same signature, the same kind (or none), the same value; if x is an attribute, the same name.
2. x is a top in M′ exactly when it is in M.
3. x is above y in M′ exactly when it is in M.
4. If y is directly inside x in M, it is in M′. (The converse fails: a step node acquires something that was only under it.)
5. x has no more things directly inside it in M′ than in M. If x is in K0 (every named node, holder, top and meeting point is), it has no more attributes and no more children, counted separately. (A step node that is not in K0 can end up holding as an attribute something that in M was deeper, having had no attributes in M.)
6. If, at the meeting point of x and y, the node on x's side and the node on y's side are both children and x's side is the earlier, the same holds in M′, and conversely. (x and y can both be children while one side at the meeting point is an attribute; then there is no order between them to keep. The first wording of this item said "if x and y are both children", which is not what the proof shows or the test checks; the independent reader caught it.)
7. Each node of W has the same holder in M′ as in M, under the same name if it is an attribute; if it is a child, its position is the number of its earlier siblings that are in K, which is at most its position in M.

If the holders are left out of B, items 1 to 6 hold and K has at most 4k − 1 nodes.

**Lemma (light pruning).** If at most one node of W is an attribute, the set K = W and the tops of W (at most 2k nodes) carries an instance M′ with items 1, 2 and 3. Nothing is claimed about order, positions or holders.

## Proof (argued)

*Closure.* K0 is closed under meeting points: the meeting point of two meeting points of members of B is itself the meeting point of two members of B (in a tree, the meeting points of a set form the set's closure in one step). The same holds for K: a step node c lies on the path from y to x, so its meeting point with any z is c (if z is under c), or the meeting point of x and z (otherwise), which is in K0.

*Each added step node carries exactly one kept node.* Let c be a step node that is not in K0, on the way from y down to x. Any other node z of K0 under c has its meeting point with x in K0 and under c or equal to it; it is not c (c is not in K0) and it cannot be strictly between y and x unless it is x, since y is the nearest K0 node above x. So the meeting point is x, and z is under x. And no other added step node c′ has c as its nearest kept node above, because the holder of a step node is in K0 by construction. So, in the kept set ordered by "above", c has exactly one node immediately below it (x), and the node immediately above c is its holder in M (y).

*It follows that* every node x of K other than a top has, as the nearest node of K above it, either its own holder in M, or a step node that carries only x.

*Building M′.* Keep each node's signature, kind and value. For x in K, not a top, let y′ be the nearest node of K above x.
- If y′ is x's holder in M: x is held the way it was. An attribute keeps its name. A child keeps its place in the order, and positions are renumbered 0, 1, 2 … among the children of y′ that were kept.
- Otherwise y′ is a step node carrying only x. If x is an attribute, y′ holds it under x's own name. If not, x is the one child of y′, at position 0.

*M′ satisfies the rules.*
- "Nothing is inside itself", and each node has at most one holder: by construction.
- "An attribute has exactly one holder and name", "a simple node has exactly one holder and position": a node that is not a top in M has its top in K, so it has a node of K above it and therefore a holder in M′. It is held exactly once.
- "A root has no holder": a root is a top in M and nothing in K is above it.
- "An element is a root exactly when its kind is the root kind": kinds and signatures did not change.
- `attributes : Name -> lone Attribute` (at most one attribute per name under one holder): the attributes held by a node of K0 in M′ were all held by it in M, where their names differed. A step node not in K0 holds one thing.
- `children : seq …` (positions are 0 to m−1 with no gaps): by the renumbering.
- Types: a holder must be a complex node. Every y′ above has something under it in M, so it is one. An attribute is held under a name and never as a child; an element or simple node as a child. A root is never re-hung since it has nothing above it. Udon's rules as generated put no other condition on what may hold what. **This is the step that is special to udon as it stands**, and it is less secure than I first wrote: the generated file itself carries an undecided question, "whether nil, int, float and bool may be an element's children or only an attribute's". Decided the second way, that is a condition on what may hold what, and the light lemma and the version without holders fail (see "Where it stops").

*Items 1 to 7.* 1 by construction. 2: tops of kept nodes were kept. 3: M′'s "above" is M's restricted to K, because each node hangs from the nearest kept node above it. 4: if y is directly inside x in M and both are kept, x is the nearest kept node above y. 5: a node of K0 holds in M′ only things it held in M; a step node not in K0 holds one thing, and in M held at least the first node on the way to it (which may have been held the other way: a child where M′ has an attribute, or the reverse). 6: the meeting point z of x and y is in K, and so are the nodes directly inside z on the way to x and to y (they are step nodes or already in K0), which keep their roles and their relative order. 7: the holder of w is in B.

*Counting.* Per tree containing j nodes of W: 1 top, j named nodes, at most j holders, at most j − 1 further meeting points (closing a set of 2j nodes under meeting points could add up to 2j − 1 in general; it is j − 1 here because the meeting point of a holder with anything is that holder or the meeting point of the named node it holds), and step nodes only for the holders and the meeting points (a named node whose holder is kept is its own step node; a top has none): at most 5j − 1. Summed over trees, at most 5k − 1. Without holders: 1 + j + (j − 1) + (2j − 1) = 4j − 1.

*Light pruning.* Hang each kept node from the nearest kept node above it, attributes under their own names, everything else as children in document order. Two attributes can only collide if both are in K; tops are never attributes; so with at most one attribute in W there is no collision. Items 1 to 3 as before.

## What it is good for

Call a statement ψ about named nodes **pruning-stable** if, whenever it holds of W in M, it holds of W in M′. Then:

**Corollary.** If "the claim fails" can be written as "there are k nodes (and possibly some names and kinds) such that ψ" with ψ pruning-stable, then the claim has a counterexample in some instance, of any size and with sequences of any length, if and only if it has one with at most 5k − 1 nodes (4k − 1 if ψ says nothing about holders or positions; 2k if moreover at most one of the named nodes can be an attribute and ψ is built only from the first bullet of the recipe below). A `check` whose scope admits every instance of that many nodes, and which finds no counterexample, is a proof for all finite sizes.

**From "that many nodes" to an Alloy command (corrected after the independent read).** `for N` is not quite "every instance of N nodes". It gives `Kind` a scope of N, and `one sig RootKind extends Kind` uses one of those whether or not there is a root, so N elements of N different kinds do not fit. `specimens/u10-kind-scope.als` (the reader's, rerun by me): a claim built only from the recipe's first bullet, one named node, lemma's number 2, has no counterexample under `for 2` and one under `for 3` and under `for 2 but 3 Kind`. So the command is `for N but (N + 1) Kind`, or, for a claim that never compares kinds except with the root's, the plain `for N` together with the remark that every kind but the root's can be erased from a counterexample. My first statement of this corollary said "a `check` at that scope" and was wrong by this one atom. `Name` has no such problem as long as ψ names no names directly. If ψ names m names or r kinds of its own (not through a kept node), the scopes for `Name` and `Kind` must be raised by m and r as well; I had written the command without that case, and the outside audit of note 33 (its `feedback-1.md`, section 4.2) pointed it out. Sequences, for the full lemma and the version without holders: the longest sequence in M′ is no longer than the longest in M (a step node can gain a child, but only something that was a child somewhere in M; my first wording, "pruning never lengthens a sequence", was false of a single sequence), so the result holds at each sequence scope separately, and a sequence scope of the node scope minus one covers every length. **For the light lemma this is false**, and I had it wrong until the same audit (section 4.1): a root with three attributes, each holding one element, has no sequence longer than 1; name the three elements, and light pruning hangs all three from the root as its children, a sequence of 3. So with the light count the sequence scope must be the node scope minus one, and "at any fixed sequence length" is not available. (Udon's checks were run at `3 seq` with a light count of at most 4 nodes, so they are unaffected.) A sequence scope above 7 needs `5 Int` or Alloy refuses the command.

A sufficient recipe for pruning-stable (argued; this is what `tools/fuzz_claims.py` generates). ψ is built with `and`, `or`, and `all y : Node | …` from:

- in either sign: signature membership; `no inside.x` (is a top); `y in x.^inside`; equality; "x and y have the same name" (`(ComplexNode.attributes).x`); "the same kind"; `no x.kind`. These are items 1 to 3.
- in either sign: `x in y.inside` where x is one of the k named nodes (item 7). Each use of this is why holders are in B.
- only un-negated: `y in x.inside` for any variables (item 4).
- only as upper bounds, and only for a named node x: `no x.children`, `lone x.attributes`, and the like; for any variable, only on everything directly inside it together: `no y.inside`, `lone y.inside` (item 5). These are for the full lemma only. The light lemma does not keep them (a top that held one thing can come to hold two named things), and nothing here tests them against Alloy.

Not on the list, and each is a real exception with a specimen below: the negation of "directly inside" between nodes neither of which is named; anything that says an absolute position; "x has some child" (unless the child is made one of the named nodes, which is always possible and costs one in k).

## Evidence

**The construction (run, `tools/prune_check.py`, tallies in `runs/prune-check.txt`).** My own representation of instances, so this tests the construction and the proof's bookkeeping, not Alloy. Every instance with up to 5 nodes (101,763 of them, in a numbering where a holder precedes what it holds), with every W of up to 3 nodes: 2,486,130 pairs, with holders and again without. 20,000 random instances of up to 40 nodes with random W of up to 4, each way. For every pair: M′ breaks no rule; items 1 to 7 hold for every kept node and pair; the size bound holds. The same for the light lemma. Three sabotaged constructions (no step nodes; no meeting points; light pruning with several attributes) each fail within the same runs, so the test can fail.

**The corollary against Alloy (run, `tools/fuzz_claims.py`, tallies in `runs/fuzz-*.txt` and in `README.md`).** Random ψ from the recipe above, over udon's generated model, checked at the computed scope and at that scope plus two. No disagreement in any arm. This is weak evidence and the README says how weak: the control arm, which lets "not directly inside" appear under a for-all, also found no disagreement in 200 claims, so the random arms have not shown that they can see a wrong lemma. The Alloy-side evidence that carries weight is `specimens/u9` (hand-built claims needing 4, 5 and 7 nodes, each with no counterexample one scope below), `tools/export_check.py` (Alloy accepts every pruned instance the Python test built as an instance of the generated model, and rejects deliberately broken ones), and the fact that Alloy does expose the misses in `u3c`, `u3d`, `u7`, `u10` and `u11`.

**What neither test is.** Neither is a proof. The exhaustive test covers instances of up to five nodes; the lemma is about all of them.

**The proof has now been read by one other mind** (`de-novo-feedback-1.md`): it re-derived the construction, that the result is an instance, items 1 to 7, both counts and the light version, and found no error in the lemma. It found the errors around it that are corrected above (item 6's wording, the missing reason in the count, the `Kind` scope, the sentence about sequences, the reach of the 2k clause) and the dependence on the open question. Its corrections have been read by nobody but me.

## What the lemma does and does not establish about udon's six checks

The reader's sharpest point, which I accept whole. Each of udon's six checks has a direct proof from the rules in a line or two (its report, section 4, has the table). For `UnderOneTop` that direct proof is the second paragraph of this file ("following holders upward … ends … at a top"), and the lemma's own proof uses it; so the lemma adds nothing to that claim, and the bounded check at scope 4 is exact only because of an argument that already contains the claim. For `RulesSame` the lemma cannot be used in the direction that assumes the hand-written rules without first knowing they imply the generated ones, which is the question. So the six checks are theorems whether or not anyone trusts this lemma, and what they show about it is only that its computed scopes are consistent with claims known true by other means. What the lemma establishes that nothing else here does is a decision procedure for a class of claims over this model: for a claim in the class, the check at the computed scope is right in both directions. The members of that class exercised here that are not obvious by inspection are the three in `u9`.

## Where it stops (each with a specimen, run)

| what | specimen | result |
|---|---|---|
| A rule tying a node's contents to its holder's. Kinds in a chain K1 to K9, "an element directly inside an element has the next kind"; claim "a K9 is never under a K1". The failure names two elements and uses only kinds and "under". | `u3d-kind-chain` | none at 7 (the lemma's 4·2 − 1) or 8, one at 9: the whole chain |
| The same with contents as a binary number (which names an element has attributes under), successor rule | `u3-schema-rule-breaks-pruning`, `u3b-…-3-bits` | two names: none at 7 nodes, one at 8 (four elements on the path, four attributes). **This one does not exceed the lemma's number when the count is done properly**: "has attributes under both names" names those two attributes as well, four named nodes in all, and 5·4 − 1 = 19. What it shows is the path: four elements for two names, and eight for three by the same rule (argued; the three-name run, `u3b`, answered "none at 11 nodes" and had not answered its second command after forty minutes when I last looked; `README.md` has its final state). To pass the lemma's number this way needs four names, which I did not try to run |
| A claim that states an absolute position: "nothing is at position 4" | `u3c-absolute-position` | none at 4 (the lemma's 5·1 − 1) or 5, one at 6: five children and their holder |

| The generated file's own open question, decided as "values only under attributes" | `u11-values-only-under-attributes` (the independent reader's, rerun by me) | "no nil exists" names one node, light number 2: none at 2, one at 3 (the nil, its attribute, the attribute's holder). By the reader's argument, which I have checked and agree with, the version with holders kept survives this rule (a value is only ever kept as a named node, and with its holder kept it is never re-hung), so the cost would be "always keep holders": 5k − 1 |
| Alloy's `Kind` scope | `u10-kind-scope` (the reader's, rerun) | not a failure of the lemma but of my first corollary: see above |

The first two are the same thing. Pruning hangs x from a node that was not its holder, and a rule of the form "if a is directly inside b then …" may then be broken. Udon's rules today have no such rule beyond "a holder is a complex node", so the lemma applies to udon's core as it is. A schema (udon's Part 4) is exactly a collection of such rules. What replaces the lemma there (argued, not built): instead of one step node, keep a shortest chain that the rules allow between y and x. Its length is at most the number of distinguishable states a node can be in, as far as the rules can tell: nine in the kind chain, 2ⁿ when the state is a set of n names. That is the sibling spike's counter, appearing inside a tree, and the number is computable from the rules.

The first run of `u3` found a counterexample at 7 that I had not intended: the path went element, attribute, element, and my rule only spoke of an element directly inside an element. The log of that run is kept (`runs/u3-…first-run-path-through-attribute.log`).
