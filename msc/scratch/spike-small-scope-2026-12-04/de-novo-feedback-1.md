# De novo feedback 1

*2026-12-04, 18:57 to 19:33 MST by the clock. An agent (Claude Fable 5.2) asked by the main session for an independent critical read of this directory, with no other briefing. Everything I ran or wrote is in `de-novo-1/`. The lead was still editing while I read: `02` and `fuzz_expr.py` changed at 18:58 and `DEBRIEF.md`, `05` and `README.md` at 19:21. I re-read the changed parts each time; this report is against the files as they stood at 19:24.*

Each finding says what it rests on, in the spike's own words: **run** (mine, in `de-novo-1/`), **read**, **argued** (by me, here, checked by nobody), **recalled** (training, unchecked).

## What I read and what I did not

Read whole: `README.md`, `DEBRIEF.md`, `00`, `01`, `02`, `05`, `proposed-next.md`, `run.sh`, all fifteen specimens, both fuzzers, every `runs/*.log` and `runs/fuzz-*.txt`, `lit/literature.md`, the keynote slide text, and `../spike-formal-perspectives-2026-11-10/alloy/m0.als`.

Read in part: Nelson et al. 2012 (abstract, introduction, related work, §6 through Theorem 10, the statements of Theorems 14 and 17 and Corollary 16); Jackson's book at the two quoted passages.

Not read: the other 41 PDFs; any of the 1,800 generated fuzz models as text; `~/src/alloy-tutorial`; the November spike's prose and its other `.als` files.

## What held

- **Every specimen result reproduces** (run). I reran all of them except `s5b-k5` with glucose into `de-novo-1/runs/rerun/`; the SAT/UNSAT column is identical line for line. For `s5c` I reran the 3-bit commands in the same pass and the two 4-bit commands separately (see finding 11).
- **The fuzz tallies are what the logs say, and the models regenerate** (run). I recounted all seven tallies from the per-model logs and got the same numbers. I regenerated all 1,800 models from the two scripts as they now stand (with `alloy` stubbed out) and every `.als` is byte-identical to the one in `runs/fuzz/`, so the later edit to `fuzz_expr.py` did not disturb the earlier arms.
- **The expression rules of `02` §1 survive a stronger test than the fuzzers gave them** (run). `de-novo-1/restrict_check.py` states each rule inside Alloy (an arbitrary subset `K` of atoms kept; each expression written twice, whole and cut down to `K`) and lets the solver search every instance up to a scope for a violation. 900 claims (180 local expressions, 180 shrinking ones including `*`, and 540 facts of the three allowed forms), at scope 4 for seed 11 and scope 5 for seed 12: no violation. The same file states the three things `02` says do not survive, and the solver refutes them about half the time (267 of 540 found false), so this test can see a wrong rule. The spike's own expression control arm could not (0 of 200), which the spike says. Limit: one signature, two fields, like the fuzzer it borrows its generator from.
- **The citations I checked are right** (read). Jackson p. 15 and p. 146, both verbatim. Nelson et al.: Theorem 7 as quoted; linear time is for membership (Corollary 16) and cubic for the bound (Theorem 17), so `02` and `proposed-next.md` do not contradict each other; "can be exponential in the size of the sentence" is verbatim; the paper has no transitive closure (no occurrence of the words).

## Findings, by how much they would change what Joseph takes away

### 1. The polarity of exit 2 is stated backwards for assertions, in four places

`s5c`'s assertion is `f not in z.^step`: it *denies* a path. Its negation asserts one, and that is what costs $2^k$ atoms. The fuzzer agrees with this (`fuzz.py`'s docstring: the assertion carries reachability "only un-negated (so its negation only says 'no path')"). But the prose says the opposite about the assertion:

- `02` §2: "the assertion must also not assert a path."
- `05`, G0: "The assertion must also not assert a path (s5c)."
- `DEBRIEF` point 1: "and the assertion does not claim that something is reachable."
- `DEBRIEF` point 2: "(b) a fact or the assertion says something *is reachable*", and then "denying is free".

What the specimens and the argument actually support: a **fact** that asserts a path leaves the class, and an **assertion that denies** one leaves it. An assertion that asserts a path, and a fact that denies one, stay inside. `de-novo-1/specimens/d3-polarity.als` (run) puts the two side by side over the same universal facts: "everything is reachable from the root" as an assertion has its counterexample at the two named atoms, and "nothing is reachable in more than three steps" has none at 4 and one at 5.

This matters for the sentence handed to Joseph about the November model ("depends on whether each use asserts a path or denies one, and denying is free"). Read literally, it tells him that a claim of the form "X is never reached" is the cheap kind. It is the expensive kind.

