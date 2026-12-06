# Debrief: chapter 1 of AAT as a model, and which of its checks are proofs

*To Joseph, 2026-12-05, from the agent that ran the fourth spike (Claude Fable 5.2, launched by the main session). Written by re-reading my files and the run tallies, not from memory of the work. Every fragment of notation is from `chikara/loop.model.kdl` or `chikara/scope.model.kdl`; every fragment of Alloy is from `gen/`, which the lowering wrote (line breaks are mine, and `…` in one of them stands for the condition that the two moments are not on one chain); every result is a line in `runs/*.txt`. Where something is my argument and not a run, it says so. Status of independent reading is at the foot of `README.md`.*

## The short version

I read the seven segments of chapter 1 whole and wrote them as two models in a grown version of udon's throwaway notation, which lowers to Alloy. Three things came of it.

**The model.** The loop, the chronica, the causal postulate and the two scopes are all sayable, in about a page of declarations each. The adaptive scope is sayable in one particular reading: *a loop is in when some possible future can still rule out something the history leaves possible*. By the segment's own item (h′) that reading is exact when chance enters only through the first state and the law, and it is blind to learning that only shifts weights (Dirichlet rows, the Kalman filter). That blindness is the place a relational model of this theory stops inside chapter 1. From the look I had at the outline, chapter 2 onward is past it almost entirely, as the second spike's agent guessed; I did not read chapter 2.

**Which checks are proofs.** Every claim about all steps of a run in the first five segments is a proof, at 2 to 4 "moments" and under ten atoms of anything else. The method is the first spike's point 4 (say it one step at a time), and the new part is that the notation's `always` claim lets the lowering write the one-step form itself, in a module whose rules only forbid, and compute the size. The membership items of the adaptive scope are bounded checks over all small loops, with a few one-step proofs under them.

**What the model found in the text.** Five places, in `notes/50`. The one I would look at: `scope-agency`'s condition 4 and its Discussion draw two different boundaries around the agency scope, and `post-causal-structure` agrees with the first.

## 1. The loop, in the notation

```kdl
kind "Law" {
  map "T"  from="Omega Act Noise" to="Omega" count="{1,1}"
  map "h"  from="Omega Act Noise" to="Obs"   count="{1,1}"
  map "h1" from="Omega Noise"     to="Obs"   count="{1,1}"
}
kind "Run" as="r" {
  has "law" "Law" count="{1,1}"
  has "pol" "Policy" count="{1,1}"
  has "om1" "Omega" count="{1,1}"
  at-each-step "om"  "Omega" count="{1,1}"
  at-each-step "ob"  "Obs"   count="{1,1}"
  at-each-step "ac"  "Act"   count="{1,1}"
  at-each-step "ch"  "Chron" count="{1,1}"
  at-each-step "eps" "Noise" count="{1,1}"
  at-each-step "w"   "Noise" count="{1,1}"
  starts "r.om = r.om1"
  starts "r.ob = r.law.h1[r.om][r.eps]"
  starts "r.ch = Hist.root[r.ob]"
  starts "r.ac = r.pol.act[r.ch]"
  next "r.om' = r.law.T[r.om][r.ac][r.w']"
  next "r.ob' = r.law.h[r.om'][r.ac][r.eps']"
  next "r.ch' = Hist.ext[r.ch][r.ac][r.ob']"
  next "r.ac' = r.pol.act[r.ch']"
}
```

