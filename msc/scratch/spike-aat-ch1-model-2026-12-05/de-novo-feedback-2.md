# Second independent read of the AAT chapter 1 model spike

*2026-12-05, from about 19:35 MST. By a fresh agent (Claude Fable 5.2), launched by the spike's agent with a two-line brief and no account of the work. The directory was being edited while I read it: I read the working tree, which was ahead of commit `6269840` in ten files (the corrections after the first reader's addendum). Everything I made is under `de-novo-2/`, plus this file. I changed no file of the spike's and nothing in ASF, and I committed nothing. Tags: **run** (a command of mine; tally in `de-novo-2/runs/*.txt`), **argued** (my derivation, written here, read by nobody else), **read** (a primary, named).*

## What I read, and what I did not

Read whole, by me: `README.md`, `DEBRIEF.md`, `chikara/NOTATION.md`, `chikara/loop.model.kdl`, `chikara/scope.model.kdl`, `chikara/model2.rb`, `chikara/lower2_alloy.rb`, all ten files in `notes/`, `de-novo-feedback-1.md` with its addendum, the brief (`../spike-small-scope-2026-12-04/briefs/spike-4-sent.txt`), the three shell scripts, every `runs/*.txt`, and the three files in `alloy-slow-declaration/`.

In ASF at `e7e4b450`: `scope-adaptive-system`, `scope-agency` and `post-causal-structure` whole, Working Notes included. The four definition segments from frontmatter to the heading "Incidental audit gold" in their Working Notes, and not past it. Four ledger items whole (`agentic-boundary-three-definitions`, `todo-nominal-denotes-opposite-scope-membershi-c7a1`, `influx-agency-condition-4-two-readings`, `influx-non-forkability-tier`).

Read in part: `gen/aat_scope.trace.als` (declarations and run rules), `gen/aat_loop.step.als` (all but about forty lines of assertions in the middle), six saved instances under `runs/out-aat_scope.trace/`, the sabotaged and adversarial models as diffs, ASF's audits by `grep` for "zero coupling" (the matching lines only), the sibling spikes by `grep` only.

Not read: `runs/*.log`, `chikara/orig/`, anything under `de-novo-1/`, the other saved instances, chapter 2 of ASF, Nelson et al. 2012.

I read `notes/08` before `de-novo-feedback-1.md`, so I knew the first reader's findings in summary before I had formed my own view of the size argument. On that topic this is a second read, not a cold one. The sections below that are furthest from the first reader's ground (3, 4, 5, 6, 10) are where this report is most independent.

## In short

The mathematics I re-derived holds. The lemma of `notes/45`, each row of its table, both directions of the tabular item, `notes/10`'s two claims, and Part 1 of `notes/30` are right as written. Every result line I compared between the write-up and `runs/*.txt` is reported as run. Ten false claims I wrote inside the stated reach were all caught at the lowering's computed size.

What I would change, in the order I would want to know it:

1. **Three of the examples have saved instances that are not the thing the example is named for** (**read**, **run**, §3). The witness for "a silent channel with uncertainty" is three copies of one law. The witness for "in, while the agent's own conduct shows nothing" is a run whose own conduct does the ruling out. The witness for "unreachable uncertainty" is two laws that differ only in the first-observation map, the model's own artifact. Faithful versions of all three exist and are found.
2. **The Working Note added to ASF about item (c) gives a repair that is not the repair** (**run**, §4). "Two or more states" is not sufficient. The sentence needs the rows to vary independently and each to be open; one state is the special case where no row can be open. The model's `tab` builds that assumption in, so its checks could not see it.
3. **"The model found five places" is not what the spike's own record shows** (**read**, §5). Four of the five are listed as guesses in `notes/00`, written before any model had produced a result. And the model made two decisions silently that ASF's ledger lists as open.
4. **"The place a relational model of this theory stops" was not attempted to be moved** (**argued**, one toy **run**, §6). The loop model already writes chance as an explicit draw. If the draw is read as uniform, counting draws gives weights without probabilities. The scope model drops the draw and keeps supports.
5. **Finding §2 of `notes/50` is worth more than the write-up says** (**read**, §7). Two ASF audits state that zero coupling and nominal agents are the same class, one of them in two files, and aligning the two terms is the stated direction of an open item. The spike's instance contradicts a sentence with that much repetition behind it.
6. **Six statements in the write-up do not match the files** (**read**, §2). The largest: the README says nothing was written outside the directory, and an ASF commit was.
7. **The slow Alloy declaration is slow in proportion to the number of integer atoms** (**run**, §10). With `but 1 Int` it answers in one second.

