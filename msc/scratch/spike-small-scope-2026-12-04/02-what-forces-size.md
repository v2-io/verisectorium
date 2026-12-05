# What forces an instance to be large

*2026-12-04, spike lead (Claude Fable 5.2). The main file of this spike. Every claim says what it rests on: **run** (a specimen in `specimens/`, its whole output in `runs/`), **argued** (a derivation of mine written out here, checked by nobody else), **read** (a primary I read, named), **relayed** (from `lit/literature.md`, which an agent wrote from sources it tagged; I did not open the source), or **recalled** (my training, unchecked).*

## The question, restated

Alloy's `check` asks whether *facts and not-assertion* has an instance within a scope. So "this check needs a large scope" always means one thing: **the smallest instance of some sentence is large**. The sentence is facts-and-not-assertion when a real counterexample is being missed, and the facts alone when the model has no instances below some size and every check passes for that reason. They are the same phenomenon and are told apart only by running the facts alone.

There is a third thing that travels with these two and runs the other way: a counterexample that appears at a small scope and is not real (it vanishes when a scope is raised). I met one by accident (§5, the numeral) and the literature agent named the class; this file is otherwise about the first two.

## 1. When Jackson's reason is exactly right

Jackson's reason for the hypothesis is that a flaw is "some shape being handled incorrectly, and whether the shape belongs to a large or small instance makes no difference" (*Software Abstractions* p. 15; read). That is true, as a theorem, when an instance stays a legal instance after atoms outside the shape are deleted.

**Claim (argued; it is the classical result, see below).** Call a formula *downward* if, whenever it holds in an instance, it holds in every sub-instance (some atoms deleted, every signature and field cut down to the atoms kept) that still contains the atoms its free variables name. If facts-and-not-assertion can be written as "there are $x_1 \dots x_k$ such that $\psi$" with $\psi$ downward, then it has an instance if and only if it has one whose atoms are just those $k$ witnesses: each signature needs at most as many atoms as there are witnesses of that signature (plus its `one sig` constants). A `check` at that scope that finds nothing is a proof for every scope.

*Why.* Take any instance, keep only the witnesses. $\psi$ still holds because it is downward.

**What is downward**, in Alloy's terms (argued; the first six lines are what the random tests below exercised):

- a tuple of variables being in, or not in, a field or signature; equality and inequality of variables;
- `and`, `or`, `all`;
- call an expression *local* if it is built from fields and signatures with `+ & - ~ ->` only (no join, no closure): its value in a sub-instance is exactly its old value cut down. Call it *shrinking* if it is local, or built from shrinking expressions with join, `^`, `*`, `+`, `&`, `~`, or is a shrinking expression minus a local one: its value in a sub-instance is contained in its old value;
- "not (tuple in *shrinking*)": for instance `y not in x.^r`, and so `no iden & ^r` (acyclic);
- `no` and `lone` of a shrinking expression; *shrinking* `in` *local* (so `r.r in r`, transitivity, is downward);
- field multiplicities `set` and `lone`; `abstract`; subset signatures; `lone sig`;
- an upper bound on a count of a shrinking expression.

**What is not downward** (these are the exits, §2): field multiplicities `one` and `some` (and a bare `f: B` *means* `one`); `some x | …` or `some e` underneath an `all`; a tuple being *in* an expression that contains a join or a closure; a lower bound on a count; equality of two counts; `next`/`first`/`last` of `util/ordering` (though an ordered signature is forced to its exact scope anyway, so it behaves as a fixed set of constants, and comparisons by `lt`/`gt` among atoms that are all kept are unaffected).

**Tested (run).** Two random generators, `fuzz.py` and `fuzz_expr.py`, write models inside the downward class and compare `check` at the witness-count scope with `check` at that scope plus three.

| arm | models | same answer at both scopes | tight scope missed a counterexample |
|---|---|---|---|
| clauses, downward facts (`fuzz.py universal`, seed 2) | 400 | 400 (281 counterexample at both, 119 none at both) | 0 |
| clauses, plus one existence-forcing fact (`control`, seed 3) | 200 | 176 | 24 |
| expressions, downward facts (`fuzz_expr.py universal`, seed 2) | 400 | 400 (304, 96) | 0 |
| expressions, plus one existence-forcing fact (`control`, seed 3) | 200 | 200 | 0 |
| expressions, downward facts, tight scope one atom **too small** (seed 7) | 200 | 188 | 12 |

The clause arm gives each signature exactly its witness count, including zero. Two honest limits. The expression-level control arm found nothing, so by itself it does not show that arm could see a failure; the last row does (a scope one smaller than claimed is caught 12 times in 200), and the reason the control found nothing is itself the point of §3. And 800 random models are a search for a counterexample to my argument that found none, not a proof of it.

