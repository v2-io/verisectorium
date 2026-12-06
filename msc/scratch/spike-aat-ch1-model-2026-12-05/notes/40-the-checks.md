# The checks, and which of them are proofs

*2026-12-05. Every claim and example in the two models, with where in chapter 1 it comes from, its result, and what the result is worth. Results are from `runs/*.txt` of the last full run (`./runall.sh`, after the independent read); "none" is Alloy's UNSAT on a check, "found" its SAT. The column "worth" is my judgment by the arguments in `notes/30`, `notes/10` and `notes/45`. Corrected after the two independent reads (`notes/08`, `notes/09`).*

## How to read "worth"

- **Proof (step).** The claim has a one-step form whose checks found nothing at the size the lowering computed, the model's rules only forbid, and (read by hand, by me and by the independent reader) the claim's own words reach no further than that size allows. By `notes/30` the claim then holds at every size and every number of steps. The size is in the table. Each of these also has a direct proof of two or three lines; the step check is a second route to something already clear, and is not evidence for the size argument.
- **Proof (step; size by hand).** The same, in the scope model, where one rule builds a set from a witness and the size argument was made by hand for that claim (`notes/30`).
- **Follows on paper.** Not itself checked one step at a time, but an immediate consequence of claims that are.
- **Theorem (reason + lemma).** A membership item. By the lemma of `notes/45` (a reason for being out excludes every witness of being in) the item reduces to "under its hypothesis, this relation is matched", argued in a line there and, where a `Reason…` claim is named, checked with no runs at 4 of every kind. The whole-run result beside it is then corroboration.
- **Instance.** An example found. It is an instance at every larger size too. What is needed beyond "found" is that someone has opened the instance and read it against the example's name: the second reader found three that were not what they were named for. Instances read by someone: `RenewalReenters` (first reader); `ResidualIsNotEnough`, `OutIsNotKeptUnderChance`, `AZeroCoupledRunWithChoice` (second reader); the three remade ones (me; `notes/09`), and, from an earlier run of the same formulas, `NoContrastButNotZero` and `TabularUnvisitedReachableMeansIn` (me). The rest have been found and not read.
- **Bounded.** Checked over whole runs at the sizes given and no further. For the scope model that is every loop with at most 3 states, 3 observations, 3 actions, 3 laws, 3 declared worlds and 3 runs, over 3 steps, unless a line says otherwise.
- **Step check only.** A one-step form found nothing at its computed size, but I have no argument that the size is enough; the paper argument given beside it is what carries it.

## The loop (`chikara/loop.model.kdl`)

| Claim | From | Result | Worth |
|---|---|---|---|
| `ChronicaExtends`: one step back from the next chronica is this one, extended by this action and the next observation | `def-chronica`: "events are added, never removed" | none | **Proof (step)**: 2 moments, 4 states, 3 observations, 3 actions, 5 draws, 2 laws, 3 chronicae, 2 policies |
| `ChronicaGrows`: every earlier chronica is in the past of every later one | `def-chronica`: "monotonically growing" | none at 3 steps, 9 chronicae | Follows on paper from `ChronicaExtends` |
| `ChronicaAlternates`: a chronica's last entry is the observation just made, and it has an earlier chronica exactly when it has an action | `def-chronica`: the interleaved sequence | none | **Proof (step)**: 1 and 2 moments; same sizes. Its size leans on a rule of the model (the next chronica's earlier one is this one), not on the claim's words alone; `notes/30` |
| `NoAnticipation`: two runs with one policy and the same chronica take the same action | `def-chronica`, `post-causal-structure`: "The agent could not have used $o_t$ to select $a_{t-1}$" | none | **Proof (step)**: 4 moments, 7 states, 5 observations, 5 actions, 9 draws, 3 laws, 5 chronicae, 3 policies |
| `ForkIsPermanent`: two runs whose chronicae differ at a step differ at the next | `def-chronica`: "singular and non-forkable" | none | **Proof (step)**: same sizes |
| `ForkNeverPrefix`: after a fork neither chronica is in the other's past | the same | none at 3 steps, 9 chronicae | Bounded. (On paper: a chronica's depth is its step, so it follows from `ForkIsPermanent`; I did not write the depth as a claim. The reader agrees the depth argument is right.) |
| `AForkExists` | the same | found | Instance |
| `CausalOrder`: with the same law, policy, first state, and chance up to a step, everything up to that step is the same | `post-causal-structure`: "$A$ can be a cause of $B$ only if $A$ temporally precedes $B$" | none | **Proof (step)**: 2 moments at the start, 4 across a step; sizes as `NoAnticipation` |
| `LaterChanceChangesOnlyLater`: two such runs that agree at a step and differ at the next | the same, the other half | found | Instance |

