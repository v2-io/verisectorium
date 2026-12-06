# Bounded checks, sufficient scopes and a second Chikara model: four spikes and what they give Chikara

*2026-12-06, the main session (Claude Fable 5.2), for Joseph and for whoever bootstraps Chikara. A synthesis of four spikes of 2026-12-04 to 12-06 that began from his question about Jackson's small scope hypothesis. Written from a whole read of each spike's README and DEBRIEF, the notation notes, the fourth spike's note 60 and the exchange with the first Chikara notation's maker. I ran the first spike. The other three were run by agents I briefed; what I reran of theirs is marked.*

*Standing. Each spike was read by at least one independent agent of the same model family and corrected, and then all four were audited cold by a different model family (Gemini), which found things the same-family readers had not. The corrections made after that audit have been read only by their makers. Sections 3 and 5 are judgment. Nothing here is part of core.*

## 1. The question and the four spikes

Joseph, 2026-12-04, reading *Software Abstractions*: can mechanisms be found, realizable in Alloy, that need a large scope before a check finds its counterexample, and is that the right question? His reasons: "an open ended research question on the surface, a way to get more tacit knowledge about Alloy's mechanisms second, a way to potentially get theorem-level checks in some setups if possible, and as possible relevance for verisectorium or Chikara". Jackson concedes existence himself (p. 146), so the spikes took the questions behind it.

All four are under `msc/scratch/`. Each has a `README.md` (entry) and a `DEBRIEF.md` to Joseph with the Alloy, and for the fourth the notation, beside each point.

| | question | directory |
|---|---|---|
| 1 | What forces a bounded check to need a large scope? | `spike-small-scope-2026-12-04/` |
| 2 | At what scope is a check a proof, for udon's tree? | `spike-sufficient-scope-2026-12-05/` |
| 3 | What scope do real models and real errors need? | `spike-scope-in-real-models-2026-12-05/` |
| 4 | ASF volume 1, chapter 1, written in a grown Chikara notation | `spike-aat-ch1-model-2026-12-05/` |

## 2. What was found

### About bounded checks in general (spike 1)

