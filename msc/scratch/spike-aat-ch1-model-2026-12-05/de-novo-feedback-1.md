# Independent read of the AAT chapter 1 model spike

*2026-12-05, evening. By a fresh agent (Claude Fable 5.2) launched with a two-line brief and no account of the work. Everything I made is under `de-novo-1/`; I changed no file of the spike's and nothing in ASF. Tags: **run** (a command of mine, tally in `de-novo-1/runs/*.txt`), **argued** (a derivation of mine, written here, read by nobody else), **read** (a primary, named).*

## What I read, and what I did not

Read whole, by me: `README.md`, `DEBRIEF.md`, all eight files in `notes/`, `chikara/NOTATION.md`, `chikara/loop.model.kdl`, `chikara/scope.model.kdl`, `chikara/model2.rb`, `chikara/lower2_alloy.rb`, `gen/aat_loop.step.als`, `gen/aat_scope.step.als`, every `runs/*.txt`, every `gen/*.report.txt`, the three shell scripts, the three files in `alloy-hang/`, the brief (`../spike-small-scope-2026-12-04/briefs/spike-4-sent.txt`), and the sibling's `10-the-pruning-lemma.md` and `08-corrections-after-the-independent-read.md`.

In ASF at `68f68644` (the commit `notes/50` quotes; nothing has changed since): `scope-adaptive-system`, `scope-agency` and `post-causal-structure` whole, Working Notes included. The four definition segments whole, with one caveat: I printed them with lines cut at 3,000 characters, so a longer line (if there is one, it is in Working Notes) lost its tail.

Read in part: the two `gen/*.trace.als` (declarations, the rules, and the first assertions; not every assertion); the three sabotaged models as diffs against their originals; ASF's open ledger (`vsect open`, searched by keyword, the matching items read whole); the first spike's `DEBRIEF.md` (its section 1 only); one saved instance (`RenewalReenters`).

Not read: `runs/*.log`, `chikara/orig/`, the other saved instances, the sibling spikes beyond what is named above, and anything in ASF past chapter 1.

## In short

The lowering reproduces `gen/` byte for byte, and every result I compared between the tables in `DEBRIEF.md` and `notes/40` and the lines of `runs/*.txt` is reported as it was run. Where the prose around a result says more than the run shows, it is listed below. The eleven claims counted as proofs are true: I re-derived each by hand in a few lines, and the size argument in `notes/30` is right for those eleven. The relational reading in `notes/10` holds up against the segment as far as I could push it.

What I would change before anyone leans on the write-up:

1. **The lowering does not compute the size at which a step check is exact. It computes a size from the declarations and never reads the claim.** A false claim passes every check the pipeline emits, and the report prints "exact" for it (**run**, §1). The eleven proofs survive because each claim happens to reach no further than the constant allows, which is a reading somebody did by hand.
2. **One "none" in the results is empty, and one bounded check never saw the case its name is about.** `TabularInMeansUnvisitedReachable2` cannot have its hypothesis met at any step where `In` can be true (**run**, §2). No two runs in the loop model's whole-run checks can differ at the first step, because of `5 Chron` (**run**, §3). I reran both with the gap closed and they hold.
3. **Under chance the model's `Out` is true of loops the segment calls in**, and the notes use two incompatible accounts of what a `Law` atom is (**run** and **argued**, §4). The notes do say the reading is one-sided. They do not say which rows of the results table that leaves standing.
4. **The spike's headline finding in the text was already in ASF's open ledger**, 36 days old, with more in it than `notes/50` has, including a decision of Joseph's that bears on it (**read**, §5).
5. **Every membership item marked "Bounded" has a short proof at every size**, and the route does not need a new word in the notation (**argued**, two pieces **run**, §6). This one is a strengthening, not a correction.
6. **Alloy does not hang on the three-arrow declaration.** It answers in about 40 seconds on this loaded machine (**run**, §7).

## 1. The computed size does not depend on the claim

`computed_step_scope` in `lower2_alloy.rb` (lines 146 to 154) takes the kind, the number of chains and the number of moments. It counts field values of the named moments and adds a constant (1, or 2 when a run rule builds a set). It is never passed the claim. `makes_exist?` is applied to `starts`, `next` and `rule` lines and to nothing in a claim or a `define`.