Controls. With the observation made to depend on the action chosen *at* that step (`loop-sab1`), `CausalOrder`'s step check finds a counterexample. With the policy given the next step's chronica (`loop-sab2`), `NoAnticipation`'s checks find counterexamples, and so do `CausalOrder`'s (the first action is then tied to nothing). The exact lines are in `runs/aat_loop_sab1.step.txt` and `runs/aat_loop_sab2.step.txt`.

What "CausalOrder" is and is not. The postulate is about what *can* cause what. The claim reads it as: everything up to step $t$ is a function of the law, the policy, the first state and the chance up to $t$, so nothing later can have made a difference to it. That is one reading. It holds by construction of any model whose rules are written forwards; the check is that these rules are, and the sabotaged copy shows it can fail.

## The scopes (`chikara/scope.model.kdl`)

Abbreviations: "det" is "every kernel is a function" (no chance once the first state and law are drawn).

### What the history leaves possible

| Claim | From | Result | Worth |
|---|---|---|---|
| `KSound`: the true (law, state) pair is always among those left possible | `scope-adaptive-system`: the typed target | none | **Proof (step; size by hand)**: 2 moments, 4 states, 4 observations, 6 actions, 3 laws |
| `KIsOfTheChronica`: two runs of one declared world with the same chronica are left the same pairs | the housing result: "the Bayes posterior given a history does not depend on the policy that produced it" | none | **Proof (step; size by hand)**: 4 moments, 6 states, 6 observations, 10 actions, 4 laws |
| `ReadStateFollowsTheChronica`: with one law whose channel reads the state, the same chronica means the same state | item (d) | none | **Proof (step; size by hand)**: 4 moments; same sizes |
| `KnownAndReadLeavesOnePair`: with the law known and the state read, exactly the true pair is left | item (d), "deterministic or stochastic" | none | **Proof (step; size by hand)**: 2 moments |

### Membership items

