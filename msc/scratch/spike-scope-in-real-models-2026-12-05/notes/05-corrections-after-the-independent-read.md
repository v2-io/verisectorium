# Corrections after the independent read

*2026-12-05, written after reading `../de-novo-feedback-1.md` whole. The reader was a fresh agent given two sentences: the directory, and a request for an adversarial pass. It read the first version as committed at `c1a6758`. Everything below was done after its report. Nobody has read these corrections, or the second versions of the README and DEBRIEF, but me.*

## What the reader found, and what I did

I accepted all eight. On the fifth I first tried to strengthen the claim instead of withdrawing it; that attempt is described below, and it failed.

| # | the reader's finding | what I did |
|---|---|---|
| 1 | The time result (25 of 47 checks need 4 or more instants) is four model families; the hotel is counted thirteen times. | `b_shrink_table.py` now groups by family and reports by family: 4 of 10. The check-level percentage is gone from the README and DEBRIEF. The 22 checks written at overall scope 0 are left out of the ordinary-signature count. |
| 2 | Population B's failing checks are mostly demonstrations; shrinking follows eventualities down to degenerate counterexamples; a scope number is not the size of the instance. | The population table and finding 5 say what the population is. The shrink table flags `expect 1`, `Bad...` names, eventualities and overall-0 commands, and the eventualities are left out of the numbers. Finding 5 says scope numbers are not instance sizes. |
| 3 | Five of the 37 escapes answer an exercise that says "assuming 3 persons" and forbids closure; one is on a student-altered model. | Escapes are now 31 in 7 exercises; hand-unrolled closures 8, not 13. The Classroom five are described as what the exercise asks for. |
| 4 | The edge-of-scope sign is right 8 times in 108; the comparison group had 20 temporal exercises and 8 phantom ones from my grouping key; at `for 2` the sign cannot discriminate. | `a4f_authored.py` rewritten: an exercise is (challenge, label), its scope is the root model's, static sets only, altered rows out. 106 at the edge (7 leak), 79 not (0 leak). "Probably one short" is withdrawn in both documents and the table is shown by authored scope. I also ran the same test on the mutants, where I had not derived it: 11 of 71 against 11 of 166. |
| 5 | max(`m_true`, `m_false`) is not a floor (16.4% of errors show below it), predicts only modestly better than a constant, and half the "+2 excess" is one exercise where the reference's own structure needs three atoms. | Renamed and restated: it is the scope at which the reference is contingent, and below each of its two parts one direction of error cannot be caught. The "owned by the error" framing is gone. See the strengthening attempt below. |
| 6 | Two of the 16 late-caught mutants were artifacts: one from scoring a mutant on only the sampled subset of its checks, one from a rule that dropped a check entirely when it failed unmutated at a raised scope. | Ran the remaining 3,309 requests, so every mutant is scored on all its checks. Ran every unmutated check at the lowered scopes too. The rule is now per shift: a result at shift d counts only if the unmutated check passes at d. Result: 24 of 758, six families. "Forty times the student rate" is withdrawn. |
| 7 | The overflow false alarm does not need the `iff`: under `-n`, `check { s implies o }` reports a counterexample and `run { s and not o }` reports none. | Re-ran the reader's four commands, added them to the specimen with their results, and put the sharper statement in both documents with credit. (My gloss on those results, that a check and the run of its negation disagree, was wrong; `06-corrections-after-the-cross-model-audit.md`.) |
| 8 | The DEBRIEF's first bullet reads as if scope 4 were measured to be enough; almost every counted error was caught at an authored scope of 2 to 5. | The first bullet and the base-rate section now lead with the accepted answers and say what the table can and cannot show. "Scope 0 is the empty universe" is qualified. |

Small discrepancies it listed, all fixed: stale numbers in `notes/03`; one time-limited row that the platform recorded as wrong (now stated in finding 1); Production line inv5's scope changed between versions 2 and 3; 54 `run` commands never run, not 69; firewire's second check mentioned; the raise mode's limit on default-scoped signatures stated; the 818 altered rows disclosed.

## The strengthening attempt on finding 5, and how it came out

The claim under attack was: a number computed from the model alone says how much scope its errors need. The reader's Social network example showed why my number missed: it asks only whether the reference can be true or false at all, and not where the reference's parts first come apart.

So I tried a number that would see that. Mutate the reference predicate one token at a time; for each mutant find the smallest scope at which the hidden check tells it from the original; take the largest (`scripts/a4f_refmut.py`, 1,037 mutants over 208 exercises, run at scopes 0 to 6). Then score it against what the 45,575 real errors needed (`runs/a4f-refmut-test.txt`).

It covers 94.5% of errors at a mean waste of 0.69, against 92.3% and 0.62 for the constant 2. Plus one, it covers 99.73% against 99.72% for the constant 3. As a warning it fired on 1 of the 7 exercises that leaked and on 0 of 178 that did not.

That is a failed attempt, and I think the reason is informative. The needed scope in this population runs from 0 to 4 with 92% at 2 or less: there is next to nothing to predict. And what sets the tail is how deep a wrong answer was written out, which is the student's choice and appears nowhere in the model. No quantity computed from the reference can see it. The LTS exercise shows the limit exactly: every mutant of its reference is told apart by scope 2, its author checked at 3, and the answers that escaped need 4. So for single predicates over small models I would now say a model-side scope predictor is not there to be found, and I would not say that about models where the needed scope ranges widely (the expert models with time), where I did not try.

## What I found myself after the first version, before the reader's report arrived

- **Rows on altered models.** Running the lower-bound claim against every row turned up one row that showed below both of its exercise's numbers. The student had changed the signature declarations. 818 of 62,992 rows are like that (`scripts/a4f_altered.py`). The headline percentages move by at most a tenth of a point without them.
- **The edge sign did not carry over cleanly to the mutants**, which is the population I had not derived it from. (With the complete mutant run it shows a weak association, as in the table above.)
- **The address-book escape does not depend on Alloy 6 or on my syntax rewrite.** I ran the unmodified file under Alloy 5.1.0: `for 3 but 2 Book` unsatisfiable, `for 3 but 3 Book` a counterexample.
- **Population E.** Another project's score reports already hold a scope-by-scope comparison of machine-written models with references. Parsed, not run (README finding 9).

## What the reader did not check, in its own words

"The raw solver output behind the tables, except through the reports; `Drv2`'s shrink loop beyond reading it; whether `to_alloy6.py` preserves meaning; the temporal grid; the mutation operator's correctness; the 14 verdict changes in finding 6 the README leaves unresolved; anything in the first two spikes." And nothing I added after 19:25: the reference-mutation experiment, the completed mutant run and its new scoring, the family table, population E, and both rewritten documents.
