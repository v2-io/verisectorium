# The checks, and which of them are proofs

*2026-12-05. Every claim and example in the two models, with where in chapter 1 it comes from, its result, and what the result is worth. Results are from `runs/*.txt` of the last full run (`./runall.sh`); "none" is Alloy's UNSAT on a check, "found" its SAT. The column "worth" is my judgment by the arguments in `notes/30` and `notes/10`, which nobody else has read.*

## How to read "worth"

- **Proof (step).** The claim has a one-step form whose checks found nothing at the size the lowering computed, and the model's rules only forbid. By `notes/30` the claim then holds at every size and every number of steps. The size is in the table.
- **Proof (step; size by hand).** The same, in the scope model, where one rule builds a set from a witness and the size argument was made by hand for that claim (`notes/30`).
- **Follows on paper.** Not itself checked one step at a time, but an immediate consequence of claims that are.
- **Instance.** An example found. It is an instance at every larger size too; nothing more is needed.
- **Bounded.** Checked over whole runs at the sizes given and no further. For the scope model that is every loop with at most 3 states, 3 observations, 3 actions, 3 laws, 3 declared worlds and 3 runs, over 3 steps, unless a line says otherwise.
- **Step check only.** A one-step form found nothing at its computed size, but I have no argument that the size is enough; the paper argument given beside it is what carries it.

## The loop (`chikara/loop.model.kdl`)

| Claim | From | Result | Worth |
|---|---|---|---|
| `ChronicaExtends`: one step back from the next chronica is this one, extended by this action and the next observation | `def-chronica`: "events are added, never removed" | none | **Proof (step)**: 2 moments, 4 states, 3 observations, 3 actions, 5 draws, 2 laws, 3 chronicae, 2 policies |
| `ChronicaGrows`: every earlier chronica is in the past of every later one | `def-chronica`: "monotonically growing" | none at 3 steps | Follows on paper from `ChronicaExtends` |
| `ChronicaAlternates`: a chronica's last entry is the observation just made, and it has an earlier chronica exactly when it has an action | `def-chronica`: the interleaved sequence | none | **Proof (step)**: 1 and 2 moments; same sizes |
| `NoAnticipation`: two runs with one policy and the same chronica take the same action | `def-chronica`, `post-causal-structure`: "The agent could not have used $o_t$ to select $a_{t-1}$" | none | **Proof (step)**: 4 moments, 7 states, 5 observations, 5 actions, 9 draws, 3 laws, 5 chronicae, 3 policies |
| `ForkIsPermanent`: two runs whose chronicae differ at a step differ at the next | `def-chronica`: "singular and non-forkable" | none | **Proof (step)**: same sizes |
| `ForkNeverPrefix`: after a fork neither chronica is in the other's past | the same | none at 3 steps | Bounded. (On paper: a chronica's depth is its step, so it follows from `ForkIsPermanent`; I did not write the depth as a claim.) |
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
| `NotBoth`: nothing is both In and Out | the predicate is a yes or no | none | Bounded |
| `ResidualIsNeeded`: In implies more than one pair is left | item (a) | none | Bounded. On paper: a single pair left is the true one (`KSound`), and the truth is never ruled out. |
| `ResidualIsNotEnough`: more than one pair left, and Out | item (a) | found | Instance |
| `ChannelMustVary`: In implies at least two observations | condition 2: "Condition 1 implies this one" | none | Bounded |
| `KnownAndReadIsOut` | item (d) | none | Bounded; carried by `KnownAndReadLeavesOnePair` (a proof) and the paper line under `ResidualIsNeeded` |
| `CarriesNothingIsOut`: if every state and law give the same possible observations, never In | item (e) | none | Bounded |
| `UnreachableDoesNotCount`: det; the state is known and the possible laws agree on a set of states closed under them that contains it; then not In | item (f) | none | Bounded |
| `UnreachableUncertaintyExists` | (the hypothesis above can be met with more than one pair left) | found | Instance |
| `LeavingIsFinal`: det; Out at a step implies not In at any later step | item (g) | none | Bounded |
| `OutIsKept`: det; a matched relation that covers what is left possible now covers what is left possible next | item (g) | none over runs of 3 steps; none in the step form | Step check only. Paper: a pair left next comes from a pair left now by the one action taken; matched pairs go to matched pairs; with functions for kernels the successor is the only one. With `NotBoth` this gives `LeavingIsFinal`. |
| `OutIsNotKeptUnderChance` | item (g): "Without that condition, being out need not be final" | found | Instance |
| `RenewalReenters`: Out at a step and In at a later one | the same | found | Instance |
| `OutOnOneRunInOnAnother` | "a run can be pointwise-out while the loop is in" | found | Instance |
| `InWhileOwnConductShowsNothing`: In at every step but the last, while the run's own actions never rule out a law | "Whose uncertainty" | found | Instance |
| `SameStateSameFuture`: det; one law, one state, one action: the same next state and observation | under every "out" item | none | **Proof (step; size by hand)**: 4 moments |
| `TabularInMeansUnvisitedReachable` (1 and 2 actions) | item (c), deterministic successor maps | none | Bounded, and narrowly: exactly 2 states, every successor map present (4 laws, 16 laws) |
| `TabularUnvisitedReachableMeansIn` | the same sentence, other direction, as written | **found** (one state) | A counterexample to the sentence as written; see `notes/50` §5 |
| `TabularUnvisitedReachableMeansInWithTwoStates` (1 and 2 actions) | the same, two states | none | Bounded, as above |
| `HousingTwin` | the housing result | found | Instance, of one loop and its twin. Not the result: the result says *every* loop has one. |