| Claim | From | Result | Worth |
|---|---|---|---|
| `NotBoth`: nothing is both In and Out | (a reason for being out excludes a witness of being in) | none | **Theorem**: it is the lemma of `notes/45` |
| `ResidualIsNeeded`: In implies more than one pair is left | item (a) | none | **Theorem (reason + lemma)**: `ReasonWhenOnePairIsLeft`, none |
| `ResidualIsNotEnough`: more than one pair left, and Out | item (a) | found | Instance |
| `ChannelMustVary`: In implies at least two observations | condition 2: "Condition 1 implies this one" | none | **Theorem (reason + lemma)**: `ReasonWhenOneObservation`, none |
| `KnownAndReadIsOut` | item (d) | none | **Theorem (reason + lemma)**: `KnownAndReadLeavesOnePair` (a step proof) leaves one pair |
| `CarriesNothingIsOut`: if every state and law give the same possible observations, never In | item (e); under chance the hypothesis includes a case the segment puts in (`notes/10`) | none | **Theorem (reason + lemma)** of the model: `ReasonWhenChannelCarriesNothing`, none |
| `UnreachableDoesNotCount`: det; the state is known and the possible laws agree on a set of states closed under them that contains it; then not In | item (f) | none | **Theorem (reason + lemma)**: `ReasonWhenUnreachable`, none; with the closure dropped, found |
| `UnreachableUncertaintyExists` | (the hypothesis above can be met with a law left possible whose transition differs from the true one) | found | Instance |
| `LeavingIsFinal`: det; Out at a step implies not In at any later step | item (g) | none | **Theorem (reason + lemma)**, by `OutIsKept` |
| `OutIsKept`: det; a matched relation that covers what is left possible now covers what is left possible next | item (g) | none over runs of 3 steps; none in the step form | Step check only. Paper: a pair left next comes from a pair left now by the one action taken; matched pairs go to matched pairs; with functions for kernels the successor is the only one. With `NotBoth` this gives `LeavingIsFinal`. |
| `OutIsNotKeptUnderChance` | item (g): "Without that condition, being out need not be final" | found | Instance |
| `RenewalReenters`: Out at a step and In at a later one | the same | found | Instance |
| `OutOnOneRunInOnAnother` | "a run can be pointwise-out while the loop is in" | found | Instance |
| `InWhileOwnConductShowsNothing`: det; the state always known; the laws left never shrinking along the run itself; In at every step but the last | "Whose uncertainty" | found | Instance (remade after the second read) |
| `SameStateSameFuture`: det; one law, one state, one action: the same next state and observation | under every "out" item | none | **Proof (step; size by hand)**: 4 moments |
| `TabularInMeansUnvisitedReachable` (1 and 2 actions) | item (c), deterministic successor maps | none, now over 4 steps (see below) | **Theorem (reason + lemma)** for any number of states and actions (`notes/45`). The run is narrow: exactly 2 states, every successor map present (4 laws, 16 laws) |
| `TabularUnvisitedReachableMeansIn` | the same sentence, other direction, as written | **found** (one state) | A counterexample to the sentence as written; see `notes/50` §5 |
| `TabularUnvisitedReachableMeansInWithTwoStates` (1 and 2 actions) | the same, two states, under `tab` (rows independent, each open) | none | On paper under `tab` for two or more states and any number of actions (`notes/45`); the run is narrow, as above. The second reader ran both directions at exactly three states (one action, all 27 successor maps, 4 steps): none and none (`de-novo-2/runs/scope_probes_q3.txt`) |
| `CorrelatedRowsBreakTheTabularSentence` | the same sentence without independence of rows | found | Instance: "two or more states" is not enough (`notes/50` §5). Its first version's instance was degenerate (the cross-family audit of 2026-12-06 opened it; I had not): the declared world paired each law with its own first state, so the law was known before any step. Tightened, found again, and read (`notes/09`, last section) |
| `VisitedRowsAreFixed`: det, a given channel that reads the state: the state is known and every law left agrees with the true law on every visited pair | (the invariant the tabular theorem uses) | none over 4 steps | Bounded; a two-line induction on paper |
| `HousingTwin` | the housing result | found | Instance, of one loop and its twin. Not the result: the result says *every* loop has one. |

### Agency and coupling

| Claim | From | Result | Worth |
|---|---|---|---|
| `ZeroCouplingHasNoContrast` | `post-causal-structure`: zero coupling is outside the agency scope | none | Follows on paper from the next line and `SameStateSameFuture`, by induction on steps |
| `ZeroCouplingIgnoresTheAction`: det; zero coupling; one law, one state: the same next state and observation whatever is done | the same | none | **Proof (step; size by hand)**: 4 moments |
| `ContrastNeedsTwoActions` | `scope-agency`, conditions 3 and 4 | none | Immediate from the definition of a contrast |
| `NoContrastButNotZero` | `scope-agency` against `post-causal-structure` | found | Instance; `notes/50` §2 |
| `ContrastThroughPerceptionAlone` | `scope-agency`, "Which contrast counts" | found | Instance; `notes/50` §1 |
| `ContrastWithoutAdaptiveScope`: a contrast in a loop that is Out from the start with one pair possible | the agency scope is an intersection | found | Instance |

**An empty result in the first version.** The reader found that `TabularInMeansUnvisitedReachable2` at three steps could have its hypothesis met only at the last step, where `In` is never true (it needs a later step), so its "none" said nothing; and that the one-action version covered a single situation. Both now run over four steps, and two examples (`TabularHypothesisBeforeTheEnd`, `…2`) show the hypothesis is met before the last step. The hazard is general: for a claim "… implies not In", showing the hypothesis can be met is not enough unless it can be met at a step that has a later step.