## 1. What I checked and found right

- **Reproduction** (**run**). The lowering in the working tree regenerates every file in `gen/` byte for byte (`diff -rq`; the one file it does not make is `aat_scope.complete22.als`, which `complete22.sh` makes). The counts are 33 claims and 20 examples. I reran the generated modules from my copy: see the foot of this file for how far that got.
- **The lemma** (`notes/45`: `Out` implies not `In`, with or without chance) (**argued**). Step 3 uses the second half of `matchedR` with the probe's pair on the left, which is available because `K -> K in c.E` gives both orders. Correct.
- **Each row of `notes/45`'s table** (**argued**). Correct, with one thing to add under §9: the row for (c) rests on an invariant that is no claim in the model.
- **The converse tabular argument** (**argued**). Correct. "Not visited before `k`" covers the steps before `t` as well, which the argument needs and has.
- **`notes/10` Claim 1 and Claim 2** (**argued**). Correct. Claim 1 needs less than the note says: see §8.
- **`notes/30` Part 1** against `gen/aat_loop.step.als` (**read**). The step module adds two rules the whole-run module lacks (no moment is its own successor; no start has a predecessor), and both hold of the embedding. `one sig Hist` is the one declaration that does not only forbid; it is harmless.
- **The lowering's text handling** (**read**). I looked for precedence and capture errors in how formulas are spliced: `given` is wrapped where it is used, `keeps` and `holds` are wrapped when read, stepped-field rewriting cannot match `om1` or `act`, and the variable names the lowering introduces (`t`, `tn`, `k`) are not used by any `always` or `step` claim. I found none.
- **Quotations** in `notes/50` against the segments (**read**). Exact.
- **The ASF commit** (**run**, **read**). `e7e4b450`: 12 lines added, none removed, three files, not pushed. `vsect check` reports the structure clean, with the same notice counts (364 notices, 336 lapsed checks, 2 unclassified edits, both for other segments) as on an exported copy of the commit before it. So the edits lapsed nothing, which `notes/50` says it did not verify. The accuracy of one of the notes is §4.

## 2. Statements that do not match the files

All small. Each is checkable in a minute.

- `README.md` line 3: "nothing was written outside this directory." ASF commit `e7e4b450` was written at 19:29. The foot of `notes/50` and `DEBRIEF.md` §6 say so. The README's first paragraph does not.
- `notes/08` §4: "`NotBoth` is no longer sourced to 'the predicate is a yes or no'." `chikara/scope.model.kdl` line 87 still has `from="scope-adaptive-system: the predicate is a yes or no"`, and so does `scope-sab1`. `notes/40`'s table was changed. The model was not.
- `DEBRIEF.md` §2 shows `CausalOrder_whole : check CausalOrder for 3 but 5 Chron`. The generated file and the run have `9 Chron`. The header says every Alloy fragment is from `gen/`. This is the bound the first reader showed was too small.
- `DEBRIEF.md`, short version: "at 2 to 4 moments". `ChronicaAlternates_start_c` is at 1.
- `README.md` point 2 and `DEBRIEF.md`: "the other two follow on paper." `notes/40` labels one of them (`ForkNeverPrefix`) "Bounded", with a paper argument beside it. The argument is right (I redid it: a chronica's depth is its step, so membership in another's past forces equality at that depth, and `ForkIsPermanent` read backwards does the rest). The label and the sentence should agree.
- `DEBRIEF.md` §11: "I report no timings as findings." `README.md` point 7 and `DEBRIEF.md` §8 report "about a hundred times slower" as a finding. On this machine at load 10 I measured 15 seconds against under one (§10). The factor depends on load and is not a hundred here.