**This is not new** (read: Nelson, Dougherty, Fisler, Krishnamurthi, "Toward a More Complete Alloy", ABZ 2012, whole). Their Theorem 7 is "existential-free sentences are preserved under submodel", and the bound of "$n$ plus the number of constants" for sentences of the form exists-then-forall is Bernays, Schönfinkel and Ramsey's. Their paper goes further than my claim in one direction (§4) and does not cover one thing mine does: it is plain first-order logic, with no transitive closure. The rule that *negated* reachability is still downward, and so costs nothing, is my argument and the tests'; I recall the same observation from work on decidable reasoning about linked structures and have not looked for it.

A reading of the default scope follows (argued): `for 3` is complete for a downward model whose negated assertion needs at most three witnesses per signature. Counting witnesses is not counting quantifiers: `r.r.r.r in r` has one visible quantifier and five witnesses (§5, s1).

## 2. The three exits

Facts-and-not-assertion can leave the downward class in three ways, and each is something that makes atoms exist beyond the named witnesses.

1. **Existence under a universal.** "Every A has some B": `one`/`some` fields, `some` under `all`.
2. **Reachability asserted.** "y is reachable from x", "everything is reachable from the root", "the bad state is reachable": the path's interior atoms must exist, and no quantifier counts them.
3. **Counting from below.** `#e >= n`, `#a.kids = 2`.

Besides these there are sizes that are simply given and that no deletion can touch: `one sig` atoms, an ordered signature's exact scope, the integer bitwidth, the sequence length, the number of steps.

Exit 2 is the one I had not seen stated. `s5c` (run) has facts that are purely universal (a `step` may only hold between a number and its binary successor) and forces no atom to exist. The assertion is "full is not reachable from zero". Its smallest counterexample has $2^k$ numbers for $k$ bits (no counterexample at 7, one at 8; none at 15, one at 16 with sixteen distinct bit-sets; that file took 658 seconds, nearly all of it on the last two commands). So "facts are all universal" is not enough for the baseline; the assertion must also not assert a path. Every safety check of a state machine written with states as atoms is of this form.

## 3. Forced existence alone forces nothing: atoms must also be kept apart

**Claim (argued; supported by the control arms, not tested directly).** An exit inflates the smallest instance only together with something that stops the forced atom from being an atom already there. "Every node has a next" is satisfied by one node pointing at itself. Add "no node is its own descendant" and no finite instance exists at all.

The things that keep atoms apart, as met in the specimens: acyclicity; one-to-one-ness ("no child has two parents"); disjointness; a rule that makes the forced atom differ from its source in content (a successor has different bits); a signature with no atoms yet (nothing to collapse onto, which is why the clause control arm, which can give a signature zero atoms, found 24 misses and the single-signature expression control found none).

Evidence that one without the other is harmless (run): `folded` in s1 (the five-witness join chain has a two-atom counterexample when cycles are allowed, and needs five only when they are not); `unroll3` in s2 (four atoms on a cycle, five without); the expression control arm, where adding `some e`, `all x | some x.e` or `local in join` to 200 random models never once pushed the counterexample past the witness count.

## 4. How much, by kind

