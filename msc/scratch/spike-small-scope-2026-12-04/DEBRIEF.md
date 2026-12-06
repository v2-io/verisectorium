# Debrief

*To Joseph, 2026-12-05, from the main session. Third version: the second (rewritten after the independent read, `de-novo-feedback-1.md`) with the Alloy for each point put beside it, at your request, so that it also teaches the semantics. Every model shown is a file in `specimens/` or `de-novo-1/specimens/` and every result is from its log in `runs/`; the file is named each time. The corrections made after the independent read, and the examples chosen here, have been read by nobody but me.*

## Three things about Alloy that everything below leans on

**A `check` is a search for an instance of "the facts, and the assertion fails".** `SAT` on a check means such an instance was found: a counterexample. `UNSAT` means none exists *with at most the scope's number of atoms in each signature*. So every question about scope is the question: how many atoms does the smallest instance of "facts and failure" need?

**An atom exists only if the instance contains it.** `sig N { r: set N }` says: there is a set of atoms `N`, and `r` relates atoms of `N` to atoms of `N`. Nothing says how many atoms. `for 5` allows zero to five.

**A join hides an atom.** `x.r` is "the atoms `x` is related to by `r`". With `r` pictured as arrows between atoms, `r.r` is "two arrows in a row": the pair `x->z` is in `r.r` whenever *there is some* atom `y` with `x->y` and `y->z` both in `r`. That "there is some" is the hidden atom. (Point 5, row 1, works an instance through.) `^r` ("one or more steps of `r`") hides as many as the path is long.

## The short version

Jackson's reason for the hypothesis ("some shape being handled incorrectly, and whether the shape belongs to a large or small instance makes no difference") is a theorem for a recognizable class of models. A model leaves that class in one way: by requiring something to exist that the failing claim does not itself name. For the commonest kind of claim that leaves it ("the bad thing is never reached") there is a standard restatement that brings it back, and then a check at two atoms is a proof. None of that is new; what this spike has is each piece built in Alloy and measured, with what Alloy does silently at the edges.

## 1. When a bounded check is a proof

`specimens/e1-proof-at-small-scope.als`:

```alloy
sig N { r: set N }
fact acyclic { no iden & ^r }
assert noTwoCycle { no x, y: N | x->y in r and y->x in r }
assert transitive { r.r in r }
```

| command | result |
|---|---|
| `check noTwoCycle for 2` | UNSAT (no counterexample) |
| `check noTwoCycle for 8` | UNSAT |
| `check transitive for 2` | UNSAT |
| `check transitive for 3` | SAT: `r = {N0->N2, N1->N0}` |

How to read it. `iden` is "every atom paired with itself", so `no iden & ^r` says no atom reaches itself: no cycles. That fact only *forbids*; it never makes an atom exist. The failure of `noTwoCycle` is "there are `x` and `y` with …": it names two atoms. Take any counterexample of any size and delete every atom but those two: the fact still holds (deleting atoms cannot create a cycle) and the two atoms still fail the claim. So if there is a counterexample at all there is one with two atoms, and **the UNSAT at scope 2 is a proof for every scope**. The run at 8 adds nothing.

`transitive` shows why the number is "atoms named by the failure" and not "quantifiers written". Its failure is "some pair is in `r.r` and not in `r`": two arrows in a row with no direct arrow. The pair is two atoms and the join hides the one in the middle: three atoms. The UNSAT at 2 therefore says nothing yet, and at 3 the counterexample appears (`N1 -> N0 -> N2` with no `N1 -> N2`). The same counting, from `specimens/s1-join-depth.als`: `r.r.r.r in r` beside the no-cycles condition has no counterexample at 4 and one at 5.

The general statement: if "facts and failure" only requires the atoms the failure names, and everything else it says survives deleting other atoms, a check at that many atoms per signature is complete. The first-order part of this is established (Nelson, Dougherty, Fisler, Krishnamurthi 2012, read whole; they credit the many-signature idea to Abadi, Rabinovich and Sagiv). I tried to break it with 800 random models and the independent reader with a different, stronger test; neither found an exception. It holds per signature: some signatures can be held whole (an ordering, an enumeration) while others are cut, and the proof is then for every size of the cut ones at that size of the held ones. "Per signature" means per top-level signature: `sig Sub1 extends Super`, with a failure naming one `Super` that must be a `Sub1`, is missed at `for 1 Super, 0 Sub1` and found at `for 1 Super` (`specimens/e2-subsignature-scope.als`).