## 3. Three examples whose saved instances are not what they are named for

The first reader said it had not checked the saved instances beyond one. I checked six (**read**: `runs/out-aat_scope.trace/<name>/*solution-0.txt`). In three I saw nothing wrong (`ResidualIsNotEnough`: two laws that differ in `T` and are matched, which I followed by hand for all three actions; `OutIsNotKeptUnderChance` and `AZeroCoupledRunWithChoice`, which I read without working through). Three are not what their names say.

**`ASilentChannelWithUncertainty`** is the only thing showing that `CarriesNothingIsOut` (item (e)) is not empty. Its saved instance has one state and three `Law` atoms with identical `T`, identical `h` and identical `h1`. The "uncertainty" is `not lone r.K@first` satisfied by three copies. Under the reading `notes/10` adopts (an atom is one kernel; only its support is recorded), three atoms with one support and chance in `h` are the coin of several biases, which the segment's item (e) puts *in* by name. Under the other reading they are one law and there is no uncertainty. Neither is "a channel that carries nothing, with something unknown". A faithful instance exists (**run**, `Q6_SilentChannel_LawsReallyDiffer`: functions for kernels, two possible laws that differ in `T`, a constant channel: found).

**`InWhileOwnConductShowsNothing`** is sourced to "an agent whose own policy reveals nothing it does not already know, while some other policy would". In the saved instance both probes run along the run itself (`Probe.along` is `Run$2` for both, and the example's `r` is `Run$2`), and that run's own observations rule out pairs at the third step. So its own conduct shows something, and no other policy appears. The first reader said the formula allows this; the saved instance is this. The `from=` line was amended ("Here only: its own conduct rules out no law"). `DEBRIEF.md` §5 still has the row "in, while the agent's own conduct shows nothing … found". A faithful instance exists (**run**, `Q5_InWhileOwnConductRulesOutNothing`: functions for kernels, the state always known, the set of laws left never shrinking, `In` at every step but the last: found). In the instance it found (**read**), the example's run keeps the same three laws at one known state at every step, and the two probes run along two other runs that take a different action. That is the shape of the segment's own example, something shown only after an action the agent never takes.

**`UnreachableUncertaintyExists`** is what shows `UnreachableDoesNotCount` (item (f)) is not empty. In the saved instance the two laws left have identical `T` and identical `h` and differ only in `h1`, the first-observation map. The region is all three states. So nothing is unreachable, and the uncertainty is about how an observation already made was made. That does meet item (f)'s general wording (a coordinate no continuation's observations depend on), by way of a coordinate the text does not have; it is not the case the item names, the transition law at pairs no policy can reach. `notes/50` §3 and `notes/60` report this same artifact for the first instance of a different example. Here it went unnoticed. A faithful instance exists (**run**, `Q7_Unreachable_TDiffersOffRegion`: a law left possible differs from the true law in `T`, outside a closed region: found).

**Underneath all three: nothing makes two `Law` atoms differ.** With functions for kernels a law is its fields, so two atoms with equal fields are one law twice. The model allows them, and they count as "more than one pair left" (**run**, `Q8_DuplicateLawsUnderDet`: found). Every claim of the form "… implies not `In`" is unaffected, because copies cannot be told apart. Every example that says "there is uncertainty" by counting pairs can be met by copies. A rule that laws with equal fields are equal is of the kind `notes/20` shows does not only forbid (two different laws must differ *somewhere*), and under chance it would be wrong for the adopted reading. So the repair is per example: say what differs.

What this changes. Not any "none". It changes how much the three "found" lines show, and it bears on `notes/60`'s sentence that the instances Alloy chose were poor illustrations: three of them were not instances of the idea their example is named for, and that was not looked at.