| kind | what the size comes from | growth in the length of the model | specimens (run) |
|---|---|---|---|
| **written out** | witnesses named or hidden in joins; an unrolling depth; an enumeration; a numeral | linear (a numeral: its value, which is exponential in its digits, but the tool's integers cap it first) | s1, s2, s3, s10 |
| **multiplied down a chain of signatures** | each atom needs several distinct atoms of the *next* signature | the product of the fan-outs along the chain; computable from the declarations | s4: one A needs 2 B, 4 C, 8 D |
| **generated within one signature** | a successor-like rule plus something keeping successors apart | $2^k$ for $k$ bits, each bit one more atom or one more line | s5a, s5b, s5c: 8 at 3 bits, 16 at 4 |
| **stacked** | a generated level used as the bits of the next | a tower: 1, 2, 4, 16, then 65536; each level adds about four lines | s6: counterexample at exactly 16 on the third level |
| **none finite** | forced existence, kept apart, with nowhere to stop | no scope suffices | s7: unsatisfiable at 1, 4, 8, 12 |

The second row is the one with a theorem behind it (read, Nelson et al.): turn each forced existence into a function from the atoms that force it; if no chain of such functions returns to a signature it started from, the number of nameable atoms per signature is finite and computable in cubic time, and that many suffice. Their paper notes the bound "can be exponential in the size of the sentence". s4 is that case by hand: the floor 1, 2, 4, 8 is the count of nameable atoms. The third row is what a cycle among those functions does when the atoms are kept apart, and the fourth is what it does when they are kept apart with nowhere to stop. What is recalled, not checked: that the general problem has no computable bound at all (Trakhtenbrot), which s6 only gestures at.

The floor under a model and the size of a counterexample are the same mechanism. s5a and s5b are one counter. In s5a every non-full number *must* have a successor, so the facts have no instance below $2^k$ and `run {}` says so. In s5b every number must be *reachable from zero*, so every prefix of the count is an instance, the model has instances at every size, and "never full" has a genuine smallest counterexample at $2^k$. **My first run of this spike was s5a and I read it as a large counterexample; it was a floor.** Only the `run {}` beside it shows the difference.

## 5. What Alloy itself does at these edges (run unless marked)

These are the "tacit knowledge" items. Several were already measured in `~/src/alloy-tutorial/TUTORIAL.md` (read whole; its passes 3, 4 and 6 cover the vacuity trap, lassos, integer wrap-around and the default of ten steps), and I do not repeat those.

- **A scope too small for the facts is silent.** s4 at the default scope: `run {}` is unsatisfiable and `check bogus` (an assertion false in every instance there is) reports no counterexample. Nothing in the output distinguishes this from a claim that held. The same for `#A = 5` under `for 3` (s10).
- **Declared constants raise a scope by themselves.** Five `one sig` under an abstract parent, or under a plain one, are all present under `for 3` (s10, s10b). So an enumeration never causes a floor; a *use* of it can (`Color in Thing.c` needs five Things and is unsatisfiable at 3).
- **A numeral that does not fit the integers wraps, silently, and produces a false counterexample.** `check { #A < 9 } for 3` reports a counterexample with at most three atoms (s3, `lt9at3`), because 9 is not among the default integers −8..7. With `5 Int` the answers are right: none at 8, one at 9. I guessed an error or a warning; there is neither.
- **Sequence length is its own scope** and follows the overall number: "every sequence is shorter than 4" passes under `for 3` and fails under `for 3 but 4 seq` (s11).
- **Steps: a behaviour must close into a loop within the bound.** With a counter that may stand still, "never full" for 3 bits has no counterexample at 7 steps and one at 8; for 4 bits the default (10 steps) finds nothing and 16 finds it (s8a). With a counter that must count and wraps, there is *no behaviour at all* below $2^k$ steps, so `check { always some On }`, false in the first state of every behaviour, passes at 7 steps and at the default (s8b). A deterministic system with one long cycle has a floor in the step dimension that the default does not reach.
- **Cost is lopsided, and differs sharply by dimension** (run; one machine, one evening, glucose). Sixteen steps of the temporal counter: about a second for the whole file. Sixteen atoms of the same counter as data: seven seconds for the reachable form (s5b, whole file), fourteen for the tower (s6), and 658 seconds for the universal-facts form (s5c), where the step relation is unconstrained in number and the path has to be found through a closure. Thirty-one atoms at five bits with the default solver did not return in five minutes (the first run of this spike, stopped). The prior Alloy fork recorded the same shape from the other side: an ordering stated as thirty "before" constraints "is a pigeonhole problem" (`../spike-formal-perspectives-2026-11-10/alloy/AS-A-HOME.md`; read). I did not measure enough to say more than: the scope at which a mechanism would show itself can be past the scope at which the tool answers.

## 6. What I did not do, and what I am unsure of

- The downward rules for expressions (§1) were tested only over one signature with two fields; the clause arm used two signatures. Nothing tested integers, `one sig` constants, orderings or the `lone`/count-upper-bound rules beyond `all x | lone x.e`.
- §3 is an argument with supporting runs. One direct test was run afterwards (`fuzz_expr.py`, seed 3, the same 200 models three ways): an existence-forcing fact alone, 0 misses; acyclicity alone, 0; both, 1 (`runs/fuzz/expr-both-3-198.als`). The direction is as claimed and one case in 200 is too few to count as support; random facts of these forms seldom force anything.
- The cost remarks rest on a handful of timings.
- Higher-order quantification, and atoms that stand for tuples or sets, are a further way size is forced (the prior Alloy fork paid $2^n$ atoms to say "for every set"; Jackson §5.4.2, relayed). No specimen here.
- The third direction, counterexamples that are not real at small scope, has one accidental specimen (the numeral) and is otherwise untouched.
- I have not read: Abadi, Rabinovich and Sagiv; Momtahan; Blanchette and Krauss; Kuncak and Jackson. Each bears on §1 and §4 and is in `lit/pdf/`.