What survives deleting atoms, in Alloy's words: `set` and `lone` fields; `all`; `no …`; `lone …`; "not reachable"; "this join is *contained in* that field". What does not is the next point.

## 2. The way out: something must exist that the failure does not name

`specimens/s4-fanout.als`:

```alloy
sig A { ka: set B }
sig B { kb: set C }
sig C { kc: set D }
sig D {}
fact two     { all a: A | #a.ka = 2
               all b: B | #b.kb = 2
               all c: C | #c.kc = 2 }
fact noShare { all b: B | lone ka.b
               all c: C | lone kb.c
               all d: D | lone kc.d }
fact start   { some A }
assert bogus { no A }
```

| command | result |
|---|---|
| `run {} for 3` | UNSAT: no instance at all |
| `check bogus for 3` | UNSAT: "no counterexample" |
| `run {} for 1 A, 2 B, 4 C, 7 D` | UNSAT |
| `run {} for 1 A, 2 B, 4 C, 8 D` | SAT |
| `check bogus for 1 A, 2 B, 4 C, 8 D` | SAT: counterexample |

How to read it. `#a.ka = 2` makes two `B` atoms exist for every `A`. `ka.b` is the join from the right, "the atoms whose `ka` includes `b`", so `lone ka.b` says no `B` has two parents. One `A` therefore needs 2 `B`, 4 `C`, 8 `D`. `bogus` contradicts the fact `some A`, so it is false in every instance there is. At the default scope there are no instances, and Alloy reports "no counterexample" in exactly the words it uses for a true claim. **An empty `run {}` beside a check is the only thing that tells these apart.**

The existence comes counted three ways: a fixed number per atom, as here (a bare field `f: B` also does it: it means *exactly one*); a number not written down (a path, next point); a numeral. The 2012 paper computes a sufficient size per signature for the first kind whenever the "must have" arrows between signatures never return to where they started, as here (A to B to C to D). It has no reachability.

When the arrows do return, and something keeps the forced atoms distinct, the size is generated instead of multiplied. `specimens/s5b-counter-reachable.als` is a binary counter whose numbers are atoms, each carrying a set of bit-atoms, with the rule that every number is reachable from zero by counting. The model has instances of every size (0; 0,1; 0,1,2; …). The claim "no number has every bit set" has no counterexample at 7 numbers and one at 8 for three bits; none at 15, one at 16 for four; none at 31, one at 32 for five. `specimens/s6-tower.als` stacks that (the numbers of one level are the bits of the next): sizes 1, 2, 4, 16, and a fifth level would need 65,536.

## 3. Which claims about reachability are expensive (I had this backwards in the first version)