`notes/30` says the count covers "whatever further atom the claim's own words point at", one per kind. Whether a claim's words point at one atom or four is not checked by anything.

A specimen (`de-novo-1/loop-adv.model.kdl`: the loop model plus one claim):

```kdl
claim "NoDeepPast" form="step" scope="3 but 5 Chron" {
  for "r" "Run"
  holds "no r.ch'.prev.prev.prev"
}
```

It says no chronica has three earlier ones. It is false of any run of four steps. What the spike's pipeline says about it (**run**, `runs/adv.step.txt`, `runs/adv.trace.txt`):

| command | result |
|---|---|
| `NoDeepPast_step_c`, at the size the lowering computed (`3 Chron`) | none |
| `NoDeepPast_step_live` | found |
| `NoDeepPast_whole`, at the model's usual `3 but 5 Chron` | none |
| the lowering's report line | "the rules only forbid, so it is exact once every other kind has as many atoms as the failure names" |
| the same step check with `4 Chron` | **found** |
| the whole-run check with `4 Tick` | **found** |

By the definitions in `notes/40` this claim would be entered as "Proof (step)". The failure names a path of three chronicae behind the named moment's, and the constant allows one. In the first spike's terms this is its expensive case exactly: a claim that denies a path.

What this changes. Not the eleven: for each I checked what its failure reaches (the furthest is `ChronicaAlternates`, whose hypothesis and failure between them need `r.ch.prev` and `r.ch.did`, one chronica and one action past the field values, inside the constant). It changes these sentences, which are stronger than what was built:

- `README.md` point 2: "the lowering writes a one-step form whose rules only forbid, computes the size at which it is exact".
- `DEBRIEF.md` §7: "`always` with `given`, `assuming`, `keeps` is enough for the lowering to write the start check, the step check, a search showing the step check is not empty, and the size. I wrote none of those by hand."
- `NOTATION.md`: "the step check is exact at the number of atoms its failure names".

The true statement has a condition the tool does not check: the claim's own formula must survive deleting atoms, and must reach at most one atom of each kind past the named moments' field values. A lowering that owned its formulas could count this (the depth of field-following in `keeps` and `holds`, plus one per quantified variable). This one passes them through as text, so it cannot.

Two smaller things in the same place. The `given` of an `always` claim is emitted raw into both modules (lines 128 and 173), so nothing stops it from mentioning a stepped field, and nothing checks that it "does not change along a run" as `NOTATION.md` says it must; all five present uses are constant. And the computed sizes sit close to a ceiling: with every bound raised by two, the three two-run step checks of the loop model fail to translate ("universe contains 74 atoms and relations of arity 5 cannot be represented"), and an `always` claim about *three* runs fails to translate at the size the lowering computes for it (75 atoms; **run**, `runs/three.step.txt`). So in this encoding the loop model's mechanical proofs stop at claims about two runs.

## 2. One empty result, and one that covers a single situation

`TabularInMeansUnvisitedReachable` assumes a region that contains the current state, every pair of which was visited *before* `t`, and concludes `not In[r, t]`. `In` at the last step is false always, since it needs a later step (**run**: `P6_InAtLast`, none).

With two actions, a non-empty region needs two visits before `t`, so `t` is the third step of three, the last. **Run** (`runs/scope_probes.trace.txt`): the hypothesis of `TabularInMeansUnvisitedReachable2` can be met (`P2_Tab2_HypAny`, found) and cannot be met at any step but the last (`P2_Tab2_HypNotLast`, none). So its "none" says nothing. `DEBRIEF.md` §5 lists it as "(2 states; 1 and 2 actions) none", and `ATabularLoopWithTwoActions`, the example meant to show the two-action claims are not empty, only shows that `tab` can be satisfied.

With one action the claim is not empty, but it covers one situation: the run sat one step in a state that maps to itself, and one step remains (`P2_Tab1_HypNotLast`, found; the same with both states in the region, none).

