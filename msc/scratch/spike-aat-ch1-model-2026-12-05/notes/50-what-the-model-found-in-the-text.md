# What was found in the text while writing the model

*2026-12-05. Five places in chapter 1 of `~/src/arch/asf/01-aat-core/` where the model needed a decision the text does not make, or found two statements that do not agree. Each has the instance or check that shows it. Quotations are from the segments as they stood at ASF commit `68f6864`.*

*On the title, changed after the second independent read: four of these five are in `notes/00`, my guesses written before any model had produced a result. So the reading found them, done by someone about to model; the solver's part was to confirm each with an instance. There is no control here to say how much the intent to model sharpened the reading, and ASF's own audits had found two of the five by reading.*

*Corrected after the independent read. I had not looked at ASF's open ledger (`vsect open`) before writing this, and the reader did: **the first and largest of the five is already an open item there**, with more in it than I had. I have since read that item and two others whole. What is new to ASF, as far as the reader and I could find, is §2. With Joseph's permission of the same evening (Working Notes may be added in ASF; nothing else changed), §2 and §5 were added as Working Notes; see the foot.*

*What kind of finding these are: every one is about the fit between sentences. None says the theory is wrong.*

## 1. Two boundaries for the agency scope (already in ASF's ledger)

**This is `item:influx-agency-condition-4-two-readings`**, opened 2026-10-30: "Condition 4 of #scope-agency is read two ways in canon, and the decision that was to settle it is tracked nowhere". It has what is below and things I did not have: that `#def-pearl-causal-hierarchy` and `#example-kalman` use the literal reading while `04-eli-core #der-severed-actuation-dynamics` needs the $\Omega$-routed one for a result marked exact; that the decision was routed to a proposal later pruned; and that "Joseph's own 2026-04-01 decision … chose 'genuine interventional leverage ... actions must causally affect the environment'; the observation-stated operationalization and the inclusion of query-only coupling were an agent's." So my closing sentence below, "which reading is meant is a decision", understates: by that item a decision exists and canon has drifted from it. A neighbouring item, `item:agentic-boundary-three-definitions`, I have not read past its title.

What this section is, then: a rediscovery from seven segments read cold, with one instance the item does not carry (`ContrastThroughPerceptionAlone`). The rest is as first written.

`scope-agency`, Formal Expression, condition 4: "there exist distinct actions $a, a'$ whose interventional outcome distributions differ … the agent's choices make a difference to what it can observe", stated on $P(o \mid do(a))$.

`scope-agency`, Discussion, "Which contrast counts": "Both satisfy condition 4 as written, but only the first generates Level-2 data about $\Omega$'s *causal structure* … a pure active-perception agent (choices that re-aim observation but leave $\Omega$ unchanged) sits at the boundary … The agency scope is thus the *observable* environment-interventional contrast — neither the unobservable $\Omega$-effect nor the $\Omega$-inert observation-rearrangement alone."

`post-causal-structure`, Discussion: "**Nominal coupling** ($a_t$ negligibly affects $\Omega_{t+1}$, but the agent's *choice of what to observe* produces distinguishable observation distributions): Near-passive, but still within scope", and "The *agency-scope* results apply to any agent whose choices make a causal difference to what it can observe, from strong coupling … to query-only coupling (choosing which question to ask)."

So: is an agent whose actions only choose what it sees, and never move the world, in the agency scope? The formal set says yes. `post-causal-structure` says yes. The last sentence of the Discussion paragraph says the agency scope is *not* "the $\Omega$-inert observation-rearrangement alone".

The instance: `ContrastThroughPerceptionAlone` in `chikara/scope.model.kdl` asks for a loop with a contrast (one world, one history, two actions, the same conduct afterwards, a different observation later) in which the next state never depends on the action. Alloy finds one at once. It satisfies condition 4 as written and is excluded by the Discussion's "thus".

The Discussion can be read as saying only that downstream results *use* the $\Omega$-routed contrast. If so, the sentence "The agency scope is thus …" says more than it means, and the downstream results that need the narrower contrast would each be citing a scope that is wider than what they need. Which reading is meant is a decision.

## 2. "Nominal agent" is wider than "zero coupling" (not found in the ledger; the one finding that adds to what ASF holds)

