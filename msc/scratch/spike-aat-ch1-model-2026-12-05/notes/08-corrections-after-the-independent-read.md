# Corrections after the independent read

*2026-12-05, late evening. `de-novo-feedback-1.md` is the reader's report; I read it whole. For each of its points: what I checked myself, and what changed. The first commit of this directory (`35588d7`) is the state it read.*

## 1. The lowering does not compute the size at which a step check is exact (its §1)

Right, and the most important correction. `computed_step_scope` counts field values from the declarations and adds a constant; it is never given the claim. I had written, in three places, that the lowering "computes the size at which it is exact".

Checked: I read the function again; the reader's description is exact. I took its specimen into `chikara/loop-adv.model.kdl` and ran it: `NoDeepPast_step_c` none, `NoDeepPast_step_live` found, `NoDeepPast_whole` none (`runs/aat_loop_adv.*.txt`). The claim is false.

Changed:

- `chikara/lower2_alloy.rb`: a crude test of each claim's text (`reaches_past`), and a report that says `SIZE NOT ESTABLISHED` or `SIZE BY HAND` with the reason, and never says a size is exact. It marks the specimen. It is a test on words and would miss a reach hidden some other way.
- `chikara/model2.rb`: an `always` claim's `given` may no longer name a stepped field (the reader's smaller point).
- The sentences in `README.md`, `DEBRIEF.md` (§3, §7, the short version), `chikara/NOTATION.md` and `notes/30`.
- `notes/30` and `notes/40` now say that every claim counted as a proof also has a direct proof of a few lines, so passing is not evidence for the size argument; and that the encoding cannot translate a claim about three runs at its computed size.

**Addendum, after the reader looked at this change.** It broke the new test with a second false claim (`de-novo-1/loop-adv2.model.kdl`: a map applied twice with different arguments reaches two states past the count; none at the computed 4 states, found at 5; the report had printed the favourable line). I took the safer of its two suggestions: the lowering no longer prints a favourable line from a text test at all. Where the rules only forbid and the test notices nothing, it prints `SIZE NEEDS THE CLAIM READ BY HAND`. The test also now notices map applications. The reader's further point, a field followed once from each of two moments (two atoms where the count allows one), has no specimen; none of the eleven claims does that (I looked again: the only claims that follow a field past a stepped one are `ChronicaExtends` and `ChronicaAlternates`, each about one run, each reaching one chronica, one action and one observation past the field values. **That count was wrong for `ChronicaAlternates`, as a cross-family audit showed on 2026-12-06**: its step form follows `prev` and `did` from the chronica at both moments, which by the words alone is two chronicae and two actions past the field values. See the last section of `notes/09`.).

## 2. An empty result (its §2)

Right. `In` at the last step is always false, so a claim "… implies not In" whose hypothesis can be met only at the last step says nothing. `TabularInMeansUnvisitedReachable2` at three steps was that.

Changed: both tabular claims of that direction run over four steps; two examples (`TabularHypothesisBeforeTheEnd`, `…2`) show the hypothesis met before the last step. `notes/40` states the hazard.

## 3. `5 Chron` (its §3)

Right: at 5 chronicae and exactly 3 steps, two runs cannot differ from the first step. The loop model's whole-run checks now run at `3 but 9 Chron`.

## 4. What a `Law` atom is, and what `Out` means under chance (its §4)

Right. `notes/10` described an atom as "the support" and then used two atoms with one support. The account that makes the claims mean something is: an atom is one kernel pair, of which the model records only the support. Under it, with chance, `Out` can hold of a loop the segment calls in (the reader ran one).

Changed: `notes/10` states the account and has a table of what each result not under "every kernel is a function" says about the segment. `CarriesNothingIsOut` is marked: under chance its hypothesis includes a case item (e) puts in. `NotBoth` is no longer sourced to "the predicate is a yes or no". The three examples that show something `Out` now require functions for kernels (`ResidualIsNotEnough`, `OutOnOneRunInOnAnother`) or one pair left (`RenewalReenters`). `InWhileOwnConductShowsNothing` says in its source line that it shows only that the run's own conduct rules out no law. The scope model has a `gap` for the account.

## 5. The ledger (its §5)

Right, and a failure of mine: ASF keeps an open ledger, its orientation file says to run `vsect` on arrival, and I did not.

Checked: I ran `vsect open` and read `items/influx-agency-condition-4-two-readings.md`, `items/todo-nominal-denotes-opposite-scope-membershi-c7a1.md` and `items/influx-non-forkability-tier.md` whole.

Changed: `notes/50` §1 says it is that item and what the item has that I did not, including Joseph's 2026-04-01 decision. §2 is marked as the one finding not found there, against the naming item's proposed alignment. A new §6 says what `ForkIsPermanent` is not, and the loop model has a `gap`. `README.md` and `DEBRIEF.md` no longer present §1 as the headline.

## 6. The membership items can be proofs (its §6)

A strengthening, and the best thing in the report. I had stopped at "bounded, and a proof would need a new word in the notation". That was a soften I had not earned: I had not tried to prove them.

Checked: I re-derived the lemma and each row of the reader's table, and the converse tabular argument, before writing them into `notes/45`. I found no error. I knew the conclusion while doing it.

Changed: `notes/45` (new). Five claims in `chikara/scope.model.kdl` state the relation for an item as a check with no runs (`ReasonWhen…`), one of them a control that fails. `notes/40`'s labels for the membership items, `notes/20`'s paragraph about "unfolds beside", and `DEBRIEF.md` §5 and §7.

Not done: the lemma is not a check. Stating it needs a probe.

## 7. Smaller points (its §7)

- **The "hang".** Right; it answers in about 40 seconds. Directory renamed `alloy-slow-declaration/`, and the sentences in `README.md`, `DEBRIEF.md`, `chikara/NOTATION.md`, `notes/05` corrected. I did not rerun the reader's timing.
- **"Everything … is a proof" was five of seven.** Corrected in `README.md`, `DEBRIEF.md`, `notes/40`.
- **"Size by hand" on six claims, argued for two.** The reader argued the other four; `notes/30` now has that and my agreement.
- **`scope-sab1` was an older cut-down copy.** Remade from the current model with one rule changed; its header says only the step module is run.
- **What `loop-sab1` shows.** "A circular definition within one step" in place of "a cause running backwards" (`DEBRIEF.md` §2).
- **`HousingTwin`.** `DEBRIEF.md` now says the equal histories are by hand and what the example asserts.

## What the reader did not do, which therefore still rests on me alone

It did not read the solver logs or the whole-run modules to the end, checked one saved instance, and got little above the computed sizes. And nothing written after its report has been read by anyone else: this file, `notes/45`, the changed models and lowering, and the Working Notes added to ASF.