How to read it. `map` is new: a field with arguments. $T$ takes a state, an action and a draw of chance and gives exactly one next state; that is `def-action-transition`'s $\Omega_{t+1} \sim T(\cdot \mid \Omega_t, a_t)$ with the chance written as an input, so that "the draw is fresh" is simply that each step has its own `w`. `at-each-step` is new: a field with a value at every step. In a rule, `r.om` is its value now and `r.om'` its value at the next step. The four `next` rules are the loop of `def-action-transition`'s Discussion read left to right: the state moves, the observation is made of the new state and the *prior* action, the chronica is extended by that action and that observation, and the policy chooses from the chronica.

Two things the text does not give and the model had to have. $o_t = h(\Omega_t, a_{t-1}, \varepsilon_t)$ has no $a_0$, so there is a separate `h1` for the first observation (an auditor had already noted the missing $a_0$ in `def-chronica`'s Working Notes). And a chronica has to be a *value*: the same whenever its content is the same. I wrote it as a kind with two constructors, `Hist.root` (from a first observation) and `Hist.ext` (from a chronica, an action and an observation), each giving at most one chronica. Why that and not "no two chronicae have the same content" matters for point 3.

## 2. One claim, lowered twice

```kdl
claim "CausalOrder" form="always" {
  for "r1" "r2" "Run"
  given "r1.law = r2.law and r1.pol = r2.pol and r1.om1 = r2.om1"
  assuming "r1.eps = r2.eps and r1.w = r2.w"
  keeps "r1.om = r2.om and r1.ob = r2.ob and r1.ch = r2.ch and r1.ac = r2.ac"
}
```

This is my reading of `post-causal-structure`'s "event $A$ can be a cause of event $B$ only if $A$ temporally precedes $B$": two runs with the same law, policy and first state (`given`), and the same chance at every step so far (`assuming`), are the same in everything so far (`keeps`). So nothing later made a difference to anything earlier.

The lowering writes it once over whole runs:

```alloy
assert CausalOrder {
  all r1, r2 : Run, t : Tick |
    ((r1.law = r2.law and r1.pol = r2.pol and r1.om1 = r2.om1)
     and (all k : t.prevs + t | r1.eps[k] = r2.eps[k] and r1.w[k] = r2.w[k])) implies
    ((r1.om[t] = r2.om[t] and r1.ob[t] = r2.ob[t] and r1.ch[t] = r2.ch[t] and r1.ac[t] = r2.ac[t]))
}
CausalOrder_whole : check CausalOrder for 3 but 5 Chron
```

No counterexample. That says: none in runs of at most three steps. The number of steps is the dimension the first spike found expensive, and no scope settles it.

And once in a second module where a run is a chain of *moments* joined by `nxt`, as two checks:

```alloy
assert CausalOrder_step {
  all r1, r2 : Run |
    (… some r1.nxt and whole[r1] and whole[r1.nxt] and some r2.nxt and whole[r2] and whole[r2.nxt]
     and (r1.law = r2.law and r1.pol = r2.pol and r1.om1 = r2.om1)
     and (r1.eps = r2.eps and r1.w = r2.w) and (r1.nxt.eps = r2.nxt.eps and r1.nxt.w = r2.nxt.w)
     and (r1.om = r2.om and r1.ob = r2.ob and r1.ch = r2.ch and r1.ac = r2.ac)) implies
    (r1.nxt.om = r2.nxt.om and r1.nxt.ob = r2.nxt.ob and r1.nxt.ch = r2.nxt.ch and r1.nxt.ac = r2.nxt.ac)
}
CausalOrder_step_c : check CausalOrder_step
  for 2 but 4 Run, 7 Omega, 5 Obs, 5 Act, 9 Noise, 3 Law, 5 Chron, 3 Policy