## 4. The note about item (c) that was added to ASF

`scope-adaptive-system`'s Working Notes now say (added by the spike, `e7e4b450`): "Item (c): one sentence needs 'two or more states' … With two or more states the sentence holds: argued for any number of states and actions, and solver-checked at exactly two states with one and with two actions."

The second sentence is true only under a condition the note does not state. `tab` in the model requires that any one row of a possible law can be changed to any state and the result is still possible. That is: the rows vary independently, and every row has every successor possible. The argument in `notes/45` uses it ("`tab` makes `m` possible").

Without it the sentence fails with two states (**run**, `Q1_CorrelatedRows_TwoStates`, instance read). Two states, one action, a shared channel that reads the state, two possible laws: every state goes to the first, or every state goes to the second. Every row is open: each has two possible successors. Start in the second state under the first law. After one step the agent is in the first state, has never been there, and knows the whole law. An unvisited pair is reached and the loop is out, with one pair left. `Q1b` is the plainer case: one row known by design, another open.

So the precise statement is the one the segment gives just before the sentence, as the note itself says: in while some reachable pair's row is not fixed by the history. "Visited" equals "fixed" exactly when rows are independent and each is open. One state is the case where no row can be open. The parallel sentence in the segment says "rows under independent Dirichlet laws", and "put instead on deterministic successor maps" can be read as inheriting the independence, in which case the only gap is that each row be open, and the note's "two or more states" is necessary for that and not enough for it.

This is a small thing about a small finding. It matters because the sentence is now in ASF with "holds" in it.

## 5. What the model found, and what the reading found

`README.md` point 6: "The model found five places where the text needs a decision or a word." `notes/50` is titled "What writing the model found in the text".

`notes/00` is headed "guesses before anything ran" and timed 18:05, "before the first model had produced a result". Its guess 3 names three places: the first observation's missing prior action, "nominal agent" against "zero coupling", and condition 4 against its Discussion. Its guess 4 is the one-state failure of item (c). Those are four of the five. The fifth (condition 3 follows from condition 4) is immediate from the words "there exist distinct actions".

So by the spike's own record, a careful whole read by an agent about to model found four of five, and the solver confirmed each with an instance afterwards. `notes/60` says something close to this about instances ("a good checker of examples you already suspect and a mediocre source of them") and says the one-state case was guessed. The README and the title of `notes/50` say the model found them. For Joseph's question about the instrument this difference is the substance: there is no evidence here that the solver found anything in the text that the reading had not, and no control (the same read without the intent to model) to say how much the intent to model sharpened the reading. ASF's own audits found two of the five by reading.

**Two decisions the model made without flagging, that ASF's ledger lists as open.** `notes/60` says the model's best service was "refusing to let me write a sentence until I had decided something the prose lets a reader slide past". Two places where it did not refuse:

- `item:influx-agency-condition-4-two-readings` says condition 4 "has an unbound state quantifier (in which Omega?) and no time index". The model answers this twice, differently. `Contrast[r1, r2, t]` is at one run's state and history at one step. `noContrast[l]` is over every state of a law. `ZeroCouplingHasNoContrast` and `ContrastThroughPerceptionAlone` use the first; `NoContrastButNotZero` uses the second. Both are reasonable. Neither `notes/50` nor a `gap` says a choice was made.
- The same item says passive observers are defined as $\lvert\mathcal A\rvert \lt 2$, which includes no actions at all, and that $\lvert\mathcal A\rvert = 1$ "is clean". The model takes the second without comment: every step has exactly one action chosen, so a world with no actions has no runs.

Neither is an error in the model. They are two more entries for the list the spike was making, and they show the instrument's refusal is not reliable: a formal language forces *a* decision, not a noticed one.

## 6. Where a relational model stops: not shown, because not pushed

`DEBRIEF.md`: "That blindness is the place a relational model of this theory stops inside chapter 1." `README.md` under "What was not done": "Probabilities."

