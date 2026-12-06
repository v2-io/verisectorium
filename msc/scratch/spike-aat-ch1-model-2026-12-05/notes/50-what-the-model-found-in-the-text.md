# What writing the model found in the text

*2026-12-05. Five places in chapter 1 of `~/src/arch/asf/01-aat-core/` where the model needed a decision the text does not make, or found two statements that do not agree. Each has the instance or check that shows it. None is entered anywhere in ASF: this spike writes only in its own directory, and whether any of these is an item for ASF's ledger is Joseph's or the lead's to say. Quotations are from the segments as they stood at ASF commit `68f6864`.*

*What kind of finding these are: every one is about the fit between sentences. None says the theory is wrong.*

## 1. Two boundaries for the agency scope (the one with most content)

`scope-agency`, Formal Expression, condition 4: "there exist distinct actions $a, a'$ whose interventional outcome distributions differ … the agent's choices make a difference to what it can observe", stated on $P(o \mid do(a))$.

`scope-agency`, Discussion, "Which contrast counts": "Both satisfy condition 4 as written, but only the first generates Level-2 data about $\Omega$'s *causal structure* … a pure active-perception agent (choices that re-aim observation but leave $\Omega$ unchanged) sits at the boundary … The agency scope is thus the *observable* environment-interventional contrast — neither the unobservable $\Omega$-effect nor the $\Omega$-inert observation-rearrangement alone."

`post-causal-structure`, Discussion: "**Nominal coupling** ($a_t$ negligibly affects $\Omega_{t+1}$, but the agent's *choice of what to observe* produces distinguishable observation distributions): Near-passive, but still within scope", and "The *agency-scope* results apply to any agent whose choices make a causal difference to what it can observe, from strong coupling … to query-only coupling (choosing which question to ask)."

So: is an agent whose actions only choose what it sees, and never move the world, in the agency scope? The formal set says yes. `post-causal-structure` says yes. The last sentence of the Discussion paragraph says the agency scope is *not* "the $\Omega$-inert observation-rearrangement alone".

The instance: `ContrastThroughPerceptionAlone` in `chikara/scope.model.kdl` asks for a loop with a contrast (one world, one history, two actions, the same conduct afterwards, a different observation later) in which the next state never depends on the action. Alloy finds one at once. It satisfies condition 4 as written and is excluded by the Discussion's "thus".

The Discussion can be read as saying only that downstream results *use* the $\Omega$-routed contrast. If so, the sentence "The agency scope is thus …" says more than it means, and the downstream results that need the narrower contrast would each be citing a scope that is wider than what they need. Which reading is meant is a decision.

## 2. "Nominal agent" is wider than "zero coupling"

`scope-agency`: "**Nominal agents** ($P(o \mid do(a)) = P(o \mid do(a'))$ for all $a, a'$): Have choices that make no difference."

`post-causal-structure`: "**Zero coupling** ($T(\Omega_{t+1} \mid \Omega_t, a_t) = T(\Omega_{t+1} \mid \Omega_t)$ for all $a_t$ AND observation distributions are action-independent)".

`post-causal-structure`, Working Notes (the finding F3 about the word "nominal"): "its 'Zero coupling' row is what actually equals `#scope-agency`'s 'nominal agents.'"

They are not equal. `NoContrastButNotZero` finds a law under which the action moves the world between two states and every observation is the same whatever was done: no contrast, and not zero coupling. `scope-agency`'s own Discussion describes the case ("an $\Omega$-affecting action whose effect never surfaces through $h$ is equally outside"). Zero coupling implies no contrast (`ZeroCouplingHasNoContrast`, `ZeroCouplingIgnoresTheAction`); the converse fails.

A consequence for `post-causal-structure`'s four strengths: they are defined by the action's effect on $\Omega$ ("significantly affects", "marginally affects", "negligibly affects"), while scope membership is by its effect on what is observed. An agent whose actions strongly affect $\Omega$ where it never shows is "strong coupling" by the bullet and outside the agency scope by `scope-agency`. The four bullets do not have a row for it.

## 3. The first observation has no prior action

`def-observation-function`: $o_t = h(\Omega_t, a_{t-1}, \varepsilon_t)$. `def-chronica`: $\mathcal C_t = (o_1, a_1, o_2, \ldots)$. At $t = 1$ there is no $a_0$.

Already noticed: `def-chronica`'s Working Notes carry "the missing $a_0$ for the first observation $o_1$" from one auditor. What the model adds is that it could not be left alone: both models have a separate first-observation map `h1`, and `gap` lines say so. The choice has a small consequence: in the scope model two laws can differ *only* in `h1`, which is uncertainty about how an observation already made was made, and nothing later can bear on it (the instance Alloy first gave for `ResidualIsNotEnough` was exactly this).

## 4. Condition 3 of `scope-agency` is implied by condition 4

`scope-adaptive-system` says of its own two conditions: "Condition 1 implies this one rather than adding to it … it is kept as the visible gate." `scope-agency` lists "At least binary choice" and "At least one action has causal effect" as two conditions added, and its Discussion says "Binary choice ($\lvert\mathcal{A}\rvert \geq 2$) is necessary but not sufficient." Necessary, yes; and also redundant, since condition 4 begins "there exist distinct actions". (`ContrastNeedsTwoActions`; it is immediate.) The parallel remark is missing, nothing more.

## 5. One sentence of item (c) needs "with at least two states"

`scope-adaptive-system`, item (c): "If the rows are put instead on deterministic successor maps, one visit fixes a row: the learner is in exactly while some continuation can, with positive probability, reach a pair it has not visited."

With one state every successor map is the same map, so no row is ever in doubt, and the learner is out while every pair is unvisited. `TabularUnvisitedReachableMeansIn` finds this (one state, one action). With exactly two states and one or two actions, both directions of the sentence have no counterexample (`TabularInMeansUnvisitedReachable`, `…2`, `TabularUnvisitedReachableMeansInWithTwoStates`, `…2`). The general test stated just before it in the same item ("an action $a$ whose row $T(\cdot \mid s, a)$ the history $\mathcal C_k$ does not fix") is right as it stands and already covers the one-state case. This is the smallest finding here.

## Looked for and not found

- `scope-adaptive-system`'s items (a), (d), (e), (f), (g), condition 2, and the three "a run can be …" remarks (pointwise-out while the loop is in; in while the agent's own conduct shows nothing; out need not be final where something renews) all came out as written, at the sizes in `notes/40`.
- The housing result's twin, built for one small loop (`HousingTwin`), is out while its original is in, with the same observations on the runs compared.
- The causal postulate's "consequences for the feedback loop" that the model can state (the update depends only on what came before; the chronica only grows) hold one step at a time.