```

("true at a first step" is `CausalOrder_start`, the same shape.) Both find nothing, and a third command finds an instance of the step check's hypotheses, so it is not empty.

| command | result |
|---|---|
| `CausalOrder_whole` (3 steps) | none |
| `CausalOrder_start_c` (2 moments) | none |
| `CausalOrder_step_c` (4 moments) | none |
| `CausalOrder_step_live` | found |
| `CausalOrder_step_c` in the sabotaged copy `loop-sab1` | found |

The sabotaged copy changes one rule: the observation depends on the action chosen *at* that step, which is chosen from a chronica containing that observation. That is a cause running backwards through the policy, and the step check catches it.

## 3. Why the step check is a proof, and where its numbers come from

In the step module every declaration is weakened so that it only forbids: "exactly one" becomes "at most one", and there is no ordered step type. The rules of the loop model then only forbid as well, and the first spike's theorem applies: a counterexample of any size can be cut down to the atoms its failure names. The failure of `CausalOrder_step` names four moments. Every other atom it needs is the value of one of their fields: one per run for a field that does not change (`law`, `pol`, `om1`), one per moment for one that does. Add one more of each kind for anything the claim's words reach past those. That is where "7 Omega" comes from: 2 for `om1`, 4 for `om`, 1 more. The lowering does this count from the declarations.

The step from "true at the start and kept by every step" to "true of every run of any length" is the ordinary induction, and it is on paper.

So, **for each `always` claim in the loop model, no counterexample in the step module is a proof for every size of everything and every number of steps.** That argument is in `notes/30`. It is mine, the generic theorem under it I know only from the two earlier debriefs, and nobody has read my application of it.

This is why the chronica is written with constructors. "No two chronicae have the same content" reads, underneath, as "any two chronicae differ somewhere", which makes something exist, and a deleted atom can break it. "`ext` gives at most one chronica" says the same thing and only forbids. A language that lowers values this way gets the cheap proof; one that lowers them the first way does not. (`notes/20`.)

All the loop model's claims of this kind, from `runs/aat_loop.step.txt`:

| claim | says | moments | result |
|---|---|---|---|
| `ChronicaExtends` | the next chronica is this one plus this action and the next observation | 2 | none |
| `ChronicaAlternates` | a chronica ends in the observation just made | 1, 2 | none |
| `NoAnticipation` | one policy, the same chronica: the same action ("the agent could not have used $o_t$ to select $a_{t-1}$") | 2, 4 | none |
| `ForkIsPermanent` | chronicae that differ at a step differ at the next ("non-forkable") | 4 | none |
| `CausalOrder` | above | 2, 4 | none |

## 4. The adaptive scope: what is still possible

`scope-adaptive-system`'s predicate is a mutual information. A relational model has no probabilities, so the second model keeps only what is *possible*:

```kdl
kind "Law" {
  map "T"  from="Omega Act" to="Omega" count="{1,N}"   // the possible next states
  map "h"  from="Omega Act" to="Obs"   count="{1,N}"   // the possible observations
  map "h1" from="Omega"     to="Obs"   count="{1,N}"
}
kind "Loop" { has "poss" "Law Omega" count="{0,N}" }   // the (law, first state) pairs the agent's design leaves possible
kind "Run" as="r" {
  …
  at-each-step "K" "Law Omega" count="{0,N}"
  starts "r.K = { l : Law, x : Omega | l -> x in r.loop.poss and r.ob in l.h1[x] }"
  next "r.K' = { l : Law, y : Omega | some x : Omega | l -> x in r.K and y in l.T[x][r.ac] and r.ob' in l.h[y][r.ac] }"
}
```

`K` is what the run's history leaves possible for the segment's typed target $S_t = (\Omega_t, \theta)$: start from the declared pairs consistent with the first observation; at each step, move each pair by the action taken and keep it if the new observation was possible from it. A `Loop` is the support of the segment's $\pi_0$, which is exactly what its item (h′) says membership depends on in finite worlds.

Then:

- **In**, at a run's history at a step: some run with that same history, continued somehow, rules out a pair in `K`. Written as a thing Alloy has to find (a `Probe`).
- **Out**: there is a relation on (law, state) pairs, kept by every action and relating only pairs with the same possible observations, that relates every two pairs in `K`. Also a thing Alloy has to find (a `Cert`).

Why both are things to find. "No continuation shows anything" cannot be written as "there is no such run", because an Alloy instance holds only the runs it holds, and the sentence would be true of any instance that lacks the run. So "out" is its *reason*, and every claim is of the form "… implies not In" or "… implies not Out": its failure is two things found. Chapter 1 says "no continuation", "no policy can reach", "whatever is done" on every page; this is the shape all of those need.

How exact the reading is (argued in `notes/10`, from item (h′); not run). If every kernel is a function, In is exactly the segment's predicate at that history. With chance in the kernels, In implies the segment's "in" and misses every loop that is in only because weights shift: a coin of bias $0.3$ or $0.7$ never rules either out. The segment's item (c) has both kinds in consecutive sentences: deterministic successor maps (seen here) and Dirichlet rows (not).

## 5. The membership items, run

"det" below is "every kernel is a function". Sizes: every loop with at most 3 states, observations, actions, laws, declared worlds and runs, over 3 steps, unless stated.

| item of the segment | claim or example | result |
|---|---|---|
| (a) residual uncertainty is necessary | `ResidualIsNeeded` | none |
| (a) … not sufficient | `ResidualIsNotEnough` | found |
| condition 2: "Condition 1 implies this one" | `ChannelMustVary` | none |
| (d) observed state, known law: out | `KnownAndReadIsOut` | none |
| (e) a channel that carries nothing | `CarriesNothingIsOut` | none |
| (f) unreachable uncertainty | `UnreachableDoesNotCount` | none |
| (g) leaving is final where nothing renews | `LeavingIsFinal` (det) | none |
| (g) "being out need not be final" otherwise | `RenewalReenters` | found |
| "a run can be pointwise-out while the loop is in" | `OutOnOneRunInOnAnother` | found |
| in, while the agent's own conduct shows nothing | `InWhileOwnConductShowsNothing` | found |
| (c) deterministic successor maps: in only while an unvisited pair is reachable | `TabularInMeansUnvisitedReachable` (2 states; 1 and 2 actions) | none |
| (c) the other direction, as written | `TabularUnvisitedReachableMeansIn` | **found**: a world with one state |
| (c) the other direction, two states | `…WithTwoStates` (1 and 2 actions) | none |

So the segment's items hold in this reading at these sizes, with one sentence of (c) needing "at least two states" (with one state there is one successor map, and nothing to learn while every pair is unvisited).

**The housing result on one loop.** The segment says every loop has an observationally identical twin that is out. I pinned the smallest case I could think of as an example, and Alloy confirms it is an instance:

- the original: one state; a hidden bit that never changes, so by the segment's invariance cut it is law, and there are two possible laws; the first observation is blank and every later one shows the bit;
- the twin: one known law; three states "not yet shown", "shown 0", "shown 1"; from the first, chance moves to one of the others; the channel reads the state.

The two have the same possible histories. The original is In at the first step (the next observation rules out a law). The twin is Out at every step (one pair possible throughout). `HousingTwin`: found. This is one loop and its twin, not the result, which is about every loop.

**What has a proof under it.** Four claims about what the history settles, and two about what det and zero coupling do in a single step, are `always` or `step` claims and pass their step checks (`runs/aat_scope.step.txt`):

| claim | says | result |
|---|---|---|
| `KSound` | the true pair is always in `K` | none |
| `KIsOfTheChronica` | two runs of one declared world with the same chronica have the same `K` (the housing result's "the posterior given a history does not depend on the policy that produced it") | none |
| `ReadStateFollowsTheChronica` | one law, a channel that reads the state: the same chronica, the same state | none |
| `KnownAndReadLeavesOnePair` | law known, state read: `K` is exactly the true pair, with or without chance | none |
| `SameStateSameFuture` | det: one law, one state, one action, the same next state and observation | none |
| `ZeroCouplingIgnoresTheAction` | det, zero coupling: the same whatever is done | none |

Their sizes rest on a by-hand version of the deletion argument, because the rule for `K` builds a set from a witness (`notes/30`). The membership items themselves stay bounded, because a `Probe` follows a pair *along a run* and the notation has no way to say that one thing unfolds beside another; with that word, they could be said a step at a time too. `notes/40` has every check with what its result is worth.

## 6. What the model found in the text

Detail and quotations in `notes/50`.

1. **Two boundaries for the agency scope.** Condition 4 is stated on what the agent can observe, and `post-causal-structure` says query-only coupling is "still within scope". `scope-agency`'s Discussion ends: "The agency scope is thus the *observable* environment-interventional contrast — neither the unobservable $\Omega$-effect nor the $\Omega$-inert observation-rearrangement alone." An agent whose actions only choose what it sees satisfies the first and is excluded by the second (`ContrastThroughPerceptionAlone`: found).
2. **"Nominal agent" is wider than "zero coupling."** A Working Note in `post-causal-structure` says the zero-coupling row "is what actually equals" `scope-agency`'s nominal agents. An action that moves the world where it never shows has no contrast and is not zero coupling (`NoContrastButNotZero`: found). The four coupling strengths are defined by effect on $\Omega$, the scope by effect on observations, and that case has no row.
3. **The first observation has no prior action** (already in a Working Note; the model could not leave it).
4. **Condition 3 of `scope-agency` is implied by condition 4**, as `scope-adaptive-system` says of its own conditions 1 and 2. The parallel remark is missing.
5. **The one-state case of item (c)**, above.

None of these says the theory is wrong. I have entered none of them in ASF.

## 7. For Chikara

- **The notation needed three things for this chapter that it did not have for udon's tree**: maps of several arguments, steps, and formulas. The formulas are Alloy's, passed through, as you and the main session settled. `notes/20` counts the eleven shapes they took. No numbers anywhere: every count is none, one, at most one, or more than one.
- **A claim with a shape is what makes the proof mechanical.** `always` with `given`, `assuming`, `keeps` is enough for the lowering to write the start check, the step check, a search showing the step check is not empty, and the size. I wrote none of those by hand.
- **Lower values as constructors** (point 3).
- **Say "there is no way" as "there is a reason"** (point 4). A language could own this: a word for "nothing reachable", "no continuation", lowered to a found witness.
- **A word for "unfolds beside"** would bring the membership items into the one-step form.
- **What does not lower to OCaml**: every rule and claim, as written. The declarations could. The shapes where a solver and a program differ most are the set built from a witness (a constraint for Alloy, a loop for OCaml) and the found witness (Alloy finds it; a program would have to compute it).

## 8. Things about Alloy 6.2.0 worth having

- **A field with three or more arrows and a count on the last does not come back.** `sig Law { T : Omega -> Act -> Noise -> lone Omega }` with one trivial check at scope 2 ran until I stopped it (30 seconds; and five minutes before I knew the cause); with two arrows, or with plain arrows and the count stated as a fact, it answers at once. Both solvers. Found by bisection; the three small files are in `alloy-hang/`.
- `t'` is not a name in Alloy 6; the prime is the next-state operator.
- Field names `run` and `since` are keywords, and the message does not say so.
- A bound variable named like a field (`o`, `h`) shadows it.
- `alloy exec -f -o DIR` empties `DIR` first, so commands run one at a time need a directory each. `alloy exec` reads standard input, which ends a shell loop feeding it. `alloy commands` prints `9 . Check` and `10. Check` (the space goes away at two digits).

