# The relational reading of the adaptive scope

*2026-12-05. An argument from `scope-adaptive-system` (read whole), by the agent that built the model. Read by nobody else. What is run and what is argued is marked.*

## The segment's predicate

A loop is in the adaptive scope at $t$ when $\sup_{\pi'} I_{\pi'}(S_t ; F_t \mid \mathcal C_t) \gt 0$: under some continuation, the future stream carries information about the typed target $S_t = (\Omega_t, \theta)$ beyond the history. That is a statement about probabilities, and a relational model has none.

## What the model has instead

A `Law` is the *support* of the segment's kernels: for each state and action, which next states are possible; for each state reached and the action that reached it, which observations are possible. A `Loop` is a set of (law, first state) pairs, the support of $\pi_0$. A `Run` carries `K`, the set of (law, state now) pairs its chronica so far leaves possible, computed step by step:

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

What this rests on: (h′) as the segment states it, which I did not re-derive; and my three steps above.

## Claim 2 (argued): with chance in the kernels, `In` implies in, and not the reverse

If some future has positive probability from one pair in the posterior's support and zero from another, the block laws at those two pairs differ, so by (h′) the loop is in. That is `In`.

The reverse fails. Two possible laws can give every future positive probability with different weights: a coin whose bias is $0.3$ or $0.7$. No future ever rules either out, so `In` is false at every history, while the loop is in (the posterior over the bias moves at every toss). The segment's own leading examples are of this kind: the tabular learner under Dirichlet rows ("no row's posterior is ever a point mass, so the learner is in at every finite $t$ and never leaves"), and the Kalman filter.

The segment's item (c) contains both kinds side by side, which makes the boundary easy to state in its own words: "If the rows are put instead on deterministic successor maps, one visit fixes a row" is the kind this model sees, and "On a finite state space with the rows under independent Dirichlet laws" is the kind it cannot.

## Being out

`Out[r, t]` says: there is a relation on (law, state) pairs, closed under every action, relating only pairs with the same possible observations, that relates every two pairs in `K` at `t` (a bisimulation; `matched` in the model). When every kernel is a function this is exactly "no action sequence tells any two pairs in `K` apart", so `Out` is exactly "not in". With chance it is sufficient for "no future rules anything out" and not necessary (two pairs can have the same possible futures without being matched step by step).

Why it is written as a found relation and not as "there is no probe": an Alloy instance contains only the runs it contains. "No run in this instance rules anything out" is true of any instance that happens to lack the run. A relation that Alloy must find is a reason that does not depend on which runs are present.

## What is run

`NotBoth` (no run and step is both `In` and `Out`) has no counterexample at the sizes tried (`notes/40`). That `In` or `Out` always holds when every kernel is a function is argued above and is not a check: stating it would need "there is no probe" on one side.

## What the reading loses, in the segment's terms

- The value of the predicate, and with it "two kinds of warrant" (stock and renewal), the rates ($0.135$, $0.162$ nats; $(K-1)/(2n)$), and item (g′). Renewal survives only as a yes or no: `RenewalReenters` finds a loop that is `Out` at one step and `In` at a later one, which under functions for kernels cannot happen (`LeavingIsFinal`, `OutIsKept`).
- Item (h) (only the prior's null sets matter) becomes the modeling choice itself: a `Loop` *is* a support.
- The averaged predicate. `In` is pointwise at one run's history.
- Every loop that is in only by reweighting.
