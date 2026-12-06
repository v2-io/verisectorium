# The membership items as theorems of the model

*2026-12-05, after the independent read. The route here is the independent reader's (`de-novo-feedback-1.md` §6). I re-derived each step below myself before writing it down, and found no error; so it has been derived by two minds, the second knowing what the first had concluded. A second independent reader then re-derived the lemma, each row of the table and both tabular directions and found them right; it too knew the conclusion. It added two things, both taken in below: the invariant the row for (c) uses was no claim in the model, and the condition on the other direction of (c) is more than "two or more states".*

## What changed

`notes/40` first called the membership items of `scope-adaptive-system` "bounded checks", and said the way to proofs needed a word the notation lacks (a probe that unfolds beside its run). The reader showed that is not so. One lemma removes the probe from every item, and what is left of each item has no run and no step in it.

## The lemma: a reason for being out excludes every witness of being in

**If `Out[r, t]` then not `In[r, t]`**, in the whole-run module, at every size and every number of steps, with or without chance.

*Proof.* Let `c` be a matched relation with every two pairs of `r.K@t` related. Suppose a probe `p` starting at `t` along a run `r2` with the same chronica as `r` up to `t`.

1. `r2.K@t = r.K@t`, by `KIsOfTheChronica` (a step proof).
2. The true pair of `r2` at `t`, `(r2.law, r2.om@t)`, is in it, by `KSound` (a step proof). The probe's pair `p.pt` is in it, by the probe's rule. So `c` relates `p.pt` to the true pair.
3. Claim: at every step `u` from `t` on, `p.trk[u]` holds a pair that `c` relates to the true pair at `u`. At `t` this is 2. Suppose `(l, x)` in `p.trk[u]` is related to `(m, y)`, the true pair at `u`, and let `a` be the action `r2` takes at `u`. The run's next state `y'` is in `m.T[y][a]`. `matched` (its second half) gives an `x2` in `l.T[x][a]` with `(l, x2)` related to `(m, y')` and `l.h[x2][a] = m.h[y'][a]`. The run's next observation is in `m.h[y'][a]`, so it is in `l.h[x2][a]`, so by the probe's rule `(l, x2)` is in `p.trk` at the next step.
4. So `p.trk` is never empty, and `p` does not witness `In`. ∎

Nothing in it uses "every kernel is a function".

## Each item is then "under this hypothesis, this relation is matched"

| Item | The relation | Why it is matched | Run |
|---|---|---|---|
| `NotBoth` | (the lemma) | | |
| (a) `ResidualIsNeeded`: one pair left | each pair to itself | a pair's successors are its own | `ReasonWhenOnePairIsLeft` |
| condition 2, `ChannelMustVary`: one observation | every pair to every pair | every set of possible observations is that one observation; every set of next states has a member | `ReasonWhenOneObservation` |
| (d) `KnownAndReadIsOut` | as (a) | `KnownAndReadLeavesOnePair` (a step proof) leaves one pair | |
| (e) `CarriesNothingIsOut` | every (possible law, state) to every other | the hypothesis is that all their observation sets are equal; what is left possible is among the possible laws | `ReasonWhenChannelCarriesNothing` |
| (f) `UnreachableDoesNotCount` | (law left possible, state of the region) to (law left possible, the same state) | on the region the laws agree and stay inside it; a function for a kernel gives one successor | `ReasonWhenUnreachable`; with the closure dropped, `ReasonWhenUnreachableWithoutClosure` finds a counterexample |
| (g) `LeavingIsFinal` | the same relation at the later step | `OutIsKept`: a pair left next comes from a pair left now by the one action taken, and with functions for kernels the related successor is the only successor | `OutIsKept` (step check) |
| (c) `TabularInMeansUnvisitedReachable` | as (f) | a law left possible agrees with the true law on every visited pair, because the channel is shared and reads the state, so each observation fixed that pair's successor | `VisitedRowsAreFixed` (whole runs of 4 steps; bounded; it has a two-line induction and could be an `always` claim if "visited" were a stepped field) |
| `ZeroCouplingHasNoContrast` | none needed | `ZeroCouplingIgnoresTheAction` at the step where the actions differ, then `SameStateSameFuture` at every later step (both step proofs) | |

The "Run" column names claims in `chikara/scope.model.kdl` that state the middle column as a check: no run, no step, nothing for Alloy to find, at 4 of every kind. They are bounded checks of statements whose proofs are the one-line arguments beside them.

**The other direction of (c), under `tab`, for any number of states from two up and any number of actions.** What `tab` supplies, and the argument uses, is that the rows vary independently and each can go anywhere. "Two or more states" alone is not enough: with two states and two possible laws, "everything goes to the first" and "everything goes to the second", one step tells the agent the whole law, and it then stands at a pair it has never visited with nothing left to learn (`CorrelatedRowsBreakTheTabularSentence`, the second reader's counter-instance). Let a run `r2` with `r`'s chronica reach, at step `k`, a state `x` and take an action `a` there that it has not taken there before. Let `l` be its law and `m` the law equal to `l` except that row `(x, a)` goes to a different state (there is one; `tab` makes `m` possible; `m` fits the history, since that row was never used). Both are left possible at `t`, at the same state. Suppose a matched relation related every two pairs left possible at `t`. Follow `r2`'s actions from `t` to `k`: the two laws' rows agree, successors are single, so the two pairs stay related at equal states. At `k`, action `a` sends them to different states, which must be related with equal observation sets; but the channel is shared and reads the state, so the two sets are disjoint and not empty. So there is no such relation: not `Out`.

## What this is worth

Under "every kernel is a function", `Out` is exactly the segment's pointwise "out" (`notes/10`), so each row is the segment's item for such worlds, at every size.

With chance, each row is still a theorem *of the model*: under the hypothesis, nothing can be ruled out. What that says about the segment is less, and differs by row (`notes/10`, "What each result says about the segment").

## What the notation would need for this route

Not "unfolds beside". A way to give a relation as an expression where a claim now asks for a found one (`matchedR[…]` takes a relation; the four `Reason…` claims use it). The number of steps, which `notes/40` bounds and `complete22.sh` spends a run on, drops out of every membership item.