## 9. Your later question: does the model illuminate the theory?

Answered at length in `notes/60-as-an-instrument.md`, from experience. In four sentences: writing it showed me the order of things inside one step, what the typed target is, and that "out" has to be a reason and not an absence, none of which I had from reading. It hides nearly everything quantitative, and makes the adaptive scope look like a logic of striking out possibilities, which is the wrong picture of the Kalman filter and of a learner under Dirichlet rows. The instances Alloy chose were poor illustrations and the ones I designed and it confirmed were good ones. Its best service was refusing to let me write a sentence until I had decided something the prose lets a reader slide past.

## 10. What I would not lean on yet

- `notes/30`'s size argument, until someone else has read it. The runs do not test it.
- `notes/10`'s claim that In is exactly the segment's predicate when every kernel is a function. It leans on item (h′) as stated.
- Any "none" in the scope model's whole-run table as more than "none within two steps of the step in question, at those sizes". `notes/40` says what number of steps would be enough and has one complete run at a smaller size.
- My reading of the causal postulate as `CausalOrder`. It is one reading.
- The notation. It was made for these two files this evening.

## 11. Beside the task

- The brief's passed-on impression of chapter 1 (four definitions, two scopes, one postulate; a relational skeleton; sizes that matter being sequence length and steps; the route being one step at a time) was right on each count. What it could not have seen from formal sections alone is that the two scope segments, which look like the least relational part, have an exact relational core.
- `aspectus` on ASF and on the scratch directory: no anomalies.
- The machine's load was between 55 and 120 throughout, from the sibling spikes' Alloy runs. I report no timings as findings.