The brief names four landings, one of them "a demonstrated no-go". "A relational model stops here" is a no-go, and it is stated, not demonstrated: I do not find an attempt to get past it. Here is why I think an attempt would get somewhere. All **argued**; one toy **run**.

By item (h′), and more simply by the definition of mutual information when finitely many worlds each have positive weight, membership is a yes or no about *equality*: the loop is in exactly when two pairs the history leaves possible give some block of the future different laws under some sequence of actions. No value is needed, only same or different.

The loop model already writes chance as an input: `T` and `h` take a `Noise`. Nothing in it says the draw is uniform. If it is read as uniform over the `Noise` atoms, a kernel's weights are counts of draws. The coin of bias one third against the coin of bias two thirds is three draws, one or two of which give heads. "Same support, different kernel" is then a sentence with a count in it and no probability (**run**, `de-novo-2/coin-counting.als`: `CoinSameSupportDifferentKernel`, found). And the sentence of `def-observation-function` that neither model can state, that two ($h$, noise) pairs inducing one kernel cannot be told apart, has a one-step form: if one law is the other with the draws renamed, the counts agree (`RenamedDrawsSameKernel`: none).

That toy is one state, one action, one step. It shows the sentence is sayable and nothing more. A scope model on this footing would say `In` as "some action sequence and some observation sequence that two possible pairs produce from different numbers of draw sequences", which needs counting over tuples of draws and would be expensive. I did not build it, and I do not know how far it runs. What I am confident of is narrower: the spike's stopping place is where the *support* reading stops. For any finite set of kernels with rational weights the membership question is still a question about counts of draw sequences (a finite one for any fixed number of steps), and the spike's own loop model has the piece that would carry it. What would stay out of reach is what `notes/60` already names: the value, the rates, continuous priors.

**The two models are two models.** Related, and not said anywhere: `scope.model.kdl` does not build on `loop.model.kdl`. It has no policy, no chronica (a history is a comparison of observation and action sequences in `sameHist`), and no noise. Nothing states that a run of the first projects to a run of the second (a scope law's `T[x][a]` being the set of values of a loop law's `T[x][a][n]` over draws). So the five claims proved of the loop are not available to the scope model, and "chapter 1 as a model" is two models that share type names. For a model meant to be thought with, the bridge is the first thing I would add, and the noise it would carry across is what the paragraph above needs.

## 7. Finding §2 has more behind it than the write-up says

`notes/50` §2 and the ASF note say "nominal agent" is strictly wider than "zero coupling", against one Working Note and the direction of one open naming item.

In ASF's audits (**read**, by `grep`, the matching lines only):

- `audits/AUDIT-WORKING-472913/08-post-causal-structure.md`: the finding (F3) that the Working Note the spike quotes was lifted from; it proposes aligning "nominal agents" to "zero-coupling agents".
- `audits/AUDIT-WORKING-731548/08-post-causal-structure.md` line 11: "this segment's 'Zero coupling' is what `#scope-agency` calls 'nominal agents' … Endorse F3 at full strength."
- `audits/AUDIT-WORKING-731548/verify/05-agency-condition4-verdict.md` line 42: "(they denote the same class)".

So the equality has been asserted by two audits, the second also in its verification pass, and is the stated direction of a finding the corpus calls certified. The spike's instance (an action that moves the state where it never shows) refutes it, and `scope-agency`'s own Discussion describes the case. I agree with the finding. I did not read those audits whole, so I cannot say none of them noticed the gap elsewhere; within the lines `grep` returned, none did.

One thing the ASF note could point at. Its second consequence says the coupling strengths are defined by effect on the state and scope membership by effect on what is observed, and the list "has no row" for the mixed case. `item:influx-agency-condition-4-two-readings` already carries a candidate that types this: "three action targets, world / channel / self", with a split of the contrast "into a world part and a channel part". The spike's instance is the case where the world part is positive and what reaches the channel is nothing. The note would be more useful to whoever takes up that item if it named it.

## 8. Claim 1 of `notes/10` does not need item (h′)

