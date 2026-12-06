# The relational reading of the adaptive scope

*2026-12-05. An argument from `scope-adaptive-system` (read whole), by the agent that built the model. Corrected after the independent read (`de-novo-feedback-1.md` §4): the first version described a `Law` atom two incompatible ways and did not say what each result means for the segment under chance. The reader checked Claim 1 against item (h′) as the segment states it and agreed with Claim 2's argument. What is run and what is argued is marked.*

## The segment's predicate

A loop is in the adaptive scope at $t$ when $\sup_{\pi'} I_{\pi'}(S_t ; F_t \mid \mathcal C_t) \gt 0$: under some continuation, the future stream carries information about the typed target $S_t = (\Omega_t, \theta)$ beyond the history. That is a statement about probabilities, and a relational model has none.

## What the model has instead

A `Law` atom is **one kernel pair, of which the model records only the support**: for each state and action, which next states are possible; for each state reached and the action that reached it, which observations are possible. Two different kernels with the same support are two atoms with equal fields, which the model cannot tell apart. (The other reading, an atom as a support *pattern* standing for every kernel with that support, would make "one possible law" not mean "the law is known", and the claims about a known law would then be false of the segment: a tabular learner under full-support Dirichlet rows is one pattern.) A `Loop` is a set of (law, first state) pairs, the support of $\pi_0$. A `Run` carries `K`, the set of (law, state now) pairs its chronica so far leaves possible, computed step by step:

```
starts "r.K = { l : Law, x : Omega | l -> x in r.loop.poss and r.ob in l.h1[x] }"
next   "r.K' = { l : Law, y : Omega | some x : Omega | l -> x in r.K and y in l.T[x][r.ac] and r.ob' in l.h[y][r.ac] }"
```

`In[r, t]` says: there is a run with the same chronica as `r` up to `t`, and a pair in `K` at `t`, such that following that pair along that run's later actions and observations, it is ruled out at some later step. **Some possible future rules out something the history leaves possible.**

## Claim 1 (argued): when every kernel is a function, this is the segment's pointwise predicate exactly

The segment's item (h′) covers finite state, observation and action spaces. It says membership, pointwise at a history of positive probability, depends on $\pi_0$ only through its support, and that "the predicate fails exactly when, for every continuation, block and history of positive probability, that block law is constant almost everywhere under the posterior given the history."

Suppose every kernel entry is $0$ or $1$: the next state and the observation are functions of the state and the action, and all chance is in the draw of the first state and the law. Then:

- the posterior given a history is supported on exactly the pairs the history leaves possible (`K`);
- the law of a block of the future, given a pair and the history, is a point mass on what that pair produces under the continuation's actions;
- so "constant on the posterior's support" reads: under every continuation, every pair in `K` produces the same observations.

If two pairs in `K` produce different observations under some continuation, then up to the first difference their histories agree, so the continuation (a function of the history and independent randomness) can take the same actions on both; the fixed sequence of those actions tells them apart. A run from the first pair along that sequence is a possible future that rules the second pair out. Conversely a possible future that rules out a pair in `K` is a continuation under which that pair and the true one produce different observations.

So, under functions for kernels: **pointwise in, exactly when `In`**. And the segment says that with discrete histories the loop is in at $t$ exactly when it is pointwise-in at some history of positive probability.

What this rests on: my three steps above, and less of the segment than I first thought. The second reader pointed out that Claim 1 does not need item (h′) at all: with functions for kernels on finite spaces there are finitely many (first state, law) points, each of positive weight; the posterior after a history is a finite distribution on the pairs left possible; and a mutual information with a finite variable is zero exactly when the other variable's conditional law is the same at every value of positive weight. That is the definition. Item (h′) does its work when the possible laws form a continuum. I agree, and it makes the claim firmer.

## Claim 2 (argued): with chance in the kernels, `In` implies in, and not the reverse

If some future has positive probability from one pair in the posterior's support and zero from another, the block laws at those two pairs differ, so by (h′) the loop is in. That is `In`.

The reverse fails. Two possible laws can give every future positive probability with different weights: a coin whose bias is $0.3$ or $0.7$. No future ever rules either out, so `In` is false at every history, while the loop is in (the posterior over the bias moves at every toss). The segment's own leading examples are of this kind: the tabular learner under Dirichlet rows ("no row's posterior is ever a point mass, so the learner is in at every finite $t$ and never leaves"), and the Kalman filter.