### 2. The way back into the class is in the literature report and not in the debrief, and it is the nearest thing here to "theorem-level checks"

`02` §2 says "Every safety check of a state machine written with states as atoms is of this form." Only the checks that go through a closure or a trace are. The same safety claim stated one step at a time (it holds at the start; if it holds before a step it holds after) names two states and denies nothing reachable. Beside universal facts, that is inside the spike's own class, so by the spike's own theorem the check at two atoms is a proof for every number of atoms.

`de-novo-1/specimens/d5-inductive.als` (run) is `s5c`'s counter made to step by two. "The lowest bit is never on in anything reachable from zero" in closure form can only ever say "none found". In one-step form it passes at `exactly 3 Bit, 2 Num`, the guard beside it shows that check is not vacuous, and a wrong invariant fails at the same scope. By `02` §1 that is a proof for every count of `Num` at three bits. It is not a proof for every count of `Bit`: the ordered signature is one of the "sizes that are simply given", and a bounded check never ranges over those.

None of this is new, and the literature agent brought it back: `literature.md` §4 (Zave: "Define an invariant and show that it is true of all reachable states ... AUTOMATED"), §5 (Ivy and mypyvy "keep verification conditions in EPR so that every counterexample to induction is finite and bounded in size"; "for safety properties the threshold is the reachability diameter"). So two statements in the lead's files do not sit well with the lead's own literature report:

- `02` §2, "Exit 2 is the one I had not seen stated", and `DEBRIEF`, "What I think this spike adds is the third way out". Exit 2 in the step dimension is the completeness threshold, and `s5c` is the same fact with states as atoms. What may be the spike's own is narrower: the rule that a *denied* closure is preserved under deleting atoms, which the spike says it recalls from elsewhere and I also recall (work on reachability in linked structures; unchecked by either of us).
- Joseph's third stated purpose was "a way to potentially get theorem-level checks in some setups". The debrief's answer to it is finding 1 of the debrief (the class). The stronger answer is the combination: the class, plus the standard rewriting that brings a reachability claim into it. That is what `proposed-next.md` #2 (i) is groping for when it asks "whether there is a useful middle".

(`DEBRIEF` also calls reachability "the third way out" in the short version and "(b)", the second, in the body.)

### 3. "Exactly three ways" is asserted in the debrief and disclaimed in `proposed-next.md`; I think the honest count is one, with a remainder

`DEBRIEF`: "outside that class there are exactly three ways for it to fail." `proposed-next.md`: "I have no argument that the list is complete." `02` §1's own list of what is not downward has more than three entries (equality of two counts, `next`).

An argument the spike could use (argued). Put facts-and-not-assertion in negation normal form. Its building blocks are then: a tuple in or not in a relation, `and`, `or`, `all`, `some`, closure un-negated, closure negated. Each is preserved under deleting atoms except `some` and un-negated closure. A join un-negated is a `some` (the middle atom). A count from below is a `some` (that many distinct atoms). An un-negated closure is an unbounded "or" of joins, so it is a `some` whose number of witnesses is not written down. So within first-order logic plus closure there is **one** exit, an existence not named at the top, and what the spike calls three exits are three ways of counting its witnesses: a fixed number per atom that forces them (which is what Nelson et al. turn into functions and count), an unwritten number (closure), and a numeral.

The remainder, which this argument does not reach: comparing two counts that both vary, integer arithmetic, quantifying over sets, and the given sizes.

One caution on any claim of completeness (recalled, unchecked): the classical converse, that every first-order sentence preserved under submodels is equivalent to a universal one, is a theorem about all structures and is known to fail when only finite structures count, which is Alloy's case. So a syntactic list of exits can be complete as syntax and still not capture every sentence that happens to be downward.

### 4. "Written out: linear in the text" is false once a definition is used twice

`02` §4, first row, and G0c (i). `de-novo-1/specimens/d1-doubling.als` (run): `fun r2 { r.r }`, `fun r4 { r2.r2 }`, `fun r8 { r4.r4 }`, and the claim `acyclic implies r8 in r` has no counterexample at 8 and one at 9. One more line (`r16`) and the counterexample is at 17 (found in three seconds). So witnesses hidden in joins grow as $2^n$ in $n$ lines, the same rate the table gives to "generated", with no forced existence in any fact. The `a16` check at 16, the "none below", I stopped after 29 minutes 47 seconds without an answer (the log says so), so for sixteen I have the counterexample at 17 and an argument, not a measurement, that there is none at 16. It is also one more case of the lead's cost remark: the "none" just below the threshold was out of reach where the "one" was immediate.