`DEBRIEF.md` §10 lists as something not to lean on: "`notes/10`'s claim that In is exactly the segment's predicate when every kernel is a function. It leans on item (h′) as stated, which neither the reader nor I re-derived."

It does not need to (**argued**). On finite state, observation and action spaces there are finitely many kernels whose entries are all 0 or 1. If every kernel is a function almost surely, $\pi_0$ sits on finitely many (first state, law) points, each with positive weight. The posterior given a history of positive probability is then a finite distribution on the pairs the history leaves possible, each with positive weight. A mutual information between a finite variable and anything is zero exactly when the conditional law of the other variable is the same at every value of positive weight. That is the statement Claim 1 uses, and it is the definition, with no topology and no supports of continuous measures. Item (h′) does its work when the possible laws form a continuum. For the infinite stream: its information is positive exactly when some finite block's is. For adaptive continuations: fixed action sequences suffice, because the probability of an observation sequence given the actions taken before each observation does not depend on how the actions were chosen.

So that item can come off the list in §10 of the debrief, or stay with a smaller reason.

## 9. The size argument, and the brief's question

**Evidence in the one direction runs can give it** (**run**, `de-novo-2/loop-mut.model.kdl`, `scope-mut.model.kdl`). Runs cannot test the size argument on true claims: a true claim has no counterexample at any size. They can test it on false ones. The spike has three sabotaged models and the first reader's two false claims that reach too far. I wrote ten false claims that stay inside the stated reach (at most one field past a stepped field; no closure, quantifier or definition), six in the loop model and four in the scope model, and ran their step checks at the size the lowering computed. All ten were caught there. Three of them (`M1`, `M5`, `N1`) are true at a first step and fail only across a step, so they exercise the inductive check and not only the start check. Ten of ten is small and I chose the ten. It is evidence of the right kind, and there was none of it before beyond the three sabotages.

**An invariant the tabular theorem uses and the model does not state** (**run**). `notes/45`'s row for (c) says "a law left possible agrees with the true law on every visited pair". That is an invariant of `K`. It is no claim in the model and no check covers it. I ran it over whole runs (`Q2_VisitedRowsFixed`: with functions for kernels and a shared channel that reads the state, the state is known and every law left agrees with the true law on every visited pair; none at 3 of each kind over 4 steps). It needs no product condition. It is bounded, and it has a two-line induction. It could be an `always` claim if `visited` were carried as a stepped field.

**The `Reason…` checks were not asked the brief's question.** The brief: "ask of each check whether it can be a proof and at what size." The four `ReasonWhen…` claims have no runs and no steps in them, and they are left as "bounded checks … at 4 of every kind". They are the claims in the directory closest to the first spike's cheap case: a for-all statement about a static structure. What stands between them and an exact size is one thing, that every `T` set and every `h` set has a member, which is a rule that makes something exist. The spike's own repair applies (assume the existing half only where the claim uses it: here, of the one pair and action the failure names). I did not carry it out, so I do not claim sizes. I note that the question was the spike's to ask and these were skipped.

**A pointer the sibling already holds.** `notes/30` says it knows Nelson, Dougherty, Fisler and Krishnamurthi 2012 only from two debriefs. `../spike-small-scope-2026-12-04/lit/literature.md` records that paper as giving "a linear-time membership test and a cubic-time bound computation" for a fragment. That is the thing `DEBRIEF.md` §7 says a lowering that owned its formulas could do. The text test in `reaches_past`, broken twice, is a hand-made approximation of a published procedure nobody in this spike read. I have not read it either.

## 10. The slow declaration

`README.md` point 7: a field with three or more arrows and a count on the last is about a hundred times slower.

The cost follows the number of integer atoms in the universe (**run**, `de-novo-2/runs/slow-declaration.txt`, load about 10):