`de-novo-1/specimens/d3-polarity.als` (the independent reader's):

```alloy
sig N { r: lone N }
one sig Root extends N {}
fact { no iden & ^r }
assert allReach { all n: N | n in Root.*r }
assert noFar    { all n: N | n in Root.^r implies n in Root.(r + r.r + r.r.r) }
```

| command | result |
|---|---|
| `check allReach for 2` | SAT |
| `check noFar for 4` | UNSAT |
| `check noFar for 5` | SAT |

How to read it. `r: lone N` is "at most one", which forces nothing. `Root.*r` is everything reachable from the root in zero or more steps. `allReach` *requires* a path, so its failure is an atom with **no** path to it: the root and one stray atom, two atoms. `noFar` *forbids* anything more than three steps away, so its failure is an atom that **is** reachable and far: the root and a chain of four more, five atoms, every one of which must exist.

| | requires a path | forbids a path |
|---|---|---|
| a **fact** | expensive ("everything is reachable from the root") | free ("no cycles") |
| an **assertion** | cheap: its failure is the named atoms with no path | **expensive**: its failure is a whole path ("the bad state is never reached") |

The extreme case is `specimens/s5c-counter-universal-facts.als`. Its one fact says a `step` may only go from a number to its binary successor and makes no number exist. The assertion is "full is not reachable from zero". Smallest counterexample: 8 numbers at three bits, 16 at four. Nothing in the facts forced those sixteen atoms; the path in the failure did.

## 4. The way back in

`de-novo-1/specimens/d5-inductive.als` (the reader's; a counter that steps by two, so its lowest bit never comes on):

```alloy
assert closureForm { all z, f: Num | (no z.bits and f in z.^step) implies first not in f.bits }
assert initForm    { all z: Num | no z.bits implies first not in z.bits }
assert stepForm    { all n, m: Num | (first not in n.bits and m in n.step) implies first not in m.bits }
```

| command | result |
|---|---|
| `check closureForm for exactly 3 Bit, 4 Num` | UNSAT, and only ever "none found" |
| `check initForm for exactly 3 Bit, 1 Num` | UNSAT |
| `check stepForm for exactly 3 Bit, 2 Num` | UNSAT |
| `run { some n: Num \| first not in n.bits and some n.step } for exactly 3 Bit, 2 Num` | SAT: the check above is not empty |
| a wrong invariant in the same one-step form, at 2 | SAT: it can fail |

How to read it. `closureForm` says "nothing reachable from zero has the lowest bit on". Its failure is a path, so no scope ever settles it. `initForm` and `stepForm` say the same thing one step at a time: true at the start, and if true before a step then true after. `stepForm`'s failure names two numbers and mentions no path, so by point 1 **its UNSAT at two numbers is a proof for every count of numbers** (at three bits, since `Bit` is held whole). This is the standard method (Zave used it on Chord; Ivy is designed around it) and it is the fullest answer I have to your "theorem-level checks in some setups". Its cost is the usual one: the property has to be strong enough to carry itself across a step, and finding one that is can be the hard part.

One trap, found by a later audit and rerun here (`specimens/e3-one-step-through-alloy-time.als`). The one-step form has to be written as above, with two plain states. Written through Alloy 6's own time it fails silently:

```alloy
abstract sig State {}
one sig A, B, C, D extends State {}
var one sig cur in State {}
pred step { (cur = A => cur' = B) and (cur = B => cur' = C) and (cur = C => cur' = A) and (cur = D => cur' = D) }
fact { always step }
assert indStep { (cur != B) implies (cur' != B) }
```

| command | result |
|---|---|
| `run {} for 2 steps` | SAT |
| `check indStep for 2 steps` | UNSAT, though the step from A to B breaks it |
| `check indStep for 3 steps` | SAT |

A behaviour must close into a loop within the step bound. The only loop through A has three states, so at 2 steps the step from A to B is in no behaviour at all. State D loops on itself, so `run {}` succeeds and gives no warning.

## 5. How large, when it is large

| what the size comes from | growth | measured | file |
|---|---|---|---|
| atoms written into the claim, including those hidden in joins | linear, but doubling per line once a definition is reused | 5; then 9 and 17 | `s1`, reader's `d1` |
| each atom needing several of the next signature | product of the fan-outs | 1, 2, 4, 8 | `s4` (shown in point 2) |
| a successor rule within one signature | 2^k | 8, 16, 32 | `s5b`, `s5c` |
| that, stacked | a tower | 1, 2, 4, 16; a fifth level would need 65,536 | `s6` |
| one-to-one but not onto | no finite instance | unsatisfiable at 1, 4, 8, 12 | `s7` |

### Row 1: atoms written into the claim

`specimens/s1-join-depth.als`:

```alloy
sig N { r: set N }
pred acyclic { no iden & ^r }
assert folded   { r.r.r.r in r }
assert unfolded { acyclic implies r.r.r.r in r }
```

| command | result |
|---|---|
| `check folded for 1` | UNSAT |
| `check folded for 2` | SAT |
| `check unfolded for 4` | UNSAT |
| `check unfolded for 5` | SAT |

How to read it. There is one relation here, `r`: a set of pairs of `N` atoms, which can be pictured as arrows between atoms. The dot is join, and joining `r` with itself means "follow an arrow, then follow another": `x->z` is in `r.r` whenever there is some middle atom `y` with `x->y` and `y->z` both in `r`. So `r.r.r.r` is the same `r` used four times: the pairs connected by exactly four arrows. In an instance where the arrows form a chain:

```
r       = { N0->N1, N1->N2, N2->N3, N3->N4 }
r.r     = { N0->N2, N1->N3, N2->N4 }          two steps
r.r.r   = { N0->N3, N1->N4 }                  three steps
r.r.r.r = { N0->N4 }                          four steps
```

The claim `r.r.r.r in r` says every pair connected by four arrows also has one direct arrow. This instance fails it (`N0->N4` is in `r.r.r.r` and not in `r`), and it has five atoms: a path of four arrows passes through five positions.

But nothing says the five positions are five different atoms. With two atoms pointing at each other:

```
r       = { N0->N1, N1->N0 }
r.r.r.r = { N0->N0, N1->N1 }                  N0 -> N1 -> N0 -> N1 -> N0
```

`N0->N0` is in `r.r.r.r` and not in `r`: a counterexample with two atoms, which is why `check folded for 2` is SAT. (At one atom, `r` is either empty or the single loop `N0->N0`, and the claim holds either way.) Once cycles are ruled out a path can never revisit an atom, so the five positions must be five distinct atoms: nothing at 4, a counterexample at 5. A `pred` is a named condition that holds only where it is used, unlike a `fact`; `acyclic implies X` is how to assume it for one claim.

`de-novo-1/specimens/d1-doubling.als` (the reader's):

```alloy
sig N { r: set N }
fun r2:  N->N { r.r }
fun r4:  N->N { r2.r2 }
fun r8:  N->N { r4.r4 }
fun r16: N->N { r8.r8 }
pred acyclic { no iden & ^r }
assert a8  { acyclic implies r8 in r }
assert a16 { acyclic implies r16 in r }
```

| command | result |
|---|---|
| `check a8 for 8` | UNSAT |
| `check a8 for 9` | SAT |
| `check a16 for 17` | SAT (three seconds) |
| `check a16 for 16` | stopped after 30 minutes with no answer |

How to read it. A `fun` is a named expression, expanded wherever it is used. Each line joins the previous one with itself, so each line doubles the path: eight steps need nine distinct atoms, sixteen need seventeen. The claim is one short line and the hidden atoms are in the definitions. The last row is also the cost point: finding the seventeen-atom chain was quick, and establishing that sixteen atoms cannot do it was out of reach.

### Row 3: a successor rule within one signature

`specimens/s5b-counter-reachable.als`:

```alloy
open util/ordering[Bit]
sig Bit {}
sig Num { bits: set Bit, nxt: lone Num }
pred succ[n, m: Num] {
  some b: Bit - n.bits {
    no (Bit - n.bits) & prevs[b]
    m.bits = (n.bits & nexts[b]) + b
  }
}
one sig Zero extends Num {}
fact { no Zero.bits }
fact Steps     { all n: Num | all m: n.nxt | succ[n, m] }
fact Reachable { Num in Zero.*nxt }
assert NeverFull { no n: Num | n.bits = Bit }
```

| command | result |
|---|---|
| `run {} for exactly 3 Bit, 1 Num` | SAT (just zero) |
| `run { #Num = 5 } for exactly 3 Bit, 5 Num` | SAT (zero to four) |
| `check NeverFull for exactly 3 Bit, 7 Num` | UNSAT |
| `check NeverFull for exactly 3 Bit, 8 Num` | SAT |
| the same for 4 bits at 15, 16 | UNSAT, SAT |
| the same for 5 bits at 31, 32 | UNSAT, SAT (twelve minutes) |

How to read it. A number is an atom carrying a set of bit-atoms: the bits that are on. `open util/ordering[Bit]` puts the bits in a line and gives `prevs[b]` (all bits before `b`) and `nexts[b]` (all after). `succ[n, m]` is binary add-one: pick a bit `b` that is off in `n` (`Bit - n.bits`), with no off bit before it (so `b` is the lowest zero), and `m` has `b` on, everything above `b` as in `n`, and everything below `b` off. `Steps` says `nxt` may only point at the successor. `Reachable` says every number is reached from `Zero` by following `nxt` zero or more times (`*nxt`). So an instance is a run of the count starting at zero, of any length. The claim "no number has every bit on" fails only in an instance that counts all the way up, and two numbers with the same bits cannot both be on that run, so it takes 2^k distinct atoms. The text for five bits is the same as for three; only the scope of `Bit` changed.

### Row 4: the same, stacked

`specimens/s6-tower.als`, in outline (the file has the ordering and successor of each level written out):

```alloy
one sig Z {}                          -- level 0: one atom
sig L1 { m1: set Z }                  -- each L1 atom is a set of level-0 atoms
sig L2 { m2: set L1 }                 -- each L2 atom is a set of L1 atoms
sig L3 { m3: set L2, nxt: lone L3 }

fact full1  { some x: L1 | no x.m1 }
fact full1b { all x: L1 | x.m1 != Z  implies some y: L1 | succ1[x, y] }
fact full2  { some x: L2 | no x.m2 }
fact full2b { all x: L2 | x.m2 != L1 implies some y: L2 | succ2[x, y] }
fact top    { some z: L3 | no z.m3 and L3 in z.*nxt }
fact topb   { all x: L3 | all y: x.nxt | succ3[x, y] }

assert L3neverFull { no x: L3 | x.m3 = L2 }
```

| command | result |
|---|---|
| `run {} for 1 L1, 4 L2, 4 L3` | UNSAT (level 1 needs 2) |
| `run {} for 2 L1, 3 L2, 4 L3` | UNSAT (level 2 needs 4) |
| `run {} for 2 L1, 4 L2, 1 L3` | SAT |
| `check L3neverFull for 2 L1, 4 L2, 15 L3` | UNSAT |
| `check L3neverFull for 2 L1, 4 L2, 16 L3` | SAT, sixteen distinct sets (fourteen seconds for the file) |

How to read it. Each level plays the part `Bit` played above for the level over it. Level 1's atoms are the sets of level-0 atoms; "the empty one exists, and every one that is not full has a successor" forces all of them: 2. Level 2's atoms are sets of those: forced to 4. Level 3 is written in the reachable form of row 3, so it can be any length, and "level 3 never fills" needs every set of the four: 16. One more level, about four more lines, would need every set of those sixteen: 65,536. Levels 1 and 2 show the "no instance below" form and level 3 the "no counterexample below" form, in one file.

### Row 5: no finite instance

`specimens/s7-no-finite-instance.als`:

```alloy
sig N { f: one N }
pred oneToOne { all disj a, b: N | a.f != b.f }
pred notOnto  { some n: N | no f.n }
assert pigeon { oneToOne implies N in N.f }
```

| command | result |
|---|---|
| `run { oneToOne and notOnto }` for 1, 4, 8, 12 | UNSAT each time |
| `check pigeon for 8`, `for 12` | UNSAT |

How to read it. `f: one N` gives every atom exactly one `f`. `all disj a, b` ranges over pairs of different atoms, so `oneToOne` says no two share an `f`. `f.n` is "the atoms whose `f` is `n`", so `notOnto` says some atom is nobody's `f`. With n atoms, n distinct values of `f` must fit among the n−1 atoms that are allowed to be a value: impossible at every n. The natural numbers with "add one" do it, and nothing finite does. So the first command is UNSAT at every scope, and `pigeon` ("one-to-one implies every atom is somebody's `f`") passes at every scope: true of every finite world, false of the infinite one. Alloy answers the finite question correctly; whether that was the question meant is the modeler's to say. A model that accidentally contained these two conditions as facts would pass every check at every scope.

## 6. "No instance below this size" and "no counterexample below this size" are one mechanism

My first run of the evening (`specimens/s5a-counter-forced.als`), which I reported to you as a large counterexample, said "every number that is not full **has** a successor". That makes the facts unsatisfiable below 2^k, and `run {} for exactly 3 Bit, 7 Num` is UNSAT. The assertion was irrelevant. `s5b` (point 2) replaces that fact with "every number is reachable from zero", which has instances of every size, and only then is the 2^k a counterexample's size.

## 7. A weaker point, kept as an argument

Within one signature, forcing an atom to exist inflates nothing unless something also keeps it from being an atom already there. `sig N { next: one N }` is satisfied by one atom pointing at itself. In `specimens/s1-join-depth.als` the five-atom chain collapses to two atoms going round when cycles are allowed (`check folded for 2` is SAT). Between signatures nothing extra is needed, since a forced atom of another signature is new by its type; that is the ordinary case, and by the reader's count the November Alloy model of the verisectorium has fifteen exactly-one fields into other signatures and three reachabilities. The reader's better statement: the smallest instance has as many atoms as there are nameable things that the facts cannot make equal.

## What Alloy does without telling you (Alloy 6.2.0, command line)

**A scope too small for the facts.** Point 2: every check passes.

**A numeral that does not fit the integers.** Alloy's `Int` is by default the sixteen values −8 to 7. `specimens/s3-cardinality-literal.als`:

```alloy
sig A {}
assert lt9 { #A < 9 }
```

| command | result |
|---|---|
| `check lt9 for 3` | SAT: a "counterexample" with at most three atoms |
| `check lt9 for 8 but 5 Int` | UNSAT |
| `check lt9 for 9 but 5 Int` | SAT (correct: nine atoms) |
| `check lt9 for 9`, run with overflow forbidden (`-n`) | UNSAT (wrong the other way) |

The 9 wraps to −7, and no count is less than −7. With five-bit integers (−16 to 15) the answers are right. In this example, forbidding overflow removes the false alarm and replaces it with a false pass. That is not a rule: the third spike found a check where forbidding overflow *creates* a false counterexample (`../spike-scope-in-real-models-2026-12-05/specimens/forbid-overflow-spurious.als`, which I reran: two conditions that are equivalent in real arithmetic differ at 3 nodes with `-n`, at 4 without, and at neither with six-bit integers). Neither setting makes counting sound once a count can exceed the integers, and the count that matters is of *tuples*: `#c.Groups > 0`, with `Groups` relating people to groups, wraps at the default scope 3 because there can be nine pairs (its `a3-count-wraps-at-default-scope.als`, also rerun; a teaching platform marked that correct student answer wrong). The same wrap, from the reader's `d2`: with `fact { #A <= 2 }`, eight atoms count as −8, which is at most 2, so a false counterexample appears at scope 8 that is absent at 3 and 7.

**A system that must keep moving.** Alloy 6 behaviours are infinite, and within `N steps` a behaviour must loop back onto itself. `specimens/s8b-temporal-no-stutter.als` is a three-bit counter in mutable state that must count at every step and wraps from full to zero:

| command | result |
|---|---|
| `run {} for exactly 3 Bit, 7 steps` | UNSAT: no behaviour at all |
| `run {} for exactly 3 Bit, 8 steps` | SAT |
| `check { always some On } for exactly 3 Bit, 7 steps` | UNSAT, though it is false in the first state |
| the same for 4 bits at the default (10 steps) | UNSAT |

Its only behaviour is one loop of eight states, which does not fit in seven. If the counter is allowed to stand still (`s8a`), behaviours exist at every length and "never full" has a real smallest counterexample at 8 steps (16 for four bits, which the default of 10 misses).

**Declared constants beat the scope.** `one sig Red, Green, Blue, Yellow, Pink extends Color {}` then `run {} for exactly 3 Color` is SAT with five colours (reader's `d4c`). An enumeration never causes an empty model by itself; a use of it can (`Color in Thing.c` needs five `Thing`s and is UNSAT at 3, `specimens/s10-enumerations.als`).

**Sequence length is its own scope.** `sig L { s: seq A }`, `assert short { all l: L | #l.s < 4 }`: UNSAT under `for 3`, SAT under `for 3 but 4 seq` (`specimens/s11-sequences.als`).

**Cost.** Sixteen steps of a counter in time: about a second. Sixteen as atoms: seven seconds to eleven minutes by how the model is written. Thirty-two: twelve minutes. One of the reader's checks was stopped after thirty minutes unanswered. The size at which a mechanism would show can be past the size at which the tool answers. I would not draw a rule from these timings.

## From the literature (the agent's report, read whole; its sources mostly not)

- The evidence for the hypothesis is thin: the study everyone cites is an unpublished 2002 draft about Java data structures. No one appears to have measured, over real Alloy models, the smallest scope at which each error shows; the data exists (about 185,000 student submissions with reference answers).
- Jackson's own later position (a 2017 slide, quoted there): it holds for numbers of atoms and not for integers or trace length. Zave's Chord counterexamples needed at most six nodes and traces of about twenty events.
- For Chikara, the agent's point, which I think is right: a language that lowers to Alloy knows which constructs it emits, so it could report per kind "this scope is sufficient" or "no bound here, because of this cycle". And evidence about hand-written models does not transfer to generated ones unchecked.

## What I would not lean on yet

Point 7. Anything about cost. The rules of point 1 for more than one signature beyond the forms tested. Every literature claim not marked as read in a primary. And the corrections and examples in this version, until someone other than me has read them.
