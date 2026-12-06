# What chapter 1 needed from the notation

*2026-12-05. A count made from the two model files as they stand (`chikara/loop.model.kdl`, `chikara/scope.model.kdl`), by the agent that wrote them. Observations about one chapter of one theory written by one mind in one evening; nothing here is a recommendation about Chikara that has been tested on a second model.*

## What udon's tree needed and chapter 1 did not

Containment (`holds`), cases (`is`, `only-cases`), `alone`, `exactly-when`, `carries`. Chapter 1 has no thing inside another thing and no kind that is a case of another. Its nouns are flat: a state, an observation, an action, a law, a run.

## What chapter 1 needed and udon's tree did not

1. **A map of several arguments** (`map "T" from="Omega Act" to="Omega"`). The transition law, the observation law, a policy, and the constructor of a chronica are all this. Udon's keyed containment (`holds … by="Name"`) is the one-argument case with containment attached.
2. **Steps.** A run has a state, an observation and an action *at each step*, and its rules join one step to the next. `at-each-step`, `starts`, `next`, and the three ways of writing a stepped field (`x.f`, `x.f'`, `x.f@k`).
3. **Formulas.** Every rule of udon's tree was a consequence of a declaration. Here all sixteen rules of the two `Run` kinds (four `starts` and four `next` each) are formulas, and so is every claim. They are Alloy's relational logic, passed through.
4. **Claims with a shape.** `always` (with `given`, `assuming`, `keeps`), `step`, `holds`, `example`. The shape is what lets the lowering produce the one-step checks without being told how.
5. **A value built from parts** (the chronica). The first notation has `type` for values "about which only sameness is known" and `kind` for things with a place. A chronica is neither: it is a value (the same whenever its content is the same) with structure (an earlier chronica, an action, an observation). I wrote it as a kind `Chron` plus a sole kind `Hist` holding its two constructors as maps. That worked and has a property worth knowing (next section), but a list type would have said it in one line and would lower to OCaml as a list.
6. **A witness** (`Probe`, `Cert`, `Region`). Three kinds exist only so that a claim can say "there is a … such that". See the section on witnesses.

## The formula shapes that occurred

| Shape | Example | Where |
|---|---|---|
| a stepped field is a map applied to fields | `r.om' = r.law.T[r.om][r.ac][r.w']` | 7 of the loop model's 8 run rules (the eighth sets the first state) |
| a stepped field is among a map's values | `r.om' in r.law.T[r.om][r.ac]` | 3 of the scope model's run rules (first observation, next state, next observation) |
| a stepped field is a set built by filtering and following a map | `r.K' = { l, y \| some x \| l -> x in r.K and y in l.T[x][r.ac] and r.ob' in l.h[y][r.ac] }` | the scope model's two rules for `K`, and the same inside `Probe` |
| two things that unfold are compared field by field | `r1.om = r2.om and r1.ob = r2.ob` | the claims with two runs (`NoAnticipation`, `ForkIsPermanent`, `CausalOrder`, `KIsOfTheChronica`) |
| a condition on every argument of a map | `all x, a, b \| l.T[x][a] = l.T[x][b]` (`det`, `reads`, `zero`) | `det`, `reads`, `zero`, and inside claims |
| there is a witness with a property | `some c : Cert \| matched[c] and r.K@t -> r.K@t in c.E` | `In`, `Out`, `noContrast`, and the claims that name a `Region` |
| a relation stays closed under every action | `matched` | `matched` |
| before, after, at some later step | `all k : t.prevs + t`, `some u : t.nexts` | `sameHist`, `In`, `Contrast`, `visited`, and most `holds` claims |
| following a field any number of times | `r.ch@t in r.ch@u.^prev` | `ChronicaGrows`, `ForkNeverPrefix`, and the rule that no chronica is its own past |
| one row of a map changed | `m.T = l.T - (x -> a -> Omega) + (x -> a -> y)` | `tab` |
| how many | `one`, `lone`, `not lone` | throughout; no numbers anywhere |

No arithmetic, no integers, no strings. Every count is "none, one, at most one, more than one".

## Three things about lowering that the model taught

**A value should be lowered as its constructors, not as "same content means same thing".** My first `Chron` had three fields and a rule "no two chronicae have the same earlier chronica, action and observation". That rule does not only forbid: read closely it says "two different chronicae differ *somewhere*", and deleting the atom where they differ breaks it. Written instead as two maps on `Hist` (`root` from an observation, `ext` from a chronica, an action and an observation, each giving at most one chronica), sameness of content is the maps being functions, which only forbids. The loop model's step module has no rule that makes anything exist, and this is why.

**"There is no way to …" should be written as "there is a witness that …".** The adaptive scope says a loop is *out* when no continuation shows anything. Written as "no run exists that …" it would be true in any Alloy instance that merely lacks the run. Written as "there is a relation on (law, state) pairs that is closed under every action and relates every two pairs the history leaves possible" (`Out`), Alloy has to find the relation, and a found relation is a real reason. *In* is likewise a found witness (`Probe`). The model never negates either one inside a claim's hypothesis: every claim is of the form "… implies not In" or "… implies not Out", so its failure is two things found. This matters for any claim about "all continuations", "nothing reachable", "no policy can": the shapes chapter 1 uses on every page.

**A reason should be sayable as an expression, not only as something to find.** A `Probe` follows a pair along a run from a given step, and I first thought the claims about `In` could become proofs only if the notation could say that a probe unfolds in step with its run. The independent reader found the shorter way (`45-the-membership-items-as-theorems.md`): one lemma on paper, after which each item is "under this hypothesis, *this* relation is matched". For that the notation needs a definition that takes a relation (`matchedR`), which pass-through already allows. A word for "unfolds beside" may still be worth having; these claims do not need it.

## What does not lower to OCaml

The first notation lowered to OCaml types. Nothing here was lowered to OCaml. The declarations could be (a law is a record of functions, a chronica is a list, a run is a fold), but the rules and claims are Alloy text, and a formula the notation does not own lowers to one target. If Chikara is to lower a model like this one to two targets, the eleven shapes in the table above are the ones its own formulas would have to cover; the third, sixth and seventh are where an executable target and a solver differ most (a set built from a witness is a loop in OCaml and a constraint in Alloy; a witness is found by Alloy and would have to be computed in OCaml).