| the same declaration and check, scope 2 | integer atoms | seconds |
|---|---|---|
| `for 2 but 1 Int` | 2 | 1 |
| `for 2 but 2 Int` | 4 | 1 |
| `for 2 but 3 Int` | 8 | 3 |
| `for 2 but 4 Int` (and `for 2`, the default) | 16 | 14, 15 |
| `for 3 but 1 Int` | 2 | 3 |
| two arrows, or the count as a fact, default integers | 16 | 0, 1 |

What is measured: the time grows with the bitwidth and is gone at bitwidth 1. What I infer and did not verify: the count on a declaration of that shape is translated with a quantifier ranging over the whole universe, integers included. Either way there is a second workaround that keeps the declaration: bound `Int`. No model here uses integers. "Three or more" was measured at three only.

## 11. Smaller things

- `LaterChanceChangesOnlyLater` and the other loop examples I did not check as instances.
- `Q4_KnownLaw_Chance_TwoPairs_Out` (**run**, found): one known law, chance, two pairs left, `Out`. This is `notes/10`'s point that under chance `Out` means only "nothing can be ruled out", in the case of a known law, where one might have hoped it meant more. Whether the segment calls that loop out depends on weights the model lacks. It adds nothing new.
- `notes/40`'s header says results are "from `runs/*.txt` of the last full run". The `runs/*.txt` on disk are timed 19:24 to 19:34 and match the tables.
- The step module's `whole` covers plain exactly-one fields only. Maps declared exactly-one on other kinds (`Law.T` in the loop model) are weakened and nothing restores them. That makes the step checks prove more than needed, so it is sound; `NOTATION.md` could say it.
- The ASF notes point into `~/src/verisectorium/msc/scratch/`. A scratch directory in another repository is a soft thing for canon's Working Notes to point at.

## What I did not do

- Read any solver log, or the generated modules to the end.
- Check the saved instances of the loop model's examples, or more than six of the scope model's.
- Read the ASF audits whole. §7 rests on matching lines.
- Build the counting model of §6. One toy.
- Derive sizes for the `Reason…` checks.
- Re-derive `notes/40`'s partition-refinement section; the lemma makes it unnecessary.
- Anything on chapter 2.
- A cold read of the size argument (see the note at the top).

Treat the findings above as this report's content and its silence as silence.

## Reproduction, as far as it got

**Run**, from `de-novo-2/gen/` (my regeneration, byte-identical to `gen/`), one command at a time with glucose, at load 5 to 7:

| module | commands | same result as the spike's `runs/*.txt` | timeouts |
|---|---|---|---|
| `aat_loop.step` | 13 | 13 | 0 |
| `aat_scope.step` | 18 | 18 | 0 |
| `aat_loop.trace` | 9 | 9 | 0 |
| `aat_scope.trace` | 44 | 44 | 0 |

So all 84 results in those four tallies came out the same. Not rerun by me: the three sabotaged models, `loop-adv`, and `complete22.sh`.

My own probes, each with its tally in `de-novo-2/runs/`: `scope_probes.txt` (Q1, Q1b, Q2, Q4), `scope_probes2.txt` (Q5 to Q8), `aat_loop_mut.step.txt` and `aat_scope_mut.step.txt` (the ten false claims), `coin-counting.txt`, `slow-declaration.txt`. `de-novo-2/all.sh` is the order they ran in. A first pass was stopped by me four minutes into `Q3_live` (three states, one action, all 27 successor maps) and Q3 was moved to the end.

Q3 (both tabular directions at three states, which the spike ran at two only): the instance search showing the size is not empty answered after 286 seconds (`Q3_live`, found). The two checks were still running when this was written, each under a 600-second limit. They are not results. Whatever they come to, a `TIMEOUT` included, is in `de-novo-2/runs/scope_probes_q3.txt`.

## Beside the task

- The brief I was given named no order to read in, and I took `notes/08` early. If a second reader is meant to be cold on what the first found, the entry file could say "read `de-novo-feedback-1.md` and `notes/08` last". The README's order puts them second.
- `runs/out-*/` is ignored by the spike's `.gitignore` only at its own level; `de-novo-2/` has its own.
- `aspectus` on the spike directory: no anomalies.