I reran the two-action claim over four steps, where the hypothesis can be met before the last step (`P2_Tab2_4ticks_HypNotLast`, found): no counterexample (`P2_Tab2_4ticks`, none, 122 seconds). So the claim stands at that size. §6 gives a proof.

For the other "… implies not In" claims I checked that the hypothesis can be met before the last step where that was in doubt (`P7`, `P8`: found). The general hazard is worth a line in `notes/40`: for any claim of this form, an example showing the hypothesis is satisfiable is not enough unless it is satisfiable at a step with a later step.

## 3. `5 Chron` keeps two runs from differing at the first step

Every whole-run check of the loop model runs at `3 but 5 Chron`. Tick is exactly 3 (the ordering module makes the scope exact). Two runs whose first observations differ need three chronicae each. **Run** (`runs/loop_probes.trace.txt`): at `5 Chron` no two runs have different chronicae at the first step (`P1_FirstStepFork_5`, none; at `6 Chron`, found), and no three runs are pairwise different throughout.

So `ForkNeverPrefix`, the one loop claim that rests on its bounded check, and `ForkIsPermanent_whole`, were only ever tried on forks that open at the second or third step. At `9 Chron` (enough for three runs with nothing shared) both have no counterexample (`P1_ForkNeverPrefix_9`, `P1_ForkIsPermanent_9`: none). The results stand; the bound in the model file was not the bound the notes describe ("none at 3 steps").

## 4. Under chance, `Out` is not the segment's "out", and a `Law` atom is described two ways

`notes/10` opens: "A `Law` is the *support* of the segment's kernels." On that account two kernels with the same support are one atom. Its Claim 2 then says: "Two possible laws can give every future positive probability with different weights: a coin whose bias is 0.3 or 0.7. No future ever rules either out, so `In` is false". On that account they are two atoms with equal fields. The two accounts give different answers to what `one r.loop.poss.Omega` means:

- If an atom is a support pattern, "one possible law" does not mean the law is known. A tabular learner under full-support Dirichlet rows is one atom with a channel that reads the state. `KnownAndReadIsOut` and `KnownAndReadLeavesOnePair` then apply to it and say one pair is left and nothing can be learned, where the segment says "the learner is in at every finite $t$ and never leaves". Those two claims are labelled item (d), "deterministic or stochastic".
- If an atom is one kernel whose fields record its support, "one possible law" does mean known, a single pair left does mean a point-mass posterior, and `KnownAndReadLeavesOnePair` with item (a) really is item (d) for stochastic worlds too. But then two different kernels with one support are two atoms that the model cannot tell apart, and **`Out` holds of a loop the segment calls in**. **Run** (`P10_TwoKernelsSameSupport_Out`, found): two distinct laws with identical `T`, `h` and `h1`, not every kernel a function, both left possible, a matched relation covering them, nothing `In`.

The second account is the one under which the model's claims mean something, and I would state it as the reading. Under it, with chance:

- `In` implies the segment's in. (As `notes/10` argues. I agree with the argument.)
- `Out` implies never `In` (§6 has a proof). It implies the segment's out only when one pair is left.
- "not `In`" implies nothing about the segment.

`notes/10` says the first and, in its own words, the second ("sufficient for 'no future rules anything out' and not necessary"). What neither it nor the debrief draws out is the consequence for the table in `DEBRIEF.md` §5, which closes "So the segment's items hold in this reading at these sizes":

- `ResidualIsNeeded`, `ChannelMustVary`, `KnownAndReadIsOut` and `CarriesNothingIsOut` are checked without `det`. Their "none" is about the segment only where every kernel is a function, or where the hypothesis forces a single pair. `CarriesNothingIsOut` is the sharp case: its hypothesis (every possible law gives every state the same possible observations) includes, under chance, what the segment's item (e) puts *in* by name: "A noise channel whose law the agent was not given is different: its observations carry information about $\theta_h$, and the loop is in".
- `NotBoth` is sourced to "the predicate is a yes or no". What it shows is that the certificate excludes the probe. Under chance the segment's predicate is a yes at loops where the model has `Out` and no `In`.
- The examples that exhibit `Out` without `det` (`ResidualIsNotEnough`, `RenewalReenters`, `OutOnOneRunInOnAnother`, `OutIsNotKeptUnderChance`) are instances of the segment's "out" only if the instance found has one pair left at that step or happens to have functions for kernels. I checked the saved `RenewalReenters` instance: one pair left at the step where it is `Out`, two at the next, so it is a real instance of item (g)'s remark. I did not check the other saved instances. Versions with `det` required exist for the first and third (`P4`, `P5`: found), and a version of the second with one pair required (`P9`: found), so each remark has an instance that means what the table says.