A smaller point on the third row (argued, not run): $2^k$ is not the ceiling for one level. With `bits: Bit -> Bit` in place of `bits: set Bit`, $k$ atoms give $2^{k^2}$ distinct numbers for the same amount of text. The tower is not needed to pass $2^k$; it is needed to pass every fixed stack of exponentials.

### 5. One of the rules in `02` §1 is false of the tool as the spike ran it

"An upper bound on a count of a shrinking expression" is listed as surviving deletion. `de-novo-1/specimens/d2-count-upper-bound-overflow.als` (run): fact `#A <= 2`, claim "any three A's include a repeat". No counterexample at 3 or at 7. At 8, with the default integers, Alloy reports one: eight atoms count as −8, which is at most 2. The same file shows `run { #A = 8 } for 8` satisfiable. So under default settings a larger scope finds a "counterexample" the witness-count scope did not, which is the event the fuzzers were built to look for, inside the class as `02` defines it. It is the spike's own `s3` finding (the numeral) arriving through a rule `02` §6 says was not tested.

With overflow forbidden (`-n`) the false counterexample goes away, and something else arrives (run, `de-novo-1/runs/s3-cardinality-literal.nooverflow.log`): `check { #A < 9 } for 9` then reports **no** counterexample, though nine atoms are allowed and are one. So the numeral has both failure directions depending on a command-line flag: a false alarm by default, a silent false pass with `-n`. `DEBRIEF` reports only the first.

### 6. §3 is closer to a definition than a claim, and the test added for it measures something that cannot see its main effect

"An exit inflates the smallest instance only together with something that stops the forced atom from being an atom already there." If the forced atom can always be an atom already there, nothing grows; if it cannot, something does. The content would have to be in the list of what stops it, and the list is open ("as met in the specimens") and ends in two entries wide enough to take anything: "differs from its source in content" and "a signature with no atoms yet".

That last entry is the ordinary case. In a model with more than one signature, a forced atom of another signature is new by typing alone. `sig A { f: B }` forces a `B` for the first `A`. The clause control arm shows it (24 misses in 200), and the November model shows how ordinary it is: `m0.als` (read whole) has fifteen `one` fields, every one of them into a different signature, against three closures. So the headline "forcing existence does nothing unless the forced atoms are kept apart" is true of one-signature models and is the wrong first impression of the models this repository has. The same count is why I would not keep "the one your own models use most" for reachability: on the one model I opened, exit 1 is used five times as often.

What I would say in its place (argued): the smallest instance has as many atoms as there are nameable things that the facts cannot make equal. Nelson et al. count the nameable things; keeping apart is whatever in the model refuses to make two of them equal. That is a restatement in their terms and it turns §3 from a second ingredient into the same computation done exactly.

On the "both" arm added at 18:58 (0 misses with forcing alone, 0 with acyclicity alone, 1 with both): the arm counts a miss only when a counterexample exists at the wide scope and not at the tight one. In one signature, forced existence plus "no cycles at all" mostly has no instance, or only the empty one, at any scope, and the tally files show it: both scopes agreeing on "no counterexample" rose from 85 of 200 (forcing alone) to 114 of 200 (both). The combination's effect went into the column the test reads as "same answer". A `run` of the facts at both scopes would be the observable for this.

### 7. `s5c`'s facts are "purely universal" only with `Bit` held fixed, and the theorem as written does not say that

`00` defines the baseline as having "no `some` quantifier that sits under an `all`". `s5c`'s one fact is `all n: Num | all m: n.step | succ[n, m]`, and `succ` begins `some b: Bit - n.bits`. By the letter of the spike's own class, `s5c` is outside it for a reason other than the closure.

The claim survives (argued): the `some` ranges over `Bit`, which is ordered and so present whole in every instance; deleting `Num` atoms and keeping every `Bit` preserves the fact. But that is a different theorem from the one in `02` §1, which deletes atoms from every signature. The one actually used by `s5c`, by my `d5`, and by anything with an ordering or an enumeration, is per signature: *downward in the signatures being cut, with the others held whole*. Nelson et al. and Momtahan both state their results per sort for the same reason. I would state it that way before anyone builds on it.

### 8. What Alloy does with a scope that contradicts the declarations: more than the spike found, and against the literature report

`02` §5: "Declared constants raise a scope by themselves." Three additions (run, `de-novo-1/specimens/d4*.als`):