The equality has more behind it in ASF than one Working Note (the second reader's search, by matching lines only; I confirmed the two phrases are there): the finding F3 of audit 472913 proposes the alignment, and audit 731548 says "Endorse F3 at full strength" and, in its verification file, "they denote the same class". The nearest ledger item is `item:todo-nominal-denotes-opposite-scope-membershi-c7a1`, the naming collision. Its proposed direction includes: "`#post-causal-structure:38`'s 'zero coupling' is what actually equals `#scope-agency`'s 'nominal agents,' so consider aligning that too". The instance below is an argument against that alignment: renaming "nominal agents" to "zero-coupling agents" would change which agents the term covers.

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

**Corrected after the second read: the repair I first gave here, and wrote into ASF, was not sufficient.** The sentence needs the rows to vary independently and each to have more than one possible successor. One state is the case where no row can have more than one. With two states and correlated rows it fails too (`CorrelatedRowsBreakTheTabularSentence`). My checks could not see this because the model's `tab` builds the independence in. The ASF note has a correction appended beneath it.

With one state every successor map is the same map, so no row is ever in doubt, and the learner is out while every pair is unvisited. `TabularUnvisitedReachableMeansIn` finds this (one state, one action). With exactly two states and one or two actions, both directions of the sentence have no counterexample (`TabularInMeansUnvisitedReachable`, `…2`, `TabularUnvisitedReachableMeansInWithTwoStates`, `…2`). The general test stated just before it in the same item ("an action $a$ whose row $T(\cdot \mid s, a)$ the history $\mathcal C_k$ does not fix") is right as it stands and already covers the one-state case. This is the smallest finding here.

## 6. What `ForkIsPermanent` is not (the reader's point)

ASF's ledger has `item:influx-non-forkability-tier`: "Non-forkability is asserted at three tiers and derived nowhere … in a single-loop formalism two runs with equal event values have equal C_t, so token uniqueness has no formal object". The loop model is that formalism exactly. A chronica there is a value: two runs with the same events have the *same* chronica (`NoAnticipation` depends on it). `ForkIsPermanent` shows that two different event sequences stay different when extended. It does not give a copied agent anything of its own, and so it is not a derivation of the non-forkability that item says is missing. The loop model now carries a `gap` line saying so. The item's suggested strengthening, "a branching (tree-of-loops) model would give the token a formal object", is something a model like this one could try: the chronicae already form a tree, and what is missing is a thing that *is at* a node of it.

## 7. Two decisions the model made without my noticing (the second reader's)

ASF's `item:influx-agency-condition-4-two-readings` also says condition 4 "has an unbound state quantifier (in which Omega?) and no time index", and that passive observers are defined as $\lvert\mathcal A\rvert \lt 2$, which includes no actions at all.

- The model answers the first twice, differently. `Contrast` is at one run's state and history at one step; `noContrast` is over every state of a law. `ZeroCouplingHasNoContrast` and `ContrastThroughPerceptionAlone` use the first, `NoContrastButNotZero` the second. Both are reasonable and I chose neither on purpose.
- Every step of a run has exactly one action, so a world with no actions has no runs. The model takes a passive observer to have one action.

Both are now `gap` lines. They are two more places where the text leaves something open, found by a reader of the model and not by its writer; and they show that a formal language forces *a* decision, not a noticed one.

## Looked for and not found

- `scope-adaptive-system`'s items (a), (d), (e), (f), (g), condition 2, and the three "a run can be …" remarks (pointwise-out while the loop is in; in while the agent's own conduct shows nothing; out need not be final where something renews) all came out as written, at the sizes in `notes/40`.
- The housing result's twin, built for one small loop (`HousingTwin`), is out while its original is in, with the same observations on the runs compared.
- The causal postulate's "consequences for the feedback loop" that the model can state (the update depends only on what came before; the chronica only grows) hold one step at a time.

## What was added to ASF

Joseph, 2026-12-05, relayed by the main session: the agent "is free to add/insert additional working notes wherever it would like-- just don't remove any or change anything else over in ASF for now please."

Two ASF commits. I pushed neither; as of 2026-12-06 both are on ASF's `origin/main`, pushed by someone else. `761fcb54` (three lines added, none removed) follows the second read: a correction bullet beneath the item (c) note, which is left as first written, and a paragraph under the nominal note naming the two audits and the open item's world / channel / self typing. The second reader confirmed by `vsect check`, against an exported copy of the commit before, that `e7e4b450` lapsed no recorded check.

First, ASF commit `e7e4b450`, twelve lines added and none removed, in three segments' Working Notes:

- `post-causal-structure`: §2 above, with the instance in words and its bearing on the open naming item.
- `scope-adaptive-system`: §5 above; and a forward pointer to the support-level reading of the predicate (`notes/10`, `notes/45`).
- `scope-agency`: §4 above, one bullet.

Not added: §1 (already an open item; adding to an item is not adding a Working Note), §3 (already in a Working Note), §6 (the ledger item already says it).

How it was done: `vsect claim` on each segment first and `vsect release` after; appended by script with a check that nothing was removed (`git diff` shows no deleted line); `md-press` reports nothing to change; `vsect check` reports the structure clean. vsect's version of a segment is its body without Working Notes, so no recorded check should lapse from these. I did not verify that beyond reading `vsect help model`.
