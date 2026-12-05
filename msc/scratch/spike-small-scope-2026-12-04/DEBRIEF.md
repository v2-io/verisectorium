# Debrief

*To Joseph, 2026-12-04, from the main session. Second version, rewritten after an independent agent read the first one and everything behind it (`de-novo-feedback-1.md`). It reproduced every run and found one error that reversed a sentence I had addressed to you, plus several overstatements. `08-corrections-after-the-independent-read.md` says what changed. The corrections themselves have been read by nobody but me.*

## The short version

Jackson's reason for the hypothesis ("some shape being handled incorrectly, and whether the shape belongs to a large or small instance makes no difference") is a theorem for a recognizable class of models. A model leaves that class in one way: by requiring something to exist that the failing claim does not itself name. For the commonest kind of claim that leaves it ("the bad thing is never reached") there is a standard restatement that brings it back, and then a check at two atoms is a proof. None of that is new; what this spike has is each piece built in Alloy and measured, on this machine, with what Alloy does silently at the edges.

## What was found

**1. When a bounded check is a proof.** Take the facts together with the *failure* of the assertion. If that combined statement only requires the atoms the failure names, and everything else it says survives deleting other atoms, then any counterexample can be cut down to the named atoms. `for 3` is then complete whenever the failure names at most three atoms of each signature. Counting named atoms is not counting quantifiers: `r.r.r.r in r` names five. The first-order part of this is established (Nelson, Dougherty, Fisler, Krishnamurthi, 2012, read whole; the many-signature idea is credited there to earlier work by Abadi, Rabinovich and Sagiv). I tried to break it with 800 random models and the independent reader with a different and stronger test; neither found an exception. It holds per signature: cut some signatures, hold others (an ordering, an enumeration) whole, and the proof is for every size of the cut ones at that size of the held ones.

**2. The way out.** The combined statement leaves the class when it requires an unnamed atom to exist. That comes counted three ways: a fixed number per atom ("every A has some B"; a bare `f: B` field says this); a number not written down (a path must exist); a numeral (`#x.kids = 2`). The 2012 paper computes a sufficient size per signature for the first kind when the "must have" arrows between signatures never cycle. It has no reachability at all.

**3. Which claims about reachability are expensive. I had this backwards in the first version.** Because it is the *failure* of the assertion that must be small:

- a fact that requires a path ("everything is reachable from the root") is expensive; a fact that forbids one ("no cycles") is free;
- an assertion that *forbids* a path ("the bad state is never reached") is expensive, because its failure is a whole path; an assertion that *requires* one is cheap, because its failure is two atoms with no path between them.

My specimen for the expensive side: facts that force nothing to exist, and the assertion "full is not reachable from zero". Its smallest counterexample has 2^k atoms for k bits (measured at 8, 16, and in another form 32).

**4. The way back in.** "Never reached" can be restated one step at a time: true at the start, and preserved by every step. That names two states and no path, so it is inside the class and a check at two atoms proves it for any number of states. The independent reader built this for a small counter and I read the run: the path form can only say "none found"; the one-step form passes at two, is shown not to be empty, and a wrong property fails at the same size. This is the known method (Zave used it on Chord; Ivy is designed around it) and it is the fullest answer I have to your "theorem-level checks in some setups". Its cost is the usual one: the property has to be strong enough to carry itself across a step.

**5. How large, when it is large.**

| what the size comes from | growth | measured |
|---|---|---|
| atoms written into the claim, including those hidden in joins | linear, but doubling per line once a definition is reused | 5 for `r.r.r.r in r`; 9 and 17 with three and four one-line definitions (reader's run) |
| each atom needing several of the next signature | product of the fan-outs | 1, 2, 4, 8 |
| a successor rule within one signature | 2^k | 8, 16, 32 |
| that, stacked | a tower | 1, 2, 4, 16; a fifth level would need 65,536 |
| one-to-one but not onto | no finite instance | unsatisfiable at 1, 4, 8, 12 |

In the last row everything passes at every scope, and "one-to-one implies onto" is true of every finite world and false of the natural numbers; whether Alloy's answer is the answer to the question meant is the modeler's to say.

**6. "No instance below this size" and "no counterexample below this size" are one mechanism.** My first run of the evening, which I reported to you as a large counterexample, was a model with no instances at all below those sizes. Only an empty `run {}` beside the check tells the two apart.

**7. A weaker point, kept as an argument.** Within one signature, forcing an atom to exist inflates nothing unless something also keeps it from being an atom already there ("every node has a next" is one node pointing at itself). Between signatures nothing extra is needed, which is the ordinary case: the November Alloy model of the verisectorium has fifteen must-have fields into other signatures and three reachabilities. The reader's better statement of the whole thing: the smallest instance has as many atoms as there are nameable things the facts cannot make equal.

## About Alloy itself (each run here or by the reader, Alloy 6.2.0, command line)

- A scope too small for the facts: every check passes, no warning.
- A numeral too big for the integers: by default it wraps and `check { #A < 9 } for 3` reports a counterexample that is not one. With overflow forbidden (`-n`) it fails the other way: the same check at 9 reports none, though nine atoms are one.
- The same wrap makes a fact like `#A <= 2` produce a false counterexample at eight atoms.
- A system that must keep moving through one long cycle has no behaviour within fewer steps than the cycle, so false claims pass at the default of ten steps.
- Declared constants override the scope even when the scope is written out or marked `exactly`: `for exactly 3 Color` with five declared colours gives five.
- Cost: sixteen steps of a counter in time, about a second; sixteen as atoms, seven seconds to eleven minutes by how it is written; thirty-two, twelve minutes; one of the reader's checks was stopped after thirty with no answer. The size at which a mechanism would show can be past the size at which the tool answers. I would not draw a rule from these timings.

## From the literature (the agent's report, read whole; its sources mostly not)

- The evidence for the hypothesis is thin: the study everyone cites is an unpublished 2002 draft about Java data structures. No one appears to have measured, over real Alloy models, the smallest scope at which each error shows; the data exists (about 185,000 student submissions with reference answers).
- Jackson's own later position (a 2017 slide, quoted there): it holds for numbers of atoms and not for integers or trace length. Zave's Chord counterexamples needed at most six nodes and traces of about twenty events.
- For Chikara, the agent's point, which I think is right: a language that lowers to Alloy knows which constructs it emits, so it could report per kind "this scope is sufficient" or "no bound here, because of this cycle". And evidence about hand-written models does not transfer to generated ones unchecked.

## A concrete next thing the reader suggested

The November model's fifteen must-have fields appear to have no cycle among signatures. If so, the 2012 computation gives a finite sufficient size for its facts. That would be a first answer for spike #2 on a model that matters here. Not checked by either of us.

## What I would not lean on yet

Point 7. Anything about cost. The rules of point 1 for more than one signature beyond the forms tested. Every literature claim not marked as read in a primary. And these corrections, until someone other than me has read them.
