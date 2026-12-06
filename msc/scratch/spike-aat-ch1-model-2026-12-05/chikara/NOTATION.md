# The second throwaway notation

*2026-12-05. Grown in this spike from udon's `msc/spikes/2026-12-02-chikara-tree/` (copied unchanged into `orig/`), because Joseph preferred that the chapter 1 model be written in Chikara's stand-in "evolving the throw-away syntax and semantics as needed as long as it can still lower to something meaningful". It is still a throwaway: made for two models, read by `model2.rb`, lowered by `lower2_alloy.rb`. It decides nothing about Chikara. The words are mine and no other mind has read them.*

## What was kept, added and dropped

| Word | Status | Means |
|---|---|---|
| `model`, `type`, `gap` | kept | as in the first notation |
| `kind "K" as="x" sole=#true` | kept, two properties added | `as` is the name the kind's own rules use for one of it; `sole` says there is exactly one |
| `has "f" "A" count="{1,1}"` | kept | a plain field. New: `has "f" "A B" count="{0,N}"` is a set of pairs |
| `map "f" from="A B" to="C" count="{1,1}"` | **new** | a field with arguments: for each A and B, that many C. A kernel, a policy, a constructor |
| `steps "Tick"` | **new** | the model has things that unfold one step at a time, and this is the name of a step |
| `at-each-step "f" "A" count=…` | **new** | a field that has a value at every step |
| `starts "…"` | **new** | a rule about the first step |
| `next "…"` | **new** | a rule joining each step to the one after it |
| `rule "…" forbids=#true` | **new** | any other rule of the kind. `forbids` says whether it can make something exist (default: guessed from its words) |
| `define "name" of="x : A, y : B" is="…"` | **new** | a named condition |
| `claim "N" form="always" { for …; given …; assuming …; keeps … }` | **new** | see below |
| `claim "N" form="step" { for …; holds … }` | **new** | something true across every single step |
| `claim "N" form="holds" { holds … }` | **new** | any other claim |
| `example "N" { holds … }` | **new** | something that should exist |
| `scope=`, `step-scope=`, `from=` on a claim | **new** | Alloy scope text, passed through; and the place in the source the claim is taken from |
| `constant`, `holds`, `alone`, `only-cases`, `carries`, `exactly-when`, `is` | not read here | chapter 1 has no containment and no cases. `orig/` still reads them |

## How a formula is written

The first notation needed no formula: every rule of udon's tree was a consequence of a declaration. Chapter 1 could not be written that way. The formulas inside `starts`, `next`, `rule`, `define`, `given`, `assuming`, `keeps` and `holds` are **Alloy's relational logic, passed through**, with one thing the notation owns:

- `x.f` where `f` is an `at-each-step` field means its value now;
- `x.f'` means its value at the next step;
- `x.f@k` means its value at step `k`.

`starts`, `next`, `keeps` and `assuming` use the first two and never name a step. `define` and `holds` name steps and use only the third.

So this is not yet a language with its own formulas. What a real one would have to cover is counted in `../notes/20-what-the-notation-needed.md`.

## The three forms of claim, and what each is lowered to

**`always`**: for some things that unfold (`for "r1" "r2" "Run"`), given a condition that does not change along a run (`given`; the reader refuses one that names a stepped field), and assuming something at every step so far (`assuming`), a condition holds at every step (`keeps`). It is lowered twice:

- into the whole-run module, as one check over runs of as many steps as the scope allows;
- into the step module, as two checks: `N_start_c` (it holds at a first step) and `N_step_c` (if it holds at a step, it holds at the next), plus `N_step_live`, an instance search showing the step check's hypotheses can be met at all.

**`step`**: lowered into both modules as it stands.

**`holds`**, **`example`**: whole-run module only.

## The two modules

`<model>.trace.als` has an ordered step type and every count as declared.

`<model>.step.als` has no step type. A thing that unfolds becomes a chain of its *moments* joined by `nxt`, and every count is weakened to one that only forbids (`{1,1}` to at most one, `{1,N}` to any number). A claim's step checks then assume `whole[x]` (every exactly-one field has its value) of the moments the claim names and of nothing else. Fewer rules means more instances, so no counterexample there means none in the whole-run module, at any number of steps: the induction over steps is the one thing done on paper. Where the rules of the model only forbid, the first spike's argument applies and the step check is exact at the number of atoms its failure names. The lowering does not know that number. It prints a size counted from the declarations (the named moments' field values, plus one of each kind), which is enough only if the claim's own words reach no further; a false claim that reaches further passes (`loop-adv.model.kdl`). The lowering prints which rules do not only forbid, and which claims may reach further, each by a crude test on words (`some`, `one`, `iff`, `#`, a set built with `{ … }`; for claims, `^`, `*`, two fields followed past a stepped one, a quantifier, a definition). It reports; it does not decide, and after the independent reader passed a false claim through the test twice it never prints a favourable verdict: at best `SIZE NEEDS THE CLAIM READ BY HAND`.

## Things the lowering had to work around in Alloy 6.2.0

- A field declared with three or more arrows and a count on the last (`T : A -> B -> C -> lone D`) is very slow: about 40 seconds for a trivial check at scope 2 where two arrows take under one (the independent reader's measurement; I had stopped it at 30 seconds and called it a hang). The lowering declares every keyed field with plain arrows and states its count as a rule.
- A primed name (`t'`) is the next-state operator in Alloy 6, not a name.
- Field names that are Alloy keywords (`run`, `since`) fail with a message that does not say so. The first notation had a list of two reserved names; this one has none and I renamed by hand.
- A bound variable with the name of a field (`o`, `h`) shadows the field.