### Agency and coupling

| Claim | From | Result | Worth |
|---|---|---|---|
| `ZeroCouplingHasNoContrast` | `post-causal-structure`: zero coupling is outside the agency scope | none | Bounded; carried by the next line |
| `ZeroCouplingIgnoresTheAction`: det; zero coupling; one law, one state: the same next state and observation whatever is done | the same | none | **Proof (step; size by hand)**: 4 moments |
| `ContrastNeedsTwoActions` | `scope-agency`, conditions 3 and 4 | none | Immediate from the definition of a contrast |
| `NoContrastButNotZero` | `scope-agency` against `post-causal-structure` | found | Instance; `notes/50` §2 |
| `ContrastThroughPerceptionAlone` | `scope-agency`, "Which contrast counts" | found | Instance; `notes/50` §1 |
| `ContrastWithoutAdaptiveScope`: a contrast in a loop that is Out from the start with one pair possible | the agency scope is an intersection | found | Instance |

Plus six examples whose only job is to show that a claim's hypothesis can be met (`SomethingIsIn`, `AKnownReadLoopRuns`, `ASilentChannelWithUncertainty`, `AZeroCoupledRunWithChoice`, `ATabularLoop`, `ATabularLoopWithTwoActions`): all found.

Control. With what is left possible filtered by the observation the *old* state would give (`scope-sab1`), `KSound`'s step check finds a counterexample.

## What "bounded" leaves open for the claims about In

A claim "… implies not In" fails by a probe: a pair that some run rules out at some later step. The number of steps is how far ahead the model can see. Two things can be said.

**Under det the number of steps needed is computable from the other sizes (argued, standard, not run as such).** Two (law, state) pairs that some action sequence tells apart are told apart by one of length at most the number of pairs minus one: group the pairs by what they show in one step, refine by where one step takes them, and so on; each round that changes anything splits a group, and there are at most that many groups. So with at most $L$ laws and $S$ states, $L \cdot S - 1$ steps after the step in question are enough. At 3 laws and 3 states that is 8 steps, and the main run has 2. So the main run's "none" for those claims covers failures that show within two steps, at those sizes.

**A complete run at a smaller size.** `./complete22.sh` reruns the claims of that form with det as a rule, at most 2 states, 2 laws, 2 actions, 2 observations, and 5 steps (3 after the second step, which is what 4 pairs need). Results are in `runs/complete22.txt` and at the foot of this file. For claims whose hypothesis is only about what is left possible at the step in question, any such situation at any step is also a situation at the first step of some declared world, so the first step is enough; `LeavingIsFinal` speaks of two steps and is covered when the later of them is the second.

**With chance, no such bound of that size.** Ruling a pair out is then a question of which futures are possible from it, and the corresponding bound is on sets of pairs: exponential in their number. I did not pursue it.

**The route to proofs for these** is the one the loop model took: say the claim one step at a time. That needs the probe to be something that unfolds beside its run, which the notation cannot say (`notes/20`). The four claims marked "Proof (step; size by hand)" in this section, with `OutIsKept`, are the parts of that route that could be said without it.

## The answer in one paragraph

Of the claims taken from the first five segments (the loop, the chronica, the causal postulate), every one that is a statement about all steps is a proof, at sizes between 2 moments with 2 to 5 atoms of each other kind and 4 moments with 3 to 9. Of the claims taken from the two scope segments, six are proofs in the same way (what the history leaves possible, and what det and zero coupling do in one step); the membership items themselves are bounded checks over all small loops, with the paper arguments beside them short enough to give in the table; and the rest are instances, which need no size.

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
