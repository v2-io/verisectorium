# Debrief

*To Joseph, 2026-12-04, from the main session. Written from the files in this directory after re-reading them, not from memory of the evening. Nothing here has been checked by a second mind yet; an independent read is commissioned and will land as `de-novo-feedback-1.md`.*

## The short version

Jackson's reason for the hypothesis ("some shape being handled incorrectly, and whether the shape belongs to a large or small instance makes no difference") is a theorem for a recognizable class of models, and outside that class there are exactly three ways for it to fail, each of which I built in Alloy and measured. The class and its theorem are old (1928 and 1930 for the core; 2012 for Alloy's many-signature setting, with an algorithm). What I think this spike adds is the third way out, which that theorem does not cover and which is the one your own models use most, and the observation that none of the three does anything by itself.

## What was found

**1. When a bounded check is a proof.** If nothing in the facts forces an atom to exist, and the assertion does not claim that something is reachable, then a counterexample of any size can be cut down to just the atoms the assertion's failure names. The default `for 3` is then complete whenever the failure names at most three atoms of each signature. I argued this, then tried to break it with 800 random models and could not (and the test does catch a scope that is one too small: 12 times in 200). Then the literature agent brought back Nelson, Dougherty, Fisler and Krishnamurthi (2012), which I read whole: it is their Theorem 7 plus a classical bound, so the first-order part is established and not mine. Counting "atoms named" is not counting quantifiers: `r.r.r.r in r` names five.

**2. The three ways out.** A model leaves that class when (a) a fact says every A has some B (Alloy's default field multiplicity, a bare `f: B`, does this); (b) a fact or the assertion says something *is reachable* (the atoms along the path must exist and nothing counts them); (c) something counts from below (`#x.kids = 2`). The 2012 paper handles (a) when the "must have" arrows between signatures never return to where they started: it then computes a sufficient size per signature, which can still be large (my specimen: one A forces 2 B, 4 C, 8 D). It says nothing about (b), because it has no transitive closure.

(b) is the one I would point you at. I built a model whose facts force nothing to exist at all, only "a step goes from a number to its successor", and whose assertion is "full is not reachable from zero". Its smallest counterexample has 2^k atoms for k bits (measured at 8 and 16). Any claim of the form "the bad state cannot be reached", with states as atoms, has this shape. So does any fact of the form "everything is reachable from the root". The verisectorium model as the Alloy fork wrote it in November is built from three reachabilities (canon, sameness, fault). Whether its checks sit inside or outside the provable class depends on whether each use *asserts* a path or *denies* one, and denying is free: "not reachable" and "acyclic" survive cutting down. I did not look at which is which in that model.

**3. Forcing existence does nothing unless the forced atoms are kept apart.** "Every node has a next" is satisfied by one node pointing at itself. It takes a second ingredient (no cycles, no shared children, a successor that differs in content) before size grows. I added an existence-forcing fact to 200 random one-signature models and the counterexample never once grew past the named atoms. Adding a no-cycles fact as well produced one miss in the same 200. That is the direction claimed and far too few to settle it, so this stays an argument with supporting runs.

**4. How much.** Written-out sizes grow with the text (linear). Sizes multiplied down a chain of signatures grow as the product of fan-outs. A successor rule inside one signature gives 2^k. Stack that, using one level as the bits of the next, and four short levels have sizes 1, 2, 4, 16 (measured); a fifth would need 65,536. And one-to-one-but-not-onto has no finite instance at all, so everything passes at every scope.

**5. "No instance below this size" and "no counterexample below this size" are one mechanism, and I confused them.** My first run tonight, the one I reported to you as a counterexample needing 8 and 16 atoms, was a model with no instances at all below those sizes. The assertion was irrelevant. Only an empty `run {}` beside the check shows which you have. I rebuilt it in a form that has instances at every size and a real smallest counterexample at 2^k.

## About Alloy itself

Things it does without telling you, each measured here:

- A scope too small for the facts: every check passes, with no warning.
- A numeral too big for the integers (9, at the default): it wraps, and `check { #A < 9 } for 3` reports a counterexample that is not one. I had guessed an error.
- A system that must keep moving through one long cycle has no behaviour at all within fewer steps than the cycle, so false claims pass at the default of ten steps.
- Sequence length is a separate scope that follows the overall number.
- Declared constants (`one sig`) are always all present, whatever the scope says.

And one about cost: sixteen steps of a counter in time took about a second; the same sixteen as atoms took from seven seconds to eleven minutes depending on how the model was written; the reachable form at thirty-two took about twelve minutes (counterexample at 32, none at 31). The size at which a mechanism would show can be past the size at which the tool answers.

## From the literature (the agent's report, which I read whole; its sources I mostly did not)

- The evidence for the hypothesis is thinner than its reputation: the study everyone cites is an unpublished 2002 draft about Java data structures, not about models. Nobody appears to have measured, over a body of real Alloy models, the smallest scope at which each error shows. The data to do it exists (about 185,000 student submissions with reference answers).
- Jackson's own later statement (a 2017 keynote slide, quoted in the report) is that it holds for numbers of atoms and not for integers or trace length. Zave's Chord counterexamples needed at most six nodes but traces of about twenty events, which she found by hand.
- The agent's own point, which I think is right and which bears on Chikara: a language that *lowers* to Alloy knows exactly which constructs it emits. It could therefore say, per kind of thing, "this scope is sufficient" or "no bound can be derived here, because of this cycle", which a person writing Alloy by hand never gets. And the hypothesis is evidence about hand-written models; it does not transfer to generated ones without checking, since an encoding can introduce exactly the constructs in point 2.

## What I would not lean on yet

- The rules for which expressions survive cutting down (`02` §1) beyond the forms the random tests used.
- Point 3, until someone tests it directly.
- Anything about cost.
- Every literature claim not marked as read in a primary.