- A scope *written out* too small is also overridden, silently: `for 3 but 2 Color`, with five `one sig` under `Color`, is satisfiable with five.
- So is `for exactly 3 Color`: satisfiable, five colours in the instance, no warning. "Exactly" is not exact here.
- With a non-abstract parent, the five constants use up the parent's whole scope under `for 3`: `some Color - (Red + ... + Pink)` is unsatisfiable at 3 and satisfiable at 6. Any claim about "the other colours" passes at the default for want of one.

`literature.md` §7 has the row "Declared constants and `one sig`s exceed scope: no instance; Analyzer warns or silently unsatisfiable" (from Jackson §5.4.1). The spike's `s10` and these runs contradict that for Alloy 6.2.0 from the command line, and neither file remarks on the disagreement.

### 9. Smaller things

- `02` §1: "`r.r.r.r in r` has one visible quantifier". It has none.
- `02` §2 says of `s5c`'s 658 seconds "nearly all of it on the last two commands"; `05` says "mostly on the *yes*". The log records one total for the file, so neither attribution can be recovered from what was kept. Finding 11 measured it and both are right.
- `README`: "the arm, count and seed in each tally's last line reproduce them." Three of the seven tally files have no such line (`fuzz-expr-apart-3`, `fuzz-expr-both-3`, `fuzz-expr-universal-7-tight-minus-1`), and the last needs `TIGHT_DELTA=-1` in the environment, which is recorded only in its file name.
- How much of the 800 actually pressed on the boundary: by the spike's own off-by-one row, the tight scope was tight in 12 of 200 expression models. For the clause arm nobody measured it.
- `DEBRIEF`: "2012 for Alloy's many-signature setting, with an algorithm." Nelson et al.'s related-work section (read) credits Abadi, Rabinovich and Sagiv with the many-sorted decidable fragment, "target[ing] Alloy in their examples", earlier and without the algorithms. The "with an algorithm" keeps the sentence true; the date alone would not be.
- `DEBRIEF` point 4 ends "one-to-one-but-not-onto has no finite instance at all, so everything passes at every scope." True, and worth one more clause for Joseph: `pigeon` is then a claim that is true in every finite world and false in the infinite one, so "passes at every scope" is here the right answer to the question Alloy asks. Whether that is the question one meant is the modeler's.

### 10. What I think the debrief should say differently

In its order:

- Short version: not "exactly three ways" (finding 3), not "the third way out ... is what this spike adds" (finding 2), not "the one your own models use most" (finding 6).
- Point 1: the assertion must not *deny* reachability (finding 1). Add that the class is per signature (finding 7) and that the count rule fails at default integers (finding 5).
- Point 2: fix the polarity in (b) and in "denying is free" (finding 1). Add the one-step form as the known way back in (finding 2).
- Point 3: say it is about one-signature models, and that between signatures typing alone keeps atoms apart (finding 6).
- Point 4: "written out" is linear only without reused definitions (finding 4).

### 11. Timing of `s5c` at four bits

Run (`de-novo-1/runs/rerun/s5c-k4n15.log`, `s5c-k4n16.log`): the two commands as separate processes, glucose, started together, with my unfinished 16-atom check from finding 4 also running. No counterexample at 15: 191 seconds. Counterexample at 16: 443 seconds. Both outcomes match the lead's, and the two together (634 seconds) are in line with the lead's 658 for the file. So for this specimen the "yes" cost more than twice the "no", the reverse of guess G5; in my `d1` it was the "no" that was slow, and for `s5b-k5` I only know that the "yes" was already answered and the "no" still pending when I first read its log. Three timings on a loaded machine, and I would not draw a rule from them.

## About the brief and the directory

- The directory did explain itself. `README.md`'s reading order worked, and the tags in `02` (run, argued, read, relayed, recalled) made it possible to aim: I spent my time on "argued" and on the places where "run" was carrying a general sentence.
- The one thing that cost me a re-read was that the files moved under me three times. A line in the README saying "still being edited as of HH:MM" would have been enough.
- The lead's `05` is unusually honest about its own two errors. The polarity slip (finding 1) is the same kind of error as the second of them: a correct run, read through the sentence one expected to write.
- What I did not try and would, with more time: a multi-signature version of `restrict_check.py`; the per-signature theorem of finding 7 stated and tested the same way; whether `m0.als`'s fifteen `one` fields, whose signature-to-signature arrows have no cycle that I can see, give a finite Nelson-style bound for its facts, which would be a first concrete answer for #2 on a model that matters here.

## Scope of this report

Treat the findings as the content, not the silence. I did not audit the literature report's claims beyond the Nelson and Jackson passages named above; I did not examine any generated fuzz model by eye; I did not check `s6`'s ordering predicates by hand, only that its runs reproduce; and I ran nothing with any solver but glucose.