Plus eight examples whose only job is to show that a claim's hypothesis can be met (`SomethingIsIn`, `AKnownReadLoopRuns`, `ASilentChannelWithUncertainty`, `AZeroCoupledRunWithChoice`, `ATabularLoop`, `ATabularLoopWithTwoActions`, and the two just named): all found.

Controls. With what is left possible filtered by the observation the *old* state would give (`scope-sab1`, one rule changed), the step checks of `KSound` and `KnownAndReadLeavesOnePair` find counterexamples. And `loop-adv`, the reader's false claim `NoDeepPast`, passes its step check at the computed size and its whole-run check at three steps; the lowering's report now marks it `SIZE NOT ESTABLISHED`, which is all the lowering can do about it (`notes/30`).

## What the number of steps leaves open for the whole-run checks of claims about In

*After the independent read this section matters less: by `notes/45` the membership items do not depend on the number of steps at all. It is kept for what the whole-run checks alone show.*

A claim "… implies not In" fails by a probe: a pair that some run rules out at some later step. The number of steps is how far ahead the model can see. Two things can be said.

**Under det the number of steps needed is computable from the other sizes (argued, standard, not run as such).** Two (law, state) pairs that some action sequence tells apart are told apart by one of length at most the number of pairs minus one: group the pairs by what they show in one step, refine by where one step takes them, and so on; each round that changes anything splits a group, and there are at most that many groups. So with at most $L$ laws and $S$ states, $L \cdot S - 1$ steps after the step in question are enough. At 3 laws and 3 states that is 8 steps, and the main run has 2. So the main run's "none" for those claims covers failures that show within two steps, at those sizes.

**A complete run at a smaller size.** `./complete22.sh` reruns the claims of that form with det as a rule, at most 2 states, 2 laws, 2 actions, 2 observations, and 5 steps (3 after the second step, which is what 4 pairs need). Results are in `runs/complete22.txt` and at the foot of this file. For claims whose hypothesis is only about what is left possible at the step in question, any such situation at any step is also a situation at the first step of some declared world, so the first step is enough; `LeavingIsFinal` speaks of two steps and is covered when the later of them is the second.

**With chance, no such bound of that size.** Ruling a pair out is then a question of which futures are possible from it, and the corresponding bound is on sets of pairs: exponential in their number. I did not pursue it.

**The route to proofs for these** turned out not to be a step form of the probe, as I first wrote here, but the lemma of `notes/45`.

## The answer in one paragraph

Of the seven claims taken from the first five segments (the loop, the chronica, the causal postulate), five are proofs by the step route, at sizes between 2 moments with 2 to 5 atoms of each other kind and 4 moments with 3 to 9; one follows from those on paper; one (`ForkNeverPrefix`) is bounded, with a paper argument I did not turn into a claim. Of the claims taken from the two scope segments, six are proofs by the step route (what the history leaves possible, and what det and zero coupling do in one step); the membership items are theorems of the model by one lemma on paper plus a relation named for each (the independent reader's route), which under "every kernel a function" makes them the segment's items at every size; and the rest are instances, which need no size. Every proof here is of something that also has a short direct proof. What the exercise shows is that the model and the segments agree, and which machinery reaches what; it did not establish anything about the theory that was in doubt.

## Results of the complete run at 2 by 2

From `runs/complete22.txt`, with det as a rule, at most 2 states, 2 laws, 2 actions, 2 observations, 1 declared world, 3 runs, 5 steps:

| Claim | Result |
|---|---|
| `NotBoth` | none |
| `ResidualIsNeeded` | none |
| `ChannelMustVary` | none |
| `KnownAndReadIsOut` | none |
| `CarriesNothingIsOut` | none |
| `LeavingIsFinal` | none |
| `UnreachableDoesNotCount` | none |
| `ZeroCouplingHasNoContrast` | none |
| (an instance with something In exists at this size) | found |

What this adds, if the bound above is right: for worlds of that size with functions for kernels, these eight are not merely "none within two steps". It adds nothing about larger worlds.
