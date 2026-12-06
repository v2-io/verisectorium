# Corrections after the independent read

*2026-12-04, spike lead. `de-novo-feedback-1.md` is the read; this is what I did about each finding. I read the reader's specimens `d1` to `d5` and their logs myself before changing anything; I did not rerun them.*

| finding | what I did |
|---|---|
| 1. Polarity of reachability backwards for assertions, in four places | **Right, and the most serious.** My random tests had the polarity right and my prose had it wrong: an assertion that *denies* a path is the expensive one. Fixed in `02` §2 (now with a two-by-two table), `05` G0, and the debrief, which is rewritten |
| 2. The one-step restatement brings a "never reached" claim back into the class; exit 2 is the known completeness threshold; "every safety check with states as atoms" too broad | Accepted whole. Added to `02` §2 as "the way back in", and to the debrief as its own point. Removed the claim that the reachability exit was something this spike adds |
| 3. "Exactly three ways" asserted without an argument; one exit counted three ways, plus a remainder | Accepted; `02` §2 is restated that way with the argument credited, and the remainder and the finite-structures caution carried |
| 4. "Written out: linear" false with reused definitions | Accepted; `02` §4 first row and the debrief table. The $2^{k^2}$ remark is in the reader's report and not carried into mine |
| 5. Count-upper-bound rule false in the tool at default integers; `-n` reverses the numeral failure | Accepted; `02` §1 and §5, debrief |
| 6. §3 closer to a definition; typing keeps atoms apart between signatures; the "both" arm cannot see its effect; "the one your own models use most" unsupported | Accepted. §3 is now scoped to one signature, carries the reader's restatement, and the claim about the November model is replaced by the reader's count (fifteen `one` fields, three closures), which I did not recount |
| 7. `s5c`'s fact has a `some` over `Bit`; the theorem used is per signature | Accepted; the per-signature statement is now in `02` §1 |
| 8. Scopes written out are also overridden by declared constants; disagreement with the literature report unremarked | Accepted; `02` §5 says so and names the disagreement |
| 9. Smaller: "one visible quantifier"; tally files without their command line; the 2012 date | First fixed. The three tally files: their commands are `fuzz_expr.py apart 200 3`, `fuzz_expr.py both 200 3`, and `TIGHT_DELTA=-1 fuzz_expr.py universal 200 7`, recorded here since the files were not rerun. Debrief now credits Abadi, Rabinovich and Sagiv as the paper does |
| 11. Timing of `s5c` split | Carried into `02` §2 |

Not done: a multi-signature version of the reader's rule test; the per-signature theorem tested in its own right; the Nelson-style bound for `m0.als` (in `proposed-next.md`).

A note on the error in finding 1. It is the same kind as my misreading of the first counter: a correct run read through the sentence I expected to write. Both times the run was right and the sentence about it was wrong, and both times it was the sentence addressed to Joseph.

## After the cross-family audit (2026-12-06)

An audit by a different model family read all four spikes (`msc/notes/.archive/33-2026-12-06-small-scope-four-spikes.feedback-1.md`; its §5 is about this one). What I did:

| finding | what I did |
|---|---|
| The per-signature bound fails when scopes are written per sub-signature | Reran it (`specimens/e2-subsignature-scope.als`): right. `02` §1 and the debrief now say top-level signatures |
| A one-step check lowered through Alloy 6's time passes falsely on a forced cycle of three, and `run {}` does not warn | Reran it with a self-looping fourth state (`specimens/e3-one-step-through-alloy-time.als`): right. In `02` §2 and the debrief's point 4. "A check at two atoms" also now says what else has to be counted |
| My one-line account of the 2012 paper's test left out that a sub-signature is a way back to its parent, and that unpopulated signatures do no harm | Right; I had read the paper whole and dropped both. `02` §4 |
| `s6-tower`'s orderings are total only when no two atoms of a level carry the same set | Right; noted in `02` §6. The runs stand |
| The downward rules of `02` §1 re-derive | Nothing to do. Its remark that `x.r` for a kept `x` is local, not merely shrinking, is true and changes nothing |