The segment's item (c) contains both kinds side by side, which makes the boundary easy to state in its own words: "If the rows are put instead on deterministic successor maps, one visit fixes a row" is the kind this model sees, and "On a finite state space with the rows under independent Dirichlet laws" is the kind it cannot.

## Being out

`Out[r, t]` says: there is a relation on (law, state) pairs, closed under every action, relating only pairs with the same possible observations, that relates every two pairs in `K` at `t` (a bisimulation; `matched` in the model). When every kernel is a function this is exactly "no action sequence tells any two pairs in `K` apart", so `Out` is exactly "not in". With chance it is sufficient for "no future rules anything out" and not necessary (two pairs can have the same possible futures without being matched step by step).

Why it is written as a found relation and not as "there is no probe": an Alloy instance contains only the runs it contains. "No run in this instance rules anything out" is true of any instance that happens to lack the run. A relation that Alloy must find is a reason that does not depend on which runs are present.

## What each result says about the segment (added after the independent read)

With chance in the kernels, three things hold, and no more:

- `In` implies the segment's "in".
- `Out` implies that `In` never holds (`notes/45`, the lemma). It implies the segment's "out" only where one pair is left, or where every kernel is a function.
- "not `In`" by itself implies nothing about the segment.

The reader ran the sharp case: two laws with identical fields, not functions, both left possible, a matched relation relating them, nothing `In`. The model says `Out`. If those two atoms are a coin of bias $0.3$ and one of bias $0.7$, the segment says in.

So, for the results in `notes/40` that are not under "every kernel is a function":

| Result | What it says about the segment |
|---|---|
| `ResidualIsNeeded`, `ChannelMustVary` (their conclusions follow from `In`) | The model's statement is "`In` needs more than one pair, and more than one observation". The segment's items are about its own "in", which is wider than `In`. Item (a) and condition 2 are true of the segment by its own short arguments; these checks show the model agrees where it can see. |
| `KnownAndReadIsOut`, `KnownAndReadLeavesOnePair` | One pair is left, which is a point-mass posterior under either reading. These are item (d), with or without chance. |
| `CarriesNothingIsOut` | Item (e) only for functions for kernels, or a known law. Under chance its hypothesis includes a case item (e) puts *in* by name: "A noise channel whose law the agent was not given … its observations carry information about $\theta_h$, and the loop is in". The model cannot see that case. |
| `NotBoth` | That a reason for being out excludes a witness of being in. Not that the segment's predicate is a yes or no. |
| examples that show `Out` (`ResidualIsNotEnough`, `OutOnOneRunInOnAnother`, `RenewalReenters`) | As first written they did not require functions for kernels or a single pair, so the instance Alloy found might not have been the segment's "out". They now do (the first two require every kernel a function; the third requires one pair left at the step where it is `Out`). |

## What is run

`NotBoth` (no run and step is both `In` and `Out`) has no counterexample at the sizes tried (`notes/40`), and is proved on paper as the lemma of `notes/45`. That `In` or `Out` always holds when every kernel is a function is argued above and is not a check: stating it would need "there is no probe" on one side.

## Where this reading stops is not where every relational model must (the second reader's point)

Everything above is the *support* reading. I wrote in the debrief that its blindness to reweighting is "the place a relational model of this theory stops", and did not try to get past it. The loop model in this same directory writes chance as an explicit draw (`Noise`). If draws are read as equally likely, a kernel's weights are counts of draws: a coin of bias one third is three draws of which one gives heads. Membership is a question of *same or different*, never of how much, so "two possible pairs give some future different numbers of draw sequences" would say "in" for the coin, with a count and no probability. The second reader ran a one-step toy of this (`de-novo-2/coin-counting.als`) and built nothing further; neither did I. What would still be out of reach is the value of the predicate, the rates, and continuous priors. This is an open edge.

## What the reading loses, in the segment's terms

- The value of the predicate, and with it "two kinds of warrant" (stock and renewal), the rates ($0.135$, $0.162$ nats; $(K-1)/(2n)$), and item (g′). Renewal survives only as a yes or no: `RenewalReenters` finds a loop that is `Out` at one step and `In` at a later one, which under functions for kernels cannot happen (`LeavingIsFinal`, `OutIsKept`).
- Item (h) (only the prior's null sets matter) becomes the modeling choice itself: a `Loop` *is* a support.
- The averaged predicate. `In` is pointwise at one run's history.
- Every loop that is in only by reweighting.