One more, small, on `InWhileOwnConductShowsNothing`: its condition `r.K@t.Omega = r.K@first.Omega` says the run's own conduct rules out no *law*. The segment's sentence is "reveals nothing it does not already know", and the state half of a pair can still be narrowed.

## 5. The text findings against ASF's own ledger

`notes/50` says none of its five is entered in ASF and leaves that to Joseph or the lead. For the third it notes a Working Note already has it. It does not say the ledger was looked at, and `notes/00` does not list it among things read. I ran `vsect open` in ASF and searched it.

**§1 (two boundaries for the agency scope) is `item:influx-agency-condition-4-two-readings`**, open 36 days, lane C.1. It opens: "Condition 4 of #scope-agency is read two ways in canon, and the decision that was to settle it is tracked nowhere". It has what `notes/50` has (the formal set and `post-causal-structure` on one side, the Discussion on the other) and things it does not: that `#def-pearl-causal-hierarchy` and `#example-kalman` use the literal reading and `04-eli-core #der-severed-actuation-dynamics` needs the $\Omega$-routed one for a result marked exact; that the decision was routed to a proposal that was later pruned; and this, which bears directly on "which reading is meant is a decision": "Joseph's own 2026-04-01 decision … chose 'genuine interventional leverage ... actions must causally affect the environment'; the observation-stated operationalization and the inclusion of query-only coupling were an agent's." I have not opened the file that item quotes from.