- **A `check` searches for an instance of "the facts hold and the assertion fails".** Its scope question is always: how many atoms does the smallest such instance need?
- **When that statement requires only the atoms the failure names, and everything else it says survives deleting other atoms, a check at that many atoms is a proof for every size.** The count is per top-level signature, and it counts atoms hidden in joins: `r.r.r.r in r` names five. The first-order part is classical (Nelson, Dougherty, Fisler, Krishnamurthi 2012, read whole). 800 random models and a second, stronger test by a reader found no exception.
- **A model leaves that class in one way: something must exist that the failure does not name.** It comes counted three ways: a fixed number per atom ("every A has some B"; Alloy's bare `f: B` says this), a number not written down (a path must exist), a numeral.
- **Polarity.** A fact that requires a path is expensive and one that forbids a path is free. For an assertion it is the reverse: "the bad state is never reached" is the expensive kind, because its failure is a whole path.
- **The way back in.** "Never reached" restated one step at a time (true at the start; kept by every step) names two states and no path, so a small check proves it for any number of states. The property must be strong enough to carry itself across a step. It must be written as two plain states: through Alloy 6's own time a one-step check passes falsely on a forced cycle of three, and `run {}` does not warn (rerun by me).
- **How large it gets when it is large**, each measured: linear in what is written out, doubling per line when a definition reuses the last; the product of fan-outs down a chain of signatures (1, 2, 4, 8); $2^k$ from a successor rule (8, 16, 32); a tower from stacking that (1, 2, 4, 16, next 65,536); no finite instance at all.
- **"No instance below this size" and "no counterexample below this size" are one mechanism**, told apart only by running the facts alone.
- **What Alloy 6.2.0 does without saying so.** A scope too small for the facts makes every check pass. A count that exceeds the integers wraps, and neither overflow setting is safe: both give false counterexamples and false passes on real formulas, and two spellings of one condition (`s implies o`, `(not s) or o`) get different answers with overflow forbidden. A count of pairs reaches the limit at the default scope 3. Declared constants override a scope, even one marked `exactly`, and a `one sig` spends one atom of its parent's scope. Sequence length and steps are scopes of their own. A system with one long forced cycle has no behaviour within fewer steps.

### About udon's tree (spike 2)

- **Udon's six checks are theorems for every finite size**, each by a direct proof of a line or two from the six rules. The Chikara tree spike's "equivalent up to 6 of each thing" can drop "up to": the generated and hand-written rules are the same six formulas.
- **The 2012 method gives no bound for the model.** The cause is "an attribute is always held" (`alone="never"`), since a holder can itself be an attribute.
- **Four of the five structural checks are provable at scopes 2 to 4 by assuming less**: keep the rules that forbid as facts, and assume "is held" only of the node a claim names. A lowering can emit this mechanically.
- **`UnderOneTop` is true only because instances are finite.** An endless chain of attributes satisfies every rule and has no top. No argument also valid for infinite structures can prove it.
- **A pruning lemma** (delete a node, hang what was under it from the nearest kept node above, keep a few extras so same-named attributes do not collide) makes a bounded check exact for a class of claims: at most $5k-1$ nodes for a failure naming $k$, $4k-1$ if it does not speak of holders, $2k$ in a narrower case that needs a sequence scope of the node scope minus one. Names and kinds a claim names directly add to those scopes. The proof was re-derived by one same-family reader and by the cross-family audit; it is not mechanized.
- **The lemma stops at any rule tying what a node is to what holds it, which is what a schema is.** A chain of nine kinds needs 9 nodes where the lemma says 7. One such rule is latent in udon's own description: its undecided `gap` on whether values may be an element's children.
- **A computed scope can be past what the tool answers.** `UnderOneTop` at scope 8 took 32 seconds and at 10 gave no answer in ten minutes; the general formula asks for 11 where a count for that claim gives 4.

### About real models (spike 3)

- **Student errors need few atoms.** Of 46,065 distinct wrong answers to static exercises (Alloy4Fun), 58% show at scope 1 or less, 92% at 2, 99.7% at 3, all by 4. The exercises were checked at scopes 2 to 5, so that ceiling is partly built in. What supports it: of 13,852 accepted answers, 31 are wrong at a larger scope, each exactly one above the author's, and a random third run at scopes 7 and 8 show nothing more.
- **A scope is public.** Eight of those 31 unroll a closure by hand to exactly the depth the checker could see.
- **Time is where the hypothesis fails, on thin evidence.** Of ten families of expert models with a failing check over explicit time, four still need 4 or more instants after shrinking (13, 9, 8, 7). Of 758 planted one-token errors that some check catches, 24 need more than the author's scope, 22 of them in models with explicit state or time.
- **Planted errors that empty the model:** 167 of 2,482 make it unsatisfiable, so every check passes.
- **An undocumented escape in the book's own sample models.** `addressBook3b.als` says of `check addLocal for 3 but 2 Book` "This should not find any counterexample"; at `3 Book` there is one.
- **Raising a scope changes a verdict for three different reasons** that look alike from outside: a real escape, a bounded "eventually" running out of time, and a scope standing in for `abstract`.
- **No number computed from a model alone predicted the scope its errors need** better than a constant 2 or 3.
- **Against spike 1's kinds of growth:** only "atoms written into the claim" appears in what people wrote, at 6 or under.

### The count of named atoms against the measured needs (spikes 2 and 3 together)

A counter over Alloy's parsed form of each check, run on spike 3's table (static checks with a counterexample: 45,965).

- **It does not predict what an error needs** (rank correlation 0.28). A sufficient scope is the most a counterexample of that shape could need; the table measures the least at which one appears, which for trial-and-error answers is 1 or 2.
- **About 7% of the checks (3,232) are in the class where the count is a theorem.** In the rest, something takes the check out of it: something must exist for every value of a for-all (90% of rows, usually in the invariants the exercise assumes), a multiplicity arrow used as a bound, an asserted path, integers.
- **Inside that class the count is a good bound**: it never falls short at a uniform scope, is exactly right for 48% of checks, and wastes 0.94 on average where a constant 3 wastes 1.93. Outside it a constant does as well.
- **The counter is unfinished.** Per signature it falls short on about a third of the in-class checks because it does not read what declarations force (the audit's count, not rerun), and the audit lists further faults in it that were neither checked nor fixed.

### About chapter 1 of AAT as a model (spike 4)

- **Chapter 1 is sayable** in a grown version of the tree spike's notation, lowered to Alloy: the loop with chance as an explicit draw, the chronica, the causal postulate, and the two scopes. Two model files, 34 claims, 21 examples.
- **Eleven "at every step" claims are proofs by one-step checks** at 1 to 4 moments and a handful of each other kind. For ten the size follows from the claim's own words; one also needs a rule of the model. The lowering writes the one-step form itself from an `always` claim; that a size is enough was read by hand each time.
- **The adaptive scope has an exact relational reading when every kernel is a function**: a loop is in when some possible future rules out a (law, state) pair the history leaves possible. With chance it is one-sided, and learning that only reweights (Dirichlet rows, a Kalman filter) is invisible to it. Counting draws might recover the yes-or-no; only a one-step toy exists.
- **The segment's membership items are theorems of the model** by one lemma on paper and one named relation per item.
- **Every proof is of something with a two- or three-line direct proof.** The exercise shows the model and the segments agree. It settled nothing that was in doubt.
- **As an instrument for understanding** (`notes/60-as-an-instrument.md`, which stands alone): writing the model showed the order of things inside one step, what the typed target $S_t$ is, and that "out" must be a reason and not an absence. It hides nearly everything quantitative and makes the adaptive scope look like striking out possibilities, which is the wrong picture of its leading examples. Instances Alloy chose were poor illustrations and several were not what their examples were named for; instances designed first and then checked were good. A formal language forces a decision and does not force you to see that you made one.
- **Found in the text**, by reading with intent to model, and entered in ASF as appended Working Notes (ASF commits `e7e4b450`, `761fcb54`, lines added only): "nominal agent" is strictly wider than "zero coupling", against two audits and an open naming item; one sentence of item (c) of `scope-adaptive-system` needs independently varying rows; `scope-agency`'s condition 3 is implied by its condition 4. The two boundaries for the agency scope were already in ASF's ledger.
- **Nothing past chapter 1 was read.** The outline lists later segments whose content is graphs and relations (`#deriv-graph-structure`, `#scope-and-or`, `#der-orient-cascade`, `#der-directed-separation`, `#hyp-directed-separation-under-composition`, `#der-class-coercion-via-wrapping`, `#der-observability-dominance`). Unlike chapter 1 they are not all true by construction, so a search for counterexamples could find something there that reading would not.

## 3. What I make of it

**The useful output is a way to say what a passing check means.** A passing bounded check is a proof, or "none found at this size", or empty because the facts have no instances. Alloy prints the same word for all three. This is close to verisectorium's own concern: what a recorded check is bound to.

**The class where a small check is a proof is mostly the easy class.** Spikes 2 and 4 each found that every proof they obtained had a short direct proof. The claims that most want help (reachability, time, counting, schema-like rules) are the ones that leave the class. Inside the class a count of named atoms is a good bound; one hand-written check in fourteen was in it.

**So theorem-level checks are something a lowering arranges, not something a model gets.** People writing Alloy freely leave the class before they write a claim, through the facts they assume. A notation that owns its declarations knows where existence is forced and can keep what it emits inside a class, or say exactly where it left.

**No tool here labels reliably.** Three were built: spike 2's calculator works on failures transcribed by hand; spike 4's lowering does not read claims and was passed false ones; the counter over Alloy's parsed form was unsound in two ways. A trustworthy certificate needs a small form the tool owns.

**Time is the main event.** The real-models data, Jackson's later position and the survey agree. The one-step restatement is the only thing found that helps, and it moves the difficulty to finding a property that carries itself.

**Same-family readers missed things a different family found** in one pass, concentrated in corrections nobody had read. It is one audit, and it is the only evidence here on the point.

## 4. For Chikara

Collected from all four spikes and from the exchange between the fourth spike's agent and the agent that wrote the first notation (`spike-aat-ch1-model-2026-12-05/exchange/ACCOUNT.md`). None of this is tested as a design; the declarations proposed in the exchange were not run. The two agents of the exchange are one model family.

**What a word of the notation is.**

- A declaration is a named rule shape with a known lowering to each target. The tree's `alone` and `exactly-when` are that. Ten of chapter 1's sixteen run rules are two shapes: "a stepped field is a map applied to fields" and "a stepped field is among a map's values".
- Proposed, untried: `at-each-step "om" "Omega" first="om1" then="law.T" of="om ac w'"` and a `then-among` form (not written out) in place of a `starts`/`next` pair of formulas; `determined "ac" by="pol ch"` for claims that one thing is a function of others, which in OCaml is the type of a function and nothing to check; `type "Chron" { built "root" "Obs"; built "ext" "Chron" "Act" "Obs" }` for a value built from parts.
- Ask of every word: does it only forbid, does it make something exist, or does it fix what a claim ranges over? `alone="never"` makes a holder exist; `in-order` makes earlier positions exist; a generator of laws fixed what a claim ranged over and hid an assumption; "exactly one action at each step" removed every run of an agent with no actions.
- Values and things are different, and a value built from parts belongs on `type`, lowered as constructors. "No two have the same content" makes something exist; "the constructor gives at most one" only forbids. The confusion appeared three times (`SimpleNode`, `Chron`, `Law`).
- `gap`, attached to the thing it concerns, so a claim touching a gapped field can be flagged. It records only the decisions someone saw.

**What the notation lacks.**

- An instance notation: a way to write one particular world down. Chapter 1's one designed example is a 900-character formula; the tree's examples are hand-written Alloy. For udon's tree that notation is udon's kernel form.
- Its own formulas. Chapter 1's rules and claims are Alloy's relational logic passed through inside the notation, which is honest when fenced and lowers to one target. The eleven shapes those formulas took are in `spike-aat-ch1-model-2026-12-05/notes/20-what-the-notation-needed.md`. The corrections of that spike's readers fell on witnesses, a generator, counting and search bounds, and never on the ten rules that have nameable shapes.
- References that are written at one time and resolved at another. Neither model has them. Expected there: a count becomes an outcome to show instead of a rule; a reference is a value; "resolved as of when" needs steps; and edges that are not containment are plain reachability.
- Generators ("every such law exists") as something stated apart from rules.

**What a lowering should do.**

- Print, per declaration and per target, one of three statuses: stated as a rule there and checkable; true there by construction; not sayable there and dropped. Both lowerings buried the third in a comment.
- Run the facts alone beside every check.
- Emit the weaker "assume less" check beside the real one: forbidding halves as facts, existence assumed only of what the claim names.
- Lower an "always" claim both over whole runs and one step at a time, the latter as two plain moments.
- Give a size as output, never take one as input; search bounds do not belong in the source. Count for the claim at hand, not only from a general formula.
- Say "size not established, read the claim" when that is the truth. Say when a claim is true only by finiteness.
- Treat four kinds of signature differently: ordinary things (small scopes serve); time (not covered by a small number); integers (keep counting out of what is emitted, or set the width from the scope so the largest relation can be counted); enumerations and anything whose size is a fact about the model (emit as declarations, never as scopes).
- Write "there is no way to X" as "there is a reason that …", a relation to be found or named, since an instance holds only what it holds. How a lowering discharges "for all things generated this way" is per target: Alloy by a found witness, a program by computing.

**Decisions that are Joseph's.**

- Whether "the status of a check" is a first-class thing in Chikara or in verisectorium.
- If a stepped field is declared with its update, the lowering can refuse a cyclic dependence inside a step without a solver. A model violating AAT's causal postulate then cannot be written, so the postulate "stops being a claim of AAT and becomes a property of the language AAT is written in" (the first notation's maker). Chapter 1's model already made that choice silently.
- Udon's open `gap` on where values may appear: decided "only under an attribute", it is a rule about what may hold what and moves the tree's computed scopes from $2k$ and $4k-1$ to $5k-1$.
- Whether the later graph-shaped parts of ASF are the next thing to model.

## 5. Files for whoever takes Chikara further

Paths are under `msc/scratch/` unless they start with `~`.

**The two notations and their lowerings.**

- `~/src/arch/firmatum/udon/msc/spikes/2026-12-02-chikara-tree/`: the first notation (`tree.model.kdl`, `model.rb`, `lower_alloy.rb`, `lower_ocaml.rb`, `compare.rb`, `README.md`). Untracked in udon; an unchanged copy is in `spike-aat-ch1-model-2026-12-05/chikara/orig/`.
- `spike-aat-ch1-model-2026-12-05/chikara/`: the second. `NOTATION.md` (every word, and what each claim form lowers to), `loop.model.kdl`, `scope.model.kdl`, `model2.rb`, `lower2_alloy.rb`; `*-sab*.model.kdl` and `loop-adv.model.kdl` are controls. `../gen/` is what the lowering wrote.
- `spike-aat-ch1-model-2026-12-05/notes/20-what-the-notation-needed.md`: what chapter 1 needed that the tree did not, and the eleven formula shapes.
- `spike-aat-ch1-model-2026-12-05/exchange/`: the five messages between the two notations' makers and `ACCOUNT.md`, what they concluded.

**What modeling a theory was like.**

- `spike-aat-ch1-model-2026-12-05/notes/60-as-an-instrument.md`: stands alone, with the notation, the Alloy and AAT's formulas on the page.
- `spike-aat-ch1-model-2026-12-05/DEBRIEF.md`, and `notes/30` (when a step check is a proof), `notes/10` (the relational reading), `notes/45` (membership items as theorems), `notes/50` (what was found in the text).
- `spike-formal-perspectives-2026-11-10/alloy/AS-A-HOME.md`: an earlier firsthand account of working in Alloy on the verisectorium model.

**Scopes, and what a lowering can compute.**

- `spike-small-scope-2026-12-04/DEBRIEF.md`: the general account, teaching the Alloy as it goes. `02-what-forces-size.md` has what each claim rests on. `specimens/e3-one-step-through-alloy-time.als` is the trap in lowering a one-step check.
- `spike-sufficient-scope-2026-12-05/DEBRIEF.md`; `10-the-pruning-lemma.md`; `20-three-routes.md` (the routes compared, and what a lowering could report); `specimens/u4-proofs-by-assuming-less.als`.
- `spike-sufficient-scope-2026-12-05/tools/scope_report.rb` (reads a Chikara description; says which route applies and the scope per number of named nodes) and `tools/claim_scope.py` (counts for a failure in a fixed vocabulary).
- `spike-sufficient-scope-2026-12-05/witness-count/` and `30-witness-count-against-measured-scopes.md`: the counter over Alloy's parsed form, and why it is not yet sound.

**Evidence from real models.**

- `spike-scope-in-real-models-2026-12-05/DEBRIEF.md` (its section 10 is advice for a language that lowers to Alloy) and `README.md`.
- `spike-scope-in-real-models-2026-12-05/runs/a4f-rows.csv.gz`: 62,992 student predicates with the measured minimum scope of each, per integer setting and per signature. A test set for any scope calculator.
- `spike-scope-in-real-models-2026-12-05/specimens/`: seven small models, among them the two integer failures and the address-book escape.

**Literature and prior Alloy here.**

- `spike-small-scope-2026-12-04/lit/literature.md`: a survey with each claim tagged by how it was read; its §5 is theory on sufficient scopes, §8 bodies of real models. The PDFs are on this machine only (`lit/pdf/`).
- `~/src/alloy-tutorial/TUTORIAL.md`: Alloy 6 from the beginning, every result run.
- `~/src/arch/firmatum/udon/spec/alloy-def/` and `spec/alloy.outline.md`: udon's tree stated in Alloy.

**Readers' reports.** Each spike has `de-novo-feedback-1.md` (the fourth also `-2`). The cross-family audit of all four is `msc/notes/.archive/33-2026-12-06-small-scope-four-spikes.feedback-1.md`.

## 6. Open

- The pruning lemma is unmechanized. Two errors were found just outside it by one reader and two more by the next.
- The counter over Alloy's parsed form: read declarations; the audit's table of further faults (its §1.4); the per-signature comparison rerun.
- One premise the audit asks to be stated in spike 2's "assume less" route (no node appears twice among a holder's children).
- Counting draws in place of probabilities for the adaptive scope; a bridge between the loop model and the scope model; sizes for the fourth spike's five `Reason…` checks.
- Alloy 6's unbounded steps through an external model checker: not installed, not tried.
- In spike 3: two thirds of planted errors caught by nothing, unclassified; fourteen verdict changes unresolved; older models checked against Alloy 5.1 in one case only.
- Unread by a second mind: every spike's corrections after the cross-family audit; the fourth spike's `notes/09`; this note.
- Not read by anyone here: Abadi, Rabinovich and Sagiv; Momtahan; Blanchette and Krauss; Kuncak and Jackson; the 2012 overflow paper, to which the audit attributes the `implies` behaviour.