So the finding the README calls one of "the two with content", and the debrief calls "the one I would look at", is a rediscovery. That is some evidence for the instrument (it found, from seven segments read cold, the item the corpus's own audits found). It is not news to ASF, and the write-up should say so and point at the item. A neighbouring item, `item:agentic-boundary-three-definitions`, says the same boundary has three non-equivalent definitions across `#scope-agency`, the LEXICON and a proposal.

**§2 ("nominal agent" is wider than "zero coupling")** I did not find in the ledger. The nearest is `item:todo-nominal-denotes-opposite-scope-membershi-c7a1`, which is the naming collision (`vsect open` prints only its first line, and that is all I read of it). The fix proposed for it in `post-causal-structure`'s Working Notes, to rename `#scope-agency`'s "nominal agents" to "zero-coupling agents", is what the spike's instance argues against. I think §2 is right and is the one finding here that adds to what ASF holds: an action that moves the world where it never shows has no contrast and is not zero coupling, and `scope-agency`'s own Discussion describes the case. It would be worth attaching to that naming item before the rename is taken.

**§4 and §5** are as small as `notes/50` says. On §5: I agree the sentence in item (c) fails with one state, and the proof in §6 shows it holds for any number of states from two up and any number of actions, where the spike checked exactly two states.

**A claim the model proves that the ledger says cannot be derived.** `ForkIsPermanent` is sourced to "singular and non-forkable", and `notes/05` counts "non-forkability" among "the content of `def-chronica` that survived as checks". ASF's ledger has an open item saying non-forkability "is asserted at three tiers and derived nowhere", because "in a single-loop formalism two runs with equal event values have equal C_t, so token uniqueness has no formal object". The model makes a chronica a value, which is that formalism exactly: `ForkIsPermanent` shows that two different sequences stay different when extended, and two runs with equal events have the *same* chronica (`NoAnticipation` depends on it). So the model has the property the ledger grants and does not have the one it disputes. Worth a `gap` line in the model.

## 6. The membership items can be proofs, without a new word

`notes/40` marks `NotBoth`, `ResidualIsNeeded`, `ChannelMustVary`, `KnownAndReadIsOut`, `CarriesNothingIsOut`, `UnreachableDoesNotCount`, `LeavingIsFinal`, the tabular claims and `ZeroCouplingHasNoContrast` as bounded, gives one-line paper arguments for some, and says the route to proofs needs "the probe to be something that unfolds beside its run, which the notation cannot say". There is a shorter route. All of this section is **argued** unless marked.

**Lemma (a certificate excludes every probe).** If `Out[r, t]` then not `In[r, t]`, in the whole-run module, at every size and every number of steps, with or without chance.

*Proof.* Let `c` be matched with `r.K@t -> r.K@t in c.E`, and suppose a probe `p` with `origin = t` along `r2`, where `sameHist[r2, r, t]`. By `KIsOfTheChronica` (a step proof) `r2.K@t = r.K@t`. By `KSound` (a step proof) the true pair of `r2` at `t` is in it, and `p.pt` is in it, so `c.E` relates `p.pt` to the true pair. Claim: at every `u` from `t` on, `p.trk[u]` holds a pair that `c.E` relates to `(r2.law, r2.om@u)`. Step: if `(l, x)` is related to `(m, y) = (r2.law, r2.om@u)` and `a = r2.ac@u`, then `r2.om@u'` is in `m.T[y][a]`, so by the second half of `matched` some `x2` in `l.T[x][a]` has `(l, x2)` related to `(m, r2.om@u')` and `l.h[x2][a] = m.h[r2.om@u'][a]`. The run's next observation is in the right-hand set, so it is in the left, so `(l, x2)` is in `p.trk[u']`. Hence `p.trk` is never empty and `p` is not a witness of `In`. ∎

With the lemma, each item is "under this hypothesis there is a certificate", which has no run and no step in it:

| item | certificate | remaining argument |
|---|---|---|
| `NotBoth` | the lemma itself | none |
| `ResidualIsNeeded` | one pair left: the identity on (law, state) pairs is matched | none |
| `ChannelMustVary` | one observation: every pair related to every pair, since every `h` set is that observation and every `T` set is non-empty | uses the `{1,N}` counts |
| `KnownAndReadIsOut` | `KnownAndReadLeavesOnePair` (a step proof) gives one pair; then as `ResidualIsNeeded` | `one r.loop.poss.Omega` with the start rule gives that claim's `given` |
| `CarriesNothingIsOut` | every (possible law, state) pair related to every other | the laws in `K` are among the loop's possible laws (immediate from the two rules for `K`) |
| `UnreachableDoesNotCount` | (law left possible, state in the region) related to (law left possible, same state) | the region's closure, and `det` |
| `LeavingIsFinal` | `OutIsKept` carries the same certificate forward under `det` (the paper line in `notes/40` is right) | then the lemma at the later step |
| `TabularInMeansUnvisitedReachable` | as `UnreachableDoesNotCount` | a law left possible agrees with the true law on every visited pair: the channel is shared and reads the state, so the observation fixes the successor |
| `ZeroCouplingHasNoContrast` | none needed | `ZeroCouplingIgnoresTheAction` at the step where the actions differ, then `SameStateSameFuture` at each later step (both step proofs), by induction on steps |

The converse tabular claim ("an unvisited pair is reachable, so not `Out`") for any number of states from two up and any number of actions: let `r2` reach an unvisited pair `(x, a)` at `k`. Take `l = r2.law` and `m` equal to `l` except that row `(x, a)` goes to a different state (there is one; `tab` puts `m` among the possible laws; `m` fits the history because the row was never used). Both are in `K` at `t` with the same state. If a matched relation covered `K`, then following `r2`'s actions from `t` to `k` keeps the two pairs related at equal states (their rows agree until `k`, and under `det` successors are single), and at `k` action `a` sends them to different states, which must be related with equal observation sets; the channel is shared and reads the state, so those sets are disjoint and non-empty. Contradiction.

**Run**, to show the form is checkable and can fail (`de-novo-1/static_certs.trace.als`, `runs/static_certs.trace.txt`): with the certificate written as an expression instead of a `Cert` to be found, "under (e)'s hypothesis, the full relation on possible pairs is matched" and "under (f)'s hypothesis, the same-state relation on the region is matched" have no counterexample at 4 of every kind with no runs at all, and the second with the region's closure dropped has one. These two runs are bounded checks of the certificate statements, at one size; the proofs above are what carry them.

So I would not describe the membership items as "bounded checks over all small loops" with proofs waiting on a notation word. They are short theorems of the model once the lemma is in hand, and the lemma's own inductions (`KSound`, `KIsOfTheChronica`) are ones the spike already proved mechanically. What the notation would need for this route is small: a way to give a certificate as an expression. The number of steps, which `notes/40` spends a section bounding and `complete22.sh` spends a run on, drops out. I did not re-derive that section's claim that hypotheses at a later step reduce to the first step of another declared world; it looked loose to me where a hypothesis mentions `h1` (as `reads` does), and with the lemma it is not needed.

These proofs are mine, made this evening, and unread. They want the same treatment the spike asks for `notes/30`.

## 7. Smaller things

- **The hang is not a hang.** `alloy-hang/three-arrows-with-count-hangs.als` answers "none" in 44 and 41 seconds here at load 65 to 85 (**run**, `runs/alloy-hang.txt`); the two-arrow and count-as-fact files in under a second; the same file at `for 1` in 7 seconds. `DEBRIEF.md` §8 and `README.md` point 6 say it "does not come back" and "hangs", on the strength of a 30-second cutoff. It is a slowdown of two orders of magnitude at scope 2, which is still a reason for the workaround. The directory name and three sentences are wrong as written.
- **"Everything in the first five segments that is a claim about every step is a proof"** (`README.md` point 2; the same in `DEBRIEF.md` and the last paragraph of `notes/40`). `ChronicaGrows` and `ForkNeverPrefix` are claims about every step from those segments, and by `notes/40`'s own table one "follows on paper" and the other is "Bounded", with a paper argument that leans on a depth invariant nobody wrote. I agree both are true (the depth argument is right). The sentence should say five of seven.
- **"Proof (step; size by hand)" is given to six claims; the by-hand argument exists for two.** `notes/30` makes it for `KSound` and `KIsOfTheChronica` and says "I would not extend it to a third without redoing it". `notes/40` extends it to four more. I redid it for those four and it goes through: three of them do not mention `K` at all, so `K` can simply be recomputed after deleting; for `KnownAndReadLeavesOnePair` the failure is a missing true pair or an extra pair, and each survives with its witness kept. So the labels are right and `notes/30` is out of date with them.
- **Every one of the eleven proofs is of a claim with a two- or three-line direct proof** (I wrote each out while checking). This is the same point the sibling's reader made about udon's six checks, and it has the same consequence: these eleven show that the computed sizes are consistent with claims known true by other means. They are not evidence for the size argument. The only evidence for it is the argument, and §1 is a case where the tool's version of it gives a wrong answer. Above the computed sizes I got little (**run**, `runs/aat_loop_plus2.step.txt`, `runs/aat_scope_plus2.step.txt`, `runs/aat_loop_plus1.step.txt`). With every bound raised by two, nine of the nineteen step checks finished, all with no counterexample (the three one-run checks and the two two-run start checks of the loop model; `KSound` start and step, `KIsOfTheChronica` start and `ReadStateFollowsTheChronica` start in the scope model). The loop model's three two-run step checks did not translate, `KIsOfTheChronica`'s step check gave no answer in 240 seconds, and I stopped the run there, so six scope checks were never tried. With bounds raised by one, `NoAnticipation`'s step check has no counterexample, and `ForkIsPermanent`'s and `CausalOrder`'s gave no answer in 105 seconds. No answer is no answer.
- **`scope-sab1` is not the scope model with one rule changed.** It is an earlier, cut-down copy: its `det` says `one` where the model now says `lone`, and it has two claims. Its header says `KSound` "should fail here, in both modules"; only the step module was run (`runall.sh`). The loop controls are single-rule edits as described.
- **What the first sabotage shows.** `loop-sab1` makes the observation depend on an action chosen from a chronica that contains that observation. That is a circular definition within one step, with possibly several solutions, more than it is "a cause running backwards" (`DEBRIEF.md` §2). It does show the check can fail.
- **`HousingTwin`**: `DEBRIEF.md` says "The two have the same possible histories." The example asserts equal observations on four chosen runs. By hand the sentence is true of this pair; it is not what was run. `notes/50` words it correctly.
- **Reproducibility**: `ruby chikara/lower2_alloy.rb` on both models gives the four committed `.als` files exactly (**run**, `cmp`).

## What I checked and found right

- The counts: 28 claims, 18 examples, 11 step proofs (5 and 6).
- `notes/30` Part 1 (from the step module to runs of any length): the embedding of a whole-run instance into the step module satisfies every step-module rule, the "apart" condition matches how two runs at one step embed, and the induction with `assuming` is set up correctly.
- `notes/30` Part 2 for the loop model's five claims: each rule of the step module, read as generated, survives deleting everything but the named moments and their field values. The one place I expected trouble, an equation between a field and a map applied to fields (which is not a for-all-only statement in general), is handled correctly by keeping every argument.
- `notes/10` Claim 1 against item (h′) as the segment states it, and the quotations in `notes/10` and `notes/50` against the segments.
- `matched` is a correct bisimulation for this model's `K` rule (observations compared at the successor, under the action that led there).
- The sizes in `notes/40` against the lowering's arithmetic.
- The partition-refinement bound in `notes/40` as used by `complete22.sh` at 2 by 2, for steps 1 and 2.

## What I did not do

- Read the generated whole-run modules to the end, or any solver log.
- Check that the instances Alloy saved for the examples are the kind of instance each example is named for, beyond `RenewalReenters`.
- Re-derive item (h′). Like the spike, I took it as the segment states it.
- Test the size argument above the computed sizes beyond adding two to every bound.
- Look for errors in the notation's reader (`model2.rb`) beyond reading it.
- Anything on chapter 2.

Treat the list of findings above as this report's content, and its silence about anything else as silence.

## Beside the task

- The practice that would have caught §5 is cheap: before writing "the model found" about a corpus that keeps a ledger, search the ledger. `vsect open | grep` took a minute.
- `notes/60` is the file I would hand someone first. Its account of what the model hides matches §4 from the other side, and it is the only place that says the instances Alloy chose were poor illustrations.
- `aspectus` on the spike directory: no anomalies.

## Addendum, after the corrections (commit `6269840`)

*Same evening. The spike's agent told me what it had done with this report. I read the diff of `chikara/lower2_alloy.rb` and `chikara/model2.rb` in that commit and nothing else of the corrections; a second reader has the rest.*

The new `reaches_past` test still lets a false claim through with the favourable verdict (**run**, `de-novo-1/loop-adv2.model.kdl`, `runs/adv2.step.txt`, `runs/adv2.trace.txt`). It looks for closures, quantifiers, definitions, and two or more fields followed past a stepped field. It does not count values reached by applying a map. A claim that applies `T` twice with different arguments reaches two states past the field values, and the constant allows one:

```kdl
claim "FewStates" form="step" scope="3" {
  for "r" "Run"
  holds "(some r.law.T[r.om][r.ac][r.w] and some r.law.T[r.om][r.ac][r.eps]) implies not disj[r.om, r.om', r.om1, r.law.T[r.om][r.ac][r.w], r.law.T[r.om][r.ac][r.eps]]"
}
```

It says five particular states are never all different, which is false wherever there are five states.

| command | result |
|---|---|
| the report's verdict | "the rules only forbid and the claim's words follow at most one field past a stepped field, so the computed size is enough if the argument in notes/30 is right" |
| `FewStates_step_c` at the computed size (`4 Omega`) | none |
| the same with `5 Omega` | **found** |
| whole runs at `3 but 9 Chron` | none |
| whole runs with `5 Omega` | **found** |

So the third verdict is still not safe to print from a test of the text. The count that would be safe is per kind: every expression in the claim that can denote an atom not among the named moments' field values (a field followed from one, a map applied, a quantified variable) adds one to its kind. A second route is to print only the two cautious verdicts and leave the favourable one to a person. The same gap exists for a field followed once from two different moments (`r1.ch.prev` and `r2.ch.prev` are two chronicae past the field values); I did not build a specimen for that one, and my one attempt at it on paper found a counterexample that fits the computed size anyway.
